#!/usr/bin/env python3
"""Exact order/girth-independent relaxed certificate for cubic edge reconstruction.
All computations use integer counts, not graph sampling or optimization tolerances.
"""
from itertools import combinations, combinations_with_replacement, product
from collections import defaultdict, Counter
import argparse
P=tuple(combinations(range(4),2)); GOOD=range(3)
def edge(c,q,r): return c,min(q,r),max(q,r)

def setup(M):
    V=tuple(v for v in combinations_with_replacement(range(M+1),3) if v[1]+v[2]<=M)
    vb={v:1<<i for i,v in enumerate(V)}
    hv=defaultdict(int)
    for v in V:
        for q in v: hv[sum(v)-q,q]|=vb[v]
    E=tuple(sorted({edge(c,q,r) for c,q in hv for d,r in hv if c==d}))
    eb={e:1<<i for i,e in enumerate(E)}
    return V,vb,hv,E,eb

def local_models(M,V,vb,eb):
    """All 4-branch cycle multigraphs, preindexed by differences of good degrees.
    Good-neighbor splits and fourth-neighbor splits are necessary independently.
    """
    out=defaultdict(list); retained=0
    for a in product(range(M+1),repeat=6):
        m=[[0]*4 for _ in range(4)]
        for (i,j),n in zip(P,a): m[i][j]=m[j][i]=n
        vm=0
        for i in GOOD:
            v=tuple(sorted(m[j][k] for j,k in P if i not in (j,k)))
            if v not in vb: break
            vm|=vb[v]
        else:
            retained+=1
            deg=list(map(sum,m))
            # At good j, split each m_jk between the two H-edges at j other than jz.
            # All retained-good-neighbor wedge triples must use the SAME split.
            good=[]
            for j in GOOD:
                js=[k for k in range(4) if j!=k]
                by=defaultdict(set)
                for r in range(M+1):
                    em=0
                    for i in GOOD:
                        if i==j:continue
                        k,l=[w for w in range(4) if w not in (i,j)]
                        e=edge(deg[j]-m[i][j],r,m[k][l])
                        if e not in eb: break
                        em|=eb[e]
                    else:
                        for x in product(*(range(m[j][k]+1) for k in js)):
                            vmask=0
                            for i in GOOD:
                                if i==j:continue
                                s=sum(x[l] for l,k in enumerate(js) if k!=i)
                                t=deg[j]-m[i][j]-s
                                v=tuple(sorted((r,s,t)))
                                if v not in vb:break
                                vmask|=vb[v]
                            else: by[r].add((vmask,em))
                good.append(by)
            if not all(good):continue
            # Fourth neighbor j=3: cycles through z are old cycles, so a common split
            # works in ALL THREE completions. Residual r_i may vary by completion.
            fourth=set()
            for x in product(*(range(m[3][k]+1) for k in GOOD)):
                per=[]
                for i in GOOD:
                    k,l=[w for w in GOOD if w!=i]
                    s=sum(x[j] for j in GOOD if j!=i)
                    t=deg[3]-m[i][3]-s
                    opts=[]
                    for r in range(M+1):
                        v=tuple(sorted((r,s,t)))
                        e=edge(s+t,r,m[k][l])
                        if v in vb and e in eb:opts.append((vb[v],eb[e]))
                    if not opts:break
                    per.append(tuple(sorted(set(opts))))
                else: fourth.add(tuple(per))
            if not fourth:continue
            out[deg[1]-deg[0],deg[2]-deg[0]].append((tuple(deg[:3]),vm,good,fourth))
    print('M',M,'V/E',len(V),len(eb),'retained F',retained,'local models',sum(map(len,out.values())),flush=True)
    return out

def supports(M,V,vb,hv,E,eb):
    for vm in range(1,1<<len(V)):
        vs=tuple(v for v in V if vb[v]&vm)
        if max(v[1]+v[2] for v in vs)!=M:continue
        half={(sum(v)-q,q) for v in vs for q in v}
        by=defaultdict(set)
        for c,r in half:by[c].add(r)
        for q in set.intersection(*by.values()):
            # Every (c,r), r != q, forces (c,q,r); (c,q,q) is optional only
            # when at least one different residual of count c occurs.
            forced=[];optional=[]
            for c,rs in by.items():
                if rs=={q}: forced.append(edge(c,q,q))
                else:
                    forced.extend(edge(c,q,r) for r in rs if r!=q)
                    optional.append(edge(c,q,q))
            for mask in range(1<<len(optional)):
                es=tuple(sorted(forced+[e for j,e in enumerate(optional) if mask>>j&1]))
                if q!=min(set.intersection(*(set(e[1:]) for e in es))):continue
                em=sum(eb[e] for e in es)
                lower=dict.fromkeys(es,1)
                compat={h:tuple(e for e in es if e[0]==h[0] and h[1] in e[1:]) for h in half}
                for v in vs:
                    cnt=Counter(compat[sum(v)-r,r][0] for r in v if len(compat[sum(v)-r,r])==1)
                    for e,n in cnt.items():lower[e]=max(lower[e],n)
                yield vm,em,vs,es,lower

def possible(s,vm,em,models):
    cs=[e[0] for e in s]
    for q in set.intersection(*(set(e[1:]) for e in s)):
        rs=[e[1]+e[2]-q for e in s]
        for deg,zmask,good,fourth in models.get((cs[1]-cs[0],cs[2]-cs[0]),()):
            if zmask&vm!=zmask:continue
            # Equality of degree differences exactly encodes a common integer Delta.
            if any(not any(v&vm==v and e&em==e for v,e in by.get(r,())) for r,by in zip(rs,good)):continue
            if not any(all(any(v&vm==v and e&em==e for v,e in opts) for opts in per) for per in fourth):continue
            return True
    return False

def run(M,limit=20):
    V,vb,hv,E,eb=setup(M);models=local_models(M,V,vb,eb)
    counts=Counter();fail=0
    for vm,em,vs,es,lower in supports(M,V,vb,hv,E,eb):
        # Every distinct type is physically available; repeated types use a certified
        # lower multiplicity from a present local vertex with forced incident signatures.
        for s in sorted(combinations_with_replacement(es,3),key=lambda s:(3-len(set(s)),s)):
            if any(n>lower[e] for e,n in Counter(s).items()):continue
            if not possible(s,vm,em,models):counts[len(set(s))]+=1;break
        else:
            fail+=1
            if fail<=limit:print('UNCOVERED',vs,es,lower,flush=True)
    print('M',M,'covered',sum(counts.values()),dict(sorted(counts.items())),'uncovered',fail,flush=True)
    return fail

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('M',type=int,nargs='*',default=[1,2,3]);p.add_argument('--limit',type=int,default=10);a=p.parse_args()
    raise SystemExit(int(any(run(M,a.limit) for M in a.M)))
