#!/usr/bin/env python3
"""Exact diagnostic of the compressed fixed-line weighted-clique DP.
No external dependencies. Run: python3 compressed_clique_agent45.py
The proof is analytic; tests exercise compression, phase changes, and parallel roles.
"""
from fractions import Fraction as F
from itertools import combinations
from random import Random
from collections import Counter

stats = Counter()


def cross(a, b):
    return a[0]*b[1] - a[1]*b[0]


def sub(a, b):
    return a[0]-b[0], a[1]-b[1]


def dot(a, b):
    return a[0]*b[0] + a[1]*b[1]


def hits(s, t):
    a,b,_=s; c,d,_=t
    def orient(p,q,r): return cross(sub(q,p),sub(r,p))
    return (orient(a,b,c)*orient(a,b,d)<=0 and
            orient(c,d,a)*orient(c,d,b)<=0 and
            all(max(min(a[i],b[i]),min(c[i],d[i])) <=
                min(max(a[i],b[i]),max(c[i],d[i])) for i in range(2)))


def brute(segs):
    n=len(segs)
    adj=[sum(1<<j for j in range(i) if hits(segs[i],segs[j])) for i in range(n)]
    val=[0]*(1<<n); best=0
    for mask in range(1,1<<n):
        i=mask.bit_length()-1; rest=mask^(1<<i)
        if rest & ~adj[i] or val[rest] is None: val[mask]=None
        else:
            val[mask]=val[rest]+segs[i][2]
            best=max(best,val[mask])
    return best


def normalize(lines,segs):
    # Each cover line is supplied by two distinct points. Choose the most
    # frequent unoriented direction (deduplication follows transformation).
    ds=[sub(b,a) for a,b in lines]
    v=max(ds,key=lambda d:sum(cross(d,e)==0 for e in ds))
    ds += [sub(b,a) for a,b,w in segs if a!=b]
    ratios=[abs(F(dot(v,d),cross(v,d))) for d in ds if cross(v,d)]
    T=1+int(max(ratios,default=F(0)))
    def trans(p):
        x=cross(v,p); return F(x),F(dot(v,p)+T*x)
    def key(a,b):
        assert a[1]!=b[1]
        m=(b[0]-a[0])/(b[1]-a[1]); return m,a[0]-m*a[1]
    covers=sorted(set(key(trans(a),trans(b)) for a,b in lines))
    out=[]
    for i,(a,b,w) in enumerate(segs):
        if a==b: continue
        a,b=sorted((trans(a),trans(b)),key=lambda p:p[1])
        m,c=key(a,b)
        def assign(p):
            if (m,c) in covers: return covers.index((m,c))
            return next(j for j,(mj,cj) in enumerate(covers) if p[0]==mj*p[1]+cj)
        out.append((m,c,a[1],b[1],assign(a),assign(b),w,i))
    return covers,sorted(out)


def meet(a,b):
    if a is None or b is None: return None
    u,v=max(a[0],b[0]),min(a[1],b[1]); return (u,v) if u<=v else None


def contains(r,i): return r is not None and r[0]<=i<=r[1]


def encode(lo,hi,N):
    # Canonical two-coordinate code for the pair of allowed ranges.
    if lo is None and hi is None: tag,a,b=0,0,0
    elif hi is None: tag,a,b=1,*lo
    elif lo is None: tag,a,b=2,*hi
    elif lo[0]==0 and hi[1]==N-1: tag,a,b=3,lo[1],hi[0]
    elif lo[1]==N-1 and hi[0]==0: tag,a,b=4,lo[0],hi[1]
    elif lo==hi and lo[0]==lo[1]: tag,a,b=5,lo[0],lo[0]
    else: raise AssertionError((lo,hi,N))
    stats['tag'+str(tag)]+=1
    return tag,a,b


def decode(code,N):
    tag,a,b=code
    if tag==0: return None,None
    if tag==1: return (a,b),None
    if tag==2: return None,(a,b)
    if tag==3: return (0,a),(b,N-1)
    if tag==4: return (a,N-1),(0,b)
    assert tag==5; return (a,a),(a,a)


def dp(covers,rows,parallel=None):
    """Rows are sorted by (slope,intercept,...). For parallel mode, the
    filter is (stabbing-cover index, allowed role on that line, fixed y).
    Fixed-y mode records only singleton membership at that y; the two
    endpoint extrema remain available for vertical-cover intersections.
    """
    k=len(covers)
    if parallel is not None:
        j,role,p=parallel; x=covers[j][1]
        assert all(m==0 for m,c in covers)
        filtered=[]
        for r in rows:
            m,c,l,u,jl,ju,w,i=r
            if not (c+m*l<=x<=c+m*u): continue
            if m!=0:
                if role=='lower' and ju==j: continue
                if role=='upper' and jl==j: continue
                if role=='point' and ((jl==j and l!=p) or (ju==j and u!=p)): continue
            filtered.append(r)
        rows=filtered
    P=[sorted(set(y for r in rows for y,h in ((r[2],r[4]),(r[3],r[5])) if h==j))
       for j in range(k)]
    N=[len(a) for a in P]
    idx=[{y:i for i,y in enumerate(a)} for a in P]
    def allowed_domains(h):
        full=(0,N[h]-1) if N[h] else None
        if parallel is None: return full,full
        j,role,p=parallel
        if h<j: return full,None
        if h>j: return None,full
        if role=='lower': return full,None
        if role=='upper': return None,full
        if p in idx[h]: a=idx[h][p]; return (a,a),(a,a)
        return None,None
    init=tuple((None,None,encode(*allowed_domains(h),N[h])) for h in range(k))
    states={(init,None):0}; oldphase=[False]*k; prev=None
    for m,c,l,u,jl,ju,w,i in rows:
        phase=[m>=mj for mj,cj in covers]
        support=m,c
        if phase!=oldphase or support!=prev:
            projected={}
            for (record,overlap),score in states.items():
                new=[]
                for h,(e,f,a) in enumerate(record):
                    if phase[h] and not oldphase[h]:
                        e=None if e is None else e[1]
                        f=None if f is None else f[0]
                    new.append((e,f,a))
                key=(tuple(new),overlap if support==prev else None)
                projected[key]=max(score,projected.get(key,score))
            if phase!=oldphase: stats['phase_changes']+=1
            states=projected; oldphase=phase; prev=support
        # All sign cuts are exact; they are contiguous intervals of indices.
        signs=[]; cuts=[]
        for h,(mj,cj) in enumerate(covers):
            a=[cj-c+(mj-m)*y for y in P[h]]; signs.append(a)
            b=[r for r,z in enumerate(a) if z<=0]; d=[r for r,z in enumerate(a) if z>=0]
            cuts.append(((b[0],b[-1]) if b else None,(d[0],d[-1]) if d else None))
        il,iu=idx[jl][l],idx[ju][u]
        vertical=parallel is not None and m==0
        own=covers.index(support) if support in covers else None
        nxt=dict(states)
        for (record,overlap),score in states.items():
            # Endpoint signs (after crossing, only one extremum is needed).
            def ex(z,h): return () if z is None else ((z,) if phase[h] else z)
            if any(any(signs[h][x]<0 for x in ex(e,h)) or
                   any(signs[h][x]>0 for x in ex(f,h))
                   for h,(e,f,a) in enumerate(record)): continue
            ranges=[decode(a,N[h]) for h,(e,f,a) in enumerate(record)]
            # For parallel verticals all earlier selectable segments have
            # identical support, and both affine tests are identically zero.
            if not vertical and (not contains(ranges[jl][0],il) or
                                 not contains(ranges[ju][1],iu)): continue
            if own is not None:
                e,f,_=record[own]
                assert phase[own]
                if (e is not None and P[own][e]>u) or (f is not None and P[own][f]<l):
                    stats['cover_overlap_reject']+=1; continue
                newoverlap=None
            else:
                newoverlap=(l,u) if overlap is None else meet(overlap,(l,u))
                if newoverlap is None:
                    stats['noncover_overlap_reject']+=1; continue
            nr=[]
            for h,(e,f,a) in enumerate(record):
                if h==jl:
                    if phase[h]: e=il if e is None else max(e,il)
                    else: e=(il,il) if e is None else (min(e[0],il),max(e[1],il))
                if h==ju:
                    if phase[h]: f=iu if f is None else min(f,iu)
                    else: f=(iu,iu) if f is None else (min(f[0],iu),max(f[1],iu))
                lo,hi=ranges[h]; b,d=cuts[h]
                nr.append((e,f,encode(meet(lo,b),meet(hi,d),N[h])))
            key=tuple(nr),newoverlap; newscore=score+w
            if key in nxt: stats['coalescences']+=1
            nxt[key]=max(newscore,nxt.get(key,newscore))
        states=nxt
    return max(states.values())


def solve(lines,segs):
    # Point objects: optimize cliques through each point directly.
    point=max([0]+[sum(max(0,t[2]) for t in segs if hits(s,t))
                   for s in segs if s[0]==s[1]])
    cov,rows=normalize(lines,segs)
    general=max(point,dp(cov,rows))
    par=None
    if all(m==0 for m,c in cov):
        par=point
        for j,(m,c) in enumerate(cov):
            for role in ['lower','upper']:
                par=max(par,dp(cov,rows,(j,role,None)))
                stats['parallel_one_role']+=1
            pts=set(y for r in rows if r[0]!=0 for y,h in ((r[2],r[4]),(r[3],r[5])) if h==j)
            for p in pts:
                par=max(par,dp(cov,rows,(j,'point',p)))
                stats['parallel_point_role']+=1
    return general,par


def cases(seed=451206):
    rng=Random(seed)
    # Explicit same-support degeneracies, shared opposite-role endpoint,
    # parallel lines, crossing at an interior point other than that endpoint.
    lines=[((x,0),(x,1)) for x in range(4)]
    yield lines,[((0,0),(1,0),4),((1,0),(3,2),5),((0,-1),(3,3),6),
                 ((1,-2),(1,2),2),((1,-3),(1,-1),9),((1,0),(1,0),-2)]
    yield lines,[((0,0),(1,1),2),((2,2),(3,3),8),((0,0),(3,3),5),
                 ((1,1),(2,2),3),((0,0),(1,1),-2)]
    # A noncover support has endpoints on multiple parallel cover lines.
    # A cover support has many intervals with different overlaps.
    for t in range(12):
        lines=[((x,0),(x,1)) for x in range(5)]
        s=[((i,i),(j,j),rng.randrange(-2,9)) for i,j in rng.sample(list(combinations(range(5),2)),8)]
        s += [((2,-4),(2,-1),5),((2,1),(2,5),4),((2,-1),(2,4),7)]
        yield lines,s
    for it in range(600):
        k=rng.randrange(1,6); parallel=it%3==0
        # some arbitrary lines share an origin; some duplicate directions
        lines=[]; pts=[]
        for j in range(k):
            a=(j,rng.randrange(-3,4)) if parallel else ((0,0) if it%7==0 else (rng.randrange(-3,4),rng.randrange(-3,4)))
            d=(0,1) if parallel else rng.choice([(0,1),(1,0),(1,1),(1,-1),(2,1),(1,2)])
            b=a[0]+d[0],a[1]+d[1]
            lines.append((a,b))
            pts += [(a[0]+t*d[0],a[1]+t*d[1]) for t in range(-3,4)]
        n=rng.randrange(1,13)
        s=[(rng.choice(pts),rng.choice(pts),rng.randrange(-4,10)) for _ in range(n)]
        yield lines,s


def main():
    count=pc=0
    for lines,segs in cases():
        want=brute(segs); got,par=solve(lines,segs)
        assert got==want,(lines,segs,got,want)
        if par is not None:
            assert par==want,(lines,segs,par,want); pc+=1
        count+=1
    print('PASS general',count,'parallel',pc)
    print(dict(sorted(stats.items())))

if __name__=='__main__': main()
