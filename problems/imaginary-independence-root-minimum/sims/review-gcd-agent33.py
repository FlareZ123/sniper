#!/usr/bin/env python3
"""Independent exact post-filter and witness check. Pass outputs from incidence.cpp."""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import sys

def trim(a):
    while a and not a[-1]: a.pop()
    return a

def gcd(a,b):
    a,b=trim(list(map(F,a))),trim(list(map(F,b)))
    while b:
        while a and len(a)>=len(b):
            c=a[-1]/b[-1];d=len(a)-len(b)
            for i,z in enumerate(b): a[i+d]-=c*z
            trim(a)
        a,b=b,a
    return [z/a[-1] for z in a]

def check_witness():
    N=[set() for _ in range(13)]
    def edge(a,b): N[a].add(b);N[b].add(a)
    for a,b in combinations(range(8),2):edge(a,b)
    for a in (8,9):
        for b in (10,11,12):edge(a,b)
    for a,L in zip(range(8,13),[(0,1),(2,3),(4,5),(6,7),(6,7)]):
        for b in L:edge(a,b)
    c=[0]*14
    for mask in range(1<<13):
        S=[j for j in range(13) if mask>>j&1]
        if all(b in N[a] for a,b in combinations(S,2)):c[len(S)]+=1
    trim(c)
    assert c==[1,13,44,61,70,56,28,8,1]
    assert sum(c[j]*(-1)**(j//2) for j in range(0,len(c),2))==0
    assert sum(c[j]*(-1)**(j//2) for j in range(1,len(c),2))==0
    reached={0}
    while True:
        new=reached|{j for i in reached for j in range(13) if j!=i and j not in N[i]}
        if new==reached:break
        reached=new
    assert len(reached)==13
    print('Witness clique vector and connected complement verified:',c)

if __name__=='__main__':
    check_witness()
    for p in sys.argv[1:]:
        cnt=0;bad=[]
        for line in Path(p).read_text().splitlines():
            if not line.startswith('1,'):continue
            c=list(map(int,line.rstrip(',').split(',')));cnt+=1
            g=gcd(c[::2],c[1::2]);
            if len(g)>1:bad.append((c,g))
        print(p, 'exact Q gcd checks:',cnt,'nonconstant:',bad)
        assert not bad
