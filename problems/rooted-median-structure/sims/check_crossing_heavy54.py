"""Literal graph diagnostics for lattice inflation and crossing-heavy rigidity.
Imports the previously checked block constructors and BFS routine, not their
one-heavy formulas. Every root and weighted distance is tested in the new graph.
"""
from itertools import product
from collections import Counter
import random
from check_one_heavy54 import block, distances, valid


def layers(S,g):
    T=sorted({x>>g for x in S})
    return {t:{x&((1<<g)-1) for x in S if x>>g==t} for t in T}


def host(S,g,ws,opts,rng):
    D=[block(w,o) for w,o in zip(ws,opts)]
    end=[((0,0),(w-1,1)) for w in ws]
    L=layers(S,g)
    H=set()
    for t,F in L.items():
        for p in product(*(a[0] for a in D)):
            bits=[(0,) if p[j]==end[j][0] else (1,) if p[j]==end[j][1] else (0,1) for j in range(g)]
            if all(sum(b<<j for j,b in enumerate(bs)) in F for bs in product(*bits)):
                H.add((p,t,0))
    V=set(H); q=0
    for j,(A,ch) in enumerate(D):
        # All allowable placements: arbitrary fixed points in the other
        # factors, with a full j-factor slice in the mandatory inflation.
        for C in ch:
            places=[(p,t) for p,t,_ in H if p[j]==end[j][0] and all((p[:j]+(a,)+p[j+1:],t,0) in H for a in A)]
            p,t=rng.choice(places); q+=1
            V.update((p[:j]+(a,)+p[j+1:],t,q) for a in C)
    V=sorted(V); index={x:i for i,x in enumerate(V)}
    adj=[[] for x in V]; light=max(L).bit_length()
    for i,(p,t,k) in enumerate(V):
        nb=[(p[:j]+(a,)+p[j+1:],t,k) for j,(A,_) in enumerate(D) for a in A[p[j]]]
        nb += [(p,t^(1<<j),k) for j in range(light)]
        nb += [(p,t,0)] if k else [(p,t,z+1) for z in range(q)]
        adj[i]=[index[x] for x in nb if x in index]
    dist=distances(adj); n=len(V)
    roots={index[(tuple(end[j][(x>>j)&1] for j in range(g)),x>>g,0)]:x for x in S}
    I=[[sum(1<<k for k in range(n) if dist[i][k]+dist[k][j]==dist[i][j]) for j in range(n)] for i in range(n)]
    found={r for r in range(n) if all((I[r][i]&I[r][j]&I[i][j]).bit_count()==1 for i in range(n) for j in range(i+1,n))}
    assert found==set(roots), (S,g,ws,opts,[V[i] for i in found^set(roots)])
    for i,x in roots.items():
        for j,y in roots.items():
            assert dist[i][j]==((x^y)>>g).bit_count()+sum(w*((x^y)>>k&1) for k,w in enumerate(ws))
    return n,len(H)


def profile_cost(S,g,ws,opts):
    L=layers(S,g)
    hs=[2*w+o for w,o in zip(ws,opts)]
    # Under pairwise crossing, each light layer is a subcube of heavy bits.
    B=0
    for F in L.values():
        free=[j for j in range(g) if len({x>>j&1 for x in F})==2]
        assert len(F)==2**len(free)
        n=1
        for j in free:n*=hs[j]
        B+=n
    return B+sum(0 if (w==2 and o==1) else 6-3*o for w,o in zip(ws,opts)),B


def run():
    rng=random.Random(541203)
    count=Counter(); largest=0
    # Full heavy cube at t=0 plus one or two light branches of proper faces.
    # Include branching attachments at arbitrary face orientations.
    for g in (2,3):
        allH=set(range(1<<g))
        faces=[{x for x in allH if all(b==2 or x>>j&1==b for j,b in enumerate(mask))} for mask in product(range(3),repeat=g)]
        sets=[allH|{x+(1<<g) for x in f} for f in faces if f!=allH]
        sets += [allH|{x+(1<<g) for x in f}|{x+(2<<g) for x in h} for f,h in (rng.sample(faces,2) for _ in range(10))]
        # A non-tree light square, with different heavy faces at its corners.
        # This is the solution set of implications involving the light bits.
        sets += [allH|{x+(1<<g) for x in allH if x&1}|{x+(2<<g) for x in allH if x&2}|{x+(3<<g) for x in allH if x&3==3}]
        sets={tuple(sorted(S)) for S in sets}
        for SS in sorted(sets):
            S=set(SS); assert valid(S,max(S).bit_length())
            weights=[(2,2),(2,3),(3,3),(2,4)] if g==2 else [(2,2,2),(2,3,2)]
            for ws in weights:
                costs=[(profile_cost(S,g,ws,o)[0],o) for o in product(*(range(2 if w==2 else 3) for w in ws))]
                mn=min(c for c,o in costs)
                for c,o in costs:
                    if c!=mn:continue
                    for _ in range(3):
                        n,B=host(S,g,ws,o,rng)
                        assert (n,B)==profile_cost(S,g,ws,o)
                        largest=max(largest,n); count['crossing_min']+=1
    # Test the general inflation upper construction independently on every
    # small majority-closed locus, including noncrossing heavy classes.
    for s in range(1,1<<8,2):
        S={x for x in range(8) if s>>x&1}
        if not valid(S,3):continue
        for ws,opts in [((2,2),(1,1)),((2,3),(0,0)),((3,3),(2,2))]:
            n,B=host(S,2,ws,opts,rng)
            count['arbitrary_inflation']+=1; largest=max(largest,n)
    print(dict(count), 'max order',largest)

if __name__=='__main__': run()
