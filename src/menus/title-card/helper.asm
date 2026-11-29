; Draws world info for the title card and pause screens
DisplayLevelTitleCardText:
; Dump World and world dot gfx
  LDY #$18
  STY byte_RAM_300
-
  LDA TitleCardText, Y
  STA PPUBuffer_301, Y
  DEY
  BPL -

  LDX CurrentWorld

; World number
	INX
	TXA
	ORA #$D0
	STA PPUBuffer_301 + 21 ; Set world digit

	; Level number
	LDY CurrentWorld
	LDA CurrentLevel
	SEC
	SBC WorldStartingLevel, Y
	STA CurrentLevelRelative
	CLC
	ADC #$D1
	STA PPUBuffer_301 + 23 ; Set level digit

	; Use the difference between the starting level of the next world and this
	; world to determine how many dots to show for the levels in the world.
	LDA WorldStartingLevel + 1, Y
	SEC
	SBC WorldStartingLevel, Y
	STA byte_RAM_3

	; Level dots
	LDX #$00
	LDY #$00
DisplayLevelTitleCardText_DrawLevelDotsLoop:
	LDA #$FD ; other level
	CPX CurrentLevelRelative
	BNE DisplayLevelTitleCardText_DrawLevelDot

	LDA #$F6 ; current level

DisplayLevelTitleCardText_DrawLevelDot:
	STA PPUBuffer_301 + 3, Y
	INY
	INY
	INX
	CPX byte_RAM_3
	BCC DisplayLevelTitleCardText_DrawLevelDotsLoop

; Set correct buffer Y index... Not sure if needed
  LDA byte_RAM_300
  BNE +
  LDA #$18
+
	RTS

;
; args:
; X = x position of the text
; Y = y position of the text
PrintExtraLifeTextTitleCard:
  STX PPUBuffer_301 + 25
  STY PPUBuffer_301 + 24
	LDY #$11
-
  LDA TitleCardExtraLifeText, Y
  STA PPUBuffer_301 + 26, Y ; minus 1 because of the terminating 0 zzz
  DEY
  BPL -
  LDA #$2B
  STA byte_RAM_300
  RTS
