#!/usr/bin/env python3
"""Deterministic all-degree modular reciprocal-lifting certificate.
Only integer arithmetic, modular polynomial gcd, Frobenius and CRT.
"""
from math import gcd, isqrt
from collections import defaultdict
import argparse
from check_boolean_three142 import matrix, expected

def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
def trim(a):
    while a and not a[-1]:a.pop()
    return a
def mul(a,b,p):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):c[i+j]+=x*y
    return trim([x%p for x in c])
def divrem(a,b,p):
    assert b and b[-1];a=a[:];q=[0]*max(0,len(a)-len(b)+1);v=pow(b[-1],-1,p)
    while a and len(a)>=len(b):
        k=len(a)-len(b);u=a[-1]*v%p;q[k]=u
        for j,c in enumerate(b):a[k+j]=(a[k+j]-u*c)%p
        trim(a)
    return trim(q),a
def divide(a,b,p):
    q,r=divrem(a,b,p);assert not r;return q
def monic(a,p):return [x*pow(a[-1],-1,p)%p for x in a] if a else []
def pgcd(a,b,p):
    while b:a,b=b,divrem(a,b,p)[1]
    return monic(a,p)
def rem(a,b,p):return divrem(a,b,p)[1]
def powmod(a,n,f,p):
    a=rem(a,f,p);b=[1]
    while n:
        if n&1:b=rem(mul(b,a,p),f,p)
        n>>=1
        if n:a=rem(mul(a,a,p),f,p)
    return b
def add(a,b,p,sign=1):return trim([((a[i] if i<len(a) else 0)+sign*(b[i] if i<len(b) else 0))%p for i in range(max(len(a),len(b)))])
def charpoly(a,p):
    n=len(a);a=[r[:] for r in a]
    for j in range(n-2):
        k=j+1;i=next((i for i in range(k,n) if a[i][j]),None)
        if i is None:continue
        a[i],a[k]=a[k],a[i]
        for row in a:row[i],row[k]=row[k],row[i]
        inv=pow(a[k][j],-1,p)
        for i in range(k+1,n):
            c=a[i][j]*inv%p
            if not c:continue
            for h in range(j,n):a[i][h]=(a[i][h]-c*a[k][h])%p
            for row in a:row[k]=(row[k]+c*row[i])%p
    assert all(a[i][j]==0 for i in range(n) for j in range(i-1))
    ps=[[1]]
    for j in range(n):
        z=[0]+ps[j][:]
        for h,c in enumerate(ps[j]):z[h]=(z[h]-a[j][j]*c)%p
        v=1
        for i in range(j-1,-1,-1):
            v=v*a[i+1][i]%p
            if not v:break
            c=v*a[i][j]%p
            for h,w in enumerate(ps[i]):z[h]=(z[h]-c*w)%p
        ps.append(z)
    return ps[-1]
def oddpart(f,p):
    """Product of monic irreducibles of odd multiplicity, once each."""
    if f==[1]:return f
    c=pgcd(f,trim([i*f[i]%p for i in range(1,len(f))]),p)
    w=divide(f,c,p);i=1;out=[1]
    while w!=[1]:
        y=pgcd(w,c,p);z=divide(w,y,p)
        if i%2:out=mul(out,z,p)
        w=y;c=divide(c,y,p);i+=1
    if c!=[1]:
        assert all(not x for i,x in enumerate(c) if i%p)
        out=mul(out,oddpart(c[::p],p),p)
    assert pgcd(out,trim([i*out[i]%p for i in range(1,len(out))]),p)==[1]
    return out
def badpart(f,p):
    """Odd multiplicities whose t^2-8 is nonzero nonsquare in root field."""
    f=oddpart(f,p);out=[1];h=rem([0,1],f,p);d=1
    while len(f)>1:
        if len(f)-1<2*d:
            d=len(f)-1;g=f
        else:
            h=powmod(h,p,f,p);g=pgcd(f,add(h,[0,1],p,-1),p)
        if g!=[1]:
            w=powmod([(-8)%p,0,1],(p**d-1)//2,g,p)
            out=mul(out,pgcd(g,add(w,[1],p),p),p)
            f=divide(f,g,p);h=rem(h,f,p)
        d+=1
    return out
def twist(v,p):
    mask=(1<<p)-1
    return (v>>p)|((v&mask)<<p)
def mult(v,p):
    mask=(1<<p)-1;a,b=v&mask,v>>p
    def up(a):return ((a<<1)&mask)^((a>>(p-1))<<1)
    def down(a):return (a&((1<<(p-1))-1))>>1
    return (up(a)^down(b))|((up(b)^down(a))<<p)
def seq(p):
    P=(p*p-1)*(1 if p%4==1 else 2);a,b=1,2
    for _ in range(P):
        yield a
        a,b=b,mult(b,p)^twist(a,p)
    assert (a,b)==(1,2)
def masks(p):
    # Partition bad polynomials into coprime atoms by gcd; no factor oracle.
    tab={(k,s):badpart(charpoly(matrix(k,s,p),p),p) for k in range(0,p,2) for s in (1,-1)}
    atoms=[]
    for f in tab.values():
        new=[]
        for a in atoms:
            g=pgcd(a,f,p);h=divide(a,g,p)
            if g!=[1]:new.append(g)
            if h!=[1]:new.append(h)
            f=divide(f,g,p)
        if f!=[1]:new.append(f)
        atoms=new
    assert all(pgcd(a,b,p)==[1] for i,a in enumerate(atoms) for b in atoms[:i])
    vals={}
    for key,f in tab.items():
        n=0
        for i,a in enumerate(atoms):
            g=pgcd(f,a,p);assert g==a or g==[1]
            if g==a:n|=1<<i;f=divide(f,a,p)
        assert f==[1];vals[key]=n
    weights={s:[vals[k,s*(-1)**a] if k%2==0 else 0 for a in range(2) for k in range(p)] for s in (1,-1)}
    def evalmask(v,s):
        z=0
        while v:
            bit=v&-v;z^=weights[s][bit.bit_length()-1];v^=bit
        return z
    return evalmask,tab
def combine(L,R,P,S):
    g=gcd(L,P);mod=P//g;new=L*mod;inv=pow(L//g,-1,mod) if mod>1 else 0
    ds=defaultdict(list)
    for s in S:ds[s%g].append(s)
    return new,sorted(r+L*(((s-r)//g)*inv%mod) for r in R for s in ds[r%g])
def census(cap):
    L=48;R={s:[m for m in range(0,48,2) if all(k%2==0 for k in expected(m,s).values())] for s in (1,-1)}
    for p in (p for p in range(5,cap+1,2) if prime(p)):
        states=list(seq(p));P=len(states);f,tab=masks(p);new={}
        for m in range(0,min(4*p+4,100),2):
            v=states[m%P]
            for s in (1,-1):
                assert bool(f(v,s))== (badpart(charpoly(matrix(m,s,p),p),p)!=[1]),(p,m,s)
        for s in (1,-1):
            S=[m for m in range(0,P,2) if not f(states[m],s)]
            LL,new[s]=combine(L,R[s],P,S)
        L,R=LL,new
        print(p,L,len(R[1]),len(R[-1]),flush=True)
    return L,R
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--prime-cap',type=int,default=113);args=ap.parse_args()
    L,R=census(args.prime_cap)
    if args.prime_cap==113:
        assert L==325085321573553340800 and len(R[1])==len(R[-1])==24
        assert min(x for x in R[1] if x>0)==1417111253590032000
        assert min(x for x in R[-1] if x>4)==1417111253590032000
    print('FINAL',L,R)
    print('MULTIPRIME142_PASS')
