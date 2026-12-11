"""Exact constructor/checker for Lau 2407.14113v2 Conjecture 3.1(b).
The proof uses a compressed incidence plan for enormous graphs. Literal mode
materializes labels and incidence blocks for small enough parameters.
"""
from dataclasses import dataclass
from collections import Counter, defaultdict


def params(r,t,H):
    d=r+(3-r)%4; q=d+1; k=t-1
    assert d>=r>=3 and t>=2 and k*d<=H<k*d+2*(d-1)
    E=4*H+4+2*q*(H+1)
    R=2*H+H*E+r+1
    Q0=R*H*(H-1); m0=R*d*(H-1)
    L=3**(k-1)
    a=[L-3**(k-1-j) for j in range(1,k)]+[L]
    C=H+2*q*2**L
    U=2*m0+2**(L+1)+3
    n0=max(4*(Q0+k+H),2*H*H*C*max(q,U))+1
    return d,q,k,E,R,Q0,m0,L,a,C,U,n0


def iroot(x,e):
    if e==1:return x
    lo=0; hi=1<<((x.bit_length()+e-1)//e)
    while lo+1<hi:
        m=(lo+hi)//2
        if m**e<=x:lo=m
        else:hi=m
    return hi if hi**e<=x else lo


def subset(H,d,s,a):
    """Translated d-subset containing hubs a and a+s modulo H."""
    base=[0,s]+[u for u in range(1,H) if u!=s][:d-2]
    assert len(base)==d
    return tuple((u+a)%H for u in base)


@dataclass
class Plan:
    r:int; t:int; mu:int; H:int; d:int; q:int; Q:int; N:int; S:int
    R:int; Q0:int; groups:list; extras:list; degrees:list; weights:list
    exceptions:dict; reserved_indices:set; n:int; n0:int
    sep:bool; max_error:int; ideal_count:int; unit_count:int


def build(r,t,mu,require_separation=True):
    d=r+(3-r)%4; k=t-1
    H=k*d+(1-mu-k*d)%(2*(d-1))
    d,q,k,E,R,Q0,m0,L,a,C,U,n0=params(r,t,H)
    Q=(mu+H-1)//(2*(d-1)); N=H+2*q*Q; S=N+H+1
    assert mu==2*(d-1)*Q-H+1 and Q>=Q0+H+1
    n=iroot(Q,L)
    groups=[list(range(H-(k-1)*d))]
    for _ in range(k-1):groups.append(list(range(groups[-1][-1]+1,groups[-1][-1]+d+1)))
    extras=[n**x for x in a[:-1]]
    extras.append(Q-Q0-sum(extras)); assert min(extras)>=0
    cnt=[m0]*H
    for g,M in zip(groups,extras):
        c,s=divmod(d*M,len(g))
        for i,u in enumerate(g):cnt[u]+=c+(i<s)
    deg=[2*x for x in cnt]
    w=[u+1+S*cnt[u] for u in range(H)]
    exc={}; used=set(); used_copy=defaultdict(int)
    def reserve(u,v,action,b=None):
        assert u!=v
        s=(v-u)%H; key0=(s,u); j=used_copy[key0]; used_copy[key0]+=1
        assert j<R
        key=(s,u,j); assert key not in exc
        assert {u,v}<=set(subset(H,d,s,u))
        exc[key]=(action,b)
        return key
    # Correct each class total modulo its size using +1 vertex-edge swaps.
    means=[]
    for g in groups:
        correction=(-sum(w[u] for u in g))%len(g)
        for _ in range(correction):
            reserve(g[0],g[1],('adjust',g[0])); w[g[0]]+=1
        A=sum(w[u] for u in g)//len(g); means.append(A)
        assert sum(w[u] for u in g)==A*len(g)
        assert all(abs(w[u]-A)<=S+2*H for u in g)
    # Compute ideal transfers from a copy of the deviation vector. The actual
    # transfers use the closest unreserved member of the arithmetic grid.
    ideal_count=0; maxerr=0
    for g,A in zip(groups,means):
        delta={u:w[u]-A for u in g}
        while any(delta.values()):
            donor=next(u for u in g if delta[u]>0)
            rec=next(u for u in g if delta[u]<0)
            D=min(delta[donor],-delta[rec]); assert 1<=D<=S+2*H
            delta[donor]-=D;delta[rec]+=D
            u0=max(1,min(Q,(D+2)//(2*q)))
            cand=(u for u in range(max(1,u0-H),min(Q,u0+H)+1) if Q-u not in used)
            u=min(cand,key=lambda u:abs(2*q*u-2-D))
            b=Q-u; used.add(b)
            actual=2*q*u-2; err=abs(actual-D)
            assert err<=E
            maxerr=max(maxerr,err);ideal_count+=1
            reserve(donor,rec,('large',donor,rec),b)
            w[donor]-=actual;w[rec]+=actual
    assert ideal_count<=H-k
    mass=sum(max(0,w[u]-A) for g,A in zip(groups,means) for u in g)
    assert mass<=H*E
    # Exact corrections, one positive deviation unit at a time.
    unit_count=0
    for g,A in zip(groups,means):
        while any(w[u]!=A for u in g):
            donor=next(u for u in g if w[u]>A)
            rec=next(u for u in g if w[u]<A)
            reserve(donor,rec,('unit',donor,rec))
            w[donor]-=1;w[rec]+=1;unit_count+=1
    assert unit_count==mass and len(exc)<R
    assert sum(extras)+Q0==Q and sum(deg)==2*d*Q
    assert all(len(set(w[u] for u in g))==1 for g in groups)
    lo=[min((deg[u]+1)*(deg[u]+2) for u in g) for g in groups]
    hi=[max((deg[u]+1)*N for u in g) for g in groups]
    sep=lo[0]>2*q*N and all(lo[j+1]>2*hi[j] for j in range(k-1))
    if n>=n0:assert sep
    if require_separation:assert sep,(r,t,mu,n,n0)
    if sep:
        assert len(set(w+[q*S//2]))==t
        assert all(x>q*S//2 for x in w)
    return Plan(r,t,mu,H,d,q,Q,N,S,R,Q0,groups,extras,deg,w,exc,used,n,n0,sep,maxerr,ideal_count,unit_count)


def literal(p):
    """Check every vertex/edge label of a reasonably small constructed graph."""
    H,d,q,Q,N,S,R=p.H,p.d,p.q,p.Q,p.N,p.S,p.R
    assert Q<200000
    seen=bytearray(N+1)
    def mark(x):
        assert 1<=x<=N and not seen[x],x
        seen[x]=1
    w=list(range(1,H+1)); deg=[0]*H; pairs=set(); blocks=0
    for x in w:mark(x)
    pool=(b for b in range(Q) if b not in p.reserved_indices)
    def do_block(key,neigh):
        nonlocal blocks
        assert len(neigh)==len(set(neigh))==d
        action,b=p.exceptions.get(key,(None,None))
        if b is None:b=next(pool)
        x=H+1+q*b
        first=[x+i if i%4 in (0,3) else S-x-i for i in range(q)]
        second=[S-z for z in first]
        if action and action[0]=='adjust':fixed={1:None,2:action[1]};swap=(1,2)
        elif action and action[0]=='large':fixed={1:action[1],0:action[2],3:None};swap=(1,0)
        elif action and action[0]=='unit':fixed={1:action[1],2:action[2],3:None};swap=(1,2)
        else:fixed={3:None};swap=None
        fixed_values=set(fixed.values()); assert len(fixed_values)==len(fixed)
        assert all(v is None or v in neigh for v in fixed_values)
        rest=iter(u for u in neigh if u not in fixed_values)
        pos=[fixed[i] if i in fixed else next(rest) for i in range(q)]
        assert pos.count(None)==1 and set(pos)==set(neigh)|{None}
        if swap:
            a,b=swap;first[a],first[b]=first[b],first[a]
        for row in (first,second):
            assert sum(row)==q*S//2
            for u,z in zip(pos,row):
                mark(z)
                if u is not None:w[u]+=z;deg[u]+=1
        blocks+=1
    for s in range(1,H):
        for a in range(H):
            neigh=subset(H,d,s,a)
            pairs.add(tuple(sorted((a,(a+s)%H))))
            for i in range(R):do_block((s,a,i),neigh)
    assert len(pairs)==H*(H-1)//2 and 2*R>=p.r
    for j,(g,M) in enumerate(zip(p.groups,p.extras)):
        for i in range(M):
            neigh=tuple(g[(d*i+b)%len(g)] for b in range(d))
            do_block((0,j,i),neigh)
    assert blocks==Q and all(seen[1:])
    assert deg==p.degrees and w==p.weights
    assert 2*d*Q-(H+2*Q)+1==p.mu
    assert next(pool,None) is None


if __name__=='__main__':
    cases=0; literals=0; mx=[0,0,0]
    # Every residue for several r,t; a huge exact separation witness per residue.
    for r,t in [(3,2),(3,3),(3,4),(4,2),(4,3),(7,4),(8,3),(10,5)]:
        d=r+(3-r)%4;k=t-1
        for H in range(k*d,k*d+2*(d-1)):
            *_,L,a,C,U,n0=params(r,t,H)
            Q=n0**L+H+1
            mu=2*(d-1)*Q-H+1
            p=build(r,t,mu)
            assert p.H==H and p.sep
            mx=[max(mx[0],p.max_error),max(mx[1],p.ideal_count),max(mx[2],p.unit_count)]
            cases+=1
    # Literal tests exercise all three swap types and exact label permutations.
    for t in (2,3):
        r=3;d=3;k=t-1
        for H in range(k*d,k*d+2*(d-1)):
            _,_,_,_,_,Q0,*_=params(r,t,H)
            Q=2*Q0+500+H
            mu=2*(d-1)*Q-H+1
            p=build(r,t,mu,require_separation=False)
            literal(p);literals+=1
            print('literal',r,t,H,'Q',Q,'transfers',p.ideal_count,p.unit_count,'separated',p.sep)
    print(cases,'compressed all-residue cases PASS;',literals,'literal graph labelings PASS; max error, ideal count, unit count',mx)
