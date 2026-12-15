"""Exact order-18 polygon census assertions and a generic 20-point convex witness."""
from itertools import combinations as C
from collections import Counter
from math import comb
import re,sys
from geometry8_agent148 import det,boundary,graded
from hodge8_agent148 import traces

def tri(s):return [tuple(map(int,t.split(','))) for t in s.split()]
A=tri('9,10,11 8,9,11 8,11,12 8,12,13 7,8,13 6,7,13 6,13,14 5,6,14 4,5,14 4,14,15 3,4,15 2,3,15 2,15,16 2,16,17 1,2,17 0,1,17')
B=tri('7,8,9 6,7,9 6,9,10 6,10,11 5,6,11 5,11,12 5,12,13 4,5,13 3,4,13 3,13,14 3,14,15 2,3,15 2,15,16 2,16,17 1,2,17 0,1,17')
F=tri('2,3,4 2,4,5 5,6,7 5,7,8 8,9,10 8,10,11 11,12,13 11,13,14 8,11,14 14,15,16 14,16,17 2,5,17 1,2,17 0,1,17')
D=[F+[(8,14,17),(5,8,17)],F+[(5,8,14),(5,14,17)]]
PAIRS=[[A,B],D]

def groupkey(G):return frozenset(frozenset(frozenset(map(tuple,T)) for T in g) for g in G)
def read_census(path):
    lines=open(path).read().splitlines();g=[];rows=[]
    for i,line in enumerate(lines):
        if line.startswith('COLLISION'):
            assert line=='COLLISION n=18 size=2'
            g.append([[tuple(map(int,t.split(','))) for t in re.findall(r'\[([0-9,]+)\]',lines[j])] for j in (i+1,i+2)])
        elif line.startswith('n='):
            m=re.fullmatch(r'n=(\d+) labelled=(\d+) orbits=(\d+) residual=(\d+)/(\d+) collisions=(\d+) seconds=.*',line)
            assert m;rows.append(tuple(map(int,m.groups())))
    assert [r[0] for r in rows]==list(range(3,19))
    assert [r[2] for r in rows]==[1,1,1,3,4,12,27,82,228,733,2282,7528,24834,83898,285357,983244]
    for n,labelled,_,_,_,collisions in rows:
        assert labelled==comb(2*(n-2),n-2)//(n-1)
        assert collisions==(2 if n==18 else 0)
    assert groupkey(g)==groupkey(PAIRS)

def polygon_signature(T):
    E=Counter(e for t in T for e in C(t,2));bd={e for e,c in E.items() if c==1}
    assert len(T)==16 and len(E)==33 and set(E.values())=={1,2}
    assert bd=={tuple(sorted((i,(i+1)%18))) for i in range(18)}
    for (a,b),(c,d) in C(E,2):
        assert not(a<c<b<d or c<a<d<b) # no crossing chords in cyclic order
    L=[[0]*18 for _ in range(18)]
    for a,b in E:L[a][b]-=1;L[b][a]-=1;L[a][a]+=1;L[b][b]+=1
    Q=[[int(i!=j and len(set(t)&set(u))==2) for j,u in enumerate(T)] for i,t in enumerate(T)]
    return traces(L,18),traces(Q,16)

def verify_polygons():
    for a,b in PAIRS:
        assert polygon_signature(a)==polygon_signature(b)
        assert all({tuple(sorted((off+sgn*v)%18 for v in t)) for t in a}!=set(b) for off in range(18) for sgn in (1,-1))
    assert len(set(D[0])^set(D[1]))==4

def generic20():
    P=[(18*i,18*i*i,i*i*i) for i in range(18)]+[(153,1785,10000),(153,1785,-10000)]
    K=[[tuple(sorted((*t,a))) for t in T for a in (18,19)] for T in D]
    ds={t:det(P,t) for t in C(range(20),4)}
    assert len(ds)==4845 and min(map(abs,ds.values()))==3888
    h=set()
    for f in C(range(20),3):
        vals=[det(P,(*f,v)) for v in range(20) if v not in f]
        if min(vals)>0 or max(vals)<0:h.add(f)
    assert h==boundary(K[0])==boundary(K[1]) and len(h)==36
    assert set().union(*map(set,h))==set(range(20))
    cs=[]
    for U in C(range(20),5):
        z=[(-1)**i*ds[U[:i]+U[i+1:]] for i in range(5)]
        assert min(z)<0<max(z)
        cs.append((sum(1<<v for v,x in zip(U,z) if x>0),sum(1<<v for v,x in zip(U,z) if x<0)))
    vol=sum(abs(det(P,(*f,0))) for f in h if 0 not in f)
    assert vol==10575360000
    for T in K:
        assert sum(abs(ds[t]) for t in T)==vol
        M=[sum(1<<v for v in t) for t in T]
        assert not any((p&a==p and q&b==q) or (q&a==q and p&b==p) for a,b in C(M,2) for p,q in cs)
    assert graded(K[0])==graded(K[1]) and graded(K[0])[0]==(20,69,82,32)
    print('PASS: generic shared 20-point convex polytope, all points extreme, single 4-to-4 flip')

if __name__=='__main__':
    read_census(sys.argv[1]);verify_polygons();generic20()
    print('PASS: sharp convex-polygon minimum 18, exactly two pairs; literal integer spectra and geometry')
