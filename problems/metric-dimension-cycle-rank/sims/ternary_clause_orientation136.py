#!/usr/bin/env python3
"""Cutoff-free read-twice orientation and exact residual solver (A136).
Literal endpoint selections, all distances exact integers.
Imports the full endpoint DPLL comparator from the earlier CI source.
"""
import collections,itertools,random,json,argparse
from ternary_endpoint136 import distances,connected_without,solve,random_graph,check
def orient(t,rows,bfs,b,details=False):
    m=len(t);n=m+len(rows);adj=[set() for _ in range(n)]
    def edge(u,v):adj[u].add(v);adj[v].add(u)
    for i,p in enumerate(t):
        if i:edge(i,p)
    for j,S in enumerate(rows):
        for p in S:edge(p,m+j)
    if not all(connected_without(adj,x) for x in range(n)):return None
    D=[distances(adj,s) for s in range(n)];h=D[0];C=[[D[x][s]-h[x] for s in range(n)] for x in range(n)]
    desc=[{i} for i in range(m)]
    for i in range(m-1,0,-1):desc[t[i]]|=desc[i]
    touched=[{j for j,S in enumerate(rows) if set(S)&X} for X in desc]
    cot=[tuple(p for p in S if p!=bfs[j]) for j,S in enumerate(rows)]
    fixed={0,b}
    for j,S in enumerate(rows):
        if m+j==b:fixed.update(cot[j])
        elif len(S)==2:fixed.add(m+j)
    req=[]
    for x in range(m):
        for y in range(x):
            if h[x]!=h[y] or any(D[x][s]!=D[y][s] for s in fixed):continue
            U=desc[x]|desc[y]
            if U&fixed:continue
            shared=touched[x]&touched[y]
            tr=[j for j in shared if len(rows[j])==3]
            if not tr:continue
            lits={}
            for j in tr:
                I=set(cot[j])&U
                assert I and m+j!=b
                if len(I)==2:break
                lits[j]=next(iter(I))
            else:req.append((U,shared,lits,x,y))
    minimal=[]
    for a in sorted(req,key=lambda r:len(r[0])):
        if not any(o[0]<=a[0] for o in minimal):minimal.append(a)
    occ=collections.defaultdict(list)
    for i,(_,S,lits,x,y) in enumerate(minimal):
        for j,p in lits.items():occ[j].append((i,p))
    assert all(len(v)<=2 and len({p for i,p in v})==len(v) for v in occ.values())
    N=len(minimal);edges=[[] for _ in range(N)];free=[[] for _ in range(N)]
    for j,v in occ.items():
        if len(v)==1:free[v[0][0]].append(j)
        else:
            a,b0=v[0][0],v[1][0];edges[a].append((b0,j));edges[b0].append((a,j))
    # selected[j] is the chosen cotree-parent set; if size one, sink marked too.
    selected={};residual=[];drops=[]
    def fulfill(i,j):selected[j]={minimal[i][2][j]}
    seen=set()
    for a in range(N):
        if a in seen:continue
        comp={a};q=[a]
        for u in q:
            for v,j in edges[u]:
                if v not in comp:comp.add(v);q.append(v)
        seen|=comp
        js={j for u in comp for j in minimal[u][2]}
        # A maximum matching of clauses to variables realizes ordinary orientation.
        match={}
        def aug(i,vis):
            for j in minimal[i][2]:
                if j in vis:continue
                vis.add(j)
                if j not in match or aug(match[j],vis):
                    match[j]=i;return True
            return False
        for i in comp:aug(i,set())
        if len(match)==len(comp):
            for j,i in match.items():fulfill(i,j)
            for j in js-set(match):selected[j]={cot[j][0]}
            continue
        assert len(js)==len(comp)-1 and all(len(occ[j])==2 for j in js)
        safe=[j for j in js if any(len(minimal[i][1])>=2 for i,p in occ[j])]
        if not safe:
            assert len(comp)==2 and len(js)==1
            residual.append(next(iter(js)));continue
        z=min(safe);selected[z]=set(cot[z]);drops.append(z)
        done={i for i,p in occ[z]};q=list(done)
        for u in q:
            for v,j in edges[u]:
                if v not in done:done.add(v);q.append(v);fulfill(v,j)
        assert done==comp
        assert all(j in selected for j in js)
    marks=set(fixed)
    for j,S in enumerate(rows):
        if len(S)!=3 or m+j==b or j in residual:continue
        P=selected.get(j,{cot[j][0]})
        marks|=P
        if len(P)==1:marks.add(m+j)
    if residual:
        # Exact two Boolean literal endpoint variables per residual ternary sink.
        # Both-sink choice is harmless and dominated by an ordinary choice.
        E=[(p,m+j) for j in residual for p in cot[j]]
        clauses=[]
        for x in range(n):
            for y in range(x):
                if any(C[x][s]!=C[y][s] for s in marks):continue
                cl=[]
                for l,(p,z) in enumerate(E,1):
                    a=C[x][p]!=C[y][p];b0=C[x][z]!=C[y][z]
                    if a and b0:break
                    if a:cl.append(l)
                    if b0:cl.append(-l)
                else:clauses.append(cl)
        assignment=solve(clauses)
        if assignment is None:return ('residual_unsat',len(residual),len(drops),None)
        A=set(assignment)
        marks.update(z if -i in A else p for i,(p,z) in enumerate(E,1))
    # Maximize coverage independently in the literal cotree graph. No original mark lost.
    F=[set() for _ in range(n)]
    for j,ps in enumerate(cot):
        for p in ps:F[p].add(m+j);F[m+j].add(p)
    seen=set()
    for a in range(n):
        if a in seen:continue
        comp={a};q=[a]
        for u in q:
            for v in F[u]:
                if v not in comp:comp.add(v);q.append(v)
        seen|=comp
        ec=sum(len(F[u]) for u in comp)//2
        if ec>=len(comp):marks|=comp
        else:
            un=comp-marks
            omit=min(un,key=lambda u:(u<m,u)) if un else None
            if omit is not None:marks|=comp-{omit}
            else:assert comp&{0,b}
    # Budget and literal realizability per component, not merely cardinality.
    assert len(marks)<=sum(len(S)-1 for S in rows)+2
    assert len({tuple(C[x][s] for s in sorted(marks)) for x in range(n)})==n,dict(t=t,rows=rows,bfs=bfs,b=b,marks=sorted(marks),req=[(x,y,sorted(S),l) for _,S,l,x,y in minimal],drops=drops,residual=residual)
    return ('residual_solved' if residual else 'theorem',len(residual),len(drops),sorted(marks))
def main():
    a=argparse.ArgumentParser();a.add_argument('--trials',type=int,default=20000);a.add_argument('--seed',type=int,default=136584409);args=a.parse_args()
    # Explicit safe two-clause example: extra binary sink at shallower pair.
    t=[-1,0,0,0,0,1,1,2,3,3,9,10,4,4,12,13,14,15]
    rows=[(5,7,8),(6,7),(11,16,17)];bfs=[5,6,11]
    witness=orient(t,rows,bfs,4,True)
    print('SAFE_DROP_WITNESS',witness,flush=True)
    assert witness and witness[0]=='theorem' and witness[2]>=1
    rng=random.Random(args.seed);counts=collections.Counter();maxres=0;bad=None
    for k in range(args.trials):
        obj=random_graph(rng,rng.randint(4,32),rng.randint(1,23))
        if obj is None:continue
        t,rows,bfs=obj
        for b in sorted(set([rng.randrange(1,len(t)+len(rows)),rng.randrange(1,len(t)),len(t)+rng.randrange(len(rows))])):
            out=orient(t,rows,bfs,b)
            if out is None:break
            typ,nres,ndrop,M=out;counts[typ]+=1;counts['safe_drops']+=ndrop;maxres=max(maxres,nres)
            if typ=='residual_unsat':
                full=check(t,rows,bfs,b)
                if not full:
                    print('FULL_COUNTEREXAMPLE',json.dumps(dict(tree=t,sinks=rows,bfs=bfs,gate=b)),flush=True);raise SystemExit(2)
                if bad is None:
                    bad=dict(tree=t,sinks=rows,bfs=bfs,gate=b)
                    print('FIXED_ORIENTATION_RESIDUE',json.dumps(bad),flush=True)
        if k%2000==0:print('progress',k,dict(counts),flush=True)
    print('CUTOFF_FREE_REGRESSION',args.seed,args.trials,dict(counts),'maxres',maxres,'first_fixed_failure',json.dumps(bad),flush=True)
if __name__=='__main__':main()
