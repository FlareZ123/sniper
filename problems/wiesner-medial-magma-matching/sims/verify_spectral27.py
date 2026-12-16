#!/usr/bin/env python3
"""Exact projective direction counts for the generic missing and triple-root graphs."""
from itertools import product


def check(k, modulus):
    q = 3**k
    coeff = [tuple((a//3**i)%3 for i in range(k)) for a in range(q)]
    def enc(v): return sum((v[i]%3)*3**i for i in range(k))
    add = [[enc([x+y for x,y in zip(coeff[a],coeff[b])]) for b in range(q)] for a in range(q)]
    neg = [enc([-x for x in v]) for v in coeff]
    def mul_raw(a,b):
        c=[0]*(2*k-1)
        for i,x in enumerate(coeff[a]):
            for j,y in enumerate(coeff[b]): c[i+j]+=x*y
        for i in range(2*k-2,k-1,-1):
            for j in range(k): c[i-k+j]-=c[i]*modulus[j]
        return enc(c[:k])
    mul=[[mul_raw(a,b) for b in range(q)] for a in range(q)]
    inv=[0]*q
    for a in range(1,q): inv[a]=mul[a].index(1)  # verifies field property
    cube=[mul[mul[a][a]][a] for a in range(q)]
    square={mul[a][a] for a in range(1,q)}
    sing={neg[s] for s in square}
    M=[]; G=[]
    for v in sing:
        image={add[mul[v][x]][cube[x]] for x in range(q)}
        assert len(image)==q//3
        for u in range(q):
            (G if neg[u] in image else M).append((u,v,1))
    DM=q*(q-1)//3; DG=q*(q-1)//6
    assert len(M)==DM and len(G)==DG
    def incident_count(A,B,D):
        return sum(add[add[u][mul[v][A]]][B]==0 for u,v,w in D)
    for A,B in product(range(q),repeat=2):
        on=B==cube[A]
        assert incident_count(A,B,M)==(0 if on else q//3)
        assert incident_count(A,B,G)==((q-1)//2 if on else (q-3)//6)
    for W in range(q):
        singular=W in square
        km=sum(add[v][W]==0 for u,v,w in M)
        kg=sum(add[v][W]==0 for u,v,w in G)
        assert km==(2*q//3 if singular else 0)
        assert kg==(q//3 if singular else 0)
    # The final infinity normal (0,0,1) annihilates no generic direction.
    assert all(w==1 for u,v,w in M+G)
    print(f'q={q}: D_M={DM}, D_G={DG}; all {q*q+q+1} projective normals verified')

if __name__=='__main__':
    check(1,[0])             # K=F3, reduction x=0
    check(2,[1,0])           # x^2+1
    check(3,[2,2,0])         # x^3-x-1
    check(4,[2,1,0,0])       # x^4+x+2
