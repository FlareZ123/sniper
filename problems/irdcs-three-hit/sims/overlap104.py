#!/usr/bin/env python3
"""Exact reused-modulus certificate for 4..9-hit IRDCS (Agent104).

No numerical optimizer or third-party library is used. This verifies the
degree-14 polynomial identity, exact reflection symmetry, and all 3600 tensor
Bernstein inequalities used in reused-modulus-window-agent104.md. It does not
re-review A145's analytic midpoint/tail bound or A38's A-phase envelope.
"""
from fractions import Fraction as F
from math import comb

CC=(-13711,29172,-27711,14677,-5497,1198,-353)
W={0:F(1)}
for j,c in enumerate(CC,1):
    m=2*j
    for h in range(m+1):
        W[h]=W.get(h,F(0))+F(c*(-1)**(m-h)*comb(m,h)*comb(m+h,h),1000)

def add(p,q):
    r=p.copy()
    for key,v in q.items(): r[key]=r.get(key,F(0))+v
    return {k:v for k,v in r.items() if v}

def scale(p,c):
    return {k:v*c for k,v in p.items() if v*c}

def mul(p,q):
    r={}
    for (i,j),a in p.items():
        for (h,k),b in q.items():
            key=(i+h,j+k);r[key]=r.get(key,F(0))+a*b
    return {k:v for k,v in r.items() if v}

def eval_W(x):
    r={};xx={(0,0):F(1)}
    for e in range(15):
        r=add(r,scale(xx,W.get(e,F(0))))
        xx=mul(xx,x)
    return r

def row_sum(t,u,k):
    r={}
    for j in range(k):
        r=add(r,eval_W(add(u,scale(t,F(j)))))
    return r

def bernstein(p,D=14):
    out=[]
    for r in range(D+1):
        out.append([sum(c*F(comb(r,i),comb(D,i))*F(comb(s,j),comb(D,j))
          for (i,j),c in p.items() if i<=r and j<=s)
          for s in range(D+1)])
    return out

def affine(p,a,b,c,d):
    r={}
    for (i,j),v in p.items():
        for h in range(i+1):
            ah=v*comb(i,h)*a**(i-h)*(b-a)**h
            for k in range(j+1):
                key=(h,k)
                r[key]=r.get(key,F(0))+ah*comb(j,k)*c**(j-k)*(d-c)**k
    return {k:v for k,v in r.items() if v}

def main():
    t={(0,0):F(1,9),(1,0):F(1,72)}
    u={(0,1):F(1,9),(1,1):F(-1,9)}
    p=add(row_sum(t,u,9),scale(row_sum(t,t,8),F(-1)))

    # G9(t,u) is unchanged by reflecting its nine points about 1/2.
    # In the B parametrization this is exactly V -> 1-V. H is V-free.
    assert affine(p,F(0),F(1),F(1),F(0)) == p
    assert max(i for i,j in p)==14 and max(j for i,j in p)==14

    numerators=(0,1027,3478,4786,4970,4762,3121,0,0,0,0,0,0,0,0,0)
    caps=[F(z,100000) for z in numerators]
    comparisons=0
    for i,cap in enumerate(caps):
        # T=(i+X)/16,V=Y/2. Reflection covers the other V half.
        bb=bernstein(affine(p,F(i,16),F(i+1,16),F(0),F(1,2)))
        for row in bb:
            for value in row:
                assert value <= cap
                comparisons += 1
        print('box',i,'cap',cap,'maximum',max(map(max,bb)),flush=True)

    assert comparisons==16*15*15
    assert max(caps)==F(497,10000)<F(1,20)
    assert sum(caps)==F(692,3125)
    assert sum(caps)/F(16*72)==F(173,900000)
    assert all(caps[i]==0 for i in [0,*range(7,16)])
    assert F(1,9)+F(1,16*72)==F(43,384)
    assert F(1,9)+F(7,16*72)==F(15,128)

    assert F(1167,100000)-F(173,900000)==F(1033,90000)
    assert F(2164943,600000)+F(692,3125)==F(2297807,600000)
    def tail(n):
        return F(1033*n,90000)-F(2297807,600000)-F(387,n)
    assert tail(414)<0<tail(415)
    assert tail(415)==F(159757,149400000)

    # Q(415+k)=798785+10254379*k+20660*k^2.
    assert 20660*415**2-6893421*415-696600000==798785>0
    assert 41320*415-6893421==10254379>0
    C=F(25713,2500)
    assert F(99,100)*90==F(891,10)
    assert F(99,100)*45==F(891,20)
    assert C-F(99,10)==F(963,2500)>F(1,20)
    assert C*F(1,892)-F(891,20)*F(1,892**2)<F(1033,90000)
    print('PASS:',comparisons,'exact Bernstein inequalities; reflected B domain;')
    print('positive rebate only 43/384 < d/n < 15/128;')
    print('total B rebate <= 173*n/900000 + 692/3125; tail positive for n>=415.')

if __name__=='__main__':
    main()
