"""Complete order-eight field-quotient classification.
Run alongside construct_small.py and joint_certificate.py with Python 3.
All computations are exhaustive finite ones, not field samples.
"""
from construct_small import census, canon, lift, local
from joint_certificate import System
from functools import lru_cache
from itertools import product
from math import isqrt

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

def ff(p,k):
    # Find a monic polynomial and a generator with precisely q-1 distinct
    # nonzero powers followed by 1. This certifies the ring is a field.
    q=p**k
    if k==1:
        for g in range(1,p):
            X=[];x=1;seen=set()
            while x not in seen:
                seen.add(x);X.append(x);x=x*g%p
            if len(X)==p-1:
                assert x==1 and set(X)==set(range(1,q))
                return (),g,X
    def coeff(i):
        a=[]
        for _ in range(k):a.append(i%p);i//=p
        return a
    def mul(a,b,f):
        a=coeff(a);b=coeff(b);c=[0]*(2*k-1)
        for i in range(k):
            for j in range(k):c[i+j]=(c[i+j]+a[i]*b[j])%p
        for i in range(2*k-2,k-1,-1):
            for j in range(k):c[i-k+j]=(c[i-k+j]-c[i]*f[j])%p
        return sum(c[i]*p**i for i in range(k))
    for f in product(range(p),repeat=k):
        if f[0]==0:continue
        for g in range(1,q):
            X=[];x=1;seen=set()
            while x not in seen and x:
                seen.add(x);X.append(x);x=mul(x,g,f)
            if len(X)==q-1 and x==1:
                assert set(X)==set(range(1,q))
                return f,g,X
    raise ValueError((p,k))

def finite_witnesses():
    F={};W={}
    for p in range(2,1000):
        if not prime(p):continue
        k=1
        while p**k<1000:
            q=p**k
            if q%7==1:
                f,g,X=ff(p,k);log={x:i for i,x in enumerate(X)}
                R={(i%7,log[(x-x%p)+(x%p+1)%p]%7) for i,x in enumerate(X) if x!=p-1}
                e=log[p-1]%7;assert e==0
                # F8 / {1} has no nonzero outcome at b=e, so do not
                # require this finite relation to have a nonempty e row.
                r=min(tuple(sum(1<<j for j in {a*c%7 for b,c in R if a*b%7==i})+
                            ((1<<7) if i==e else 0) for i in range(7)) for a in range(1,7))
                F.setdefault(r,(p,k,f,g))
                r=canon(lift((e,R),0,7),7)[1]
                W.setdefault(r,('finite-lift',p,k,f,g))
            k+=1
    return F,W

class Solver:
    def __init__(self,S,r):
        self.S=S;n=len(r);self.n=n;self.full=(1<<(n+1))-1
        bits=[tuple(i for i in range(n+1) if m>>i&1) for m in range(1<<(n+1))]
        self.bits=bits
        def adds(a,b):
            if a==n:return {b}
            if b==n:return {a}
            return {(j+a)%n if j!=n else n for j in bits[r[(b-a)%n]]}
        tables=[]
        for T in [[(a,b,c) for a,b in product(range(n+1),repeat=2) for c in adds(a,b)],
                  [(a,b,n if n in (a,b) else (a+b)%n) for a,b in product(range(n+1),repeat=2)]]:
            arr=[[[0]*(n+1) for _ in range(n+1)] for _ in range(3)]
            for a,b,c in T:
                arr[0][b][c]|=1<<a
                arr[1][a][c]|=1<<b
                arr[2][a][b]|=1<<c
            tables.append(arr)
        @lru_cache(None)
        def union(t,i,a,b):
            u=0;T=tables[t][i]
            for x in bits[a]:
                for y in bits[b]:u|=T[x][y]
            return u
        self.union=union
    def solve(self,fixed,limit=100000):
        S=self.S;D=[self.full]*S.N;D[S.p0]=1<<self.n;D[S.p1]=1;cnt=0
        for i,v in fixed.items():D[i]&=1<<v
        if not all(D):return False,0
        u=self.union
        def dfs(D,init):
            nonlocal cnt
            cnt+=1
            if cnt>limit:return 'unknown'
            Q=list(init);pending=set(Q)
            while Q:
                l=Q.pop();pending.remove(l);t,i,j,k=S.cons[l];x,y,z=D[i],D[j],D[k]
                for a,m in ((i,u(t,0,y,z)),(j,u(t,1,x,z)),(k,u(t,2,x,y))):
                    old=D[a];new=old&m
                    if not new:return False
                    if new!=old:
                        D[a]=new
                        for l1 in S.links[a]:
                            if l1 not in pending:Q.append(l1);pending.add(l1)
            if all(m&(m-1)==0 for m in D):return True
            i=min((i for i,m in enumerate(D) if m&(m-1)),
                  key=lambda i:(D[i].bit_count(),-len(S.links[i])))
            for v in self.bits[D[i]]:
                E=D.copy();E[i]=1<<v;s=dfs(E,S.links[i])
                if s:return s
            return False
        return dfs(D,range(len(S.cons))),cnt

# row, exact required witness pairs, variables, coefficient bound, support bound
CASES=[
((255,11,117,43,53,61,69),((1,3),(2,4)),2,2,None),
((255,43,77,15,113,51,85),((1,3),(1,5)),2,2,None),
((255,43,125,47,117,63,85),((1,3),(1,3),(1,5)),3,1,4),
((255,87,55,121,31,109,107),((1,2),(1,2),(1,4)),3,1,4)]

def main():
    C=census(7,0);H={r for r in C if r[0]==255};F,W=finite_witnesses()
    W.setdefault(canon(local(2,1,1,1,[],7),7)[1],('valuation',2))
    assert len(C)==178 and len(H)==10 and len(F)==9 and len(W)==6
    assert set(F)<=C and set(W)<=H
    assert len(set(F)&set(W))==1 and (255,127,127,127,127,127,127) in F
    print('abstract',len(C),'full',len(H),'finite',len(F),'infinite',len(W))
    for r,w in sorted(W.items()):print('infinite',r,w)
    for r,w in sorted(F.items()):print('finite',r,w)
    bad=set()
    for r,T,n,C,s in CASES:
        assert r in H-W.keys()-bad and all(r[b]>>c&1 for b,c in T)
        S=System(list(product((0,1),repeat=n)),C,s)
        V=[tuple(int(i==j) for i in range(n)) for j in range(n)]
        fixed={k:c for x,(a,b) in zip(V,T) for k,c in ((S.mono(x),a),(S.plusone(x),b))}
        z=Solver(S,r).solve(fixed)
        print('excluded',r,T,S.N,len(S.cons),z,flush=True)
        assert z[0] is False
        bad.add(r)
    assert H==set(W)|bad and not (set(W)&bad)
    print('Complete: 178 abstract; 9 finite; 6 infinite; 1 both; 164 neither.')
if __name__=='__main__':main()
