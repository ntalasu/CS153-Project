.class public Pattern
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION repeat
;
.method private static repeat(Ljava/lang/String;I)Ljava/lang/String;

;
; 004 bet chat out is giving ""
;
	ldc	""
	astore_2
;
; 005 ballerina cappuccina (bet dabloons i is giving 0; i mogged b ...
;
	iconst_0
	istore_3
L001:
	iload_3
	iload_1
	if_icmplt	L004
	iconst_0
	goto	L005
L004:
	iconst_1
L005:
	ifeq	L003
;
; 006 out is giving out aura gain s
;
	aload_2
	aload_0
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	astore_2
L002:
	iload_3
	iconst_1
	iadd
	istore_3
	goto	L001
L003:
;
; 008 yeet out
;
	aload_2
	areturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function repeat ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 4
.limit stack 5
.end method

;
; MAIN (tung tung sahur)
;
.method public static main([Ljava/lang/String;)V
.catch java/lang/ArithmeticException from L006 to L007 using L008
.catch java/lang/RuntimeException from L006 to L007 using L009

L006:
;
; 012 24k gold labubu dabloons ROWS is giving 5
;
	iconst_5
	istore_1
;
; 013 ballerina cappuccina (bet dabloons r is giving 1; r lowk mog ...
;
	iconst_1
	istore_2
L010:
	iload_2
	iload_1
	if_icmple	L013
	iconst_0
	goto	L014
L013:
	iconst_1
L014:
	ifeq	L012
;
; 014 yo gurt(john pork repeat(" ", ROWS aura loss r) aura gain jo ...
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	" "
	iload_1
	iload_2
	isub
	invokestatic	Pattern/repeat(Ljava/lang/String;I)Ljava/lang/String;
	ldc	"*"
	iconst_2
	iload_2
	imul
	iconst_1
	isub
	invokestatic	Pattern/repeat(Ljava/lang/String;I)Ljava/lang/String;
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L011:
	iload_2
	iconst_1
	iadd
	istore_2
	goto	L010
L012:
L007:
	return

L008:
	pop
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	ldc	"chopped cheese! (runtime error: division by zero)"
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	iconst_1
	invokestatic	java/lang/System/exit(I)V
	return

L009:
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

.limit locals 3
.limit stack 7
.end method
