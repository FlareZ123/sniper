#!/usr/bin/env python3
"""Finite certificates and direct decision diagnostics for the cyclic-bond theorem.
Python 3 standard library only. All graph edges are explicit occurrences.
"""
from itertools import combinations
H_EDGES=((0,8),(0,9),(0,10),(1,2),(1,6),(1,11),(2,3),(2,4),
         (3,6),(3,10),(4,5),(4,9),(5,6),(5,7),(7,8),(7,11))
PORTS=(8,9,10,11)

def graph(n, edges):
    a=[0]*n
    for u,v in edges:
        assert u!=v
        a[u]|=1<<v; a[v]|=1<<u
    return a,tuple(edges)

def parts(a,s):
    while s:
        q=s&-s; seen=0
        while q:
            seen |= q; r=0
            while q:
                x=q&-q; q^=x; r |= a[x.bit_length()-1]
            q=r&s&~seen
        yield seen
        s ^= seen

def boundary(edges,s):
    return sum(((s>>u)^(s>>v))&1 for u,v in edges)

def masks(n,h):
    for ds in combinations(range(n),h): yield sum(1<<d for d in ds)

def cheap_cuts(n,edges,k):
    # Gray-code update of weighted edge boundary, fixing last vertex outside.
    w=[{} for _ in range(n)]
    for u,v in edges:
        w[u][v]=w[u].get(v,0)+1; w[v][u]=w[v].get(u,0)+1
    deg=[sum(x.values()) for x in w]; old=0; cut=0
    for i in range(1,1<<(n-1)):
        s=i^(i>>1); v=(s^old).bit_length()-1
        inside=sum(m for u,m in w[v].items() if old>>u&1)
        change=deg[v]-2*inside
        cut+=change if s>>v&1 else -change
        if cut<k: yield s,cut
        old=s

def certificate():
    a,e=graph(12,H_EDGES); full=(1<<12)-1
    assert sorted(x.bit_count() for x in a)==[2]*4+[3]*8
    assert all(a[p].bit_count()==2 for p in PORTS)
    cuts=list(cheap_cuts(12,e,4)); assert max(min(s.bit_count(),12-s.bit_count()) for s,_ in cuts)==4
    assert all(boundary(e,s)==c for s,c in cuts)
    dchecks=0; comps=set(); pm=sum(1<<v for v in PORTS)
    for h in range(4):
        for d in masks(12,h):
            good=[c for c in parts(a,full^d) if c.bit_count()>=5]
            assert good
            c=max(good,key=lambda x:(x.bit_count(),x))
            assert (c&pm).bit_count()>=4-h
            comps.add(c); dchecks+=1
    pairchecks=0
    for s,_ in cuts:
        assert not (any(c&s==c for c in comps) and any(c&s==0 for c in comps))
        pairchecks+=len(comps)
    e2=e+((12,13),(12,8),(12,9),(13,10),(13,11))
    c2=list(cheap_cuts(14,e2,4)); assert len(c2)==14
    assert all(min(s.bit_count(),14-s.bit_count())==1 and c==3 for s,c in c2)
    d=pm|1<<5; remaining=list(parts(a,full^d))
    assert sorted((c.bit_count(),boundary(e,c)) for c in remaining)==[(1,3),(1,3),(5,5)]
    print('gadget:',len(cuts),'local cheap cuts;',dchecks,'deletion sets;',len(comps),'distinct selected components;',pairchecks,'component/cut checks;',len(c2),'completion cheap cuts; nonsink profile PASS')

def directed(n,edges,exterior,k):
    """Direct all-cut/all-deletion exact decision; orientation CSP by propagation."""
    if exterior.bit_count()<k or n<k: return False,0,0
    a,e=graph(n,edges); full=(1<<n)-1
    cuts=[s for s,_ in cheap_cuts(n,e,k)]
    cmemo={}; domains=set(); nd=0
    for d in masks(n,k-1):
        nd+=1; choices=[]
        for c in parts(a,full^d):
            if not c&exterior: continue
            if c.bit_count()<k and boundary(e,c)<k: continue
            if c not in cmemo:
                p=q=0
                for i,s in enumerate(cuts):
                    if c&s==c:p|=1<<i
                    elif c&s==0:q|=1<<i
                cmemo[c]=(p,q)
            choices.append(cmemo[c])
        if not choices: return False,len(cuts),nd
        domains.add(tuple(sorted(set(choices))))
    memo=set()
    def dfs(p,q,ds):
        if (p,q) in memo:return False
        while True:
            rest=[]; best=None; old=(p,q)
            for opts in ds:
                if any(x&~p==0 and y&~q==0 for x,y in opts):continue
                opts=tuple((x,y) for x,y in opts if not(x&q or y&p))
                if not opts: return False
                if len(opts)==1:
                    x,y=opts[0]; p|=x; q|=y
                else:
                    rest.append(opts)
                    if best is None or len(opts)<len(best):best=opts
            if p&q: return False
            if not rest:return True
            ds=rest
            if old==(p,q):break
        for x,y in best:
            if dfs(p|x,q|y,ds):return True
        memo.add((p,q));return False
    return dfs(0,0,list(domains)),len(cuts),nd

def join(exterior,edges,anchors,gadget):
    if gadget=='H': b,be,ports=12,H_EDGES,PORTS
    elif gadget=='Q': b,be,ports=7,tuple(combinations(range(7),2)),(0,1,2,3)
    else: raise ValueError(gadget)
    n=exterior+b
    ee=tuple(edges)+tuple((u+exterior,v+exterior) for u,v in be)+tuple((a,p+exterior) for a,p in zip(anchors,ports))
    return n,ee,(1<<exterior)-1

def contexts():
    cases=[]
    for k in (5,6):
        for w in (k-4,k-3,k-1):
            edges=[(i,4) for i in range(4) for _ in range(w)]
            if k==6: edges += [(4,5)]*k
            cases.append((k,edges,(0,1,2,3),k,w>=k-3))
    cases += [(5,[(0,1)]*5+[(1,2)]*5+[(2,3)]*5+[(3,4)]*5,(0,0,1,3),5,None),
              (5,[(0,1)]*3+[(1,2)]*3+[(2,3)]*3+[(3,4)]*3,(0,0,1,3),5,None),
              (5,[(0,1)]*4+[(2,3)]*4+[(3,4)]*4,(0,1,2,4),5,None)]
    totalcuts=totald=0; yes=0
    for na,e,anchors,k,wanted in cases:
        results=[]
        for g in ('H','Q'):
            n,ee,ex=join(na,e,anchors,g)
            result,nc,nd=directed(n,ee,ex,k)
            results.append(result);totalcuts+=nc;totald+=nd
        assert results[0]==results[1],(na,e,anchors,k,results)
        if wanted is not None:assert results[0]==wanted,(k,e,results,wanted)
        yes+=results[0]
        print('context',na,k,anchors,'YES' if results[0] else 'NO')
    print('contexts:',len(cases),'exact comparisons;',yes,'YES;',len(cases)-yes,'NO;',totalcuts,'cheap cut occurrences;',totald,'deletion domains examined; PASS')

if __name__=='__main__':
    certificate(); contexts()
