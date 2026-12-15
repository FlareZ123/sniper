#!/usr/bin/env python3
"""Finite certificates for optimal binary geometries of rank 2^k-1.
Rank-one repairs preserve every current column rank and increase a chosen rank.
Not asserted to terminate in every rank; only explicit verified outputs count.
"""
import argparse,json,random,time

from grid_repair75 import Field, field_poly, RowSpace, lin_solve, xsum

def repair(k,m,seed,holes=(),max_restarts=10,verbose=False):
    d=1<<k;r=d-1;h=r-k;F=Field(field_poly(h));holes=set(holes)
    assert 0 not in holes and all(0<t<d for t in holes) and xsum(holes)==0
    remaining=[t for t in range(1,d) if t not in holes]
    if not remaining:m=1
    rng=random.Random(seed)
    def independent(ts):
        piv={}
        for t in ts:
            while t:
                j=t.bit_length()-1
                if j in piv:t^=piv[j]
                else:piv[j]=t;break
            if not t:return False
        return True
    def make_groups():
        for _attempt in range(1000):
            groups=[[0]+sorted(holes)]+[[] for _ in range(m-1)]
            order=list(remaining);rng.shuffle(order)
            if order:groups[1].append(order.pop())
            for t in order:
                options=[u for u in range(1,m) if len(groups[u])<k and independent(groups[u]+[t])]
                if not options:break
                z=min(len(groups[u]) for u in options);u=rng.choice([u for u in options if len(groups[u])==z]);groups[u].append(t)
            else:
                b=[0]*d
                for u,ts in enumerate(groups):
                    for t in ts:b[t]=u
                return groups,b
        raise RuntimeError("No independent group partition in search budget")
    # Test only the exceptional finite block and the ordinary column u=1.
    # The latter is denoted by m (its label does not affect its values).
    colors=range(m+1)
    target_rank=lambda u:(max(0,len(remaining)-1) if u==0 else r)
    factor=lambda u,c:1 if u==m else u^c
    for restart in range(max_restarts):
        groups,b=make_groups()
        a=[rng.getrandbits(h) for _ in range(d)]
        a[0]=0
        if m>1:
            j=groups[1][0];a[j]=0
            a[j]=xsum(F.mul(x,c) for x,c in zip(a,b))
        a[0]=xsum(a)
        if not all(a):continue
        def columns(u):return [0 if u==0 and (t==0 or t in holes) else t|(F.mul(a[t],factor(u,b[t]))<<k) for t in range(d)]
        spaces=[RowSpace(columns(u),r) for u in colors]
        total=sum(target_rank(u)-spaces[u].rank for u in colors)
        if verbose:print(f'k={k} m={m} restart={restart} initial deficit={total}',flush=True)
        while total:
            target=next(u for u in colors if spaces[u].rank<target_rank(u))
            found=False
            for c,ts in enumerate(groups):
                ct=factor(target,c)
                if not ct:continue
                for ii,i in enumerate(ts):
                    for j in ts[ii+1:]:
                        p=(1<<i)|(1<<j)
                        if spaces[target].solve(p) is not None:continue
                        normals=[]
                        for u in colors:
                            if u==target:continue
                            cu=factor(u,c)
                            if not cu:continue
                            ell=spaces[u].solve(p)
                            if ell is not None:normals.append(F.adjoint(cu,ell>>k))
                        for ell in spaces[target].null:
                            normal=F.adjoint(ct,ell>>k)
                            delta=lin_solve(normals,normal,h,{a[i],a[j]})
                            if delta is None:continue
                            oldr=[s.rank for s in spaces]
                            a[i]^=delta;a[j]^=delta
                            spaces=[RowSpace(columns(u),r) for u in colors]
                            assert all(s.rank>=oldr[u] for u,s in enumerate(spaces))
                            assert spaces[target].rank>oldr[target]
                            total=sum(target_rank(u)-spaces[u].rank for u in colors)
                            if verbose:print(f'  repaired {target}: deficit={total}',flush=True)
                            found=True;break
                        if found:break
                    if found:break
                if found:break
            if not found:break
        if not total:
            return dict(k=k,m=m,field_poly=hex(F.f),a=[hex(x) for x in a],b=b,seed=seed,restart=restart,holes=sorted(holes))
        if verbose:print('stalled; trying fresh initial point',flush=True)
    raise RuntimeError('Repair search stalled in all restarts')

def main():
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('--m',type=int);p.add_argument('--seed',type=int,default=7520261215);p.add_argument('--orbits',required=True);p.add_argument('--out',required=True);args=p.parse_args()
    d=1<<args.k;m=args.m or 1<<((d+args.k-1)//args.k+1-1).bit_length()
    start=time.monotonic();cs=[]
    with open(args.orbits) as f:
        for line in f:
            index,mask,size=map(int,line.split());holes=[t for t in range(1,32) if mask>>t&1]
            z=repair(args.k,m,args.seed^index,holes);z.update(index=index,orbit_size=size)
            cs.append(z)
            if len(cs)%20==0:print(f'PASS {len(cs)} cases',flush=True)
    with open(args.out,'w') as f:json.dump(cs,f,separators=(',',':'));f.write('\n')
    print(f'PASS: {len(cs)} certificates, elapsed={time.monotonic()-start:.3f}s')
if __name__=='__main__':main()
