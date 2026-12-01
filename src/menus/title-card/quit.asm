QuitTitleCard:
  JSR BlackOutDSTPaletterBuffer
  LDA #FadeOut
  JMP ColorFade ; RTS will exit the menu section in the colorfade func

QuitPauseScreen:
;  JSR BlackOutDSTPaletterBuffer
;  LDA #FadeOut
;  JMP ColorFade ; RTS will exit the menu section in the colorfade func

  JSR WaitForNMI_TurnOffPPU
  JMP LoadWorldCHRBanks
