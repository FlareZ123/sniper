#!/usr/bin/env python3
"""Exact reproducible checks for two-valued composition ideals; Python stdlib only."""
from collections import Counter
from itertools import product
from functools import lru_cache

def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    while len(z)>1 and z[-1]==0:z.pop()
    return tuple(z)
def neg(a):return tuple(-x for x in a)
def sub(a,b):return add(a,neg(b))
def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b): z[i+j]+=x*y
    while len(z)>1 and z[-1]==0:z.pop()
    return tuple(z)
def prod(a):
    z=(1,)
    for x in a:z=mul(z,x)
    return z
@lru_cache(None)
def power(r,a):return prod([(0,)+(1,)*r]*a)
@lru_cache(None)
def H(r,a):
    z=(0,)
    for j in range(a+1):z=add(z,power(r,j))
    return z
@lru_cache(None)
def B(r,m,a):return add(power(r,a+1),mul((0,)*(r+1)+(1,)*(m-r),H(r,a)))
def blocks(w,r,m):
    out=[0]
    for x in w:
        if x==r:out[-1]+=1
        elif x==m:out.append(0)
        else:raise ValueError(w)
    return tuple(out)
def host(a,r,m):
    z=[]
    for j,k in enumerate(a):
        if j:z.append(m)
        z.extend([r]*k)
    return tuple(z)
@lru_cache(None)
def greedy(w):
    F=(1,);nxt={}
    for a in reversed(w):
        for k in range(1,a+1):nxt[k]=F
        G=(1,)
        for k,v in nxt.items():G=add(G,(0,)*k+v)
        F=G
    return F
def literal(w):
    U={()}
    for a in w:U|={u+(x,) for u in U for x in range(1,a+1)}
    c=Counter(map(sum,U));return tuple(c[i] for i in range(sum(w)+1))
def unimodal(f):
    dec=False
    for x,y in zip(f,f[1:]):
        if x>y:dec=True
        if dec and x<y:return False
    return True
def lc(f):return all(y*y>=x*z for x,y,z in zip(f,f[1:],f[2:]))
def normal(a,m):return tuple(sorted(x for x in a if x not in (0,m))),a.count(0)+2*a.count(m)
def check():
    factor=brute=transfers=lc_checks=unimod=equiv=0
    for m in range(2,9):
        for a in range(41):
            good=a in (0,1,2,m) or (a==3 and m>=3)
            assert lc(B(1,m,a))==good,(m,a,B(1,m,a))
            lc_checks+=1
        assert B(1,m,m)==mul(B(1,m,0),B(1,m,0))
    for r in range(1,4):
        for m in range(r+1,6):
            seen={};rev={}
            N=10 if r==1 else 8
            for n in range(N+1):
                for w in product((r,m),repeat=n):
                    a=blocks(w,r,m);f=greedy(w)
                    assert sub((1,),mul((1,)+(-1,)*m,f))==prod(B(r,m,z) for z in a),(w,f)
                    factor+=1
                    if n<=5:
                        assert f==literal(w),(w,f,literal(w));brute+=1
                    if r==1:
                        v=normal(a,m)
                        assert f not in seen or seen[f]==v,(m,w,f,v,seen[f]);seen[f]=v
                        assert v not in rev or rev[v]==f,(m,w,v,f,rev[v]);rev[v]=f
                        equiv+=1
                        if sum(not (z in (0,1,2,m) or (z==3 and m>=3)) for z in a)<=1:
                            assert unimodal(f),(m,w,f);unimod+=1
                    for i,x in enumerate(a):
                        for j,y in enumerate(a):
                            if x<y+2:continue
                            b=list(a);b[i]-=1;b[j]+=1
                            delta=mul((0,)*(r+1)+(1,)*(m-r),mul(power(r,y+1),mul(H(r,x-y-2),prod(B(r,m,z) for k,z in enumerate(a) if k not in (i,j)))))
                            g=greedy(host(b,r,m));assert sub(g,f)==delta and all(z>=0 for z in delta),(w,a,b)
                            transfers+=1
    print(f'PASS: {factor} factorizations; {brute} independent literal sets; {transfers} exact transfers; {equiv} equivalences; {lc_checks} defect LC tests; {unimod} proved-subclass checks')
if __name__=='__main__':check()
