#!/usr/bin/env python3
"""Exact pair-local separation CNF for complementary tight returns on six labels."""
from itertools import combinations, product
import sys
D=range(6)
def r(y,a): return 1+6*y+a
def f(b,x): return 37+6*b+x
def g(x,y): return 73+6*x+y
def u(b,y,x): return 109+36*b+6*y+x
def v(x,a,y): return 325+36*x+6*a+y

def cnf(p,q):
    assert 1<=p<=3 and 1<=q<=3
    cs=[]
    def exact3(ls):
        cs.extend(list(c) for c in combinations(ls,3))
        cs.extend([-x for x in c] for c in combinations(ls,4))
    def one(ls):
        cs.append(ls)
        cs.extend([-x,-y] for x,y in combinations(ls,2))
    for i in D:
        exact3([r(i,j) for j in D if i!=j])
        exact3([r(j,i) for j in D if i!=j])
        one([f(i,j) for j in D if i!=j])
        one([g(i,j) for j in D if i!=j])
        for j in D:
            one([u(i,j,k) for k in D if k not in (i,j)])
            one([v(i,j,k) for k in D if k not in (i,j)])
    for b,x,y,a in product(D,repeat=4):
        if b==x or x==y or y==a: continue
        if a<p and b>=3: continue
        if 3<=a<3+q and b<3: continue
        cs.append([-r(y,a),f(b,x),u(b,y,x),g(x,y),v(x,a,y)])
        # U(b,y) cannot guess x if x==b or y; V(x,a) cannot guess y if y==x or a.
    return cs

def write(p,q,path):
    cs=cnf(p,q)
    with open(path,'w') as out:
        print('p cnf 540',len(cs),file=out)
        for c in cs: print(*c,0,file=out)

if __name__=='__main__':
    write(int(sys.argv[1]),int(sys.argv[2]),sys.argv[3])
