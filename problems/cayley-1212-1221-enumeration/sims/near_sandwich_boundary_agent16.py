#!/usr/bin/env python3
"""First nonrigid sandwich correction: transfer and independent endpoint DP."""
from functools import lru_cache
from itertools import product
from math import comb,factorial,prod
from near_sandwich_agent16 import cover_cost


def correction(k,c):
    @lru_cache(None)
    def G3(n,a,x,b):
        u=(n+1)*c
        return comb(a+u,a)*comb(b+u,b)*factorial(x+u)//(factorial(x)*factorial(c)**(n+1))
    @lru_cache(None)
    def G4(n,x,y,z):
        if n==0:return comb(x+c,c)*comb(y+c,c)
        return (comb(x+c,c)*sum(comb(j+c-1,c-1)*G4(n-1,x+c,y-j,z+2*c) for j in range(y+1))
              +comb(y+c,c)*sum(comb(j+c-1,c-1)*G4(n-1,x-j,y+c,z+2*c) for j in range(x+1))
              +comb(x+c,c)*comb(y+c,c)*G3(n-1,0,z+2*c,0))
    A=12*(G3(k-5,0,c+1,0)+G4(k-5,0,0,c+1))
    B=0
    for j in range(4,k):
        n=k-1-j;q=j-4;W=factorial(q*c)//factorial(c)**q
        B+=12*W*(G4(n,q*c,0,(2*q+1)*c+1)
               +sum(comb(q*c-x+c-1,c-1)*G3(n,0,x,c+1) for x in range(q*c+1))
               +(comb(q*c+c,c)*comb((2*q+4)*c+2,c) if n==0 else 0))
    Y=c+1
    C=4*(sum(comb(Y-x+c-1,c-1)*G3(k-5,0,x,0) for x in range(Y+1))+G3(k-5,0,0,Y)
       +(comb(Y+c,c)*(comb(Y+2*c+1,c)+sum(comb(j+c-1,c-1)*comb(Y-j+c,c) for j in range(Y+1))) if k==5 else 0))
    return A,B,C


def geom(w):
    k=len(w)//2;n=len(w)
    f=[w.index(b) for b in range(k)];l=[n-1-w[::-1].index(b) for b in range(k)]
    I=[((1<<l[b])-1)^((1<<f[b])-1) for b in range(k)]
    U=0
    for v in I[:-1]:U|=v
    C=cover_cost(I[:-1],I[-1]&U)
    e=sum(any(f[a]<x<l[a] for a in range(k-1)) for x in (f[-1],l[-1]))
    F=cover_cost(I,U|I[-1])
    return C,e,F


def candidates(k):
    # No chain-shape assumptions. Enumerate insertions of each next endpoint
    # pair; enforce only necessary equality in the cover-deficit bound.
    def rec(w,F,S,typ,spent):
        b=len(w)//2+1
        if b==k:
            if spent==1:yield (b-1,)+w+(b-1,),typ
            return
        for i in range(len(w)+1):
            for j in range(i,len(w)+1):
                v=w[:i]+(b-1,)+w[i:j]+(b-1,)+w[j:]
                C,e,Fnew=geom(v);s=C+Fnew-F
                if s!=e+1:continue
                if b<=2:yield from rec(v,Fnew,S+s,typ,spent)
                elif b==3:
                    d=5-S-s
                    if d in (0,1):yield from rec(v,Fnew,0,'A' if d else ('C' if Fnew==2 else 'B'),d)
                else:
                    d=spent+3-s
                    if 0<=d<=1 and (Fnew>=3-(1-d) or b==k-1):yield from rec(v,Fnew,0,typ,d)
    yield from rec((),0,0,'',0)


def count(w,c):
    k=len(w)//2;n=len(w)
    f=[w.index(b) for b in range(k)];l=[n-1-w[::-1].index(b) for b in range(k)]
    I=[((1<<l[b])-1)^((1<<f[b])-1) for b in range(k)]
    U=0;A=[];gaps=n-1
    for b in range(k):
        cap=tuple(c-int(f[a]<f[b]<l[a])-int(f[a]<l[b]<l[a]) for a in range(b))
        if min(cap,default=0)<0:return 0
        e=sum(any(f[a]<x<l[a] for a in range(b)) for x in (f[b],l[b]))
        target=c*cover_cost(I[:b],I[b]&U)-e
        active=[(i,tuple(a for a in range(b) if I[a]>>i&1)) for i in range(f[b],l[b]) if U>>i&1]
        U|=I[b]
        @lru_cache(None)
        def dp(j,cap):
            if j==len(active):return 0
            _,H=active[j]
            return max(t+dp(j+1,tuple(v-t if a in H else v for a,v in enumerate(cap))) for t in range(min(cap[a] for a in H)+1))
        def rec(j,cap,z,left):
            if j==len(active):
                if left==0:yield tuple(z)
                return
            if left<0 or left>dp(j,cap):return
            i,H=active[j]
            for t in range(min(left,min(cap[a] for a in H))+1):
                z[i]=t
                yield from rec(j+1,tuple(v-t if a in H else v for a,v in enumerate(cap)),z,left-t)
                z[i]=0
        A.append(list(rec(0,cap,[0]*gaps,target)))
        if not A[-1]:return 0
    result=0
    for X in product(*A):
        rows=list(zip(*X))
        assert all(w[i]!=w[i+1] or sum(row)>0 for i,row in enumerate(rows))
        result+=prod(factorial(sum(row))//prod(factorial(v) for v in row) for row in rows)
    return result


def independent(k,c):
    got=dict.fromkeys('ABC',0);shapes=dict.fromkeys('ABC',0)
    for w,t in candidates(k):
        got[t]+=count(w,c);shapes[t]+=1
    exp=correction(k,c)
    assert tuple(got.values())==exp,(k,c,got,exp,shapes)
    print('PASS boundary',k,c,shapes,got,sum(exp),flush=True)


if __name__=='__main__':
    for k in range(5,9):
        for c in range(2,5 if k<8 else 4):independent(k,c)
