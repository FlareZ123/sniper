#!/usr/bin/env python3
"""Exact primitive residue tables and complete small AutCl comparisons.
Uses single_block_check.total_subgroups as an independent subgroup count.
"""
from itertools import product,combinations_with_replacement,permutations
from single_block_check import total_subgroups,perfect
from math import comb
import sys

# P=high pure, Q=low pure, E=mixed. Length of E is its high length.
def blocks(a):
    return [('P',u) for u in range(a+1)]+[('Q',v) for v in range(2)]+[('E',u) for u in range(2,a)]


def predicted(s,t):
    S,u=s; T,U=t
    high=S!='Q' and T!='Q'; low=S!='P' and T!='P'
    H=L=False; tied=False
    if high:
        H=(u<U if S=='P' and T=='E' else u<=U)
    if low:
        if S=='Q' and T=='Q': L=u<=U
        elif S=='Q' and T=='E': L=u==0
        elif S=='E' and T=='Q': L=U==1
        elif S=='E' and T=='E': L=u>=U; tied=u==U
    return H,L,tied


def models(p,a,obj):
    S,u=obj
    if S=='P': ex=[a]; gs=[(p**(a-u),)] if u else []
    elif S=='Q': ex=[1]; gs=[(1,)] if u else []
    else: ex=[a,1];gs=[(p**(a-u),1)]
    mods=[p**e for e in ex]; H={tuple(0 for _ in ex)}
    for g in gs:
        cyc={tuple(k*x%m for x,m in zip(g,mods)) for k in range(max(mods))}
        H={tuple((x+y)%m for x,y,m in zip(h,c,mods)) for h in H for c in cyc}
    return ex,gs,mods,H


def check_tables(p,a):
    obs=0
    for s,t in product(blocks(a),repeat=2):
        se,sg,_,_=models(p,a,s);te,_,tm,tH=models(p,a,t)
        cols=[list(product(*(range(0,m,p**max(t-e,0)) for t,m in zip(te,tm)))) for e in se]
        got=set()
        for imgs in product(*cols):
            if all(tuple(sum(g[k]*imgs[k][j] for k in range(len(se)))%m for j,m in enumerate(tm)) in tH for g in sg):
                A=imgs[se.index(a)][te.index(a)]%p if a in se and a in te else 0
                D=imgs[se.index(1)][te.index(1)]%p if 1 in se and 1 in te else 0
                got.add((A,D))
        H,L,tie=predicted(s,t)
        want={(A,D) for A,D in product(range(p),repeat=2) if (H or A==0) and (L or D==0) and (not tie or A==D)}
        assert got==want,(p,a,s,t,got,want)
        obs+=1
    print('primitive tables:',p,a,obs,flush=True)


def labels(a,r,s):
    for k in range(min(r,s)+1):
        for mixed in combinations_with_replacement(range(2,a),k):
            for hi in combinations_with_replacement(range(a+1),r-k):
                for lo in combinations_with_replacement(range(2),s-k):
                    yield tuple(('E',u) for u in mixed)+tuple(('P',u) for u in hi)+tuple(('Q',v) for v in lo)


def below(src,tgt):
    hi=[x for x in src if x[0]!='Q']; Hi=[x for x in tgt if x[0]!='Q']
    lo=[x for x in src if x[0]!='P']; Lo=[x for x in tgt if x[0]!='P']
    return perfect([[predicted(x,y)[0] for y in Hi] for x in hi]) and perfect([[predicted(x,y)[1] for y in Lo] for x in lo])


def check(p,a,r,s):
    exps=[a]*r+[1]*s; mods=[p**e for e in exps];n=len(exps)
    strides=[1]
    for m in mods[:-1]: strides.append(strides[-1]*m)
    size=mods[-1]*strides[-1]
    def decode(i): return tuple(i//t%m for t,m in zip(strides,mods))
    def encode(v): return sum(t*(x%m) for t,x,m in zip(strides,v,mods))
    vals=[decode(i) for i in range(size)]
    def subgroup(gs):
        H={0}
        for g in gs:
            cyc=set();v=(0,)*n
            while True:
                c=encode(v)
                if c in cyc:break
                cyc.add(c);v=tuple((x+y)%m for x,y,m in zip(v,g,mods))
            H={encode(tuple(x+y for x,y in zip(vals[h],vals[c]))) for h in H for c in cyc}
        return frozenset(H)
    ls=list(labels(a,r,s))
    expected=sum((comb(a-3+k,k) if a>2 else int(k==0))*comb(a+r-k,r-k)*(1+s-k) for k in range(min(r,s)+1))
    assert len(ls)==expected
    def rep(label):
        gs=[];i=0;j=r
        for tag,u in label:
            g=[0]*n
            if tag!='Q':g[i]=p**(a-u);i+=1
            if tag=='E':g[j]=1;j+=1
            if tag=='Q':g[j]=p**(1-u);j+=1
            gs.append(g)
        assert i==r and j==n
        return subgroup(gs)
    maps=[]
    for i in range(n):
        for j in range(n):
            if i==j:continue
            c=p**max(exps[i]-exps[j],0)
            maps.append([idx+strides[i]*(((v[i]+c*v[j])%mods[i])-v[i]) for idx,v in enumerate(vals)])
        for c in [-1,5] if p==2 else [2]:
            maps.append([idx+strides[i]*(((c*v[i])%mods[i])-v[i]) for idx,v in enumerate(vals)])
    seen={};reps=[];orbits=[]
    for k,label in enumerate(ls):
        h=rep(label);assert h not in seen,('duplicate',label,ls[seen[h]] if h in seen else None)
        reps.append(h);seen[h]=k;todo=[h]
        for x in todo:
            for f in maps:
                y=frozenset(f[j] for j in x)
                if y not in seen:seen[y]=k;todo.append(y)
                else:assert seen[y]==k
        orbits.append([sum(1<<j for j in x) for x in todo])
    assert len(seen)==total_subgroups(exps,p),(len(seen),total_subgroups(exps,p))
    masks=[sum(1<<j for j in h) for h in reps]
    for i,j in product(range(len(ls)),repeat=2):
        actual=len(reps[i])<=len(reps[j]) and any(masks[i]&x==masks[i] for x in orbits[j])
        assert actual==below(ls[i],ls[j]),(p,a,r,s,ls[i],ls[j],actual)
    print('whole poset:',p,a,r,s,'orbits',len(ls),'subgroups',len(seen),'comparisons',len(ls)**2,flush=True)


if __name__=='__main__':
    if len(sys.argv)>1:check(*map(int,sys.argv[1:]))
    else:
        for p,a in [(2,3),(2,4),(2,5),(3,3),(3,4)]:check_tables(p,a)
        for case in [(2,3,2,2),(2,4,2,2),(2,5,2,2),(2,4,1,3),(2,3,3,1),(3,3,1,2)]:check(*case)
