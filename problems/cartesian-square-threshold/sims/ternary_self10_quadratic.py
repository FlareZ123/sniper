#!/usr/bin/env python3
"""Exact private-normal quadratic obstruction and contraction counterexample."""
import itertools
import pathlib
import sys

def add(x,y,d):
    return sum(((x//3**i+y//3**i)%3)*3**i for i in range(d))

def witness():
    f=list(map(int,"101011100010101011001010110110100011101011110011110101001010110011110101110101011"))
    assert len(f)==81
    for s in (1,3,9,27):
        for t in (1,3,9,27):
            for x in range(81):
                assert len({f[x],f[add(x,s,4)],f[add(x,t,4)],f[add(add(x,s,4),t,4)]})==2
    for x in range(81):
        assert len({f[x],f[add(x,4,4)],f[add(x,8,4)]})==2
    assert [sum(f[z] for z in (x,add(x,7,4),add(x,5,4))) for x in (0,9,27,36)]==[2,2,2,3]

def run(cols):
    d=len(cols)
    assert d==6
    ss=[3**i for i in range(d)]+[sum((v//3**i%3)*3**j for j,v in enumerate(cols)) for i in range(4)]
    ss=[tuple(s//3**j%3 for j in range(d)) for s in ss]
    C=[[] for s in ss]
    for u in itertools.product(range(3),repeat=d):
        if next((a for a in u if a),0)!=1: continue
        z=[i for i,s in enumerate(ss) if sum(a*b for a,b in zip(u,s))%3==0]
        if len(z)==1:
            C[z[0]].append(tuple(u[i]*u[j]%3 for i in range(d) for j in range(i,d)))
    assert all(C)
    def sumvec(vs):
        return tuple(sum(a)%3 for a in zip(*vs))
    A={sumvec(vs) for vs in itertools.product(*C[:5])}
    n=sum(tuple(-x%3 for x in sumvec(vs)) in A for vs in itertools.product(*C[5:]))
    print(cols,"private choices",list(map(len,C)),"quadratic matches",n)
    assert n==0

if __name__=="__main__":
    witness()
    rows=[]
    for line in pathlib.Path(sys.argv[1]).read_text().splitlines():
        if line.startswith("solution rank "):
            assert line.startswith("solution rank 6:")
            rows.append(tuple(map(int,line.split(": ")[1].split(" L=")[0].strip().strip(",").split(","))))
    assert len(rows)==3
    for cols in rows: run(cols)
    print("ALL THREE EXACT QUADRATIC EXCLUSIONS; COUNTEREXAMPLE VERIFIED")
