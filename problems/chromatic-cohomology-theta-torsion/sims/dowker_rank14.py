#!/usr/bin/env python3
"""Exact witnesses for A14's rank-packing theorem, no search assumptions.
Requires sympy. Edges are oriented from bipartition 0 to bipartition 1.
"""
from itertools import combinations
from sympy import Matrix, zeros
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

ROWS = (240,204,60,43,23,146,138,97,69)
SPARE = (5,6,7,8)

def blocks(r, flips):
    edges=set(); color={}
    for i in range(r):
        flip=flips[i]
        for a in range(17): color[(i,a)]=(a>=9)^flip
        for a,row in enumerate(ROWS):
            for b in range(8):
                if row & (1<<(7-b)): edges.add(frozenset(((i,a),(i,9+b))))
    return color,edges

def add(edges,a,b):
    edge=frozenset((a,b)); assert len(edge)==2 and edge not in edges
    edges.add(edge)

def witness(r,regular=False):
    assert r>=1
    n=r+(r%2 if regular else 0)
    flips=[i%2 for i in range(n)]
    color,E=blocks(r,flips)
    ports={i:[(i,j) for j in SPARE] for i in range(r)}
    if n>r:
        color[(r,0)]=flips[r]
        ports[r]=[(r,0)]*4
    def cross(i,j): add(E,ports[i].pop(),ports[j].pop())
    if regular:
        # Degree four in the contracted bipartite multigraph: doubled even cycle.
        for i in range(n):
            for _ in range(2): cross(i,(i+1)%n)
        assert all(not p for p in ports.values())
    else:
        # Connected, maximum degree four, r copies linked by bridges.
        for i in range(r-1): cross(i,i+1)
    return color,E

def analyze(color,edges):
    N={v:set() for v in color}
    for e in edges:
        a,b=tuple(e); assert color[a]!=color[b]
        N[a].add(b); N[b].add(a)
    A=sorted(v for v in color if not color[v]); B=sorted(v for v in color if color[v])
    E=sorted((a,b) for a in A for b in N[a]); ids={e:i for i,e in enumerate(E)}
    faces=[]
    for a,c in combinations(A,2):
        for b,d in combinations(sorted(N[a]&N[c]),2):
            faces.append(((a,b,1),(c,b,-1),(c,d,1),(a,d,-1)))
    M=zeros(len(E),len(faces))
    for j,f in enumerate(faces):
        for a,b,sg in f:M[ids[a,b],j]=sg
    D=smith_normal_form(M,domain=ZZ)
    diag=[abs(D[i,i]) for i in range(min(D.shape)) if D[i,i]]
    todo=set(color); nc=0
    while todo:
        nc+=1; q=[todo.pop()]
        for v in q:
            for w in N[v]:
                if w in todo:todo.remove(w);q.append(w)
    return len(color),len(E),len(faces),len(E)-len(color)+nc-len(diag),[x for x in diag if x>1],nc, sorted(set(map(len,N.values())))

def main():
    for r in range(1,7):
        for regular in (False,True):
            c,E=witness(r,regular)
            n,e,f,free,tor,cc,degs=analyze(c,E)
            assert n==17*r+int(regular and r%2) and cc==1 and max(degs)==4
            assert tor==[2]*r
            if regular: assert degs==[4]
            print(f'r={r} regular={regular} n={n} E={e} F={f} free={free} torsion={tor}')
    for subset in range(16):
        c,E=blocks(1,[0]); c[(1,0)]=1
        for i,v in enumerate(SPARE):
            if subset>>i&1:add(E,(0,v),(1,0))
        *_,tor,cc,degs=analyze(c,E)
        assert tor==[2]
    print('All sixteen partial caps retain exactly Z/2 torsion.')

if __name__=='__main__':main()
