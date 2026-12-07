#!/usr/bin/env python3
"""Exact degree-22 output certificate. Standard library only."""
from fractions import Fraction as F
from pathlib import Path
import json
from verify_binary_pair_r9_agent3 import coeff,rho,to_bern,subdivide
from verify_binary_pair_r10_agent3 import pd_toeplitz

def pd_interval(t,bits=128):
    # True/False is proved, None means more precision required.
    if t[0]<=0:return False
    S=1<<bits
    def ceil(a,b):return -((-a)//b)
    def mul(x,y):
        a,b=x;c,d=y;v=(a*c,a*d,b*c,b*d)
        return min(v)//S,ceil(max(v),S)
    def div(x,y):
        a,b=x;c,d=y;assert c>0
        lo=(a*S//c,a*S//d,b*S//c,b*S//d)
        hi=(ceil(a*S,c),ceil(a*S,d),ceil(b*S,c),ceil(b*S,d))
        return min(lo),max(hi)
    def add(x,y):return x[0]+y[0],x[1]+y[1]
    def neg(x):return -x[1],-x[0]
    v=[(c*S//t[0],ceil(c*S,t[0])) for c in t]
    e=(S,S);a=[]
    for p in range(len(t)-1):
        z=v[p+1]
        for i in range(p):z=add(z,mul(a[i],v[p-i]))
        if e[0]<=0:return None
        q=div(neg(z),e)
        if q[0]>=S or q[1]<=-S:return False
        if q[0]<=-S or q[1]>=S:return None
        lo=0 if q[0]<=0<=q[1] else min(q[0]*q[0],q[1]*q[1])//S
        hi=ceil(max(q[0]*q[0],q[1]*q[1]),S)
        e=mul(e,(S-hi,S-lo))
        if e[0]<=0:return None
        a=[add(a[i],mul(q,a[p-1-i])) for i in range(p)]+[q]
    return True

def pd_exact(t):
    for bits in (80,160,320,640):
        z=pd_interval(t,bits)
        if z is not None:return z
    return pd_toeplitz(t)

def certify(base,k0,k,depth_limit=30):
    d=len(base[0])-1
    lag=[[c*rho(k0,j)/rho(k,j) for c in base[j]] for j in range(k0+1)]
    lag += [[F(0)]*(d+1) for _ in range(k-k0)]
    B=to_bern(lag);stack=[(0,0,B)];leaves=checks=mx=bad=0
    while stack:
        depth,left,B=stack.pop();mx=max(mx,depth)
        for c in B:
            checks+=1
            if not pd_exact(c):break
        else:leaves+=1;continue
        bad+=1
        if depth==depth_limit:raise ValueError(('failed interval',k,depth,left))
        L,R=subdivide(B);stack.extend([(depth+1,2*left+1,R),(depth+1,2*left,L)])
    return leaves,checks,mx,bad

if __name__=='__main__':
    records=json.loads(Path(__file__).with_name('binary-pair-r11-agent3.json').read_text())
    totals=[0,0,0]
    for k0,ks in [(22,[22]),(23,range(23,77))]:
        rec=records[str(k0)];assert rec[-1]=='toeplitz'
        base=coeff(11,k0,*rec)[:k0+1]
        for k in ks:
            leaves,checks,mx,bad=certify(base,k0,k)
            print(k,(leaves,checks,mx,bad),flush=True)
            totals[0]+=leaves;totals[1]+=leaves*(k0+3);totals[2]+=checks
    assert totals==[124,3182,3806],totals
    print('PASS 124 closed dyadic leaves, 3182 PD coefficient matrices, 3806 trials')
