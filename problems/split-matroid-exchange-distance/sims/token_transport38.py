#!/usr/bin/env python3
"""Open/closed one-use token transport, exact small graph diagnostics."""
from collections import Counter, defaultdict, deque
from itertools import product
from random import Random
from residual_euler38 import simple_cycles, connected, rank3, points, euler_order


def transport(edges, initial, final):
    n=len(edges); initial=set(initial); final=set(final)
    balance=Counter()
    for a,b in edges:
        assert a!=b; balance[a]+=1; balance[b]-=1
    V=set(balance)|initial|final
    assert all(balance[v]==int(v in initial)-int(v in final) for v in V)
    rem=set(range(n)); out=defaultdict(set)
    for e,(a,b) in enumerate(edges):out[a].add(e)
    paths=[]
    for s in sorted(initial-final):
        parent={s:None};queue=[s]; target=None
        for v in queue:
            if balance[v]<0:target=v;break
            for e in sorted(out[v]):
                w=edges[e][1]
                if w not in parent:parent[w]=e;queue.append(w)
        assert target is not None
        p=[];v=target
        while v!=s:
            e=parent[v];p.append(e);v=edges[e][0]
        p.reverse();paths.append(p)
        for e in p:rem.remove(e);out[edges[e][0]].remove(e)
        balance[s]-=1;balance[target]+=1
    assert not any(balance.values())
    r=sorted(rem); cycles=[[r[e] for e in c] for c in simple_cycles([edges[e] for e in r])]
    pieces=paths+cycles; vertices=[{x for e in p for x in edges[e]} for p in pieces]
    O=initial.copy(); result=[]; children=[[] for _ in pieces]
    roots=list(range(len(paths)));seen=set(roots)
    def grow(queue):
        for i in queue:
            for j in range(len(pieces)):
                if j not in seen and vertices[i]&vertices[j]:
                    seen.add(j);queue.append(j);children[i].append(j)
    grow(roots.copy())
    while len(seen)<len(pieces):
        i=next((i for i in range(len(pieces)) if i not in seen and vertices[i]&O and vertices[i]-O),None)
        if i is None: raise ValueError('monochromatic balanced component')
        roots.append(i);seen.add(i);grow([i])
    def visit(i):
        before=O.copy(); p=pieces[i]
        if i<len(paths):
            a,b=edges[p[0]][0],edges[p[-1]][1]
            assert a in O and b not in O
            expected=before-{a}|{b}
        else:
            assert vertices[i]&O and vertices[i]-O
            expected=before
        pending=set(children[i]);left=set(p)
        def process_children():
            for j in sorted(pending):
                if vertices[j]&O and vertices[j]-O:visit(j);pending.remove(j)
        process_children()
        while left:
            e=next(e for e in sorted(left) if edges[e][0] in O and edges[e][1] not in O)
            a,b=edges[e];O.remove(a);O.add(b);left.remove(e);result.append(e)
            process_children()
        assert not pending and O==expected
    for i in roots:visit(i)
    assert O==final and sorted(result)==list(range(n))
    return result


def exhaustive():
    E=[(a,b) for a in range(4) for b in range(4) if a!=b]
    graphs=checks=open_checks=0
    for mult in product(range(3),repeat=len(E)):
        bal=[0]*4
        for (a,b),m in zip(E,mult):bal[a]+=m;bal[b]-=m
        if max(map(abs,bal))>1:continue
        edges=[e for e,m in zip(E,mult) for _ in range(m)]
        if not connected(edges):continue
        V={x for e in edges for x in e};graphs+=1
        for bits in range(16):
            O={v for v in V if bits>>v&1}
            # Avoid duplicate masks for absent labels.
            if bits!=sum(1<<v for v in O):continue
            final={};ok=True
            for v in V:
                f=int(v in O)-bal[v]
                if f not in (0,1):ok=False;break
                final[v]=f
            if not ok:continue
            F={v for v in V if final[v]}
            if not O or O==V:continue
            order=transport(edges,O,F)
            for i in order:
                a,b=edges[i];assert a in O and b not in O;O.remove(a);O.add(b)
            assert O==F;checks+=1;open_checks+=any(bal)
    return graphs,checks,open_checks


def anchored_line_route(q,Q,edges,cores,first,z):
    P='P'; Q=set(Q); a,b=edges[first]; C=set(cores[first]);c=next(iter(C-{z}))
    X=[Q|{P}]+[set(C)|{a} for (a,b),C in zip(edges,cores)]
    Y=[Q|{P}]+[set(C)|{b} for (a,b),C in zip(edges,cores)]
    def valid(B):return len(B)==3 and (P in B or rank3(*B,q))
    assert all(map(valid,X)) and all(map(valid,Y))
    count=0
    def swap(i,j,a,b):
        nonlocal count
        assert a in X[i]-X[j] and b in X[j]-X[i] and i!=j
        X[i].remove(a);X[i].add(b);X[j].remove(b);X[j].add(a);count+=1
        assert valid(X[i]) and valid(X[j])
    swap(0,first+1,P,z)
    ids=[i for i in range(len(edges)) if i!=first]
    rev=[(edges[i][1],edges[i][0]) for i in ids]
    O={a,c};F={b,c}
    for j in transport(rev,O,F):
        i=ids[j];u,v=edges[i];swap(first+1,i+1,v,u)
    swap(first+1,0,P,z)
    assert count==len(edges)+1 and X==Y
    return c in {x for e in edges for x in e}


def literal_tests():
    rng=Random(3812);count=internal=0
    for q in (2,3,5,7):
        V=points(q)
        for _ in range(250):
            Q=rng.sample(V,2);pool=[v for v in V if not rank3(*Q,v,q)]
            edges=[];used=set()
            for j in range(rng.randint(1,8)):
                c=rng.sample(pool,rng.randint(2,len(pool)))
                if used and not set(c)&used:c[0]=rng.choice(sorted(used))
                used.update(c);edges+=list(zip(c,c[1:]+c[:1]))
            cores=[]
            for a,b in edges:
                while True:
                    C=rng.sample(V,2)
                    if rank3(*C,a,q) and rank3(*C,b,q):break
                cores.append(C)
            first=rng.randrange(len(edges));z=rng.choice([z for z in cores[first] if rank3(*Q,z,q)])
            internal+=anchored_line_route(q,Q,edges,cores,first,z);count+=1
    return count,internal

if __name__=='__main__':
    print('connected graphs / feasible occupancy pairs / open pairs:',exhaustive())
    print('anchored all-line literal routes / retained core in mover set:',literal_tests())
