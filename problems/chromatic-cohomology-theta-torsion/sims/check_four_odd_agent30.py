"""Finite diagnostics: rooted four-triangle block trees, at most one bridge;
exact saturated primary profiles; literal polynomial change of basis for L.
Does not substitute additive profiles for rooted-module isomorphism proofs.
"""
from collections import Counter
from functools import lru_cache
import argparse
from cactus_primary_states_agent30 import profile, valuation

@lru_cache(None)
def shapes(t,b):
    if t<0 or b<0:return ()
    if t==b==0:return ((),)
    opts=set()
    for i in range(t+1):
        for j in range(b+1):
            if j:
                for x in shapes(i,j-1):opts.add(((x,),i,j))
            if i:
                for u in range(i):
                    for v in range(j+1):
                        for x in shapes(u,v):
                            for y in shapes(i-1-u,j-v):
                                opts.add((tuple(sorted((x,y))),i,j))
    opts=sorted(opts)
    def walk(k,T,B):
        if T==B==0:yield ();return
        for l in range(k,len(opts)):
            z,i,j=opts[l]
            if i<=T and j<=B:
                for tail in walk(l,T-i,B-j):yield (z,)+tail
    return tuple(sorted(set(walk(0,t,b))))

def graph(S):
    blocks=[];n=1
    def visit(s,v):
        nonlocal n
        for b in s:
            vs=tuple(range(n,n+len(b)));n+=len(b)
            blocks.append((v,)+vs)
            for z,w in zip(b,vs):visit(z,w)
    visit(S,0);return n,tuple(blocks)

def is_star(blocks):
    ts=[set(B) for B in blocks if len(B)==3]
    if len(ts)!=4:return False
    for C in ts:
        ints=[C&D for D in ts if D!=C]
        if all(len(I)==1 for I in ints) and len(set.union(*ints))==3:return True
    return False

def expected_tor(m,p,n,blocks):
    r=m-2;v=valuation(r,p,1000000);t=Counter()
    if v and is_star(blocks):
        for i in range(1 if n==9 else m-1):t[5*r+i,v]+=1
    return dict(t)

def test_shapes(ms):
    count=0
    for t,b in ((1,0),(2,0),(3,0),(4,0),(3,1),(4,1)):
        ss=shapes(t,b); print('rooted block trees',t,b,len(ss),flush=True)
        for s in ss:
            n,B=graph(s);assert n==1+2*t+b
            for m,p in ms:
                N=valuation(m-2,p,1000000)+1
                H=profile(n,B,m,p,N,root=0,saturated=True)
                tor={(d,e):c for d,D in H.items() for e,c in D.items() if e<N}
                assert tor==expected_tor(m,p,n,B),(m,p,s,tor,expected_tor(m,p,n,B))
                count+=1
    print('PASS',count,'rooted exact saturated primary histograms',flush=True)

def test_l_reflection():
    checks=0
    for m in range(4,17):
        def clean(D):return {k:v for k,v in D.items() if v and k[1]<m}
        def add(*Ds):
            out=Counter()
            for D in Ds:
                for k,v in D.items():out[k]+=v
            return clean(out)
        def mon(a,k=0,c=1):return clean({(a,k):c})
        def scale(D,c,k=0):return clean({(a,j+k):c*v for (a,j),v in D.items()})
        def fwd(a):
            if a=='V':return mon('V')
            if a=='yV':return add(mon('Q'),mon('V',1,-1),mon('U0',0,-1))
            if a==f'U{m-2}':return add(mon('W'),*(mon(f'U{i}',m-2-i,-1) for i in range(m-2)))
            return mon(a)
        def back(a):
            if a=='Q':return add(mon('yV'),mon('V',1),mon('U0'))
            if a=='W':return add(*(mon(f'U{i}',m-2-i) for i in range(m-1)))
            return mon(a)
        def transform(D,func):return add(*(scale(func(a),v,k) for (a,k),v in D.items()))
        old=['V','yV']+[f'U{i}' for i in range(m-1)]
        new=['V','Q']+[f'U{i}' for i in range(m-2)]+['W']
        for a in old:
            assert transform(fwd(a),back)==mon(a);checks+=1
        for a in new:
            assert transform(back(a),fwd)==mon(a);checks+=1
        hV=add(mon('V',m-1),mon('yV',m-2),*(mon(f'U{i}',m-2-i,-1) for i in range(1,m-1)))
        hU=add(*(mon(f'U{i}',m-1-i) for i in range(m-1)))
        assert transform(hV,fwd)==add(mon('Q',m-2),mon('W',0,-1));checks+=1
        assert transform(hU,fwd)==mon('W',1);checks+=1
        for b in (2,3,4,6,9,16):
            for i in range(m-2):
                assert transform(mon(f'U{i}',0,b),fwd)==mon(f'U{i}',0,b);checks+=1
            bW=add(*(mon(f'U{i}',m-2-i,b) for i in range(m-1)))
            assert transform(bW,fwd)==mon('W',0,b);checks+=1
            def eliminate(D):
                return add(*(mon('Q',k+m-2,c) if a=='W' else mon(a,k,c) for (a,k),c in D.items()))
            assert eliminate(transform(hV,fwd))=={};checks+=1
            assert eliminate(transform(hU,fwd))==mon('Q',m-1);checks+=1
            assert eliminate(transform(bW,fwd))==mon('Q',m-2,b);checks+=1
    print('PASS',checks,'literal polynomial basis/inverse and relation checks',flush=True)

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--all-m',action='store_true');a.add_argument('--reflection-only',action='store_true');o=a.parse_args()
    test_l_reflection()
    if not o.reflection_only:test_shapes(((4,2),(5,3)) if o.all_m else ((4,2),))
