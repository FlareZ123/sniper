#!/usr/bin/env python3
"""Variable-hole construction and independent degree/coverage tests."""
from collections import defaultdict
from itertools import product
from math import prod
from binary_short_check_agent44 import capacitated


def points(shape):
    return product(*(range(d) for d in shape))


def base_blocks(long,h):
    blocks=[set(C) for C,_ in capacitated(long,h,1)]
    holes=set(points(long))-set().union(*blocks)
    r=len(holes)
    assert len(blocks)==prod(long)//h and r==prod(long)%h
    if r:
        axis=next((i for i in range(len(long)) if len({x[i] for x in holes})>1),0)
        origin=min(holes)
        line={origin[:axis]+(u,)+origin[axis+1:] for u in range(long[axis])}
        assert holes<=line
    else: axis=0; origin=(0,)*len(long)
    return blocks,holes,axis,origin


def construct(sat,long,h,ell,tail,t):
    """r<k, ell=h-k+1 and all nonbinary tail axes >=k (or empty)."""
    k=h-ell+1
    p,r=divmod(prod(long),h)
    assert 1<=r<k and ell>=k>=2 and all(k<=d<=ell for d in tail)
    blocks,holes,axis,origin=base_blocks(long,h)
    m=long[axis];reserved=m-1
    assert m>=h>ell
    symbol=lambda u: origin[:axis]+(u,)+origin[axis+1:]
    packing=capacitated(tail,k,r) if tail else []
    b,s=divmod(r*prod(tail),k)
    assert len(packing)==b
    use=defaultdict(set)
    for C,label in packing:
        assert len(C)==k and label<reserved
        assert sum(len({x[i] for x in C})>1 for i in range(len(tail)))==1
        for x in C:
            assert label not in use[x];use[x].add(label)
    if tail:
        deficit={x for x in points(tail) if len(use[x])<r}
        assert len(deficit)==s and all(len(use[x]) in (r,r-1) for x in points(tail))
        assert sum(len({x[i] for x in deficit})>1 for i in range(len(tail)))<=1
        leftovers={(reserved,x) for x in deficit}
    else:
        assert s==r
        leftovers={(u,()) for u in range(r)}
    assert len(leftovers)==s
    colors=[]
    for z in points((2,)*t):
        for C,label in packing:
            colors.append({symbol(label)+(v,)+x+z for v in range(ell) for x in C})
    a=k-s
    if s and a<=t:
        for prefix in points((2,)*(t-a)):
            colors.append({symbol(label)+(v,)+x+prefix+z for label,x in leftovers for v in range(ell) for z in points((2,)*a)})
    gain=b*2**t+(2**(t-a) if s and a<=t else 0)
    assert len(colors)==gain
    short=(ell,*tail,*([2]*t));used=defaultdict(set)
    for B in colors:
        for x in B:
            y=x[len(long):];w=x[:len(long)]
            assert w not in used[y];used[y].add(w)
    for y in points(short):
        assert len(used[y])<=r
        chosen={x[axis] for x in used[y]}
        for u in range(m):
            if len(chosen)==r:break
            chosen.add(u)
        old={x[axis] for x in holes}
        perm=dict(zip(sorted(old),sorted(chosen)))
        perm.update(zip(sorted(set(range(m))-old),sorted(set(range(m))-chosen)))
        transform=lambda x:x[:axis]+(perm[x[axis]],)+x[axis+1:]
        local=[{transform(x) for x in B} for B in blocks]
        for x in {transform(x) for x in holes}-used[y]:
            i=next(i for i,B in enumerate(local) if all(w[1:]==x[1:] for w in B))
            local[i].add(x)
        colors.extend({x+y for x in B} for B in local)
    expected=p*prod(short)+gain
    assert len(colors)==expected
    shape=(*sat,*long,*short);D=sum(n-1 for n in sat)+h-1
    seen=set()
    for C in colors:
        X={v+x for v in points(sat) for x in C}
        assert not seen&X;seen|=X
        for x in X:
            deg=sum(x[:j]+(v,)+x[j+1:] in X for j,d in enumerate(shape) for v in range(d) if v!=x[j])
            assert deg>=D,(shape,D,x,deg)
    assert len(seen)==prod(shape)
    return expected


def tests():
    count=0
    for k in range(3,6):
        for ell in range(k,k+5):
            h=ell+k-1
            for r in range(1,k):
                for tail in [(),(k,),(ell,),(ell,k),(ell,ell)]:
                    for t in range(5):
                        long=(h+r,)
                        if prod(long)*ell*prod(tail)*2**t>20000:continue
                        ans=construct((),long,h,ell,tail,t)
                        if k==3:
                            b,s=divmod(r*prod(tail),3)
                            assert ans==ell*prod(tail)*2**t+b*2**t+(s*2**t)//4
                        count+=1
    for sat,long,h,ell,tail,t,expected in [
        ((),(9,),7,5,(5,),2,113),
        ((14,),(9,8),7,5,(5,),2,1013),
        ((),(10,9),8,6,(5,),3,2666),
    ]:
        ans=construct(sat,long,h,ell,tail,t)
        assert ans==expected
        if sat:
            assert (sum(n-1 for n in sat+long+(ell,)+tail+(2,)*t)+1)//2==sum(n-1 for n in sat)+h-1
        print('Explicit example:',sat+long+(ell,)+tail+(2,)*t,'classes',ans,flush=True)
        count+=1
    print('Variable-hole full partition tests:',count)

if __name__=='__main__':tests()
