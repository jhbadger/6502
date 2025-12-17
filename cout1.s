;; Program to demonstrate COUT routine at $FDED

TEXT	EQU	$FB39		;Reset text window
TABV	EQU	$FB5B		;Complete vtab, using contents of 'A'
MONBELL	EQU	$FBE4		;random bell noise!
HOME    EQU	$FC58		;Clear text window
WAIT	EQU	$FCA8		;delay routine
CROUT	EQU	$FD8E		;Print a CR
PRBYTE	EQU	$FDDA		;Print 'A' as a hex number
PRHEX	EQU	$FDE3		;as above, but bits 0-3 only
COUT	EQU	$FDED		;Monitor char out
MOVE	EQU	$FE2C		;memory move routine
INVERSE	EQU	$FE80		;Print in inverse
NORMAL	EQU	$FE84		;Normal print

	ORG	$0300
	TYP	B
	DSK	cout1

	jsr	HOME
START	lda	#"A"
	jsr	COUT
	lda	#"P"
	jsr	COUT
	jsr	COUT
	lda	#"L"
	jsr	COUT
	lda	#"E"
	jsr	COUT
	lda #" "
	jsr COUT
	lda #"]"
	jsr	COUT
	lda #"["
	jsr COUT
	lda #"+"
	jsr COUT
	lda #" "
	jsr COUT
	jsr COUT
	jmp	START
	rts
