#!/usr/bin/env python3
"""Direct punctured-three-sphere realization, A24. Pure stdlib except exact SNF."""
from itertools import combinations
from collections import Counter, defaultdict
from math import prod

STACK = [(0,2,3,4),(0,3,4,5),(1,2,3,4),(1,2,3,7),
         (0,4,5,6),(0,5,6,9),(1,2,7,8)]
HOLES = [(0,1,3,4),(2,7,8,11),(5,6,9,10)]
PATTERNS = [(0,1,2,3),(0,2,3,1),(3,2,0,1)]

def base_sphere():
    F = set(combinations(range(5), 4))
    for v, f in enumerate(STACK, 5):
        assert f in F
        F.remove(f)
        F.update(tuple(sorted((*g,v))) for g in combinations(f,3))
    deg = Counter(v for f in F for v in f)
    assert len(F) == 26 and max(deg.values()) == 12
    assert all(f in F and min(deg[v] for v in f) <= 10 for f in HOLES)
    assert len(set().union(*map(set,HOLES))) == 12
    return F, deg

def presentation(N):
    assert N >= 2
    bits = list(map(int,bin(N)[3:])); k=len(bits)
    # labels are consecutive integers; all x copies are reserved first
    ng = k+1; y=0; rel=[]
    for i,b in enumerate(bits,1):
        rel.append([(i,1),(i-1,-1)])
        u,w=ng,ng+1; ng+=2
        rel.append([(u,1),(y,-1)])
        rel.append([(w,1),(u,-1),(y,-1)])
        y=w
        if b:
            y=ng;ng+=1
            rel.append([(y,1),(w,-1),(i,-1)])
    rel.append([(y,1)])
    occ=Counter(v for row in rel for v,s in row)
    assert len(rel)==ng and set(occ)==set(range(ng)) and max(occ.values())<=3
    assert all(len({v for v,s in row})==len(row) for row in rel)
    return ng,rel

def parity(seq):
    return (-1)**sum(a>b for i,a in enumerate(seq) for b in seq[i+1:])

def facet_orientation(F):
    # orient the base 3-sphere by propagating signed triangle cancellation
    D=defaultdict(list)
    for t in F:
        for i in range(4): D[t[:i]+t[i+1:]].append((t,(-1)**i))
    assert all(len(x)==2 for x in D.values())
    Q=[min(F)]; sig={Q[0]:1}
    for t in Q:
        for i in range(4):
            a=t[:i]+t[i+1:]; u,s=next((u,s) for u,s in D[a] if u!=t)
            q=-sig[t]*(-1)**i*s
            if u not in sig:sig[u]=q;Q.append(u)
            else: assert sig[u]==q
    assert len(sig)==len(F)
    return sig

def collar(inner, outer):
    # inner and outer index lists in the same staircase rank order
    for a,b,c in combinations(range(4),3):
        yield (inner[a],outer[a],outer[b],outer[c])
        yield (inner[a],inner[b],outer[b],outer[c])
        yield (inner[a],inner[b],inner[c],outer[c])

def complex_for(N):
    ng,rel=presentation(N);F0,deg=base_sphere();sig=facet_orientation(F0)
    facets=set();used=Counter();total=Counter(v for row in rel for v,s in row)
    for e,row in enumerate(rel):
        offset=4*ng+12*e
        facets.update(tuple(offset+v for v in f) for f in F0-set(HOLES[:len(row)]))
        for h,(g,sgn) in zip(HOLES,row):
            # outer degree = 3+2*rank; inner degree = 9-2*rank.
            if total[g]==1: pattern=PATTERNS[0]
            elif total[g]==2: pattern=PATTERNS[0] if used[g]==0 else (3,2,1,0)
            else: pattern=PATTERNS[used[g]]
            used[g]+=1
            out=[4*g+pattern.index(i) for i in range(4)]
            low=min(h,key=lambda v:deg[v]); rest=sorted(set(h)-{low}); inn=[low]+rest
            # Boundary orientation of punctured sphere is -sig[h] times
            # sorted tetrahedron boundary. Orient map to generator sphere by sgn.
            if -sig[h]*parity(inn)*parity(out)!=sgn:
                inn[1],inn[2]=inn[2],inn[1]
            facets.update(tuple(sorted(t)) for t in collar([offset+v for v in inn],out))
    d=Counter(v for f in facets for v in f)
    assert len(d)==4*ng+12*len(rel)
    assert max(d.values())<=19
    assert len(facets)==26*len(rel)+11*sum(map(len,rel))
    assert all(sum(1 for v in t if v<4*ng)<=3 for t in facets)
    return facets,d

def torsion(facets):
    """Torsion H2 = torsion coker boundary_3; integral unit elimination."""
    rows={};cols=[]
    for t in sorted(facets):
        c={}
        for i in range(4):
            f=t[:i]+t[i+1:];r=rows.setdefault(f,len(rows));c[r]=(-1)**i
        cols.append(c)
    inv=defaultdict(set)
    for j,c in enumerate(cols):
        for i in c:inv[i].add(j)
    # Remove isolated-unit rows preferentially; then any unit pivot.
    while True:
        pivot=None
        for i,S in inv.items():
            if len(S)==1:
                j=next(iter(S))
                if abs(cols[j][i])==1:pivot=(i,j);break
        if pivot is None:
            candidates=[(len(inv[i])*len(c),i,j) for j,c in enumerate(cols)
                        for i,a in c.items() if abs(a)==1]
            if not candidates:break
            _,i,j=min(candidates);pivot=(i,j)
        i,j=pivot;c=cols[j];p=c[i]
        for k in list(inv[i]-{j}):
            d=cols[k];a=d[i]*p
            for u,b in c.items():
                v=d.get(u,0)-a*b
                if v:d[u]=v;inv[u].add(k)
                else:d.pop(u,None);inv[u].discard(k)
        for u in c:inv[u].discard(j)
        cols[j]={}
    remaining=[c for c in cols if c]
    rr=sorted({i for c in remaining for i in c})
    if not remaining:return [],(0,0)
    from sympy import Matrix, ZZ
    from sympy.matrices.normalforms import smith_normal_form
    M=Matrix([[c.get(i,0) for c in remaining] for i in rr]);D=smith_normal_form(M,domain=ZZ)
    return [abs(int(D[i,i])) for i in range(min(D.shape)) if abs(D[i,i])>1],M.shape

if __name__=='__main__':
    import sys
    Ns=list(map(int,sys.argv[1:])) or list(range(2,33))+[63,64,65,127,255,256,257,1000,65535,65536,2**32-1,2**64-59]
    for N in Ns:
        F,d=complex_for(N);t,shape=torsion(F)
        assert t==[N],(N,t,shape)
        print(N,len(d),len(F),max(d.values()),shape,t,flush=True)
    print('PASS',len(Ns))
