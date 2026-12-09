#!/usr/bin/env python3
"""Exact diagnostics for conservative-factor compression and the Frankl shadow."""
from itertools import product, combinations
from collections import defaultdict, Counter
from random import Random
import argparse

# A factor value is (level, color). Level zero has only color 1.
def mul(a,b):
    return tuple(x if x[0]>y[0] else y for x,y in zip(a,b))
def join(a,b):
    return tuple(x if x[0]>y[0] or (x[0]==y[0] and x[1]<y[1]) else y for x,y in zip(a,b))
def supp(a):return tuple(x[0] for x in a)
def le(a,b):return all(x<=y for x,y in zip(a,b))
def closed(S,op):return all(op(a,b) in S for a in S for b in S)
def generate(gens,cap=150):
    S=set(gens);todo=list(S)
    while todo:
        a=todo.pop()
        for b in list(S):
            for x in (mul(a,b),mul(b,a)):
                if x not in S:
                    S.add(x);todo.append(x)
                    if len(S)>cap:return None
    return S

def compression(S,i):
    fibers=defaultdict(set)
    for x in S:fibers[x[:i]+x[i+1:],x[i][0]].add(x[i][1])
    return {u[:i]+((l,k),)+u[i:] for (u,l),v in fibers.items() for k in range(1,len(v)+1)}

def check(S):
    assert closed(S,mul)
    L=sorted(set(map(supp,S)))
    weights=Counter(map(supp,S));n=len(S)
    ideal={t:{u for u in L if le(u,t)} for t in L}
    W={t:sum(weights[u] for u in ideal[t]) for t in L}
    def maximal(A):return {t for t in A if not any(t!=u and le(t,u) for u in A)}
    J={t for t in L if len([u for u in L if t!=u and le(t,u) and not any(v!=t and v!=u and le(t,v) and le(v,u) for v in L)])==1}
    E=set();same=False;R=0
    for a,b in combinations(sorted(S),2):
        D={supp(x) for x in S if mul(a,x)!=mul(b,x)}
        assert all((mul(a,x)!=mul(b,x))==(supp(x) in D) for x in S)
        R=max(R,sum(mul(a,x)==mul(b,x) for x in S if x not in (a,b)))
        if not D:same=True
        E.update(maximal(D))
    if same:
        assert R==n-2
        return None
    assert J<=E
    cuts=[]
    for i in range(len(next(iter(S)))):
        for l in sorted({s[i] for s in L}):
            I={s for s in L if s[i]<l}
            if not I:continue
            M=maximal(I);assert len(M)==1
            t=next(iter(M));assert I==ideal[t]
            if t in E:cuts.append((i,l,t))
    def proj(a):return tuple(a[i] if a[i][0]>=l else (0,1) for i,l,t in cuts)
    P={proj(a) for a in S};assert len(P)==n
    assert all(proj(mul(a,b))==mul(proj(a),proj(b)) for a in S for b in S)
    s_map={supp(a):supp(proj(a)) for a in S};assert len(set(s_map.values()))==len(L)
    s_inv={v:u for u,v in s_map.items()}
    original=Counter(map(supp,P));C=P
    for i in range(len(cuts)):
        C=compression(C,i)
        assert Counter(map(supp,C))==original
        assert closed(C,mul)
        for a in C:
            for j in range(i+1):
                for k in range(1,a[j][1]+1):
                    assert a[:j]+((a[j][0],k),)+a[j+1:] in C
    assert closed(C,join)
    markers=[]
    for i in range(len(cuts)):
        for l in sorted({a[i][0] for a in C if a[i][0]}):
            m=max(a[i][1] for a in C if a[i][0]==l)
            markers.extend((i,l,k) for k in range(1,m))
    def code(a):
        s=s_inv[supp(a)]
        return frozenset([('S',t) for t in J if not le(s,t)]+[('C',i,l,k) for i,l,k in markers if a[i][0]>l or a[i][0]==l and a[i][1]<=k])
    U={code(a) for a in C};assert len(U)==n
    assert all(a|b in U for a in U for b in U)
    freq=Counter(z for a in U for z in a)
    assert max(freq.values(),default=0)<=R+1
    for i,l,k in markers:assert freq['C',i,l,k]<=n-W[cuts[i][2]]-1
    for t in J:assert freq['S',t]==n-W[t]
    return n,len(L),len(E),len(cuts),len(markers),R,max(freq.values(),default=0)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--trials',type=int,default=3000);args=ap.parse_args()
    rng=Random(601381);total=Counter();examples=[]
    # Four-element non-overwrite example: 1,a,b,c with a,b in a right-zero
    # fiber below absorbing c; also chains and pure right-zero fibers.
    for sizes in [(1,2,1),(1,3,2),(1,1,1,1),(1,4)]:
        S={((l,k),) for l,m in enumerate(sizes) for k in range(1,m+1)}
        examples.append(check(S))
    for trial in range(args.trials):
        d=rng.randint(1,5)
        fac=[[(l,k) for l,m in enumerate([1]+[rng.randint(1,3) for _ in range(rng.randint(1,3))]) for k in range(1,m+1)] for i in range(d)]
        gens={tuple(rng.choice(B) for B in fac) for _ in range(rng.randint(2,7))}
        S=generate(gens)
        if S is None or len(S)<2:continue
        total['bands']+=1
        out=check(S)
        if out is None:total['identical rows']+=1;continue
        n,k,e,c,m,r,f=out
        total['distinct rows']+=1;total['elements']+=n;total['pairs']+=n*(n-1)//2;total['cuts']+=c;total['color markers']+=m
        total['max order']=max(total['max order'],n)
        total['max support']=max(total['max support'],k)
        total['max essential']=max(total['max essential'],e)
        total['max frequency gap']=max(total['max frequency gap'],r+1-f)
    print('PASS explicit examples',examples,'random',dict(total))

if __name__=='__main__':main()
