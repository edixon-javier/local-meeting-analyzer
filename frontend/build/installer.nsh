; build/installer.nsh
; Incluido automáticamente por electron-builder en el instalador NSIS.
; Antes de instalar/actualizar o desinstalar, cierra el backend de Python si quedó abierto
; (p. ej. tras un cierre inesperado), para que meeting-backend.exe no bloquee los archivos.

!macro customInit
  nsExec::Exec '"$SYSDIR\taskkill.exe" /f /t /im meeting-backend.exe'
  Pop $0
!macroend

!macro customUnInit
  nsExec::Exec '"$SYSDIR\taskkill.exe" /f /t /im meeting-backend.exe'
  Pop $0
!macroend

; Tras copiar los archivos: lectura para las identidades que usa el sandbox de Chromium
; (ALL APPLICATION PACKAGES, ALL RESTRICTED APPLICATION PACKAGES y RESTRICTED), como tiene por
; defecto "Program Files". En perfiles con permisos personalizados (p. ej. herramientas que añaden
; sus propias ACL a %LOCALAPPDATA%) la instalación por usuario las heredaba sin ellas y los procesos
; GPU/renderizador se cerraban al arrancar (la ventana nunca aparecía). No afecta a otros usuarios.
!macro customInstall
  nsExec::Exec '"$SYSDIR\icacls.exe" "$INSTDIR" /grant *S-1-15-2-1:(OI)(CI)RX *S-1-15-2-2:(OI)(CI)RX *S-1-5-12:(OI)(CI)RX /T /Q'
  Pop $0
!macroend
