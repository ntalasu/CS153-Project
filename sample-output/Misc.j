.class public Misc
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION fib
;
.method private static fib(I)I

;
; 022 six (n mogged by 2): yeet n fade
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
; 022 yeet n
;
	iload_0
	ireturn
	goto	L001
L002:
L001:
;
; 023 yeet john pork fib(n - 1) + john pork fib(n - 2)
;
	iload_0
	iconst_1
	isub
	invokestatic	Misc/fib(I)I
	iload_0
	iconst_2
	isub
	invokestatic	Misc/fib(I)I
	iadd
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function fib ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 1
.limit stack 5
.end method

;
; MAIN (tung tung sahur)
;
.method public static main([Ljava/lang/String;)V
.catch java/lang/ArithmeticException from L005 to L006 using L007
.catch java/lang/RuntimeException from L005 to L006 using L008

L005:
;
; 005 yo gurt("tabs\tand \"quotes\"")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"tabs\tand \"quotes\""
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 006 bet dabloons i is giving 0
;
	iconst_0
	istore_1
;
; 007 tralalero tralala (i mogged by 3): ...
;
L009:
	iload_1
	iconst_3
	if_icmplt	L011
	iconst_0
	goto	L012
L011:
	iconst_1
L012:
	ifeq	L010
;
; 008 bet dabloons j is giving 0
;
	iconst_0
	istore_2
;
; 009 tralalero tralala (1 == 1): ...
;
L013:
	iconst_1
	iconst_1
	if_icmpeq	L015
	iconst_0
	goto	L016
L015:
	iconst_1
L016:
	ifeq	L014
;
; 010 six (j lowk mogging i): ohio fade
;
	iload_2
	iload_1
	if_icmpge	L019
	iconst_0
	goto	L020
L019:
	iconst_1
L020:
	ifeq	L018
;
; 010 ohio
;
	goto	L014
	goto	L017
L018:
L017:
;
; 011 j is giving j + 1
;
	iload_2
	iconst_1
	iadd
	istore_2
	goto	L013
L014:
;
; 013 yo gurt("i", i, "j", j)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"i"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_1
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"j"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_2
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 014 i is giving i + 1
;
	iload_1
	iconst_1
	iadd
	istore_1
	goto	L009
L010:
;
; 016 yo gurt(john pork fib(15))
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	bipush	15
	invokestatic	Misc/fib(I)I
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 017 skibidi
;
	iconst_0
	invokestatic	java/lang/System/exit(I)V
;
; 018 yo gurt("unreachable after skibidi")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"unreachable after skibidi"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L006:
	return

L007:
	pop
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	ldc	"chopped cheese! (runtime error: division by zero)"
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	iconst_1
	invokestatic	java/lang/System/exit(I)V
	return

L008:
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
.limit stack 4
.end method
