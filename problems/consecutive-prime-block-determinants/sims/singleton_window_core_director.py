#!/usr/bin/env python3
"""Exact finite diagnostics for the Director's singleton-window-core theorem."""
from itertools import combinations, product, permutations
from math import isqrt, lcm

def primes(n):
    return [p for p in range(5,n+1,2)
            if all(p%d for d in range(2,isqrt(p)+1))]

def effective(p):
    d,x=1,2%p
    while x!=1:
        d+=1
        x=(2*x)%p
    return lcm(2,d)

def determinant(adj):
    n=len(adj)
    ans=0
    for pi in permutations(range(n)):
        if all(i==j or j in adj[i] for i,j in enumerate(pi)):
            inv=sum(pi[i]>pi[j] for i in range(n) for j in range(i+1,n))
            ans+=(-1)**inv
    return ans

def adjacency(pred):
    n=len(pred)
    out=[set() for _ in range(n)]
    for j,parents in enumerate(pred):
        for i in parents: out[i].add(j)
    return out

def cycles(adj):
    n=len(adj)
    ans=[]
    def extend(path):
        start=path[0]
        for j in adj[path[-1]]:
            if j==start: ans.append(tuple(path))
            elif j>start and j not in path: extend(path+[j])
    for i in range(n): extend([i])
    return ans

P=primes(2000)
H={p:effective(p) for p in P}
arithmetic=0
for p,q in combinations(P,2):
    if q-p>80: continue
    e,f=H[p]//2,H[q]//2
    pp,qq=p,q
    if e<f: e,f,pp,qq=f,e,q,p
    R=1<<(e-f)
    x,y=1<<e,1<<f
    s,t=(1 if x%pp==1 else -1),(1 if y%qq==1 else -1)
    assert x%pp in (1,pp-1) and y%qq in (1,qq-1)
    m,n=(x-s)//pp,(y-t)//qq
    assert m>0 and n>0 and m%2 and n%2
    rhs=R*n*(qq-pp)+R*t-s
    assert (m-R*n)*pp==rhs
    assert abs(rhs)*(p-1)<=x*(q-p+1)+(p-1)
    assert x*(q-p+1)>=(p-1)**2
    arithmetic+=1

geometry=0
for n in (3,4,5):
    for pos in combinations(range(8),n):
        W=pos[-1]-pos[0]
        for L in range(2,5):
            if W>=3*L: continue
            opts=[]
            for j in range(n):
                opts.append([()] + [(i,) for i in range(n)
                    if i!=j and abs(pos[i]-pos[j])>=L])
            for pred in product(*opts):
                shorts=sum(abs(pos[i]-pos[j])<=W-L
                    for j,parents in enumerate(pred) for i in parents)
                if shorts>1: continue
                adj=adjacency(pred)
                cs=cycles(adj)
                assert all(len(c)%2==0 for c in cs),(pos,L,pred,cs)
                assert determinant(adj)==int(not cs)
                geometry+=1

core=0
values=set()
for n in (3,4,5):
    for pos in combinations(range(9),n):
        W=pos[-1]-pos[0]
        side=[2*(x-pos[0])>W for x in pos]
        for h in range(2,W//2+1):
            if W>=4*h: continue
            for r in range(n):
                incoming=[i for i in range(n) if i!=r and
                          (pos[i]-pos[r])%h==0]
                if len(incoming)>2 or sum(side[i]==side[r] for i in incoming)>1:
                    continue
                opts=[]
                for j in range(n):
                    if j==r:
                        opts.append([s for k in range(len(incoming)+1)
                                       for s in combinations(incoming,k)])
                    else:
                        opts.append([()]+[(i,) for i in range(n)
                            if i!=j and 2*abs(pos[i]-pos[j])>W])
                for pred in product(*opts):
                    adj=adjacency(pred)
                    cs=cycles(adj)
                    if any(r not in c for c in cs):
                        want=0
                    else:
                        seen={r}
                        todo=[r]
                        while todo:
                            for j in adj[todo.pop()]:
                                if j not in seen:
                                    seen.add(j)
                                    todo.append(j)
                        C=sum(i in seen and side[i]!=side[r] for i in pred[r])
                        D=sum(i in seen and side[i]==side[r] for i in pred[r])
                        assert C+D<=2 and D<=1
                        assert len(cs)==C+D
                        want=1-C+D
                    got=determinant(adj)
                    assert want==got and got in {-1,0,1,2},(pos,h,r,pred,got,want)
                    values.add(got)
                    core+=1
assert arithmetic and geometry and core
print(f"PASS {arithmetic} exact prime pairs; {geometry} forced parity graphs; "
      f"{core} singleton core graphs; determinant values {sorted(values)}")
