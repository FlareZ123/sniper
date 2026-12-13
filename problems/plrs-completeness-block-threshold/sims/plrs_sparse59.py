#!/usr/bin/env python3
"""Independent literal-startup replay; the all-order proof is analytic/Lean."""
from itertools import product

def literal(c, count):
    h = [1]
    b = [0]
    total = 1
    L = len(c)
    for n in range(1, count):
        total += h[-1]
        h.append(int(n < L) + sum(c[i-1]*h[n-i]
                   for i in range(1, min(n,L)+1)))
        b.append(total-h[-1])
    return h,b

def threshold(L):
    A = (L-2)*(L-3)//2-2
    return min(A,(A+L)//2)

def compositions(total, k):
    if k == 1:
        yield (total,)
    else:
        for i in range(total+1):
            for rest in compositions(total-i,k-1):
                yield (i,*rest)

def check():
    survivors = []
    for L in range(2,6):
        for pre in compositions(L+1,L-1):
            if pre[0] == 0:
                continue
            # At root below two, delta=2^L-sum c_i 2^(L-i)>0.
            bound = 2**L-1-sum(x*2**(L-i-1) for i,x in enumerate(pre))
            for N in range(1,bound+1):
                c = (*pre,N)
                h,b = literal(c,2*L-1)
                if min(b)>=0:
                    survivors.append(c)
    assert survivors == [(1,0,0,5,1),(1,0,1,4,1)], survivors
    runs=0
    for L in range(5,101):
        A=(L-2)*(L-3)//2-2
        M=threshold(L)
        for N in sorted({1,M,max(1,M-1),M+1,A+1}):
            c=[1]+[0]*(L-3)+[L,N]
            h,b=literal(c,4*L+10)
            assert b[L-1] == A
            assert b[L] == A-N
            assert b[L+1] == A+L-2*N
            if N<=M:
                assert min(b)>=0 and min(b[L+2:])>=3*L
                assert 2*L+N<2**(L-1)
            else:
                first=next(i for i,v in enumerate(b) if v<0)
                assert first==(L if N>A else L+1)
            runs+=1
    print("All minimal below-two passing profiles:",survivors)
    for c in survivors:
        h,b=literal(c,2*len(c)-1)
        print(c,"terms",h,"Brown gaps",b)
    print("Sparse boundary literal replays:",runs,"PASS")

if __name__=="__main__":
    check()
