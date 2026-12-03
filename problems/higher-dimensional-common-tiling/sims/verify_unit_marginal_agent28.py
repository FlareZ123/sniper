#!/usr/bin/env python3
"""Exact small-slice covers and relaxed transverse marginal CSP, no SAT solver.
Uses the existing connected planar catalogue generator of Agent19.
"""
from collections import defaultdict, deque, Counter
from functools import lru_cache
from itertools import product, combinations
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

T = (0, 1)
C = {}

def shift(A, t):
    return frozenset((x+t[0], y+t[1]) for x,y in A)

def sub(p,q):
    return p[0]-q[0],p[1]-q[1]

def norm(A):
    return shift(A,(-min(x for x,y in A),-min(y for x,y in A)))

def load_catalogues():
    expected={16:2,24:3,32:6,40:26,48:221,56:1389}
    src=Path(__file__).with_name('unit_connected_catalog_agent19.cpp')
    with TemporaryDirectory() as td:
        exe=Path(td)/'catalogue'
        run(['g++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        for m,num in expected.items():
            p=run([str(exe),str(m)],capture_output=True,text=True,check=True)
            words=[tuple(map(int,line.split())) for line in p.stdout.splitlines()]
            C[m]=sorted({frozenset((i,j) for i,r in enumerate(w) for j in range(m//4+1) if r>>j&1) for w in words},key=lambda A:sorted(A))
            assert len(C[m])==len(words)==num
            assert all(len(A)==m and norm(A)==A for A in C[m])
    print('connected catalogue sizes:',expected,flush=True)

def balanced8(A):
    # Signed base-64 line sum encoding, with coefficients in [-8,8].
    P=sorted(A)
    keys=sorted({(t,k) for x,y in P for t,k in ((0,x),(1,y),(2,x-y))})
    ki={k:i for i,k in enumerate(keys)}
    a=[(-1)**y*(64**ki[0,x]+64**ki[2,x-y])+(-1)**x*64**ki[1,y] for x,y in P]
    return [frozenset(P[i] for i in inds) for inds in combinations(range(len(P)),8) if sum(a[i] for i in inds)==0]

@lru_cache(maxsize=2048)
def placements(p,m):
    return tuple({shift(A,sub(p,a)) for A in C[m] for a in A})

def contain_single(R,cap,occ):
    xmin,xmax=min(x for x,y in R),max(x for x,y in R)
    ymin,ymax=min(y for x,y in R),max(y for x,y in R)
    for m in range(max(16,(len(R)+7)//8*8),cap+1,8):
        for A in C[m]:
            bx,by=max(x for x,y in A),max(y for x,y in A)
            for dx in range(xmax-bx,xmin+1):
                for dy in range(ymax-by,ymin+1):
                    if all((x-dx,y-dy) in A for x,y in R) and not any((x-dx,y-dy) in A for x,y in occ):
                        return shift(A,(dx,dy))
    return None

def cover(R,cap,occ=frozenset()):
    # Any cover can discard components not meeting R. Anchor each remaining
    # component at a required point; no diameter restriction on their union.
    if not R:return frozenset()
    if len(R)>cap or cap<16:return None
    A=contain_single(R,cap,occ)
    if A:return A
    if cap<32:return None
    p=min(R)
    for m in range(16,cap-15,8):
        for A in placements(p,m):
            if A&occ or len(R-A)>cap-m:continue
            B=cover(R-A,cap-m,occ|A)
            if B is not None:return A|B
    return None

def small_slice():
    Rset=set();states=0
    for A in C[24]:
        B=balanced8(A);assert len(B)==7
        for P,Q in product(B,repeat=2):
            Rset.add(norm((A-P)|shift(A-Q,T)));states+=1
    assert states==147 and len(Rset)==130
    hist=Counter()
    for R in sorted(Rset,key=sorted):
        assert cover(R,40) is None
        W=cover(R,48)
        if W is not None:assert len(W)==48;hist[48]+=1
        else:
            W=cover(R,56);assert W is not None and len(W)==56;hist[56]+=1
    assert hist=={48:124,56:6}
    print('24-point slice: 147 split pairs, 130 distinct forced unions; minimum covers',dict(hist),flush=True)

@lru_cache(None)
def comps(n,k):
    if k==0:return ((),) if n==0 else ()
    if k==1:return ((n,),) if n>=1 else ()
    return tuple((i,)+s for i in range(1,n-k+2) for s in comps(n-i,k-1))

def interleave(p,q):
    return tuple(v for pair in zip(p,q) for v in pair)+(p[-1:] if len(p)>len(q) else ())

def globalprofiles(L,mass=384):
    # Cut counts in units of eight, their total is mass/16; alternating sum zero.
    H=mass//16;assert H%2==0
    O=[]
    for p,q in product(comps(H//2,L//2),comps(H//2,(L-1)//2)):
        k=interleave(p,q)
        a=tuple(x+y for x,y in zip((0,)+k,k+(0,)))
        if min(a[1:-1])<3 or min(a[0],a[-1])<2 or min(a[1],a[-2])<6:continue
        if (a[1]<=7 and a[2]<8) or (a[-2]<=7 and a[-3]<8):continue
        if k[2]<2 or k[-3]<2:continue
        if sum(a[:4])<21 or sum(a[-4:])<21:continue
        if any(k[i]==2 and ((a[i]==3 and a[i+1]<6) or (a[i+1]==3 and a[i]<6)) for i in range(L-1)):continue
        O.append(tuple(4*v for v in a)) # physical point count / 2
    return sorted(set(O))

@lru_cache(None)
def connected(L,mass):
    # Exact connected planar marginal profiles through 56, relaxed above 56.
    out=set()
    if mass<=56:
        for A in C[mass]:
            w=tuple(sum(x==i for x,y in A)//2 for i in range(1+max(x for x,y in A)))
            if len(w)<=L:
                for t in range(L-len(w)+1):out.add((0,)*t+w+(0,)*(L-len(w)-t))
    else:
        for w in range(5,L+1):
            for p,q in product(comps(mass//8,w//2),comps(mass//8,(w-1)//2)):
                k=interleave(p,q)
                a=tuple(x+y for x,y in zip((0,)+k,k+(0,)))
                assert len(a)==w and sum(a)*2==mass
                for t in range(L-w+1):out.add((0,)*t+a+(0,)*(L-w-t))
    return frozenset(out)

@lru_cache(None)
def patterns(L,mass):
    out=set(connected(L,mass))
    # Add component profiles, allowing coordinate overlap (a relaxation).
    for m in range(16,min(mass//2,mass-16)+1,8):
        for a,b in product(connected(L,m),patterns(L,mass-m)):
            out.add(tuple(x+y for x,y in zip(a,b)))
    return frozenset(out)

def matrix_exclusion(X,Z,mass=384):
    GX,GZ=globalprofiles(X,mass),globalprofiles(Z,mass)
    V=[]
    for G,L,K in ((GX,X,Z),(GZ,Z,X)):
        for i in range(L):
            ms=sorted({p[i]*2 for p in G})
            V.append(sorted(set().union(*(patterns(K,m) for m in ms))))
    V += [GX,GZ]; n=len(V)
    M=defaultdict(dict); adj=defaultdict(list)
    def maps(i,j):
        if j not in M[i]:
            d=defaultdict(int)
            for k,v in enumerate(V[i]):d[v[j] if j>=0 else sum(v)] |= 1<<k
            M[i][j]=d
        return M[i][j]
    def edge(i,j,h,k):
        a,b=maps(i,j),maps(h,k)
        common=tuple((a[x],b[x]) for x in sorted(a.keys()&b.keys()))
        adj[i].append((h,common));adj[h].append((i,tuple((y,x) for x,y in common)))
    for i in range(X):
        for j in range(Z):edge(i,j,X+j,i)
    for i in range(X):edge(i,-1,n-2,i)
    for j in range(Z):edge(X+j,-1,n-1,j)
    def prop(D,Q):
        inq=set(Q);Q=deque(Q)
        while Q:
            i=Q.popleft();inq.remove(i);d=D[i]
            if not d:return False
            for h,pairs in adj[i]:
                nd=0
                for a,b in pairs:
                    if d&a:nd|=b
                nd &= D[h]
                if nd!=D[h]:
                    if not nd:return False
                    D[h]=nd
                    if h not in inq:Q.append(h);inq.add(h)
        return True
    count=0
    def rec(D):
        nonlocal count
        count+=1
        choices=[(d.bit_count(),i) for i,d in enumerate(D) if d.bit_count()>1]
        if not choices:return True
        _,i=min(choices);d=D[i]
        while d:
            v=d&-d;d^=v;N=D.copy();N[i]=v
            if prop(N,[i]) and rec(N):return True
        return False
    D=[(1<<len(v))-1 for v in V]
    ok=prop(D,range(n)) and rec(D)
    assert not ok,(X,Z,'relaxed CSP feasible')
    print('mass',mass,'dimensions',X,Z,'profile counts',len(GX),len(GZ),'search nodes',count,'EXCLUDED',flush=True)
    return count

def main():
    load_catalogues();small_slice()
    assert {L:len(globalprofiles(L)) for L in (7,8,9,10)}=={7:340,8:227,9:45,10:0}
    counts=[matrix_exclusion(9,Z) for Z in (7,8,9)]
    assert counts==[13,5,0]
    print('PASS: all mass-384 profiles excluded; conditional on cited prior width and boundary theorems, mass >=416.')
if __name__=='__main__':main()
