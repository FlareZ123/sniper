#!/usr/bin/env python3
"""Exact certificates for marked-tree six-leaf growth, modulo 3.
The companion proof, not the finite replay, supplies the unbounded induction.
"""
import json,sys
from pathlib import Path
from itertools import combinations
DATA=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'im-results'/'marked_tree_growth_certificate_agent7.json'
D=json.loads(DATA.read_text())
def digits(s):return tuple(map(int,s))
def dot(x,y,q):return sum(a*b*c for a,b,c in zip(x,y,q))%3
def unit(d,j):return tuple(int(k==j) for k in range(d))
def canon(x):
    a=next(t for t in x if t)
    return tuple(a*t%3 for t in x)

def state(seed):
    parents=[-1];centers=[];leaves=[]
    for t in seed['sizes']:
        k=len(parents);centers.append(k);parents.append(0)
        for j in range(1,t):leaves.append(len(parents));parents.append(k)
    q=[1]*len(parents)+seed['resweights'];d=len(q)
    U=dict(zip(centers+leaves,map(digits,seed['rows'])))
    W={i:unit(d,i) for i in range(len(parents))}
    C={-2:digits(seed['root']),-1:digits(seed['root1']),**({0:digits(seed['root2'])} if seed['root2'] else {})}
    C.update(zip(centers,map(digits,seed['branches'])))
    C.update(zip(leaves,map(digits,seed['leafconnectors'])))
    return (parents,centers,q,U,W,C,seed['kind'],centers[1],seed.get('deleted_w',2))

def subtree(parents):
    T=[{i} for i in range(len(parents))]
    for i in reversed(range(1,len(parents))):
        assert 0<=parents[i]<i
        T[parents[i]].update(T[i])
    return T
def check(S):
    parents,centers,q,U,W,C,kind,c1,deleted_w=S;n=len(parents);r=len(centers);d=len(q)
    T=subtree(parents)
    assert n%2==1 and r>=2 and d==n+r and set(W)==set(range(n)) and set(U)==set(range(1,n))
    assert set(centers)=={i for i in range(1,n) if parents[i]==0 and len(T[i])%2==0}
    assert all(len(T[i])%6 in (0,2) for i in centers)
    assert all(len(T[i])==1 for i in range(1,n) if parents[i]==0 and i not in centers)
    assert pow(2,q.count(2),3)==pow(2,1+sum(len(T[i])%6==2 for i in centers),3)
    assert {-2,-1,*centers}<=set(C)
    V=list(U.values())+list(W.values())
    assert all(len(x)==d and set(x)<={0,1,2} for x in V+list(C.values()))
    assert all(dot(x,x,q)==1 for x in V) and len(set(map(canon,V)))==len(V)
    def adjacent(a,b):return (b in T[a])==(len(T[a])%2==0)
    for a,b in combinations(U,2):
        assert bool(dot(U[a],U[b],q))==(kind=='add' and {a,b}=={1,c1}),('UU',a,b)
    assert all(dot(W[a],W[b],q)==0 for a,b in combinations(W,2))
    for a in U:
        for b in W:
            expected=adjacent(a,b) and not(kind=='delete' and (a,b)==(1,deleted_w))
            assert bool(dot(U[a],W[b],q))==expected,('UW',a,b)
    for k,z in C.items():
        assert dot(z,z,q)==(k+2 if k<0 else 2),('connector norm',k)
        assert all(dot(z,W[b],q) for b in W)
        assert all(bool(dot(z,U[a],q))==adjacent(a,max(k,0)) for a in U),('connector',k)
    return len(V)*(len(V)-1)//2

def grow(S,op):
    parents,centers,q,U,W,C,kind,c1,deleted_w=S;d=len(q);n=len(parents)
    parents=parents.copy();centers=centers.copy();q=q.copy();U=U.copy();W=W.copy();C=C.copy()
    if op=='sixbranch':
        # Insert a local row with no W neighbors yet, then materialize its branch.
        U[n]=unit(d+1,d)
        for a,x in list(U.items()):
            if a!=n:U[a]=x+(0,)
        W={a:x+(0,) for a,x in W.items()}
        C={a:x+(0,) for a,x in C.items()}
        C[n]=C[-1][:-1]+(1,)
        q += [1];d+=1;v=C[n]
    else:
        v=C[-2 if op=='triplet' else op]
    res=3 if op=='triplet' else 0;delta=6+res;p=(1,)*6+(0,)*res
    U={a:x+tuple(dot(x,v,q)*t%3 for t in p) for a,x in U.items()}
    W={a:x+(0,)*delta for a,x in W.items()}
    Cnew={}
    for k,z in C.items():
        t=1 if op=='triplet' and k==-2 else next(t for t in (1,2) if (dot(z,v,q)+2*t)%3)
        Cnew[k]=z+tuple(t*y%3 for y in p)
    q += [1]*6+[2]*res
    for j in range(6):W[n+j]=unit(d+delta,d+j)
    if op=='triplet':
        P=list(map(digits,D['P']));Z=list(map(digits,D['Z']))
        for k in range(3):
            a=n+2*k;b=a+1;parents.extend([0,a]);centers.append(a)
            U[a]=(0,)*d+P[k]+Z[k];U[b]=v+P[k+3]+Z[k+3]
            Cnew[a]=v+(1,)*6+Z[k+3]
            Cnew[b]=v+(1,)*6+tuple(-x%3 for x in Z[k+3])
    elif op=='sixbranch':
        centers.append(n);parents.extend([0]+[n]*5)
        for j in range(1,6):U[n+j]=v+tuple(int(k!=j) for k in range(6))
    else:
        parents.extend([op]*6)
        for j in range(6):U[n+j]=v+tuple(int(k!=j) for k in range(6))
    return (parents,centers,q,U,W,Cnew,kind,c1,deleted_w)

P=list(map(digits,D['P'])); Z=list(map(digits,D['Z']))
assert all(dot(P[i]+Z[i],P[j]+Z[j],[1]*6+[2]*3)==int(i==j) for i in range(6) for j in range(6))
assert all(sum(P[i])%3==(0 if i<3 else 2) for i in range(6))
checks=pairs=0
for seed in D['seeds']:
    S=state(seed);n=len(S[0]);ops=['triplet',n+1,'sixbranch',2,0,'triplet',1,'sixbranch',n+12,2] if seed['root2'] else ['sixbranch',2,1,'triplet',n+25,'sixbranch',1,'triplet',2,1]
    for i,op in enumerate(ops):
        pairs+=check(S);checks+=1;S=grow(S,op)
        if i==0 and seed.get('root2_after_sixbranch'):
            S[5][0]=digits(seed['root2_after_sixbranch'])
            pairs+=check(S);checks+=1;S=grow(S,0)
    pairs+=check(S);checks+=1
print(f'PASS: {len(D["seeds"])} exact bases, {checks} configurations, {pairs} unordered pair checks; all protected connectors and three growth operations.')
