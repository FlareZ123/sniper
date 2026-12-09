#!/usr/bin/env python3
"""Exact diagnostics for the rooted unicyclic reduction and bonus seam.
Run from sims/ beside partial_sun_agent21.py. No floating point or solver.
"""
from collections import Counter
from itertools import product
from random import Random
from partial_sun_agent21 import optimum, tight_cycle, cells


def subsets(a):
    s=a
    while True:
        yield s
        if s==0:return
        s=(s-1)&a


def exact(N, ground, costs):
    # N is the list of row bitmasks; allow arbitrary nonnegative row costs.
    if not ground:return 0,0
    rows=[(M&ground,c) for M,c in zip(N,costs) if (M&ground).bit_count()>c]
    L=max(S.bit_count() for S in subsets(ground) if all((S&M).bit_count()<=c for M,c in rows))
    dp={0:0}
    for M,c in rows:
        for U,d in tuple(dp.items()):
            V=U|M;v=d+c
            if v<dp.get(V,10**9):dp[V]=v
    W=min(d+(ground&~U).bit_count() for U,d in dp.items())
    return W,L


def rooted_diagnostic(rng,count=150):
    # Cycles of length 7..10, with random rooted forests of total order <=16.
    stats=Counter()
    for it in range(count):
        n=rng.randrange(7,11); m=n+rng.randrange(1,17-n)
        N=[1<<i for i in range(m)];owner=list(range(n));parent=[None]*n
        def edge(u,v):N[u]|=1<<v;N[v]|=1<<u
        for i in range(n):edge(i,(i+1)%n)
        for v in range(n,m):
            u=rng.randrange(v);parent.append(u);owner.append(owner[u]);edge(u,v)
        B=[];D=[];E=[]
        for r in range(n):
            BB=DD=EE=0
            for t in range(n,m):
                if parent[t]!=r:continue
                sub=1<<t
                for v in range(t+1,m):
                    if parent[v] is not None and sub>>parent[v]&1:sub|=1<<v
                ids=[i for i in range(m) if sub>>i&1]
                rows=[N[i]&sub for i in ids];cost=[2]*len(ids)
                b,l=exact(rows,sub,cost);assert b==l
                d,l=exact(rows,sub^(1<<t),cost);assert d==l
                cost[ids.index(t)]=1
                bb,l=exact(rows,sub,cost);assert bb==l
                dd,l=exact(rows,sub^(1<<t),cost);assert dd==l
                assert b-d in (0,1) and b-bb in (0,1) and d-dd in (0,1)
                assert d-dd==0 or bb==dd
                if b==bb:assert d==dd
                BB+=b;DD+=d;EE+=b-bb
            B.append(BB);D.append(DD);E.append(EE)
        d=[b-z for b,z in zip(B,D)]
        a=[max(2-z,0) for z in d]
        off=sum(B)-sum(max(z-2,0) for z in d)
        ground=sum(1<<i for i,e in enumerate(E) if e==0)
        rows=[N[i]&((1<<n)-1) for i in range(n)]
        w,l=exact(rows,ground,a);W,L=exact(N,(1<<m)-1,[2]*m)
        assert (W,L)==(off+w,off+l),(it,N,d,E,(W,L),(off+w,off+l))
        assert W-L in (0,1)
        stats['rooted graphs']+=1;stats['rooted gap one']+=W>L
        if 0 in a or any(e and c==2 for e,c in zip(E,a)) or any(E[i] and E[(i+1)%n] for i in range(n)):
            assert W==L;stats['zero-gap reduction']+=1
    return stats


def arcs_for(T):
    n=len(T);H=[i for i,t in enumerate(T) if t!=2];m=len(H);idx={v:i for i,v in enumerate(H)}
    A={(j,1):(1,-1) for j in range(m)}
    for i,t in enumerate(T):
        Q=[idx[j%n] for j in (i-1,i,i+1) if j%n in idx]
        for k in range(len(Q)):
            for d in range(1,len(Q)-k+1):
                assert Q[k:k+d]==[(Q[k]+v)%m for v in range(d)]
                a=2-int(t!=0);key=(Q[k],d)
                if key not in A or a<A[key][0]:A[key]=(a,i)
    E=[(j,d,a,i) for (j,d),(a,i) in A.items()]
    return H,E


def certificate(T):
    n=len(T);V,E=arcs_for(T);m=len(V)
    p,x=optimum(m,E)
    if p%6==0:return p,None
    if len(set(T))==1:return p,None # established bare/full-sun certificates
    assert p%6==3,(T,p)
    C=tight_cycle(m,E,x);assert sum(e[1] for e in C)==2*m
    H=[j for j in range(m) if x[j]==3];r=len(H);assert r>=5 and r%2
    S=[]
    for i,h in enumerate(H):
        hh=H[(i+1)%r]
        ec=[e for e in C if {h,hh}<=cells(e,m)]
        assert len(ec)==1;S.append(ec[0])
    assert all((V[H[(i+1)%r]]-V[H[i]])%n in (1,2) for i in range(r))
    def partner(i):
        q=[j for j in range(r) if j!=i and len(cells(S[i],m)&(cells(S[j],m)-set(H)))]
        assert len(q)<=1
        return q[0] if q else None
    mono=[i for i in range(r) if partner(i) is None]
    assert len(mono)%2
    cheap=next((i for i in mono if S[i][2]==1),None)
    paired=False
    if cheap is not None:
        i=cheap;j=(i+1)%r;k=(i+2)%r
        seam=j
        if S[j][2]==2 and partner(j) is not None:
            assert partner(j)==k;paired=True
    else:
        i=mono[0];assert S[i][2]==2
        for _ in range(r):
            j=(i+1)%r;k=(i+2)%r
            if S[j][2]==1:seam=j;break
            assert partner(j)==k
            t=next(t for t in cells(S[i],m) if x[t]==6)
            # Moving the extension of S[j] to the full position of S[i].
            center=V[H[j]]
            assert V[t]==(center-1)%n and V[H[k]]==(center+1)%n and T[center]==0
            assert H[j]==(t+1)%m and H[k]==(t+2)%m
            S[j]=(t,3,2,center);assert partner(k) is None;i=k
        else:raise AssertionError(('no cheap edge',T))
    # Canonical graph: type 0 bare, 1 one leaf, 2 two-edge path.
    N=[{(i-1)%n,i,(i+1)%n}|({n+i} if T[i] else set()) for i in range(n)]
    for i,t in enumerate(T):
        if t==1:N.append({i,n+i})
        if t==2:N.extend([{i,n+i,2*n+i},{n+i,2*n+i}])
    leaf={n+i for i,t in enumerate(T) if t==1};mid={n+i for i,t in enumerate(T) if t==2};tip={2*n+i for i,t in enumerate(T) if t==2};ground=set(range(n))|leaf|mid|tip
    def data(seam,extra=None):
        left=(seam-1)%r;right=seam
        assert cells(S[left],m)&cells(S[right],m)=={H[seam]}
        chosen=[S[(seam+1+2*j)%r] for j in range((r-1)//2)]
        used=set().union(*(cells(e,m) for e in chosen));assert all(x[t] or t in used for t in range(m))
        F={e[3] for e in chosen};assert len(F)==len(chosen) and -1 not in F
        if extra is not None:F.add(extra)
        # Unchosen type-2 centers are their middle, not their root.
        centers=set(F)|{n+i for i,t in enumerate(T) if t==2 and i not in F}
        U=set(V)-set().union(*(N[i] for i in F))
        U|={n+i for i,t in enumerate(T) if t==1 and i not in F}
        U|={2*n+i for i,t in enumerate(T) if t==2 and i in F}
        assert 2*len(centers)+len(U)==sum(T)+(p+5)//6
        covered=set().union(*(N[c] if c<n else {c,c-n,c+n} for c in centers))
        assert ground<=covered|U and U.isdisjoint(covered)
        return centers,U
    centers,U=data(seam);h=V[H[seam]];assert h in U
    fixed=U-{h};flex={h};witness=[]
    def pay(e):
        if e[2]==2:
            t=V[next(t for t in cells(e,m) if x[t]==6)];assert t in fixed;witness.append(t)
        else:
            c=e[3];assert T[c] in (1,2)
            if T[c]==1:
                assert n+c in fixed;witness.append(n+c)
            else:
                cc,uu=data(seam,c);assert len(cc)==len(centers) and uu==fixed|{2*n+c};flex.add(2*n+c)
    if paired:
        # Two neighboring expensive edges can exchange; one uncovered half mark moves across them.
        cc,uu=data((seam+2)%r);alt=V[H[(seam+2)%r]]
        assert len(cc)==len(centers) and uu==fixed|{alt};flex.add(alt)
        pay(S[(seam-1)%r])
    else:
        pay(S[(seam-1)%r]);pay(S[seam])
    W=flex|set(witness);assert len(W)>=3 and not (set(witness)&flex)
    assert all(len(W&Q)<=2 for Q in N),(T,seam,W)
    # Connectivity of the group on flexible slot and the fixed witness slots.
    slots=[flex]+[{j} for j in witness];seen={0}
    while True:
        before=len(seen)
        for i in tuple(seen):
            for j in range(len(slots)):
                if any(Q&slots[i] and Q&slots[j] for Q in N):seen.add(j)
        if len(seen)==before:break
    assert len(seen)==len(slots)
    return p,'paired-exchange' if paired else 'clean-seam'


def necklace_diagnostic(max_n=10):
    stats=Counter()
    for n in range(7,max_n+1):
        local=Counter()
        for T in product(range(3),repeat=n):
            if T!=min(T[j:]+T[:j] for j in range(n)):continue
            ground=sum(1<<i for i,t in enumerate(T) if t!=2)
            N=[(1<<i)|(1<<((i-1)%n))|(1<<((i+1)%n)) for i in range(n)]
            w,l=exact(N,ground,[2-int(t!=0) for t in T]);local['necklaces']+=1
            if any(T[i]==T[(i+1)%n]==2 for i in range(n)):
                assert w==l;local['adjacent deleted roots']+=1;continue
            p,kind=certificate(T)
            assert w==(p+5)//6 and l==p//6,(T,w,l,p)
            if kind:local[kind]+=1
            elif p%6:local['constant nonintegral']+=1
            else:local['integral']+=1
        print(n,dict(local),flush=True);stats.update(local)
    return stats


if __name__=='__main__':
    print('ROOTED',dict(rooted_diagnostic(Random(211163))),flush=True)
    print('PASS',dict(necklace_diagnostic()),flush=True)
