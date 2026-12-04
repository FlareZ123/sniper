#!/usr/bin/env python3
"""Exact standard-library certificate for the alpha=4 tight 12-position case.
No external graph census, floating point, or solver is used.
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter
from fractions import Fraction as Q

N=12
FOUR=[sum(1<<i for i in c) for c in combinations(range(N),4)]
FIVE=[sum(1<<i for i in c) for c in combinations(range(N),5)]
SIX=[sum(1<<i for i in c) for c in combinations(range(N),6)]
T20=(30,673,2241,3329,3585,2370,1572,1286,680,338,216,60)
T18=(30,673,1345,2433,3585,3330,2692,1098,556,338,180,120)
U=[1,1,1,1,0,0,1,1,1,0,1,1,1,1,1,0]
V=[0,0,-1,0,1,1,0,-1,0,1,-1,0,-1,0,0,1]
EXPECTED=(0,2,4,5,6,7,9,10,11,12,13,14,15,16,18,19)

def bits(x):
    while x:
        y=x&-x;yield y.bit_length()-1;x^=y

def independent(A,x):
    return all(not(A[i]&x) for i in bits(x))

def tf(A):
    return all(not(A[i]&A[j]) for i in range(len(A)) for j in bits(A[i]))

def saturated(A):
    return all(A[i]>>j&1 or A[i]&A[j] for i in range(len(A)) for j in range(i))

def graphs():
    # Vertex 0 and its independent neighborhood 1..4 fixed. The remaining
    # seven vertices may be permuted so their A-neighbor masks are sorted.
    for masks in combinations_with_replacement(range(16),7):
        if sum(m.bit_count() for m in masks)!=12:continue
        if any(sum(m>>i&1 for m in masks)!=3 for i in range(4)):continue
        A=[30]+[1]*4+[0]*7
        for i,m in enumerate(masks,5):
            for j in bits(m):A[i]|=1<<(j+1);A[j+1]|=1<<i
        need=[0]*5+[4-m.bit_count() for m in masks]
        if any(need[i]>sum(masks[i-5]&masks[j-5]==0 for j in range(5,12) if j!=i) for i in range(5,12)):continue
        def rec(i):
            if i==12:
                assert all(a.bit_count()==4 for a in A) and tf(A)
                yield tuple(A);return
            k=need[i]
            cand=[j for j in range(i+1,12) if need[j]>0 and not(A[i]&A[j])]
            if k<0 or k>len(cand):return
            for ns in combinations(cand,k):
                if any(A[j]>>l&1 for j,l in combinations(ns,2)):continue
                for j in ns:A[i]|=1<<j;A[j]|=1<<i;need[j]-=1
                yield from rec(i+1)
                for j in ns:A[i]^=1<<j;A[j]^=1<<i;need[j]+=1
        yield from rec(5)

def iso(A,B):
    # Backtracking all compatible images, pruned by degree and pair codegree.
    if len(A)!=len(B):return False
    n=len(A)
    da=[x.bit_count() for x in A];db=[x.bit_count() for x in B]
    ca=[[(x&y).bit_count() for y in A] for x in A]
    cb=[[(x&y).bit_count() for y in B] for x in B]
    sig=lambda d,c,i:(d[i],tuple(sorted((d[j],c[i][j]) for j in range(n))))
    sa=[sig(da,ca,i) for i in range(n)];sb=[sig(db,cb,i) for i in range(n)]
    if sorted(sa)!=sorted(sb):return False
    def rec(m,free):
        if not free:return True
        best=None
        for i in range(n):
            if i in m:continue
            p=[j for j in bits(free) if sa[i]==sb[j] and all((A[i]>>k&1)==(B[j]>>l&1) and ca[i][k]==cb[j][l] for k,l in m.items())]
            if not p:return False
            if best is None or len(p)<len(best[1]):best=(i,p)
        i,p=best
        for j in p:
            m[i]=j
            if rec(m,free^(1<<j)):return True
            del m[i]
        return False
    return rec({},(1<<n)-1)

def disjoint_graph(types):
    return tuple(sum(1<<j for j,y in enumerate(types) if not(x&y)) for x in types)

def d2(A):
    # In a saturated triangle-free graph a failed 6-position test cannot
    # have repetitions: a doubled vertex has a common neighbor with any
    # nonneighbor, and if all four other positions neighbor it, it sees 4.
    assert saturated(A) and tf(A) and all(A)
    return not any(all((a&m).bit_count()<=2 for a in A) for m in (sum(1<<j for j in c) for c in combinations(range(len(A)),6)))

def rank(M):
    R=[list(map(Q,row)) for row in M];k=0
    for j in range(len(R[0])):
        p=next((i for i in range(k,len(R)) if R[i][j]),None)
        if p is None:continue
        R[k],R[p]=R[p],R[k];z=R[k][j];R[k]=[x/z for x in R[k]]
        for i in range(k+1,len(R)):
            if R[i][j]:
                z=R[i][j];R[i]=[x-z*y for x,y in zip(R[i],R[k])]
        k+=1
        if k==len(R):break
    return k

def main():
    cnt=Counter();classes=Counter()
    for A in graphs():
        cnt['all']+=1
        I=[x for x in FOUR if independent(A,x)]
        # Every nonadjacent support pair needs a common ambient neighbor.
        if not all(A[i]>>j&1 or any(x>>i&1 and x>>j&1 for x in I) for i in range(N) for j in range(i)):continue
        cnt['extendible']+=1
        if any(independent(A,x) for x in FIVE):continue
        assert len(set(A))==12 and saturated(A)
        assert len(I) in (18,20)
        assert iso(A,T18 if len(I)==18 else T20)
        classes[len(I)]+=1
    assert cnt=={'all':458,'extendible':255} and classes=={18:6,20:48},(cnt,classes)
    print('support enumeration',dict(cnt),dict(classes))
    I=[x for x in FOUR if independent(T18,x)]
    witnesses=[m for m in SIX if all((x&m).bit_count()==2 for x in I)]
    assert witnesses
    print('18-set class universally fails D2:',list(map(hex,witnesses)))
    I=[x for x in FOUR if independent(T20,x)]
    assert len(I)==20
    assert all(x|y|z != (1<<12)-1 for x,y,z in combinations(I,3))
    mandatory={I.index(a) for a in T20};opt=sorted(set(range(20))-mandatory)
    assert len(opt)==8
    survivors=[];ct=Counter()
    for mask in range(1<<len(opt)):
        ids=tuple(sorted(mandatory|{opt[i] for i in bits(mask)}))
        A=disjoint_graph([I[i] for i in ids])
        assert tf(A) and all(A)
        ct['subsets']+=1
        if not saturated(A):continue
        ct['saturated']+=1
        if not d2(A):continue
        ct['D2']+=1;survivors.append((ids,A))
    assert ct['D2']==2 and all(len(ids)==16 for ids,A in survivors)
    A=next(A for ids,A in survivors if ids==EXPECTED)
    assert all(iso(A,B) for ids,B in survivors)
    print('type subsets',dict(ct),[ids for ids,B in survivors])
    # Exact nullspace and a strictly positive null vector; symmetry then
    # forces all degree inequalities to be equalities for any positive weights.
    M=[[3*(A[i]>>j&1)-1 for j in range(16)] for i in range(16)]
    assert rank(M)==14
    for w in (U,V):assert all(sum(a*b for a,b in zip(row,w))==0 for row in M)
    assert sum(U)==12 and sum(V)==0
    w=[2*a+b for a,b in zip(U,V)]
    assert min(w)>0
    assert U[0]==1 and V[0]==0 and U[4]==0 and V[4]==1
    assert {(a,b) for a,b in zip(U,V)}=={(1,0),(0,1),(1,-1)}
    # Chosen twelve support row types embed in the core; all vertices see 4.
    S=[EXPECTED.index(I.index(row)) for row in T20]
    assert len(set(S))==12
    assert all(sum(a>>j&1 for j in S)==4 for a in A)
    assert sum(w)==24 and all(sum(w[j] for j in bits(a))==8 for a in A)
    print('rank=14; kernel U,V; positive 24-vertex witness:',w)
    print('PASS: all alpha=4 D4-only boundary graphs, unique weighted core')

if __name__=='__main__':main()
