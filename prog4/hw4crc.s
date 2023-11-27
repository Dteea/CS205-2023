# Doney Tran
# Program 3

# This assembly file replaces the given crc and hw3. A crc is code that checks for errors in sent and recieved data. This is an implementation of a CRC-8 algorithm.

# Cyclic Redundancy Check: take something like "cat" -> turn it into 0's and 1's -> pad it with the bits of your divisor - 1 -> take that long string of bits and divide it by that magic number until you get a remainder -> replace the padded 0's in your long string of bits -> if you divide that number by the magic number and that remainder is zero, horray!! no errors! :)

# Registers
# rax, rbx, rcx, rdx, rdi, rsi, (pointers) rbp, rsp (64 bit)
#di si d c 8 9, argument 1,2,3....


#Functions in crc.c
.global crcInit
.global crcFast
.local crcTable


.text

# Void type 
# local variables are char remainder, int dividend and char bit
# If time permits, rewrite loop logic, make it follow more of line by line instead of a bunch of jumps
crcInit:
	# r10 = dividend, r11 = bit, al = remainder, r13 = pointer to crcTable, r14 = cmov
	xor %rax, %rax
	xor %r10, %r10 
	xor %r11, %r11
	xor %r12, %r12
	movb $8, %r11b
	mov $crcTable, %r13

	# Remainder loop
	# Dividend < 256
	loop1Condition:
		cmp $256, %r10 
		jl forloop1 
		ret	

	forloop1:
		movl %r10d, %eax
		#movl %eax, %r14d
		jmp loop2Condition 


	#Bit loop
	# Bit > 0
	loop2Condition:
		cmpb $0, %r11b
		jg forloop2
		jmp store 

	forloop2:
		# & the remainder (%al) with the polynomial d5
		xor %r14, %r14
		testb $128, %al 		
		cmovnz POLYNOMIAL, %r14
		shlb $1, %al
		xorb %r14b, %al

		dec %r11
		jmp loop2Condition

	store:
		# Move remainder into crcTable's current index location 
		movb $8, %r11b
		movb %al, (%r13, %r10, 1)
		inc %r10
		jmp loop1Condition


# Char type, returns a char named remainder
# Pass in char * message as arg 1 and long nBytes as arg 2 (rdi, rsi)
# rax, rbx, rcx, rdx, rdi, rsi, (pointers) rbp, rsp (64 bit)
# Let bl be unsigned char data, cl be char remainder, and rdx for long byte, r15 holds pointer to crcTable
crcFast:
	# Clear registers for this function
	xor %rax, %rax
	xor %rbx, %rbx
	xor %rcx, %rcx
	xor %rdx, %rdx
	xor %r15, %r15
	mov $crcTable, %r15

	# byte < nBytes
	condition:
		cmp %rsi, %rdx 
		jl loop	
		movb %cl, %al
		ret
	loop:
		
		xorb (%rdi, %rdx, 1), %cl
		movb %cl, %bl	
		movb (%r15, %rbx, 1), %cl
		inc %rdx
		jmp condition
	

.data
POLYNOMIAL: 
	.byte 0xD5
# Storage for a char array
.comm crcTable 256 
