.class public FizzBuzz
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION mod
;
.method private static mod(II)I

;
; 005 yeet a aura loss (a chopped cheese b) aura farm b
;
	iload_0
	iload_0
	iload_1
	idiv
	iload_1
	imul
	isub
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function mod ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 2
.limit stack 5
.end method

;
; MAIN (tung tung sahur)
;
.method public static main([Ljava/lang/String;)V
.catch java/lang/ArithmeticException from L001 to L002 using L003
.catch java/lang/RuntimeException from L001 to L002 using L004

L001:
;
; 009 ballerina cappuccina (bet dabloons i is giving 1; i lowk mog ...
;
	iconst_1
	istore_1
L005:
	iload_1
	bipush	30
	if_icmple	L008
	iconst_0
	goto	L009
L008:
	iconst_1
L009:
	ifeq	L007
;
; 010 six (john pork mod(i, 15) no cap 0): ...
;
	iload_1
	bipush	15
	invokestatic	FizzBuzz/mod(II)I
	iconst_0
	if_icmpeq	L012
	iconst_0
	goto	L013
L012:
	iconst_1
L013:
	ifeq	L011
;
; 011 yo gurt("skibidi fizzbuzz")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"skibidi fizzbuzz"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	goto	L010
L011:
	iload_1
	iconst_3
	invokestatic	FizzBuzz/mod(II)I
	iconst_0
	if_icmpeq	L015
	iconst_0
	goto	L016
L015:
	iconst_1
L016:
	ifeq	L014
;
; 014 yo gurt("fizz")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"fizz"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	goto	L010
L014:
	iload_1
	iconst_5
	invokestatic	FizzBuzz/mod(II)I
	iconst_0
	if_icmpeq	L018
	iconst_0
	goto	L019
L018:
	iconst_1
L019:
	ifeq	L017
;
; 017 yo gurt("buzz")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"buzz"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	goto	L010
L017:
;
; 020 yo gurt(i)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	iload_1
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L010:
L006:
	iload_1
	iconst_1
	iadd
	istore_1
	goto	L005
L007:
L002:
	return

L003:
	pop
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	ldc	"chopped cheese! (runtime error: division by zero)"
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	iconst_1
	invokestatic	java/lang/System/exit(I)V
	return

L004:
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

.limit locals 2
.limit stack 4
.end method
