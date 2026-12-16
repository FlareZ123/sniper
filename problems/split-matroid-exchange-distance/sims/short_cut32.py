#!/usr/bin/env python3
"""Exact integer checks for the short-cut preparation/balancing manuscript."""
from itertools import combinations, combinations_with_replacement, product
from collections import Counter

ROWS = tuple(p for p in combinations_with_replacement(range(4),3)
             if p.count(0)<=1 and p.count(1)<=1)
WEIGHTS = (0,1,0,1,1,1,0,1,-1,0,0,0)
SCORES = dict(zip(ROWS,WEIGHTS))
SWITCH = {0:1,1:0,2:3,3:2}
def score(side,row):
    if side: row=tuple(sorted(SWITCH[x] for x in row))
    return SCORES[row]
def replace(row,a,b):
    r=list(row);r.remove(a);r.append(b);return tuple(sorted(r))
def check_table():
    count=0;maximum=-99
    for u,v in product(range(2),repeat=2):
        for r,s in product(ROWS,repeat=2):
            for a,b in product(set(r),set(s)):
                p,q=replace(r,a,b),replace(s,b,a)
                if p not in SCORES or q not in SCORES:continue
                delta=score(u,p)+score(v,q)-score(u,r)-score(v,s)
                assert delta<=2
                maximum=max(maximum,delta);count+=1
    assert len(ROWS)==12 and maximum==2
    print('legal category exchange cases',count,'maximum',maximum)

X=tuple(map(frozenset,((0,1,2),(0,1,3),(4,5,6),(7,8,9),(10,11,12),(13,14,15),
                     (0,1,16),(0,1,17),(18,19,20),(21,22,23),(24,25,26),(27,28,29))))
Y=tuple(map(frozenset,((3,11,13),(4,8,9),(1,2,14),(1,12,15),(1,5,6),(1,7,10),
                     (17,20,27),(18,21,26),(0,16,25),(0,19,28),(0,23,29),(0,22,24))))
def agg(t):return Counter(e for r in t for e in r)
def check_witness():
    assert all(len(r)==3 for r in X+Y)
    assert agg(X)==agg(Y) and not any(a&b for a,b in zip(X,Y))
    assert not(set(X)&set(Y))
    assert max(agg(X).values())*2<=len(X)
    dv=[]
    for a,b in zip(X,Y):
        c=Counter(a);c.subtract(b);dv.append(c)
    minima=[]
    for h in range(1,7):
        m=36
        for I in combinations(range(12),h):
            c=Counter()
            for i in I:c.update(dv[i])
            m=min(m,sum(max(0,v) for v in c.values()))
        minima.append(m)
    assert minima==[3,3,4,4,4,2]
    print('minimum defect by smaller cut size',minima)
    assert sum((agg(X[:6])-agg(Y[:6])).values())==2
    # Explicit six-move uniform balancing path: internal ready-row preparations, then cross.
    t=list(map(set,X));moves=[(0,2,0,4),(1,3,0,7),(6,8,1,18),(7,9,1,21),(2,8,0,1),(3,9,0,1)]
    for i,j,a,b in moves:
        assert a in t[i]-t[j] and b in t[j]-t[i]
        t[i].remove(a);t[j].remove(b);t[i].add(b);t[j].add(a)
        assert len(t[i])==len(t[j])==3
    assert agg(t[:6])==agg(Y[:6]) and agg(t[6:])==agg(Y[6:])
    print('literal six-move balancing path PASS')
if __name__=='__main__':
    check_table();check_witness();print('PASS')
