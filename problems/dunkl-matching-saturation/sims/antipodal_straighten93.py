#!/usr/bin/env python3
"""Constructive integral proof for every proper degree of an antipodal lift.

For finite validation, enumerate all complete-graph r-matchings for r<k in
all rooted gauge representatives up to --max-k. Compare exact coefficients.
"""
from collections import Counter, defaultdict
from functools import lru_cache
import argparse
import networkx as nx
from switched_multipartite93 import matching_generator
from multipartite_prism93 import canonical, coefficients


def graph_from_rooted(g):
    k=len(g)+1
    return tuple(tuple(int(i>0 and j>0 and g.has_edge(i-1,j-1)) for j in range(k)) for i in range(k))


def adjacencies(sig):
    k=len(sig)
    return tuple((1<<(a^1))|sum(1<<(2*j+((a&1)^sig[a//2][j])) for j in range(k) if j!=a//2) for a in range(2*k))


def verify(sig):
    k=len(sig)
    adj=adjacencies(sig)
    good=lambda e: bool(adj[e[0]] & (1<<e[1]))
    branch=Counter()

    @lru_cache(maxsize=None)
    def straighten(active, M):
        if all(map(good,M)):
            branch['base']+=1
            return ((M,1),)
        for e in M:
            if e[0]//2==e[1]//2:
                branch['vertical']+=1
                R=tuple(f for f in M if f!=e)
                active2=tuple(i for i in active if i!=e[0]//2)
                return tuple((canonical(N+(e,))[0],c) for N,c in straighten(active2,R))
        # Project onto the pair indices. Parallel edges represent a 2-cycle.
        inc=defaultdict(list)
        for e in M:
            for a,b in (e,e[::-1]):inc[a//2].append((a,b,e))
        unseen=set(active);cyc=None
        while unseen:
            root=min(unseen);todo=[root];comp={root};unseen.remove(root)
            for i in todo:
                for a,b,e in inc[i]:
                    j=b//2
                    if j not in comp:comp.add(j);todo.append(j);unseen.remove(j)
            if all(len(inc[i])==2 for i in comp):cyc=comp;break
        if cyc is not None:
            branch['cycle']+=1
            e=next(e for e in M if e[0]//2 in cyc);a,b=e
            used={v for f in M for v in f}
            w=next(v for i in active if i not in cyc for v in (2*i,2*i+1) if v not in used)
            R=tuple(f for f in M if f!=e)
            alternatives=[(R+((a,w),),1),(R+((b,w),),-1)]
        else:
            # Every component is a path. Choose target endpoint labels
            # deterministically by the projected path, not current labels.
            target={};seen=set()
            for start in sorted(i for i in active if len(inc[i])==1):
                if start in seen:continue
                current=start;previous=None;outbit=0
                while True:
                    seen.add(current)
                    nexts=[(a,b,e) for a,b,e in inc[current] if b//2!=previous]
                    if not nexts:break
                    assert len(nexts)==1
                    a,b,e=nexts[0];j=b//2
                    inbit=outbit^sig[current][j]
                    target[current,j]=2*current+outbit
                    target[j,current]=2*j+inbit
                    previous,current=current,j;outbit=inbit^1
            assert all(len(inc[i])==0 or i in seen for i in active)
            i=next(i for i in active if any(a!=target[i,b//2] for a,b,e in inc[i]))
            if len(inc[i])==1:
                branch['single_flip']+=1
                a,b,e=inc[i][0];R=tuple(f for f in M if f!=e)
                sign=1 if (a,b)==e else -1
                # [a,b]=[mate(a),b]+[a,mate(a)].
                alternatives=[(R+((a^1,b),),sign),(R+((a,a^1),),sign)]
            else:
                branch['double_flip']+=1
                (a,b,e),(aa,c,f)=inc[i];assert aa==a^1
                R=tuple(g for g in M if g!=e and g!=f)
                sign=(1 if (a,b)==e else -1)*(1 if (aa,c)==f else -1)
                # [a,b][aa,c]=[a,aa][b,c]+[a,c][aa,b].
                alternatives=[(R+((a,c),(aa,b)),sign),(R+((a,aa),(b,c)),sign)]
        result=Counter()
        for E,s in alternatives:
            N,t=canonical(E)
            for Q,c in straighten(active,N):result[Q]+=s*t*c
        return tuple(sorted((Q,c) for Q,c in result.items() if c))

    count=0;maxlen=0;maxcoef=0
    for r in range(1,k):
        for M in matching_generator(list(range(2*k)),r,lambda a,b:True):
            count+=1
            expr=straighten(tuple(range(k)),M)
            got=Counter()
            for Q,c in expr:
                assert len(Q)==r and all(map(good,Q))
                assert len({v for e in Q for v in e})==2*r
                for mon,v in coefficients(Q).items():got[mon]+=c*v
            assert {mon:v for mon,v in got.items() if v}==coefficients(M),(sig,M,expr)
            maxlen=max(maxlen,len(expr));maxcoef=max(maxcoef,max(map(lambda q:abs(q[1]),expr),default=0))
    coefficients.cache_clear()
    return count,maxlen,maxcoef,branch


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-k',type=int,default=5)
    args=ap.parse_args();total=cases=ml=mc=0;branches=Counter()
    for k in range(1,args.max_k+1):
        n=cnt=0
        for g in nx.graph_atlas_g():
            if len(g)!=k-1:continue
            c,l,m,b=verify(graph_from_rooted(g));n+=1;cnt+=c;ml=max(ml,l);mc=max(mc,m);branches.update(b)
        total+=cnt;cases+=n
        print(k,n,cnt,flush=True)
    print('PASS',cases,'rooted gauge reps',total,'exact identities; max terms',ml,'max coefficient',mc,'branches',dict(branches))

if __name__=='__main__':main()
