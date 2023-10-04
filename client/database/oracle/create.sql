CREATE TABLE attachments
    (attachment_id                  NUMBER NOT NULL,
    businessmessageid              NUMBER NOT NULL,
    filename                       VARCHAR2(800),
    contentstream                  BLOB)
/

COMMENT ON TABLE ATTACHMENTS IS 'Szakmai üzenet csatolmánya';
COMMENT ON COLUMN ATTACHMENTS.ATTACHMENT_ID IS 'Csatolmány azonosító';
COMMENT ON COLUMN ATTACHMENTS.BUSINESSMESSAGEID IS 'Hivatkozott üzenet azonosító';
COMMENT ON COLUMN ATTACHMENTS.FILENAME IS 'Csatolmány fileneve';
COMMENT ON COLUMN ATTACHMENTS.CONTENTSTREAM IS 'Csatolmány tartalom bináris formátumban';

ALTER TABLE attachments
ADD PRIMARY KEY (attachment_id)
USING INDEX
  TABLESPACE  users
/

CREATE TABLE businessmessages
    (businessmessageid              NUMBER NOT NULL,
    channelname                    VARCHAR2(200) NOT NULL,
    direction                      VARCHAR2(4) NOT NULL,
    state                          VARCHAR2(25) NOT NULL,
    created                        TIMESTAMP (6) DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_modified                  TIMESTAMP (6) DEFAULT CURRENT_TIMESTAMP,
    received                       TIMESTAMP (6),
    envelope_messageid             VARCHAR2(50) NOT NULL,
    envelope_relatesto             VARCHAR2(50),
    envelope_messagetype           VARCHAR2(200),
    envelope_from                  VARCHAR2(200),
    envelope_to                    VARCHAR2(200),
    envelope_onbehalfof            VARCHAR2(200),
    envelope_replyto               VARCHAR2(200),
    envelope_created               TIMESTAMP (6),
    messageexception_subcode       VARCHAR2(200),
    messageexception_subcodeid     NUMBER(*,0),
    messageexception_tostring      CLOB,
    businessmessagestream          BLOB,
    filename                       VARCHAR2(800))
/

COMMENT ON TABLE BUSINESSMESSAGES IS 'Szakmai üzenet konténere';
COMMENT ON COLUMN BUSINESSMESSAGES.BUSINESSMESSAGEID IS 'Egyedi azonosító';
COMMENT ON COLUMN BUSINESSMESSAGES.CHANNELNAME IS 'Csatorna azonosító';
COMMENT ON COLUMN BUSINESSMESSAGES.DIRECTION IS 'Üzenetküldés iránya';
COMMENT ON COLUMN BUSINESSMESSAGES.STATE IS 'Feldolgozás állapota';
COMMENT ON COLUMN BUSINESSMESSAGES.CREATED IS 'Létrehozás dátuma';
COMMENT ON COLUMN BUSINESSMESSAGES.LAST_MODIFIED IS 'Utolsó módosítás dátuma';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_MESSAGEID IS 'Borítékolt üzenet azonosítója az "uuid:" elõtag nélkül';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_RELATESTO IS 'Hivatkozott üzenet azonosítója az "uuid:" elõtag nélkül';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_MESSAGETYPE IS 'Az üzenettípus a tartalmi részbe beágyazott üzenet típusát azonosítja';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_FROM IS 'Az üzenetet küldõ felhasználó vagy rendszer azonosítója';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_TO IS 'Az üzenet címzettjét azonosítja, ami lehet szakmai rendszer, vagy felhasználó';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_ONBEHALFOF IS 'A képviseletet mutatja meg: a küldõ felhasználó mely ügyfél nevében küldi be az üzenetet';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_REPLYTO IS 'A válasz üzenet azonosítja, ami lehet szakmai rendszer, vagy felhasználó';
COMMENT ON COLUMN BUSINESSMESSAGES.ENVELOPE_CREATED IS 'Az üzenet létrehozásának idõpontja';
COMMENT ON COLUMN BUSINESSMESSAGES.MESSAGEEXCEPTION_SUBCODE IS 'Üzenet feldolgozása során keletkezett hiba kódja';
COMMENT ON COLUMN BUSINESSMESSAGES.MESSAGEEXCEPTION_SUBCODEID IS 'Üzenet feldolgozása során keletkezett hiba azonosítója';
COMMENT ON COLUMN BUSINESSMESSAGES.MESSAGEEXCEPTION_TOSTRING IS 'Üzenet feldolgozása során keletkezett hiba szövege';
COMMENT ON COLUMN BUSINESSMESSAGES.BUSINESSMESSAGESTREAM IS 'Üzenet tartalom bináris formátumban';
COMMENT ON COLUMN BUSINESSMESSAGES.FILENAME IS 'Üzenet fileneve';

ALTER TABLE businessmessages
ADD PRIMARY KEY (businessmessageid)
USING INDEX
  TABLESPACE  users
/

CREATE TABLE downloadedsegments
    (downloadedsegmentid            NUMBER NOT NULL,
    channelname                    VARCHAR2(200) NOT NULL,
    created                        TIMESTAMP (6) DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_modified                  TIMESTAMP (6) DEFAULT CURRENT_TIMESTAMP,
    envelope_messageid             VARCHAR2(50) NOT NULL,
    envelope_relatesto             VARCHAR2(50),
    envelope_messagetype           VARCHAR2(200),
    envelope_from                  VARCHAR2(200),
    envelope_to                    VARCHAR2(200),
    envelope_onbehalfof            VARCHAR2(200),
    envelope_replyto               VARCHAR2(200),
    envelope_created               TIMESTAMP (6),
    segment_ordertag               VARCHAR2(200),
    segment_ordinal                NUMBER(*,0),
    segment_lastmessage            NUMBER(1,0),
    processed                      NUMBER(1,0),
    messageexception_subcode       VARCHAR2(200),
    messageexception_subcodeid     NUMBER(*,0),
    messageexception_tostring      CLOB,
    decryptedstream                BLOB,
    filename                       VARCHAR2(800))
/

COMMENT ON TABLE DOWNLOADEDSEGMENTS IS 'Letöltött üzenetdarabok';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.DOWNLOADEDSEGMENTID IS 'Egyedi azonosító';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.CHANNELNAME IS 'Csatorna azonosító';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.CREATED IS 'Létrehozás dátuma';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.LAST_MODIFIED IS 'Utolsó módosítás dátuma';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_MESSAGEID IS 'Borítékolt üzenet azonosítója az "uuid:" elõtag nélkül';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_RELATESTO IS 'Hivatkozott üzenet azonosítója az "uuid:" elõtag nélkül';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_MESSAGETYPE IS 'Az üzenettípus a tartalmi részbe beágyazott üzenet típusát azonosítja';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_FROM IS 'Az üzenetet küldõ felhasználó vagy rendszer azonosítója';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_TO IS 'Az üzenet címzettjét azonosítja, ami lehet szakmai rendszer, vagy felhasználó';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_ONBEHALFOF IS 'A képviseletet mutatja meg: a küldõ felhasználó mely ügyfél nevében küldi be az üzenetet';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_REPLYTO IS 'A válasz üzenet azonosítja, ami lehet szakmai rendszer, vagy felhasználó';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.ENVELOPE_CREATED IS 'Az üzenet létrehozásának idõpontja';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.SEGMENT_ORDERTAG IS 'Az összetartozó darabok közös azonosítója';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.SEGMENT_ORDINAL IS 'Az üzenetdarab sorszáma az összetartozó darabokon belül. A sorszám 1-tõl indul.';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.SEGMENT_LASTMESSAGE IS 'Utolsó darabokról van-e szó összetartozó darabokon belül?';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.PROCESSED IS 'Feldolgozva?';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.MESSAGEEXCEPTION_SUBCODE IS 'Üzenet feldolgozása során keletkezett hiba kódja';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.MESSAGEEXCEPTION_SUBCODEID IS 'Üzenet feldolgozása során keletkezett hiba azonosítója';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.MESSAGEEXCEPTION_TOSTRING IS 'Üzenet feldolgozása során keletkezett hiba szövege';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.DECRYPTEDSTREAM IS 'Üzenet tartalom bináris formátumban';
COMMENT ON COLUMN DOWNLOADEDSEGMENTS.FILENAME IS 'Üzenet fileneve';

ALTER TABLE downloadedsegments
ADD PRIMARY KEY (downloadedsegmentid)
USING INDEX
  TABLESPACE  users
/

ALTER TABLE downloadedsegments
ADD CHECK (processed in (0,1))
/

ALTER TABLE downloadedsegments
ADD CHECK (segment_lastmessage in (0,1))
/

ALTER TABLE downloadedsegments
ADD CHECK (processed in (0,1))
/

ALTER TABLE downloadedsegments
ADD CHECK (segment_lastmessage in (0,1))
/

CREATE TABLE envelopedmessages
    (envelopedmessageid             NUMBER NOT NULL,
    channelname                    VARCHAR2(200) NOT NULL,
    direction                      VARCHAR2(4) NOT NULL,
    state                          VARCHAR2(25) NOT NULL,
    created                        TIMESTAMP (6) DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_modified                  TIMESTAMP (6) DEFAULT CURRENT_TIMESTAMP,
    envelope_messageid             VARCHAR2(50) NOT NULL,
    envelope_relatesto             VARCHAR2(50),
    envelope_messagetype           VARCHAR2(200),
    envelope_from                  VARCHAR2(200),
    envelope_to                    VARCHAR2(200),
    envelope_onbehalfof            VARCHAR2(200),
    envelope_replyto               VARCHAR2(200),
    envelope_created               TIMESTAMP (6),
    segment_ordertag               VARCHAR2(200),
    segment_ordinal                NUMBER(*,0),
    segment_lastmessage            NUMBER(1,0),
    messageexception_subcode       VARCHAR2(200),
    messageexception_subcodeid     NUMBER(*,0),
    messageexception_tostring      CLOB,
    contentstream                  BLOB,
    filename                       VARCHAR2(800),
    proofofdelivery_messageid      VARCHAR2(50),
    proofofreceipt_messageid       VARCHAR2(50))
/

COMMENT ON TABLE ENVELOPEDMESSAGES IS 'Borítékolt üzenet konténer';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPEDMESSAGEID IS 'Egyedi azonosító';
COMMENT ON COLUMN ENVELOPEDMESSAGES.CHANNELNAME IS 'Csatorna azonosító';
COMMENT ON COLUMN ENVELOPEDMESSAGES.DIRECTION IS 'Üzenetküldés iránya';
COMMENT ON COLUMN ENVELOPEDMESSAGES.STATE IS 'Feldolgozás állapota';
COMMENT ON COLUMN ENVELOPEDMESSAGES.CREATED IS 'Létrehozás dátuma';
COMMENT ON COLUMN ENVELOPEDMESSAGES.LAST_MODIFIED IS 'Utolsó módosítás dátuma';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_MESSAGEID IS 'Borítékolt üzenet azonosítója az "uuid:" elõtag nélkül';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_RELATESTO IS 'Hivatkozott üzenet azonosítója az "uuid:" elõtag nélkül';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_MESSAGETYPE IS 'Az üzenettípus a tartalmi részbe beágyazott üzenet típusát azonosítja';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_FROM IS 'Az üzenetet küldõ felhasználó vagy rendszer azonosítója';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_TO IS 'Az üzenet címzettjét azonosítja, ami lehet szakmai rendszer, vagy felhasználó';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_ONBEHALFOF IS 'A képviseletet mutatja meg: a küldõ felhasználó mely ügyfél nevében küldi be az üzenetet';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_REPLYTO IS 'A válasz üzenet azonosítja, ami lehet szakmai rendszer, vagy felhasználó';
COMMENT ON COLUMN ENVELOPEDMESSAGES.ENVELOPE_CREATED IS 'Az üzenet létrehozásának idõpontja';
COMMENT ON COLUMN ENVELOPEDMESSAGES.SEGMENT_ORDERTAG IS 'Az összetartozó darabok közös azonosítója';
COMMENT ON COLUMN ENVELOPEDMESSAGES.SEGMENT_ORDINAL IS 'Az üzenetdarab sorszáma az összetartozó darabokon belül. A sorszám 1-tõl indul.';
COMMENT ON COLUMN ENVELOPEDMESSAGES.SEGMENT_LASTMESSAGE IS 'Utolsó darabokról van-e szó összetartozó darabokon belül?';
COMMENT ON COLUMN ENVELOPEDMESSAGES.MESSAGEEXCEPTION_SUBCODE IS 'Üzenet feldolgozása során keletkezett hiba kódja';
COMMENT ON COLUMN ENVELOPEDMESSAGES.MESSAGEEXCEPTION_SUBCODEID IS 'Üzenet feldolgozása során keletkezett hiba azonosítója';
COMMENT ON COLUMN ENVELOPEDMESSAGES.MESSAGEEXCEPTION_TOSTRING IS 'Üzenet feldolgozása során keletkezett hiba szövege';
COMMENT ON COLUMN ENVELOPEDMESSAGES.CONTENTSTREAM IS 'Borítékolt XML tartalom bináris formátumban';
COMMENT ON COLUMN ENVELOPEDMESSAGES.FILENAME IS 'Borítékolt XML tartalom fileneve';
COMMENT ON COLUMN ENVELOPEDMESSAGES.PROOFOFDELIVERY_MESSAGEID IS 'Tértivevény azonosítója';
COMMENT ON COLUMN ENVELOPEDMESSAGES.PROOFOFRECEIPT_MESSAGEID IS 'Feladóvevény azonosítója';

ALTER TABLE envelopedmessages
ADD PRIMARY KEY (envelopedmessageid)
USING INDEX
/

ALTER TABLE envelopedmessages
ADD CHECK (SEGMENT_LASTMESSAGE in (0, 1))
/

ALTER TABLE ATTACHMENTS
ADD CONSTRAINT FK_ATTACHMENTS_BUSINESSMESSAGE FOREIGN KEY (BUSINESSMESSAGEID) 
REFERENCES BUSINESSMESSAGES(BUSINESSMESSAGEID) ON DELETE CASCADE;

CREATE TABLE X_PARAM (
  PNAME VARCHAR2(32),
  PVALUE VARCHAR2(128),
  PREMARK VARCHAR2(128)
);

COMMENT ON TABLE x_param IS 'Paramétereket nyilvántartó technikai tábla';

CREATE TABLE MIGRATION_LOG(
    ID NUMBER NOT NULL,
    TKELT TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOLDER_ALIAS VARCHAR2(800),
    MESSAGEID VARCHAR2(50),
    MESSAGEEXCEPTION CLOB
);

COMMENT ON TABLE MIGRATION_LOG IS 'Migrációs log';
COMMENT ON COLUMN MIGRATION_LOG.ID IS 'LOG azonosító';
COMMENT ON COLUMN MIGRATION_LOG.TKELT IS 'Tárolás keltje';
COMMENT ON COLUMN MIGRATION_LOG.FOLDER_ALIAS IS 'Mappa alias név';
COMMENT ON COLUMN MIGRATION_LOG.MESSAGEID IS 'Üzenet azonosító';
COMMENT ON COLUMN MIGRATION_LOG.MESSAGEEXCEPTION IS 'Üzenet feldolgozása során keletkezett hiba szövege';

COMMENT ON TABLE MIGRATION_LOG IS 'Migrációs log';
COMMENT ON COLUMN MIGRATION_LOG.MESSAGEID IS 'Üzenet azonosító';
COMMENT ON COLUMN MIGRATION_LOG.MESSAGEEXCEPTION IS 'Üzenet feldolgozása során keletkezett hiba szövege';

CREATE UNIQUE INDEX BUSINESSMESSAGES_UI1 ON EBT.BUSINESSMESSAGES(ENVELOPE_MESSAGEID);
CREATE UNIQUE INDEX ENVELOPEDMESSAGES_UI1 ON EBT.ENVELOPEDMESSAGES(ENVELOPE_MESSAGEID);
CREATE UNIQUE INDEX DOWNLOADEDSEGMENTS_UI1 ON EBT.DOWNLOADEDSEGMENTS(ENVELOPE_MESSAGEID);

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

CREATE SEQUENCE downloadedsegments_seq
  INCREMENT BY 1
  START WITH 1
  NOCYCLE
  NOORDER
  NOCACHE
/

CREATE SEQUENCE attachments_seq
  INCREMENT BY 1
  START WITH 1
  NOCYCLE
  NOORDER
  NOCACHE
/

CREATE SEQUENCE businessmessages_seq
  INCREMENT BY 1
  START WITH 1
  NOCYCLE
  NOORDER
  NOCACHE
/

CREATE SEQUENCE envelopedmessages_seq
  INCREMENT BY 1
  START WITH 1
  NOCYCLE
  NOORDER
  NOCACHE
/

CREATE SEQUENCE migration_log_seq
  INCREMENT BY 1
  START WITH 1
  NOCYCLE
  NOORDER
  NOCACHE
/

CREATE OR REPLACE TRIGGER attachment_before_trg
   BEFORE INSERT
   ON attachments
   REFERENCING NEW AS NEW OLD AS OLD
   FOR EACH ROW
BEGIN
   IF (:NEW.attachment_id IS NULL)
   THEN
      SELECT attachments_seq.NEXTVAL INTO :NEW.attachment_id FROM DUAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER businessmessage_before_trg
   BEFORE INSERT
   ON businessmessages
   REFERENCING NEW AS NEW OLD AS OLD
   FOR EACH ROW
BEGIN
   IF (:NEW.businessmessageid IS NULL)
   THEN
      SELECT businessmessages_seq.NEXTVAL
        INTO :NEW.businessmessageid
        FROM DUAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER downloadedsegments_before_trg
   BEFORE INSERT
   ON downloadedsegments
   REFERENCING NEW AS NEW OLD AS OLD
   FOR EACH ROW
BEGIN
   IF (:NEW.downloadedsegmentid IS NULL)
   THEN
      SELECT downloadedsegments_seq.NEXTVAL
        INTO :NEW.downloadedsegmentid
        FROM DUAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER envelopedmessage_before_trg
   BEFORE INSERT
   ON envelopedmessages
   REFERENCING NEW AS NEW OLD AS OLD
   FOR EACH ROW
BEGIN
   IF (:NEW.envelopedmessageid IS NULL)
   THEN
      SELECT envelopedmessages_seq.NEXTVAL
        INTO :NEW.envelopedmessageid
        FROM DUAL;
   END IF;
END;
/

CREATE OR REPLACE TRIGGER migration_log_before_trg
   BEFORE INSERT
   ON migration_log
   REFERENCING NEW AS NEW OLD AS OLD
   FOR EACH ROW
BEGIN
   IF (:NEW.id IS NULL)
   THEN
      SELECT migration_log_seq.NEXTVAL INTO :NEW.id FROM DUAL;
   END IF;
END;
/
