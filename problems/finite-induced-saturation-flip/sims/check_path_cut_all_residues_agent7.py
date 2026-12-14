#!/usr/bin/env python3
"""Exact all-residue path-cut seeds and connector recurrence.
Finite replay is not the analytic induction; see the companion manuscript.
"""
from itertools import combinations
from pathlib import Path
import json

DATA=Path(__file__).parent.parent/'im-results'/'path_cut_all_residues_certificate_agent7.json'
def vec(s): return [int(c) for c in s]
def dot(x,y):
    assert len(x)==len(y)
    return sum(a*b for a,b in zip(x,y))%3
def canonical(x):
    a=next(c for c in x if c)
    return tuple(c*a%3 for c in x)
def verify(r,U,W,v,pair,kind):
    d=3*r
    assert len(U)==2*r and len(W)==2*r+1 and len(v)==d
    F=U+W
    assert all(len(x)==d and set(x)<={0,1,2} and dot(x,x)==1 for x in F)
    assert len(set(map(canonical,F)))==len(F)
    assert dot(v,v)==0 and all(dot(v,w)!=0 for w in W)
    assert all((dot(v,u)!=0)==(i%2==1) for i,u in enumerate(U,1))
    a,b=pair
    for i,j in combinations(range(len(F)),2):
        adj=False
        if i<2*r<=j:
            u=i+1;w=j-2*r
            adj=(w>=u if u%2 else w<u)
            if kind=='delete' and (u,w)==(a,b):
                assert adj
                adj=False
        elif j<2*r and kind=='add' and (i+1,j+1)==(a,b):
            adj=True
        assert (dot(F[i],F[j])!=0)==adj,(r,kind,i,j)
    return len(F)*(len(F)-1)//2
def block(data):
    N=list(map(vec,data['N']));Z=list(map(vec,data['Z']));g=vec(data['G']);P=[row[1:] for row in N]
    assert [row[0] for row in N]==[0,1,0,1,0,1]
    assert [sum(p)%3 for p in P]==[(-row[0])%3 for row in N]
    assert all((dot(P[i],P[j])+dot(Z[i],Z[j]))%3==int(i==j) for i in range(6) for j in range(6))
    assert dot(g,g)==0 and sum(g[:6])%3==0 and all(g[:6])
    assert [(dot(p,g[:6])+dot(z,g[6:]))%3 for p,z in zip(P,Z)]==[1,0,1,0,1,0]
    for i,row in enumerate(P,1):
        assert all(bool(x)==(j>=i if i%2 else j<i) for j,x in enumerate(row,1))
    return N,Z,g
def extend(U,W,v,N,Z,g):
    d=len(v)
    U1=[u+[dot(u,v)]*6+[0]*3 for u in U]
    U1 += [[row[0]*x%3 for x in v]+row[1:]+z for row,z in zip(N,Z)]
    W1=[w+[0]*9 for w in W]
    W1 += [[0]*d+[int(i==j) for j in range(6)]+[0]*3 for i in range(6)]
    return U1,W1,v+g
def main():
    data=json.loads(DATA.read_text())
    assert data['field']=='F_3'
    assert sorted((c['r'],c['kind']) for c in data['seeds'])==[(r,k) for r in (4,5,6) for k in ('add','delete')]
    N,Z,g=block(data);total=0;count=0
    for seed in data['seeds']:
        r0=seed['r'];pair=tuple(seed['pair']);kind=seed['kind']
        U=list(map(vec,seed['rows']));W=[[int(i==j) for j in range(3*r0)] for i in range(2*r0+1)];v=vec(seed['connector'])
        for step in range(5):
            r=r0+3*step
            total+=verify(r,U,W,v,pair,kind);count+=1
            if step<4: U,W,v=extend(U,W,v,N,Z,g)
        print(f'PASS: r={r0}+3t, {kind} {pair}, five literal iterations')
    print(f'PASS: fixed block; {count} configurations; {total} unordered pairs')
if __name__=='__main__': main()
