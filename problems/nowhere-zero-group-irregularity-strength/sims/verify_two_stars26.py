"""Independent finite checks of star feasibility, using explicit core/pair constructions.
Run: python verify_two_stars26.py [max order, default 128].
This is a finite check, not the proof of the unbounded theorem.
"""
from itertools import product, combinations
from functools import reduce
from math import gcd, lcm, prod
import sys

def partitions(n,lo=1):
    if n==0: yield ()
    for i in range(lo,n+1):
        for p in partitions(n-i,i):yield (i,)+p

def types(n):
    factors=[];p=2
    while p*p<=n:
        k=0
        while n%p==0:n//=p;k+=1
        if k:factors.append([tuple(p**a for a in q) for q in partitions(k)])
        p+=1
    if n>1:factors.append([(n,)])
    for fs in product(*factors):yield sum(fs,())

class Group:
    def __init__(self,mods):
        self.mods=mods;self.X=list(product(*(range(d) for d in mods)))
        self.N=len(self.X);idx={x:i for i,x in enumerate(self.X)}
        self.add=[[idx[tuple((a+b)%d for a,b,d in zip(x,y,mods))] for y in self.X] for x in self.X]
        self.neg=[idx[tuple((-a)%d for a,d in zip(x,mods))] for x in self.X]
        self.dbl=[self.add[x][x] for x in range(self.N)]
        self.I={x for x in range(self.N) if self.dbl[x]==0}
        self.pairs=[{x,self.neg[x]} for x in range(1,self.N) if x<self.neg[x]]
        self.total=self.sum(range(self.N))
        self.orders=[lcm(*(d//gcd(d,a) for d,a in zip(mods,x))) for x in self.X]
    def sum(self,S):return reduce(lambda a,b:self.add[a][b],S,0)
    def sub(self,a,b):return self.add[a][self.neg[b]]
    def pad(self,S,size,forbidden=()):
        S=set(S);avoid=S|set(forbidden);need=size-len(S)
        assert need>=0 and need%2==0
        for pair in self.pairs:
            if not need:break
            if not pair&avoid:S|=pair;need-=2
        assert not need
        return S
    def check(self,S,c):
        return c in S and (0 not in S or c==0) and self.sum(S)==self.dbl[c]
    def multi_core(self,s):
        I=self.I;c=next(x for x in I if x)
        if s%2:
            a=next(x for x in I if x not in (0,c))
            return {c,a,self.add[c][a]},c
        x=next(x for x in range(self.N) if x not in I)
        b=next(b for b in I if b and b!=self.dbl[x])
        c=next(c for c in I if c not in (0,b))
        return {c,self.add[b][c],x,self.sub(b,x)},c
    def symmetric_core(self,s):
        # Search only a constant-size core, then use inverse pairs. This
        # independently checks existence instead of choosing the proof's core.
        A=self.add;neg=self.neg
        for leaves in combinations(range(1,self.N),2 if s%2 else 3):
            c=self.sum(leaves);S={c,*leaves}
            if c and len(S)==len(leaves)+1 and not S&{neg[x] for x in S}:return S,c
        raise AssertionError((self.mods,s,'no symmetric core'))
    def elementary_split(self,k):
        # Integer indices in the elementary group are binary coordinates.
        N=self.N
        if k>(N-1)//2:return set(range(1,N))-self.elementary_split(N-1-k)
        q=k%4
        if q==0:S=set();start=4
        elif q==3:S={1,2,3};start=4
        elif q==1:S={1,2,4,8,15};start=16
        else:S={1,2,3,4,8,12};start=16
        for x in range(start,N,4):
            if len(S)==k:break
            S.update(range(x,x+4))
        assert len(S)==k and self.sum(S)==0
        return S
    def solve(self,r,s):
        N=r+s;m=self.N;X=set(range(m));assert r<=s and m==(N if N%4==0 else N+1)
        if m%2:
            S,c=self.symmetric_core(r);T={self.neg[x] for x in S};d=self.neg[c]
            S=self.pad(S,r,T);T=self.pad(T,s,S)
        elif len(self.I)==m:
            if m==N:S=self.elementary_split(r);T=X-S;c=min(S);d=0
            else:S=self.elementary_split(r);T=X-{0}-S;c=min(S);d=min(T)
        elif len(self.I)==2:
            t=self.total
            if m==N:
                c=next(x for x in X if self.dbl[x]==t)
                if r%2:S={c,t,self.neg[c]}
                else:
                    a=next(x for x in X if x not in {0,t,c,self.neg[c]})
                    S={c,self.neg[c],a,self.sub(t,a)}
                S=self.pad(S,r);T=X-S;d=0
            else:
                swap=r%2==1
                even,odd=(s,r) if swap else (r,s)
                c=next(x for x in X if self.dbl[x] not in {0,t} and self.add[self.dbl[x]][x]!=t)
                o=self.sub(t,self.dbl[c]);S={c,t,self.neg[c],self.neg[o]}
                S=self.pad(S,even,{o});T=X-S-{o};d=0
                if swap:S,T,c,d=T,S,d,c
        else:
            if m==N:
                S,c=self.multi_core(r);S=self.pad(S,r);T=X-S;d=0
            else:
                swap=len(self.I)==4 and r%2==1
                a,b=(s,r) if swap else (r,s)
                S,c=self.multi_core(a);S=self.pad(S,a);T=X-S-{0};d=min(T&self.I)
                if swap:S,T,c,d=T,S,d,c
        assert len(S)==r and len(T)==s and not S&T,(self.mods,r,s,S,T)
        assert self.check(S,c) and self.check(T,d),(self.mods,r,s,S,c,T,d)

def check_exception():
    g=Group((3,3));X=set(range(9));valid=0
    for s in combinations(X,4):
        S=set(s)
        for o in X-S:
            T=X-S-{o}
            valid+=any(g.check(S,c) for c in S) and any(g.check(T,c) for c in T)
    assert valid==0

if __name__=='__main__':
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 128
    checks=ng=0
    for m in range(6,limit+1):
        ns=[n for n in (m-1,m) if n>=6 and m==(n if n%4==0 else n+1)]
        if not ns:continue
        for mods in types(m):
            g=Group(mods);ng+=1
            for n in ns:
                for r in range(3,n//2+1):g.solve(r,n-r);checks+=1
    check_exception();print(f'{checks} two-star constructions across {ng} Abelian group types (orders <= {limit}); C3^2 obstruction exhaustively confirmed')
