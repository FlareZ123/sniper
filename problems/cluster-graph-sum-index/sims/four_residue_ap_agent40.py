#!/usr/bin/env python3
"""Exact four-term AP residue obstruction, cyclic difference order >=7.
Requires the companion three_residue_ap_agent40.py in the same directory.
Usage: python3 four_residue_ap_agent40.py [first_shape last_shape_exclusive [first_param last_param_exclusive]]
The proof explains the finite saturation graph, affine parameters and two-color test.
"""
from itertools import combinations, combinations_with_replacement
from math import gcd
import sys
from three_residue_ap_agent40 import restricted, ordinary, affine_candidates, clique_masks


def compositions(t):
    for a in range(1,t-2):
        for b in range(1,t-a-1):
            for c in range(1,t-a-b):
                yield a,b,c,t-a-b-c


def lower(w):
    a,b,c,d=w
    return (max(0,2*a-3),a+b-1,max(a+c-1,2*b-3),
            max(a+d-1,b+c-1),max(b+d-1,2*c-3),c+d-1,max(0,2*d-3))


def structural_profiles():
    """Exhaustive proof of the common-step structure by saturation connectivity."""
    exceptional=[]
    cases=0
    for t in range(11,17):
        for w in compositions(t):
            if w>w[::-1]:
                continue
            L=lower(w)
            s=3*t-5-sum(L)
            if s<0:
                continue
            a,b,c,d=w
            assert s<=2 and b>=2 and c>=2
            assert min(a+c-1,2*b-3,b+d-1,2*c-3,a+d-1,b+c-1)>s
            for extra in combinations_with_replacement(range(8),s):
                cap=list(L)
                for e in extra:
                    if e<7:
                        cap[e]+=1
                ns=[i for i in range(4) if w[i]>=2]
                G={i:{i} for i in ns}
                for i,j in combinations(ns,2):
                    if cap[i+j]==w[i]+w[j]-1:
                        G[i].add(j)
                        G[j].add(i)
                while True:
                    H={i:set.union(*(G[j] for j in G[i])) for i in ns}
                    if H==G:
                        break
                    G=H
                cc=tuple(sorted(set(tuple(sorted(x)) for x in G.values())))
                if len(cc)>1:
                    exceptional.append((t,w,extra,cc))
                    assert sorted(map(len,cc))==[1,3]
                    end=next(x[0] for x in cc if len(x)==1)
                    middle=1 if end==0 else 2
                    assert end in (0,3) and w[end]==2 and w[middle]>=3
                    assert cap[end+middle]<=w[end]+w[middle]
                cases+=1
            yield t,w
    assert cases==106
    assert exceptional==[(11,(2,3,4,2),(5,),((0,1,2),(3,))),
                         (12,(2,4,4,2),(1,2),((0,),(1,2,3))),
                         (12,(2,4,4,2),(4,5),((0,1,2),(3,)))]


def anchors():
    for t,w in structural_profiles():
        a,b,c,d=w
        sh=[tuple(range(i)) for i in w]
        choices=[tuple(sh)]
        if t==11 and w==(2,3,4,2):
            choices.append(tuple(sh[:3]+[(0,2)]))
        if t==12 and w==(2,4,4,2):
            choices.append(tuple([(0,2)]+sh[1:]))
            choices.append(tuple(sh[:3]+[(0,2)]))
        for X,Y,Z,W in choices:
            for k2 in range(1-max(X)-max(Z),2*b-2):
                for k3 in range(k2-max(X)-max(W),k2+max(Y)+max(Z)+1):
                    S=(X,Y,tuple(z+k2 for z in Z),tuple(w+k3 for w in W))
                    P=[set() for _ in range(7)]
                    for i,j in combinations_with_replacement(range(4),2):
                        P[i+j] |= restricted(S[i]) if i==j else ordinary(S[i],S[j])
                    rem=3*t-5-sum(map(len,P))
                    if rem>=0:
                        assert rem<=2
                        yield t,w,k2,k3,S,tuple(P),rem


def indices(mask):
    while mask:
        bit=mask&-mask
        mask^=bit
        yield bit.bit_length()-1


def core(adj,mask,threshold):
    while True:
        low=sum(1<<i for i in indices(mask) if (adj[i]&mask).bit_count()<threshold)
        if not low:
            return mask
        mask^=low


def graph_signature(anchor,C,p,q):
    """Exact graph plus equality partition of eligible missing edges.
    Canonical index order uses sorted affine forms, not numerical vertex order.
    Equal signatures have identical disjoint-packing possibilities.
    """
    t,w,k2,k3,S,P,rem=anchor
    A={2*(j*p+i*q) for j,s in enumerate(S) for i in s}
    D={2*(j*p+i*q) for j,s in enumerate(P) for i in s}
    assert len(A)==t and len(D)==3*t-5-rem
    vertices=list(dict.fromkeys(j*p+i*q for j,i in C if j*p+i*q not in A))
    ind={v:i for i,v in enumerate(vertices)}
    adj=[sum(1<<ind[y] for z in D if (y:=z-x) in ind and x!=y) for x in vertices]
    mask=core(adj,(1<<len(vertices))-1,t-1-rem)
    vertices=[vertices[i] for i in indices(mask)]
    ind={v:i for i,v in enumerate(vertices)}
    adj=tuple(sum(1<<ind[y] for z in D if (y:=z-x) in ind and x!=y) for x in vertices)
    if rem==0:
        return adj,()
    mask=(1<<len(vertices))-1
    G={}
    for i,x in enumerate(vertices):
        for j in indices(mask&~adj[i]&~((1<<(i+1))-1)):
            if (adj[i]&adj[j]).bit_count()>=t-2*rem:
                G.setdefault(x+vertices[j],[]).append((i,j))
    return adj,tuple(sorted(tuple(g) for g in G.values()))


def disjoint(cliques,n):
    """Exact disjointness using a bitset of preceding clique IDs per vertex."""
    contain=[0]*n
    seen=0
    for z in cliques:
        union=0
        for i in indices(z):
            union|=contain[i]
        if seen&~union:
            return True
        new=seen+1  # seen is 2**k-1, so this is the next singleton bit
        for i in indices(z):
            contain[i]|=new
        seen|=new
    return False


def one_color_cliques(adj,groups,t,known):
    """Return exact per-color clique sets, including all known cliques."""
    for group in groups:
        ext=list(adj)
        qual=[]
        for i,j in group:
            common=adj[i]&adj[j]
            if common.bit_count()>=t-2:
                ext[i]|=1<<j
                ext[j]|=1<<i
                qual.append((i,j,common))
        found=set(known)
        for i,j,common in qual:
            for rest in clique_masks(ext,common,t-2):
                found.add(rest|(1<<i)|(1<<j))
        yield found


def two_color_candidates(adj,groups,t):
    """Necessary color pairs from a single clique using both extra colors.
    Either two missing edges share a vertex, or all missing edges are a matching.
    """
    n=len(adj)
    miss=[0]*n
    color={}
    for k,g in enumerate(groups):
        for i,j in g:
            miss[i]|=1<<j
            miss[j]|=1<<i
            color[i,j]=color[j,i]=k
    pairs={}
    # Wedge: endpoints of distinct missing edges must be joined by a known edge;
    # at most two of the other t-3 vertices fail to be common known neighbors.
    for i in range(n):
        for j in indices(miss[i]):
            for k in indices(miss[i]&adj[j]&~((1<<(j+1))-1)):
                if (adj[i]&adj[j]&adj[k]).bit_count()>=t-5:
                    a,b=color[i,j],color[i,k]
                    assert a!=b
                    pairs.setdefault(tuple(sorted((a,b))),set()).add((1<<i)|(1<<j)|(1<<k))
    # Matching: all four cross edges known, and all t-4 other vertices common.
    for i in range(n):
        for j in indices(miss[i]&~((1<<(i+1))-1)):
            common=adj[i]&adj[j]
            if common.bit_count()<t-2:
                continue
            for k in indices(common):
                for l in indices(common&miss[k]&~((1<<(k+1))-1)):
                    if (common&adj[k]&adj[l]).bit_count()>=t-4:
                        a,b=color[i,j],color[k,l]
                        if a!=b:
                            pairs.setdefault(tuple(sorted((a,b))),set()).add((1<<i)|(1<<j)|(1<<k)|(1<<l))
    return pairs


def test_signature(signature,t,rem):
    adj,groups=signature
    n=len(adj)
    mask=(1<<n)-1
    known=set(clique_masks(adj,mask,t))
    assert not disjoint(known,n)
    maxcliques=len(known)
    if rem==0:
        return maxcliques,0
    one=set(known)
    one_by_color=[]
    for found in one_color_cliques(adj,groups,t,known):
        maxcliques=max(maxcliques,len(found))
        assert not disjoint(found,n)
        if rem==2:
            one.update(found)
            one_by_color.append(found)
    if rem==1:
        return maxcliques,0
    # The two competitors may use different single colors; this also fits budget.
    assert not disjoint(one,n)
    pairs=two_color_candidates(adj,groups,t)
    for (a,b),seeds in pairs.items():
        ext=list(adj)
        for k in (a,b):
            for i,j in groups[k]:
                ext[i]|=1<<j
                ext[j]|=1<<i
        found=one_by_color[a]|one_by_color[b]
        for seed in seeds:
            left=mask
            for i in indices(seed):
                left&=ext[i]
            for rest in clique_masks(ext,left,t-seed.bit_count()):
                found.add(seed|rest)
        maxcliques=max(maxcliques,len(found))
        assert not disjoint(found,n)
    return maxcliques,len(pairs)


def params(C,rem):
    smin=min(s for s,l in C)
    smax=max(s for s,l in C)
    B=2*(max(l for s,l in C)-min(l for s,l in C))
    # Vertex comparisons, known doubled colors (slopes 0..12), and when needed
    # equality of two arbitrary candidate edge sums.
    qmax=2*(smax-smin) if rem else max(2*smax,12-2*smin,smax-smin)
    assert qmax<=36
    for q in range(7,qmax+1):
        for p in range(-B,B+1):
            if gcd(p,q)==1:
                yield p,q
    yield 1,max(7,qmax+1)


def exotic_seven():
    """Three-midpoint orbit {0,1,2,4} in Z/7, all cross palettes saturated."""
    pop=[]
    for t in range(11,15):
        for d,a,b,c in compositions(t):
            E=max(0,2*d-3)+max(0,2*a-b-d-2)+max(0,2*b-c-d-2)+max(0,2*c-a-d-2)
            if E<=1:
                pop.append((t,d,a,b,c,E))
    assert pop==[(11,2,3,3,3,1),(14,2,4,4,4,1)]
    count=0
    for r in (3,4):
        for k in range(r-3,2):
            for l in range(2*k+r-3,2*k+2):
                for p in range(-2*l-1,-2*l-r+4):
                    if gcd(p,7)!=1:
                        continue
                    A=set([0,7]+[p+7*i for i in range(r)]+[2*p+7*(k+i) for i in range(r)]+[4*p+7*(l+i) for i in range(r)])
                    t=2+3*r
                    P=restricted(A)
                    assert len(A)==t and len(P)==3*t-5
                    V=sorted({x+y-z for x,y in combinations(P,2) for z in P if z not in (x,y)}-{2*a for a in A})
                    ind={v:i for i,v in enumerate(V)}
                    adj=[sum(1<<ind[y] for z in P if (y:=2*z-x) in ind and x!=y) for x in V]
                    assert not list(clique_masks(adj,(1<<len(V))-1,t))
                    count+=1
    assert count==6
    print('EXOTIC PASS: six placements, no second clique',flush=True)


def main():
    arr=list(anchors())
    assert len(arr)==137 and sum(A[-1]==2 for A in arr)==1
    first,last=(map(int,sys.argv[1:3]) if len(sys.argv)>1 else (0,len(arr)))
    param_range=tuple(map(int,sys.argv[3:5])) if len(sys.argv)>3 else None
    assert param_range is None or last==first+1
    assert 0<=first<last<=len(arr)
    if first==0:
        exotic_seven()
    total=unique=maxcliques=maxpairs=0
    for j in range(first,last):
        A=arr[j]
        t,w,k2,k3,S,P,rem=A
        C=sorted(affine_candidates(P))
        assert all((2*s,2*l) in C for s,U in enumerate(S) for l in U)
        seen=set()
        cases=0
        pp=list(params(C,rem))
        if param_range is not None:
            lo,hi=param_range
            assert 0<=lo<hi<=len(pp)
            pp=pp[lo:hi]
        for p,q in pp:
            sig=graph_signature(A,C,p,q)
            cases+=1
            if sig in seen:
                continue
            seen.add(sig)
            try:
                ncl,npair=test_signature(sig,t,rem)
            except AssertionError:
                print('SURVIVOR',j,A,p,q,flush=True)
                raise
            maxcliques=max(maxcliques,ncl)
            maxpairs=max(maxpairs,npair)
        total+=cases
        unique+=len(seen)
        print(j,t,w,k2,k3,rem,cases,len(seen),flush=True)
    print('PASS',first,last,'param range',param_range,'parameter cases',total,'distinct signatures',unique,
          'max cliques',maxcliques,'max two-color pairs',maxpairs,flush=True)


if __name__=='__main__':
    main()
