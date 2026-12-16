#!/usr/bin/env python3
"""Cograph threshold/minimum-residual DP, checked by independent enumeration.

Full residual-mask witnesses simplify this small checker; the complexity proof
uses constant-size backpointers. No upward-stability algorithm is inferred.
"""
import itertools as it
import json
import random
INF=10**9
EMPTY=-1

def components(adj,verts,complement=False):
    remaining=set(verts);ans=[]
    while remaining:
        u=min(remaining);remaining.remove(u);todo=[u];part=[u]
        while todo:
            u=todo.pop()
            new=[v for v in remaining if bool(adj[u]>>v&1)!=complement]
            for v in new:
                remaining.remove(v);todo.append(v);part.append(v)
        ans.append(tuple(sorted(part)))
    return ans

def cotree(adj,verts=None):
    if verts is None:verts=tuple(range(len(adj)))
    if not verts:return None
    if len(verts)==1:return ("v",verts[0])
    for op,comp in (("u",False),("j",True)):
        parts=components(adj,verts,comp)
        if len(parts)>1:
            nodes=[cotree(adj,p) for p in parts]
            if any(x is False for x in nodes):return False
            out=nodes[0]
            for child in nodes[1:]:out=(op,out,child)
            return out
    return False

def join_value(a,da,pa,b,db,pb,t):
    aa=pa[min(a,t)];bb=pb[min(b,t)]
    if da<db:return aa if t<=db else min(aa,1+pa[min(a,db)])
    if db<da:return bb if t<=da else min(bb,1+pb[min(b,da)])
    return 0 if t<=da else min(aa,bb,2)

def solve(node):
    """Only feasible (r,delta) states are stored; each t has its own witness."""
    if node is None:return {(0,EMPTY):([0],[0])}
    if node[0]=="v":
        bit=1<<node[1]
        return {(0,EMPTY):([0],[0]),(1,0):([0,1],[bit,bit])}
    left=solve(node[1]);right=solve(node[2]);out={}
    for (a,da),(pa,wa) in left.items():
        for (b,db),(pb,wb) in right.items():
            r=a+b
            delta=db if not a else da if not b else (
                min(da+b,db+a) if node[0]=="u" else min(da,db))
            costs,ws=out.setdefault((r,delta),([INF]*(r+1),[None]*(r+1)))
            for t in range(r+1):
                if not a:value,witness=pb[t],wb[t]
                elif not b:value,witness=pa[t],wa[t]
                elif node[0]=="u":
                    ta=min(a,max(0,t-b));tb=min(b,max(0,t-a))
                    value,witness=pa[ta]+pb[tb],wa[ta]|wb[tb]
                elif da<db:
                    ta=min(a,t);choices=[(pa[ta],wa[ta]|wb[0])]
                    if t>db:
                        qa=min(a,db);choices.append((1+pa[qa],wa[qa]|wb[0]))
                    value,witness=min(choices)
                elif db<da:
                    tb=min(b,t);choices=[(pb[tb],wa[0]|wb[tb])]
                    if t>da:
                        qb=min(b,da);choices.append((1+pb[qb],wa[0]|wb[qb]))
                    value,witness=min(choices)
                elif t<=da:value,witness=0,wa[0]|wb[0]
                else:
                    value,witness=min((pa[min(a,t)],wa[min(a,t)]|wb[0]),
                        (pb[min(b,t)],wa[0]|wb[min(b,t)]),(2,wa[0]|wb[0]))
                if value<costs[t]:costs[t],ws[t]=value,witness
    return out

def exact_profile(adj,mask):
    """Independent oracle: enumerate every possible selected set."""
    r=mask.bit_count()
    if not r:return EMPTY,[0],1
    vs=[v for v in range(len(adj)) if mask>>v&1]
    b={v:r-1-(adj[v]&mask).bit_count() for v in vs}
    targets=[sum(1<<v for v in vs if b[v]<t) for t in range(r+1)]
    cover={u:(1<<u)|sum(1<<v for v in vs
            if (adj[u]>>v&1) and b[u]<=b[v]) for u in vs}
    best=[INF]*(r+1);sel=mask;checked=0
    while True:
        checked+=1;covered=0
        for u in vs:
            if sel>>u&1:covered|=cover[u]
        size=sel.bit_count()
        for t,target in enumerate(targets):
            if target&~covered==0:best[t]=min(best[t],size)
        if not sel:break
        sel=(sel-1)&mask
    return min(b.values()),best,checked

def check_graph(adj,node,counts):
    n=len(adj);dp=solve(node);oracle={};profiles={}
    for mask in range(1<<n):
        delta,profile,checked=exact_profile(adj,mask)
        r=mask.bit_count();profiles[mask]=(delta,profile)
        state=oracle.setdefault((r,delta),[INF]*(r+1))
        for t,value in enumerate(profile):state[t]=min(state[t],value)
        counts["induced_residuals"]+=1;counts["selected_sets_examined"]+=checked
    assert set(dp)==set(oracle)
    for key,(costs,ws) in dp.items():
        assert costs==oracle[key],(n,key,costs,oracle[key])
        r,delta=key
        for t,w in enumerate(ws):
            wd,wp=profiles[w]
            assert w.bit_count()==r and wd==delta and wp[t]==costs[t]
            counts["state_thresholds_and_witnesses"]+=1
    gamma=profiles[(1<<n)-1][1][-1]
    minima=[min(p[r] for (size,d),(p,w) in dp.items() if size==r)
            for r in range(n+1)]
    exact=[min(p[r] for mask,(d,p) in profiles.items() if mask.bit_count()==r)
           for r in range(n+1)]
    assert minima==exact
    down=min((n-r for r in range(n+1) if minima[r]<gamma),default=None)
    brute=min((n-m.bit_count() for m,(d,p) in profiles.items() if p[-1]<gamma),
              default=None)
    assert down==brute
    counts["graphs_checked"]+=1;counts["downward_stability_checks"]+=1

def from_tree(node,n):
    adj=[0]*n
    def add(v):
        if v[0]=="v":return [v[1]]
        a,b=add(v[1]),add(v[2])
        if v[0]=="j":
            for x in a:
                for y in b:adj[x]|=1<<y;adj[y]|=1<<x
        return a+b
    add(node);return adj

def random_tree(vs,rng):
    if len(vs)==1:return ("v",vs[0])
    k=rng.randrange(1,len(vs))
    return rng.choice(("u","j")),random_tree(vs[:k],rng),random_tree(vs[k:],rng)

def main():
    counts=dict.fromkeys(("graphs_checked","induced_residuals",
        "selected_sets_examined","state_thresholds_and_witnesses",
        "downward_stability_checks"),0)
    labeled={}
    for n in range(6):
        total=0;edges=list(it.combinations(range(n),2))
        for code in range(1<<len(edges)):
            adj=[0]*n
            for bit,(u,v) in enumerate(edges):
                if code>>bit&1:adj[u]|=1<<v;adj[v]|=1<<u
            node=cotree(adj)
            if node is False:continue
            check_graph(adj,node,counts);total+=1
        labeled[n]=total
    rng=random.Random(717);supplemental={}
    for n in (6,7,8):
        seen=set()
        while len(seen)<24:
            vs=list(range(n));rng.shuffle(vs)
            node=random_tree(vs,rng);adj=from_tree(node,n);key=tuple(adj)
            if key in seen:continue
            seen.add(key);check_graph(adj,node,counts)
        supplemental[n]=len(seen)
    return {"status":"all exact checks passed",
        "all_labeled_cographs_by_order":labeled,
        "supplemental_cographs_by_order":supplemental,
        "supplemental_random_seed":717,"counts":counts,
        "oracle":"Independent exhaustive selected-set coverage for every induced residual.",
        "witness_validation":"Every finite state/threshold witness checked against its exact residual profile.",
        "scope":"Unweighted minimum-profile/downward algorithm only. Weighted and full-profile XP extensions are analytic theorems, not implemented by this checker."}

if __name__=="__main__":
    print(json.dumps(main(),indent=2,sort_keys=True))

