"""Exact certificate: a generalized theta with arbitrary rooted cacti attached.
Run in sims/ beside affine_cactus_agent19.py (Python 3 + NumPy).
The base cactus checker is rerun, then all finite terminal interfaces checked.
No bound on path length, decoration size, or parallel multiplicity.
"""
from functools import lru_cache
from itertools import product
import numpy as np
import affine_cactus_agent19 as c


def subset(A,B): return bool(np.all((A & ~B)==0))

@lru_cache(None)
def adj_union(row):
    out=0
    for j in c.bits(row): out |= c.ADJ[j]
    return out


def path_mask(A):
    # Row (p,q) contains the nine possible ordered endpoint edge colors.
    # A has already validated each interior vertex and all but the last edge.
    M=np.zeros((c.N,c.N),np.uint16)
    width=(c.N+7)//8
    for x,y in product(range(3),repeat=2):
        for p in range(c.N):
            v=(A[x*c.N+p]>>(y*c.N)) & ((1<<c.N)-1)
            if v:
                z=adj_union(v)
                q=np.unpackbits(np.frombuffer(z.to_bytes(width,'little'),dtype=np.uint8),bitorder='little')[:c.N].astype(bool)
                M[p,q] |= 1<<(3*x+y)
    return M


def lower_paths(T,W):
    raw=[path_mask(A) for A in T+W]
    L=[]
    for M in raw:
        if any(subset(X,M) for X in L): continue
        L=[X for X in L if not subset(M,X)]; L.append(M)
    assert all(any(subset(X,M) for X in L) for M in raw)
    return np.array(L)


@lru_cache(None)
def margins(n): return [(a,b,n-a-b) for a in range(n+1) for b in range(n-a+1)]


@lru_cache(None)
def pair_masks(n,mask):
    # All exact margin pairs of n choices from a common nine-bit relation.
    if n==0: return frozenset({((0,0,0),(0,0,0))})
    return frozenset((c.plus(a,c.E[x]),c.plus(b,c.E[y]))
                     for a,b in pair_masks(n-1,mask)
                     for x,y in product(range(3),repeat=2) if mask>>(3*x+y)&1)


@lru_cache(None)
def feasible_counts(h,F,p,n,direct):
    d,i,q,_=c.TGT[p]
    if d!=c.adddeg(h,n+(direct is not None)): return ()
    V=[]
    for m in margins(n):
        w=m if direct is None else c.plus(m,c.E[direct])
        if F[p]&c.bit(i,c.valsub(i,q,c.proj(i,w))): V.append(m)
    return tuple(V)


def filler(p,q,mask):
    # A perfect matching on the two nonmarker colors at either terminal.
    i,j=c.TGT[p][1],c.TGT[q][1]
    if i<0 or j<0: return False
    a,b=[x for x in range(3) if x!=i]; x,y=[x for x in range(3) if x!=j]
    g=(1<<(3*a+x))|(1<<(3*b+y)); h=(1<<(3*a+y))|(1<<(3*b+x))
    return mask&g==g or mask&h==h


def terminal(roots,U,n,direct):
    hits=set()
    for p,q in product(range(c.N),repeat=2):
        mask=int(U[p,q])
        if not mask or (n>=4 and not filler(p,q,mask)): continue
        if direct and not (c.ADJ[p]>>q)&1: continue
        for x in (range(3) if direct else [None]):
            A=[(r,feasible_counts(h,F,p,n,x)) for r,(h,s,F) in enumerate(roots)]
            B=[(r,feasible_counts(h,F,q,n,x)) for r,(h,s,F) in enumerate(roots)]
            A=[(r,m) for r,m in A if m]; B=[(r,m) for r,m in B if m]
            if not A or not B:continue
            poss=pair_masks(n,mask)
            for (a,V),(b,W) in product(A,B):
                if (a,b) not in hits and any((v,w) in poss for v,w in product(V,W)): hits.add((a,b))
        if len(hits)==len(roots)**2:break
    return {(a,b) for a,b in product(range(len(roots)),repeat=2) if (a,b) not in hits}


def special(roots,L,U):
    # Sole missing common-relation case: 5+4k nondirect paths plus direct edge,
    # both terminal decorations trivial. If a nonzero-index path type occurs,
    # use one such actual path for its larger relation and use U on the rest.
    h,s,F=roots[0]
    assert (h,s,F)==(0,0,c.R0)
    ok=set()
    for p,q in product(range(c.N),repeat=2):
        mask=int(U[p,q])
        if not filler(p,q,mask) or not (c.ADJ[p]>>q)&1:continue
        for x in range(3):
            A=feasible_counts(h,F,p,5,x); B=feasible_counts(h,F,q,5,x)
            if not A or not B:continue
            poss=pair_masks(4,mask)
            for a,b in product(A,B):
                for i,j in product(range(3),repeat=2):
                    if (c.minus(a,c.E[i]),c.minus(b,c.E[j])) not in poss: continue
                    for t in range(1,len(L)):
                        if int(L[t,p,q])>>(3*i+j)&1:ok.add(t)
    assert ok==set(range(1,len(L)))
    # If all paths have type zero, all admit L[0], including the filler pairs.
    assert (0,0) not in terminal(roots,L[0],5,True)
    return len(ok)+1


def main():
    R,B,T,W=c.discover();c.verify(R,B,T,W)
    roots=[(h,s,F) for (h,s),Fs in R.items() for F in Fs]
    L=lower_paths(T,W); U=np.bitwise_and.reduce(L,axis=0)
    assert len(roots)==31 and len(L)==28
    total=0; missed=0
    for n in range(2,8):
        for direct in (False,True):
            if n+direct<3:continue
            bad=terminal(roots,U,n,direct)
            assert bad==({(0,0)} if (n,direct)==(5,True) else set())
            total+=len(roots)**2; missed+=len(bad)
            print('base',n,int(direct),'covered',len(roots)**2-len(bad),flush=True)
    repairs=special(roots,L,U)
    print('PASS decorated theta',len(T)+len(W),'path inputs',len(L),'lower relations',total-missed,'common terminal cases',repairs,'exception-type cases',flush=True)

if __name__=='__main__':main()
