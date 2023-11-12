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
# TODO: Clean up, def can simplify logic + remove clutter if time permits
crcInit:
	# TEMP save how many bytes in the string to a register
	# r10 = dividend, r11 = bit, al = remainder, r13 = pointer to crcTable
	xor %r10, %r10 
	xor %r11, %r11
	mov $8, %r11

	mov $crcTable, %r13

	# Remainder loop
	forloop1:
		movl %r10d, %eax
		jmp forloop2


	store:
		# Move remainder into the location of crcTable's current index
		movb %al, (%r13, %r10, 1)

		# if dividend is less than 256 loop again
		cmp $256, %r10 
		jl incrementLoop
		jmp crcFast

	incrementLoop:
		inc %r10
		jmp forloop1

	# Bit loop
	forloop2:

		test %r11, %r11
		je store	

		# & the remainder (%al) with the polynomial d5
		testb $128, %al 		
		je if
		jne else 		
		
	if:
		shlb $1, %al
		xorb POLYNOMIAL, %al
		dec %r11
		jmp forloop2	
	else:
		shlb $1, %al
		dec %r11
		jmp forloop2	

# Char type, returns a char named remainder
# Pass in char * message as arg 1 and long nBytes as arg 2 (rdi, rsi)
# rax, rbx, rcx, rdx, rdi, rsi, (pointers) rbp, rsp (64 bit)
# Let bl be unsigned char data, cl be char remainder, and rdx for long byte, r15 holds pointer to crcTable
crcFast:
	xor %rbx, %rbx
	xor %rcx, %rcx
	xor %rdx, %rdx
	xor %r15, %r15
	mov $crcTable, %r15
	# rsi does not have the second argument idk why wtf
	condition:
		cmp %rsi, %rdx 
		jl loop	
		ret
	loop:
		
		xorb (%rdi, %rdx, 1), %cl
		movb %cl, %bl	
		movb (%r15, %rdx, 1), %cl
		movb %cl, %al
		inc %rdx
		jmp condition
	

.data
POLYNOMIAL: 
	.byte 0xD5
# Storage for a char array
.comm crcTable 256 
