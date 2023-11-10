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

section .text

# Void type 
# local variables are char remainder, int dividend and char bit
crcInit:
	#r10 = dividend, r11 = bit, al = remainder, r13 = pointer to crcTable
	#mov $0, dividend
	#mov $8, bit
	#mov $0, remainder
	xor %r10, %r10 	

	forloop1:
		mov %r10, %al 
		mov $crcTable, %r13

		# Move remainder into the location of crcTable's current index
		mov %al, (%r13, %r10, 1)

		# if dividend is less than 256 loop again
		cmp $256, %r10 
		jl add1
		jmp crcFast

	incrementLoop:
		add $1, %r10
		jmp forloop1

	#bit loop starts here somewhere idk
	forloop2:
			

# Char type, returns a char named remainder
# Pass in char * message as arg 1 and long nBytes as arg 2 (rdi, rsi)
crcFast:



section .data
POLYNOMIAL: 
	.byte 0xD5
# .local remainder, dividend, bit, byte, data
# Storage for a char array
.comm crcTable 256 
