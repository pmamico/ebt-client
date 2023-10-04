/* 	Összetartozó kérések és válaszok listázása rekurzívan, fa nézetben az envelope_messageid, envelope_relatesto, SEGMENT_ORDERTAG, SEGMENT_ORDINAL mezők alapján. */	
WITH  tree AS (
/* A keresett fák gyökerei */
	SELECT 1 as gen, EnvelopedMESSAGEid as ID, EnvelopedMESSAGEid as root, envelope_messageid as messageid,  CAST(EnvelopedMESSAGEid AS VARCHAR(MAX)) as path, 
		CASE 
			WHEN SEGMENT_ORDERTAG IS NOT NULL AND SEGMENT_ORDINAL = 1 THEN 'Segment[' + REPLACE(STR(SEGMENT_ORDINAL,3),' ', '0') + ']'
			WHEN envelope_relatesto IS  NULL OR envelope_relatesto  = '' THEN 'Message'
			ELSE 'Unkown1'
		END as type
			FROM ENVELOPEDMESSAGES
			WHERE (envelope_relatesto IS  NULL) AND ((SEGMENT_ORDERTAG IS NOT NULL AND SEGMENT_ORDINAL = 1) OR SEGMENT_ORDERTAG  IS NULL)
			-- !!! gyökerek közötti szűrés ide jön !!!
		        AND CREATED > DATEADD(dd, -1, GETDATE()) -- csak az utolsó 1. nap, hogy ne terheljük az adatbázist
   UNION ALL
/* Levelek */      
	   SELECT gen + 1, EnvelopedMESSAGEid, root, envelope_messageid,  path + '/' + CAST(EnvelopedMESSAGEid AS VARCHAR(MAX)), 
		CASE 
			WHEN SEGMENT_ORDERTAG IS NOT NULL AND envelope_relatesto IS NOT NULL THEN 'ReplySegment[' + REPLACE(STR(SEGMENT_ORDINAL,3),' ', '0') + ']'
			WHEN SEGMENT_ORDERTAG IS NOT NULL THEN 'Segment[' + REPLACE(STR(SEGMENT_ORDINAL,3),' ', '0') + ']'
			WHEN messageid = envelope_relatesto  THEN 'Reply'
			ELSE 'Unkown2'
		END 
   			FROM EnvelopedMESSAGES, tree 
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
		MESSAGEEXCEPTION_TOSTRING 
		FROM tree T
	INNER JOIN EnvelopedMESSAGES B ON T.ID = B.EnvelopedMESSAGEid
	order by root DESC, path;	
