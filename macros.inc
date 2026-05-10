; Minimal macros for this project (mWrite only).
; Full Irvine Macros.inc ships with Kip Irvine's Irvine32 library.

mWrite MACRO text:REQ
LOCAL string
 .data
 string BYTE text,0
 .code
 push edx
 mov edx,OFFSET string
 call WriteString
 pop edx
ENDM
