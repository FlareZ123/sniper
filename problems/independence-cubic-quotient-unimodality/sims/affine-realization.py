"""Exact affine-ray realizations by joins of cluster graphs.
A block (j,s,m) means m copies of a disjoint union of j cliques K_s,
all blocks joined to one another. Graph polynomial is 1+sum m*((1+s*x)^j-1).
"""
from fractions import Fraction as F
from math import comb, lcm

def mul(p,q):
    z=[0]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):z[i+j]+=a*b
    return z

def valley(p):
    return next(((i,j) for i in range(len(p)-1) if p[i]>p[i+1]
        for j in range(i+1,len(p)-1) if p[j]<p[j+1]),None)

def B(m,i):return comb(m,i) if 0<=i<=m else 0

def slopes(m,h=3):
    assert m>=0 and h>=3
    if m==0:
        q=[F(0),F(3),F(1),F(3)]
    else:
        tstar=min(F(B(m,i+1)+B(m,i-1),B(m,i)) for i in range(m+1))
        delta=F(1,10*(m+2)**5)
        t=tstar-delta
        assert t>0
        q=[F(0),F(1),-t,F(1)]
    a=mul([B(m,i) for i in range(m+1)],q)
    assert all(v>0 for v in a[1:]) and valley(a)
    if h>3:
        i,j=valley(a)
        margin=min(a[i]-a[i+1],a[j+1]-a[j],abs(sum((-1)**k*v for k,v in enumerate(q))))
        eps=margin/F(4*h*2**m)
        q += [eps]*(h-3)
    a=mul([B(m,i) for i in range(m+1)],q)
    assert all(v>0 for v in a[1:]) and valley(a)
    assert sum((-1)**k*v for k,v in enumerate(q))<0
    return q,a

def fill(p):
    rem=p.copy(); blocks=[]
    for j in range(len(p)-1,1,-1):
        R=rem[j]
        if R<=0:return None
        k=0
        while R:
            R,digit=divmod(R,2**j)
            if digit:
                s=2**k;blocks.append((j,s,digit))
                for i in range(1,j+1):rem[i]-=digit*comb(j,i)*s**i
            k+=1
        assert rem[j]==0
    if rem[1]<=0:return None
    blocks.append((1,rem[1],1));return blocks

def graph_poly(blocks,d):
    p=[1]+[0]*d
    for j,s,k in blocks:
        for i in range(1,j+1):p[i]+=k*comb(j,i)*s**i
    return p

def witness(m,h=3):
    q,a=slopes(m,h)
    N=lcm(*(v.denominator for v in q))
    while True:
        p=[B(m,i)+int(N*v) for i,v in enumerate(a)]
        if valley(p) and (blocks:=fill(p)):
            assert graph_poly(blocks,m+h)==p
            assert sum((-1)**i*(int(N*v)+(i==0)) for i,v in enumerate(q))!=0
            return N,p,blocks
        N*=2

if __name__=='__main__':
    for m in range(21):
        for h in range(3,8):
            N,p,b=witness(m,h)
            print('PASS',m,h,'vertices',p[1],'blocks',len(b),'valley',valley(p))
