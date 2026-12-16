"""Palette kernel for directed Czech cycles and reproducible diagnostics.
The undecided output is an equivalent bounded-palette instance, to be
passed to the support-state ILP algorithm.
"""
from random import Random
from collections import Counter

def bound(k):
    C=2*k
    A=C+1
    D=k*k*A
    L=1+k*A
    E=k*(k+1)*A
    R=L+2*E+k*(1<<k)*(C+L)
    return C,R

def preprocess(b,k,layers):
    if k>=b or any(d==0 for h,d in layers):return True
    assert 1<=k<b and all(0<d<h for h,d in layers)
    if any(k*h<b*d for h,d in layers):return False
    m=(b+k-1)//k
    tight=[i for i,(h,d) in enumerate(layers) if h<m*d]
    if not tight:return True
    C,R=bound(k)
    low=[i for i,(h,d) in enumerate(layers) if h<(m+C)*d]
    if len(low)==1:return True
    if m<=R:return b,k,tuple(layers)
    t=m-R
    return b-k*t,k,tuple((h-t*d,d) for h,d in layers)

def exact_small_k(b,k,layers):
    if k>=b:return True
    m=(b+k-1)//k
    if any(k*h<b*d for h,d in layers):return False
    tight=[i for i,(h,d) in enumerate(layers) if h<m*d]
    if not tight:return True
    if len(tight)>1:return False
    j=tight[0]; h,d=layers[j]
    rest=[p for i,p in enumerate(layers) if i!=j]
    if k==2:return all(H>=(m+1)*D for H,D in rest)
    assert k==3
    if b%3==2:return all(H>=(m+2)*D for H,D in rest)
    if all(H>=(m+2)*D for H,D in rest):return True
    if 2*h>=(2*m-1)*d and all(H>=(m+1)*D for H,D in rest):return True
    soft=[i for i,(H,D) in enumerate(rest) if H<(m+1)*D]
    return (3*h>=(3*m-1)*d and len(soft)==1 and
            2*rest[soft[0]][0]>=(2*m+1)*rest[soft[0]][1] and
            all(i==soft[0] or H>=(m+2)*D for i,(H,D) in enumerate(rest)))

def cyclic_stock(b,k,d):
    from math import gcd
    H=(b*d+k-1)//k
    period=b//gcd(b,k)
    q,r=divmod(H,period)
    cnt=Counter()
    for i in range(period):
        n=q+(i<r)
        if n:cnt[frozenset((i*k+j)%b for j in range(k))]+=n
    return cnt

def check_stock(b,k,d):
    C=cyclic_stock(b,k,d)
    assert sum(C.values())==(b*d+k-1)//k
    assert len(C)<=b
    assert all(len(s)==k for s in C)
    assert all(sum(n for s,n in C.items() if v in s)>=d for v in range(b))

def main():
    rng=Random(20261209)
    reduced=0; yes=0; no=0
    for k in (2,3):
        C,R=bound(k)
        for _ in range(20000):
            m=rng.randrange(2,3*R+2); b=k*m-rng.randrange(k)
            layers=[]
            for i in range(rng.randrange(1,9)):
                d=rng.randrange(1,10**5)
                cuts=[(b*d+k-1)//k,m*d,(m+1)*d,(m+2)*d,(m+C)*d,
                      (2*m-1)*d//2,(3*m-1)*d//3,(2*m+1)*d//2]
                h=max(d+1,rng.choice(cuts)+rng.randrange(-2,3))
                layers.append((h,d))
            p=preprocess(b,k,layers)
            want=exact_small_k(b,k,layers)
            if p is True: yes+=1; got=True
            elif p is False: no+=1; got=False
            else:
                reduced+=p[0]<b
                got=exact_small_k(*p)
            assert got==want,(b,k,layers,p,got,want)
    for k in range(2,31):
        for r in range(1,k):
            for d in (1,2,3,7,10**20+13):check_stock(2*k-r,k,d)
    print('PASS 40000 exact k<=3 profiles; actual reductions',reduced,'short-circuit yes',yes,'short-circuit no',no)
    print('PASS',sum(k-1 for k in range(2,31))*5,'cyclic tight-stock witnesses, including huge demands')

if __name__=='__main__':main()
