#!/usr/bin/env python3
"""Exact finite certificates and recurrence tests for marked branch-star cuts.
Usage: python check_branch_star.py [path/to/branch_star_certificate.json]
The proof of all parameter values is the companion manuscript, not these tests.
"""
import json, sys
from itertools import combinations
from pathlib import Path

DATA = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'im-results'/'branch_star_certificate_agent7.json'
D=json.loads(DATA.read_text())
def digits(s): return tuple(map(int,s))
def dot(x,y,q): return sum(a*b*c for a,b,c in zip(x,y,q))%3
def unit(d,j): return tuple(int(k==j) for k in range(d))
def canon(x):
    a=next(t for t in x if t)
    return tuple(a*t%3 for t in x)
def labs(s):
    w=[(-1,0)]+[(i,j) for i,t in enumerate(s) for j in range(t)]
    u=[(i,-1) for i in range(len(s))]+[(i,j) for i,t in enumerate(s) for j in range(1,t)]
    return u,w

def state(seed):
    r=seed['r']; s=[8]+[2]*(r-1); u,w=labs(s)
    q=[1]*len(w)+[2]*(r-1)+[1]; d=len(q)
    return (s,q,dict(zip(u,map(digits,seed['rows']))),dict((a,unit(d,j)) for j,a in enumerate(w)),[digits(seed['root'])]+list(map(digits,seed['branches'])),seed['kind'])
def check(S):
    s,q,U,W,C,kind=S; r=len(s); d=len(q); u,w=labs(s)
    assert r>=2 and all(t>=2 and t%6==2 for t in s) and max(s)>=8
    assert d==1+sum(s)+r and pow(2,q.count(2),3)==pow(2,r+1,3)
    assert set(U)==set(u) and set(W)==set(w) and len(C)==r+1
    V=[U[a] for a in u]+[W[a] for a in w]
    assert all(len(x)==d and set(x)<={0,1,2} for x in V+C)
    assert all(dot(x,x,q)==1 for x in V)
    assert len(set(map(canon,V)))==len(V)
    for a,b in combinations(u,2):
        expected=kind=='add' and {a,b}=={(0,-1),(1,-1)}
        assert bool(dot(U[a],U[b],q))==expected,('UU',a,b)
    assert all(dot(W[a],W[b],q)==0 for a,b in combinations(w,2))
    for a in u:
        for b in w:
            expected=(a[0]==b[0]) if a[1]==-1 else a!=b
            if kind=='delete' and a==(0,-1) and b==(0,1): expected=False
            assert bool(dot(U[a],W[b],q))==expected,('UW',a,b)
    for k,z in enumerate(C):
        assert dot(z,z,q)==(0 if k==0 else 2),('connector norm',k)
        assert all(dot(z,W[b],q) for b in w)
        for a in u:
            expected=a[1]!=-1 or (k!=0 and a==(k-1,-1))
            assert bool(dot(z,U[a],q))==expected,('connector',k,a)
    return len(V)*(len(V)-1)//2

def extend(S,branch=None):
    s,q,U,W,C,kind=S; r=len(s); d=len(q)
    s=s.copy(); q=q.copy(); U=U.copy(); W=W.copy(); C=C.copy()
    v=C[0 if branch is None else branch+1]
    wnew=6; res=3 if branch is None else 0; delta=wnew+res
    p=(1,)*6+(0,)*res
    for a,x in U.items(): U[a]=x+tuple(dot(x,v,q)*t%3 for t in p)
    for a,x in W.items(): W[a]=x+(0,)*delta
    Cnew=[]
    for k,z in enumerate(C):
        if branch is None and k==0: t=1
        else: t=next(t for t in (1,2) if (dot(z,v,q)+2*t)%3)
        Cnew.append(z+tuple(t*y%3 for y in p))
    if branch is None:
        P=list(map(digits,D['P'])); Z=list(map(digits,D['Z']))
        q += [1]*6+[2]*3
        for k in range(3):
            W[(r+k,0)]=unit(d+9,d+2*k); W[(r+k,1)]=unit(d+9,d+2*k+1)
            U[(r+k,-1)]=(0,)*d+P[k]+Z[k]
            U[(r+k,1)]=v+P[k+3]+Z[k+3]
            Cnew.append(v+(1,)*6+Z[k+3])
        s += [2]*3
    else:
        q += [1]*6
        for j in range(6):
            a=(branch,s[branch]+j)
            W[a]=unit(d+6,d+j)
            U[a]=v+tuple(int(k!=j) for k in range(6))
        s[branch]+=6
    return (s,q,U,W,Cnew,kind)

P=list(map(digits,D['P'])); Z=list(map(digits,D['Z']))
assert all(dot(P[i]+Z[i],P[j]+Z[j],[1]*6+[2]*3)==int(i==j) for i in range(6) for j in range(6))
assert all(sum(P[i])%3==(0 if i<3 else 2) for i in range(6))
checks=pairs=0
for seed in D['seeds']:
    S=state(seed)
    for branch in [None,0,None,1,seed['r'],None]:
        pairs+=check(S); checks+=1
        S=extend(S,branch)
    pairs+=check(S); checks+=1
print(f'PASS: {len(D["seeds"])} exact bases, {checks} configurations, {pairs} unordered pair checks; both recurrences and all connectors.')
