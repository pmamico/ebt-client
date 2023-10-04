/* 	Összetartozó kérések és válaszok listázása rekurzívan, fa nézetben az envelope_messageid, envelope_relatesto mezők alapján. */
WITH RECURSIVE tree (gen, businessmessageid, root, messageid, relatesto, path) AS (
/* A keresett fák gyökerei azon sorok, ahol envelope_relatesto NULL */
	SELECT 1, businessmessageid , businessmessageid, envelope_messageid, envelope_relatesto, '' + LPAD(CONVERT(businessmessageid, SQL_VARCHAR), 9, '0')
			FROM PUBLIC.EBT.BUSINESSMESSAGES
			WHERE envelope_relatesto IS  NULL OR envelope_relatesto  = ''
   UNION
/* Levelek */   
	SELECT gen + 1, businessmessageid, root, envelope_messageid, envelope_relatesto, path + '/' + LPAD(CONVERT(businessmessageid, SQL_VARCHAR), 9, '0')
   			FROM PUBLIC.EBT.BUSINESSMESSAGES, tree 
   			WHERE messageid = envelope_relatesto
   ) 
SELECT 
		root, /* a fa gyökerének azonosítója */
		path, /* a fa levelének útvonala */
		REPLACE(CHANNELNAME, 'http://nav.gov.hu/EBT/') AS CHANNEL, 
		REPLACE(REPLACE(ENVELOPE_MESSAGETYPE, 'http://schemas.nav.gov.hu/EBT/'), 'http://schemas.vam.gov.hu/') AS MESSAGETYPE, 
		BUSINESSMESSAGEID, 
		CHANNELNAME, 
		DIRECTION, 
		STATE, 
		CREATED, 
		LAST_MODIFIED, 
		RECEIVED, 
		ENVELOPE_MESSAGEID, 
		ENVELOPE_RELATESTO, 
		ENVELOPE_MESSAGETYPE, 
		ENVELOPE_FROM, 
		ENVELOPE_TO, 
		ENVELOPE_ONBEHALFOF, 
		ENVELOPE_CREATED, 
		MESSAGEEXCEPTION_SUBCODE, 
		MESSAGEEXCEPTION_SUBCODEID, 
		CAST (MESSAGEEXCEPTION_TOSTRING AS VARCHAR(100000)) AS MESSAGEEXCEPTION_TOSTRING		
	FROM tree T
	INNER JOIN PUBLIC.EBT.BUSINESSMESSAGES B ON T.businessmessageid = B.businessmessageid
	order by root DESC, path;	
