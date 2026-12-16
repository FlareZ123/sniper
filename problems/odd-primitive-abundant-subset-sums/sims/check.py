"""Exact bounded-prime-support enumeration and subset-sum certificate.
Python 3 + sympy. All decisions use integers or fractions.
"""
from fractions import Fraction as F
from functools import lru_cache
from sympy import nextprime
from math import prod

@lru_cache(None)
def h(p,a):
    if a is None:
        return F(p,p-1)
    return F(p**(a+1)-1,(p-1)*p**a)

def H(P,a):
    return prod((h(p,e) for p,e in zip(P,a)),start=F(1))

def find_minimal(P,caps):
    assert all(x is None or x>=1 for x in caps)
    u=H(P,caps)
    if u<2 or (u==2 and None in caps):
        return None
    t=1
    while True:
        a=[min(t,c) if c is not None else t for c in caps]
        if H(P,a)>=2:
            break
        t*=2
    for i in range(len(P)):
        lo,hi=1,a[i]
        while lo<hi:
            mid=(lo+hi)//2
            b=a.copy()
            b[i]=mid
            if H(P,b)>=2:
                hi=mid
            else:
                lo=mid+1
        a[i]=lo
    return tuple(a)

@lru_cache(None)
def boxes(P,caps):
    a=find_minimal(P,caps)
    if a is None:
        return H(P,caps),frozenset()
    U=F(0)
    mins={a}
    for i,e in enumerate(a):
        if e==1:
            continue
        c=list(caps)
        c[i]=e-1
        u,M=boxes(P,tuple(c))
        U=max(U,u)
        mins.update(M)
    return U,frozenset(mins)

def enumerate_numbers(r):
    results=[]
    nodes=[0]*(r+1)
    perfect=[]
    def go(P):
        nodes[len(P)]+=1
        U,M=boxes(P,(None,)*len(P))
        if len(P)==r:
            for a in M:
                if any(H(P,tuple(e-(j==i) for j,e in enumerate(a)))>=2 for i in range(r)):
                    continue
                n=prod(p**e for p,e in zip(P,a))
                if H(P,a)==2:
                    perfect.append(n)
                else:
                    results.append((n,P,a))
            return
        assert U<2
        k=r-len(P)
        p=int(nextprime(P[-1] if P else 2))
        while U*F(p,p-1)**k>2:
            go(P+(p,))
            p=int(nextprime(p))
    go(())
    return sorted(results),nodes,perfect

def intervals(P,a):
    div=[1]
    for p,e in zip(P,a):
        div=[d*p**j for d in div for j in range(e+1)]
    I=[(0,0)]
    peak=1
    for d in sorted(div):
        J=[]
        i=j=0
        while i<len(I) or j<len(I):
            if j==len(I) or (i<len(I) and I[i][0]<=I[j][0]+d):
                l,r=I[i]
                i+=1
            else:
                l,r=I[j]
                l+=d
                r+=d
                j+=1
            if J and l<=J[-1][1]+1:
                J[-1]=(J[-1][0],max(r,J[-1][1]))
            else:
                J.append((l,r))
        I=J
        peak=max(peak,len(I))
    return I,peak

def main(max_support):
    expected={1:(0,[1,0],0,0,0),2:(0,[1,1,0],0,0,0),
              3:(8,[1,1,2,3],570375,7,23),
              4:(576,[1,2,2,10,198],970969744245403125,9,23)}
    sharp=False
    for r in range(1,max_support+1):
        R,nodes,perfect=enumerate_numbers(r)
        max_n=max((n for n,_,_ in R),default=0)
        print(f"r={r} count={len(R)} prefix_nodes={nodes} perfect={perfect}",flush=True)
        peak=margin=0
        for n,P,a in R:
            I,p=intervals(P,a)
            peak=max(peak,p)
            k=(n+1)//2
            central=next(((l,u) for l,u in I if l<=k<=u),None)
            assert central is not None,(n,P,a)
            l,u=central
            margin=max(margin,l,n-u)
            if r<=4:
                assert l<=23 and u>=n-23,(n,l,u)
            if n==7425:
                assert l==23 and all(not (a0<=22<=a1) for a0,a1 in I)
                sharp=True
        print(f"r={r} max_n={max_n} maximum_interval_count={peak} maximum_margin={margin}",flush=True)
        if r in expected:
            assert not perfect
            assert (len(R),nodes,max_n,peak,margin)==expected[r]
    if max_support>=3:
        assert sharp
    print("PASS")

if __name__=="__main__":
    import sys
    main(int(sys.argv[1]) if len(sys.argv)>1 else 4)
