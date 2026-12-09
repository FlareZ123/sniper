#!/usr/bin/env python3
"""Direct F2 boundary reductions for persistent multipartite symmetrization.
No experimental inequality is used in the analytic proof.
"""
from itertools import combinations, permutations
from random import Random
from math import prod
INF=10**9

def bars(W, k, vtimes=None):
    n=len(W); vt=[0]*n if vtimes is None else vtimes
    # include augmented empty simplex; sort by time then dimension
    faces=[(0,0,())]
    for r in range(1,min(n,k+2)+1):
        for face in combinations(range(n),r):
            t=max(vt[x] for x in face)
            if t==INF:continue
            if r>1:t=max(t,max(W[x][y] for x,y in combinations(face,2)))
            if t<INF:faces.append((t,r,face))
    faces.sort(); lookup={x[2]:i for i,x in enumerate(faces)}
    piv={}; zero=set(); count=0
    for j,(t,r,face) in enumerate(faces):
        col=0
        for i in range(r):col ^= 1<<lookup[face[:i]+face[i+1:]]
        while col:
            h=col.bit_length()-1
            if h in piv:col ^= piv[h]
            else:
                assert h in zero
                piv[h]=col;zero.remove(h)
                if faces[h][1]==k+1 and faces[h][0]<t:count+=1
                break
        if not col:zero.add(j)
    count+=sum(faces[j][1]==k+1 for j in zero)
    return count

def expand(sizes,Q):
    groups=[i for i,a in enumerate(sizes) for _ in range(a)]
    W=[[Q[a][b] if a!=b else INF for b in groups] for a in groups]
    return W,groups

def step(sizes,Q,k):
    t=len(sizes); W,groups=expand(sizes,Q); b0=bars(W,k)
    _,a,b=max((Q[i][j],i,j) for i in range(t) for j in range(i+1,t))
    Q[a][b]=Q[b][a]=INF
    W,groups=expand(sizes,Q)
    assert bars(W,k)==b0
    R=[x for x,g in enumerate(groups) if g not in (a,b)]
    L=[[W[x][y] for y in R] for x in R]
    ua=groups.index(a);ub=groups.index(b)
    la=bars(L,k-1,[W[ua][x] for x in R]);lb=bars(L,k-1,[W[ub][x] for x in R])
    # test exact direct-sum identity before cloning, and the two cone inequalities
    def restrict(vs):return [[W[x][y] for y in vs] for x in vs]
    bu=bars(restrict(R+[ua]),k);bv=bars(restrict(R+[ub]),k);buv=bars(restrict(R+[ua,ub]),k)
    assert b0==buv+(sizes[a]-1)*la+(sizes[b]-1)*lb
    assert buv<=bu+lb and buv<=bv+la
    if la>=lb:keep,drop=a,b;expect=bu+(sizes[a]+sizes[b]-1)*la
    else:keep,drop=b,a;expect=bv+(sizes[a]+sizes[b]-1)*lb
    sizes[keep]+=sizes[drop];del sizes[drop]
    del Q[drop]
    for row in Q:del row[drop]
    W,_=expand(sizes,Q);b1=bars(W,k)
    assert b1==expect and b1>=b0
    return b0,b1

def run(sizes,edges,k):
    Q=[[INF]*len(sizes) for _ in sizes]
    for t,(a,b) in enumerate(edges,1):Q[a][b]=Q[b][a]=t
    n=sum(sizes);b0=bars(expand(sizes,Q)[0],k);s=0
    while len(sizes)>k+1:step(sizes,Q,k);s+=1
    last=bars(expand(sizes,Q)[0],k);target=prod(x-1 for x in sizes)
    assert last==target>=b0
    q,r=divmod(n,k+1)
    assert target<=(q-1)**(k+1-r)*q**r
    return s

def main():
    rng=Random(250033);cases=0;steps=0
    for n in range(3,5):
        for es in permutations(combinations(range(n),2)):
            steps+=run([1]*n,es,1);cases+=1
    for n in range(5,13):
        for k in range(1,min(4,n-1)+1):
            for i in range(20):
                # half singleton classes, half randomly sized classes
                t=n if i<10 else rng.randrange(k+1,n+1)
                sizes=[1]*t
                for _ in range(n-t):sizes[rng.randrange(t)]+=1
                es=list(combinations(range(t),2));rng.shuffle(es)
                steps+=run(sizes,es,k);cases+=1
    print('PASS direct F2 filtration regressions:',cases,'cases,',steps,'merges')
if __name__=='__main__':main()
