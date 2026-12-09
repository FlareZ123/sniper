#!/usr/bin/env python3
"""Construct the two-stage bound whenever the last residual packing is volume-sharp."""
from collections import defaultdict
from itertools import product
from math import prod
from random import Random
from binary_short_check_agent44 import capacitated
from variable_holes_check_agent44 import base_blocks
from mixed_short_check_agent44 import snake
from lex_criterion_agent44 import greedy


def pts(shape):return product(*(range(d) for d in shape))


def full_prefix(shape,D):
    order=sorted(range(len(shape)),key=lambda i:-shape[i]);q=0
    while q<len(order) and D>=shape[order[q]]-1:
        D-=shape[order[q]]-1;q+=1
    return order[:q],order[q:],D


def combine(shape,parts):
    out=set()
    for values in product(*(V for _,V in parts)):
        x=[0]*len(shape)
        for (I,_),v in zip(parts,values):
            for i,z in zip(I,v):x[i]=z
        out.add(tuple(x))
    return out


def final_volume_packing(shape,D):
    if sum(d-1 for d in shape)<D:return []
    B,T,rem=full_prefix(shape,D)
    assert rem in (0,1),(shape,D,rem)
    pre=list(pts(tuple(shape[i] for i in B)))
    path=snake(tuple(shape[i] for i in T))
    groups=[[x] for x in path] if rem==0 else [path[i:i+2] for i in range(0,len(path)-1,2)]
    ans=[combine(shape,[(B,pre),(T,G)]) for G in groups]
    assert len(ans)==prod(shape)//greedy(shape,D)
    return ans


def embed(sat,long,h,short,extra):
    """extra uses coordinates (long hole-line symbol, *short tuple)."""
    p,r=divmod(prod(long),h)
    blocks,holes,axis,origin=base_blocks(long,h)
    m=long[axis];symbol=lambda u: origin[:axis]+(u,)+origin[axis+1:]
    colors=[{symbol(x[0])+x[1:] for x in C} for C in extra]
    used=defaultdict(set)
    for B in colors:
        for x in B:
            y=x[len(long):];w=x[:len(long)];assert w not in used[y];used[y].add(w)
    for y in pts(short):
        assert len(used[y])<=r
        chosen={x[axis] for x in used[y]}
        for u in range(m):
            if len(chosen)==r:break
            chosen.add(u)
        old={x[axis] for x in holes}
        perm=dict(zip(sorted(old),sorted(chosen)))
        perm.update(zip(sorted(set(range(m))-old),sorted(set(range(m))-chosen)))
        tf=lambda x:x[:axis]+(perm[x[axis]],)+x[axis+1:]
        local=[{tf(x) for x in B} for B in blocks]
        for x in {tf(x) for x in holes}-used[y]:
            i=next(i for i,B in enumerate(local) if all(w[1:]==x[1:] for w in B));local[i].add(x)
        colors.extend({x+y for x in B} for B in local)
    assert len(colors)==p*prod(short)+len(extra)
    shape=(*sat,*long,*short);D=sum(n-1 for n in sat)+h-1
    seen=set()
    for C in colors:
        X={v+x for v in pts(sat) for x in C};assert not seen&X;seen|=X
        for x in X:
            deg=sum(x[:j]+(v,)+x[j+1:] in X for j,d in enumerate(shape) for v in range(d) if v!=x[j])
            assert deg>=D,(shape,D,x,deg)
    assert len(seen)==prod(shape)
    return len(colors)


def construct(sat,long,h,short):
    p,r=divmod(prod(long),h);R=(r,*short)
    if r==0 or sum(d-1 for d in R)<h-1:
        return embed(sat,long,h,short,[]),1
    B,T,D=full_prefix(R,h-1);k=D+1
    if k==1:
        H=final_volume_packing(R,h-1)
        return embed(sat,long,h,short,H),k
    assert k<=5,(h,R,k)
    A=[i for i in T if i!=0 and R[i]<k]
    T=[i for i in T if i not in A]
    inner=[i for i in T if R[i]>=k]
    b,s=divmod(r*prod(short)//(prod(R[i] for i in B)*prod(R[i] for i in A)),k)
    pre=list(pts(tuple(R[i] for i in B)));outer=list(pts(tuple(R[i] for i in A)))
    extra=[]
    if r>=k:
        assert set(T)==set(inner)
        inner_shape=tuple(R[i] for i in inner)
        blocks=[set(C) for C,_ in capacitated(inner_shape,k,1)] if inner else []
        deficits=sorted(set(pts(inner_shape))-set().union(*blocks)) if blocks else list(pts(inner_shape))
        assert len(blocks)==b and len(deficits)==s
        for C in blocks:
            for z in outer:extra.append(combine(R,[(B,pre),(inner,C),(A,[z])]))
        if s:
            finalshape=(s,*[R[i] for i in A])
            for H in final_volume_packing(finalshape,k-1):
                C=set()
                for x in H:C|=combine(R,[(B,pre),(inner,[deficits[x[0]]]),(A,[x[1:]])])
                extra.append(C)
    else:
        assert 0 not in B and set(T)==set(inner)|{0}
        inner_shape=tuple(R[i] for i in inner)
        packing=capacitated(inner_shape,k,r) if inner else []
        assert len(packing)==b
        use=defaultdict(set)
        for C,label in packing:
            for x in C:assert label not in use[x];use[x].add(label)
        blocks,holes,axis,origin=base_blocks(long,h);reserved=long[axis]-1
        if inner:
            deficits=[(reserved,x) for x in pts(inner_shape) if len(use[x])<r]
            assert len(deficits)==s and all(len(use[x]) in (r,r-1) for x in pts(inner_shape))
        else: deficits=[(u,()) for u in range(r)]
        assert len(deficits)==s
        for C,label in packing:
            assert label<reserved
            for z in outer:extra.append(combine(R,[(B,pre),(inner,C),(A,[z]),([0],[(label,)])]))
        if s:
            finalshape=(s,*[R[i] for i in A])
            for H in final_volume_packing(finalshape,k-1):
                C=set()
                for x in H:
                    label,y=deficits[x[0]]
                    C|=combine(R,[(B,pre),(inner,[y]),(A,[x[1:]]),([0],[(label,)])])
                extra.append(C)
    M=len(outer);E=greedy((s,*[R[i] for i in A]),k-1) if s else None
    target=b*M+(s*M//E if E else 0)
    assert len(extra)==target,(h,R,B,T,k,b,s,len(extra),target)
    return embed(sat,long,h,short,extra),k


def tests():
    rng=Random(44);n=0;counts={}
    for h in range(3,12):
        cases=set()
        for r in range(1,h):
            for short in [(2,)*j for j in range(1,6)]+[(d,e) for d in range(2,h) for e in range(2,d+1)]:
                cases.add((r,short))
        for _ in range(200):
            r=rng.randrange(1,h);short=tuple(sorted((rng.randrange(2,h) for _ in range(rng.randrange(1,6))),reverse=True));cases.add((r,short))
        for r,short in sorted(cases):
            long=(h+r,)
            if prod(long)*prod(short)>2500:continue
            v,k=construct((),long,h,short);n+=1;counts[k]=counts.get(k,0)+1
        print('h',h,'cumulative partitions',n,flush=True)
    for sat,long,h,short in [((14,),(9,8),7,(5,5,2,2)),((13,),(11,10),9,(5,4,3)),((),(12,11),10,(4,4,3,2,2)),((),(13,12),11,(6,5,3,2))]:
        v,k=construct(sat,long,h,short);n+=1;counts[k]=counts.get(k,0)+1
        print('Multi-axis/saturated:',sat+long+short,'P',v,'k',k,flush=True)
    print('Direct two-stage full partition tests:',n,'k counts',sorted(counts.items()))

if __name__=='__main__':tests()
