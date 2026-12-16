#!/usr/bin/env python3
"""Independent greatest-word quotient and Pisot certificates for six periodic sums.
All asserted comparisons, transitions, and recurrences use integers.
"""
from fractions import Fraction
from math import lcm
from collections import deque
from functools import lru_cache

# Ascending monic polynomial coefficients, bracket, caps periods and phase,
# independently reported comparison values from the reviewed A92 manuscript.
CASES = [
 ('plastic-shift',(-1,2,-3,1),'2.324717957244746','2.324717957244747',1,2,1,52,184,25784239877755280899472206147781586654318644304363506877856218677208,2319,1000,1696),
 ('quartic-frontier',(-1,-2,-2,-1,1),'2.31651242917313','2.31651242917314',1,2,0,375,242,19471499062240493831828215606204626478118450707894520485755760478141522103370930247271210,2312,1000,1054),
 ('third-power',(-1,-2,-1,1),'2.14789903570478','2.14789903570480',1,3,0,69,129,6693833515138414200737661313509588599312832,2142,1000,543),
 ('golden',(-1,-1,1),'1.61803398874989','1.61803398874990',2,3,0,30,36,32278353,1608,1000,342),
 ('quartic',(1,0,-1,-2,1),'2.34859397699434','2.34859397699436',1,2,1,223,40,670983787229472,2328,1000,742),
 ('cubic-nonunit',(-2,0,-2,1),'2.35930408597177','2.35930408597179',1,2,1,6923,32,840825206162,2340,1000,192),
]

def poly_value(f, x):
    z=0
    for a in reversed(f): z=z*x+a
    return z

def poly_interval(f,lo,hi):
    # Positive x; each power is monotone. No approximate signs.
    return (sum(c*(lo if c>=0 else hi)**i for i,c in enumerate(f)),
            sum(c*(hi if c>=0 else lo)**i for i,c in enumerate(f)))

class Field:
    def __init__(self,f,lo,hi):
        self.f=f; self.d=len(f)-1; self.lo=lo;self.hi=hi
        self.zero=(0,)*self.d; self.one=(1,)+(0,)*(self.d-1)
        assert 1<lo<hi and poly_value(f,lo)<0<poly_value(f,hi)
        assert poly_interval(tuple(i*f[i] for i in range(1,len(f))),lo,hi)[0]>0
        self.D=lcm(lo.denominator,hi.denominator)
        L=int(lo*self.D); H=int(hi*self.D); d=self.d-1
        self.lower=[L**i*self.D**(d-i) for i in range(d+1)]
        self.upper=[H**i*self.D**(d-i) for i in range(d+1)]
    def c(self,n):return (n,)+(0,)*(self.d-1)
    def add(self,u,v):return tuple(a+b for a,b in zip(u,v))
    def neg(self,u):return tuple(-a for a in u)
    def sub(self,u,v):return self.add(u,self.neg(v))
    @lru_cache(None)
    def beta(self,u):
        lead=u[-1]
        return tuple(a-lead*b for a,b in zip((0,)+u[:-1],self.f))
    def mul(self,u,v):
        ans=self.zero
        for c in reversed(v):
            ans=self.add(self.beta(ans),tuple(c*a for a in u))
        return ans
    @lru_cache(None)
    def sign(self,u):
        if u==self.zero:return 0
        lo=sum(c*(l if c>=0 else h) for c,l,h in zip(u,self.lower,self.upper))
        hi=sum(c*(h if c>=0 else l) for c,l,h in zip(u,self.lower,self.upper))
        if lo>0:return 1
        if hi<0:return -1
        raise AssertionError(('ambiguous sign',u,lo,hi))
    def pisot(self):
        # Synthetic division f(z)=(z-beta)g(z), in Z[beta][z].
        g=[self.one]
        for a in reversed(self.f[1:-1]):g.append(self.add(self.beta(g[-1]),self.c(a)))
        g=list(reversed(g)); assert self.sub(self.c(self.f[0]),self.neg(self.beta(g[0])))==self.zero
        # Schur transform h=(a_d*g-a_0*g*)/z. All inequalities exact.
        tests=[]
        while len(g)>1:
            a,b=g[0],g[-1]
            margin=self.sub(self.mul(b,b),self.mul(a,a))
            assert self.sign(margin)>0
            tests.append(margin)
            h=[self.sub(self.mul(b,g[i]),self.mul(a,g[-1-i])) for i in range(1,len(g))]
            assert h[-1]==margin
            g=h
        assert self.sign(g[0])>0
        return tests

def automaton(F,caps):
    """Keep differences competitor-given for lexicographically GREATER competitors.
    Canonical word is greatest, not A92's least. Track exact future bound.
    """
    P=len(caps); B=[]
    for phase in range(P):
        val=F.zero
        for s in range(1,P+1):val=F.add(F.beta(val),F.c(caps[(phase+s)%P]))
        B.append(val)
    @lru_cache(None)
    def live(phase,x):
        y=x
        for _ in range(P):y=F.beta(y)
        y=F.sub(y,x)
        return F.sign(F.add(B[phase],y))>=0 and F.sign(F.sub(B[phase],y))>=0
    S=[(0,frozenset())]; lookup={S[0]:0}; E=[]
    for phase,C in S:
        row=[]
        for d in range(caps[phase]+1):
            D={F.c(e-d) for e in range(d+1,caps[phase]+1)}
            for x in C:
                y=F.beta(x)
                D.update(F.add(y,F.c(e-d)) for e in range(caps[phase]+1))
            D=frozenset(x for x in D if live(phase,x))
            if F.zero in D:row.append(-1);continue
            v=((phase+1)%P,D)
            if v not in lookup:lookup[v]=len(S);S.append(v)
            row.append(lookup[v])
        E.append(tuple(row))
    return S,E

def minimize(E):
    # All real states accepting, omitted or rejected digit goes to a sink.
    # Moore refinement by individual digit transitions; not an entropy heuristic.
    width=max(map(len,E)); n=len(E); sink=n
    padded=[tuple(n if j<0 else j for j in row)+(n,)*(width-len(row)) for row in E]+[(n,)*width]
    cl=[0]*n+[1]
    while True:
        seen={}; new=[]
        for i,row in enumerate(padded):
            key=(cl[i],tuple(cl[j] for j in row)); new.append(seen.setdefault(key,len(seen)))
        if len(set(new))==len(set(cl)):cl=new;break
        cl=new
    assert cl[0]==0
    bad=cl[sink]; assert bad==max(cl)
    reps={}
    for i,c in enumerate(cl):reps.setdefault(c,i)
    out=[]
    for c in range(bad):out.append(tuple(cl[j] for j in padded[reps[c]] if cl[j]!=bad))
    return out

def forward(E,N):
    # Forward count from start, independent of A92 backward DP.
    v=[0]*len(E);v[0]=1
    yield 1
    for _ in range(N):
        u=[0]*len(E)
        for i,c in enumerate(v):
            if c:
                for j in E[i]:
                    if j>=0:u[j]+=c
        v=u;yield sum(v)

def maxrow(E,L):
    v=[1]*len(E)
    for _ in range(L):v=[sum(v[j] for j in row if j>=0) for row in E]
    return max(v)

def bm(seq,p):
    # Berlekamp-Massey for scalar recurrence over F_p.
    C=[1];B=[1];L=0;m=1;b=1
    for n in range(len(seq)):
        d=(seq[n]+sum(C[i]*seq[n-i] for i in range(1,L+1)))%p
        if not d:m+=1;continue
        T=C[:];coef=d*pow(b,-1,p)%p
        if len(C)<len(B)+m:C.extend([0]*(len(B)+m-len(C)))
        for j,x in enumerate(B):C[j+m]=(C[j+m]-coef*x)%p
        if 2*L<=n:L=n+1-L;B=T;b=d;m=1
        else:m+=1
    return [(-x)%p for x in C[1:L+1]]

def recurrence(E,P):
    # E size m bounds the scalar recurrence order by Cayley-Hamilton for A^P.
    # Find candidate using modular BM, lift small coefficients; verify m exact
    # consecutive residuals. A successful residual check proves all orders.
    m=len(E);p=1000000007
    # Start with small prefix; extend until exact success. No reliance on BM
    # being correct over Q, since candidate is always checked over Z.
    seq=list(forward(E,P*(2*m)))[::P]
    for q in [min(32,2*m),min(128,2*m),2*m+1]:
        rec=bm([x%p for x in seq[:q]],p)
        rec=[x if x<=p//2 else x-p for x in rec];L=len(rec)
        if L and L<=m and all(seq[n+L]==sum(rec[i]*seq[n+L-1-i] for i in range(L)) for n in range(m)):
            return rec,seq[:L]
    return None,None

def perron_bracket(E):
    # Exact Collatz-Wielandt bracket from a positive integer test vector.
    # Shifted power iteration only proposes weights; inequalities certify.
    v=[10**12]*len(E); scale=10**14; D=10**9
    for n in range(100001):
        Av=[sum(v[j] for j in row) for row in E]
        if n%10==0:
            lo=min(D*a//b for a,b in zip(Av,v))
            hi=max((D*a+b-1)//b for a,b in zip(Av,v))
            if hi-lo<=3:
                assert all(lo*b<=D*a<=hi*b for a,b in zip(Av,v))
                return lo,hi,D,n
        v=[a+b for a,b in zip(Av,v)];M=max(v)
        v=[max(1,(a*scale+M-1)//M) for a in v]
    raise AssertionError('no narrow Perron bracket')

if __name__=='__main__':
    import sys,time
    for name,f,lo,hi,p,q,h,size,n,N,an,ad,L in CASES:
        if len(sys.argv)>1 and name not in sys.argv[1:]:continue
        t=time.monotonic();lo,hi=Fraction(lo),Fraction(hi);F=Field(f,lo,hi)
        print(name,'Pisot Schur margins',F.pisot(),flush=True)
        P=lcm(p,q);caps=tuple(int(i%p==0)+int(i%q==h) for i in range(P));S,E=automaton(F,caps)
        assert len(E)==size and n%P==0
        Q=minimize(E); print('  states',len(E),'quotient',len(Q),flush=True)
        assert list(forward(Q,n))[-1]==N and N<lo**n
        assert maxrow(Q,L)*ad**L<an**L and Fraction(an,ad)<lo
        assert hi**(p*q)<2**(p+q) and 1/(lo**p-1)+1/(lo**q-1)<1
        raw=1
        for c in caps:raw*=c+1
        assert raw>hi**P
        br=perron_bracket(Q); assert Fraction(br[1],br[2])<lo
        print('  Perron bracket',br,flush=True)
        if len(Q)<1000:
            rec,init=recurrence(Q,P); assert rec is not None
            print('  recurrence',rec,'initial',init,flush=True)
        print('  elapsed',round(time.monotonic()-t,2),flush=True)
