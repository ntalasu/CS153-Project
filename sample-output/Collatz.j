.class public Collatz
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION steps
;
.method private static steps(I)I

;
; 004 bet dabloons count is giving 0
;
	iconst_0
	istore_1
;
; 005 tralalero tralala (n cap 1): ...
;
L001:
	iload_0
	iconst_1
	if_icmpne	L003
	iconst_0
	goto	L004
L003:
	iconst_1
L004:
	ifeq	L002
;
; 006 six (n aura loss (n chopped cheese 2) aura farm 2 no cap 0): ...
;
	iload_0
	iload_0
	iconst_2
	idiv
	iconst_2
	imul
	isub
	iconst_0
	if_icmpeq	L007
	iconst_0
	goto	L008
L007:
	iconst_1
L008:
	ifeq	L006
;
; 007 n is giving n chopped cheese 2
;
	iload_0
	iconst_2
	idiv
	istore_0
	goto	L005
L006:
;
; 010 n is giving 3 aura farm n aura gain 1
;
	iconst_3
	iload_0
	imul
	iconst_1
	iadd
	istore_0
L005:
;
; 012 count is giving count aura gain 1
;
	iload_1
	iconst_1
	iadd
	istore_1
	goto	L001
L002:
;
; 014 yeet count
;
	iload_1
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function steps ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 2
.limit stack 5
.end method

;
; MAIN (tung tung sahur)
;
.method public static main([Ljava/lang/String;)V
.catch java/lang/ArithmeticException from L009 to L010 using L011
.catch java/lang/RuntimeException from L009 to L010 using L012

L009:
;
; 018 bet dabloons best is giving 1
;
	iconst_1
	istore_1
;
; 019 bet dabloons bestSteps is giving 0
;
	iconst_0
	istore_2
;
; 020 ballerina cappuccina (bet dabloons n is giving 1; n lowk mog ...
;
	iconst_1
	istore_3
L013:
	iload_3
	bipush	30
	if_icmple	L016
	iconst_0
	goto	L017
L016:
	iconst_1
L017:
	ifeq	L015
;
; 021 bet dabloons s is giving john pork steps(n)
;
	iload_3
	invokestatic	Collatz/steps(I)I
	istore	4
;
; 022 six (s mogging bestSteps): ...
;
	iload	4
	iload_2
	if_icmpgt	L020
	iconst_0
	goto	L021
L020:
	iconst_1
L021:
	ifeq	L019
;
; 023 best is giving n
;
	iload_3
	istore_1
;
; 024 bestSteps is giving s
;
	iload	4
	istore_2
	goto	L018
L019:
L018:
L014:
	iload_3
	iconst_1
	iadd
	istore_3
	goto	L013
L015:
;
; 027 yo gurt("longest chain under 30 starts at", best, "with", be ...
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"longest chain under 30 starts at"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_1
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"with"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_2
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"steps"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L010:
	return

L011:
	pop
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	ldc	"chopped cheese! (runtime error: division by zero)"
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	iconst_1
	invokestatic	java/lang/System/exit(I)V
	return

L012:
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

.limit locals 5
.limit stack 4
.end method
