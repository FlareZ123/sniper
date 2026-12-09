#!/usr/bin/env python3
"""Exact order-24/48 covariance proof; Python standard library only."""
from itertools import combinations_with_replacement
E=tuple(range(6))
def act(p,s): return sum(1<<p[i] for i in range(6) if s>>i&1)
def norm(s): return s^63 if s&1 else s
def mul(g,h):
    p,s=g; q,t=h
    return tuple(p[q[i]] for i in range(6)),norm(s^act(p,t))
def inv(g):
    p,s=g; q=tuple(p.index(i) for i in E)
    return q,norm(act(q,s))
def gen(words,ep):
    return [(tuple(map(int,w)),((ep>>(5*k))&31)<<1) for k,w in enumerate(words)]
def group(gs):
    H=[(E,0)]; seen=set(H)
    for h in H:
        for g in gs:
            k=mul(h,g)
            if k not in seen: H.append(k); seen.add(k)
    return sorted(H)
H=group(gen(['013452','240513'],225))
K=group(gen(['013254','241305'],129))
assert len(H)==24 and len(K)==48
assert all((p,norm(s^36^act(p,36))) in K for p,s in H)
C=[[0,5],[1,3,4,6],[2,7],[8,13,19,23],[9,10,12,14,16,18,21,22],[11,15,17,20]]
assert sorted(sum(C,[]))==list(range(24))
J=H[5]
assert mul(J,J)==H[0] and all(J[0][i]!=i and ((J[1]>>i)^(J[1]>>J[0][i]))&1 for i in E)
for c in C:
    A={H[i] for i in c}
    assert {inv(g) for g in A}==A
    assert {mul(J,g) for g in A}==A=={mul(g,J) for g in A}
M=list(combinations_with_replacement(E,2))
B0={(0,2):1,(1,3):1,(0,5):-1,(1,4):1,(2,5):-1,(3,4):1}
B1={(0,3):1,(1,2):-1,(0,4):-1,(1,5):-1,(2,5):-1,(3,4):1}
W=[[1,1,1,1,1,1],[3,-1,-1,-1,-1,3],[3,-1,-1,3,-1,-1],[2,2,-6,2,-2,2]]
checks=0
for i,j in M:
    u=B0.get((i,j),0); v=B1.get((i,j),0)
    cs=[]
    for c in C:
        d={k:0 for k in M}
        for g in c:
            p,s=H[g]; a,b=sorted((p[i],p[j])); d[a,b]+=(-1)**(((s>>a)^(s>>b))&1)
        cs.append(d)
    for r,w in enumerate(W):
        a=(0,u,0,v)[r]; b=(0,0,v,u)[r]
        for k,l in M:
            lhs=sum(wi*d[k,l] for wi,d in zip(w,cs))
            rhs=(4*int(i==j and k==l) if r==0 else 4*(a*B0.get((k,l),0)+b*B1.get((k,l),0)))
            assert lhs==rhs,(r,i,j,k,l,lhs,rhs)
            checks+=1
assert checks==1764
print('PASS order 24/48 containment, inverse-stable J-double classes,',checks,'integer covariance coefficients')
