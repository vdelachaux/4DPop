// ----------------------------------------------------
// Database Method - On Host Database Event
// Database: 4DPop
// ID[D453BF9A8D4B40BCB95F778613DC853F]
// Created 16-7-2013 by Vincent de Lachaux
// ----------------------------------------------------
#DECLARE($eventCode : Integer)

var $isCompiled:=Is compiled mode:C492

Case of 
		
		// ________________________________________
	: ($eventCode=On before host database startup:K74:3)
		
		If ($isCompiled)
			
			// Define the global error handler
			ON ERR CALL:C155("noError"; ek global:K92:2)
			
		End if 
		
		// ________________________________________
	: ($eventCode=On after host database startup:K74:4)
		
		If (Not:C34($isCompiled))
			
			// Define embedded quickOpen actions
			Try(EXECUTE METHOD:C1007("INSTALL ACTIONS"))
			
		End if 
		
		DISPLAY 4DPOP STRIP
		
		// ________________________________________
	: ($eventCode=On before host database exit:K74:5)
		
		If (Not:C34(Undefined:C82(strip)))
			
			strip.abort()
			
		End if 
		
		// ________________________________________
	: ($eventCode=On after host database exit:K74:6)
		
		//
		
		// ________________________________________
End case 