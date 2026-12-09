#!/usr/bin/env python3
"""Recursive variable-hole packing, with direct degree and capacity checks."""
from collections import defaultdict, Counter
from math import prod
from random import Random
from binary_short_check_agent44 import capacitated
from two_stage_check_agent44 import pts, full_prefix, combine, embed
from lex_criterion_agent44 import greedy


def recursion(h,r,J):
    if r==0 or r-1+sum(d-1 for d in J)<h-1:return 0
    R=(r,*J);B,T,D=full_prefix(R,h-1);k=D+1
    if k==1:return prod(R)//prod(R[i] for i in B)
    outer=tuple(R[i] for i in T if i!=0 and R[i]<k)
    M=prod(R)//(prod(R[i] for i in B)*prod(outer))
    b,s=divmod(M,k)
    return b*prod(outer)+recursion(k,s,outer)


def line_deficits(S,H):
    assert H and S
    axis=next((i for i in range(len(S)) if len({x[i] for x in H})>1),0)
    origin=min(H);symbols={x[axis] for x in H}
    assert H=={origin[:axis]+(u,)+origin[axis+1:] for u in symbols}
    return axis,origin,symbols


def permutation(m,old,used):
    chosen=set(used);r=len(old)
    assert len(chosen)<=r
    for u in range(m):
        if len(chosen)==r:break
        chosen.add(u)
    perm=dict(zip(sorted(old),sorted(chosen)))
    perm.update(zip(sorted(set(range(m))-old),sorted(set(range(m))-chosen)))
    return perm


def cap_pack(m,h,r,J):
    assert m>=h and 0<=r<h and all(2<=d<h for d in J)
    if r==0 or r-1+sum(d-1 for d in J)<h-1:return []
    R=(r,*J);B,T,D=full_prefix(R,h-1);k=D+1
    pre=list(pts(tuple(R[i] for i in B)))
    if k==1:
        return [combine(R,[(B,pre),(T,[y])]) for y in pts(tuple(R[i] for i in T))]
    A=[i for i in T if i!=0 and R[i]<k]
    I=[i for i in T if R[i]>=k]
    Tshape=tuple(R[i] for i in I);J1=tuple(R[i] for i in A)
    variable=r<k
    if variable:
        assert 0 not in B and 0 not in I
        if not Tshape:
            return [combine(R,[(B,pre),([0]+A,H)]) for H in cap_pack(m,k,r,J1)]
        packing=capacitated(Tshape,k,r);use=defaultdict(set)
        for C,label in packing:
            assert label<m-1
            for x in C:assert label not in use[x];use[x].add(label)
        H={x for x in pts(Tshape) if len(use[x])<r}
        assert all(len(use[x]) in (r,r-1) for x in pts(Tshape))
    else:
        if not Tshape:
            return [combine(R,[(B,pre),(A,{x[1:] for x in H})]) for H in cap_pack(k,k,1,J1)]
        packing=capacitated(Tshape,k,1)
        H=set(pts(Tshape))-set().union(*(C for C,_ in packing))
    b,s=divmod((r if variable else 1)*prod(Tshape),k)
    assert len(packing)==b and len(H)==s
    colors=[];used=defaultdict(set)
    if s:
        axis,origin,old=line_deficits(Tshape,H);m2=Tshape[axis]
        tail=cap_pack(m2,k,s,J1)
        for C in tail:
            Z=set()
            for x in C:
                u,z=x[0],x[1:];used[z].add(u)
                inner=origin[:axis]+(u,)+origin[axis+1:]
                parts=[(B,pre),(I,[inner]),(A,[z])]
                if variable:parts.append(([0],[(m-1,)]))
                Z|=combine(R,parts)
            colors.append(Z)
    for z in pts(J1):
        if s:
            perm=permutation(m2,old,used[z])
            tf=lambda x:x[:axis]+(perm[x[axis]],)+x[axis+1:]
        else:tf=lambda x:x
        for C,label in packing:
            parts=[(B,pre),(I,{tf(x) for x in C}),(A,[z])]
            if variable:parts.append(([0],[(label,)]))
            colors.append(combine(R,parts))
    return colors


def validate(m,h,r,J,C):
    shape=(m,*J);seen=set();use=Counter()
    assert len(C)==recursion(h,r,J)
    for B in C:
        assert B and not seen&B;seen|=B
        for x in B:
            assert len(x)==len(shape) and all(0<=a<d for a,d in zip(x,shape))
            use[x[1:]]+=1;assert use[x[1:]]<=r
            deg=sum(x[:j]+(v,)+x[j+1:] in B for j,d in enumerate(shape) for v in range(d) if v!=x[j])
            assert deg>=h-1,(m,h,r,J,x,deg)
    return len(C)


def two_stage_upper(h,r,J):
    if r==0 or r-1+sum(d-1 for d in J)<h-1:return 0
    R=(r,*J);B,T,D=full_prefix(R,h-1);k=D+1
    if k<=2:return prod(R)//greedy(R,h-1)
    outer=tuple(R[i] for i in T if i!=0 and R[i]<k)
    M=prod(R)//(prod(R[i] for i in B)*prod(outer));b,s=divmod(M,k)
    E=greedy((s,*outer),k-1) if s else None
    return b*prod(outer)+(s*prod(outer)//E if E else 0)


def tests():
    rng=Random(44);n=0;deep=0
    for h in range(3,25):
        for _ in range(100):
            r=rng.randrange(h);J=tuple(sorted((rng.randrange(2,h) for _ in range(rng.randrange(1,7))),reverse=True));m=h+rng.randrange(10)
            if m*prod(J)>10000:continue
            v=validate(m,h,r,J,cap_pack(m,h,r,J));n+=1
            if h<=11:assert v==two_stage_upper(h,r,J),(h,r,J,v,two_stage_upper(h,r,J))
            if r and r-1+sum(d-1 for d in J)>=h-1:
                R=(r,*J);B,T,D=full_prefix(R,h-1);k=D+1
                if k>=2:
                    outer=tuple(R[i] for i in T if i!=0 and R[i]<k)
                    M=prod(R)//(prod(R[i] for i in B)*prod(outer));b,s=divmod(M,k)
                    if recursion(k,s,outer):deep+=1
        print('h',h,'cumulative cap packs',n,flush=True)
    for m,h,r,J,want in [(9,7,2,(5,5,2,2),13),(16,15,1,(9,9,5,5,2,2),113)]:
        C=cap_pack(m,h,r,J);assert validate(m,h,r,J,C)==want
        assert two_stage_upper(h,r,J)==want
        P=embed((),(m,),h,J,C);assert P==(m//h)*prod(J)+want
        print('Explicit recursive example',(m,*J),'D',h-1,'gain',want,'P',P,flush=True);n+=1
    print('Direct recursive capacity tests:',n,'nonzero recursive correction cases:',deep)

if __name__=='__main__':tests()
