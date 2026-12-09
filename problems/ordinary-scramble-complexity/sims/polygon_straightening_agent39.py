#!/usr/bin/env python3
"""Independent exact regression for two-list straightening of near-minimum cuts.
Standard library; no optimization solver or randomized correctness assumptions.
"""
from itertools import product, combinations, permutations
from random import Random
from collections import defaultdict


def union(xs):
    z = 0
    for x in xs:
        z |= x
    return z


def cycle3(a,b,c,full):
    return bool((full ^ (a|b|c)) and (a&b&~c) and (b&c&~a) and (c&a&~b))


def cycle4(a,b,c,d,full):
    return bool((full ^ (a|b|c|d)) and a&b and b&c and c&d and d&a and not (a&c or b&d))


def grid_test():
    # a, b, P_1,P_2,Q_1,Q_2, inner vertex v.
    a,b,v = 1,2,64
    full = 127
    coords = list(product(range(3), repeat=2))
    masks = { (i,j): a | sum(1<<p for p in range(2,2+i)) | sum(1<<q for q in range(4,4+j)) for i,j in coords}
    monotone=bad=three= four=0
    for pattern in product((-1,0,1), repeat=9):
        cells={c:f for c,f in zip(coords,pattern) if f>=0}
        pos=[c for c in cells if cells[c]]; neg=[c for c in cells if not cells[c]]
        if any(p[0]<=n[0] and p[1]<=n[1] for p in pos for n in neg): continue
        monotone += 1
        if not pos or not neg: continue
        if max(neg)<min(pos) or max((j,i) for i,j in neg)<min((j,i) for i,j in pos): continue
        bad+=1
        X=max(neg,key=lambda c:c[0]); Y=max(neg,key=lambda c:c[1])
        P=min(pos,key=lambda c:c[0]); Q=min(pos,key=lambda c:c[1])
        I,J=X[0],Y[1]
        assert I>P[0] and J>Q[1]
        def shore(c): return masks[c]|(v if cells[c] else 0)
        z=next((z for z in pos if z[0]<I and z[1]<J),None)
        if z is not None:
            assert cycle3(shore(X),shore(Y),full^shore(z),full), (cells,X,Y,z,shore(X),shore(Y),full^shore(z))
            three+=1; continue
        z=next((z for z in neg if z[0]>P[0] and z[1]>Q[1]),None)
        if z is not None:
            assert cycle3(full^shore(P),full^shore(Q),shore(z),full)
            three+=1; continue
        assert cycle4(shore(X),shore(Y),full^shore(Q),full^shore(P),full)
        four+=1
    assert bad==three+four and three>0 and four>0
    return monotone,bad,three,four


def cross(a,b,full):
    return bool(a&b and a&~b and b&~a and full&~(a|b))


def parts(splits,full):
    rem=set(splits)
    while rem:
        s=rem.pop(); comp=[s]
        for a in comp:
            nxt={b for b in rem if cross(a,b,full)}
            comp.extend(sorted(nxt)); rem-=nxt
        yield comp


def graph_cut_family(n,edges,p=None):
    full=(1<<n)-1
    costs=[]
    for s in range(2,full+1,2): # root bit zero, nonempty shore
        c=sum(w for u,v,w in edges if bool(s&(1<<u))!=bool(s&(1<<v)))
        costs.append((c,s))
    lam=min(c for c,s in costs)
    if lam==0: return lam,[]
    if p is None: p=(6*lam-1)//5
    assert 5*p<6*lam
    return lam,[s for c,s in costs if c<=p]


def chordless_hole(shores):
    # An induced cycle >=4 iff one vertex x has two nonadjacent neighbors
    # connected by a path after deleting x and all its other neighbors.
    N=[{j for j,t in enumerate(shores) if j!=i and s&t} for i,s in enumerate(shores)]
    universe=set(range(len(shores)))
    for i,ns in enumerate(N):
        for a,b in combinations(ns,2):
            if b in N[a]: continue
            rem=universe-({i}|(ns-{a,b})); seen={a}; todo=[a]
            for x in todo:
                for y in N[x]&rem-seen:
                    if y==b: return True
                    seen.add(y); todo.append(y)
    return False


def interval(s,order):
    xs=[bool(s&(1<<v)) for v in order]
    return 0<sum(xs)<len(order) and sum(x!=y for x,y in zip(xs,xs[1:]+xs[:1]))==2


def outside_and_order(comp,n,full,supplied=None):
    # Work on atom representatives; actual cuts represented as bitsets on V.
    atom=defaultdict(list)
    for v in range(n): atom[tuple(bool(s&(1<<v)) for s in comp)].append(v)
    reps=[vs[0] for vs in atom.values()]
    sym=comp+[full^s for s in comp]
    O=[v for v in reps if not chordless_hole([s for s in sym if not (s>>v)&1])]
    assert len(O)>=4
    if supplied is not None:
        order=[v for v in supplied if v in O]
        assert len(order)==len(O) and all(interval(s,order) for s in comp)
    else:
        order=next((list((O[0],)+tail) for tail in permutations(O[1:]) if all(interval(s,(O[0],)+tail) for s in comp)),None)
        assert order is not None
    return reps,O,order


def split_lists(comp,n,full,order,a,b):
    # Return two actual-vertex lists in a->b direction; anchor vertices shared.
    i,j=order.index(a),order.index(b)
    rr=order[i:]+order[:i]
    j=rr.index(b)
    pp=rr[1:j]; qq=list(reversed(rr[j+1:]))
    cells=[]
    for s in comp:
        if bool(s>>a&1)==bool(s>>b&1): continue
        x=s if s>>a&1 else full^s
        p=sum(x>>v&1 for v in pp); q=sum(x>>v&1 for v in qq)
        assert all(bool(x>>v&1)==(k<p) for k,v in enumerate(pp))
        assert all(bool(x>>v&1)==(k<q) for k,v in enumerate(qq))
        cells.append((p,q,x))
    assert len({(i,j) for i,j,x in cells})==len(cells)
    if not cells: return [a]+[v for v in range(n) if v not in (a,b)]+[b],[a,b],cells
    for i,j,x in cells:
        for k,l,y in cells:
            if i<=k and j<=l: assert x&~y==0
    A=sorted(cells); B=sorted(cells,key=lambda t:(t[1],t[0]))
    lists=[[],[]]
    for v in range(n):
        if v in (a,b): continue
        for L,out in zip((A,B),lists):
            bits=[x>>v&1 for i,j,x in L]
            if bits==sorted(bits):
                out.append((bits.index(1) if 1 in bits else len(bits),v)); break
        else: raise AssertionError(('not one-list',comp,order,a,b,v))
    P=[a]+[v for t,v in sorted(lists[0])]+[b]; Q=[a]+[v for t,v in sorted(lists[1])]+[b]
    for _,_,x in cells:
        for L in (P,Q):
            bits=[x>>v&1 for v in L]
            assert bits==sorted(bits,reverse=True)
    return P,Q,cells


def capacity_window(P,Q,cells,edges,full,r):
    # Check every split cell's true prefix representation and window formula.
    A=set(P[1:-1]); B=set(Q[1:-1]); d=r-1
    cross_edges=[(u,v,w) if u in A else (v,u,w) for u,v,w in edges if (u in A and v in B) or (v in A and u in B)]
    vals=[]
    for _,_,x in cells:
        i=sum(x>>v&1 for v in P)-1; j=sum(x>>v&1 for v in Q)-1
        alpha=sum(w for u,v,w in cross_edges if x>>u&1); beta=sum(w for u,v,w in cross_edges if x>>v&1)
        cp=sum(w for u,v,w in edges if u in P and v in P and {u,v}!={P[0],P[-1]} and bool(x>>u&1)!=bool(x>>v&1))
        cq=sum(w for u,v,w in edges if u in Q and v in Q and {u,v}!={Q[0],Q[-1]} and bool(x>>u&1)!=bool(x>>v&1))
        assert cp<=d and cq<=d and abs(alpha-beta)<=d
        vals.append((i,j,alpha,beta,cp,cq,x))
    for i0,j0,t,b0,_,_,_ in vals:
        # A true monotone orientation with single minimal positive cell (i0,j0).
        pos=[a for a in vals if a[0]>=i0 and a[1]>=j0]
        assert min(a[2] for a in pos)==t
        for i,j,alpha,beta,cp,cq,x in vals:
            if alpha>t+2*d: assert i>=i0 and j>=j0
            if t<=alpha<=t+2*d: assert t-d<=beta<=t+3*d
    return len(vals)


def graph_checks():
    rng=Random(390154)
    total=components=inside=anchors=cells=windows=0
    # All simple connected graphs on 2..5 vertices, plus random small weighted graphs.
    graphs=[]
    for n in range(2,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            graphs.append((n,[(u,v,1) for i,(u,v) in enumerate(pairs) if mask>>i&1],None))
    for n in range(4,9):
        for z in range(30):
            graphs.append((n,[(u,v,rng.randrange(1,11)) for u,v in combinations(range(n),2) if rng.random()<0.5],None))
    # Weighted wheels: center is inside. m odd so cycle weight (m-1)/2;
    # cheap 2-rim-vertex shores form an m-cycle avoiding the center.
    for m in (7,9,11,13,15):
        edges=[(u,(u+1)%m,(m-1)//2) for u in range(m)]+[(u,m,1) for u in range(m)]
        graphs.append((m+1,edges,list(range(m+1))))
    for n,edges,given in graphs:
        lam,splits=graph_cut_family(n,edges)
        if lam<=0: continue
        total+=1; full=(1<<n)-1; r=(6*lam-1)//5+1
        for comp in parts(splits,full):
            if len(comp)<2: continue
            components+=1
            reps,O,order=outside_and_order(comp,n,full,given)
            inside+=len(reps)-len(O)
            omask=sum(1<<v for v in O)
            traces={min(s&omask,(full^s)&omask) for s in comp}
            assert len(traces)==len(comp)
            for s,t in combinations(comp,2): assert cross(s,t,full)==cross(s&omask,t&omask,omask)
            for a,b in combinations(order,2):
                P,Q,C=split_lists(comp,n,full,order,a,b)
                anchors+=1; cells+=len(C); windows+=capacity_window(P,Q,C,edges,full,r)
    assert inside>0
    return total,components,inside,anchors,cells,windows


if __name__=='__main__':
    print('grid monotone/bad/three_cycle/four_cycle:',*grid_test())
    print('graphs/components/inside_atoms/anchors/split_cells/window_checks:',*graph_checks())
