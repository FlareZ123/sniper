"""Exact iid gap-pressure and fixed-base saturated inequalities for singleton b.

All pressure rows are necessary under normalized-core injectivity.
No spectral-radius numerical computation is accepted as evidence.
"""
from fractions import Fraction as F
import math,random
from residual_lrat import gapword

SCALE=10**9
def gap_data(weights,u):
    assert len(weights)==9 and all(isinstance(z,int) and z>=0 for z in weights)
    W=sum(weights);assert W>0 and len(u)==5 and any(u) and all(z>=0 for z in u)
    p=[F(z,W) for z in weights]
    tails=[sum(p[k:]) for k in range(9)]
    H=[[tails[r+l] for l in range(5)] for r in range(5)]
    return p,H

def internal(p,w):
    l,g,r=gapword(w)
    return l,math.prod(p[j] for j in g),r

def gap_rankone_row(base,ws,weights,u,scale=SCALE):
    p,H=gap_data(weights,u)
    v=[min(H[r][l]/u[r] for r in range(5) if u[r]) for l in range(5)]
    assert all(u[r]*v[l]<=H[r][l] for r in range(5) for l in range(5))
    def c(w):
        l,z,r=internal(p,w);return z*u[r]*v[l]
    b=1-sum(c(w) for w in base if 'a' in w)
    assert b>=0,(base,weights,u,b)
    return [int(scale*c(w)) for w in ws],int(scale*b),('gap-pressure',tuple(weights),tuple(str(x) for x in u))

def random_gap_rows(R,base,ws,n=200):
    rng=random.Random(92655)
    for t in range(n):
        weights=[rng.randrange(100) for i in range(9)]
        if t%3==0:weights=[rng.randrange(1000),rng.randrange(1000)]+[rng.randrange(20) for i in range(7)]
        if t%3==1:
            k=rng.randrange(1,5);weights=[rng.randrange(100) if i<=k else 0 for i in range(9)]
        tails=[sum(weights[i:]) for i in range(9)]
        for k in (0,1,2,3,4):
            u=[F(tails[r+k],max(1,tails[k])) for r in range(5)]
            if any(u):R.add(*gap_rankone_row(base,ws,weights,u))

def saturated_H(base,p,H,m):
    """K=(I+B+...+B^m)H, exact rational matrix."""
    assert isinstance(m,int) and m>=0
    B=[[F(0) for _ in range(5)] for _ in range(5)]
    for w in base:
        if 'a' not in w:continue
        l,z,r=internal(p,w)
        for t in range(5):B[t][r]+=z*H[t][l]
    K=[row[:] for row in H];Z=[row[:] for row in H]
    for _ in range(m):
        Z=[[sum(B[r][k]*Z[k][l] for k in range(5)) for l in range(5)] for r in range(5)]
        K=[[K[r][l]+Z[r][l] for l in range(5)] for r in range(5)]
    return K

def saturated_gap_row(base,ws,weights,u,m=12,scale=SCALE):
    p,H=gap_data(weights,u);K=saturated_H(base,p,H,m)
    v=[min(K[r][l]/u[r] for r in range(5) if u[r]) for l in range(5)]
    assert all(u[r]*v[l]<=K[r][l] for r in range(5) for l in range(5))
    vals=[]
    for w in ws:
        l,z,r=internal(p,w);vals.append(int(scale*z*u[r]*v[l]))
    return vals,scale,('saturated-gap',tuple(weights),tuple(str(x) for x in u),m)

def spectral_disjunction(base,ws,weights,q,m=0,scale=SCALE):
    """At least one returned row is necessary. q maps a nonempty
    subset of trailing states to positive rational weights.
    For m>=0, the rows use K=(I+B+...+B^m)H and only new words,
    so no subtraction of fixed words is needed."""
    assert q and all(0<=r<=4 and z>0 for r,z in q.items())
    p,H=gap_data(weights,[F(1)]*5);K=saturated_H(base,p,H,m)
    out=[]
    for t in sorted(q):
        vals=[]
        for w in ws:
            l,z,r=internal(p,w)
            vals.append(int(scale*z*K[t][l]*q.get(r,0)/q[t]))
        out.append((vals,scale,('gap-disjunction',t,tuple(weights),tuple((r,str(z)) for r,z in sorted(q.items())),m)))
    return out

def self_test():
    from residual_lrat import ALL,sp_add
    rng=random.Random(260410);count=0
    for _ in range(500):
        base=['b'];R=set();ws=[]
        for w in rng.sample(ALL,rng.randrange(1,18)):
            S=sp_add(base+ws,R,w)
            if S is None:continue
            R=S
            if not ws and rng.random()<.5:base.append(w)
            else:ws.append(w)
        if not ws:continue
        for t in range(3):
            weights=[rng.randrange(20) for _ in range(9)]
            if not any(weights):continue
            u=[F(rng.randrange(20),20) for _ in range(5)]
            if not any(u):continue
            for row,b,_ in (gap_rankone_row(base,ws,weights,u),saturated_gap_row(base,ws,weights,u,m=4)):
                assert sum(row)<=b,(base,ws,weights,u,row,b)
            q={i:z for i,z in enumerate(u) if z}
            assert any(sum(row)<=b for row,b,_ in spectral_disjunction(base,ws,weights,q,m=4))
            count+=1
    print('PASS',count,'exact gap pressure, saturated row and disjunction diagnostics')
if __name__=='__main__':self_test()
