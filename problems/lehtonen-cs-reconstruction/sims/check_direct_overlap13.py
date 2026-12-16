#!/usr/bin/env python3
"""Literal weighted-slot checks for direct-overlap strong reconstruction.
All random choices are seeded; no external dependencies. Not a proof of the theorem.
"""
from collections import Counter, deque
from math import gcd
from functools import reduce
from random import Random
from itertools import product

STATS=Counter()


def state(pairs, assignment, side, order, k):
    m=[0]*k
    for j,c in enumerate(assignment):
        m[c]+=pairs[j][side]
    sig=tuple(assignment[j] for j in order if m[assignment[j]]==1)
    assert len(sig)==sum(x==1 for x in m)
    return m,sig


def fill(pairs,x,reserved,side=0):
    """Reserve specified slots and greedily fill the remaining actual slots."""
    cap=x[:]; ans=[None]*len(pairs)
    for j,c in reserved.items():
        assert ans[j] is None
        ans[j]=c;cap[c]-=pairs[j][side];assert cap[c]>=0
    for j in sorted(range(len(pairs)),key=lambda j:-pairs[j][side]):
        if ans[j] is not None:continue
        w=pairs[j][side]
        i=next((i for i,v in enumerate(cap) if v>=w),None)
        assert i is not None,(pairs,x,reserved,cap,j,w)
        cap[i]-=w;ans[j]=i
    assert not any(cap)
    return ans


def exchange(pairs,x,j,units,p,q,side=0,fixed=None):
    """Put j at p, equal-other-weight unit bundle at q, then exchange."""
    fixed={} if fixed is None else dict(fixed)
    assert j not in fixed and all(i not in fixed for i in units)
    assert len(set(units))==len(units) and all(pairs[i]==(1,1) for i in units)
    assert len(units)==pairs[j][1-side]
    res={**fixed,j:p,**{i:q for i in units}}
    a=fill(pairs,x,res,side)
    b=a[:];b[j]=q
    for i in units:b[i]=p
    o=[i for i,w in enumerate(pairs) if w[1-side]==1]
    assert state(pairs,a,1-side,o,len(x))==state(pairs,b,1-side,o,len(x))
    STATS['common_even_moves']+=1
    return a,b


def residue_path(d,gs,start,end):
    prev={start:None};Q=deque([start])
    while Q:
        v=Q.popleft()
        for g in gs:
            w=(v+g)%d
            if w not in prev:prev[w]=(v,g);Q.append(w)
    assert end in prev
    path=[]
    while end!=start:
        end,g=prev[end];path.append(g)
    return path[::-1]


def canonical(pairs,x,side=0,fixed=None):
    fixed={} if fixed is None else fixed
    L=max(max(w) for w in pairs);k=len(x)
    common=[i for i,w in enumerate(pairs) if w==(1,1) and i not in fixed]
    moves={}
    for j,(u,v) in enumerate(pairs):
        if u==v:continue
        a,b=pairs[j][side],pairs[j][1-side]
        g=abs(a-b)
        if g not in moves or min(a,b)<moves[g][0]:moves[g]=(min(a,b),max(a,b),j,a<b)
    if not moves:return x[:]
    h=min(m[0] for m in moves.values());D=reduce(gcd,moves,0)
    d=next(g for g,m in moves.items() if m[0]==h)
    active=[i for i,v in enumerate(x) if v>=h];assert active
    t=active[0];y=x[:]
    def move(p,q,g):
        nonlocal y
        a,b,j,small=moves[g];assert y[p]>=a and y[q]>=b
        aa,bb=exchange(pairs,y,j,common[:pairs[j][1-side]],p if small else q,q if small else p,side,fixed)
        order=[i for i,w in enumerate(pairs) if w[side]==1]
        yy,_=state(pairs,bb,side,order,k)
        expected=y[:];expected[p]+=g;expected[q]-=g
        assert yy==expected
        assert all((u==1)==(v==1) for u,v in zip(y,yy))
        y=yy
    for i in active:
        if i==t:continue
        while y[i]>=h+d:move(t,i,d)
    for i in active:
        if i==t:continue
        target=h+(y[i]-h)%D
        assert y[i]+y[t]>=2*L+d-1
        while y[i]<L:move(i,t,d)
        assert L<=y[i]<L+d
        for g in residue_path(d,moves,y[i]%d,target%d):
            move(i,t,g)
            while y[i]>=L+d:move(t,i,d)
        while y[i]>=h+d:move(t,i,d)
        assert y[i]==target
    STATS['common_canonical_paths']+=1
    return y


def composition(rng,n,r,low,high):
    x=[low]*r;n-=r*low
    while n:
        i=rng.choice([i for i,v in enumerate(x) if v<high]);x[i]+=1;n-=1
    return x


def good_cases(rng):
    for _ in range(160):
        r=rng.randint(2,7);l=rng.randrange(0,4);k=r+l;L=rng.randint(2,9)
        t=rng.randint(2,6);mass=rng.randint(2*t,L*t)
        a=composition(rng,mass,t,2,L);b=composition(rng,mass,t,2,L)
        C=r*(L-1)+1+l
        pairs=list(zip(a,b))+[(1,1)]*C;rng.shuffle(pairs)
        fixed=dict(zip(rng.sample([j for j,w in enumerate(pairs) if w==(1,1)],l),range(r,k)))
        N=sum(a for a,b in pairs)
        for _ in range(3):
            counts=[rng.choice([0,2,3,L,2*L]) for _ in range(r-1)]
            while sum(counts)>N-l-2:counts=[rng.choice([0,2,3]) for _ in range(r-1)]
            x=counts+[N-l-sum(counts)]+[1]*l
            aa=fill(pairs,x,fixed)
            y,_=state(pairs,aa,1,[i for i,w in enumerate(pairs) if w[1]==1],k)
            assert all((u==1)==(v==1) for u,v in zip(x,y))
            can1=canonical(pairs,x,0,fixed);can2=canonical(pairs,y,1,fixed);can3=canonical(pairs,x,1,fixed)
            assert can1==can2==can3
            STATS['fixed_singleton_cases']+=1
            STATS['fixed_singleton_slots']+=l
        STATS['good_pairings']+=1


def bad_move(pairs,x,sigma,j,orders,receiver,donor):
    """Select legal promotion recipient from ordered reservations, if needed."""
    k=len(x);v=pairs[j][1];d=v-1
    assert pairs[j]==(1,v) and x[donor]>=v
    common=[i for i,w in enumerate(pairs) if w==(1,1)]
    rank={j:i for i,j in enumerate(orders[0])}
    if receiver is None:
        assert sigma
        select=sorted([j]+common[:len(sigma)-1],key=rank.__getitem__)
        res=dict(zip(select,sigma));receiver=res[j]
        assert x[receiver]==1
        units=common[len(sigma)-1:len(sigma)-1+v]
        STATS['promotion_moves']+=1
    else:
        assert x[receiver]>=2
        select=sorted(common[:len(sigma)],key=rank.__getitem__)
        res=dict(zip(select,sigma));res[j]=receiver
        units=common[len(sigma):len(sigma)+v]
    assert len(units)==v and all(i not in res for i in units)
    res.update({i:donor for i in units});aa=fill(pairs,x,res)
    assert state(pairs,aa,0,orders[0],k)==(x,sigma)
    bb=aa[:];bb[j]=donor
    for i in units:bb[i]=receiver
    assert state(pairs,aa,1,orders[1],k)==state(pairs,bb,1,orders[1],k)
    y,s=state(pairs,bb,0,orders[0],k)
    expected=x[:];expected[receiver]+=d;expected[donor]-=d
    assert y==expected
    if y[donor]==1:STATS['new_singleton_moves']+=1
    STATS['order_preserving_even_moves']+=1
    return y,s


def bad_endpoint(pairs,x,sigma,j,orders,t):
    d=pairs[j][1]-1;k=len(x);y=x[:];s=sigma
    target=[0 if not v else 1+(v-1)%d for v in x]
    for i in range(k):
        if i==t or not y[i]:continue
        while y[i]>target[i]:y,s=bad_move(pairs,y,s,j,orders,t,i)
    while s:y,s=bad_move(pairs,y,s,j,orders,None,t)
    assert all(y[i]==(target[i] if target[i]!=1 else d+1) for i in range(k) if i!=t)
    assert y[t]>=2 and not s
    return y


def bad_cases(rng):
    for _ in range(160):
        k=rng.randint(2,9);B=rng.randint(2,9);d=rng.randrange(1,B)
        L=2*B;C=k*(L-1)+1
        pairs=[(1,1+d),(1+d,1)]
        for _ in range(rng.randint(0,5)):
            a,b=rng.randint(1,L),rng.randint(1,L);pairs.extend([(a,b),(b,a)])
        pairs += [(1,1)]*C;rng.shuffle(pairs);j=pairs.index((1,1+d))
        orders=[[i for i,w in enumerate(pairs) if w[s]==1] for s in range(2)]
        for o in orders:rng.shuffle(o)
        N=sum(a for a,b in pairs)
        for _ in range(4):
            x=[rng.choice([0,1,1,2,d+1,2*d+1]) for _ in range(k-1)]
            if sum(x)>N-2:x=[1]*(k-1)
            x.append(N-sum(x));rng.shuffle(x)
            sing=[i for i,v in enumerate(x) if v==1];rng.shuffle(sing)
            t=max(range(k),key=x.__getitem__);y=bad_endpoint(pairs,x,tuple(sing),j,orders,t)
            t2=next((i for i,v in enumerate(y) if i!=t and v>=2),None)
            if t2 is not None:
                # Explicitly transfer reservoir mass to another reservoir.
                target=1+(x[t]-1)%d
                if target==1:target=d+1
                yy=y[:];s=()
                while yy[t]>target:yy,s=bad_move(pairs,yy,s,j,orders,t2,t)
                assert not s and yy[t]==target
                zz=bad_endpoint(pairs,yy,(),j,orders,t2)
                assert zz==yy
                STATS['reservoir_changes']+=1
            STATS['unit_mismatch_profiles']+=1
        STATS['unit_mismatch_pairings']+=1


def tune_cases(rng):
    for _ in range(600):
        k=rng.randint(2,10);B=rng.randint(2,20);d=rng.randrange(1,B)
        u=rng.randint(1,2*B);v=rng.randint(1,B*B)
        if v==u:v+=1
        pairs=[(u,v),(v,u)]+[(1,1)]*(k*(2*B-1)+1)
        for _ in range(rng.randrange(5)):
            a,b=rng.randint(1,2*B),rng.randint(1,B*B);pairs.extend([(a,b),(b,a)])
        N=sum(a for a,b in pairs);j=0;common=[i for i,w in enumerate(pairs) if w==(1,1)]
        support=rng.sample(range(k),rng.randint(2,k));p,q=support[:2]
        residues={i:rng.randrange(d) for i in support};residues[p]=(N-sum(residues[i] for i in support if i!=p))%d
        aa=[None]*len(pairs)
        for i,w in enumerate(pairs):
            if w!=(1,1):aa[i]=p
        units=common[:u]
        for i in units:aa[i]=q
        pos=u;counts=[0]*k
        for i,c in enumerate(aa):
            if c is not None:counts[c]+=pairs[i][1]
        for i in support:
            z=(residues[i]-counts[i])%d
            if not counts[i] and not z:z=d
            for j2 in common[pos:pos+z]:aa[j2]=i
            pos+=z;counts[i]+=z
        assert pos<=len(common) and (len(common)-pos)%d==0
        for i in common[pos:]:aa[i]=p
        order=[[i for i,w in enumerate(pairs) if w[s]==1] for s in range(2)]
        x,_=state(pairs,aa,1,order[1],k)
        assert all(x[i]%d==residues[i] for i in support) and all((x[i]>0)==(i in support) for i in range(k))
        bb=aa[:];bb[0]=q
        for i in units:bb[i]=p
        assert state(pairs,aa,0,order[0],k)[0]==state(pairs,bb,0,order[0],k)[0]
        y,_=state(pairs,bb,1,order[1],k)
        x[p]-=v-u;x[q]+=v-u
        assert x==y and all((y[i]>0)==(i in support) for i in range(k))
        STATS['residue_tuning_cases']+=1
        if v>2*B:STATS['large_joint_weight_cases']+=1


def run():
    rng=Random(131320261207)
    good_cases(rng);bad_cases(rng);tune_cases(rng)
    print(dict(sorted(STATS.items())))


if __name__=='__main__':run()
