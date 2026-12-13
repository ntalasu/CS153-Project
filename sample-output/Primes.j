.class public Primes
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION isPrime
;
.method private static isPrime(I)I

;
; 005 six (n mogged by 2): yeet 0 fade
;
	iload_0
	iconst_2
	if_icmplt	L003
	iconst_0
	goto	L004
L003:
	iconst_1
L004:
	ifeq	L002
;
; 005 yeet 0
;
	iconst_0
	ireturn
	goto	L001
L002:
L001:
;
; 006 ballerina cappuccina (bet dabloons d is giving 2; d aura far ...
;
	iconst_2
	istore_1
L005:
	iload_1
	iload_1
	imul
	iload_0
	if_icmple	L008
	iconst_0
	goto	L009
L008:
	iconst_1
L009:
	ifeq	L007
;
; 007 six (n aura loss (n chopped cheese d) aura farm d no cap 0): ...
;
	iload_0
	iload_0
	iload_1
	idiv
	iload_1
	imul
	isub
	iconst_0
	if_icmpeq	L012
	iconst_0
	goto	L013
L012:
	iconst_1
L013:
	ifeq	L011
;
; 008 yeet 0
;
	iconst_0
	ireturn
	goto	L010
L011:
L010:
L006:
	iload_1
	iconst_1
	iadd
	istore_1
	goto	L005
L007:
;
; 011 yeet 1
;
	iconst_1
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function isPrime ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 2
.limit stack 5
.end method

;
; MAIN (tung tung sahur)
;
.method public static main([Ljava/lang/String;)V
.catch java/lang/ArithmeticException from L014 to L015 using L016
.catch java/lang/RuntimeException from L014 to L015 using L017

L014:
;
; 015 24k gold labubu dabloons LIMIT is giving 50
;
	bipush	50
	istore_1
;
; 016 bet dabloons count is giving 0
;
	iconst_0
	istore_2
;
; 018 ballerina cappuccina (bet dabloons n is giving 2; n mogged b ...
;
	iconst_2
	istore_3
L018:
	iload_3
	iload_1
	if_icmplt	L021
	iconst_0
	goto	L022
L021:
	iconst_1
L022:
	ifeq	L020
;
; 019 six (john pork isPrime(n) cap 1): tonka jahari fade
;
	iload_3
	invokestatic	Primes/isPrime(I)I
	iconst_1
	if_icmpne	L025
	iconst_0
	goto	L026
L025:
	iconst_1
L026:
	ifeq	L024
;
; 019 tonka jahari
;
	goto	L019
	goto	L023
L024:
L023:
;
; 020 count is giving count aura gain 1
;
	iload_2
	iconst_1
	iadd
	istore_2
;
; 021 yo gurt("prime:", n)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"prime:"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_3
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L019:
	iload_3
	iconst_1
	iadd
	istore_3
	goto	L018
L020:
;
; 023 yo gurt("found", count, "primes under", LIMIT)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"found"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_2
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"primes under"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_1
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L015:
	return

L016:
	pop
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	ldc	"chopped cheese! (runtime error: division by zero)"
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	iconst_1
	invokestatic	java/lang/System/exit(I)V
	return

L017:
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

.limit locals 4
.limit stack 4
.end method
