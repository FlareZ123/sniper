from collections import defaultdict
from functools import lru_cache
from itertools import product, permutations, combinations
from math import comb

def shape(runs):
    bs=runs[::2];a=runs[1::2];w=sum(a);out=[]
    for ai,bi in zip(a,bs):out.extend([w]*bi);w-=ai
    return tuple(out)

@lru_cache(None)
def down(lam,M):
    v={lam:1};out=[1]
    for _ in range(M):
        u=defaultdict(int)
        for p,c in v.items():
            for i,x in enumerate(p):
                if i+1==len(p) or p[i+1]<x:
                    if x==1:q=p[:i]
                    else:q=p[:i]+(x-1,)+p[i+1:]
                    u[q]+=c
        v=u;out.append(sum(v.values()))
    return tuple(out)

def mul(a,b,M):
    # exponential-series coefficients (integer arithmetic)
    return tuple(sum(comb(k,i)*a[i]*b[k-i] for i in range(k+1)) for k in range(M+1))

def div(a,b,M):
    assert b[0]==1
    c=[]
    for k in range(M+1):c.append(a[k]-sum(comb(k,i)*c[i]*b[k-i] for i in range(k)))
    return tuple(c)

def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def one(M):return (1,)+(0,)*M

@lru_cache(None)
def I(M):
    a=[1,1]
    for k in range(2,M+1):a.append(a[-1]+(k-1)*a[-2])
    return tuple(a[:M+1])

@lru_cache(None)
def H(a,M):return down((a,)*M,M)

@lru_cache(None)
def K(a,b,M):
    inv=I(M);return div(sub(mul(inv,down((a,)*b,M),M),mul(H(a,M),H(b,M),M)),mul(inv,inv,M),M)

def predicted(runs,M):
    f0=one(M)
    for a in runs:f0=mul(f0,H(a,M),M)
    for _ in range(len(runs)//2):f0=div(f0,I(M),M)
    s=one(M)
    for a,b in zip(runs,runs[1:]):s=add(s,K(a,b,M))
    return mul(f0,s,M)

def recover_edges(runs,F,M):
    f0=one(M)
    for a in runs:f0=mul(f0,H(a,M),M)
    for _ in range(len(runs)//2):f0=div(f0,I(M),M)
    rem=sub(div(F,f0,M),one(M));pairs=defaultdict(list)
    for a,b in combinations(sorted(runs),2):pairs[a+b].append((a,b))
    out=[]
    for s,ps in sorted(pairs.items()):
        assert s+1<=M
        hits=[]
        for m in range(1<<len(ps)):
            cand=[ab for i,ab in enumerate(ps) if m>>i&1]
            if sum(comb(s,a) for a,b in cand)==rem[s+1]:hits.append(cand)
        assert len(hits)==1,(runs,s,rem[s+1],hits)
        for a,b in hits[0]:out.append((a,b));rem=sub(rem,K(a,b,M))
    assert all(x==0 for x in rem),rem
    return set(out)

def main():
    checked=0
    for r in range(1,4):
      for runs in product(range(1,4),repeat=2*r):
        M=3*min(runs);f=down(shape(runs),M)
        assert f==predicted(runs,M),(runs,f,predicted(runs,M))
        checked+=1
    print('local formula checked',checked,flush=True)
    seen={};n=0
    for runs in permutations((7,8,9,10)):
        M=21;f=down(shape(runs),M);assert f==predicted(runs,M)
        assert recover_edges(runs,f,M)=={tuple(sorted(ab)) for ab in zip(runs,runs[1:])}
        key=min(runs,runs[::-1]);assert seen.setdefault(f,key)==key
        n+=1
    print('narrow boundary family',n,'oriented runs, distinct classes',len(seen),flush=True)

if __name__=='__main__':main()
