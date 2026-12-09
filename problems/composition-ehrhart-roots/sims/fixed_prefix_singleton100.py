"""Exact diagnostic for fixed-prefix singleton-tail coefficient identity.
No external libraries. Python 3.
"""
from fractions import Fraction as F
from math import comb
import random

def binoms(x,m):
    z=[F(1)]
    for i in range(1,m+1):
        z.append(z[-1]*(x-i+1)/i)
    return z

def moments(parts,u,J=0):
    M=sum(parts)+J
    f=[F(1)]+[F(0)]*M
    for r in parts:
        c=binoms(r*u,M)
        f=[sum(c[r+j-i]*f[i] for i in range(r+j+1)) for j in range(M-r+1)]
        M-=r
    return f

def discards(parts,u):
    M=sum(parts); f=[F(1)]+[F(0)]*M
    out=[]; s=0
    for r in parts:
        c=binoms(r*u,M)
        d=[sum(c[r-h-i]*f[i] for i in range(r-h+1)) for h in range(1,r+1)]
        s+=r;out.append((s,d))
        f=[sum(c[r+j-i]*f[i] for i in range(r+j+1)) for j in range(M-r+1)]
        M-=r
    return out

def formula(parts,b,u):
    N=sum(parts)+b+1
    ans=binoms(N*u,N-1)[-1]/N
    for s,d in discards(parts,u):
        l=N-s
        for h in range(2,len(d)+1):
            ans+=F(h-1,l)*d[h-1]*binoms(l*u,l+h-1)[-1]
    return ans

def comp(n):
    if n==0:yield ()
    else:
        for k in range(1,n+1):
            for t in comp(n-k):yield (k,)+t

def count(parts,t):
    s=0;f=[1]
    for r in parts:
        s+=r
        g=[0]*(s*t+1)
        for i,v in enumerate(f):
            for j in range(s*t-i+1):g[i+j]+=v*comb(j+r-1,r-1)
        f=g
    return sum(f)

def main():
    rng=random.Random(100); tests=0; literal=0
    for s in range(1,8):
        for p in comp(s):
            for b in (0,1,2,5,11):
                for u in (F(-3,7),F(0),F(1,5),F(1,2),F(4,5),F(1),F(2),F(8,3)):
                    assert formula(p,b,u)==moments(p+(1,)*b,u)[0],(p,b,u)
                    tests+=1
                for t in (0,1,2):
                    assert formula(p,b,F(t+1))==count(p+(1,)*b,t),(p,b,t)
                    literal+=1
    for _ in range(200):
        p=tuple(rng.randint(1,5) for i in range(rng.randint(1,5)))
        b=rng.randint(0,30);u=F(rng.randint(-10,30),rng.randint(1,20))
        assert formula(p,b,u)==moments(p+(1,)*b,u)[0]
        tests+=1
    print('PASS',tests,'rational identities;',literal,'literal counts')
if __name__=='__main__':main()
