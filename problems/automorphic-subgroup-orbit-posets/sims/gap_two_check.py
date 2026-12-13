#!/usr/bin/env python3
"""Independent exact regression of all primitive pair morphism residue tables.

No numerical tolerances. An actual homomorphism of cyclic-coordinate ambient
p-groups is enumerated by the images of their ambient basis elements; the
subgroup is tested on its generators against the exact target subgroup.
This is finite corroboration of the general proof, not a proof of arbitrary b.
"""
from itertools import product


def blocks(b):
    a=b+2
    return ([('P',u,0) for u in range(a+1)]
            +[('Q',0,v) for v in range(b+1)]
            +[('E',u,v) for u in range(2,b+2) for v in range(u-1)])


def model(p,b,obj):
    a=b+2
    tag,u,v=obj
    high=tag!='Q'; low=tag!='P'
    exps=([a] if high else [])+([b] if low else [])
    if tag=='P':
        gens=[(p**(a-u),)] if u else []
    elif tag=='Q':
        gens=[(p**(b-v),)] if v else []
    else:
        gens=[(p**(a-u),p**(a-u-1))]+([(0,p**(b-v))] if v else [])
    mods=[p**e for e in exps]
    H={tuple(0 for _ in exps)}
    for g in gens:
        cyc={tuple(k*x%m for x,m in zip(g,mods)) for k in range(max(mods))}
        H={tuple((x+y)%m for x,y,m in zip(h,c,mods)) for h in H for c in cyc}
    return exps,gens,mods,H


def predicted(p,src,tgt):
    S,u,v=src; T,U,V=tgt
    hasA=S!='Q' and T!='Q'
    hasD=S!='P' and T!='P'
    vals=set()
    for A,D in product(range(p),repeat=2):
        if (not hasA and A) or (not hasD and D): continue
        if A:
            if T=='P' and u>U: continue
            if T=='E' and S=='P' and u>V+1: continue
            if T=='E' and S=='E' and u>U: continue
        if D:
            if T=='Q' and S=='Q' and v>V: continue
            if T=='Q' and S=='E' and u-1>V: continue
            if T=='E' and v>V: continue
        if S==T=='E' and u-1>V and A!=D: continue
        vals.add((A,D))
    return vals


def actual(p,b,src,tgt):
    se,sg,_,_=model(p,b,src)
    te,_,tm,tH=model(p,b,tgt)
    a=b+2
    cols=[list(product(*(range(0,m,p**max(t-e,0)) for t,m in zip(te,tm)))) for e in se]
    observed=set()
    for images in product(*cols):
        if all(tuple(sum(g[k]*images[k][j] for k in range(len(se)))%m
                     for j,m in enumerate(tm)) in tH for g in sg):
            A=images[se.index(a)][te.index(a)]%p if a in se and a in te else 0
            D=images[se.index(b)][te.index(b)]%p if b in se and b in te else 0
            observed.add((A,D))
    return observed


def main():
    n=0
    for p,b in [(2,1),(3,1),(2,2),(3,2),(2,3)]:
        ts=blocks(b)
        for s,t in product(ts,repeat=2):
            x,y=actual(p,b,s,t),predicted(p,s,t)
            assert x==y,(p,b,s,t,x,y)
            n+=1
        print(f'p={p}, b={b}: all {len(ts)**2} primitive source-target tables agree',flush=True)
    print(f'{n} complete residue tables checked')

if __name__=='__main__': main()
