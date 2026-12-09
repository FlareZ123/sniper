#!/usr/bin/env python3
"""Finite checks for mixed-short support bounds; exact arithmetic throughout."""
from fractions import Fraction
from itertools import product
from math import prod
from binary_short_check_agent44 import capacitated, slice_weight
from check_hamming_agent44 import neighbors


def profiles(shape):
    V=list(product(*(range(n) for n in shape)))
    adj=neighbors(shape)
    delta=sum(n-1 for n in shape)
    out=set()
    for mask in range(1,1<<len(V)):
        H=[0]*(delta+1)
        seen=[set() for _ in shape]
        for i,v in enumerate(V):
            if mask>>i&1:
                H[(adj[i]&mask).bit_count()]+=1
                for j,x in enumerate(v):seen[j].add(x)
        out.add((tuple(H),tuple(map(len,seen))))
    return out


def test_profiles():
    tests=0; mixed=0; robust=0
    for shape in [(2,2,2,2),(3,2,2),(3,3),(4,2,2),(4,3),(5,2,2),(5,3),(6,2),(4,4),(3,3,2),(7,2)]:
        P=profiles(shape)
        d=max(shape)
        one=sum(x>2 for x in shape)==1
        print(shape,len(P),'support profiles',flush=True)
        for H,T in P:
            m=sum(H)
            if m<2:continue
            if one:
                for a in range(d-1,len(H)):
                    assert not(sum(H[a:]) and m<d*2**(a-d+1) and sum(H[:a])<a),(shape,H,a)
                    robust+=1
            for h in range(d+1,max(d+2,15)):
                for r in range(1,h):
                    a=h-r
                    for sat in [(),(h+1,)]:
                        w=[slice_weight(sat,h,i) for i in range(len(H))]
                        W=sum(c*x for c,x in zip(H,w))
                        occ=max(t*(h-t+1) for t in T if t>=2)
                        Wlb=max(W,occ)
                        for k in range(2,h//2+2):
                            if max(d,r)>h-k+1:continue
                            C=k*(h-k+1)
                            if sum(H[a:]): assert Wlb>=C,(shape,H,T,h,r,k,Wlb)
                            tests+=1
                        if one and a>=d-1:
                            M=d*2**(a-d+1)
                            if m>=M: assert W>=r*M,(shape,H,h,r,W,r*M)
                            if sum(H[a:]) and m<M:
                                assert sum(c*x for c,x in zip(H[:a],w[:a]))>=h+r
                            assert r*M>=h+r
                            mixed+=1
    print('Exact finite inequalities:',tests,'general-cost cases;',mixed,'mixed-entropy cases;',robust,'robust cases')


def snake(shape):
    """Hamilton path in the Cartesian product, allowing factors 1."""
    if not shape:return [()]
    tail=snake(shape[1:]); out=[]
    for j in range(shape[0]):
        out.extend((j,)+x for x in (tail if j%2==0 else tail[::-1]))
    return out


def construct(sat,long,h,short,mode):
    p,r=divmod(prod(long),h); N=prod(short); a=h-r
    local=[set(C) for C,_ in capacitated(long,h,1)]
    points=set(product(*(range(n) for n in long)))
    holes=sorted(points-set().union(*local))
    assert len(holes)==r
    layers=list(product(*(range(n) for n in short)))
    H=[]
    R=(r,*short)
    if r==0 or a>sum(d-1 for d in short):pred=0
    elif mode=='boundary':
        assert a==sum(d-1 for d in short)
        H=[set(product(*(range(n) for n in R)))];pred=1
    elif mode=='matching':
        if r==h-1:i=0
        else:i=R.index(h-1)
        tail=R[:i]+R[i+1:]; path=snake(tail)
        for j in range(0,len(path)-1,2):
            H.append({x[:i]+(u,)+x[i:] for x in path[j:j+2] for u in range(h-1)})
        pred=(r*N)//(2*(h-1))
    elif mode=='one':
        d=short[0];t=len(short)-1;e=a-d+1
        assert short[1:]==(2,)*t and 0<=e<=t
        for y in product(range(2),repeat=t-e):
            H.append({(u,v)+y+z for u in range(r) for v in range(d) for z in product(range(2),repeat=e)})
        pred=2**(t-e)
    elif mode=='two-factor':
        ell=max(R);k=h-ell+1;i=R.index(ell)
        tail=R[:i]+R[i+1:]
        j=next(j for j,x in enumerate(tail) if x%k==0)
        rest=tail[:j]+tail[j+1:]
        for y in product(*(range(n) for n in rest)):
            for b in range(0,tail[j],k):
                H.append({x[:i]+(u,)+x[i:] for z in range(b,b+k) for x in [y[:j]+(z,)+y[j:]] for u in range(ell)})
        pred=r*N//(ell*k)
    else: raise ValueError(mode)
    assert len(H)==pred,(h,R,mode,len(H),pred)
    C=[{holes[x[0]]+x[1:] for x in B} for B in H]
    used=set().union(*C) if C else set()
    for y in layers:
        B=[set(X) for X in local]
        for x in holes:
            if x+y in used:continue
            j=next(j for j,Z in enumerate(B) if all(z[1:]==x[1:] for z in Z))
            B[j].add(x)
        C.extend({x+y for x in X} for X in B)
    assert len(C)==p*N+pred
    shape=(*sat,*long,*short);D=sum(n-1 for n in sat)+h-1
    seen=set()
    for B in C:
        X={v+x for v in product(*(range(n) for n in sat)) for x in B}
        assert not seen&X;seen|=X
        for x in X:
            deg=sum(x[:j]+(v,)+x[j+1:] in X for j,n in enumerate(shape) for v in range(n) if v!=x[j])
            assert deg>=D,(shape,D,x,deg)
    assert len(seen)==prod(shape)


def test_construct():
    counts={}
    for h in range(3,10):
        for r in range(1,h):
            for short in [(2,),(2,2,2),(3,2),(3,3,2),(4,2,2),(4,3),(5,3,2),(6,4),(h-1,2,2),(h-2,3)]:
                if min(short)<2 or max(short)>=h:continue
                a=h-r;delta=sum(d-1 for d in short);R=(r,*short)
                mode=None
                if a>delta or a==delta:mode='boundary'
                elif max(R)==h-1:mode='matching'
                elif sum(x>2 for x in short)==1 and short[0]>2 and a>=short[0]-1:mode='one'
                else:
                    ell=max(R);k=h-ell+1
                    tail=list(R);tail.remove(ell)
                    if h>=2*k-2 and any(d%k==0 for d in tail):mode='two-factor'
                if mode is None:continue
                for sat in [(),(h+1,)]:
                    if prod(sat)*(h+r)*prod(short)>12000:continue
                    construct(sat,(h+r,),h,short,mode)
                    counts[mode]=counts.get(mode,0)+1
    print('Constructed and verified full graph partitions:',counts,'total',sum(counts.values()))

if __name__=='__main__':
    test_profiles()
    test_construct()
