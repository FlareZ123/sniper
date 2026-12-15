"""Exact combined Hodge trace filtering of a tetrahedron-bounded candidate census."""
from minimal_balls65 import spheres,canon,grams,mul,full,faces
from collections import defaultdict,Counter
from itertools import combinations
import sys
PAIRS=[[[[0,1,6,7],[1,4,6,7],[2,3,4,5],[2,3,4,7],[2,3,6,7],[3,4,5,7],[3,5,6,7],[4,5,6,7]],[[0,1,6,7],[1,2,6,7],[2,3,5,7],[2,4,5,7],[2,4,6,7],[3,4,5,6],[3,5,6,7],[4,5,6,7]]],[[[0,1,5,7],[1,3,5,7],[2,4,6,7],[2,4,6,8],[3,5,6,8],[3,5,7,8],[4,6,7,8],[5,6,7,8]],[[0,1,4,7],[1,4,6,7],[2,3,5,8],[2,3,7,8],[3,5,7,8],[4,5,6,8],[4,6,7,8],[5,6,7,8]]],[[[0,2,3,9],[1,4,6,9],[1,4,8,9],[2,3,7,9],[3,5,7,9],[4,6,8,9],[5,7,8,9],[6,7,8,9]],[[0,1,6,9],[1,3,6,9],[2,4,5,9],[2,4,8,9],[3,6,7,9],[4,5,8,9],[5,7,8,9],[6,7,8,9]]]]
SHELL=[[[0,1,7,5,2,3,6,4],[0,1,4,3,2,7,6,5]],[[0,1,5,4,7,6,2,3],[0,1,6,5,7,4,2,3]],[[0,3,4,6,7,5,1,2],[0,1,4,7,6,5,2,3]]]
def candidates(path,T):
    F=[]
    for n,S in spheres():
        assert len(S)=={5:1,6:2,7:5,8:39}[n]
        B=set()
        for f in S:
            for v in range(n):
                W=[tuple(u-int(u>v) for u in t) for t in f if v not in t]
                if len(W)<=T:B.add(canon(W,n-1))
        F.extend(B)
    small=len(F)
    with open(path) as file:
        for line in file:
            n,t,*masks=map(int,line.split())
            assert n>=8 and t==len(masks)<=T
            F.append(tuple(sorted(tuple(i for i in range(n) if m>>i&1) for m in masks)))
    assert len(set(F))==len(F)
    print('candidates',len(F),'small',small,'by tetrahedra',sorted(Counter(map(len,F)).items()),flush=True)
    return F

def combined(F):
    groups=defaultdict(list)
    for f in F:
        d,g=grams(f);groups[(d,)].append((f,g,g))
    k=1;complete=[]
    while groups:
        new={}
        for key,group in groups.items():
            if len(group)==1:continue
            h=defaultdict(list)
            for f,g,p in group:
                tr=2*sum(sum(m[i][i] for i in range(len(m))) for m in p)
                h[tr].append((f,g,p))
            for tr,V in h.items():
                if len(V)>1:
                    if k==key[0]:complete.append(tuple(f for f,g,p in V))
                    else:new[key+(tr,)]=[(f,g,[mul(m,a) for m,a in zip(p,g)]) for f,g,p in V]
        print('power',k,'residual groups',len(new),'candidates',sum(map(len,new.values())),'complete',len(complete),flush=True)
        groups=new;k+=1
    return complete

def check_shell(F,order):
    assert sorted(order)==list(range(len(F)))
    old=[]
    for i in order:
        t=set(F[i]); meet=[t&set(u) for u in old]; shared=[m for m in meet if len(m)==3]
        assert not old or 1<=len(shared)<=3
        assert all(not m or any(m<=q for q in shared) for m in meet)
        assert all(sum(q<=set(u) for u in old)==1 for q in shared)
        old.append(F[i])

def degree_patterns(F):
    E=faces(F,2); n=len(faces(F,1)); d=[sum(v in e for e in E) for v in range(n)]
    return sorted(tuple(sorted(d[v] for v in f)) for f in F)

def main(path,T):
    F=candidates(path,T)
    C=combined(F)
    print('complete collision groups',C,flush=True)
    if T==8:
        assert len(F)==2214
        expected={frozenset(tuple(tuple(t) for t in f) for f in pair) for pair in PAIRS}
        assert {frozenset(g) for g in C}==expected
        for g,(sa,sb) in zip(PAIRS,SHELL):
            A,B=(tuple(tuple(t) for t in f) for f in g)
            check_shell(A,sa);check_shell(B,sb)
            assert full(A)==full(B)
            assert degree_patterns(A)!=degree_patterns(B)
            print('verified pair',len(faces(A,1)), 'vertices; 8 tetrahedra',flush=True)
if __name__=='__main__':main(sys.argv[1],int(sys.argv[2]))
