#!/usr/bin/env python3
"""Exact diagnostics for boundary-uncertainty rounding (Agent 61).
No LP package. Explicit rational mixtures; pivot reweighting over Fractions.
"""
from fractions import Fraction as Q
from collections import defaultdict
from random import Random
from math import isqrt, ceil


def intervals(a,b,bd):
    z=(a,)+tuple(bd)+(b,)
    return tuple(zip(z,z[1:]))


def load(a,b,bd,dem,R):
    ds=[dem[i,j] for i,j in intervals(a,b,bd)]
    return tuple(sum(d>=r for d in ds) for r in R)


def mixload(blocks,dem,R):
    v=[Q(0)]*len(R)
    for a,b,ref,P in blocks:
        for p,w in P.items():
            for i,z in enumerate(load(a,b,p,dem,R)):
                v[i]+=w*z
    return tuple(v)


def diff(p,ref): return len(set(p)^set(ref))


def means(blocks):
    return sum((w*diff(p,ref) for a,b,ref,P in blocks for p,w in P.items()),Q(0))


def combine(P,old,new,w):
    for p in old:
        P[p]-=w
        if not P[p]: del P[p]
    for p in new: P[p]=P.get(p,Q(0))+w


def splice(a,b,p,q,t):
    cut=(t,) if a<t<b else ()
    return (tuple(x for x in p if x<t)+cut+tuple(x for x in q if x>t),
            tuple(x for x in q if x<t)+cut+tuple(x for x in p if x>t))


def cap_block(a,b,ref,P,k,dem,R):
    P=dict(P); K=k+4
    mu=sum((w*diff(p,ref) for p,w in P.items()),Q(0))
    assert mu<=k
    initial=tuple(sum(w*z for p,w in P.items() for z in [load(a,b,p,dem,R)[i]]) for i in range(len(R)))
    fixed={p for p in P if K-2<=diff(p,ref)<=K}
    # Distinguish fixed and unfixed masses even when configurations coincide.
    F={p:P.pop(p) for p in fixed}
    E=Q(0); steps=0; last=None
    while P and max(diff(p,ref) for p in P)>K:
        p=min(P,key=lambda x:(diff(x,ref),x)); q=max(P,key=lambda x:(diff(x,ref),x))
        dp,dq=diff(p,ref),diff(q,ref)
        assert dp<=k and dq>K
        if last is not None: assert dp>=last[0] and dq<=last[1]
        last=dp,dq
        old=None
        for t in (a,)+tuple(sorted(set(p)|set(q)))+(b,):
            h,j=splice(a,b,p,q,t); dh,dj=diff(h,ref),diff(j,ref)
            if old is not None: assert abs(dh-old)<=2
            old=dh
            if dh<=K-1: break
        assert K-2<=dh<=K-1 and dp<dj<dq and -1<=dh+dj-dp-dq<=1
        Lp,Lq,Lh,Lj=(load(a,b,x,dem,R) for x in (p,q,h,j))
        assert all(x+y<=z+t+1 for x,y,z,t in zip(Lh,Lj,Lp,Lq))
        alpha=min(P[p],P[q]); combine(P,(p,q),(),alpha)
        F[h]=F.get(h,Q(0))+alpha
        if K-2<=dj<=K: F[j]=F.get(j,Q(0))+alpha
        else: P[j]=P.get(j,Q(0))+alpha
        E+=alpha; steps+=1
        fm=sum(F.values(),Q(0))
        assert E<=fm and sum((w*diff(x,ref) for A in (P,F) for x,w in A.items()),Q(0))<=mu+E
        assert steps<100000
    for p,w in F.items(): P[p]=P.get(p,Q(0))+w
    assert sum(P.values())==1 and max(diff(p,ref) for p in P)<=K
    assert E<=mu/(k+1)
    final=tuple(sum(w*load(a,b,p,dem,R)[i] for p,w in P.items()) for i in range(len(R)))
    assert all(x<=y+E for x,y in zip(final,initial))
    return P,E,steps


def boundary_prob(a,b,P):
    return {j:sum((w for p,w in P.items() if j in p),Q(0)) for j in range(a+1,b)}


def median(a,b,P):
    return tuple(j for j,w in boundary_prob(a,b,P).items() if w>=Q(1,2))


def split_block(a,b,ref,P,cuts):
    chunks=[]
    for l,r in intervals(a,b,cuts):
        A=defaultdict(Q)
        for p,w in P.items(): A[tuple(x for x in p if l<x<r)]+=w
        chunks.append((l,r,tuple(x for x in ref if l<x<r),dict(A)))
    return chunks


def mass_cuts(a,b,ref,P,k):
    z=Q(0); cuts=[]
    for j,w in boundary_prob(a,b,P).items():
        z+=1-w if j in ref else w
        if z>k: cuts.append(j); z=Q(0)
    return split_block(a,b,ref,P,cuts),len(cuts)


def changed(a,b,p,ref,dem,R):
    I=set(intervals(a,b,p)); J=set(intervals(a,b,ref))
    A=I-J; Z=J-I
    assert len(A)+len(Z)<=3*diff(p,ref)
    return (tuple(sum(dem[i,j]>=r for i,j in A) for r in R),
            tuple(sum(dem[i,j]>=r for i,j in Z) for r in R))


def reweight(blocks,rows):
    # rows(block index, partition) -> vector of exact integer observables.
    # Preserve every block normalization and these global observables.
    idx=[(i,p) for i,(a,b,ref,P) in enumerate(blocks) for p in P]
    weights=[blocks[i][3][p] for i,p in idx]
    z=[rows(i,p) for i,p in idx]
    dim=len(z[0]) if z else 0
    cols=[tuple(int(i==j) for j in range(len(blocks)))+tuple(zz) for (i,p),zz in zip(idx,z)]
    original=[sum((w*c[r] for w,c in zip(weights,cols)),Q(0)) for r in range(len(blocks)+dim)]
    pivots=0
    while len(idx)>len(blocks)+dim:
        A=[[Q(c[r]) for c in cols] for r in range(len(blocks)+dim)]
        n=len(idx); row=0; pc=[]
        for c in range(n):
            j=next((j for j in range(row,len(A)) if A[j][c]),None)
            if j is None: continue
            A[row],A[j]=A[j],A[row]
            d=A[row][c]; A[row]=[x/d for x in A[row]]
            for j in range(len(A)):
                if j!=row and A[j][c]:
                    d=A[j][c]; A[j]=[x-d*y for x,y in zip(A[j],A[row])]
            pc.append(c); row+=1
            if row==len(A): break
        f=next(i for i in range(n) if i not in pc)
        v=[Q(0)]*n; v[f]=Q(1)
        for r,c in enumerate(pc): v[c]=-A[r][f]
        t=min(w/(-d) for w,d in zip(weights,v) if d<0)
        weights=[w+t*d for w,d in zip(weights,v)]
        assert all(w>=0 for w in weights)
        keep=[i for i,w in enumerate(weights) if w]
        idx=[idx[i] for i in keep]; weights=[weights[i] for i in keep]; cols=[cols[i] for i in keep]
        pivots+=1
    assert [sum((w*c[r] for w,c in zip(weights,cols)),Q(0)) for r in range(len(blocks)+dim)]==original
    out=[(a,b,ref,{}) for a,b,ref,P in blocks]
    for (i,p),w in zip(idx,weights): out[i][3][p]=w
    assert all(sum(P.values())==1 for a,b,ref,P in out)
    return out,pivots


def uncertainty_sparsify(blocks,dem,R,m):
    V={(i,p):changed(a,b,p,ref,dem,R) for i,(a,b,ref,P) in enumerate(blocks) for p in P}
    A=[sum((w*V[i,p][0][r] for i,(a,b,ref,P) in enumerate(blocks) for p,w in P.items()),Q(0)) for r in range(len(R))]
    Z=[sum((w*V[i,p][1][r] for i,(a,b,ref,P) in enumerate(blocks) for p,w in P.items()),Q(0)) for r in range(len(R))]
    H=[a+z for a,z in zip(A,Z)]
    assert H[0]<=3*means(blocks)
    if H[0]==0: return blocks,0,Q(0)
    width=H[0]/m; bins=defaultdict(list)
    for r,h in enumerate(H):
        if h: bins[ceil(h/width)].append(r)
    assert len(bins)<=m
    pairs=[(rs[0],rs[-1]) for rs in bins.values()]
    def rows(i,p):
        a,z=V[i,p]
        return [v for s,t in pairs for v in (a[s],z[t])]
    new,piv=reweight(blocks,rows)
    before=mixload(blocks,dem,R); after=mixload(new,dem,R)
    assert all(y<=x+width for x,y in zip(before,after))
    fractional=[P for a,b,ref,P in new if len(P)>1]
    assert len(fractional)<=2*m and sum(map(len,fractional))<=4*m
    return new,piv,width


def compress(blocks,k,m):
    out=[]; frozen=[]; F=0; J=0
    for a,b,ref,P in blocks:
        if len(P)==1:
            frozen.append((a,b,ref,P)); continue
        common=set.intersection(*(set(p) for p in P)); union=set.union(*(set(p) for p in P)); var=union-common
        assert var<=set.union(*(set(p)^set(ref) for p in P))
        assert len(var)<=(k+4)*len(P)
        J+=len(var)
        for l,r,S,Qp in split_block(a,b,ref,P,tuple(sorted(common))):
            if len(Qp)==1: frozen.append((l,r,S,Qp)); continue
            atoms=(l,)+tuple(sorted(set.union(*(set(p) for p in Qp))))+(r,)
            F+=len(atoms)-1
            out.append((l,r,S,Qp,atoms))
    assert F<=2*J<=8*(k+4)*m
    return out,frozen,F


def atom_round(blocks,dem,R):
    """A15's arbitrary-atom rounding, used only after the new prephase."""
    frozen=[]; phases=pivots=0; initialF=None
    before=mixload(blocks,dem,R)
    while True:
        keep=[]
        for a,b,ref,P in blocks:
            if len(P)==1: frozen.append((a,b,ref,P))
            else: keep.append((a,b,ref,P))
        blocks=keep
        if not blocks: break
        atoms=[tuple(sorted(set.union(*(set(p) for p in P)))) for a,b,ref,P in blocks]
        F=sum(len(z)+1 for z in atoms)
        if initialF is None: initialF=F
        M=sum((w*(len(p)+1) for a,b,ref,P in blocks for p,w in P.items()),Q(0))
        v=min(M,F-M)
        if 4*v*v<=81*F:
            for (a,b,ref,P),z in zip(blocks,atoms):
                p=min(P,key=lambda p:(len(p),p)) if M<=F-M else z
                frozen.append((a,b,ref,{p:Q(1)}))
            break
        k=5 if 4*F<=441 else 6 if F<=169 else (isqrt(F)+1)//2
        assert k*k<F
        cc=[]; D=Q(0)
        for (a,b,ref,P),z in zip(blocks,atoms):
            options=[z[s::k] for s in range(k)] if len(z)+1>k else [()]
            def charge(cuts): return sum((w*len(set(cuts)-set(p)) for p,w in P.items()),Q(0))
            cuts=min(options,key=lambda c:(charge(c),c)); D+=charge(cuts)
            cc.extend(split_block(a,b,ref,P,cuts))
        assert D<=(F-M)/k
        h=mixload(cc,dem,R); width=h[0]/k
        bins={}
        for r,v in enumerate(h):
            if v: bins.setdefault(ceil(v/width),r)
        reps=list(bins.values()); assert len(reps)<=k
        def rows(i,p):
            a,b,ref,P=cc[i]; L=load(a,b,p,dem,R)
            return [L[r] for r in reps]
        blocks,piv=reweight(cc,rows); pivots+=piv; phases+=1
        after=mixload(blocks,dem,R)
        assert all(y<=x+width for x,y in zip(h,after))
        Fnext=sum(len(set.union(*(set(p) for p in P)))+1 for a,b,ref,P in blocks if len(P)>1)
        assert Fnext<=k*k
    final=mixload(frozen,dem,R)
    if initialF is not None:
        assert all(y<=x or 4*(y-x)**2<=81*initialF for x,y in zip(before,final))
    return frozen,phases,pivots


def run_trial(rng,n,ns,k,m,rare=False):
    # Hereditary demands: maximum of random interval pair scores and length.
    # Use nonzero singleton demands in half the trials, as allowed in theorem.
    dem={}; single=[rng.randrange(4) if rng.random()<.5 else 0 for _ in range(n)]
    # fill by increasing lengths to guarantee heredity
    for l in range(n): dem[l,l+1]=single[l]
    for d in range(2,n+1):
        for l in range(n-d+1):
            r=l+d; dem[l,r]=max(dem[l,r-1],dem[l+1,r],rng.randrange(9))
    R=tuple(range(10)); P=defaultdict(Q)
    ref0=tuple(j for j in range(1,n) if rng.random()<.4)
    raw=[]
    for i in range(ns):
        if rare: p=tuple(j for j in range(1,n) if ((j in ref0) != (rng.random()<(.02 if i%4 else .6))))
        else: p=tuple(j for j in range(1,n) if rng.random()<(i%5+1)/6)
        w=rng.randrange(1,20) if not rare or i%4 else 1
        raw.append((p,w))
    den=sum(w for p,w in raw)
    for p,w in raw: P[p]+=Q(w,den)
    P=dict(P); ref=median(0,n,P); blocks=[(0,n,ref,P)]
    U=means(blocks); old=mixload(blocks,dem,R)
    # Terminal support bound and pairwise variance.
    bd=boundary_prob(0,n,P); assert U==sum(min(w,1-w) for w in bd.values())
    p=min(P,key=lambda p:diff(p,ref)); lp=load(0,n,p,dem,R)
    assert all(x<=y+U+diff(p,ref) for x,y in zip(lp,old))
    best=min(P,key=lambda p:sum((w*diff(p,q) for q,w in P.items()),Q(0)))
    assert all(x<=y+2*sum(w*(1-w) for w in bd.values()) for x,y in zip(load(0,n,best,dem,R),old))
    chunks,D=mass_cuts(0,n,ref,P,k)
    assert D<=U/k and all(means([c])<=k for c in chunks)
    cc=[]; E=Q(0); steps=0
    for a,b,ref,P in chunks:
        P,e,s=cap_block(a,b,ref,P,k,dem,R); cc.append((a,b,ref,P)); E+=e; steps+=s
    assert E<=U/(k+1) and means(cc)<=U+E
    new,piv,width=uncertainty_sparsify(cc,dem,R,m)
    after=mixload(new,dem,R)
    assert all(y<=x+D+E+width for x,y in zip(old,after))
    compressed,frozen,F=compress(new,k,m)
    again=mixload(frozen+[(l,r,S,Qp) for l,r,S,Qp,_ in compressed],dem,R)
    assert again==after
    rounded,phases,piv2=atom_round([(l,r,S,Qp) for l,r,S,Qp,_ in compressed],dem,R)
    result=mixload(frozen+rounded,dem,R)
    # Exact combined bound with a rational part and one square root.
    a=Q(D)+E+width; b2=Q(81,4)*F
    assert all(y<=x+a or (y-x-a)**2<=b2 for x,y in zip(old,result))
    return steps,piv,F,D,phases,piv2


def arithmetic():
    # Fixed real-u bands are certified by convex quadratics.
    assert 81*480<=4*99**2 and 81*1040<=4*146**2
    for lo,hi,k,m,b in [(Q(19,2),Q(12),6,6,99),(Q(12),Q(17),9,10,146)]:
        a=Q(1,k)+Q(1,k+1)+Q(3,m)*(1+Q(1,k+1))
        assert all(a*u*u+b<=19*u for u in (lo,hi))
    assert Q(25,8)*17>=53
    for t in range(1,10001):
        U=Q(t,7)
        u2=U
        if U<=Q(19,2)**2: continue
        if U<=144: k,m=6,6
        elif U<=289: k,m=9,10
        else:
            k=isqrt(U.numerator//(4*U.denominator))
            while k*k*4<U: k+=1
            m=isqrt((9*U.numerator)//(16*U.denominator))
            while 16*m*m<9*U: m+=1
        a=U/k+U/(k+1)+3*U*(1+Q(1,k+1))/m
        # 19 sqrt(U) >= a + (9/2) sqrt(8(k+4)m)
        b2=Q(81,4)*8*(k+4)*m
        # square after moving mixed term: 361U >= a^2+b^2+2a sqrt(b^2)
        z=361*U-a*a-b2
        assert z>=0 and z*z>=4*a*a*b2


if __name__=='__main__':
    rng=Random(611207); totals=[0]*6
    # More cap-focused trials with heavy tails; smaller m forces true support pivots.
    for i in range(240):
        n=rng.randrange(8,81); ns=rng.randrange(3,14); k=rng.randrange(1,9); m=rng.randrange(1,5)
        v=run_trial(rng,n,ns,k,m,i%2==0)
        totals=[x+y for x,y in zip(totals,v)]
    arithmetic()
    print('PASS 240 exact uncertainty prephases, cap exchanges / pivots / residual atoms / cuts / residual phases / residual pivots:',totals,'; 10000 rational parameter checks')
