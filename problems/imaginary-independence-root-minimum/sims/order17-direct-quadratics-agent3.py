#!/usr/bin/env python3
"""All 5987 quadratic factors at n=17, r=10,11,12; exact integer interval replay."""
from math import comb,isqrt
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location("chain_certificate",Path(__file__).with_name("monotone-chain-quartic-agent3.py"))
C=importlib.util.module_from_spec(spec);spec.loader.exec_module(C)
W={10:[(1,1,0,0),(3,0,1,2),(8,0,1,1),(8,-1,1,2),(32,-1,5,1),(2,-1,0,2),(3,0,1,3),(2,0,1,1),(10,-1,3,2),(45,-7,50,26)],
11:[(1,0,0,0),(3,0,1,1),(2,1,4,0),(4,0,8,3),(2,-1,1,2)],
12:[(8,-2,3,2),(1,0,2,0)]}

def params(n,r):
    c=[1]+[0]*r
    for j in range(r):
        a=n//r+(j<n%r)
        for k in range(j+1,0,-1):c[k]+=a*c[k-1]
    m=(n-1)*(n-2)//6
    for b in range(1,min(c[-1],c[-2])+1):
        for a in range(1,2*m+1):
            d=a*a-4*b
            if d<=0 or isqrt(d)**2==d or d>(2*m-a)**2:continue
            yield a,b

def roots(a,b):
    delta=C.sqrt(C.I(a*a-4*b));zs=[]
    for sign in (-1,1):
        u=C.div(C.add(C.I(a),C.times(sign,delta)),C.I(2*b));den=C.add(C.I(1),u)
        assert u[0]>0
        zs.append((C.div(C.I(1),den),C.div(C.neg(C.sqrt(u)),den)))
    return zs

def exact(k,R,a,b,w):
    vals={}
    for j,z in enumerate(roots(a,b)):
        z1=(C.sub(C.I(1),z[0]),C.neg(z[1]));t=C.ONE
        for s in range(1,k+1):
            t=C.cmul(t,z1);v=t
            for d in range(s,R+1):
                vals[s,d]=vals.get((s,d),0)+C.add(C.times(w[2*j],v[0]),C.times(w[2*j+1],v[1]))[0]
                v=C.cmul(v,z)
    dp=[0]*(R+2)
    for s in range(k,0,-1):
        cur=[None]*(R+2)
        if s>1:cur[-1]=dp[-1]
        for d in range(R,s-1,-1):
            v=None if dp[d] is None else comb(k,s)*vals[s,d]+dp[d];o=cur[d+1]
            cur[d]=o if v is None else v if o is None else min(v,o)
        for d in range(s):cur[d]=cur[s]
        dp=cur
    assert dp[1] is not None
    return (w[0]+w[2])*C.S+dp[1]

if __name__=="__main__":
    for r,count,margin in [(10,3183,3616),(11,1813,988),(12,991,342416)]:
        n=0;least=None
        for a,b in params(17,r):
            n+=1
            for w in W[r]:
                m=exact(17-r,r,a,b,w)
                if m>0:break
            else:raise AssertionError((r,a,b))
            least=m if least is None else min(least,m)
        assert n==count and least*10**6//C.S==margin
        print(r,n,"minimum certified margin in millionths",margin)
    print("PASS: all 5987 quadratic factors excluded")
