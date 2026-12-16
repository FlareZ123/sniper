#!/usr/bin/env python3
# Exhaustive direct support computation, only the two small endpoint orders.
from math import isqrt

def check(k):
    M=k*k+k+1;N=(M-1)//2;mask=(1<<M)-1
    hits=[]
    def test(w):
        A=[0]+w+[M-x for x in w]
        assert len(set(A))==2*k+1
        if len({(x+y)%M for x in A for y in A})!=4*k+3:return
        z=1
        for x in w:z|=((z<<x)|(z>>(M-x)))&mask
        n=z.bit_count()
        assert n>=k*(k+1)//2+1
        hits.append(n)
    for r in range(k+1):
        for l in range(k-r+1):
            t=k-r-l
            for a in range(r+2,N-t-l+1) if l else [0]:
                test(list(range(1,r+1))+list(range(a,a+l))+list(range(N-t+1,N+1)))
    for r in range(k-1):
        for l in range(1,k-r):
            j=k-r-l
            for a in range(r+2,N-l-j):
                for b in range(a+l+1,N-j+1):
                    test(list(range(1,r+1))+list(range(a,a+l))+list(range(b,b+j)))
    assert hits==[k*(k+1)//2+2]*5,(k,hits)
    print(k,M,len(hits),min(hits),'PASS')

if __name__=='__main__':
    assert [k for k in range(7,19,2) if (lambda M: all(M%p for p in (2,3,5)) and any(M%p==0 for p in range(7,isqrt(M)+1)))(k*k+k+1)]==[9,11]
    for k in (9,11):check(k)
