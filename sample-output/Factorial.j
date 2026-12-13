.class public Factorial
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION fact
;
.method private static fact(I)I

;
; 005 six (n lowk mogged by 1): ...
;
	iload_0
	iconst_1
	if_icmple	L003
	iconst_0
	goto	L004
L003:
	iconst_1
L004:
	ifeq	L002
;
; 006 yeet 1
;
	iconst_1
	ireturn
	goto	L001
L002:
L001:
;
; 008 yeet n aura farm john pork fact(n aura loss 1)
;
	iload_0
	iload_0
	iconst_1
	isub
	invokestatic	Factorial/fact(I)I
	imul
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function fact ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 1
.limit stack 5
.end method

;
; FUNCTION greet
;
.method private static greet(Ljava/lang/String;I)Ljava/lang/String;

;
; 012 bet chat result is giving ""
;
	ldc	""
	astore_2
;
; 013 bet dabloons i is giving 0
;
	iconst_0
	istore_3
;
; 014 tralalero tralala (i mogged by times): ...
;
L005:
	iload_3
	iload_1
	if_icmplt	L007
	iconst_0
	goto	L008
L007:
	iconst_1
L008:
	ifeq	L006
;
; 015 result is giving result aura gain "hey " aura gain name aura ...
;
	aload_2
	ldc	"hey "
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	aload_0
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	ldc	"! "
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	astore_2
;
; 016 i is giving i + 1
;
	iload_3
	iconst_1
	iadd
	istore_3
	goto	L005
L006:
;
; 018 yeet result
;
	aload_2
	areturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function greet ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 4
.limit stack 5
.end method

;
; FUNCTION shout
;
.method private static shout(Ljava/lang/String;)V

;
; 022 yo gurt("SHOUT:", msg)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"SHOUT:"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	aload_0
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 023 yeet
;
	return

	return

.limit locals 1
.limit stack 4
.end method

;
; MAIN (tung tung sahur)
;
.method public static main([Ljava/lang/String;)V
.catch java/lang/ArithmeticException from L009 to L010 using L011
.catch java/lang/RuntimeException from L009 to L010 using L012

L009:
;
; 027 24k gold labubu dabloons MAX is giving 6
;
	bipush	6
	istore_1
;
; 028 bet dabloons k is giving 1
;
	iconst_1
	istore_2
;
; 029 tralalero tralala (k lowk mogged by MAX): ...
;
L013:
	iload_2
	iload_1
	if_icmple	L015
	iconst_0
	goto	L016
L015:
	iconst_1
L016:
	ifeq	L014
;
; 030 yo gurt(k, "! =", john pork fact(k))
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	iload_2
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"! ="
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_2
	invokestatic	Factorial/fact(I)I
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 031 k is giving k aura gain 1
;
	iload_2
	iconst_1
	iadd
	istore_2
	goto	L013
L014:
;
; 035 yo gurt(2 + 3 aura farm 4, (2 aura gain 3) * 4, 20 chopped c ...
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	iconst_2
	iconst_3
	iconst_4
	imul
	iadd
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iconst_2
	iconst_3
	iadd
	iconst_4
	imul
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	bipush	20
	iconst_3
	idiv
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iconst_5
	ineg
	iconst_2
	iadd
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 038 bet dabloons score is giving 75
;
	bipush	75
	istore_3
;
; 039 six (score lowk mogging 90): yo gurt("A") fade seven six (sc ...
;
	iload_3
	bipush	90
	if_icmpge	L019
	iconst_0
	goto	L020
L019:
	iconst_1
L020:
	ifeq	L018
;
; 039 yo gurt("A")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"A"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	goto	L017
L018:
	iload_3
	bipush	70
	if_icmpge	L022
	iconst_0
	goto	L023
L022:
	iconst_1
L023:
	ifeq	L021
;
; 039 yo gurt("C or B")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"C or B"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
	goto	L017
L021:
;
; 039 yo gurt("F")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"F"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L017:
;
; 042 ballerina cappuccina (bet dabloons j is giving 0; j mogged b ...
;
	iconst_0
	istore	4
L024:
	iload	4
	bipush	10
	if_icmplt	L027
	iconst_0
	goto	L028
L027:
	iconst_1
L028:
	ifeq	L026
;
; 043 six (j == 2): tonka jahari fade
;
	iload	4
	iconst_2
	if_icmpeq	L031
	iconst_0
	goto	L032
L031:
	iconst_1
L032:
	ifeq	L030
;
; 043 tonka jahari
;
	goto	L025
	goto	L029
L030:
L029:
;
; 044 six (j no cap 5): ohio fade
;
	iload	4
	iconst_5
	if_icmpeq	L035
	iconst_0
	goto	L036
L035:
	iconst_1
L036:
	ifeq	L034
;
; 044 ohio
;
	goto	L026
	goto	L033
L034:
L033:
;
; 045 yo gurt("j =", j)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"j ="
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload	4
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
L025:
	iload	4
	iconst_1
	iadd
	istore	4
	goto	L024
L026:
;
; 049 bet chat a is giving "apple"
;
	ldc	"apple"
	astore	5
;
; 050 bet chat b
;
	ldc	""
	astore	6
;
; 051 b is giving "banana"
;
	ldc	"banana"
	astore	6
;
; 052 yo gurt(a aura gain b, a no cap "apple", a cap b, a mogged b ...
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	aload	5
	aload	6
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	aload	5
	ldc	"apple"
	invokevirtual	java/lang/String/equals(Ljava/lang/Object;)Z
	invokevirtual	java/lang/StringBuilder/append(Z)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	aload	5
	aload	6
	invokevirtual	java/lang/String/equals(Ljava/lang/Object;)Z
	iconst_1
	ixor
	invokevirtual	java/lang/StringBuilder/append(Z)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	aload	5
	aload	6
	invokevirtual	java/lang/String/compareTo(Ljava/lang/String;)I
	iflt	L037
	iconst_0
	goto	L038
L037:
	iconst_1
L038:
	invokevirtual	java/lang/StringBuilder/append(Z)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 053 yo gurt(john pork greet("chat", 2))
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"chat"
	iconst_2
	invokestatic	Factorial/greet(Ljava/lang/String;I)Ljava/lang/String;
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 054 john pork shout("tralalero")
;
	ldc	"tralalero"
	invokestatic	Factorial/shout(Ljava/lang/String;)V
;
; 055 john pork fact(3)
;
	iconst_3
	invokestatic	Factorial/fact(I)I
	pop
;
; 056 yo gurt()
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 057 yo gurt("done", 3 mogging 2)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"done"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iconst_3
	iconst_2
	if_icmpgt	L039
	iconst_0
	goto	L040
L039:
	iconst_1
L040:
	invokevirtual	java/lang/StringBuilder/append(Z)Ljava/lang/StringBuilder;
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

.limit locals 7
.limit stack 6
.end method
