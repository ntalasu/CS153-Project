.class public PassByValue
.super java/lang/Object

.method public <init>()V
	aload_0
	invokespecial	java/lang/Object/<init>()V
	return

.limit locals 1
.limit stack 3
.end method

;
; FUNCTION glowUp
;
.method private static glowUp(ILjava/lang/String;)V

;
; 005 aura is giving aura aura gain 1000
;
	iload_0
	sipush	1000
	iadd
	istore_0
;
; 006 name is giving name aura gain " (glowed up)"
;
	aload_1
	ldc	" (glowed up)"
	invokevirtual	java/lang/String/concat(Ljava/lang/String;)Ljava/lang/String;
	astore_1
;
; 007 yo gurt("inside glowUp:", name, "has", aura, "aura")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"inside glowUp:"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	aload_1
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"has"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_0
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"aura"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 008 yeet
;
	return

	return

.limit locals 2
.limit stack 4
.end method

;
; FUNCTION doubled
;
.method private static doubled(I)I

;
; 012 n is giving n aura farm 2
;
	iload_0
	iconst_2
	imul
	istore_0
;
; 013 yeet n
;
	iload_0
	ireturn

	new	java/lang/RuntimeException
	dup
	ldc	"sussy baka: function doubled ended without a yeet"
	invokespecial	java/lang/RuntimeException/<init>(Ljava/lang/String;)V
	athrow

.limit locals 1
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
; 017 bet dabloons aura is giving 67
;
	bipush	67
	istore_1
;
; 018 bet chat name is giving "quandale"
;
	ldc	"quandale"
	astore_2
;
; 020 john pork glowUp(aura, name)
;
	iload_1
	aload_2
	invokestatic	PassByValue/glowUp(ILjava/lang/String;)V
;
; 021 yo gurt("after glowUp:", name, "has", aura, "aura")
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"after glowUp:"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	aload_2
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"has"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_1
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	"aura"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
;
; 024 aura is giving john pork doubled(aura)
;
	iload_1
	invokestatic	PassByValue/doubled(I)I
	istore_1
;
; 025 yo gurt("after doubled:", aura)
;
	getstatic	java/lang/System/out Ljava/io/PrintStream;
	new	java/lang/StringBuilder
	dup
	invokespecial	java/lang/StringBuilder/<init>()V
	ldc	"after doubled:"
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	ldc	" "
	invokevirtual	java/lang/StringBuilder/append(Ljava/lang/String;)Ljava/lang/StringBuilder;
	iload_1
	invokevirtual	java/lang/StringBuilder/append(I)Ljava/lang/StringBuilder;
	invokevirtual	java/lang/StringBuilder/toString()Ljava/lang/String;
	invokevirtual	java/io/PrintStream/println(Ljava/lang/String;)V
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

.limit locals 3
.limit stack 4
.end method
