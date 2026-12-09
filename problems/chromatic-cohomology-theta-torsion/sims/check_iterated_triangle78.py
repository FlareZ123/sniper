#!/usr/bin/env python3
"""Exact local Smith diagnostic for the 27-vertex cactus triple-factor theorem.
Uses the literal central K_c relation matrix for c<=3 and the proven rooted
leaf/triangle decompositions for the 512 supports of the nine-vertex sun.
Does not construct the full 27-vertex integer matrix.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product, combinations
from math import comb
from check_decorated_cycles78 import smith_sparse


def conv(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def powpoly(p,n):
    out=[1]
    for _ in range(n):out=conv(out,p)
    return out

@lru_cache(None)
def core(c,m,s):
    d=m-1
    monos=list(product(range(m),repeat=c))
    grades=defaultdict(list);cols=defaultdict(set)
    for p in monos:grades[sum(p)].append(p)
    for u,v in combinations(range(c),2):
        for p in monos:
            col=[]
            for i in range(m):
                q=list(p);q[u]+=i;q[v]+=d-i
                if max(q)<m:col.append(tuple(q))
            if col:cols[sum(p)+d].add(tuple(sorted(col)))
    out={}
    for grade,ps in grades.items():
        ii={p:i for i,p in enumerate(ps)}
        cs=[{ii[p]:1 for p in col} for col in cols[grade]]
        cs += [{i:m} for i,p in enumerate(ps) if d in p[:s]]
        f,t=smith_sparse(len(ps),cs)
        out[grade]=(f,Counter(t))
    return out

@lru_cache(None)
def profile(c,l,p,e,i,m):
    W=[1]*m;T=[1]*(m-1);F=[1]*(m-2);TF=conv(T,F)
    outside=conv(conv(powpoly(T,p),powpoly(conv(W,T),e)),powpoly(W,i))
    out=defaultdict(lambda:[0,Counter()])
    for s in range(l+1):
        w=conv(outside,powpoly(TF,l-s));shift=s*(m-2);choose=comb(l,s)
        for g,(f,tor) in core(c,m,s).items():
            for j,mult in enumerate(w):
                z=out[g+shift+j];z[0]+=f*mult*choose
                for order,count in tor.items():z[1][order]+=count*mult*choose
    return dict(out)

def shape(U):
    c=l=p=e=i=0
    for v in range(3):
        x=bool(U&(1<<v));a=bool(U&(1<<(3+2*v)));b=bool(U&(1<<(4+2*v)))
        if x:
            c+=1;l+=a and b;p+=a!=b
        else:e+=a and b;i+=a!=b
    return c,l,p,e,i

def check(m):
    q=m-2;delta=5*(m-2)-1
    C=profile(3,3,0,0,0,m)
    fc,tc=C.get(delta,(0,Counter()))
    assert set(tc)<= {m}
    assert C[delta+1][1][m*q]==1
    fs=0;ts=Counter()
    for U in range(512):
        a=U.bit_count();f,t=profile(*shape(U),q).get(delta-a,(0,Counter()))
        if U!=511:assert set(t)<={q}
        fs+=f;ts.update(t)
    assert ts[q*(q-2)]==1 and set(ts)<={q,q*(q-2)}
    old_count=sum(tc.values());new_count=sum(ts.values())
    assert fc-fs>=new_count
    tor=Counter({m:fc-fs-new_count+old_count})
    for order,count in ts.items():tor[m*order]+=count
    assert tor[m*q*(q-2)]==1
    print('m',m,'target',delta,'old-free',fc,'top-free',fs,'old-tor',dict(tc),'top-tor',dict(ts),'scaled-tor',dict(tor),flush=True)

if __name__=='__main__':
    for m in range(6,13):check(m)
    print('PASS 7 exact local Smith sun profiles; 3584 induced-support contributions')
