#!/usr/bin/env python3
"""Exact scalar and abstract ordered-chain gates for the carry-one J=4 theorem.

Usage: python3 four_long_scalar67.py [path-to-FourLongCarryOne67.cpp]
Only integers and fractions are used. The C++ checker enumerates relaxed chain
candidate patterns, not entry states or parking histories. All inherited
combinatorial injections and the finite p<=23 base are explicit in the proof.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product
from math import comb, factorial, prod
from pathlib import Path
import subprocess
import sys
import tempfile

J = 4
HMAX = 104  # (2J-1)!! = 105 pays every larger h.
F = [factorial(i) for i in range(2 * HMAX + 12)]
ST = [[0] * (HMAX + 1) for _ in range(HMAX + 1)]
ST[0][0] = 1
for n in range(1, HMAX + 1):
    for k in range(1, n + 1):
        ST[n][k] = k * ST[n - 1][k] + ST[n - 1][k - 1]
SUB = [tuple(s for s in range(16) if not s & ~t) for t in range(16)]


def fall(n, k):
    return F[n] // F[n-k] if 0 <= k <= n else 0


@lru_cache(None)
def rows(m, t):
    """All (odd-row, ordinary-even-row) code counts for t internal marks."""
    n = m - t
    return tuple((fall(R, t), sum(fall(R, j) * ST[n][j]
                for j in range(max(0, R-t), min(n, R)+1)))
                for R in range(max(1, t), m+1)) if 0 <= t <= m else ()


@lru_cache(None)
def row_frontier(m):
    opts = sorted((ab for t in range(min(J, m)+1) for ab in rows(m,t)),
                  reverse=True)
    front, best = [], -1
    for a,b in opts:
        if b > best:
            front.append((a,b)); best = b
    return tuple(front)


def qmax(m, r):
    q, s = divmod(m, r)
    return (q+1)**(r-s) * (q+2)**s


def remaining_types(h, m, H):
    """Common reference partition with r distinct internal lengths.
    Q <= balanced product; V <= concentrated factorial product.
    H is the orbit factor for equal-length marked identities.
    """
    z, u = h+2-m, h-1
    rc = max(min(a*F[u], b*F[z]) for a,b in row_frontier(m))
    res = []
    for r in range(1,m+1):
        Q, V = qmax(m,r), F[m-r+2]*2**(r-1)
        orbit = F[z] * (min(F[m]*Q, comb(m+z-J-1,m)*V)//H)
        if min(orbit, Q*rc) > F[h]:
            res.append(r)
    return res


def partitions_at_most(n, lo=1):
    """All unordered positive-part multisets with sum <= n."""
    yield ()
    for k in range(lo,n+1):
        for p in partitions_at_most(n-k,k):
            yield (k,)+p


@lru_cache(None)
def W(k,s):
    if s >= k:
        return Fraction(0)
    q,r = divmod(k-s,s+1)
    return Fraction(1,F[q]**(s+1-r)*F[q+1]**r)


@lru_cache(None)
def shape_data(ks):
    """Full coefficient bound and maximal single-mark-allocation weight."""
    p = [Fraction(1)]+[Fraction(0)]*J
    d = p[:]
    for k in ks:
        w = [W(k,s) for s in range(J+1)]
        p = [sum(p[i-s]*w[s]/F[s] for s in range(i+1)) for i in range(J+1)]
        d = [max(d[i-s]*w[s] for s in range(i+1)) for i in range(J+1)]
    return F[J]*p[J],d[J]


@lru_cache(None)
def patterns(m,H):
    """All relaxed exterior-bin patterns.

    (P, ((j_i,o_i),...)): type multiplicity j_i, ordinary alternatives o_i;
    o_i=-1 means there is no eligible exterior candidate of this type.
    P is the product of ordinary alternatives in non-mark-eligible bins.
    Mark types are indivisible among the disjoint exterior length ranges.
    Singleton marked bins force their lone mark exterior. Extra-bin sizes
    a_b=n_b-1 have total <=m; marks outside all ranges use remaining capacity.
    Each exterior row admits at most one marked *length*.
    """
    js = (1,1,1,1) if H == 1 else (2,1,1)
    assert H in (1,2)
    out = set()
    for aa in partitions_at_most(m):
        n = tuple(a+1 for a in aa)
        B,free = len(n),m-sum(aa)
        # -2 outside all ranges, -1 own singleton range, >=0 shared range.
        for dest in product(range(-2,B),repeat=len(js)):
            if any(x == -1 and j>1 for x,j in zip(dest,js)):
                continue
            if sum(j for x,j in zip(dest,js) if x == -2)>free:
                continue
            marks = [sum(j for x,j in zip(dest,js) if x == b) for b in range(B)]
            if any(a>b for a,b in zip(marks,n)):
                continue
            ordinary = [b-a for a,b in zip(marks,n)]
            elig = [[i for i,x in enumerate(dest) if x == b]
                    + ([-1] if ordinary[b] else []) for b in range(B)]
            for choice in product(*elig):
                o = [-1]*len(js); P=1
                for b,i in enumerate(choice):
                    if i < 0: P *= ordinary[b]
                    else: o[i] = ordinary[b]
                for i,x in enumerate(dest):
                    if x == -1: o[i]=0
                out.add((P,tuple(sorted(zip(js,o)))))
    return tuple(sorted(out))


@lru_cache(None)
def row_cap(h,m,t,d,mult=1):
    """One fixed numerical exterior-mark choice, ordinary exterior map fixed.
    mult counts distinct time-identity assignments to the exterior marks.
    The even code does NOT record those identities; the odd code does.
    """
    if t>m: return 0
    return max(min(int(mult*a*F[h-1]*d),b*F[h+2-m]) for a,b in rows(m,t))


def total_exterior(P,typ):
    return P*prod(j+o for j,o in typ if o>=0)


@lru_cache(None)
def class_cap(h,m,H,Q,C,d):
    """Coarse grouped mark-class bound; independent of candidate positions."""
    best=0
    for P,typ in patterns(m,H):
        if total_exterior(P,typ)>Q: continue
        val=0
        for ss in product(*[(0,1) if o>=0 else (0,) for j,o in typ]):
            t=J-sum(ss)
            if t>m: continue
            M=P; mult=1; D=1
            for (j,o),s in zip(typ,ss):
                if s: mult*=j
                elif o>=0: M*=o
                D*=fall(C-(o>=0),j-s)
            val+=min(int(mult*D*F[h-1]*d),M*row_cap(h,m,t,d,mult))
        best=max(best,val)
    return best


@lru_cache(None)
def local_polys(k,H):
    """Scaled subset polynomial, full monotone candidate extension.
    For H=2 even allowing the repeated rank to vary by chain is an upper
    relaxation here; the joint C++ gate enforces its global consistency.
    """
    out=set()
    q=4 if H==1 else 3
    for ps in combinations_with_replacement(range(k-1),q):
        for rep in ((-1,) if H==1 else range(3)):
            p=list(ps)
            if H==2: p.insert(rep,p[rep])
            a=[]
            for mask in range(16):
                inds=[p[i] for i in range(4) if mask>>i&1]
                if len(set(inds))<len(inds): a.append(0);continue
                lens=[b-a-1 for a,b in zip([-1]+inds,inds+[k])]
                a.append(F[k]//prod(F[t] for t in lens))
            out.add(tuple(a))
    return tuple(out)


def subset_mul(a,b):
    return tuple(sum(a[t^s]*b[s] for s in SUB[t]) for t in range(16))


@lru_cache(None)
def ordered_cap(ks,H):
    """Maximum odd-chain factor with all types eligible, no exterior geometry."""
    opts=[local_polys(k,H) for k in ks]
    best=0
    def go(i,cur):
        nonlocal best
        if i==len(ks): best=max(best,cur[15]);return
        for p in opts[i]: go(i+1,subset_mul(cur,p))
    go(0,(1,)+(0,)*15)
    return Fraction(best,prod(F[k] for k in ks))


def cap_vectors(h,m,H,Q,ks,d):
    """Integer ceiling of normalized grouped row caps, denominator prod k!.
    A bit marks exterior eligibility; S is the selected exterior identity set.
    In H=2 bits 0,1 are the same numerical type; a selected singleton of
    these two represents a union of both possible time-identity choices.
    """
    den=prod(F[k] for k in ks)
    caps=defaultdict(set)
    for P,typ in patterns(m,H):
        if total_exterior(P,typ)>Q: continue
        for typ in set(permutations(typ)):
            if H==2 and typ[0][0]!=2: continue
            A=0; typebits=[]; i=0
            for j,o in typ:
                sm=((1<<j)-1)<<i; typebits.append(sm)
                if o>=0: A|=sm
                i+=j
            vv=[0]*16
            for mask in SUB[A]:
                if any((mask&sm).bit_count()>1 for sm in typebits): continue
                t=J-mask.bit_count(); M=P; mult=1
                for (j,o),sm in zip(typ,typebits):
                    if mask&sm: mult*=j
                    elif o>=0: M*=o
                v=M*row_cap(h,m,t,d,mult)
                vv[mask]=(v*den+F[h-1]-1)//F[h-1]
            caps[A].add(tuple(vv))
    # Componentwise dominance is safe for sum of coordinatewise minima.
    for A,vs in sorted(caps.items()):
        front=[]
        for v in sorted(vs,key=sum,reverse=True):
            if not any(all(a<=b for a,b in zip(v,w)) for w in front):
                front.append(v)
        for v in front: yield A,v


def main():
    cpp=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('FourLongCarryOne67.cpp')
    byH={}
    for H in (1,2,4,6,24):
        cells=[]
        for h in range(12,HMAX+1):
            for m in range(2,h-2):
                rs=remaining_types(h,m,H)
                if rs: cells.append((h,m,max(qmax(m,r) for r in rs)))
        print('scalar',H,'cells',len(cells),'hmax',max((h for h,m,Q in cells),default=0),
              'mmax',max((m for h,m,Q in cells),default=0),flush=True)
        byH[H]=cells
    assert [len(byH[H]) for H in (1,2,4,6,24)]==[35,17,0,0,0]
    assert all(h<=23 and m<=8 for H in (1,2) for h,m,Q in byH[H])
    with tempfile.TemporaryDirectory(prefix='four-long67-') as td:
        exe=Path(td)/'checker'
        subprocess.run(['g++','-O3','-std=c++17',str(cpp),'-o',str(exe)],check=True)
        for H in (1,2):
            path=Path(td)/f'caps{H}.txt'
            targets=[]; nv=0;shape_checks=0
            with path.open('w') as f:
                for h,m,Q in byH[H]:
                    for ks in partitions_at_most(h+3,2):
                        b,d=shape_data(ks);shape_checks+=1
                        if b<=h: continue
                        if class_cap(h,m,H,Q,len(ks),d)<=F[h]:continue
                        if ordered_cap(ks,H)<=h:continue
                        vec=list(cap_vectors(h,m,H,Q,ks,d))
                        # Empty exterior pattern family implies no realizable class.
                        if not vec:continue
                        targets.append((h,m,ks))
                        for A,v in vec:
                            print(','.join(map(str,ks)),h,m,A,*v,file=f);nv+=1
            print('joint input H',H,'shape checks',shape_checks,'targets',len(targets),
                  'shapes',len(set(ks for h,m,ks in targets)),'cap vectors',nv,flush=True)
            assert targets and nv>=len(targets)
            subprocess.run([str(exe),str(H),str(path),str(len(targets)),str(nv)],check=True)
    print('PASS: all J=4 carry-one scalar and joint ordered-chain gates')

if __name__=='__main__': main()
