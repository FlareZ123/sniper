#!/usr/bin/env python3
"""Complete connected catalogue through 56 and all <=56 three-slice prefixes."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

D=((1,0),(0,1),(1,1))
STEPS=D+tuple((-x,-y) for x,y in D)
T=(0,1)


def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def shift(A,t):return frozenset(add(p,t) for p in A)
def norm(A):return shift(A,(-min(x for x,y in A),-min(y for x,y in A)))


def matching(A,d):
    R=set(A);M={}
    for p in sorted(A,key=lambda p:p[0]*d[0]+p[1]*d[1]):
        if p in R:
            q=add(p,d);assert q in R
            R.remove(p);R.remove(q);M[p]=q;M[q]=p
    assert not R
    return M


def connected(A):
    M=[matching(A,d) for d in D]
    p=next(iter(A));seen={p};todo=[p]
    for p in todo:
        for m in M:
            q=m[p]
            if q not in seen:seen.add(q);todo.append(q)
    return len(seen)==len(A)


def catalogues():
    expected={8:(2,0,0),16:(14,2,2),24:(121,3,3),32:(1910,61,6),
              40:(34592,314,26),48:(828839,10522,221),56:(20179179,83945,1389)}
    C={}
    with TemporaryDirectory() as td:
        exe=Path(td)/'catalog'
        src=Path(__file__).with_name('unit_connected_catalog_agent19.cpp')
        run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        for m,counts in expected.items():
            p=run([str(exe),str(m)],capture_output=True,text=True,check=True)
            assert tuple(map(int,p.stderr.split()))==(m,*counts)
            words=[tuple(map(int,line.split())) for line in p.stdout.splitlines()]
            S={frozenset((x,y) for x,r in enumerate(word) for y in range(m//4+1) if r>>y&1) for word in words}
            assert len(S)==len(words)==counts[-1]
            assert all(len(A)==m and norm(A)==A and connected(A) for A in S)
            if S:C[m]=S
            print('catalogue',m,*counts,flush=True)
    return C


def main():
    C=catalogues()
    Uall={}
    expected_U={16:2,24:3,32:66,40:230,48:3208,56:16941}
    @lru_cache(maxsize=16384)
    def placements(p,m):
        return tuple({shift(A,sub(p,a)) for A in C[m] for a in A})

    def contain_single(R,cap,occupied):
        xmin,xmax=min(x for x,y in R),max(x for x,y in R)
        ymin,ymax=min(y for x,y in R),max(y for x,y in R)
        for m in range((len(R)+7)//8*8,cap+1,8):
            if m not in C:continue
            for B in C[m]:
                bx,by=max(x for x,y in B),max(y for x,y in B)
                for dx in range(xmax-bx,xmin+1):
                    for dy in range(ymax-by,ymin+1):
                        if all((x-dx,y-dy) in B for x,y in R) and not any((x-dx,y-dy) in B for x,y in occupied):
                            return True
        return False

    def cover(R,cap,occupied=frozenset()):
        """Can disjoint connected common figures of total mass <=cap cover R?"""
        if not R:return True
        if cap<16 or len(R)>cap:return False
        if contain_single(R,cap,occupied):return True
        if cap<32:return False
        p=min(R)
        for m in reversed(range(16,cap-15,8)):
            if m not in C:continue
            for A in placements(p,m):
                if A&occupied:continue
                RR=R-A
                if len(RR)>cap-m:continue
                if cover(RR,cap-m,occupied|A):return True
        return False

    for u in C:
        Us=set(C[u])
        # Every adjacency-connected union of matching components has a spanning
        # tree of component adjacencies. Remove a leaf and add it back across an edge.
        for a in range(16,u-15,8):
            b=u-a
            for A,B in product(Uall[a],C[b]):
                offsets={sub(add(p,d),q) for p in A for q in B for d in STEPS}
                for off in offsets:
                    BB=shift(B,off)
                    if not A&BB:Us.add(norm(A|BB))
        Uall[u]=Us
        assert len(Us)==expected_U[u]
        count=0;Us_with_A=0;cases=set();hist=Counter()
        for U in Us:
            I=U&shift(U,(0,-1));AA=set()
            for m,S in C.items():
                if m>len(I):break
                for A in S:
                    anchor=min(A)
                    for p in I:
                        off=sub(p,anchor)
                        if all(add(q,off) in I for q in A):AA.add(shift(A,off))
            if not AA:continue
            # A is a union of at most three matching-connected components.
            As=set(AA)
            for k in (2,3):
                for parts in combinations(AA,k):
                    A=frozenset.union(*parts)
                    if len(A)==sum(map(len,parts)):As.add(A)
            Us_with_A+=1;count+=len(As)
            for A in As:
                R=(U-A)|shift(U-shift(A,T),T)
                v=(len(R)+7)//8*8
                hist[len(A),v]+=1
                if len(R)<=56:cases.add(norm(R))
        expected_profiles={16:(0,0),24:(0,0),32:(0,0),40:(0,0),48:(66,182),56:(344,820)}
        assert (Us_with_A,count)==expected_profiles[u]
        if u<=40:assert not cases
        for R in cases:assert not cover(R,56),(u,R)
        print('U',u,len(Us),'with A',Us_with_A,'profiles',count,'hist',sorted(hist.items()),'distinct cover tests',len(cases),'PASS',flush=True)
    print('PASS: no nonempty prefix A,U,V with all three masses <=56.')

if __name__=='__main__':main()
