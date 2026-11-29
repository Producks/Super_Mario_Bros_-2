QuitTitleCard:
  JSR BlackOutDSTPaletterBuffer
  LDA #FadeOut
  JMP ColorFade ; RTS will exit the menu section in the colorfade func
