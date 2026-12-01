;
; Setup the base title card drawing here. All variations of the title card should call this!
;
SetupBaseInitTitleCard:
	LDA #Stack100_Menu
	STA StackArea

  JSR WaitForNMI_TurnOffPPU

	JSR DisableNMI

	JSR ChangeTitleCardCHR

	JSR EnableNMI

	JSR HideAllSprites

  LDA #ScreenUpdateBuffer_TitleCard
	STA ScreenUpdateIndex

	JSR WaitForNMI

  JSR DisplayLevelTitleCardText

  JMP WaitForNMI

; Color Fade in for the title card. Should be used by all title card.
SetupColorFadeInTitleCard:
	LDY #$1F
DisplayLevelTitleCardAndMore_TitleCardPaletteLoop:
	LDA TitleCardPalettes, Y
	STA PaletteFadeOutBuffer, Y
	DEY
	BPL DisplayLevelTitleCardAndMore_TitleCardPaletteLoop

  LDA #RTS_OPCODE ; TODO check if RTS is already set...
  STA FadeOptionalFuncOP

  LDA #FadeIn
  JMP ColorFade

; --------------------------------------------------------------------
PauseTitleCardInit:
	JSR WaitForNMI_TurnOffPPU ; Remove when the gameplay fade?

	JSR StashScreenScrollPosition
	JSR ResetScreenForTitleCard
  JSR EnableNMI
  JSR SetupBaseInitTitleCard

  JSR SetupColorFadeInTitleCard

  LDA CardScreenUpdateIndex
	STA ScreenUpdateIndex
	JSR WaitForNMI

  ; used when running sound queues
	LDA #Stack100_Pause
	STA StackArea

  JMP PauseTitlecardLoop

TitleCardRespawn:
  JSR ResetScreenForTitleCard
  JSR EnableNMI

  JSR SetupBaseInitTitleCard
  JSR CopyGeneralData_Mutable
  JSR DrawTitleCardWorldImage ; TODO unroll change?
  JSR RestorePlayerToFullHealth
  JSR SetupColorFadeInTitleCard
  JMP InitTitleCard

TitleCardAfterCharSelect:
  JSR SetupBaseInitTitleCard

	JSR CopyGeneralData_Mutable

	JSR DrawTitleCardWorldImage ; TODO unroll change?

	JSR RestorePlayerToFullHealth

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
  
  JSR SetupColorFadeInTitleCard

InitTitleCard:
  LDA #$50
  JSR DelayFrames
