.class public Digits
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION reverse
;
.method private static reverse(I)I

;
; 004 bet dabloons result is giving 0
;
	iconst_0
	istore_1
;
; 005 tralalero tralala (n mogging 0): ...
;
L001:
	iload_0
	iconst_0
	if_icmpgt	L003
	iconst_0
	goto	L004
L003:
	iconst_1
L004:
	ifeq	L002
;
; 006 result is giving result aura farm 10 aura gain (n aura loss  ...
;
	iload_1
	bipush	10
	imul
	iload_0
	iload_0
	bipush	10
	idiv
	bipush	10
	imul
	isub
	iadd
	istore_1
;
; 007 n is giving n chopped cheese 10
;
	iload_0
	bipush	10
	idiv
	istore_0
	goto	L001
L002:
;
; 009 yeet result
;
	iload_1
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function reverse ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 2
.limit stack 6
.end method

;
; FUNCTION digitSum
;
.method private static digitSum(I)I

;
; 013 six (n mogged by 10): yeet n fade
;
	iload_0
	bipush	10
	if_icmplt	L007
	iconst_0
	goto	L008
L007:
	iconst_1
L008:
	ifeq	L006
;
; 013 yeet n
;
	iload_0
	ireturn
	goto	L005
L006:
L005:
;
; 014 yeet (n aura loss (n chopped cheese 10) aura farm 10) aura g ...
;
	iload_0
	iload_0
	bipush	10
	idiv
	bipush	10
	imul
	isub
	iload_0
	bipush	10
	idiv
	invokestatic	Digits/digitSum(I)I
	iadd
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function digitSum ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 1
.limit stack 5
.end method

;
; FUNCTION vibeCheck
;
.method private static vibeCheck(I)Ljava/lang/String;

;
; 018 six (john pork reverse(n) no cap n): yeet "palindrome, no ca ...
;
	iload_0
	invokestatic	Digits/reverse(I)I
	iload_0
	if_icmpeq	L011
	iconst_0
	goto	L012
L011:
	iconst_1
L012:
	ifeq	L010
;
; 018 yeet "palindrome, no cap"
;
	ldc	"palindrome, no cap"
	areturn
	goto	L009
L010:
L009:
;
; 019 yeet "not a palindrome"
;
	ldc	"not a palindrome"
	areturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function vibeCheck ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 1
.limit stack 5
.end method

;
; MAIN (tung tung sahur)
;
.method public static main([Ljava/lang/String;)V
.catch java/lang/ArithmeticException from L013 to L014 using L015
.catch java/lang/RuntimeException from L013 to L014 using L016

L013:
;
; 023 yo gurt(1234, "reversed is", john pork reverse(1234))
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	sipush	1234
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"reversed is"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	sipush	1234
	invokestatic	Digits/reverse(I)I
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 024 yo gurt("digit sum of 9876 is", john pork digitSum(9876))
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"digit sum of 9876 is"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	sipush	9876
	invokestatic	Digits/digitSum(I)I
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 025 yo gurt(12321, "is", john pork vibeCheck(12321))
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	sipush	12321
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"is"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	sipush	12321
	invokestatic	Digits/vibeCheck(I)Ljava/lang/String;
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 026 yo gurt(67, "is", john pork vibeCheck(67))
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	bipush	67
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"is"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	bipush	67
	invokestatic	Digits/vibeCheck(I)Ljava/lang/String;
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L014:
	return

L015:
	pop
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	ldc	"chopped cheese! (runtime error: division by zero)"
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	iconst_1
	invokestatic	java/lang/System/exit(I)V
	return

L016:
	invokevirtual	java/lang/Throwable/getMessage()Ljava/lang/String;
	invokestatic	java/lang/String/valueOf(Ljava/lang/Object;)Ljava/lang/String;
	ldc	"sussy baka! (runtime error) "
	swap
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	swap
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	iconst_1
	invokestatic	java/lang/System/exit(I)V
	return

.limit locals 1
.limit stack 4
.end method
