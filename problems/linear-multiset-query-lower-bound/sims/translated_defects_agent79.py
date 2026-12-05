#!/usr/bin/env python3
"""Literal finite diagnostics for the translated-defect theorem (no proof premise)."""
from collections import Counter
from itertools import combinations
from math import ceil


def clean(a):
    return {k:v for k,v in a.items() if v}


def add(*ps):
    a=Counter()
    for p in ps: a.update(p)
    return clean(a)


def scale(p,c): return clean({k:c*v for k,v in p.items()})
def shift(p,i,j): return {(a+i,b+j):v for (a,b),v in p.items()}
def zshift(p,i): return shift(p,i,i)
def mul(p,q):
    a=Counter()
    for (i,j),v in p.items():
        for (k,l),w in q.items(): a[i+k,j+l]+=v*w
    return clean(a)
def star(p): return {(-i,-j):v for (i,j),v in p.items()}
def mono(i,j): return {(i,j):1}
def zp(cs): return {(i,i):v for i,v in enumerate(cs) if v}
def degree(p,s): return {k:v for k,v in p.items() if sum(k)==s}

ONE=mono(0,0); X=mono(1,0); Y=mono(0,1); Z=mono(1,1)
G=add(Y,scale(X,-1)); G2=mul(G,G)
A=mul(X,add(ONE,Y,Z)); M=mul(mul(Z,G),mul(add(ONE,X),add(ONE,X)))
N=mul(mul(add(ONE,X),G),add(mul(Z,Y),Z,X,scale(Y,-1)))
OMZ=add(ONE,scale(Z,-1))


def literal(r,S,d):
    """Independent connected-set count: intervals or root + complement + arm prefix."""
    flips={d+s for s in S}; w=[]
    for i in range(r):
        a=(i%2)^(i in flips); w.extend((a,1-a))
    m=2*r; p=[0]
    for v in w: p.append(p[-1]+v)
    out=Counter({(1,0):1,(0,1):1,(1,1):1})
    for k in range(1,m+1):
        for i in range(m-k+1):
            v=p[i+k]-p[i]; out[k-v,v]+=1
            for ax,ay in ((1,0),(1,1),(2,1)):
                out[r-k+v+ax,r-v+ay]+=1
    for ax,ay in ((1,0),(1,1),(2,1)):
        out[r+ax,r+ay]+=1
    return clean(out)


def common(r,S):
    pairs=Counter(b-a for a,b in combinations(S,2))
    q=add(*(scale(zshift(G2,j-1),-(-1)**j*v) for j,v in pairs.items()))
    div=add(zp([(-1)**j for j in range(r-1)]),zshift(add(ONE,X),r-1))
    return add(literal(r,(),0),scale(mul(G2,div),-len(S)),q,mul(A,zshift(star(q),r)))


def numerator(r,S,d):
    left=add(*(scale(zshift(M,d+s),(-1)**(d+s)) for s in S))
    right=add(*(scale(zshift(N,r-1-d-s),-(-1)**(d+s)) for s in S))
    return add(left,right)


def balanced_b(S):
    b=0; ret={}
    for i in range(max(S)+1):
        if i in S: b+=(-1)**i
        if b: ret[i]=b
    assert b==0
    return ret


def balanced_prediction(r,b,d):
    return scale(add(*(zshift(scale(M,c),d+t) for t,c in b.items()),
                     *(zshift(scale(N,c),r-2-d-t) for t,c in b.items())),(-1)**d)


def distinguish(decks, ids):
    """Worst-case pair-separation finishing cost <= number of candidates - 1."""
    if len(ids)<=1: return 0
    a,b=ids[:2]
    s=next(s for s in range(len(decks[a])) if decks[a][s]!=decks[b][s])
    parts={}
    for i in ids: parts.setdefault(decks[i][s],[]).append(i)
    return 1+max(distinguish(decks,v) for v in parts.values())


def check_family(r,S):
    L=max(S); H=r-L; C=common(r,S); bal=sum((-1)**s for s in S)==0
    n=2*r+3; Ds=[]; common_res=[]
    for s in range(n+1): common_res.append(tuple(sorted(degree(C,s).items())))
    b=balanced_b(S) if bal else None
    for d in range(H):
        D=literal(r,S,d); diff=add(D,scale(C,-1))
        assert mul(OMZ,diff)==numerator(r,S,d),(r,S,d,'transfer')
        if bal: assert diff==balanced_prediction(r,b,d),(r,S,d,'balanced')
        Ds.append(tuple(tuple(sorted(degree(D,s).items())) for s in range(n+1)))
    assert len(set(Ds))==H,(r,S,'distinct decks')
    if bal:
        m=len(set(b)|{t+1 for t in b})
        assert all(sum(D[s]!=common_res[s] for D in Ds)<=2*m for s in range(n+1))
        if r>5*L+4:
            assert max(H-max(Counter(D[s] for D in Ds).values()) for s in range(n+1))==2*m
        remain=list(range(H)); scanned=0
        for j in range(1,(H-1)//2+1,2):
            if 2*j>=H-1: break
            s=2*j+3; scanned+=1
            # Four target members are noncommon, including at the boundary.
            assert all(Ds[d][s]!=common_res[s] for d in (j-1,j,H-j,H-1-j))
            parts={}
            for d in remain:
                if Ds[d][s]!=common_res[s]: parts.setdefault(Ds[d][s],[]).append(d)
            for v in parts.values():
                assert scanned+distinguish(Ds,v)<=H//4+2*m-1
            remain=[d for d in remain if Ds[d][s]==common_res[s]]
        assert len(remain)<=3
        assert scanned+distinguish(Ds,remain)<=H//4+2*m-1
    else:
        k=(r-1)//2
        if k>L:
            assert max(Counter(D[2*k+3] for D in Ds).values())<=k+2
        for d in range(H):
            a=min(d,H-1-d); lo,hi=0,(H-1)//2; used=0
            while hi-lo>2*L+2:
                j=(lo+hi)//2; s=2*j+3; used+=1
                if Ds[d][s]==common_res[s]: lo=max(lo,j-L)
                else: hi=j
                assert lo<=a<=hi
            ids=[i for i in range(H) if lo<=min(i,H-1-i)<=hi]
            assert len(ids)<=4*L+6 and d in ids
            assert used<=ceil((r).bit_length())+1
    return H


def main():
    families=variants=0
    # Include every anchored nonempty shape of span <=5, odd r small and large.
    for L in range(6):
        patterns=[(0,)] if L==0 else [tuple([0]+[j for j in range(1,L) if (mask>>(j-1))&1]+[L]) for mask in range(1<<max(0,L-1))]
        for S in patterns:
            for r in sorted({max(3,L+1+((L+1)%2==0)),2*L+7,5*L+7+((5*L+7)%2==0)}):
                if r%2==0: continue
                variants+=check_family(r,S); families+=1
    print(f'PASS {families} anchored translated families, {variants} literal full-deck identities, response support and adaptive-policy checks')

if __name__=='__main__': main()
