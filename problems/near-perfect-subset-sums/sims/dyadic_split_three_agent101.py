#!/usr/bin/env python3
"""Exact split-deficit-three census for C4,C8 and lower-balanced C16.
No bound on odd baselines A,B. All arithmetic is integral or Fraction.
"""
from fractions import Fraction
from itertools import combinations
from math import comb

P = 65537

def comps(n, k):
    if k == 0:
        if n == 0:
            yield ()
    elif k == 1:
        yield (n,)
    else:
        for a in range(n + 1):
            for b in comps(n - a, k - 1):
                yield (a,) + b

class Ring:
    def __init__(self, h):
        self.h, self.q = h, 2*h
        self.zero = (0,)*h
        self.one = (1,) + (0,)*(h-1)
        g = next(g for g in range(2, P) if pow(g, (P-1)//2, P) == P-1)
        r = pow(g, (P-1)//self.q, P)
        assert pow(r, h, P) == P-1
        self.roots = (r, pow(r, 3, P))
        self.powers = [[pow(r, i, P) for i in range(self.q)] for r in self.roots]
    def z(self, t):
        return self.shift(self.one, t)
    def add(self, a, b):
        return tuple(x+y for x, y in zip(a,b))
    def sc(self, a, c):
        return tuple(c*x for x in a)
    def sub(self, a, b):
        return self.add(a, self.sc(b,-1))
    def shift(self, a, t):
        h = self.h
        t %= 2*h
        b = [0]*h
        for i,x in enumerate(a):
            j = (i+t)%(2*h)
            b[j%h] = x if j<h else -x
        return tuple(b)
    def mul(self, a, b):
        c = [0]*self.h
        for j,y in enumerate(b):
            if y:
                for i,x in enumerate(self.shift(a,j)):
                    c[i] += x*y
        return tuple(c)
    def evaluate(self, a):
        return tuple(sum(x*y for x,y in zip(a,p))%P for p in self.powers)
    def extras(self, es, s, deriv=False):
        a,w = self.one,self.zero
        for t,n in enumerate(es):
            for _ in range(n):
                if deriv:
                    w = self.add(self.sub(w,self.shift(w,t-s)),self.add(a,self.shift(a,t-s)))
                a = self.sub(a,self.shift(a,t-s))
        return a,w

def profiles(h,D,par,lower):
    q=2*h
    if not lower:
        allow=[i for i in range(par,q,2) if not D.get(i,0)]
        total=h-1+sum(D.get(i,0) for i in range(par,q,2))
        for a in comps(total,len(allow)):
            e=[0]*q
            for i,n in zip(allow,a): e[i]=n
            yield tuple(e)
        return
    pairs=list(range(par,h,2))
    if any(D.get(i,0) and D.get(i+h,0) for i in pairs): return
    for slack in comps(h//2-1,len(pairs)):
        e=[0]*q
        def rec(j):
            if j==len(pairs):
                yield tuple(e); return
            i=pairs[j]; k=i+h
            n=1+D.get(i,0)+D.get(k,0)+slack[j]
            for a in range(n+1):
                if (a and D.get(i,0)) or (n-a and D.get(k,0)): continue
                e[i],e[k]=a,n-a
                yield from rec(j+1)
        yield from rec(0)

def ratio(l,r):
    j=next((i for i,x in enumerate(r) if x),None)
    if j is None: return None
    a=Fraction(l[j],r[j])
    if a<=0 or a.numerator%2!=1 or a.denominator%2!=1: return None
    if any(x*a.denominator!=y*a.numerator for x,y in zip(l,r)): return None
    return a

def search(h,lower):
    R=Ring(h); q=2*h; totals=[0,0,0]; witnesses=[]
    patterns=[(True,(0,1<<j)) for j in range(h.bit_length())]
    for s,t in combinations(range(1,q),2):
        S=(0,s,t)
        if S==min(tuple(sorted(a*(c-b)%q for c in S)) for a in range(1,q,2) for b in S):
            patterns.append((False,S))
    for dbl,S in patterns:
        D=dict.fromkeys(S,1)
        if dbl: D[0]=2
        t=S[1]; mixed=any(s%2 for s in S)
        c=() if dbl else (R.sub(R.z(S[1]),R.z(S[2])),
            R.shift(R.sub(R.z(S[2]),R.one),S[1]),R.shift(R.sub(R.one,R.z(S[1])),S[2]))
        cm=tuple(R.evaluate(x) for x in c)
        def half(e):
            data=[R.extras(e,s,dbl and s==0) for s in S]
            E=tuple(x[0] for x in data); W=data[0][1]
            return e,E,W,tuple(R.evaluate(x) for x in E),R.evaluate(W)
        H=[list(map(half,profiles(h,D,p,lower))) for p in (0,1)]
        tested,passed,hits=0,0,0
        for a,E,W,em,wm in H[0]:
            for b,F,V,fm,vm in H[1]:
                tested+=1; l=[];r=[]
                for j in (0,1):
                    if dbl:
                        e=em[0][j]*fm[0][j]%P
                        w=(wm[j]*fm[0][j]+em[0][j]*vm[j])%P
                        mu=R.powers[j][t]
                        l.append(((1-mu)*w-(1+mu)*e)%P)
                        r.append((-2*mu*em[1][j]*fm[1][j])%P)
                    else:
                        v=[0,0]
                        for i,s in enumerate(S):
                            v[s%2]+=cm[i][j]*em[i][j]*fm[i][j]
                        l.append(-v[0]%P);r.append(v[1]%P)
                if mixed:
                    if (l[0]*r[1]-l[1]*r[0])%P: continue
                elif dbl:
                    if l!=r: continue
                elif any(l): continue
                passed+=1
                if dbl:
                    e=R.mul(E[0],F[0]);w=R.add(R.mul(W,F[0]),R.mul(E[0],V))
                    L=R.sub(R.sub(w,R.shift(w,t)),R.add(e,R.shift(e,t)))
                    T=R.sc(R.shift(R.mul(E[1],F[1]),t),-2)
                else:
                    v=[R.zero,R.zero]
                    for i,s in enumerate(S): v[s%2]=R.add(v[s%2],R.mul(c[i],R.mul(E[i],F[i])))
                    L,T=R.sc(v[0],-1),v[1]
                x=ratio(L,T) if mixed else Fraction(1) if L==(T if dbl else R.zero) else None
                if x is not None:
                    hits+=1
                    ex=tuple(i+j for i,j in zip(a,b))
                    witnesses.append((dbl,S,x,ex))
                    print('HIT',dbl,S,x,ex)
        print(h,lower,'21' if dbl else '111',S,len(H[0]),len(H[1]),tested,passed,hits)
        for i,x in enumerate((tested,passed,hits)): totals[i]+=x
    print('TOTAL',h,lower,totals)
    return totals,witnesses

def literal(n):
    q=len(n);r=sum(n)//2
    c=[[0]*q for _ in range(r+1)];c[0][0]=1
    for t,ct in enumerate(n):
        for _ in range(ct):
            for j in range(r,0,-1):
                for i in range(q):c[j][i]+=c[j-1][(i-t)%q]
    assert sum(c[r])==comb(2*r,r)
    return c[r]

if __name__=='__main__':
    cases=[(2,False),(4,False),(4,True),(8,True)]
    expected=[([1,1,0],[]),([885,30,1],[(True,(0,1),Fraction(1),(0,0,3,4,0,0,2,0))]),
        ([69,3,0],[]),([745001,52,1],[(True,(0,1),Fraction(3),(0,0,1,1,2,2,1,3,3,2,2,0,0,0,0,0))])]
    for (h,lower),exp in zip(cases,expected):
        assert search(h,lower)==exp
    for B in (1,3,5,7):
        A=3*B;e=expected[-1][1][0][3]
        n=[(A if i%2==0 else B)+e[i]-(2 if i==0 else 1 if i==1 else 0) for i in range(16)]
        c=literal(n);assert len(set(c))==1
        print('C16 witness',B,'r',sum(n)//2,'count',c[0])
    for A in (3,5,7):
        e=expected[1][1][0][3];n=[A+e[i]-(2 if i==0 else 1 if i==1 else 0) for i in range(8)]
        c=literal(n);assert c[:4]==c[4:] and len(set(c))>1
    print('PASS')
