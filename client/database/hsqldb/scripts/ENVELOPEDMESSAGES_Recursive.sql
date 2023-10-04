/* 	Összetartozó kérések és válaszok listázása rekurzívan, fa nézetben az envelope_messageid, envelope_relatesto, SEGMENT_ORDERTAG, SEGMENT_ORDINAL mezők alapján. */	
WITH RECURSIVE tree (gen, EnvelopedMESSAGEid, root, messageid,  path, type) AS (
/* A keresett fák gyökerei */
		SELECT 1, EnvelopedMESSAGEid , EnvelopedMESSAGEid, envelope_messageid,  '' + EnvelopedMESSAGEid, 
		CASE 
			WHEN SEGMENT_ORDERTAG IS NOT NULL AND SEGMENT_ORDINAL = 1 THEN 'Segment[' || LPAD (CONVERT(SEGMENT_ORDINAL, SQL_VARCHAR), 2, '0') || ']'
			WHEN envelope_relatesto IS  NULL OR envelope_relatesto  = '' THEN 'Message'
			ELSE 'Unkown1'
		END 
			FROM PUBLIC.EBT.ENVELOPEDMESSAGES
			WHERE (envelope_relatesto IS  NULL) AND ((SEGMENT_ORDERTAG IS NOT NULL AND SEGMENT_ORDINAL = 1) OR SEGMENT_ORDERTAG  IS NULL)
			-- !!! gyökerek közötti szűrés ide jön !!!
		        AND CREATED > DATEADD('day', -1, CURRENT_DATE) -- csak az utolsó 1. nap, hogy ne terheljük az adatbázist
   UNION
/* Levelek */      
	   SELECT gen + 1, EnvelopedMESSAGEid, root, envelope_messageid,  path + '/' + EnvelopedMESSAGEid, 
		CASE 
			WHEN SEGMENT_ORDERTAG IS NOT NULL AND envelope_relatesto IS NOT NULL THEN 'ReplySegment[' || LPAD (CONVERT(SEGMENT_ORDINAL, SQL_VARCHAR), 2, '0') || ']'
			WHEN SEGMENT_ORDERTAG IS NOT NULL THEN 'Segment[' || LPAD (CONVERT(SEGMENT_ORDINAL, SQL_VARCHAR), 2, '0') || ']'
			WHEN messageid = envelope_relatesto  THEN 'Reply'
			ELSE 'Unkown2'
		END 
   			FROM PUBLIC.EBT.EnvelopedMESSAGES, tree 
   			WHERE 
	            -- aktuális elem következmény (válasz) üzenete-e a vizsgált elem   			
   				(messageid = envelope_relatesto AND (SEGMENT_ORDINAL = 1 OR SEGMENT_ORDINAL IS NULL))
            	-- vagy darabolás esetén az aktuális első darabhoz tartozó további darab-e a vizsgált elem
				OR (messageid = SEGMENT_ORDERTAG AND SEGMENT_ORDINAL > 1) /* Darabolás esetén az első üzenet után következő darabok */
   ) 
SELECT 
		root, /* a fa gyökerének azonosítója */
		path, /* a fa levelének útvonala */
		type, /* milyen típusú csomópont az elem a fában*/
		REPLACE(CHANNELNAME, 'http://nav.gov.hu/EBT/') AS CHANNEL, 
		REPLACE(REPLACE(ENVELOPE_MESSAGETYPE, 'http://schemas.nav.gov.hu/EBT/'), 'http://schemas.vam.gov.hu/') AS MESSAGETYPE, 
		ENVELOPEDMESSAGEID, 
		CHANNELNAME, 
		DIRECTION, 
		STATE, 
		CREATED, 
		LAST_MODIFIED, 
		ENVELOPE_MESSAGEID, 
		ENVELOPE_RELATESTO, 
		ENVELOPE_MESSAGETYPE, 
		ENVELOPE_FROM, 
		ENVELOPE_TO, 
		ENVELOPE_ONBEHALFOF, 
		ENVELOPE_REPLYTO, 
		ENVELOPE_CREATED, 
		SEGMENT_ORDERTAG, 
		SEGMENT_ORDINAL, 
		SEGMENT_LASTMESSAGE, 
		PROOFOFDELIVERY_MESSAGEID, 
		PROOFOFRECEIPT_MESSAGEID,
		MESSAGEEXCEPTION_SUBCODE, 
		MESSAGEEXCEPTION_SUBCODEID, 
		CAST (MESSAGEEXCEPTION_TOSTRING AS VARCHAR(100000)) AS MESSAGEEXCEPTION_TOSTRING	
		FROM tree T
	INNER JOIN PUBLIC.EBT.EnvelopedMESSAGES B ON T.EnvelopedMESSAGEid = B.EnvelopedMESSAGEid
	order by root DESC, path;	
