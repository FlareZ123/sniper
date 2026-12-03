#!/usr/bin/env python3
"""Exact finite checks for boundary geometry and characteristic-seven codim 9."""
from itertools import combinations, product, permutations
from math import comb, factorial, prod

def incidence_table():
    out = []
    for a in range(13):
        for b in range(13-a):
            c = 12-a-b
            if (3*a+2*b+c)%4 or (2*b+4*c)%3 or (2*a+b)%2:
                continue
            t4,t3,t2=(3*a+2*b+c)//4,(2*b+4*c)//3,(2*a+b)//2
            if (3*a+b<=comb(t4,2) and 4*b+4*c<=t4*t3
                and 6*a+2*b<=t4*t2 and b+6*c<=comb(t3,2)
                and 2*b<=t3*t2 and a<=comb(t2,2)):
                out.append((a,b,c,t4,t3,t2))
    assert [(a,b,c) for a,b,c,*_ in out] == [
        (0,0,12),(0,12,0),(1,10,1),(2,8,2),(3,6,3),(12,0,0)]
    print("incidence table:",out)

def norm(v,p):
    a=next(x for x in v if x%p)
    return tuple(x*pow(a,-1,p)%p for x in v)

def comp(total,k,maxm):
    if k==1:
        if 1<=total<=maxm:
            yield (total,)
    else:
        for m in range(1,min(maxm,total-k+1)+1):
            for tail in comp(total-m,k-1,maxm):
                yield (m,)+tail

def binary7():
    p,d,n=7,4,11
    dirs=[(1,a) for a in range(p)]+[(0,1)]
    def frob(M):
        P=[1]
        for (a,b),m in zip(dirs,M):
            for _ in range(m):
                Q=[0]*(len(P)+1)
                for i,v in enumerate(P):
                    Q[i]=(Q[i]+a*v)%p
                    Q[i+1]=(Q[i+1]+b*v)%p
                P=Q
        deg=len(P)-1
        return not any(P[i] for i in range(max(0,deg-p+1),min(deg,p-1)+1))
    Ms=[]
    for supp in combinations(range(p+1),d+1):
        for mult in comp(n,d+1,d):
            M=[0]*(p+1)
            for i,m in zip(supp,mult):
                M[i]=m
            if not frob(M):
                continue
            ok=True
            for i,m in enumerate(M):
                if not m:
                    continue
                M[i]-=1
                if frob(M):
                    ok=False
                M[i]+=1
                if not ok:
                    break
            if ok:
                Ms.append(tuple(M))
    G=set()
    for a,b,c,e in product(range(p),repeat=4):
        if (a*e-b*c)%p:
            G.add(tuple(dirs.index(norm((a*x+b*y,c*x+e*y),p)) for x,y in dirs))
    assert len(G)==336 and len(Ms)==224
    def act(M,g):
        T=[0]*(p+1)
        for i,j in enumerate(g):
            T[j]=M[i]
        return tuple(T)
    remaining=set(Ms)
    s=0;rows=[]
    while remaining:
        M=min(remaining)
        orb={act(M,g) for g in G}
        assert orb<=set(Ms)
        stab=len(G)//len(orb)
        num=factorial(n)*(p-1)**(n-1)//(stab*prod(factorial(m) for m in M))
        rows.append((M,len(orb),stab,num))
        remaining-=orb;s+=num
    assert [r[1:] for r in rows]==[
        (56,6,698384332800),(112,3,4190305996800),(56,6,1862358220800)]
    assert s==6751048550400
    print("binary p=7:",rows,"total",s)

def detc(a,b,c,p):
    return (a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))%p

def sporadic(p):
    mu=[i for i in range(1,p) if pow(i,3,p)==1]
    neg=[i for i in range(1,p) if pow(i,3,p)==p-1]
    S=[(1,0,0),(0,1,0),(0,0,1)]
    if p==7:
        S += [(1,a,b) for a in mu for b in mu]
    elif p==13:
        S += [(1,a,0) for a in neg]+[(0,1,a) for a in neg]+[(a,0,1) for a in neg]
        S += [(b,c,1) for b in mu for c in mu]
    else:
        raise ValueError(p)
    S={norm(v,p) for v in S}
    assert len(S)==3*(p+1)//2
    P={(1,a,b) for a in range(p) for b in range(p)}|{(0,1,b) for b in range(p)}|{(0,0,1)}
    counts=[sum(sum(a*b for a,b in zip(u,v))%p==0 for u in S) for v in P]
    assert min(counts)>=1 and max(counts)<p+1
    # The source frame e1,e2,e3,(1,1,1) lies in S. Every projectivity
    # is uniquely determined by the ordered images of these four points.
    assert {(1,0,0),(0,1,0),(0,0,1),(1,1,1)}<=S
    SS=sorted(S)
    stab=0
    for a,b,c,t in permutations(SS,4):
        if not detc(a,b,c,p):
            continue
        x,y,z=detc(t,b,c,p),detc(a,t,c,p),detc(a,b,t,p)
        if not x*y*z:
            continue
        if all(norm(tuple((a[i]*x*u+b[i]*y*v+c[i]*z*w)%p for i in range(3)),p) in S
               for u,v,w in SS):
            stab+=1
    assert stab==216
    print("sporadic",p,"size",len(S),"secants",{
        i:counts.count(i) for i in sorted(set(counts))},"stabilizer",stab)
    return stab

if __name__=="__main__":
    incidence_table()
    binary7()
    assert sporadic(7)==sporadic(13)==216
    n=12
    a,b=factorial(n)*6**11//54,factorial(n)*6**11//216
    assert (a,b,a+b)==(3218155005542400,804538751385600,4022693756928000)
    print("PASS")
