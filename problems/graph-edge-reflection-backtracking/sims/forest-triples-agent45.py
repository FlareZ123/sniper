#!/usr/bin/env python3
"""Exact replay of sparse incidence contractions and forest parity partitions.

Python 3 standard library only.  Run with no arguments for the fixed seeded tests.
Rows/columns are labelled, and all graph moves are checked against the source
admissibility rule (at least one adjacency for forward, at most one for backward).
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter, defaultdict
from random import Random


def cost(rows):
    ds=Counter(x for row in rows.values() for x in row)
    return sum((d+1)//2 for d in ds.values() if d>=2)


def supports(rows):
    S=defaultdict(set)
    for r,cols in rows.items():
        for c in cols:S[c].add(r)
    return {c:s for c,s in S.items() if len(s)>=2}


def choice(rows,tr):
    """Return missing two-subset (or None), cost drop, and compressed rows."""
    tr=frozenset(tr);patterns={frozenset(r for r in tr if c in rows[r])
                              for c in set().union(*(rows[r] for r in tr))}
    q=next((frozenset(p) for p in combinations(sorted(tr),2)
            if frozenset(p) not in patterns),None)
    if q is None:return None,0,None
    a=min(q);out={r:set(cols) for r,cols in rows.items() if r not in tr}
    out[a]=set.symmetric_difference(set.symmetric_difference(rows[min(tr)],
            rows[sorted(tr)[1]]),rows[max(tr)])
    return q,cost(rows)-cost(out),out


def contract_plan(rows):
    """The constructive sparsity proof. Returns final representative and records.
    A record stores target rows before contraction, triple, and missing pair.
    """
    rows={r:set(c) for r,c in rows.items()};records=[]
    assert len(rows)%2 and cost(rows)<=len(rows)-1
    def take(tr):
        nonlocal rows
        q,drop,out=choice(rows,tr)
        assert q is not None
        records.append((rows,tuple(sorted(tr)),q));rows=out
        return min(q),drop
    while len(rows)>1:
        p=len(rows);C=cost(rows);assert C<=p-1
        S=supports(rows);d=Counter(r for s in S.values() for r in s)
        u=next(r for r in rows if d[r]<=1)
        if C<p-1:
            if not S:take(tuple(sorted(rows)[:3]));continue
            pair=tuple(sorted(next(iter(S.values())))[:2]);tr=set(pair)|{u}
            if len(tr)<3:tr.add(next(r for r in rows if r not in tr))
            _,drop=take(tr);assert drop>=1;continue
        found=None
        for tr in combinations(sorted(rows),3):
            q,drop,_=choice(rows,tr)
            if q is not None and drop>=2:found=tr;break
        if found is not None:take(found);continue
        # Linear columns, no size 3, clique components.
        mult=Counter(tuple(pair) for s in S.values() for pair in combinations(sorted(s),2))
        assert all(m==1 for m in mult.values()) and all(len(s)!=3 for s in S.values())
        adj={r:set() for r in rows}
        for a,b in mult:adj[a].add(b);adj[b].add(a)
        comps=[];left=set(rows)
        while left:
            a=min(left);K={a}|adj[a];assert all(adj[r]==K-{r} for r in K)
            comps.append(K);left-=K
        K=next(K for K in comps if len(K)>=3 and
               not any(s==K for s in S.values()))
        H=next((H for H in comps if H!=K and len(H)>=2),None)
        cols=[s for s in S.values() if s<=K]
        if H is not None:
            D=cols[0];a,b=sorted(D)[:2];w=min(K-D);h,h2=sorted(H)[:2]
            t,x=take((a,b,h));_,y=take((t,w,h2));assert x+y>=4
        else:
            isolates=sorted(set(rows)-K)
            D=next((s for s in cols if len(s)>=4),None)
            if D is not None:
                w=min(K-D);t,x=take(tuple(sorted(D)[:3]));_,y=take((t,w,isolates[0]));assert x+y>=4
            else:
                assert len(isolates)>=len(K)-1
                k=sorted(K);t=k[0]
                for v,h in zip(k[1:],isolates):t,_=take((t,v,h))
                assert cost(rows)==0
    return next(iter(rows)),records


def toggle(E,u,v):
    e=tuple(sorted((u,v)));assert u!=v
    if e in E:E.remove(e)
    else:E.add(e)


def has(E,u,v):return tuple(sorted((u,v))) in E


def reflect(E,pair,sel):
    a,b=pair;sel=set(sel);assert not ({a,b}&sel)
    forward=has(E,a,b)
    for x in sel:
        k=has(E,a,x)+has(E,b,x)
        assert (k>=1 if forward else k<=1),(E,pair,sel,x)
    toggle(E,a,b)
    for x in sel:toggle(E,a,x);toggle(E,b,x)


def expand_triple(E,rows,tr,q,labels):
    """Build target independent triple from parity concentrated at min(q)."""
    a=min(q);P=frozenset(tr)-{a};Q=frozenset(q)
    first={a};second=set(tr)-Q
    for col in set().union(*(rows[r] for r in tr)):
        t={r for r in tr if col in rows[r]};initial={a} if len(t)%2 else set()
        d=t^initial
        ab=next((i,j) for i in (0,1) for j in (0,1)
                if (set(P) if i else set())^(set(Q) if j else set())==d)
        x=labels[col]
        assert all(has(E,r,x)==(r in initial) for r in tr)
        if ab[0]:first.add(x)
        if ab[1]:second.add(x)
    assert not has(E,*tuple(P));reflect(E,tuple(P),first)
    assert has(E,*tuple(Q));reflect(E,tuple(Q),second)
    assert not any(has(E,u,v) for u,v in combinations(tr,2))
    for col in set().union(*(rows[r] for r in tr)):
        for r in tr:assert has(E,r,labels[col])==(col in rows[r])


def even_crossing(E,parts):
    who={r:i for i,A in enumerate(parts) for r in A};d=Counter()
    for a,b in E:
        i,j=who[a],who[b]
        if i!=j:d[tuple(sorted((i,j)))]+=1
    return all(x%2==0 for x in d.values())


def forest_plan(E,parts):
    """Return exact move count for a supplied even-crossing forest partition."""
    E=set(E);parts=[set(A) for A in parts];assert even_crossing(E,parts)
    n=sum(map(len,parts));g=sum((len(A)-sum(u in A and v in A for u,v in E))%2 for A in parts)
    spent=0
    for A in parts:
        while (e:=next(((u,v) for u,v in E if u in A and v in A),None)) is not None:
            u,v=e;sel={b if a==u else a for a,b in E if u in (a,b)}-{v}
            reflect(E,e,sel);spent+=1;assert not any(u in e for e in E);A.remove(u)
    target=E.copy();assert even_crossing(target,parts)
    assert all(not any(u in A and v in A for u,v in E) for A in parts)
    order=[i for i,A in enumerate(parts) if len(A)==1 or len(A)%2==0]
    remaining=set(range(len(parts)))-set(order);plans={};centers={i:min(parts[i]) for i in order}
    def matrix(i,earlier,later):
        rows={r:set() for r in parts[i]}
        for r in rows:
            for j in earlier:
                rows[r].update(('v',x) for x in parts[j] if has(target,r,x))
            for j in later:
                if sum(has(target,r,x) for x in parts[j])%2:rows[r].add(('b',j))
        return rows
    while remaining:
        i=next((i for i in sorted(remaining) if cost(matrix(i,order,remaining-{i}))<=len(parts[i])-1),None)
        assert i is not None,(target,parts,order)
        rows=matrix(i,order,remaining-{i});centers[i],plans[i]=contract_plan(rows)
        order.append(i);remaining.remove(i)
    current=set()
    for step,i in enumerate(order):
        A=parts[i];rows=matrix(i,order[:step],order[step+1:]);a=centers[i]
        cols=set().union(*rows.values());labels={c:(c[1] if c[0]=='v' else centers[c[1]]) for c in cols}
        for col,x in labels.items():
            assert all(has(current,r,x)==(r==a and sum(col in row for row in rows.values())%2)
                       for r in A)
        if len(A)==1:continue
        if len(A)%2==0:
            b=min(A-{a});R=A-{a,b}
            for r in sorted(R):reflect(current,(a,r),{b}|{labels[c] for c in rows[r]});spent+=1
            reflect(current,(a,b),{labels[c] for c in rows[b]});spent+=1
            reflect(current,(a,b),R);spent+=1
        else:
            for old,tr,q in reversed(plans[i]):expand_triple(current,old,tr,q,labels);spent+=2
        for r in A:
            assert all(has(current,r,labels[c])==(c in rows[r]) for c in cols)
        assert not any(u in A and v in A for u,v in current)
    assert current==target,(current,target)
    assert spent==n-g,(spent,n,g)
    return spent


def partitions(n):
    a=[0]*n
    def rec(i,m):
        if i==n:
            yield [set(j for j in range(n) if a[j]==k) for k in range(m+1)];return
        for k in range(m+2):a[i]=k;yield from rec(i+1,max(m,k))
    yield from rec(1,0)


def random_forest(n,rng):
    E=set()
    for v in range(1,n):
        if rng.random()<.9:E.add((rng.randrange(v),v))
    return E


def random_even_partition(n,E,rng):
    parts=[{i} for i in range(n)]
    while len(parts)>1:
        who={r:i for i,A in enumerate(parts) for r in A};D=Counter()
        for u,v in E:
            a,b=who[u],who[v]
            if a!=b:D[tuple(sorted((a,b)))]+=1
        odd=[e for e,d in D.items() if d%2]
        if not odd:
            if rng.random()<.65:break
            i,j=sorted(rng.sample(range(len(parts)),2))
        else:
            if rng.random()<.25:i,j=sorted(rng.sample(range(len(parts)),2))
            else:i,j=rng.choice(odd)
        parts[i]|=parts.pop(j)
    return parts


def test():
    rng=Random(20261201);truth=0
    for q in map(frozenset,combinations(range(3),2)):
        for t in range(8):
            if {r for r in range(3) if t>>r&1}==q:continue
            rows={r:({0} if t>>r&1 else set()) for r in range(3)}
            E={(min(q),3)} if t.bit_count()%2 else set()
            expand_triple(E,rows,(0,1,2),q,{0:3});truth+=1
    matrices=0
    for p in (3,5):
        masks=[m for m in range(1<<p) if m.bit_count()>=2]
        for k in range(p):
            for cols in combinations_with_replacement(masks,k):
                if sum((m.bit_count()+1)//2 for m in cols)>p-1:continue
                rows={i:{j for j,m in enumerate(cols) if m>>i&1} for i in range(p)}
                contract_plan(rows);matrices+=1
    for p in range(7,26,2):
        for _ in range(300):
            C=0;rows={i:set() for i in range(p)};j=0
            while C<p-1:
                d=rng.randint(2,min(p,2*(p-1-C)));C+=(d+1)//2
                for i in rng.sample(range(p),d):rows[i].add(j)
                j+=1
            contract_plan(rows);matrices+=1
    for S,p in [([{0,1,2,3}]+[{i,4} for i in range(4)],7),
                ([set(e) for e in combinations(range(4),2)],7),
                ([set(e) for e in combinations(range(3),2)]+[{3,4}],5)]:
        contract_plan({i:{j for j,s in enumerate(S) if i in s} for i in range(p)});matrices+=1
    count=0
    for n in range(1,9):
        for _ in range(16):
            E=random_forest(n,rng)
            for P in partitions(n):
                if even_crossing(E,P):forest_plan(E,P);count+=1
    for _ in range(1500):
        n=rng.randrange(1,50);E=random_forest(n,rng);P=random_even_partition(n,E,rng)
        forest_plan(E,P);count+=1
    print('PASS triple truth rows',truth,'sparse matrices',matrices,'forest partitions',count)

if __name__=='__main__':test()
