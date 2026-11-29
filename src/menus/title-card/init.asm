InitTitleCard:	
  JSR WaitForNMI_TurnOffPPU

	JSR DisableNMI

	; Set the scrolling mirror over to the right side...
	; This Isn't quiiite correct, and causes a bunch of
	; crud to show on the very left pixel -- residue
	; from the character select screen
;	LDA #$FF
;	STA PPUScrollXMirror
	JSR ChangeTitleCardCHR

; Flip who is playing here! If we are playing with the traditional mode
TraditionalPlayerSwap:
  LDA GamePlayMode
  CMP #kTraditionalMode
  BNE SetCurrentCharacterCard
  LDA CurrentPlayer
  EOR #$01
  STA CurrentPlayer

SetCurrentCharacterCard:
  LDY CurrentPlayer
  LDA CurrentcharacterPOne, Y ; Added setter here, BUG BUG check in the future if this cover all cases
  STA CurrentCharacter

	JSR CopyGeneralData_Mutable

	JSR EnableNMI

	JSR HideAllSprites

	JSR WaitForNMI

	LDA #ScreenUpdateBuffer_TitleCard
	STA ScreenUpdateIndex

	JSR WaitForNMI

;	LDA #ScreenUpdateBuffer_TitleCardLeftover
;	STA ScreenUpdateIndex
;	JSR WaitForNMI

	JSR DrawTitleCardWorldImage ; TODO unroll change?

  JSR DisplayLevelTitleCardText
;  LDY #$25
;  LDX #$48
;  JSR PrintExtraLifeTextTitleCard

	JSR WaitForNMI_TurnOnPPU

	LDY #$1F
DisplayLevelTitleCardAndMore_TitleCardPaletteLoop:
	LDA TitleCardPalettes, Y
	STA PaletteFadeOutBuffer, Y
	DEY
	BPL DisplayLevelTitleCardAndMore_TitleCardPaletteLoop

  LDA #RTS_OPCODE ; TODO check if RTS is already set...
  STA FadeOptionalFuncOP

  LDA #FadeIn
  JSR ColorFade

	JSR RestorePlayerToFullHealth

	; Pause for the title card
	LDA #$50
  JSR DelayFrames
