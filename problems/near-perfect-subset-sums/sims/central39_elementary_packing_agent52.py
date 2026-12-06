#!/usr/bin/env python3
"""Five exact positive full-fibre packing witnesses for elementary order 25, r=39."""
from itertools import product
from math import comb, prod
from central39_c7_c14_agent52 import feasible

N=comb(78,39)
H=list(product(range(5),repeat=2))
LABELS=[(x,y,p) for x,y in H for p in (0,1)]
MODS=[(7,2)]+[(p,1) for p in (23,41,43,47,53,59,61,67,71,73)]
DOUBLE=[(0,0),(0,0),(1,0)]
TRI=[(0,0),(1,0),(0,1)]
WITNESSES=[
 (DOUBLE,(3,0,2,2,0,2,0,2,2,0,2,0,2,2,0,2,0,2,2,0,2,0,2,2,0),
  [[5,15,25,35,45],[7,17,27,37,47],[20,30,40],[21,31,41]],[2,2,1,1],440),
 (DOUBLE,(3,2,0,0,2,2,2,0,0,2,2,2,0,0,2,2,2,0,0,2,2,2,0,0,2),
  [[3,13,23,33,43],[9,19,29,39,49],[20,30,40],[21,31,41]],[2,2,1,1],440),
 (TRI,(1,3,0,0,3,3,0,3,0,0,0,3,0,3,0,0,0,3,0,3,3,0,0,3,0),
  [[0,12,24,48],[4,6,16,18,20,30,32,42],[9,23,35,47],[15,27,39,41],[28,44]],[2,4,2,2,1],4400),
 (TRI,(3,1,3,0,0,3,0,0,3,0,0,3,0,3,0,0,3,0,0,3,0,0,3,0,3),
  [[2,18,24,46],[5,27,33,49],[6,8,12,14,28,34,36,42],[17,23,39,45],[20,40]],[2,2,4,2,1],4400),
 (TRI,(3,3,0,0,0,1,0,3,3,0,3,0,0,0,3,0,3,3,0,0,0,0,0,3,3),
  [[4,8],[10,24,38,42],[12,18,22,26,30,36,40,44],[15,29,33,47],[17,21,35,49]],[1,2,4,2,2],4400),
]

def incidence(n):
    idx={x:i for i,x in enumerate(LABELS)}
    sh=[[idx[((x-a)%5,(y-b)%5,(p-c)%2)] for x,y,p in LABELS] for a,b,c in LABELS]
    F=[[0]*50 for _ in range(40)];F[0][0]=1
    for a,c in enumerate(n):
        for _ in range(c):
            for k in range(39,0,-1):
                for y in range(50):F[k][y]+=F[k-1][sh[a][y]]
    assert F[39]==[N//50]*50
    ids=[a for a in range(50) if n[a]]
    cols=[]
    for a in ids:
        E=[1]+[0]*49
        for k in range(1,39):E=[F[k][y]-E[sh[a][y]] for y in range(50)]
        col=[E[sh[a][y]] for y in range(50)]
        assert sum(col)==comb(77,38)
        cols.append(col)
    return ids,cols

def verify(E,b,groups,k,cap):
    n=[(b[i] if p else 3+E.count(h)-b[i]) for i,h in enumerate(H) for p in (0,1)]
    assert sum(n)==78 and sum(b)==31 and min(n)>=0
    assert len(set().union(*map(set,groups)))==sum(map(len,groups))
    ids,DT=incidence(n)
    size=0;number=1
    for g,t in zip(groups,k):
        assert len({n[i] for i in g})==1 and n[g[0]]>0 and 0<=t<=len(g)
        size+=t*n[g[0]];number*=comb(len(g),t)
        if cap==440:
            assert len({LABELS[i][1] for i in g})==1
            assert len({LABELS[i][2] for i in g})==1
        for j in g[1:]:
            v=[int(i==j)-int(i==g[0]) for i in ids]
            for p,e in MODS:
                assert feasible(DT,v,p,e),(E,g,j,p,e)
    assert 0<size<=39 and number>cap
    assert (size,number)==((11,900) if cap==440 else (33,30240))
    print('EXCLUDED',E,b,'size',size,'choices',number,'capacity',cap)

if __name__=='__main__':
    assert N==16*25*11*prod(p**e for p,e in MODS)
    for w in WITNESSES:verify(*w)
    print('PASS: five exact positive packing witnesses')
