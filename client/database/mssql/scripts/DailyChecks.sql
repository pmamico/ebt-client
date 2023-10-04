/*
Sikeresen kézbesített üzenetek
Áttekintés: az ügyfél szakmai rendszeréből küldött üzenet kézbesítése akkor sikeres, ha feladóvevény és tértivevény is 
megérkezett válaszul a feltöltött üzenetre, sikerült feldolgozni őket, és nem érkezett KKK2 hibaüzenet (VPFault). 
*/
SELECT 
	U.BUSINESSMESSAGEID,
	U.ENVELOPE_MESSAGEID AS UPLOAD_ENVELOPE_MESSAGEID,
	U.CHANNELNAME,
	U.CREATED AS UPLOAD_CREATED,
	U.ENVELOPE_MESSAGETYPE,
	Receipt.ENVELOPE_MESSAGEID AS RECEIPT_ENVELOPE_MESSAGEID,
	Delivery.ENVELOPE_MESSAGEID AS DELIVERY_ENVELOPE_MESSAGEID,
	VPFault.ENVELOPE_MESSAGEID AS VPFAULT_ENVELOPE_MESSAGEID,
	Failed.ENVELOPE_MESSAGEID AS FAILED_ENVELOPE_MESSAGEID,
	CASE 
		WHEN VPFault.ENVELOPE_MESSAGEID IS NOT NULL 	THEN 	'Sikeresen feltoltve, de hibas'
		WHEN Delivery.ENVELOPE_MESSAGEID IS NOT NULL 	THEN 	'Sikeresen feltoltve, es kezbesitve'
		WHEN Receipt.ENVELOPE_MESSAGEID IS NOT NULL 	THEN 	'Sikeresen feltoltve, de meg nincs kezbesitve'
		ELSE 													'Meg nincs feltoltve'
	END EREDMENY
	FROM BUSINESSMESSAGES U
	LEFT JOIN BUSINESSMESSAGES Receipt ON Receipt.ENVELOPE_RELATESTO = U.ENVELOPE_MESSAGEID 
				AND Receipt.ENVELOPE_MESSAGETYPE = 'http://schemas.nav.gov.hu/EBT/NAVReceipt/1.0#ProofOfReceipt'
				AND Receipt.STATE = 'DOWNLOAD_PROCESSED'
	LEFT JOIN BUSINESSMESSAGES Delivery ON Delivery.ENVELOPE_RELATESTO = U.ENVELOPE_MESSAGEID 
				AND Delivery.ENVELOPE_MESSAGETYPE = 'http://schemas.nav.gov.hu/EBT/NAVReceipt/1.0#ProofOfDelivery'
				AND Delivery.STATE = 'DOWNLOAD_PROCESSED'
	LEFT JOIN BUSINESSMESSAGES VPFault ON VPFault.ENVELOPE_RELATESTO = U.ENVELOPE_MESSAGEID 
				AND VPFault.ENVELOPE_MESSAGETYPE = 'http://schemas.vam.gov.hu/VPFault/1.0#Fault'
	LEFT JOIN BUSINESSMESSAGES Failed ON Failed.ENVELOPE_RELATESTO = U.ENVELOPE_MESSAGEID 
				AND Failed.STATE = 'DOWNLOAD_PROCESSED_FAILED'
	WHERE U.STATE = 'UPLOAD_PREPARED'						-- Sikeresen előkészített üzenetre, ha:
		AND Delivery.ENVELOPE_MESSAGEID IS NOT NULL 		-- válaszul érkezett tértivevény
		-- !!! Vizsgált feltöltött üzenetek halmazának szűkítése:		
		AND U.CREATED > DATEADD(dd, -10, GETDATE()) -- csak az utolsó 10. nap
	ORDER BY U.BUSINESSMESSAGEID;

	
/*
NAV által jelzett üzenet hibák
Áttekintés: ha az ügyfél szakmai rendszeréből küldött üzenetre KKK hibaüzenet (VPFault) érkezett válaszul, akkor a küldött üzenet hibás volt.
*/
SELECT 
	VPFault.ENVELOPE_MESSAGEID AS VPFAULT_ENVELOPE_MESSAGEID,	-- Kapott KKK hibaüzenet (VPFault) azonosítója
	VPFault.Created AS VPFAULT_Created,
	VPFault.CHANNELNAME AS VPFAULT_CHANNELNAME,
	U.ENVELOPE_MESSAGEID AS UPLOAD_ENVELOPE_MESSAGEID,			-- Feltöltött üzenet azonosítója, ez okozta a hibát
	U.CREATED AS UPLOAD_CREATED,
	U.ENVELOPE_MESSAGETYPE
	FROM BUSINESSMESSAGES VPFault 
	LEFT JOIN  BUSINESSMESSAGES U ON U.ENVELOPE_MESSAGEID = VPFault.ENVELOPE_RELATESTO 
	WHERE VPFault.DIRECTION = 'DOWN'		-- Letöltött
		AND VPFault.ENVELOPE_MESSAGETYPE = 'http://schemas.vam.gov.hu/VPFault/1.0#Fault' -- KKK hibaüzenet
		-- !!! Letöltött KKK hibaüzenetek halmazának szűkítése:		
		AND VPFault.CREATED > DATEADD(dd, -10, GETDATE()) -- csak az utolsó 10. nap
	ORDER BY VPFault.BUSINESSMESSAGEID;

	
/*
SDK által észlelt üzenet hibák / Letöltött és feldolgozott üzenetek ellenőrzése
*/
SELECT *
	FROM BUSINESSMESSAGES AS m
	WHERE m.MESSAGEEXCEPTION_TOSTRING IS NOT NULL	-- Volt hiba
		AND m.DIRECTION = 'DOWN'					-- és letöltött üzenet
		-- !!! Hibás üzenetek halmazának szűkítése:		
		AND m.CREATED > DATEADD(dd, -10, GETDATE()) -- csak az utolsó 10. nap
	ORDER BY m.BUSINESSMESSAGEID;
	
/*
SDK által észlelt üzenet hibák / Feltöltésre előkészített szakmai üzenetek ellenőrzése
*/
SELECT 
*
	FROM BUSINESSMESSAGES AS m
	WHERE m.MESSAGEEXCEPTION_TOSTRING IS NOT NULL	-- Volt hiba
		AND m.DIRECTION = 'UP'					-- és feltöltött üzenet
		-- !!! Hibás üzenetek halmazának szűkítése:		
		AND m.CREATED > DATEADD(dd, -10, GETDATE()) -- csak az utolsó 10. nap.
	ORDER BY m.BUSINESSMESSAGEID;
	
/*
SDK által észlelt üzenet hibák / Feltöltött borítékolt üzenetek ellenőrzése
*/
SELECT 
	*
	FROM ENVELOPEDMESSAGES AS m
	WHERE m.MESSAGEEXCEPTION_TOSTRING IS NOT NULL	-- Volt hiba
		AND m.DIRECTION = 'UP'					-- és feltöltött üzenet
		-- !!! Hibás üzenetek halmazának szűkítése:		
		AND m.CREATED > DATEADD(dd, -10, GETDATE()) -- csak az utolsó 10. nap.
	ORDER BY m.ENVELOPEDMESSAGEID;
	

	