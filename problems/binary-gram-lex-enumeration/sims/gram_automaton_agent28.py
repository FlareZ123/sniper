"""Exact bounded certificate; no sequence fitting or external packages."""
from collections import defaultdict
from itertools import product
from fractions import Fraction

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def denominator(m):
    D=[1]
    for k in range(1,m+1):
        r=min(m,2*k)-k
        for _ in range(r+1): D=mul(D,[1,-2**k])
        for _ in range(r): D=mul(D,[1,2**k])
    return D

def counts(m,nmax):
    pairs=[(i,j) for i in range(m) for j in range(i,m)]
    full=(1<<(m-1))-1
    transitions=[[] for _ in range(full+1)]
    for x in product(range(2),repeat=m):
        a=sum((x[i]*x[j])<<k for k,(i,j) in enumerate(pairs))
        inc=sum((x[i]<x[i+1])<<i for i in range(m-1))
        dec=sum((x[i]>x[i+1])<<i for i in range(m-1))
        for B in range(full+1):
            if not (dec&~B): transitions[B].append((B|inc,a))
    good=set()
    for g in range(1<<len(pairs)):
        rows=[0]*m
        for k,(i,j) in enumerate(pairs):
            if g>>k&1:
                rows[i]|=1<<(m-1-j)
                rows[j]|=1<<(m-1-i)
        if all(rows[i]>rows[i+1] for i in range(m-1)): good.add(g)
    dp={(0,0):1}; seq=[]
    for n in range(nmax+1):
        seq.append(sum(dp.get((full,g),0) for g in good))
        if n==nmax: break
        nextdp=defaultdict(int)
        for (B,g),v in dp.items():
            for C,a in transitions[B]: nextdp[C,g^a]+=v
        dp=nextdp
    return seq,len(good)

# Reduced numerators, ascending coefficient order.
nums={2:[0,0,3,-1,-8],
      3:[0,0,0,9,-47,-16,124,224,-320,512],
      4:[0,0,0,0,58,-227,-9052,68976,-16960,-1025408,3055104,-3796992,2834432,-2490368,2097152]}
extra={2:[[1,-2]],3:[],4:[[1,2]]}
# P_m / (D_m / product(extra[m])). D_m times the proposed series
# equals P_m times product(extra[m]).

def closed4(n):
    return (Fraction(4**n*(6*n*n-219*n+820),6144)
      -Fraction(2**n*(3*n+32),288)
      -Fraction(113*(-8)**n,49152)+Fraction(16**n,512)
      -Fraction((-4)**n*(13*n-164),6144)
      +Fraction(8**n*(288*n-3473),147456))

def check():
    for m in (2,3,4):
        D=denominator(m); bound=len(D)+m-2
        a,g=counts(m,bound)
        left=mul(D,a)[:bound+1]
        P=nums[m]
        for factor in extra[m]: P=mul(P,factor)
        assert left==P+[0]*(bound+1-len(P)),(m,left,P)
        print(f'm={m} |G|={g} degD={len(D)-1} numerator bound={bound} exact coefficients={bound+1}, sequence={a}')
        if m==4:
            # The rational series of the published formula, with n=0,...,3
            # replaced by zero, has denominator dividing D.
            b=[0]*4+[closed4(n) for n in range(4,bound+1)]
            assert a==b
        if m==3:
            b=[0]*3+[3*8**n/Fraction(128)+(18*n-105-17*(-1)**n)*4**n/Fraction(768)-(6*n-19-3*(-1)**n)*2**n/Fraction(96) for n in range(3,bound+1)]
            assert a==b
        if m==2:
            b=[0]*2+[3*4**n/Fraction(16)+((-1)**n-1)*2**n/Fraction(16) for n in range(2,bound+1)]
            assert a==b
            assert a[4]!=4*a[3]+4*a[2]-16*a[1]
    print('All exact bounded polynomial identities passed.')
if __name__=='__main__': check()
