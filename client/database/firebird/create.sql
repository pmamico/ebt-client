SET AUTODDL ON;

CREATE DATABASE 'C:\temp\ebtdb.fdb'
  page_size 8192
  user 'EBT'
  password 'ebt12'
  DEFAULT CHARACTER SET WIN1250;
  
COMMIT WORK;

CREATE DOMAIN BOOLEAN
AS SMALLINT 
CHECK (value is null or value in (0, 1));

CREATE TABLE attachments
    (attachment_id                 BIGINT NOT NULL PRIMARY KEY,
    businessmessageid              BIGINT NOT NULL,
    filename                       VARCHAR(800),
    contentstream                  BLOB);

CREATE GENERATOR attachments_seq;

SET TERM ^ ;
CREATE TRIGGER attachment_before_trg FOR attachments 
BEFORE INSERT 
AS
BEGIN 
  IF (NEW.attachment_id IS NULL) 
    THEN NEW.attachment_id = GEN_ID(attachments_seq, 1); 
END^
SET TERM ; ^

CREATE TABLE businessmessages
    (businessmessageid             BIGINT NOT NULL PRIMARY KEY,
    channelname                    VARCHAR(200) NOT NULL,
    direction                      VARCHAR(4) NOT NULL,
    state                          VARCHAR(25) NOT NULL,
    created                        TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_modified                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    received                       TIMESTAMP,
    envelope_messageid             VARCHAR(50) NOT NULL,
    envelope_relatesto             VARCHAR(50),
    envelope_messagetype           VARCHAR(200),
    envelope_from                  VARCHAR(200),
    envelope_to                    VARCHAR(200),
    envelope_onbehalfof            VARCHAR(200),
    envelope_replyto               VARCHAR(200),
    envelope_created               TIMESTAMP,
    messageexception_subcode       VARCHAR(200),
    messageexception_subcodeid     INTEGER,
    messageexception_tostring      BLOB SUB_TYPE TEXT,
    businessmessagestream          BLOB,
    filename                       VARCHAR(800));

CREATE GENERATOR businessmessages_seq;

SET TERM ^ ;
CREATE TRIGGER businessmessages_before_trg FOR businessmessages 
BEFORE INSERT 
AS
BEGIN 
  IF (NEW.businessmessageid IS NULL) 
    THEN NEW.businessmessageid = GEN_ID(businessmessages_seq, 1); 
END^
SET TERM ; ^

CREATE TABLE downloadedsegments
    (downloadedsegmentid           BIGINT NOT NULL PRIMARY KEY,
    channelname                    VARCHAR(200) NOT NULL,
    created                        TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_modified                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    envelope_messageid             VARCHAR(50) NOT NULL,
    envelope_relatesto             VARCHAR(50),
    envelope_messagetype           VARCHAR(200),
    envelope_from                  VARCHAR(200),
    envelope_to                    VARCHAR(200),
    envelope_onbehalfof            VARCHAR(200),
    envelope_replyto               VARCHAR(200),
    envelope_created               TIMESTAMP,
    segment_ordertag               VARCHAR(200),
    segment_ordinal                INTEGER,
    segment_lastmessage            BOOLEAN,
    processed                      BOOLEAN,
    messageexception_subcode       VARCHAR(200),
    messageexception_subcodeid     INTEGER,
    messageexception_tostring      BLOB SUB_TYPE TEXT,
    decryptedstream                BLOB,
    filename                       VARCHAR(800));

CREATE GENERATOR downloadedsegments_seq;

SET TERM ^ ;
CREATE TRIGGER downloadedsegments_before_trg FOR downloadedsegments
BEFORE INSERT 
AS
BEGIN 
  IF (NEW.downloadedsegmentid IS NULL) 
    THEN NEW.downloadedsegmentid = GEN_ID(downloadedsegments_seq, 1); 
END^
SET TERM ; ^

ALTER TABLE downloadedsegments
ADD CHECK (processed in (0,1));

ALTER TABLE downloadedsegments
ADD CHECK (segment_lastmessage in (0,1));

ALTER TABLE downloadedsegments
ADD CHECK (processed in (0,1));

ALTER TABLE downloadedsegments
ADD CHECK (segment_lastmessage in (0,1));

CREATE TABLE envelopedmessages
    (envelopedmessageid            BIGINT NOT NULL PRIMARY KEY,
    channelname                    VARCHAR(200) NOT NULL,
    direction                      VARCHAR(4) NOT NULL,
    state                          VARCHAR(25) NOT NULL,
    created                        TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_modified                  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    envelope_messageid             VARCHAR(50) NOT NULL,
    envelope_relatesto             VARCHAR(50),
    envelope_messagetype           VARCHAR(200),
    envelope_from                  VARCHAR(200),
    envelope_to                    VARCHAR(200),
    envelope_onbehalfof            VARCHAR(200),
    envelope_replyto               VARCHAR(200),
    envelope_created               TIMESTAMP,
    segment_ordertag               VARCHAR(200),
    segment_ordinal                INTEGER,
    segment_lastmessage            BOOLEAN,
    messageexception_subcode       VARCHAR(200),
    messageexception_subcodeid     INTEGER,
    messageexception_tostring      BLOB SUB_TYPE TEXT,
    contentstream                  BLOB,
    filename                       VARCHAR(800),
    proofofdelivery_messageid      VARCHAR(50),
    proofofreceipt_messageid       VARCHAR(50));

CREATE GENERATOR envelopedmessages_seq;

SET TERM ^ ;
CREATE TRIGGER envelopedmessages_before_trg FOR envelopedmessages
BEFORE INSERT 
AS
BEGIN 
  IF (NEW.envelopedmessageid IS NULL) 
    THEN NEW.envelopedmessageid = GEN_ID(envelopedmessages_seq, 1); 
END^
SET TERM ; ^

ALTER TABLE envelopedmessages
ADD CHECK (SEGMENT_LASTMESSAGE in (0, 1));

ALTER TABLE ATTACHMENTS
ADD CONSTRAINT FK_ATTACHMENTS_BUSINESSMESSAGE FOREIGN KEY (BUSINESSMESSAGEID) 
REFERENCES BUSINESSMESSAGES(BUSINESSMESSAGEID) ON DELETE CASCADE;

CREATE TABLE X_PARAM (
  PNAME VARCHAR(32),
  PVALUE VARCHAR(128),
  PREMARK VARCHAR(128)
);

CREATE TABLE MIGRATION_LOG(
    ID BIGINT NOT NULL,
    TKELT TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOLDER_ALIAS VARCHAR(800),
    MESSAGEID VARCHAR(50),
    MESSAGEEXCEPTION BLOB SUB_TYPE TEXT
);

CREATE UNIQUE INDEX BUSINESSMESSAGES_UI1 ON BUSINESSMESSAGES(ENVELOPE_MESSAGEID);
CREATE UNIQUE INDEX ENVELOPEDMESSAGES_UI1 ON ENVELOPEDMESSAGES(ENVELOPE_MESSAGEID);
CREATE UNIQUE INDEX DOWNLOADEDSEGMENTS_UI1 ON DOWNLOADEDSEGMENTS(ENVELOPE_MESSAGEID);

CREATE INDEX ENVELOPEDMESSAGES_CH_SE_OR_IX ON ENVELOPEDMESSAGES(CHANNELNAME, SEGMENT_ORDERTAG);
CREATE INDEX ENVELOPEDMESSAGES_CH_DI_ST_IX ON ENVELOPEDMESSAGES(CHANNELNAME, DIRECTION, STATE);
CREATE INDEX ENVELOPEDMESSAGES_CREATED_IX ON ENVELOPEDMESSAGES(CREATED);
CREATE INDEX ENVELOPEDMESSAGES_ENRE_IX ON ENVELOPEDMESSAGES(ENVELOPE_RELATESTO);
CREATE INDEX BUSINESSMESSAGES_CH_DI_ST_R_IX ON BUSINESSMESSAGES(CHANNELNAME, DIRECTION, STATE, RECEIVED);
CREATE INDEX BUSINESSMESSAGES_CREATED_IX ON BUSINESSMESSAGES(CREATED);
CREATE INDEX BUSINESSMESSAGES_ENRE_IX ON BUSINESSMESSAGES(ENVELOPE_RELATESTO);
CREATE INDEX DOWNLOADEDSEGMENTS_CREATED_IX ON DOWNLOADEDSEGMENTS(CREATED);
CREATE INDEX DOWNLOADEDSEGMENTS_S_O_P_C_IX ON DOWNLOADEDSEGMENTS(SEGMENT_ORDERTAG, PROCESSED, CHANNELNAME);

ALTER TABLE ENVELOPEDMESSAGES ADD CONSTRAINT ENVELOPEDMESSAGES_CHK_STATE CHECK (STATE IN (
        'UPLOAD_PREPARED',
        'UPLOAD_FINISHED',
        'UPLOAD_FINISHED_FAILED',
        'DOWNLOAD_NOTPROCESSED',
        'DOWNLOAD_PROCESSED',
        'DOWNLOAD_PROCESSED_FAILED'
));

ALTER TABLE BUSINESSMESSAGES ADD CONSTRAINT BUSINESSMESSAGES_CHK_STATE CHECK (STATE IN (
        'UPLOAD_NOTPREPARED',
        'UPLOAD_PREPARED',
        'UPLOAD_PREPARED_FAILED',
        'DOWNLOAD_PROCESSED',
        'DOWNLOAD_PROCESSED_FAILED'
));

ALTER TABLE ENVELOPEDMESSAGES ADD CONSTRAINT ENVELOPEDMESSAGES_CHK_DIRECTIO CHECK (DIRECTION IN (
    'UP',
    'DOWN'
));

ALTER TABLE BUSINESSMESSAGES ADD CONSTRAINT BUSINESSMESSAGES_CHK_DIRECTION CHECK (DIRECTION IN (
    'UP',
    'DOWN'
));

CREATE VIEW DUAL AS SELECT 'X' AS DUMMY FROM RDB$DATABASE;
