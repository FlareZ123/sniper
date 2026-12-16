#!/usr/bin/env python3
"""Exhaustive F2 test of same-sided augmented rank balls with all rank floors."""
from itertools import product
from opposite_center_agent47 import rank,tr,xor
def check(p,q):
    mats=list(product(range(1<<q),repeat=p))
    rs={A:rank(A,q) for A in mats};ts={A:tr(A,q) for A in mats}
    maxrank=min(p,q)
    floors=[sum(1<<i for i,N in enumerate(mats) if rs[N]>=r) for r in range(maxrank+1)]
    balls={}
    for A in mats:
        rb=[0]*(q+1)
        for i,N in enumerate(mats):
            d=rs[xor(N,A)]+q-rank(A+N,q)
            rb[d]|=1<<i
        for i in range(1,q+1):rb[i]|=rb[i-1]
        balls[A]=rb
    count=0
    for A in mats:
        for C in mats:
            h=rs[xor(A,C)];z=q-rank(A+C,q);w=p-rank(ts[A]+ts[C],p)
            for u in range(q+1):
                for v in range(q+1):
                    common=balls[A][u]&balls[C][v]
                    for rho,mask in enumerate(floors):
                        pred=u>=q-rs[A] and v>=q-rs[C] and u+v>=h+z+max(0,w+rho-p)
                        assert bool(common&mask)==pred,(p,q,A,C,u,v,rho)
                        count+=1
    return count
if __name__=='__main__':
    total=0
    for p,q in product(range(1,4),repeat=2):
        n=check(p,q);total+=n;print(p,q,n,flush=True)
    print('PASS',total)
