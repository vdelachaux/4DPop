//%attributes = {"invisible":true}
// ----------------------------------------------------
// Created 01/12/06 by Vincent de Lachaux
// ----------------------------------------------------
var $p:=Current process:C322
var $isMatrix:=Structure file:C489=Structure file:C489(*)
var $processName:="$4DPop"

If (Process info:C1843($p).name=$processName)
	
	var strip : cs:C1710._strip
	
	If ($isMatrix)
		
		CLEAR VARIABLE:C89(strip)
		
		// Allow all errors and assertions
		ON ERR CALL:C155(""; ek global:K92:2)
		SET ASSERT ENABLED:C1131(True:C214; *)
		
	Else 
		
		// Hide all errors
		ON ERR CALL:C155(Formula:C1597(noError).source; ek local:K92:1)
		
	End if 
	
	strip:=strip || cs:C1710._strip.new()
	strip.display()
	
	return 
	
End if 

// Create a new process
If ($isMatrix)
	
	// Display the process creation so that you can trace it in case of an error
	$p:=New process:C317("DISPLAY 4DPOP STRIP"; 0; $processName; *)
	
Else 
	
	// The strip will appear at the appropriate time
	HIDE PROCESS:C324(New process:C317("DISPLAY 4DPOP STRIP"; 0; $processName; *))
	
End if 