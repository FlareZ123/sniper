#!/usr/bin/env python3
"""Exact degree-six planar detector certificate (A34). Python 3 standard library only.
No prime scan or floating point. Universal splitting-ring norm products plus finite
modular orbit certificates. Run: python3 planar_cap6_agent34.py
"""
from collections import defaultdict
from functools import lru_cache
from itertools import permutations, product, combinations
from math import gcd, factorial

M = ((1,-4,0,0,0),(0,0,2,4,-12),(0,0,4,2,-12),(4,-14,0,0,0),(0,0,6,6,-23))
U=(-1,2,2,2,-6); V=(-1,-2,-2,-2,-3)
B=((-63,744,-1008),(-248,3136,-4356),(-504,6534,-9160))
F=(24,184,140,17,18,1); G=(-82968,-207664,6087,1) # ascending
H=(-168,-1280,-1036,-23,-133)
H0=(-10840,-6222,7); H1=(-106600,-245994,2371)
QP=(-426721244472,-2673926903120,-142464604492,-366529963257,-23934909267)
DP=1977339227408
IP=(137195180728,186927946880,11027744908,22797991249,1303869731)
EP=15818713819264
Q0=(2039633153690082165172670431857492,5071285001488019047984105874798895,-235642464728033074562832966358338)
D0=2856840584925634270886779620450625
Q1=(-1335646342054333506379114014191164972996,-3387472168796056527088698115218900485085,-14804117163594432177890081451959612231)
D1=237026349650110024186934331549547455000
IR=(-3934144725524,229956704835,37674561); ER=855190732960175600
CAP_A=((0,1,5),(0,3,4),(0,4,5),(1,2,5),(2,3,4),(2,4,5))
CAP_B=((0,1,6),(0,3,4),(0,4,6),(1,2,5),(1,5,6),(2,3,5),(3,4,5),(4,5,6))

def eye(n):return tuple(tuple(int(i==j) for j in range(n)) for i in range(n))
def mm(a,b,p=None):
    z=tuple(zip(*b)); out=tuple(tuple(sum(x*y for x,y in zip(r,c)) for c in z) for r in a)
    return out if p is None else tuple(tuple(x%p for x in r) for r in out)
def mpow(a,n,p=None):
    b=eye(len(a))
    while n:
        if n&1:b=mm(b,a,p)
        a=mm(a,a,p);n//=2
    return b
def score(u,a,v):return mm(mm((u,),a),tuple((x,) for x in v))[0][0]
def mscale(a,c):return tuple(tuple(c*x for x in r) for r in a)
def madd(a,b):return tuple(tuple(x+y for x,y in zip(r,s)) for r,s in zip(a,b))
def matpoly(f,a):
    out=mscale(eye(len(a)),0)
    for c in reversed(f):out=madd(mm(out,a),mscale(eye(len(a)),c))
    return out

def pmul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return tuple(out)
def ppow(a,k):
    out=(1,)
    for _ in range(k):out=pmul(out,a)
    return out
def prem(a,f):
    out=list(a)+[0]*max(0,len(f)-1-len(a)); n=len(f)-1
    assert f[-1]==1
    for k in range(len(out)-1,n-1,-1):
        c=out[k]
        for i in range(n):out[k-n+i]-=c*f[i]
    return tuple(out[:n])
def deriv(f):return tuple(i*f[i] for i in range(1,len(f)))
def check_spectral(f,a,u,v,shift,h):
    assert matpoly(f,a)==mscale(eye(len(a)),0)
    n=len(f)-1;mom=[score(u,mpow(a,i+shift),v) for i in range(n)]
    hn=tuple(sum(f[n-k]*mom[i-k] for k in range(i+1)) for i in reversed(range(n)))
    assert hn==h

def spectral_checks():
    check_spectral(F,M,U,V,1,H)
    check_spectral(G,B,(-1,6,-6),(-1,-2,-3),0,H0)
    check_spectral(G,B,(7,-72,90),(7,24,45),0,H1)
    assert prem(pmul(IP,deriv(F)),F)==(EP,0,0,0,0)
    assert prem(pmul(IR,deriv(G)),G)==(ER,0,0)
    assert prem(pmul(QP,deriv(F)),F)==tuple(DP*x for x in H)
    assert prem(pmul(Q0,ppow(deriv(G),3)),G)==prem(pmul((0,D0),ppow(H0,3)),G)
    assert prem(pmul((0,1),pmul(Q1,ppow(deriv(G),3))),G)==prem(pmul((D1,),ppow(H1,3)),G)

@lru_cache(None)
def compositions(n,k):
    if k==0:return ((),) if n==0 else ()
    return tuple((i,)+t for i in range(n+1) for t in compositions(n-i,k-1))

class Split:
    """Z[a0,...,a(n-2)]/(successive monic divided differences of f).
    g_i = sum_{k=i}^n f[k] h_{k-i}(a0,...,ai).
    Rewrite a_i^(n-i) by minus its lower terms, largest i first.
    Every rewrite decreases reverse lex, so normal forms are exact.
    No division or choice of an algebraic number field is used.
    """
    def __init__(self,f):
        self.n=len(f)-1;n=self.n;self.zero=(0,)*(n-1);self.one={self.zero:1};self.rel=[]
        self.roots=[]
        for i in range(n-1):
            root=tuple(int(i==j) for j in range(n-1));self.roots.append({root:1})
            d={}
            for k in range(i,n+1):
                for e in compositions(k-i,i+1):
                    e=e+(0,)*(n-2-i)
                    if f[k]:d[e]=-f[k]
            lead=tuple(n-i if j==i else 0 for j in range(n-1));assert d.pop(lead)==-1
            self.rel.append(d)
        self.roots.append(self.add([{self.zero:-f[n-1]}]+[{next(iter(r)):-1} for r in self.roots]))
    @lru_cache(None)
    def redmon(self,e):
        for i in reversed(range(self.n-1)):
            if e[i]>=self.n-i:
                base=list(e);base[i]-=self.n-i;out=defaultdict(int)
                for k,c in self.rel[i].items():
                    k2=tuple(a+b for a,b in zip(base,k))
                    for a,b in self.redmon(k2).items():out[a]+=c*b
                return {k:v for k,v in out.items() if v}
        return {e:1}
    def add(self,ps):
        out=defaultdict(int)
        for p in ps:
            for k,c in p.items():out[k]+=c
        return {k:v for k,v in out.items() if v}
    def scale(self,p,c):return {e:c*x for e,x in p.items() if c*x}
    def mul(self,p,q):
        raw=defaultdict(int)
        for e,a in p.items():
            for f,b in q.items():raw[tuple(x+y for x,y in zip(e,f))]+=a*b
        out=defaultdict(int)
        for e,a in raw.items():
            for k,c in self.redmon(e).items():out[k]+=a*c
        return {k:v for k,v in out.items() if v}
    def eval(self,q,r):
        out={}
        for c in reversed(q):out=self.add([self.mul(out,r),{self.zero:c}])
        return out
    def const(self,p):
        assert set(p)<={self.zero},p
        return p.get(self.zero,0)

def norm(f,q,ring):
    A=Split(f);qv=[A.eval(q,r) for r in A.roots];p=A.one
    for s in permutations(range(A.n)):
        w=[A.mul(qv[i],A.roots[j]) for i,j in enumerate(s)];z=A.add(w)
        if ring:
            assert len(w)==3
            z=A.add([A.mul(A.mul(z,z),z),A.scale(A.mul(A.mul(w[0],w[1]),w[2]),-27)])
        p=A.mul(p,z)
    return abs(A.const(p))

def norm_checks():
    p=norm(F,QP,False)*DP*EP
    r0=norm(G,Q0,True)*D0*ER*abs(G[0]);r1=norm(G,Q1,True)*D1*ER*abs(G[0])
    a=gcd(p,r0);b=gcd(p,r1)
    assert a==2**34*5**2*43
    assert b==2**48*5**2*7**3*37*43*2371
    print('Exact split-ring gcds:',a,b)

@lru_cache(None)
def extensions(r,n):
    if n==0:return (((),1),)
    out=[]
    for a in range(r+1):
        coef=1 if a<r else -r
        for tail,c in extensions(r+int(a==r),n-1):out.append(((a,)+tail,coef*c))
    return tuple(out)
def canon(a):
    seen={};return tuple(seen.setdefault(x,len(seen)) for x in a)
def parts(n):return tuple(a for a,c in extensions(0,n))
def ringmat(w):
    P=parts(w);ix={a:i for i,a in enumerate(P)};M=[]
    for a in P:
        row=[0]*len(P)
        for b,c in extensions(max(a)+1,w):
            for i in range(w):
                j=(i+1)%w
                c*=len({a[i],a[j],b[i]})*len({b[i],b[j],a[j]})
            row[ix[canon(b)]]+=c
        M.append(tuple(row))
    return tuple(M)
def capval(w,faces,s):
    out=[]
    for a in parts(w):
        z=0
        for b,c in extensions(max(a)+1,s):
            d=a+b
            for f in faces:c*=-len(set(d[i] for i in f))
            z+=c
        out.append(z)
    return tuple(out)
def caprow(v,w):return tuple(x*(-1)**max(a)*factorial(max(a)) for a,x in zip(parts(w),v))
def degrees(w,faces,s):
    E={tuple(sorted(e)) for f in faces for e in combinations(f,2)};d=[0]*(w+s)
    for i,j in E:d[i]+=1;d[j]+=1
    return tuple(d)
def transfer_checks():
    P=parts(3);T=ringmat(3);groups=[tuple(i for i,a in enumerate(P) if max(a)==r) for r in range(3)]
    for i,a in enumerate(P):assert tuple(sum(T[i][j] for j in J) for J in groups)==B[max(a)]
    c0=capval(3,((0,1,2),),0);c1=capval(3,((0,1,3),(1,2,3),(0,2,3)),1)
    assert c0==(-1,-2,-2,-2,-3) and c1==(7,24,24,24,45)
    va=capval(4,CAP_A,2);vb=capval(4,CAP_B,3)
    assert degrees(4,CAP_A,2)==(4,3,4,3,4,4)
    assert degrees(4,CAP_B,3)==(4,4,3,4,4,5,4)
    return ringmat(4),caprow(va,4),vb

def path_score(p,a):return score(U,mm(M,a,p),V)%p
def ring_score(p,c):return score((7,-72,90),c,(7,24,45))%p

def orbit(p,q,L,expect,zeros):
    """q=p or p^2, q=1 mod3. A=M^(q^t), C=B^((q^t-1)/3)."""
    a=mpow(M,q,p);c=mpow(B,(q-1)//3,p);start=(a,c);fix=c
    both=[];pathbad=[]
    for k in range(1,L+1):
        x=path_score(p,a);y=ring_score(p,c)
        if x==0:pathbad.append((k,y))
        if x==0 and y==0:both.append(k)
        a=mpow(a,q,p);c=mm(mpow(c,q,p),fix,p)
    assert (a,c)==start and tuple(pathbad)==expect and tuple(both)==zeros
    print('orbit',p,q,L,tuple(pathbad),'both zero',tuple(both))

def orbit_checks(T,u,v):
    # p=5 odd exponents: start k=1 and raise by 25, all path scores nonzero.
    a=mpow(M,5,5);start=a
    for _ in range(2):
        assert path_score(5,a)!=0;a=mpow(a,25,5)
    assert a==start
    orbit(5,25,2,((1,3),),())
    orbit(7,7,18,(),())
    orbit(37,37,6,((2,3),(5,2)),())
    orbit(43,43,6,((3,16),),())
    orbit(2371,2371,6,((3,21),(6,0)),(6,))
    p=2371;q=p**6;a=mpow(T,(q-5)//4,p);start=a;fix=mpow(T,5*(q-1)//4,p)
    out=[]
    for _ in range(2):
        out.append(score(u,a,v)%p);a=mm(mpow(a,q,p),fix,p)
    assert a==start and out==[1167,1167]
    print('width-four orbit',out)

if __name__=='__main__':
    spectral_checks();norm_checks();T,u,v=transfer_checks();orbit_checks(T,u,v)
    print('PASS exact arithmetic, transfer, degree and exhaustive orbit certificates.')
