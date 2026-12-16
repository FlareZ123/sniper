#!/usr/bin/env python3
"""Exact 27-vertex golden-ratio imaginary-root witness. Standard library only."""
A=[38322174,30441469,85131259,36683767,53264367,44941279,
   16809919,44351359,48840447,37584383,7126015,111917055,
   117878783,36478975,115573318,50166973,85117736,32856076,
   116045496,120893241,82543110,119467960,118932739,85379490,
   116068438,23919545,33380356]
n=len(A)
assert n==27
assert all(0<=a<1<<n and not(a>>i&1) for i,a in enumerate(A))
assert all((A[i]>>j&1)==(A[j]>>i&1) for i in range(n) for j in range(n))
C=[0]*(n+1)
def rec(S,k):
    C[k]+=1
    while S:
        b=S&-S
        S-=b
        v=b.bit_length()-1
        rec(S&A[v],k+1)
rec((1<<n)-1,0)
while not C[-1]: C.pop()
Q=[1,27,218,716,1184,1181,763,324,88,14,1]
assert C==[1,27,221,797,1839,3356,4533,4583,3561,2167,1028,366,91,14,1]
assert C==[sum(Q[i-j]*v for j,v in enumerate([1,0,3,0,1]) if 0<=i-j<len(Q)) for i in range(len(Q)+4)]
print("PASS: 27 vertices, exact clique vector",C)
