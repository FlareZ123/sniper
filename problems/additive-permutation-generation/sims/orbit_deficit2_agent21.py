"""Finite diagnostics for the shifted-orbit near-perfect injection.
All coordinates are literal integers. No probabilistic approximation.
"""
from collections import Counter, defaultdict
from itertools import product
import argparse, random


def perfect(n):
    r=(n-1)//2
    labels=list(range(-r,r+1))
    def dfs(i,B,C,es):
        if i==n:
            yield tuple(es); return
        x=labels[i]
        for y in B:
            z=-x-y
            if z in C:
                yield from dfs(i+1,B-{y},C-{z},es+[(x,y,z)])
    return dfs(0,set(labels),set(labels),[])


def random_perfect(n,rng):
    r=(n-1)//2; I=set(range(-r,r+1))
    def dfs(A,B,C,es):
        if not A: return tuple(es)
        opts=[(len(B & {-x-z for z in C}),x) for x in A]
        v,x=min(opts)
        if not v: return None
        cand=list(B & {-x-z for z in C});rng.shuffle(cand)
        for y in cand:
            z=-x-y
            ans=dfs(A-{x},B-{y},C-{z},es+[(x,y,z)])
            if ans is not None: return ans
        return None
    return tuple(sorted(dfs(I,I,I,[])))


def is_matching(es,I):
    return all(x in I and y in I and z in I and x+y+z==0 for x,y,z in es) and all(len({e[j] for e in es})==len(es) for j in range(3))


def holes(J,I):
    return tuple(tuple(sorted(I-{e[i] for e in J})) for i in range(3))


def extendible(J,I):
    A,B,C=holes(J,I)
    assert len(A)==len(B)==len(C)==2
    # Balance implies the complementary triple is also literal.
    return any(x+y+z==0 for x,y,z in product(A,B,C))


def chains(H,I,cap=None):
    B={y:e for e in H for y in [e[1]]}
    C={z:e for e in H for z in [e[2]]}
    for U in H:
        a,b,c=U
        for V in H:
            if U==V: continue
            K=b-V[2]
            es=[U,V]; ys={b,V[1]}
            while cap is None or len(es)-2 < cap:
                z=es[-1][1]-K
                if z not in C: break
                W=C[z]
                if W[1] in ys: break
                es.append(W); ys.add(W[1])
                t=len(es)-2
                # e[0] = E_{-1}, e[1] = E_0.
                F=[(es[i][0],es[i-1][1],es[i+1][2]) for i in range(1,len(es)-1)]
                J=tuple(sorted((set(H)-set(es))|set(F)))
                marks=(a,c,V[2],es[-2][1],es[-1][1])
                assert len(J)==len(H)-2 and is_matching(J,I)
                A,Bh,Ch=holes(J,I)
                assert set(A)=={a,es[-1][0]} and set(Bh)=={es[-2][1],es[-1][1]} and set(Ch)=={c,V[2]}
                comp=extendible(J,I)
                assert comp==(es[-1][1]==-a-V[2])
                yield J,marks,tuple(es),t,comp


def invert(J,marks,I):
    a,c,C,yp,yl=marks
    b=-a-c; K=b-C
    jc={z:e for e in J for z in [e[2]]}
    rev=[yp]; F=[]
    while rev[-1]!=b:
        z=rev[-1]-K
        if z not in jc: return None
        e=jc[z]; F.append(e)
        y=e[1]
        if y in rev: return None
        rev.append(y)
    ylist=list(reversed(rev))+[yl]
    E=[(a,b,c)]
    for i in range(1,len(ylist)):
        z=ylist[i-1]-K; y=ylist[i]
        E.append((-y-z,y,z))
    H=tuple(sorted((set(J)-set(F))|set(E)))
    if len(H)!=len(I) or not is_matching(H,I): return None
    return H,len(ylist)-2,tuple(E)


def formula(H,I,cap=None):
    n=len(I); r=max(I)
    pi={z:y for x,y,z in H}
    total=0
    for K in range(-2*r,2*r+1):
        T={y:pi[y-K] for y in I if y-K in I}
        pred=set(T.values()); seen=set(); comps=0
        for b in sorted(I-pred):
            y=b; p=1;seen.add(y);comps+=1
            while y in T:
                y=T[y];assert y not in seen;seen.add(y);p+=1
            total+=sum(max(0,min(p-j-2, cap if cap is not None else p)) for j in range(p))
        assert comps==abs(K)
        for b in sorted(I-seen):
            if b in seen: continue
            y=b; s=0
            while y not in seen:
                seen.add(y);s+=1;y=T[y]
            assert y==b and s!=2  # literal x coordinates rule out 2-cycles
            total+=s*max(0,min(s-3,cap if cap is not None else s))
        assert seen==I
    return total


def run(n,sample=None):
    r=(n-1)//2;I=set(range(-r,r+1));rng=random.Random(2104100+n)
    hs=perfect(n) if sample is None else (random_perfect(n,rng) for _ in range(sample))
    count=0; chains_count=0; noncomp=0; preimages=defaultdict(set); formulas=0; mx=0
    for H in hs:
        H=tuple(sorted(H)); count+=1
        local=0
        for J,marks,es,t,comp in chains(H,I):
            assert invert(J,marks,I)==(H,t,es)
            chains_count+=1
            if comp: continue
            local+=1;noncomp+=1
            preimages[J].add((H,marks,t))
            assert len(preimages[J])<=8
        assert local==formula(H,I);formulas+=1
        mx=max(mx,local)
    multiplicities=Counter(len(v) for v in preimages.values())
    print(f'n={n} H={count} total_chains={chains_count} noncompletable={noncomp} image={len(preimages)} max_preimages={max(multiplicities,default=0)} max_per_H={mx} formula_checks={formulas}',flush=True)
    return count,chains_count,noncomp,len(preimages)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exhaustive',type=int,default=11);p.add_argument('--sample',type=int,default=20);args=p.parse_args()
    for n in range(3,args.exhaustive+1,2):run(n)
    for n in (13,17,25):run(n,args.sample)
    for n in (41,101):
        r=(n-1)//2; I=set(range(-r,r+1))
        H=tuple((i-r,(i+r)%n-r,2*r-i-(i+r)%n) for i in range(n))
        assert is_matching(H,I)
        for cap in (1,3,7):
            c=0
            for J,marks,es,t,comp in chains(H,I,cap):
                assert invert(J,marks,I)==(H,t,es)
                c+=not comp
            assert c==formula(H,I,cap)
            print(f'canonical n={n} cap={cap} noncompletable={c}',flush=True)
