#!/usr/bin/env python3
"""Exact verifier for Agent 7's two H5 toggle certificates over F_3."""
import json
from pathlib import Path
P=Path(__file__).with_name("h5_toggle_seed_certificates_agent7.json")
data=json.loads(P.read_text())
assert data["field"]=="F_3" and data["ambient_dimension"]==15
def dot(x,y): return sum(a*b for a,b in zip(x,y))%3
def rank(A):
    a=[r[:] for r in A]; n=len(a); m=len(a[0]); r=0
    for c in range(m):
        p=next((i for i in range(r,n) if a[i][c]%3),None)
        if p is None: continue
        a[p],a[r]=a[r],a[p]; iv=1 if a[r][c]%3==1 else 2
        a[r]=[(v*iv)%3 for v in a[r]]
        for i in range(n):
            if i!=r and a[i][c]%3:
                q=a[i][c]%3; a[i]=[(a[i][j]-q*a[r][j])%3 for j in range(m)]
        r+=1
    return r
for seed in data["seeds"]:
    M,Z=seed["M"],seed["Z"]
    assert len(M)==10 and all(len(r)==11 for r in M)
    assert len(Z)==10 and all(len(r)==4 for r in Z)
    assert all(x in (0,1,2) for r in M+Z for x in r)
    toggle=seed["toggle"]
    for i,row in enumerate(M,1):
        expected=set(range(i,11)) if i%2 else set(range(i))
        if toggle["kind"]=="deleted_cross_edge" and i==8: expected.remove(7)
        assert {j for j,x in enumerate(row) if x}==expected
    A=[[int(i==j) for j in range(10)] for i in range(10)]
    if toggle["kind"]=="added_left_edge":
        u,v=toggle["u"]-1,toggle["v"]-1
        A[u][v]=A[v][u]=1
    R=[[(A[i][j]-dot(M[i],M[j]))%3 for j in range(10)] for i in range(10)]
    assert rank(R)==4 and seed["residual_rank"]==4
    assert all(dot(Z[i],Z[j])==R[i][j] for i in range(10) for j in range(10))
    U=[M[i]+Z[i] for i in range(10)]
    W=[[int(i==j) for j in range(11)]+[0]*4 for i in range(11)]
    V=U+W
    assert all(dot(v,v)==1 for v in V)
    for i in range(len(V)):
        for j in range(i):
            assert V[i]!=V[j] and V[i]!=[(2*x)%3 for x in V[j]]
    for i in range(10):
        for j in range(10):
            assert dot(U[i],U[j])==A[i][j]
        for j in range(11):
            assert (dot(U[i],W[j])!=0)==(M[i][j]!=0)
    for i in range(11):
        for j in range(11):
            assert dot(W[i],W[j])==int(i==j)
    c=seed["connector"]; assert len(c)==15
    assert all(x!=0 for x in c[:11])
    assert dot(c,c)==0
    p=[dot(U[i],c) for i in range(10)]
    assert all(p[i]==0 for i in (1,3,5,7,9))
    assert all(p[i]!=0 for i in (0,2,4,6,8))
    assert p==seed["connector_pairings"]
print("PASS: both H5 toggle seeds, Gram matrices, projective injectivity, and isotropic connectors verified over F_3")
