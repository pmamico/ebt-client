/* 	Összetartozó kérések és válaszok listázása rekurzívan, fa nézetben az envelope_messageid, envelope_relatesto mezők alapján. */
WITH tree AS (
/* A keresett fák gyökerei azon sorok, ahol envelope_relatesto NULL */
	SELECT 1 as gen, businessmessageid as ID , businessmessageid AS root, envelope_messageid AS messageid, envelope_relatesto AS relatesto, CAST(businessmessageid AS VARCHAR(MAX)) AS path
			FROM BUSINESSMESSAGES
			WHERE envelope_relatesto IS  NULL OR envelope_relatesto  = ''
			AND CREATED > DATEADD(dd, -1, GETDATE()) -- csak az utolsó 1. nap, hogy ne terheljük az adatbázist
   UNION ALL
/* Levelek */   
	SELECT gen + 1, businessmessageid, root, envelope_messageid, envelope_relatesto, path + '/' + CAST(businessmessageid AS VARCHAR(MAX)) 
   			FROM BUSINESSMESSAGES, tree 
   			WHERE messageid = envelope_relatesto
   ) 
SELECT 
		root, /* a fa gyökerének azonosítója */
		path, /* a fa levelének útvonala */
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
		MESSAGEEXCEPTION_TOSTRING		
	FROM tree T
	INNER JOIN BUSINESSMESSAGES B ON T.ID = B.businessmessageid
	order by root DESC, path;	
