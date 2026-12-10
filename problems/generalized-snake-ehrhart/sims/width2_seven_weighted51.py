#!/usr/bin/env python3
"""Discover and replay exact weighted AM-GM certificates for the two paths.
Compile Width2SevenTop51.cpp with assertions enabled; redirect each path to p0.txt/p1.txt.
Generate: OPENBLAS_NUM_THREADS=1 python width2_seven_weighted51.py p0.txt cert0.txt
Replay only (stdlib): python width2_seven_weighted51.py p0.txt cert0.txt --replay
LP and floating point choose certificates only; the final verifier is integer-only.
"""
import argparse
import hashlib
import math
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from pathlib import Path
D = 10**30


def load(path):
    co = {}
    for line in Path(path).read_text().splitlines():
        e, v = line.split(); e = tuple(map(int, e)); v = int(v)
        assert len(e) == 14 and sum(e) == 7 and e not in co and v
        co[e] = v
    return co


def weights(n, m, u, v):
    return n*u**(n+m), m*v**(n+m), (m+n)*u**n*v**m


def replay(co, path):
    residual = Counter({e: D*v for e, v in co.items()}); cnt = 0
    for line in Path(path).read_text().splitlines():
        a, b, g, n, m, u, v, q = line.split()
        a, b, g = map(lambda z: tuple(map(int, z)), (a, b, g))
        n, m, u, v, q = map(int, (n, m, u, v, q))
        assert all(len(e) == 14 and sum(e) == 7 for e in (a, b, g))
        assert min(n, m, u, v, q) > 0 and n+m <= 7 and b != g
        assert all(n*y+m*z == (n+m)*x for x,y,z in zip(a,b,g))
        cp, cq, cn = weights(n,m,u,v)
        residual[a] += cn*q; residual[b] -= cp*q; residual[g] -= cq*q
        cnt += 1
    assert all(v >= 0 for v in residual.values())
    print('PASS', len(co), sum(v<0 for v in co.values()), cnt,
          sum(v>0 for v in residual.values()), hashlib.sha256(Path(path).read_bytes()).hexdigest())


@lru_cache(None)
def comps(k,d):
    if k==1: return ((d,),)
    return tuple((i,)+t for i in range(d+1) for t in comps(k-1,d-i))


def gen(co,a):
    inds=[j for j,v in enumerate(a) if v]; aa=tuple(a[j] for j in inds); out=[]
    for t in comps(len(inds),7):
        if t==aa: continue
        b=[0]*14
        for j,x in zip(inds,t): b[j]=x
        b=tuple(b)
        if co.get(b,0)<=0: continue
        delta=tuple(x-y for x,y in zip(t,aa)); m=math.gcd(*delta); u=tuple(d//m for d in delta)
        for n in range(1,8):
            gg=tuple(x-n*y for x,y in zip(aa,u))
            if min(gg)<0: break
            g=[0]*14
            for j,x in zip(inds,gg): g[j]=x
            g=tuple(g)
            if b>=g or co.get(g,0)<=0: continue
            out.append((b,g,n,m))
    return out


def support(a): return sum(x>0 for x in a)


def apply(cur,cert,a,b,g,n,m,u,v,q):
    assert q>0
    cp,cq,cn=weights(n,m,u,v)
    cur[a]+=q*cn; cur[b]-=q*cp; cur[g]-=q*cq
    cert.append((a,b,g,n,m,u,v,q))


def low(co,cur,cert):
    # The numerical LP searches a restricted cone; none of its conclusions is trusted.
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.optimize import linprog
    neg=[a for a,c in co.items() if c<0 and support(a)<=4]
    rows=[]; cols=[]; vals=[]; idx={a:i for i,a in enumerate(neg)}; other=[]; candidates=[]; obj=[]
    for i,a in enumerate(neg):
        for b,g,n,m in gen(co,a):
            r=((co[b]*m)/(co[g]*n))**(1/(m+n))
            ratios={Fraction(1,1)}
            ratios|={Fraction(r*2**(j/4)).limit_denominator(24) for j in range(-12,13)}
            for frac in ratios:
                u,v=frac.numerator,frac.denominator
                if not u or u>1000: continue
                cp,cq,cn=weights(n,m,u,v)
                if cp/cn>co[b]*10 or cq/cn>co[g]*10: continue
                j=len(candidates); candidates.append((a,b,g,n,m,u,v,cp,cq,cn))
                for e in (b,g):
                    if e not in idx: idx[e]=len(idx); other.append(e)
                rows.extend([i,idx[b],idx[g]]); cols.extend([j,j,j]); vals.extend([-1.,cp/cn,cq/cn])
                obj.append((cp/cn)/co[b]+(cq/cn)/co[g])
    A=coo_matrix((vals,(rows,cols)),shape=(len(idx),len(candidates))).tocsc()
    for margin in (0.01,0.001,0.00001,0):
        rhs=np.array([co[e]*(1+margin if co[e]<0 else 1-margin) for e in neg+other],float)
        res=linprog(np.array(obj),A_ub=A,b_ub=rhs,bounds=(0,None),method='highs',options={'time_limit':60})
        print('LP',len(neg),len(other),len(candidates),margin,res.message,flush=True)
        if res.success: break
    assert res.success
    for x,t in zip(res.x,candidates):
        if x<=1e-12: continue
        a,b,g,n,m,u,v,cp,cq,cn=t; q=int(x*D)//cn
        if q: apply(cur,cert,a,b,g,n,m,u,v,q)
    assert all(cur[e]>=0 for e in neg+other)
    print('low replay',len(cert),flush=True)


def opts(cur,b,g,n,m):
    x,y=cur[b],cur[g]
    if min(x,y)<=0: return None
    r=((x*m)/(y*n))**(1/(n+m)); fr=Fraction(r).limit_denominator(12)
    if not fr: return None
    u,v=fr.numerator,fr.denominator
    if u>256 or v>256: return None
    cp,cq,cn=weights(n,m,u,v); amt=min(x//cp,y//cq)
    return amt*cn,cp,cq,cn,amt,u,v


def high(co,cur,cert):
    pairs={a:gen(co,a) for a,c in co.items() if c<0 and support(a)>4}
    def cap(a):
        return sum(o[0] for b,g,n,m in pairs[a] if (o:=opts(cur,b,g,n,m)))
    neg=sorted(pairs,key=lambda a:(support(a),cap(a)/-cur[a]))
    for a in neg:
        while cur[a]<0:
            best=None; bestscore=-1
            for b,g,n,m in pairs[a]:
                o=opts(cur,b,g,n,m)
                if o is None or o[0]<=0: continue
                if o[0]>bestscore: bestscore=o[0]; best=(b,g,n,m,o)
            assert best is not None, ('uncertified',a)
            b,g,n,m,o=best; avail,cp,cq,cn,amt,u,v=o
            q=min(amt,(-cur[a]+cn-1)//cn)
            apply(cur,cert,a,b,g,n,m,u,v,q)
    assert all(v>=0 for v in cur.values())


def generate(co,path):
    cur={a:c*D for a,c in co.items()}; cert=[]
    low(co,cur,cert); high(co,cur,cert)
    with open(path,'w') as f:
        for a,b,g,n,m,u,v,q in cert:
            f.write(' '.join([''.join(map(str,e)) for e in (a,b,g)]+list(map(str,(n,m,u,v,q))))+'\n')


if __name__=='__main__':
    ap=argparse.ArgumentParser(__doc__); ap.add_argument('coefficients'); ap.add_argument('certificate'); ap.add_argument('--replay',action='store_true'); args=ap.parse_args()
    co=load(args.coefficients)
    if not args.replay: generate(co,args.certificate)
    replay(co,args.certificate)
