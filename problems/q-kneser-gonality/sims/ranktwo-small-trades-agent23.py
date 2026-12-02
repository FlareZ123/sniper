#!/usr/bin/env python3
"""Exact normalized census of size-(q+2) two-spread trades, q=3,4.
All lines are sets of projective points; projective cover is exact.
"""
from itertools import product,combinations

def census(q):
    p=2 if q==4 else q
    mul=[[0]*q for _ in range(q)]
    for a,b in product(range(q),repeat=2):
        if q==4:
            z=0
            for i in range(2):
                if b>>i&1:z^=a<<i
            if z&4:z^=7
        else:z=a*b%q
        mul[a][b]=z
    def unpack(x):return [(x//q**i)%q for i in range(4)]
    def pack(v):return sum(x*q**i for i,x in enumerate(v))
    def add(x,y):return x^y if q==4 else pack([(a+b)%p for a,b in zip(unpack(x),unpack(y))])
    def sm(c,x):return pack([mul[c][a] for a in unpack(x)])
    def rep(v):return min(sm(c,v) for c in range(1,q))
    def line(x,y):return frozenset(rep(z) for a,b in product(range(q),repeat=2) if (z:=add(sm(a,x),sm(b,y))))
    pts=sorted({rep(x) for x in range(1,q**4)})
    lines=sorted({line(x,y) for x,y in combinations(pts,2)},key=lambda V:tuple(sorted(V)))
    assert len(lines)==(q*q+1)*(q*q+q+1) and all(len(L)==q+1 for L in lines)
    # X0 horizontal, X1 vertical, X2 diagonal; common Y normalizes
    # to q-1 sublines e1,e2,(e1+e2 if q=4) by PGL(2,q) on directions.
    Xbase=[line(1,q),line(q*q,q**3),line(1+q*q,q+q**3)]
    Ybase=[line(u,u*q*q) for u in ([1,q] if q==3 else [1,q,1+q])]
    assert all(len(x&y)==1 for x in Xbase for y in Ybase)
    opts=[]
    for i in range(q-1):
        arr=[V for V in lines if all(not V&X for X in Xbase) and all(bool(V&Y)==(j!=i) for j,Y in enumerate(Ybase))]
        opts.append(arr)
    assert list(map(len,opts))==[2]*(q-1)
    count=0;ys={};trades=[]
    for Xextra in product(*opts):
        if any(x&y for x,y in combinations(Xextra,2)):continue
        count+=1
        X=Xbase+list(Xextra)
        extra=[]
        for i in range(3):
            arr=[V for V in lines if V not in Ybase and all(not V&Y for Y in Ybase) and all(bool(V&U)==(j!=i) for j,U in enumerate(X))]
            extra.append(arr)
        lens=tuple(map(len,extra));ys[lens]=ys.get(lens,0)+1
        for Y in product(*extra):
            if all(not a&b for a,b in combinations(Y,2)):
                assert set.union(*(set(x) for x in X))==set.union(*(set(y) for y in Ybase+list(Y)))
                trades.append((X,Ybase+list(Y)))
    print('q=',q,'lines',len(lines),'slot options',list(map(len,opts)),'disjoint X tuples',count,'Y option counts',ys,'trades',len(trades))
    assert count==(4 if q==3 else 2)
    completed=[]
    for X,Y in trades:
        blocked=set.union(*(set(x) for x in X));rest=set(pts)-blocked
        available=[V for V in lines if not V&blocked]
        rest=sorted(rest); ix={v:i for i,v in enumerate(rest)}
        masks=[sum(1<<ix[v] for v in V) for V in available]
        contain=[[j for j,M in enumerate(masks) if M>>i&1] for i in range(len(rest))]
        ans=[];calls=[0]
        def search(mask,sol):
            calls[0]+=1
            if not mask:ans.append(sol);return
            cand=min(([j for j in contain[i] if masks[j]&mask==masks[j]] for i in range(len(rest)) if mask>>i&1),key=len)
            for j in cand:search(mask^masks[j],sol+[j])
        search((1<<len(rest))-1,[])
        print('complement',len(available),'lines',len(rest),'points',len(ans),'completions',calls[0],'nodes')
        assert (len(available),len(rest),len(ans),calls[0])==((10,20,2,11) if q==3 else (50,55,20,180))
        if ans:
            other=[available[j] for j in ans[0]]
            weights={V:1 for V in X}|{V:q**3-1 for V in Y}|{V:q**3 for V in other}
            assert all(sum(w for V,w in weights.items() if z in V)==q**3 for z in pts)
            assert len(other)>=3
            completed.append((X,Y,other))
    # Nonbipartite q=3: normalize C5[2] axes and four transversals.
    if q==3:
        G0=Xbase[:2]
        trans=[line(u,u*q*q) for u in (1,q,1+q,1+2*q)]
        G1,G4=trans[:2],trans[2:]
        opt2=[V for V in lines if all(not V&U for U in G0+G4) and all(V&U for U in G1)]
        opt3=[V for V in lines if all(not V&U for U in G0+G1) and all(V&U for U in G4)]
        pairs2=[L for L in combinations(opt2,2) if not L[0]&L[1]]
        pairs3=[L for L in combinations(opt3,2) if not L[0]&L[1]]
        cycles=[]
        for A,B in product(pairs2,pairs3):
            if all(U&V for U,V in product(A,B)):
                C=G0+G1+list(A)+list(B)+G4
                assert all(sum(z in V for V in C) in (0,2) for z in pts)
                cycles.append(C)
        print('C5 blowup slots',len(opt2),len(opt3),'skew pairs',len(pairs2),len(pairs3),'cycles',len(cycles))
        assert (len(opt2),len(opt3),len(pairs2),len(pairs3),len(cycles))==(2,2,1,1,0)
    return len(trades),len(completed)

if __name__=='__main__':
    assert census(3)==(2,2)
    assert census(4)==(2,2)
