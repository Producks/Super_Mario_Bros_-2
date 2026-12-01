PauseTitlecardLoop:
	LDA #$0E
	STA byte_RAM_6

DoSuicideCheatCheck:
	JSR WaitForNMI_TurnOnPPU
	LDA PlayerState ; Check if the player is already dying
	CMP #PlayerState_Dying
	BEQ PauseScreenExitCheck ; If so, skip the suicide code check

	LDA Player2JoypadHeld ; Check for suicide code
	CMP #ControllerInput_Up | ControllerInput_B | ControllerInput_A ; Up + A + B
	BNE PauseScreenExitCheck ; Not being held! Nothing to see here

	JSR KillPlayer ; KILL THYSELF

PauseScreenExitCheck:
;  LDA CurrentPlayer
;  BEQ CheckPauseInputPauseScreen
;  LDA Player2JoypadPress
;  STA Player1JoypadPress

CheckPauseInputPauseScreen:
	LDA Player1JoypadPress
	AND #ControllerInput_Start
	BNE QuitPauseScreen

	DEC byte_RAM_6
	BPL DoSuicideCheatCheck

	INC byte_RAM_7
	LDA byte_RAM_7
	AND #$01
  BEQ +
  LDY #$1B
  BNE DumpTextPauseTitleCard
+
  LDY #$0D
DumpTextPauseTitleCard:
  LDX #$0D
  STX byte_RAM_300
-
  LDA Text_PAUSE, Y
  STA PPUBuffer_301, X
  DEY
  DEX
  BPL -
	JMP PauseTitlecardLoop
