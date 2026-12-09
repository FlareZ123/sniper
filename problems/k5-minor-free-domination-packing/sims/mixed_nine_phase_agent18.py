#!/usr/bin/env python3
"""Exact regression for mixed_nine_phase_agent18.md; all arithmetic rational.
Requires Python 3, NetworkX and the companion nine_block_agent18.py.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
import random
import networkx as nx
from nine_block_agent18 import make_host, add_center

SEED = 18116319
rng = random.Random(SEED)


def d(r):
    return max(0, 3*r-4)


def check(g, x0, blocks0, cycles0):
    assert nx.check_planarity(g)[0]
    for a,b in list(g.edges):
        g.remove_edge(a,b)
        assert not nx.has_path(g,a,b) or nx.shortest_path_length(g,a,b)>=7
        g.add_edge(a,b)
    allconf = {a: set(nx.single_source_shortest_path_length(g,a,cutoff=2))-{a}
               for a in x0}
    x = set(x0)
    blocks = list(blocks0)
    cycles = [blocks0[i] for i in cycles0]
    peeled = []
    def ext():
        return {j:set(g[j]) & x for j in g if j not in x0
                and len(set(g[j]) & x)>=2}
    while True:
        ports = defaultdict(list)
        for j,ns in ext().items():
            for w in ns:
                ports[w].append(j)
        free = next(((bl,w) for bl in blocks if len(bl)==3
                     for w in bl if not ports[w]), None)
        if free is None:
            break
        bl,w = free
        peeled.append(w)
        x.difference_update(bl)
        blocks.remove(bl)
    m0 = len(x0)//3
    assert len(x)==3*(m0-len(peeled))
    assert all(not (set(peeled)-{a}) & allconf[a] for a in peeled)
    assert all(not x & allconf[a] for a in peeled)
    stats = Counter(models=1, peeled=len(peeled))
    if not x:
        assert len(peeled)==m0
        stats['fully peeled models']+=1
        return stats
    m=len(x)//3
    assert m>=2
    centers=ext()
    pos={w:(i,k) for i,bl in enumerate(blocks) for k,w in enumerate(bl)}
    cyc={blocks.index(bl) for bl in cycles}
    F={i for i,bl in enumerate(blocks) if len(bl)==3 and
       all(len(ports[w])==1 for w in bl)}
    C={i for i,bl in enumerate(blocks) if len(bl)==3 and i not in F}
    U=len(blocks); u=len(F); v=len(C); s=u+v
    stats.update({'flexible triples':u,'complex triples':v})
    badlocal=Counter(); cross=[]; diff=0
    for j,ns in centers.items():
        units={pos[w][0] for w in ns}
        if len(units)>=2:
            cross.append(j)
        else:
            assert len(ns)==2
            i=next(iter(units))
            assert i not in F|C
            if len({pos[w][1]%3 for w in ns})==1:
                badlocal[i]+=1
            else:
                diff+=1
    eta=sum(z==2 for z in badlocal.values())
    ell=sum(z==1 for z in badlocal.values())
    assert max(badlocal.values(),default=0)<=2
    stats['double local bad blocks']+=eta
    unitids=sorted(set(range(U))-F)
    def chosen(i,phase):
        return {w for k,w in enumerate(blocks[i])
                if k%3==(2-phase if badlocal[i]==2 and k>=6 else phase)}
    selections={i:[chosen(i,a) for a in range(3)] for i in unitids}
    ABC={j:(sum(pos[w][0] in F for w in ns),
            sum(pos[w][0] in C for w in ns),
            sum(pos[w][0] not in F|C for w in ns)) for j,ns in centers.items()}
    hitunits={j:{i for i in unitids if any(ns & part for part in selections[i])}
              for j,ns in centers.items()}
    p={}
    for j,ns in centers.items():
        p[j]=Q(1)
        for i in hitunits[j]:
            p[j]*=Q(sum(not (ns & part) for part in selections[i]),3)
    wgt={j:min(Q(1,3),Q(1,a)) if a else Q(0) for j,(a,b,k) in ABC.items()}
    h={j:Q(a,6)+Q(b,12)-Q(d(a+b)+d(a),36) for j,(a,b,k) in ABC.items()}
    saving={j:Q(5,9)-(1-ABC[j][0]*wgt[j])*p[j] for j in cross}
    pure={j for j,(a,b,k) in ABC.items() if (a,b,k)==(1,1,0)}
    mixed={j for j,(a,b,k) in ABC.items() if a==1 and b==0 and p[j]>Q(4,9)}
    bad=pure|mixed
    sigma={j:saving[j]-h[j] for j in cross if j not in bad}
    assert all(a>=0 for a in sigma.values())
    for j in pure:
        assert h[j]-saving[j]==Q(1,12) and p[j]==Q(2,3)
    for j in mixed:
        assert h[j]-saving[j]==Q(1,18) and p[j]==Q(2,3) and len(hitunits[j])==1
    FP={i:{ports[w][0]:w for w in blocks[i]} for i in F}
    assert all(len(FP[i])==3 for i in F)
    TP={i:len(set(FP[i])&pure) for i in F}
    TM={i:len(set(FP[i])&mixed) for i in F}
    L={i for i in F if TM[i]>=2}
    stats.update({'pure bad ports':len(pure),'mixed bad ports':len(mixed),
                  'set-aside triples':len(L),'triple mixed bad ports':sum(TM[i]==3 for i in F)})
    DS=sum(d(a+b) for a,b,k in ABC.values()); DF=sum(d(a) for a,b,k in ABC.values())
    surplus=sum(6*TM[i]+3*TP[i]-6 for i in L)
    assert DS+DF<=6*s+6*u-surplus
    for i in L:
        assert Q(6*TM[i]+3*TP[i]-6,36)>=Q(TM[i],18)+Q(TP[i],12)
    assert sum(h.values())>=Q(s,6)+Q(surplus,36)
    for i in F-L:
        t=TP[i]+TM[i]
        if t==0 or t==3:
            continue
        bads=set(FP[i])&bad
        fixed=next(iter(hitunits[next(iter(bads&mixed))])) if bads&mixed else None
        for j in set(FP[i])-bad:
            a=ABC[j][0]
            correlated=fixed in hitunits[j]
            wp=min(Q(1,3-t),Q(1,a))
            K=(wgt[j] if correlated else wgt[j]-Q(1,3**t)*wp)*p[j]
            assert K-sigma[j]/a <= (Q(1,6) if t==1 else Q(5,18))
            stats['correlated nonbad port checks']+=correlated
    gx=g.subgraph(x)
    c=sum(gx.subgraph(comp).number_of_edges()==len(comp)-1
          for comp in nx.connected_components(gx))
    B=sum(pos[a][0]!=pos[b][0] for a,b in gx.edges)
    assert B==U-c-len(cyc)
    D=sum(3*len(ns)-4 for ns in centers.values())
    assert D<=len(x)+3*c-8
    b9=sum(len(bl)==9 for bl in blocks)
    expected_lower=Q(m,2)+Q(b9,18)+Q(4*len(cyc),9)+Q(8,9)
    mconf=[(a,b) for a,b in combinations(sorted(x),2)
           if nx.has_path(gx,a,b) and nx.shortest_path_length(gx,a,b)<=2]
    baseline=sum(ABC[j][0]*wgt[j]*p[j] for j in centers)
    fsum=defaultdict(Q); weight=Q(0); packs=0; raw=Q(0); cases=0
    blocked_count=Counter()
    for phases in product(range(3),repeat=len(unitids)):
        selected=set().union(*(selections[i][a] for i,a in zip(unitids,phases)))
        available={j for j,ns in centers.items() if not (ns&selected)}
        frac={}
        for i in F:
            t=TP[i]+TM[i]
            avail=set(FP[i])&available
            bads=set(FP[i])&bad
            if i not in L and t and bads&avail:
                frac[i]={next(iter(bads&avail)):Q(1)}
            elif i not in L and t:
                blocked_count[i]+=1
                frac[i]={j:min(Q(1,3-t),Q(1,ABC[j][0])) for j in avail} if t<3 else {}
            else:
                frac[i]={j:wgt[j] for j in avail}
            assert sum(frac[i].values())<=1
            fsum[i]+=sum(frac[i].values())
        cw=defaultdict(Q)
        for f in frac.values():
            for j,z in f.items():
                cw[j]+=z
        assert all(z<=1 for z in cw.values())
        fw=sum(cw.values()); weight+=fw
        bg=nx.Graph(); left={('f',i) for i in F}; bg.add_nodes_from(left)
        bg.add_edges_from((('f',i),j) for i in F for j in FP[i] if j in available)
        match=nx.algorithms.bipartite.maximum_matching(bg,top_nodes=left) if left else {}
        flexpack={FP[i][match[('f',i)]] for i in F if ('f',i) in match}
        assert len(flexpack)>=fw
        deleted=set(); mloss=eloss=0
        for a,b in mconf:
            if a in selected and b in selected:
                deleted.add(b); mloss+=1
        for j,ns in centers.items():
            hit=sorted(ns & selected)
            deleted.update(hit[1:]); eloss+=max(0,len(hit)-1)
        packed=selected-deleted|flexpack|set(peeled)
        assert all(not ((packed-{a}) & allconf[a]) for a in packed)
        raw+=len(selected)-mloss-eloss+fw
        packs+=len(packed)-len(peeled)
        cases+=1
    I=weight/cases-baseline
    for i in F-L:
        t=TP[i]+TM[i]
        if t:
            assert Q(blocked_count[i],cases)<=Q(1,3**t)
            I_f=fsum[i]/cases-sum(wgt[j]*p[j] for j in FP[i])
            allocated=sum(sigma[j]/ABC[j][0] for j in FP[i] if j not in bad)
            assert I_f+allocated>=Q(TP[i],12)+Q(TM[i],18)
    assert sum(saving.values())+I>=Q(s,6)
    rawbound=Q(m)-Q(B,3)-Q(D,9)+sum(saving.values())+I+Q(-ell+eta+2*diff,9)
    assert rawbound>=expected_lower
    assert raw/cases>=rawbound and Q(packs,cases)>=expected_lower
    stats['phase assignments']+=cases
    return stats


def explicit(spec, centers):
    g,x,blocks,cyc=make_host(spec)
    for ns in centers:
        assert add_center(g,ns), (spec,ns)
    return g,x,blocks,cyc


def main():
    tests=[
        explicit([([3],False),([9],False)], [[0,3],[1,6],[2,9]]),
        explicit([([3],False),([6],False),([3],False),([9],False)],
                 [[0,3],[1,6],[2,9],[9,12],[10,15],[11,18]]),
        explicit([([3],False),([9],False),([3],False),([3],False),([9],False),([9],False)],
                 [[0,3],[1,6,12],[2,9,15],[13,18],[14,21],[16,27],[17,30]]),
        explicit([([3],False),([3],False),([3],False),([9],False),([9],False),([9],False)],
                 [[0,3],[1,6],[2,9],[3,18],[4,21],[5,24],[6,27],[7,30],[8,33]]),
        explicit([([3],False),([9],False),([9],True)],
                 [[3,9],[5,11],[0,4],[1,12],[2,15]]),
        explicit([([3],False),([6,6],True)], [[0,3],[1,6],[2,9]]),
    ]
    for _ in range(75):
        spec=[([3],False) for _ in range(rng.randint(1,3))]
        spec += [([rng.choice([6,9])],False) for _ in range(rng.randint(1,3))]
        if rng.randrange(4)==0:
            spec[-1]=([9],True)
        if rng.randrange(5)==0:
            spec[-1]=([6,6],False)
        g,x,blocks,cyc=make_host(spec)
        small=[w for bl in blocks if len(bl)==3 for w in bl]
        large=sorted(x-set(small))
        # Fill ports before adding arbitrary further planar high-rank stars.
        for w in small:
            candidates=large[:]; rng.shuffle(candidates)
            if all(j in x for j in g[w]):
                for z in candidates:
                    if add_center(g,[w,z]):
                        break
        for _ in range(22):
            rank=rng.randint(2,min(len(x),8))
            add_center(g,rng.sample(sorted(x),rank))
        tests.append((g,x,blocks,cyc))
    total=Counter()
    for t in tests:
        total.update(check(*t))
    print('seed',SEED,dict(sorted(total.items())),'PASS')

if __name__=='__main__':
    main()
