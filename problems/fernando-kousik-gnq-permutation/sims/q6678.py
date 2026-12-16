#!/usr/bin/env python3
"""Exact finite certificates and source identity checks for Q6.6--Q6.8.
Uses sibling q62.py for binary-field arithmetic; no external dependencies.
"""
from math import comb
from q62 import mul, power, trace, irreducibility_data


def original(e,p,x,digits):
    # Coefficients in Z=X+a, with Y=X^4+X=x and Z^(4^k)=Z+S_k(Y).
    c=[1]
    for k,m in digits:
        s=trace(x,k,p)
        for _ in range(m):
            b=[0]*(len(c)+1)
            for i,v in enumerate(c):
                b[i]^=mul(v,s,p)
                b[i+1]^=v
            c=b
    # For 0<=j<=11 the nonzero sums of Z^j over a in F4 are
    # j=3,6,9 -> 1; j=7 -> Y; j=11 -> Y^2.
    assert len(c)<=12
    out=0
    for j,s in [(3,1),(6,1),(7,x),(9,1),(11,mul(x,x,p))]:
        if j<len(c):out^=mul(c[j],s,p)
    return out


def q66(e,p,x):
    m=e//2;t=trace(x,e,p);a=trace(x,m-1,p);b=trace(x,m,p)
    y=power(x,4**(e-1),p)
    return power(y,2,p) if t==0 else mul(t,b,p)^power(a,2,p)^power(t,2,p)


def q67(e,p,x):
    t=trace(x,e,p);b=trace(x,3,p);w=mul(t,t^x,p)
    return power(b,2,p)^mul(w,1^power(power(x,3,p)^power(x,15,p),3,p),p)


def q68(e,p,x):
    t=trace(x,e,p);a=x^power(x,4,p)
    return power(x,32,p)^mul(power(t,2,p),1^power(a,9,p),p)


def digits66(e):return [(0,1),(e//2-1,2),(e-1,2),(e,1),(3*e//2-1,2)]
def digits67(e):return [(0,1),(1,3),(2,3),(3,2),(e,1),(e+1,1)]
def digits68(e):return [(0,1),(1,2),(2,1),(3,2),(e+1,2)]


def main():
    mods={4:0x11b,5:0x409,6:0x1009,7:0x4021,8:0x1002b}
    for e,p in mods.items():
        d=irreducibility_data(p)
        assert d[0]==2 and all(g==1 for _,g in d[1])
        print('Rabin',e,hex(p),d)
    for j,fn,dg,es in [(66,q66,digits66,[4,6]),(67,q67,digits67,[4]),(68,q68,digits68,[4])]:
        for e in es:
            p=mods[e]
            vals=[fn(e,p,x) for x in range(4**e)]
            assert all(y==original(e,p,x,dg(e)) for x,y in enumerate(vals))
            assert sorted(vals)==list(range(4**e))
            print('PP',j,e,'all',len(vals),'source identities and outputs verified')
    for j,fn,dg,collisions in [(67,q67,digits67,[(5,119,127,55),(7,55,288,7494),(8,30,95,39083)]),(68,q68,digits68,[(6,161,266,2183),(8,466,532,35987)])]:
        for e,a,b,c in collisions:
            p=mods[e]
            assert 0<=a<b<4**e
            assert fn(e,p,a)==fn(e,p,b)==c==original(e,p,a,dg(e))==original(e,p,b,dg(e))
            print('collision',j,e,a,b,c)
    print('Q6.6--Q6.8 finite certificates PASS')

if __name__=='__main__':main()
