#!/usr/bin/env python3
"""Independent exact regression for contiguous high gaps beginning at m+3."""
from itertools import product
from math import comb
from collections import Counter
from argparse import ArgumentParser


def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q): z[i+j]+=a*b
    return z


def add(*ps):
    z=[0]*max(map(len,ps))
    for p in ps:
        for i,a in enumerate(p): z[i]+=a
    return z


def pad(p,n):
    return p+[0]*(n-len(p))


def age(p,q):
    n=max(len(p),len(q))
    return all(a>=b for a,b in zip(pad(p,n),pad(q,n)))


def A(n):
    return [comb(n,i) for i in range(n+1)]


def tail(L):
    # Row w B^(L-2), multiplied by the initial two-bit column.
    a,b,c=[1],[1,1],[1,2,1]
    for _ in range(L-2):
        a,b,c=add(a,[0]+b),add(a,[0]+c),add(a,[0]+mul([1,1],c))
    return add(mul(a,[1,1,1]),[0]+b,[0,0]+mul(c,[1,2,1]))


def tail_bits(L):
    p=[0]*(2*L+3)
    for b in product((False,True),repeat=L):
        free=sum(all(b[j-1] for j in range(max(1,i-2),min(L,i)+1))
                 for i in range(1,L+3))
        for k,w in enumerate(A(free)): p[sum(b)+k]+=w
    return p


def literal(m,L):
    # Do NOT use the high-bit window formula to enumerate ideals.
    F=m+L+2; G=tuple(range(1,m))+tuple(range(m+3,F+1)); g=len(G)
    S=set(range(F+1)).difference(G)
    assert all(a+b in S for a in S for b in S if a+b<=F)
    t0=m//2; tt=(F+1)//2 # least t with 2t+1 > F
    assert 2*tt+1>F and 2*tt-1<=F
    ts=[t for t in range(t0,tt+1) if 2*t+1 in S or 2*t+1>F]
    assert ts[-1]==tt
    polys={t:[0]*(g+1) for t in ts}; hist=Counter(); n=0
    for mask in range(1<<g):
        I=S|{G[i] for i in range(g) if mask>>i&1}
        if any(a+b not in I for a in I for b in S if a+b<=F):continue
        n+=1; k=mask.bit_count()
        for t in ts:
            if any(2*t+1+a+b not in S for a in I for b in I
                   if 2*t+1+a+b<=F):continue
            polys[t][k]+=1
            if t<tt:hist[t+g-k]+=1
        for t in range(tt,tt+g+1):
            hist[t+g-k]+=1
    assert hist[tt+g]==n
    assert all(hist[q]<=hist[q+1] for q in range(tt+g)),(m,L,hist)
    for t,p in polys.items():
        d=m+3-(2*t+1)
        if t==tt: rhs=tail(L)
        elif d in (2,3):rhs=mul(A(L-1),[1,1,1])
        else:
            assert d==1
            rhs=mul(A(L-2),[1,2,2,2,1])
        rhs=mul(rhs,A(m-L-3))
        assert pad(rhs,g+1)==p,(m,L,t,p,rhs)
    return n,len(ts),tt+g


def main():
    ap=ArgumentParser();ap.add_argument('--max-m',type=int,default=10)
    ap.add_argument('--max-L',type=int,default=15);args=ap.parse_args()
    for L in range(2,args.max_L+1):
        p=tail(L);q=tail_bits(L)
        assert pad(p,max(len(p),len(q)))==pad(q,max(len(p),len(q)))
        assert age(p,[0]*(L//2)+mul(A(L-2),[1,2,2,2,1]))
        assert age(p,[0]*((L+1)//2)+mul(A(L-1),[1,1,1]))
        if L>=5:assert age(tail(L+2),[0]+mul(p,[1,2,1]))
    cases=states=strata=charge=0
    for m in range(5,args.max_m+1):
        for L in range(2,m-2):
            n,k,t=literal(m,L);cases+=1;states+=n;strata+=k;charge+=t
    print(f'PASS: {args.max_L-1} bit-transfer lengths, {cases} literal semigroups, '
          f'{states} normalized ideals, {strata} stratum-polynomial checks, '
          f'{charge} charge comparisons')

if __name__=='__main__':main()
