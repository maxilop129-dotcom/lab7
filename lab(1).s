# lab.s: write your four assembly functions here (Parts A1, A2, B1, B2).
#
# How a function gets its inputs and gives back its answer:
#   first argument   arrives in  %edi
#   second argument  arrives in  %esi
#   return value     put it in   %eax, then run  ret
# You may also use %ecx and %edx for anything you like.
#
# Use only mov, add, cmp, jumps and ret.
# Every label in this file needs a different name, so start each one with
# the function's name (for example, max2_done, ticket_senior).
#
# Each function below starts out returning 0. Replace the TODO lines with
# your code, and keep the ret at the end.
#
# Build and test:
#   gcc -Wall -o tests tests.c lab.s mystery.s mystery.c
#   ./tests

# ---------------------------------------------------------------------
# Part A1: the bigger one
#
#   int max2(int x, int y) {
#       if (x > y) {
#           y = x;
#       }
#       return y;
#   }
#
#   x arrives in %edi, y arrives in %esi.
# ---------------------------------------------------------------------
    .globl max2
max2:
    cmpl %esi, %edi      # x compared to y (computes x - y)
    jle  done            # x <= y: skip the assignment
    movl %edi, %esi      # y = x
done:
    movl %esi, %eax      # return y
    ret
# ---------------------------------------------------------------------
# Part A2: movie tickets
#
#   int ticket_price(int age) {
#       int price;
#       if (age < 12) {
#           price = 5;          // child
#       } else if (age < 65) {
#           price = 12;         // adult
#       } else {
#           price = 7;          // senior
#       }
#       return price;
#   }
#
#   age arrives in %edi. Put the price straight into %eax.
# ---------------------------------------------------------------------
.globl ticket_price
ticket_price:
    cmpl $12, %eax          # compare age with 12
    jl   child              # if age < 12
    cmpl $65, %eax          # compare age with 65
    jl   adult              # else if age < 65
    movl $7, %edx           # else: senior
    jmp  done
child:
    movl $5, %edx
    jmp  done
adult:
    movl $12, %edx
done:
    ret
# ---------------------------------------------------------------------
# Part B1: multiplying without multiplying
#
#   int multiply(int x, int n) {
#       int y = 0;
#       int i = 0;
#       while (i < n) {
#           y = y + x;
#           i = i + 1;
#       }
#       return y;
#   }
#
#   x arrives in %edi, n arrives in %esi.
#   Keep y in %eax (so it's already the return value) and i in %ecx.
# ---------------------------------------------------------------------
    .globl multiply
multiply:
    movl    $0, %eax        # y = 0
    movl    $0, %ecx        # i = 0
    jmp     multiply_test
loop:
    addl    %edi, %eax      
    addl    $1, %ecx        
test:
    cmpl    %esi, %ecx      # compare i with n
    jl      multiply_loop   # keep going while i < n
    ret
# ---------------------------------------------------------------------
# Part B2: Fibonacci
#
#   Each Fibonacci number is the sum of the two before it:
#   0, 1, 1, 2, 3, 5, 8, ...  This returns the first one that is
#   limit or more.
#
#   int fib_at_least(int limit) {
#       int x = 0;
#       int y = 1;
#       while (y < limit) {
#           int z = x + y;      // the next number
#           x = y;              // slide both along by one
#           y = z;
#       }
#       return y;
#   }
#
#   limit arrives in %edi.
#   Keep x in %ecx, y in %eax (the return value) and z in %edx.
# ---------------------------------------------------------------------
    .globl fib_at_least
fib_at_least:
    movl    $0, %ecx        # x = 0
    movl    $1, %eax        # y = 1
    jmp     whileCondition

insideLoop:
    movl    %ecx, %edx      # z = x
    addl    %eax, %edx      # z = x + y
    movl    %eax, %ecx      # x = y
    movl    %edx, %eax      # y = z

whileCondition:
    cmpl    %edi, %eax      # compare y with limit
    jl      insideLoop      # while y < limit
    ret
# (This last line just tells the linker this file needs nothing special.)
    .section .note.GNU-stack,"",@progbits
