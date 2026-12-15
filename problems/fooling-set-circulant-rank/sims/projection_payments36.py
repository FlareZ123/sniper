#!/usr/bin/env python3
"""Exact diagnostics for the odd projection and cross-allocation inequalities.
The manuscript proves the unbounded statements; these are finite regressions.
"""
from itertools import product, permutations

def phi(p,j): return 1 if j==0 else (p-1)*p**(j-1)
def weight(p,q,x): return phi(p,x[0])*phi(q,x[1])

def check_graph(p,a,q,b):
    X,Y=p**a,q**b
    assert X<=Y
    cells=list(product(range(a+1),range(b+1))); n=len(cells)
    idx={x:i for i,x in enumerate(cells)}
    w=[weight(p,q,x) for x in cells]
    size=[0]*(1<<n); bits=[[] for _ in size]
    for mask in range(1,len(size)):
        bit=mask&-mask; i=bit.bit_length()-1
        size[mask]=size[mask^bit]+w[i]; bits[mask]=[i]+bits[mask^bit]
    pair=[[0]*n for _ in range(n)]
    for i,x in enumerate(cells):
        for j,y in enumerate(cells):
            poss=[range(u+1) if u==v else [max(u,v)] for u,v in zip(x,y)]
            pair[i][j]=sum(1<<idx[z] for z in product(*poss))
    checks=0
    for R in range(1,1<<n):
        P={cells[i][0] for i in bits[R]};Q={cells[i][1] for i in bits[R]}
        s=sum(phi(p,i) for i in P);t=sum(phi(q,j) for j in Q)
        M=size[R]
        mixed=any(cells[i][0] and cells[i][1] for i in bits[R])
        if mixed: assert M>=s+t
        # All pairwise sums for a single R, incrementally for each U.
        one=[0]*n
        for i in bits[R]:
            for j in range(n): one[j]|=pair[i][j]
        sums=[0]*len(size)
        for U in range(1,1<<n):
            bit=U&-U; sums[U]=sums[U^bit]|one[bit.bit_length()-1]
            v=size[sums[U]]
            assert v<=size[U]+Y*(s-1)+X*(t-1)
            if mixed: assert v<=size[U]+Y*(M-2)
            checks+=1
    return checks

def conditions(p,q,r,A,B,C):
    c=C//r;H=C-c;alpha=H-1-B;beta=H-1-A
    return (p-2)*alpha>=c and (q-2)*beta>=c and (p-1)*alpha+(q-1)*beta>=C-1

def main():
    graph=0
    # Keep both the graph and exact sumset computations tractable.
    for t in [(3,1,5,1),(5,1,3,2),(3,2,5,2),(5,1,3,3),(3,2,7,2)]:
        graph+=check_graph(*t)
    print('orbit graph / exact sumset pairs:',graph)
    primes=(3,5,7,11,13,17,19,23,29,31)
    profiles=old=double=new=0
    for p,q,r in permutations(primes,3):
        for a,b,c in product(range(1,8),repeat=3):
            A,B,C=p**a,q**b,r**c
            if not A<B<C:continue
            profiles+=1
            newok=conditions(p,q,r,A,B,C)
            oldok=B*(q-2)>=A*(q-1) and C-2*(C//r)>=B+1
            if oldok:old+=1;assert newok
            if C>=2*B:double+=1;assert newok
            if newok and not oldok:new+=1
    print('ordered profiles:',profiles,'old implies new:',old,'double separation:',double,'new only:',new)
    for p,q,r,A,B,C,T in [(5,3,7,25,27,49,723),(7,3,5,49,81,125,4093)]:
        assert conditions(p,q,r,A,B,C) and A*B+C-1==T
        assert not(B*(q-2)>=A*(q-1) and C-2*(C//r)>=B+1)
        print('new exact order/rank:',A*B*C,T)
    count=0
    for A in range(3,62,2):
        for B in range(A+2,74,2):
            for r in primes[:5]:
                for C in (r,r*r,r**3):
                    if not C>B:continue
                    for v in range(r-1,min(C,2*r+3)+1):
                        u=C+1-v
                        if u<r-1:continue
                        N=u*(A-1)+v*(B-1)+1
                        low=C*(A-1)+B+(r-2)*(B-A)
                        assert N>=low>=A*B+C-1
                        count+=1
    print('weighted cross-allocation checks:',count)

if __name__=='__main__': main()
