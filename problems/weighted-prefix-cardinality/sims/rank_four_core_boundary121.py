#!/usr/bin/env python3
"""Exact arithmetic diagnostic for short-core identities, not an exhaustive theorem."""
from collections import Counter
from itertools import product, combinations
from math import comb
from random import Random

def add(*xs):
    out = Counter()
    for x in xs:
        out.update(x)
    return +out

def mul(x,y):
    out = Counter()
    for i,a in x.items():
        for j,b in y.items():
            out[i+j] += a*b
    return +out

def diff(x,y):
    out=x.copy()
    out.subtract(y)
    assert min(out.values(), default=0)>=0
    return +out

def count(words,strip,j):
    return Counter(w.count("a") for w in words if strip(w).count("b")==j)

def ud(C):
    seen=set()
    todo={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    while todo:
        t=todo.pop()
        if not t:
            return False
        if t in seen:
            continue
        seen.add(t)
        for w in C:
            if w.startswith(t):
                todo.add(w[len(t):])
            if t.startswith(w):
                todo.add(t[len(w):])
        todo-=seen
    return True

def check(C,m):
    P=[w for w in C if "a" in w]
    A=lambda w:w.count("a")
    B=lambda w:w.count("b")
    left=lambda w:w.lstrip("b")
    right=lambda w:w.rstrip("b")
    both=lambda w:w.strip("b")
    U=Counter(A(w) for w in P if w.startswith("b") and w.endswith("a") and B(both(w))==0)
    V=Counter(A(w) for w in P if w.startswith("a") and w.endswith("b") and B(both(w))==0)
    Z=Counter(A(w) for w in P if w.startswith("b") and w.endswith("b") and B(both(w))==0)
    U1=Counter(A(w) for w in P if B(w)==1 and w.startswith("b"))
    V1=Counter(A(w) for w in P if B(w)==1 and w.endswith("b"))
    W1=Counter(A(w) for w in P if B(w)==1 and w.startswith("a") and w.endswith("a"))
    D=add(U1,V1,W1)
    assert D==count(P,lambda w:w,1)
    Uh,Vh=diff(U,U1),diff(V,V1)
    L1,R1,T1=(count(P,f,1) for f in (left,right,both))
    ell,r,t=diff(L1,add(V1,W1)),diff(R1,add(U1,W1)),diff(T1,W1)
    H=add(U,V,Z,mul(U,V))
    assert H==add(count(P,both,0),mul(count(P,left,0),count(P,right,0)))
    G1=add(W1,t,mul(L1,V),mul(U,R1),
           mul(mul(U,V),add(D,Counter({0:1}) if m==1 else Counter())))
    # Directly enumerate literal lists (first/last positive-a, at most
    # one full intervening word, since total internal B <=1).
    cores=Counter()
    for w in P:
        c=both(w)
        if B(c)<=1:
            cores[c]+=1
    middle=[""]+[w for w in C if B(w)==1]
    for u,v in product(P,repeat=2):
        for w in middle:
            c=left(u)+w+right(v)
            if B(c)<=1:
                cores[c]+=1
    Hlit,G1lit=Counter(),Counter()
    for c,n in cores.items():
        assert c.startswith("a") and c.endswith("a")
        (Hlit if B(c)==0 else G1lit)[A(c)]+=n
    assert H==Hlit and G1==G1lit
    one=Counter({0:1})
    base=mul(D,add(one,diff(H,Z)))
    J=add(Z,mul(Uh,add(one,V)),mul(Vh,add(one,U)),t,mul(ell,V),mul(U,r))
    Jp=add(Z,Uh,Vh,mul(Uh,Vh),t,mul(ell,V),mul(U,r))
    if m==1:
        assert add(H,G1)==add(base,J)
    else:
        assert add(H,G1,mul(U1,V1))==add(base,Jp)
    ok=ud(C)
    if ok:
        assert all(n<=m for n in cores.values())
        assert all(n<=m for n in H.values())
        assert all(n<=m*(s-1) for s,n in G1.items())
        assert all(n<=1 for n in mul(U1,V1).values())
    return ok

def check_heads():
    tally=Counter()
    aa=(1,0,0,0); ab=(0,0,0,0); bb=(1,1,0,0)
    bc=(0,1,0,0); bd=(1,0,0,0); be=(0,0,0,0)
    ce=(1,1,0,0); cf=(0,1,0,0); dd=(1,1,1,0); de=(0,1,1,0)
    def paths():
        for a,b in product(range(13),repeat=2):
            h=[aa]*a+[ab]+[bb]*b
            yield h+[be],2,0
            yield h+[bc,ce],2,1
            yield h+[bc,cf],3,2
            for d in range(13):
                yield h+[bd]+[dd]*d+[de],2,0
    for head,r,shape in paths():
        rows=head+[(r+4,r-2,1,0),(0,0,1,0),(0,0,0,1)]
        K=len(rows);e=K-4;N=e+1
        if any(v and (j>k or v>comb(k,j))
               for k,row in enumerate(rows,1)
               for j,v in enumerate(row,1)):
            continue
        Q=Counter({0:1});D=Counter();markers=[]
        for k,row in enumerate(rows,1):
            for j,v in enumerate(row,1):
                if not v: continue
                if k==j:markers.extend([j]*v)
                if j==1 and k>1:D[k-1]+=v
                for l in range(j+1):
                    Q[k-j+l]-=v*comb(j,l)*(-1)**l
        assert {k:v for k,v in Q.items() if v}=={e+i:v for i,v in enumerate((1,-2,-2,5,-1))}
        assert len(markers)==1 and 1<=markers[0]<=3
        m=markers[0]
        assert N>=5 and D[N]==(7 if shape==2 else 6)
        assert all(D[i]<=1 for i in range(1,N))
        assert sum(D[i] for i in range(1,N))==N-(4 if shape==2 else 3)+(m>1)
        if m==1:assert D[N]+sum(D[i] for i in range(1,N))==N+3
        if m==3:assert shape==0
        tally[m,shape]+=1
    print("critical profiles",dict(sorted(tally.items())))

def main():
    rng=Random(12120261215)
    small=["".join(w) for n in range(2,4) for w in product("ab",repeat=n) if "a" in w and "b" in w]
    pool=["".join(w) for n in range(2,6) for w in product("ab",repeat=n) if "a" in w and "b" in w]
    checked=accepted=0
    for m in (1,2,3):
        for mask in range(1<<len(small)):
            C=("b"*m,)+tuple(w for i,w in enumerate(small) if mask>>i&1)
            accepted+=check(C,m);checked+=1
        for _ in range(1500):
            C=("b"*m,)+tuple(rng.sample(pool,rng.randrange(1,9)))
            accepted+=check(C,m);checked+=1
    assert check(("b","ba","aab"),1)
    check_heads()
    print("PASS exact short-core identities:",checked,"dictionaries,",accepted,"UD")
if __name__=="__main__":
    main()
