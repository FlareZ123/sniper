#!/usr/bin/env python3
"""Exact endpoint feasibility for pure rooted trees with binary/ternary sinks.
No external dependencies. The full endpoint CNF is necessary and sufficient.
The restricted CNF forces all sinks marked; a failure is NOT a counterexample
to full endpoint rounding. Positive assignments are checked directly.
"""
import random,itertools,collections,json,argparse
def distances(adj,s):
    d=[-1]*len(adj);d[s]=0;q=collections.deque([s])
    while q:
        u=q.popleft()
        for v in adj[u]:
            if d[v]<0:d[v]=d[u]+1;q.append(v)
    return d
def connected_without(adj,x):
    s=next(i for i in range(len(adj)) if i!=x)
    seen={x,s};q=[s]
    for u in q:
        for v in adj[u]:
            if v not in seen:seen.add(v);q.append(v)
    return len(seen)==len(adj)
def solve(clauses,chosen=()):
    clauses=[frozenset(c) for c in clauses]
    if any(not c for c in clauses):return None
    if not clauses:return chosen
    units=[next(iter(c)) for c in clauses if len(c)==1]
    if units:
        ss=set(units)
        if any(-x in ss for x in ss):return None
        return solve([c-{-x for x in ss} for c in clauses if not c&ss],chosen+tuple(ss))
    freq=collections.Counter(x for c in clauses for x in c)
    pure=[x for x in freq if -x not in freq]
    if pure:
        ss=set(pure)
        return solve([c for c in clauses if not c&ss],chosen+tuple(ss))
    x=max(min(clauses,key=len),key=lambda u:freq[u]+freq[-u])
    for y in (x,-x):
        v=solve([c-{-y} for c in clauses if y not in c],chosen+(y,))
        if v is not None:return v
    return None
def check(t,rows,bfs,b,force_sinks=False,require_pure=False):
    m=len(t);n=m+len(rows);adj=[set() for _ in range(n)]
    def edge(u,v):adj[u].add(v);adj[v].add(u)
    for i,p in enumerate(t):
        if i:edge(i,p)
    E=[]
    for j,S in enumerate(rows):
        z=m+j
        for p in S:
            edge(p,z)
            if p!=bfs[j]:E.append((p,z))
    if not all(connected_without(adj,x) for x in range(n)):return None
    D=[distances(adj,s) for s in range(n)];h=D[0];code=[[D[v][s]-h[v] for s in range(n)] for v in range(n)]
    C=[]
    for x in range(n):
        for y in range(x):
            if code[x][b]!=code[y][b]:continue
            c=[]
            for j,(p,z) in enumerate(E,1):
                u=code[x][p]!=code[y][p];v=code[x][z]!=code[y][z]
                if u and v:break
                if u:c.append(j)
                if v:c.append(-j)
            else:C.append(c)
    if force_sinks:
        for j in range(len(rows)):
            if m+j!=b:C.append([-i for i,(p,z) in enumerate(E,1) if z==m+j])
    if require_pure and b>=m:C.append(list(range(1,len(E)+1)))
    a=solve(C)
    if a is None:return False
    A=set(a);M={0,b}
    for i,(p,z) in enumerate(E,1):M.add(z if -i in A else p)
    assert len(M)<=len(E)+2
    assert len({tuple(code[v][s] for s in sorted(M)) for v in range(n)})==n
    if force_sinks:assert set(range(m,n))<=M
    return True
def random_graph(rng,m,ns):
    t=[-1]+[rng.randrange(i) for i in range(1,m)];h=[0]*m
    for v in range(1,m):h[v]=h[t[v]]+1
    layers=collections.defaultdict(list)
    for v in range(1,m):layers[h[v]].append(v)
    valid=[L for L in layers.values() if len(L)>=2]
    if not valid:return None
    leaves=set(range(1,m))-set(t[1:])
    if any(len(layers[h[v]])<2 for v in leaves):return None
    rows=[]
    for v in sorted(leaves):
        if any(v in S for S in rows):continue
        L=layers[h[v]];k=3 if len(L)>=3 and rng.randrange(3) else 2
        rows.append(tuple(sorted([v]+rng.sample([w for w in L if w!=v],k-1))))
    while len(rows)<ns:
        L=rng.choice(valid);k=3 if len(L)>=3 and rng.randrange(3) else 2
        rows.append(tuple(sorted(rng.sample(L,k))))
    if not any(len(S)==3 for S in rows):return None
    return t,rows,[rng.choice(S) for S in rows]
def main():
    a=argparse.ArgumentParser();a.add_argument('--trials',type=int,default=20000);a.add_argument('--seed',type=int,default=1365844);args=a.parse_args()
    rng=random.Random(args.seed);counts=collections.Counter();first=None
    for k in range(args.trials):
        # Mix shallow and genuinely branching trees; single-sink and mixed-height cases.
        m=rng.randint(4,28);ns=rng.randint(1,min(22,m+3))
        if k%4==0:
            t=[-1]+[0]*rng.randint(2,min(m-1,8))
            while len(t)<m:t.append(rng.randrange(1,len(t)))
            # Fall back to the independently generated tree if the leaf depths do not pair.
        obj=random_graph(rng,m,ns)
        if obj is None:continue
        t,rows,bfs=obj
        for b in sorted(set([rng.randrange(1,len(t)+len(rows)),rng.randrange(1,len(t)),len(t)+rng.randrange(len(rows))])):
            full=check(t,rows,bfs,b)
            if full is None:break
            counts['full']+=1
            if not full:
                print('FULL_COUNTEREXAMPLE',json.dumps(dict(tree=t,sinks=rows,bfs=bfs,gate=b)),flush=True);raise SystemExit(2)
            restrict=check(t,rows,bfs,b,True,True)
            if not restrict:
                counts['all_sinks_fail']+=1
                if first is None:
                    first=dict(tree=t,sinks=rows,bfs=bfs,gate=b)
                    print('ALL_SINKS_ONLY_OBSTRUCTION',json.dumps(first),flush=True)
            else:counts['all_sinks_ok']+=1
        if k%2000==0:print('progress',k,dict(counts),flush=True)
    print('EXACT_ENDPOINT_REGRESSION',args.seed,args.trials,dict(counts),'first',json.dumps(first),flush=True)
if __name__=='__main__':main()
