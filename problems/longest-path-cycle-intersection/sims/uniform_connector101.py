#!/usr/bin/env python3
"""Exact uniform connector-component exclusion. Standard library only.
No numerical LP verdict, track-weight cutoff, or circumference cutoff.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction
from itertools import permutations, combinations, product
from math import lcm, factorial
import sys

def ed(a,b):return tuple(sorted((a,b)))
def edges(p):return frozenset(ed(a,b) for a,b in zip(p,p[1:]+p[:1]))
def orbits(n):
    seen=set()
    for p in permutations(range(1,n)):
        if p[0]>p[-1]:continue
        q=(0,)+p
        if q in seen:continue
        orb=set()
        for s,t,rev in product((-1,1),range(n),(False,True)):
            x=tuple((s*v+t)%n for v in (q[::-1] if rev else q))
            i=x.index(0);x=x[i:]+x[:i]
            if x[1]<x[-1]:orb.add(x)
        assert q in orb
        seen.update(orb);yield min(orb)
    assert len(seen)==factorial(n-1)//2

def components(m,E):
    adj=[[] for _ in range(m)]
    for i,j in E:adj[i].append(j);adj[j].append(i)
    seen=set();out=[]
    for i in range(m):
        if i in seen:continue
        c={i};todo=[i]
        for j in todo:
            for k in adj[j]:
                if k not in c:c.add(k);todo.append(k)
        seen.update(c);out.append(tuple(sorted(c)))
    return out

def paths_cycles(n,es):
    adj=[[] for _ in range(n)]
    for i,(a,b) in enumerate(es):adj[a].append((b,1<<i));adj[b].append((a,1<<i))
    near=defaultdict(set);hp=defaultdict(set);cy=set()
    for start in range(n):
        def dfs(v,seen,m):
            sz=seen.bit_count()
            if start<v and sz>=n-2:near[start,v].add(m)
            if start<v and sz==n:hp[start,v].add(m)
            if sz>=3:
                for w,b in adj[v]:
                    if w==start:cy.add(m|b)
            if sz==n:return
            for w,b in adj[v]:
                if not seen>>w&1:dfs(w,seen|1<<w,m|b)
        dfs(start,1<<start,0)
    return near,hp,cy

def partition_masks(rm,bm,dm,hm):
    singles=(rm|bm)^dm
    if not singles:return [()]
    toggles=sorted(set(h^rm for h in hm));T=set(toggles)
    def visit(left,blocks,partial):
        if not left:
            yield tuple(blocks);return
        bit=left&-left
        for d in toggles:
            if not d&bit or d&~left:continue
            ps=[x^d for x in partial]
            if all(x in T for x in ps):
                yield from visit(left^d,blocks+[d],partial+ps)
    return sorted(visit(singles,[],[0]),key=lambda p:(-len(p),p))

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(n,a):return tuple(n*x for x in a)

def signatures(m,hm,unknown):
    """Integer-scaled exact rational nullspace of maximum-tour equalities
    for deviations x_i=w_i-1, with x_i=0 outside unknown."""
    u=tuple(sorted(unknown));k=len(u);r=hm[0]
    mat=[[Fraction((h>>j&1)-(r>>j&1)) for j in u] for h in hm[1:]]
    i=0;piv=[]
    for j in range(k):
        t=next((t for t in range(i,len(mat)) if mat[t][j]),None)
        if t is None:continue
        mat[i],mat[t]=mat[t],mat[i]
        q=mat[i][j];mat[i]=[x/q for x in mat[i]]
        for t in range(len(mat)):
            if t==i:continue
            q=mat[t][j];mat[t]=[x-q*y for x,y in zip(mat[t],mat[i])]
        piv.append(j);i+=1
        if i==len(mat):break
    free=[j for j in range(k) if j not in piv]
    s=[[Fraction(0)]*len(free) for j in range(m)]
    for h,j in enumerate(free):s[u[j]][h]=1
    for row,j in zip(mat,piv):s[u[j]]=[-row[f] for f in free]
    for h in range(len(free)):
        d=lcm(*(x[h].denominator for x in s))
        for x in s:x[h]=int(x[h]*d)
    sig=tuple(tuple(int(y) for y in x) for x in s)
    for h in hm:
        assert all(sum(((h>>j&1)-(r>>j&1))*sig[j][i] for j in range(m))==0
                   for i in range(len(free)))
    return sig

def setup(q):
    n=len(q);r=edges(tuple(range(n)));b=edges(q);es=tuple(sorted(r|b))
    idx={e:i for i,e in enumerate(es)};m=len(es)
    def mask(E):return sum(1<<idx[g] for g in E)
    rm,bm,dm=mask(r),mask(b),mask(r&b)
    near,hp,cy=paths_cycles(n,es)
    hc={h for h in cy if h.bit_count()==n}
    hm=sorted(h for h in hc if h&dm==dm and (((rm|bm)^h)|dm) in hc)
    assert rm in hm and bm in hm
    @lru_cache(None)
    def vec(x):return sum(1<<(2*i) for i in range(m) if x>>i&1)
    vv={vec(h) for h in hm};targets={x+y for x in vv for y in vv}
    allowed=[]
    for i,j in combinations(range(m),2):
        e,f=es[i],es[j];forb=((1<<i)|(1<<j))&~dm
        tgt={t-vec(1<<i)-vec(1<<j) for t in targets}
        ok=False
        for a,b0 in (f,f[::-1]):
            if e[0]==a or e[1]==b0:continue
            P=[x for x in hp[ed(e[0],a)] if not x&forb]
            Q={vec(x) for x in hp[ed(e[1],b0)] if not x&forb}
            if any(t-vec(x) in Q for x in P for t in tgt):ok=True;break
        if not ok:allowed.append((i,j))
    return es,r,b,rm,bm,dm,hm,near,cy,allowed

def solve(q,return_residual=False):
    es,r,b,rm,bm,dm,hm,near,cy,allowed=setup(q)
    n=len(q);m=len(es);fullmask=(1<<m)-1
    parts=partition_masks(rm,bm,dm,hm);stats=Counter();residual=set()
    def viable(C):
        return (len(C)>=2 and any(es[i] in r-b for i in C)
                and any(es[i] in b-r for i in C)
                and all(any(h>>i&1 for i in C) for h in hm))
    initial=[c for c in components(m,allowed) if viable(c)]
    def induced(C,E):
        ss=set(C)
        return [tuple(i for i in c if i in ss) for c in components(m,E) if ss.intersection(c)]
    def every(items):
        # For discovery, collect every residual branch instead of short circuit.
        return all(list(items)) if return_residual else all(items)
    @lru_cache(None)
    def process(C,F):
        stats['nodes']+=1
        if not viable(C):stats['nonviable']+=1;return True
        if F not in C and dm>>F&1:stats['Fdoubleoutside']+=1;return True
        cm=sum(1<<i for i in C)
        if any(k&cm==cm and k.bit_count()==n for k in cy):
            stats['heavyham']+=1;return True
        s=signatures(m,hm,set(C)|{F});z=(0,)*len(s[0]);vals={0:z}
        def val(mask):
            if mask not in vals:
                bit=mask&-mask;i=bit.bit_length()-1
                vals[mask]=add(s[i],val(mask^bit))
            return vals[mask]
        rv=val(rm);assert rv==val(bm)
        if rv==z:stats['cycleflat']+=1;return True
        for k in cy:
            kv=val(k)
            if kv==mul(2,rv):stats['twocycle']+=1;return True
            if kv==mul(3,rv):stats['threecycle']+=1;return True
        forced={i for i in C if s[i]==z and i!=F}
        if forced:
            stats['unit']+=len(forced)
            C2=tuple(i for i in C if i not in forced)
            E=[(i,j) for i,j in allowed if i in C2 and j in C2]
            return every(process(c,F) for c in induced(C2,E))
        @lru_cache(None)
        def pathvals(a,b,forb):
            if a==b:return {z:0}
            out={}
            for p in near[ed(a,b)]:
                if p&forb:continue
                v=val(p);out[v]=max(p.bit_count(),out.get(v,-1))
            return out
        def maxsum(P,Q,target):
            if len(P)>len(Q):P,Q=Q,P
            return max((l+Q.get(sub(target,v),-100) for v,l in P.items()),default=-100)
        # Site-inclusive singleton torso; count literal positive coordinates.
        for v in range(n):
            cap=0
            for i in C:
                if dm>>i&1:continue
                e=es[i];forb=(1<<i)&~dm
                P,Q=(pathvals(a,v,forb) for a in e)
                if maxsum(P,Q,sub(mul(2,rv),s[i]))>=2*n-2:continue
                h=[max(0,n-P.get(rv,-100)-1),max(0,n-Q.get(rv,-100)-1)]
                cap+=sum(h) if i==F else min(h)
                if cap>=2:break
            if cap<=1:stats['sitecut']+=1;return True
        @lru_cache(None)
        def forbidden_pair(i,j,forb):
            e,f=es[i],es[j];target=sub(mul(2,rv),add(s[i],s[j]))
            for a,b0 in (f,f[::-1]):
                if maxsum(pathvals(e[0],a,forb),pathvals(e[1],b0,forb),target)>=2*n-3:return True
            P=[[pathvals(a,b0,forb) for b0 in f] for a in e]
            if i!=F and j!=F:
                if any(p.get(rv,-100)>=n-2 for row in P for p in row):return True
            elif i==F:
                if all(any(p.get(rv,-100)>=n-2 for p in row) for row in P):return True
            else:
                if all(any(P[a][b0].get(rv,-100)>=n-2 for a in range(2)) for b0 in range(2)):return True
            bo=[maxsum(P[a][0],P[a][1],sub(mul(2,rv),s[j]))>=2*n-4 for a in range(2)]
            if i==F:
                if all(bo[a] or any(p.get(rv,-100)>=n-2 for p in P[a]) for a in range(2)):return True
            elif any(bo):return True
            bo=[maxsum(P[0][b0],P[1][b0],sub(mul(2,rv),s[i]))>=2*n-4 for b0 in range(2)]
            if j==F:
                return all(bo[b0] or any(P[a][b0].get(rv,-100)>=n-2 for a in range(2)) for b0 in range(2))
            return any(bo)
        # Minimal opposite-side connector with an avoiding mask.
        for blocks in parts:
            good=True
            for block in blocks:
                ar=block&rm;ab=block&bm
                for i,j in product([i for i in C if ar>>i&1],[j for j in C if ab>>j&1]):
                    if set(es[i])&set(es[j]):continue
                    for bits in product((0,1),repeat=len(blocks)-1):
                        other=dm;bi=iter(bits)
                        for B0 in blocks:
                            if B0!=block:other|=B0&(rm if next(bi)==0 else bm)
                        av=(other|block)&~((1<<i)|(1<<j))
                        if not forbidden_pair(i,j,fullmask^av):good=False;break
                    if not good:break
                if not good:break
            if good:stats['masked']+=1;return True
        subgraph=[];forbidden=0
        for i,j in allowed:
            if i not in C or j not in C:continue
            if forbidden_pair(i,j,((1<<i)|(1<<j))&~dm):forbidden+=1
            else:subgraph.append((i,j))
        stats['newforbidden']+=forbidden
        sing=tuple(i for i in C if not dm>>i&1);doubles=tuple(i for i in C if dm>>i&1)
        E=[(i,j) for i,j in subgraph if i in sing and j in sing]
        sc=induced(sing,E)
        if len(sc)>1:
            stats['chaincuts']+=1
            return every(process(tuple(sorted(x+doubles)),F) for x in sc)
        cc=induced(C,subgraph)
        if len(cc)==1:
            stats['remaining']+=1;residual.add((F,C));return False
        return every(process(c,F) for c in cc)
    out={}
    for F in sorted(es.index(e) for e in r):
        out[es[F]]=every(process(C,F) for C in initial)
    if return_residual:return out,stats,sorted(residual)
    return out,stats

def main(n):
    counts=Counter();stats=Counter()
    for q in orbits(n):
        out,s=solve(q);stats.update(s);counts[sum(out.values())]+=1
    total=sum(counts.values());placements=sum(k*v for k,v in counts.items())
    print('n',n,'orbits',total,'excluded types',counts[n],'excluded placements',placements,'of',n*total)
    print('distribution',sorted(counts.items()))
    print('branch statistics',sorted(stats.items()))
    if n==9:assert total==1219 and counts[9]==1058 and placements==9903
    print('PASS: exact connector-component census (unclosed branches remain unclaimed)')
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 9)
