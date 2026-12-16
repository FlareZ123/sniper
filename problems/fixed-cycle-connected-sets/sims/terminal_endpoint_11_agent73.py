#!/usr/bin/env python3
"""D11 exterior-one-cycle endpoint comparison, plus overlap pruning certificate."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from functools import reduce
from operator import xor
import argparse
import terminal_endpoint_910_agent73 as ext
import terminal_endpoint_dp_agent73 as dp
import terminal_deficit_678 as ear

def abstract_overlap():
    A=set(range(6))
    def deficit(B):
        return len(B)*(len(B)-1)//2-len({a^b for a,b in combinations(B,2)})
    minima=[]
    for j in range(1,5):
        best=100
        for old in combinations(A,4-j):
            target=reduce(xor,old,0)
            for new in combinations(range(6,64),j):
                if reduce(xor,new,0)==target:
                    best=min(best,deficit(A|set(new)))
        minima.append(best)
    assert minima==[14,13,11,11],minima
    profiles=set()
    for B in (A|{0,8,16,24},A|{8,16,32,56}):
        rects=[set(R) for R in combinations(B,4) if not reduce(xor,R,0)]
        assert deficit(B)==11 and len(rects)==4
        for p in range(1,len(B)+1):
            for X in combinations(B,p):
                X=set(X)
                if any(len(R-X)==1 for R in rects):continue
                old=[R for R in rects if R<=X]
                profiles.add((p,deficit(X),len(set().union(*old)),len(old)))
    expected={(1,0,0,0),(2,0,0,0),(3,0,0,0),(4,0,0,0),(4,3,4,1),
              (5,0,0,0),(5,3,4,1),(6,3,4,1),(6,8,6,3),(7,3,4,1),
              (7,6,7,2),(7,8,6,3),(8,6,8,2),(8,8,6,3),(9,11,9,4),(10,11,10,4)}
    assert profiles==expected,(profiles-expected,expected-profiles)
    print('abstract overlap minima',minima,'profiles',sorted(profiles),flush=True)

types=[(3,4,2),(4,4,3),(8,6,3),(11,6,4)]
combs=[(1,0,1,0),(1,2,0,0),(0,0,0,1)]
limits={}
for comb in combs:
    P=sum(n*t[1] for n,t in zip(comb,types))
    for c in product(*(range(n+1) for n in comb)):
        d=sum(n*t[0] for n,t in zip(c,types))
        p=sum(n*t[1] for n,t in zip(c,types))
        m=P-2-sum((n-k)*t[2] for n,k,t in zip(comb,c,types))
        limits[d,p]=max(limits.get((d,p),-1),m)

def atom_tables(path):
    out=[defaultdict(dict) for _ in range(13)]
    raw=defaultdict(list);count=Counter()
    def add(d,p,a,w):
        r=len(a)-2
        st=dp.atom_state(a)
        dp.put(out[r][d,p,0],st,('atom',d,p,w))
        count[d,p,r]+=1
    diamond=[(0,2),(0,3),(1,2),(1,3),(2,3)]
    for r in range(2,limits[3,4]+1):
        for ls in ear.comp(r-2+5,5):
            add(3,4,dp.adjacency(dp.expanded_edges(diamond,ls)),('diamond',ls))
    for con in (0,1):
        base=[(0,2),(0,2),(1,2+con),(1,2+con)];b=1+con
        if con:base.append((2,3))
        for r in range(3+con,limits[4,4]+1):
            for ls in ear.comp(r-b+len(base),len(base)):
                if ls[0]>ls[1] or ls[2]>ls[3] or ls[0]+ls[1]<3 or ls[2]+ls[3]<3:continue
                add(4,4,dp.adjacency(dp.expanded_edges(base,ls)),('series',con,ls))
    def expand(d,p,a):
        if not ext.irreducible(a):return
        es=ear.edges_of(a);n=len(a);m=len(es)
        rmin=n-2+sum(k-1 for k in Counter(es).values())
        for r in range(rmin,limits[d,p]+1):
            for ls in ear.comp(r-(n-2)+m,m):
                if any(es[k]==es[k-1] and ls[k]<ls[k-1] for k in range(1,m)):continue
                direct=[e for e,l in zip(es,ls) if l==1]
                if len(set(direct))!=len(direct):continue
                add(d,p,ear.subdiv(a,ls),('ear',es,ls))
    for p,d,a in ear.census():
        if d==8 and p==6:expand(d,p,a)
    census=Counter();skel=Counter()
    with open(path) as source:
        for l in source:
            p,d,r,n,e=l.strip().split('\t');p,d,r,n=map(int,(p,d,r,n))
            a=ear.matrix([tuple(map(int,x.split(','))) for x in e.split(';') if x])
            census[d,p]+=1
            if not ext.irreducible(a):continue
            pp=ear.path_masks(a,12)
            assert len(pp)==p and ear.profile(a,pp)[:2]==(d,p)
            skel[d,p,r]+=1
            if d==11:
                assert p==6
                expand(d,p,a)
    assert census==Counter({(9,6):44,(9,12):560,(10,12):2816,(11,6):64,(11,10):128,(11,12):5376}),census
    assert skel==Counter({(9,6,3):3,(9,6,4):5,(9,6,5):3,(11,6,4):6,(11,6,5):8,(11,6,6):2}),skel
    print('census',sorted(census.items()),'irreducible',sorted(skel.items()),flush=True)
    print('atoms',count,flush=True)
    return out,raw

def literal():
    from upper_endpoints_agent73 import adjacency,connected_count,simple_cycles,twins
    base=[(0,2),(0,3),(0,4),(1,3),(1,4),(2,3),(2,4),
          (0,5),(0,6),(1,5),(1,6),(5,6),
          (0,7),(0,8),(7,8),(0,9),(0,10)]
    for C in range(8,13):
        e=base[:];twins(e,0,1,11,C-8)
        g=adjacency(C+3,e)
        assert simple_cycles(g)==C*(C+1)//2+C-9
        assert connected_count(g)==263*2**(C-6)+C-26
    print('5 literal whole-graph comparisons PASS')

def main(path,full):
    ext.LIMITS=limits
    ext.atom_tables=atom_tables
    if full:
        dp.FULL=True
        dp.EMPTY=(dp.ONE,dp.ONE,dp.ONE,dp.ZERO,dp.ONE,dp.ZERO,dp.ZERO,dp.ZERO)
    else:
        abstract_overlap()
    T,_=ext.compute(path)
    if not full:
        for s,v in zip(range(2,7),[Q(263,128)]*3+[Q(519,256),None]):
            best=ext.optimum(T,11,s)
            assert (None if best is None else best[0])==v
            print('D11 LIMIT',s,best,flush=True)
        literal()
        return
    for s,target_const in zip(range(2,5),[Q(523,64),Q(1003,64),Q(263,8)]):
        best=None;finite=None
        for M in range(13):
            P=M+s
            for tab,d in ((T[0][M],1),(T[1][M],0)):
                for t in (0,1):
                    for a,wit in tab.get((11,P,t),{}).items():
                        u,v,z,f,e,k,l,h=a;den=4
                        F=z if d else z-(z-f)//den
                        val=Q((1<<s)*(u+F)+v+(k+28*e)//den,dp.ONE)
                        if best is None or val>best[0]:best=val,wit
                        if e and (finite is None or val>finite[0]):finite=val,wit
        assert best[0]==Q(263,128)*(1<<s) and finite[0]==target_const
        print('D11 FULL',s,best,'constant',finite,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('atoms');ap.add_argument('--full',action='store_true')
    a=ap.parse_args();main(a.atoms,a.full)
