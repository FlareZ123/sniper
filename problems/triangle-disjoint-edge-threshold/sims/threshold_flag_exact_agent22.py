#!/usr/bin/env python3
"""Independent exact verifier for six-vertex flag-moment exclusion.

No numerical solver, networkx, atlas, or external graph catalogue is needed.
All graph masks, permutations, and coefficient inequalities are exhaustive.
"""
from fractions import Fraction as Q
from itertools import permutations, combinations
from collections import defaultdict
from pathlib import Path
from math import perm
import json, sys, base64, gzip, hashlib
from threshold_certificate_agent22 import (
    sum_upper, tri_lower, pow_plus_lower, binom,
)


def pairs(n): return list(combinations(range(n),2))


def mat(n,z):
    A=[[0]*n for _ in range(n)]
    for i,(a,b) in enumerate(pairs(n)):
        A[a][b]=A[b][a]=(z>>i)&1
    return A


def mask(A,vs):
    return sum(A[vs[a]][vs[b]]<<i for i,(a,b) in enumerate(pairs(len(vs))))


def orbits(n):
    """All labelled masks partitioned into permutation orbits, by construction."""
    lookup={}
    ps=list(permutations(range(n)))
    for z in range(1<<(n*(n-1)//2)):
        if z in lookup: continue
        A=mat(n,z)
        orbit={mask(A,v) for v in ps}
        assert min(orbit)==z and not any(w in lookup for w in orbit)
        lookup.update((w,z) for w in orbit)
    assert len(lookup)==1<<(n*(n-1)//2)
    return lookup


def flag_lookup(t,m,typ):
    n=t+m; lookup={}
    ps=[tuple(range(t))+v for v in permutations(range(t,n))]
    for z in range(1<<(n*(n-1)//2)):
        if z in lookup: continue
        A=mat(n,z)
        if mask(A,tuple(range(t)))!=typ: continue
        orbit={mask(A,v) for v in ps}
        assert min(orbit)==z and not any(w in lookup for w in orbit)
        lookup.update((w,z) for w in orbit)
    flags=sorted(set(lookup.values()))
    idx={z:i for i,z in enumerate(flags)}
    return {z:idx[c] for z,c in lookup.items()},len(flags)


def minus_lower(x,r,n=20):
    assert 0<x<1 and 1<r<2
    return sum(binom(r,j)*(-x)**j for j in range(n+1))


def verify_one(cert):
    n=cert['n']; assert n==6
    r,lo,hi=map(Q,(cert['r'],cert['lo'],cert['hi']))
    assert 1<r<2 and Q(1,3)<lo<hi<Q(1,2)
    # Since capacities are convex functions of q, the chords joining
    # upper rational endpoint bounds are upper bounds for the capacities.
    def endpoint(q):
        x=1-2*q
        return 1/(8*pow_plus_lower(x,r,19)),1/(8*minus_lower(x,r,20))
    u0,c0=endpoint(lo); u1,c1=endpoint(hi)
    su=(u1-u0)/(hi-lo);sc=(c1-c0)/(hi-lo)
    bu=u0-su*lo;bc=c0-sc*lo
    den=cert['weight_den'];vs=cert['vector_den']
    assert type(den)==int and den>0 and type(vs)==int and vs>0
    wa,wb=cert['capacity_weights']
    assert type(wa)==int and type(wb)==int and wa>=0 and wb>=0 and wa+wb>0
    wa=Q(wa,den);wb=Q(wb,den)
    # Positive weights on exact interval product constraints.
    qgroups=defaultdict(list); qlook={j:orbits(j) for j in range(5)}
    for j,typ,side,wt in cert['q_constraints']:
        assert j in [0,2,3,4] and typ in qlook[j] and qlook[j][typ]==typ
        assert side in [0,1] and type(wt)==int and wt>0
        qgroups[j].append((typ,side,Q(wt,den)))
    # For each type, build the exact integer PSD coefficient matrix as
    # a sum of nonnegative rank-one outer products.
    sq={}; look={}
    for t,m,typ,v,wt in cert['square_terms']:
        assert 1<=t and 1<=m and t+2*m<=n and type(wt)==int and wt>0
        assert all(type(z)==int for z in v)
        key=(t,m,typ)
        if key not in look:
            lu,d=flag_lookup(*key); assert d>0
            look[key]=lu; sq[key]=[[0]*d for _ in range(d)]
        d=len(sq[key]); assert len(v)==d
        for i in range(d):
            for j in range(d):sq[key][i][j]+=wt*v[i]*v[j]
    # All n-vertex graphs are represented exactly, no imported atlas.
    reps=sorted(set(orbits(n).values()));assert len(reps)==156
    orders={k:list(permutations(range(n),k)) for k in range(2,n+1)}
    minres=None; maxres=None; zeros=0
    for z in reps:
        A=mat(n,z); degrees=[sum(row) for row in A]
        q=Q(sum(degrees),n*(n-1))
        B=Q(sum(A[a][b]*A[b][c]*A[c][a] for a,b,c in orders[3]),perm(n,3))
        D=Q(sum(d*(d-1) for d in degrees),perm(n,3))
        red=1-3*q+3*D-B
        assert red==Q(sum((1-A[a][b])*(1-A[b][c])*(1-A[c][a]) for a,b,c in orders[3]),perm(n,3))
        residual=wa*(red-bu-su*q)+wb*(B-bc-sc*q)
        for j,terms in qgroups.items():
            E=defaultdict(int);P=defaultdict(int)
            for v in orders[j+2]:
                typ=qlook[j][mask(A,v[:j])]
                P[typ]+=1;E[typ]+=A[v[j]][v[j+1]]
            for typ,side,wt in terms:
                val=Q(E[typ],perm(n,j+2))-lo*Q(P[typ],perm(n,j+2)) if side==0 else hi*Q(P[typ],perm(n,j+2))-Q(E[typ],perm(n,j+2))
                residual-=wt*val
        for (t,m,typ),S in sq.items():
            num=0;lu=look[t,m,typ]
            for v in orders[t+2*m]:
                if mask(A,v[:t])!=typ: continue
                i=lu[mask(A,v[:t+m])];j=lu[mask(A,v[:t]+v[t+m:])]
                num+=S[i][j]
            residual-=Q(num,den*vs**2*perm(n,t+2*m))
        if minres is None or residual<minres:minres=residual
        if maxres is None or residual>maxres:maxres=residual
        assert residual>0,('nonpositive host residual',z,float(residual))
    print('PASS: all',len(reps),'unlabelled six-vertex orbits,',len(qgroups),'interval product groups,',len(sq),'root types')
    print('strict minimum residual >',float(minres),'maximum',float(maxres))
    return minres


def verify(path):
    path=Path(path)
    if path.suffix=='.b64':
        data=gzip.decompress(base64.b64decode(path.read_bytes()))
        assert hashlib.sha256(data).hexdigest()=='8e499e7a2e53da2c0cafda06363add1172a2928054ff118c3c04c11f1f4d5f38'
    else:
        data=path.read_bytes()
    obj=json.loads(data); certs=obj if isinstance(obj,list) else [obj]
    certs=sorted(certs,key=lambda c:Q(c['lo']))
    r=Q(certs[0]['r']);lo=Q(certs[0]['lo']);hi=Q(certs[-1]['hi'])
    assert Q('1.964643')<r<Q('1.96519351')
    assert all(Q(c['r'])==r for c in certs)
    assert all(Q(certs[i]['hi'])==Q(certs[i+1]['lo']) for i in range(len(certs)-1))
    # Scope: Goodman and the triangle-density inequality exclude outside this interval.
    xlo=1-2*hi; xhi=1-2*lo
    assert sum_upper(xlo,r,20)<2+6*xlo*xlo
    assert tri_lower(xhi)*pow_plus_lower(xhi,r,19)>1
    margins=[verify_one(c) for c in certs]
    print('ALL INTERVALS PASS: r',r,'count',len(certs),'min margin',float(min(margins)))
    print('L >',r)

if __name__=='__main__':
    verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('threshold_flag_dual_agent22.b64'))
