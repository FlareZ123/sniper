#!/usr/bin/env python3
"""Exact replay of two nonadjacent marks: forced-defect extremum and cut witnesses.
Standard library only. Run with assertions enabled.
"""
from itertools import combinations, product
from collections import defaultdict
from random import Random

def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit

def pop(x): return x.bit_count()

def comps(total, k):
    if k==0:
        if total==0: yield ()
    elif total>=k:
        for a in range(1,total-k+2):
            for tail in comps(total-a,k-1): yield (a,)+tail

def upper(q,r,f,k,counts):
    """Sharp M cap. counts = ((forced misses, free misses), ...)."""
    m=q-f
    if not (1<=f<=q and r>=q+2 and 0<=k<=m and (k==0)==(m==0)):
        return None
    if any(not (1<=a<=f and 0<=b<=m) for a,b in counts): return None
    if not m: return f*r
    best=-1
    for w in comps(m,k):
        base=sum(x*x for x in w)
        elig=[b for a,b in counts if a==1]
        if 0 in elig:
            star=m
        else:
            star=0
            # Distinct eligible marks, distinct active components.
            for z in range(len(elig)):
                for i in range(k):
                    if w[i]>=elig[z]: star=max(star,w[i])
            if len(elig)==2:
                for i,j in product(range(k),repeat=2):
                    if i!=j and w[i]>=elig[0] and w[j]>=elig[1]:
                        star=max(star,w[i]+w[j])
        best=max(best,base+star)
    return f*(r-m)+best

def fast_upper(q,r,f,k,counts):
    """Closed formula with at most two designated active blocks and one slack recipient."""
    m=q-f
    if not (1<=f<=q and r>=q+2 and 0<=k<=m and (k==0)==(m==0)):
        return None
    if any(not (1<=a<=f and 0<=b<=m) for a,b in counts): return None
    if not m: return f*r
    elig=[b for a,b in counts if a==1]
    if 0 in elig:
        return f*(r-m)+(m-k+1)**2+k-1+m
    best=-1
    for s in range(min(k,len(elig))+1):
        for b in combinations(elig,s):
            L=list(b)+[1]*(k-s)
            delta=m-sum(L)
            if delta<0: continue
            for i in range(k):
                W=L[:];W[i]+=delta
                best=max(best,sum(w*w for w in W)+sum(W[:s]))
    assert best>=0
    return f*(r-m)+best

def base_cover_data(rows,q,r):
    """Directly enumerate q-covers via fixed diagonal matching. Vertices Q[0:q], K[q:q+r]."""
    edges=[(i,q+j) for i in range(q) for j in bits(rows[i])]
    covers=[]
    free=0
    for S in range(1<<q):
        if any(rows[i] & ~S for i in bits(S)): continue
        free|=S
        C=((1<<q)-1)^S | (S<<q)
        cut=[(u,v) for u,v in edges if C>>u&1 and C>>v&1]
        center=(1<<(q+r))-1
        for u,v in cut: center &= (1<<u)|(1<<v)
        covers.append((S,C,cut,center))
    return free,covers

def serve(C,cut,center,mark):
    miss=C&mark
    return bool(center) and (not miss or (pop(miss)==1 and bool(miss&center)))

def base_exact(covers,ma,mb):
    for S,C,cut,center in covers:
        if not cut:
            if not (C&ma and C&mb): return False # exterior >q
        elif not (serve(C,cut,center,ma) or serve(C,cut,center,mb)):
            return False # exterior <q
    return True

def matching(edges):
    """Independent exact enumeration of disjoint edge sets (small replay only)."""
    best=0
    for k in range(1,len(edges)+1):
        if not any(len({v for e in es for v in e})==2*k for es in combinations(edges,k)):
            break
        best=k
    return best

def cover_cost(rows,q,r,C,mark):
    """Min vertex-cover size of D[C] with an additional singleton mark."""
    edges=[(i,q+j) for i in range(q) for j in bits(rows[i]) if C>>i&1 and C>>(q+j)&1]
    miss=C&mark
    residual=[(u,v) for u,v in edges if not (miss>>u&1 or miss>>v&1)]
    return min(1+matching(edges),pop(miss)+matching(residual))

def all_exact(rows,q,r,marks):
    """Maximum clique cap r, and every maximum-clique exterior size exactly q.
    Uses the cover formulas, not enumeration of H's cliques.
    """
    n=q+r;full=(1<<n)-1
    free,covers=base_cover_data(rows,q,r)
    # A mark extends an unmarked maximum iff its full defect set is in a base cover.
    if any((M&~C)==0 for M in marks for _,C,_,_ in covers): return False
    if not base_exact(covers,*marks): return False
    for z in range(2):
        for cc in combinations(range(n),q+1):
            C=sum(1<<i for i in cc)
            if marks[z]&~C: continue
            if any(not(C>>i&1) and rows[i]&~(C>>q) for i in range(q)): continue
            if cover_cost(rows,q,r,C,marks[1-z])!=2: return False
    return True

def local_exact(rows,q,r,marks):
    """Bounded forbidden witnesses and component-size DP, no cover enumeration."""
    n=q+r;full=(1<<n)-1
    edges=[(i,q+j) for i in range(q) for j in bits(rows[i])]
    em=[(1<<u)|(1<<v) for u,v in edges]
    # Matchings as edge-mask unions, by literal combinations (small replay).
    def match_masks(es,k):
        if k==0:
            yield 0;return
        for i,e in enumerate(es):
            for sub in match_masks([x for x in es[i+1:] if not e&x],k-1):yield e|sub
    def feasible(W,size):
        if pop(W)>size:return False
        residual=[e for e in edges if not W>>e[0]&1 and not W>>e[1]&1]
        return pop(W)+matching(residual)<=size
    def independent_cover(size,required,forbidden,removed=0):
        """Every connected component chooses one shore; exact subset-sum."""
        if required&forbidden or (required|forbidden)&removed:return False
        left=full^removed
        poss={0}
        while left:
            comp=left&-left
            while True:
                step=comp
                for e in em:
                    if not e&removed and e&comp:step|=e
                if step==comp:break
                comp=step
            left^=comp
            choices=[]
            for S in (comp&((1<<q)-1),comp&~((1<<q)-1)):
                if not S&forbidden and not ((required&comp)&~S):choices.append(pop(S))
            poss={a+b for a in poss for b in choices if a+b<=size}
            if not poss:return False
        return size in poss
    # No mark extends any base r-clique.
    if any(feasible(M,q) for M in marks):return False
    # A bad base cover with two disjoint cut edges.
    for W in match_masks(em,2):
        if feasible(W,q):return False
    # Both marks fail to service a nonempty cut. Each failure is witnessed by
    # two defects, or one defect plus a disjoint edge. Add a cut edge if needed.
    def failures(M):
        B=[1<<i for i in bits(M)]
        return [(a|b,False) for a,b in combinations(B,2)]+[(a|e,True) for a in B for e in em if not a&e]
    Fa,Fb=map(failures,marks)
    for (a,ae),(b,be) in product(Fa,Fb):
        W=a|b
        if ae or be:
            if feasible(W,q):return False
        elif any(feasible(W|e,q) for e in em):return False
    # An edgeless base cover avoiding a mark gives exterior size q+1.
    if any(independent_cover(q,0,M) for M in marks):return False
    for z in range(2):
        required,other=marks[z],marks[1-z]
        if not feasible(required,q+1):continue
        # Cost > 2: matching 2 plus a mandatory/matching witness of cost 3.
        residual=[e for e in em if not e&other]
        for U in match_masks(em,2):
            for t in range(4):
                for ds in combinations(list(bits(other)),t):
                    M=sum(1<<j for j in ds)
                    for W in match_masks(residual,3-t):
                        if feasible(required|U|M|W,q+1):return False
        # Cost < 2: cover of size at most one, either the mark or base vertex u.
        if independent_cover(q+1,required,0):return False
        for u in range(n):
            bit=1<<u
            if independent_cover(q,required&~bit,other&~bit,bit):return False
    return True

def direct(rows,q,r,marks):
    """Literal independent-set census in the complement G."""
    n=q+r+2
    adj=[0]*n
    def edge(u,v): adj[u]|=1<<v;adj[v]|=1<<u
    for i in range(q):
        for j in bits(rows[i]):edge(i,q+j)
    edge(n-2,n-1)
    for z,M in enumerate(marks):
        for j in bits(M):edge(n-2+z,j)
    independent=[0]
    for S in range(1,1<<n):
        # direct criterion, intentionally separate from Hall/cover formulas
        if all(not (adj[i]&S) for i in bits(S)): independent.append(S)
    mx=max(map(pop,independent))
    if mx!=r:return False
    return all(max(pop(J) for J in independent if J&S==0)==q for S in independent if pop(S)==r)

def main():
    formula_count=0
    for q in range(1,9):
        r=q+5
        for f in range(1,q+1):
            m=q-f
            for k in range(m+1):
                for a,b,c,d in product(range(1,f+1),range(m+1),range(1,f+1),range(m+1)):
                    counts=((a,b),(c,d))
                    assert upper(q,r,f,k,counts)==fast_upper(q,r,f,k,counts)
                    formula_count+=1
    print('formula cases',formula_count)
    # q<=3 all fixed-diagonal D, all Q defect sets with forced defects, no free K defect.
    # Mark defects include all unmatched K, so marked maximum cliques are impossible.
    total=0;keys=0
    for q in range(1,4):
        r=q+2; fullQ=(1<<q)-1
        var=[(i,j) for i in range(q) for j in range(r) if i!=j]
        maxima={}
        unmatched=((1<<r)-1)^fullQ
        for mask in range(1<<len(var)):
            rows=[1<<i for i in range(q)]
            for t in bits(mask):i,j=var[t];rows[i]|=1<<j
            free,covers=base_cover_data(rows,q,r);F=fullQ^free;f=pop(F);T=len(covers)
            if not f: continue
            for a,b in product(range(1<<q),repeat=2):
                if not (a&F and b&F):continue
                total+=1
                ma=a|(unmatched<<q);mb=b|(unmatched<<q)
                if not base_exact(covers,ma,mb):continue
                assert T&(T-1)==0
                k=T.bit_length()-1
                counts=((pop(a&F),pop(a&free)),(pop(b&F),pop(b&free)))
                key=(f,k,counts);M=sum(map(pop,rows))
                cap=fast_upper(q,r,f,k,counts)
                assert cap is not None and M<=cap
                maxima[key]=max(maxima.get(key,-1),M)
        for f in range(1,q+1):
            m=q-f
            for k in range(m+1):
                for a,b,c,d in product(range(1,f+1),range(m+1),range(1,f+1),range(m+1)):
                    counts=((a,b),(c,d));cap=fast_upper(q,r,f,k,counts)
                    if cap is not None:
                        assert maxima[(f,k,counts)]==cap,(q,r,f,k,counts,maxima.get((f,k,counts)),cap)
        keys+=len(maxima)
        print('exhaustive q,r',q,r,'sharp keys',len(maxima))
    print('exact graph-mask cases',total,'sharp keys',keys)
    rng=Random(20261214)
    for q,r in [(1,3),(2,4),(3,5)]:
        for t in range(500):
            rows=[(1<<i)|rng.randrange(1<<r) for i in range(q)]
            marks=[rng.randrange(1<<(q+r)) for z in range(2)]
            assert local_exact(rows,q,r,marks)==all_exact(rows,q,r,marks)==direct(rows,q,r,marks)
    print('bounded-witness and full-cover criteria: 1500 direct graph censuses, seed 20261214')
    for f,k in [(1,3),(2,3),(2,4),(3,3),(4,2)]:
        m=8-f
        if k<=m:
            print('r13 q8 f k T, both marks (1,1):',f,k,2**k,fast_upper(8,13,f,k,((1,1),(1,1))))

if __name__=='__main__':main()
