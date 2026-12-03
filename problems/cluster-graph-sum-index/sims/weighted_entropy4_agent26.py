"""Exact four-row K5-minus-edge binary-palette classification (Agent26)."""
from itertools import combinations, permutations
from math import gcd
from functools import reduce, lru_cache

ZERO = (0,) * 5

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def mul(a,k): return tuple(k*x for x in a)
def primitive(a):
    g = reduce(gcd,a,0)
    if not g: return a
    if next(x for x in a if x)<0: g=-g
    return tuple(x//g for x in a)
def pivot(a): return next(i for i,x in enumerate(a) if x)
def mod(a,base):
    a=primitive(a)
    for b in base:
        k=pivot(b)
        if a[k]: a=primitive(sub(mul(a,b[k]),mul(b,a[k])))
    return a
@lru_cache(None)
def extend(base,rows):
    for a in rows:
        a=mod(a,base)
        if a!=ZERO:
            k=pivot(a)
            base=tuple(sorted([primitive(sub(mul(b,a[k]),mul(a,b[k]))) if b[k] else b for b in base]+[a],key=pivot))
    return base

def unit(i): return tuple(int(i==j) for j in range(5))
def plus(a,b): return tuple(add(x,y) for x,y in zip(a,b))
def minus(a,b): return tuple(sub(x,y) for x,y in zip(a,b))
def possible(vs,base):
    # All forms must be nonzero, and neither sum nor difference of a pair
    # of normalized columns may be identically zero on the kernel.
    return (all(mod(sub(v[i],v[j]),base)!=ZERO for v in vs for i,j in combinations(range(4),2))
        and all(any(mod(r,base)!=ZERO for r in f(vs[i],vs[j]))
                for i,j in combinations(range(len(vs)),2) for f in (plus,minus)))
def mask_constraints(v,m):
    j=next(i for i in range(1,4) if (m>>(i-1))&1)
    return tuple(sub(v[i],v[j]) if (m>>(i-1))&1 else v[i] for i in range(1,4) if i!=j),v[j]
def cube_orbits():
    rem=set(combinations(range(8),4));out=[]
    while rem:
        a=min(rem);out.append(a)
        for p in permutations(range(3)):
            for b in range(8):
                rem.discard(tuple(sorted(sum((((x>>p[i])&1)^((b>>i)&1))<<i for i in range(3)) for x in a)))
    return out

def extensions(xs,k):
    out=[]
    for m in range(1,8):
        z=minus((ZERO,)+tuple(mul(unit(k),(m>>i)&1) for i in range(3)),xs[0])
        opts=[((),())]
        for i in (1,2):
            v=plus(xs[i],z);new=[]
            for base,guards in opts:
                for mask in range(1,8):
                    rs,g=mask_constraints(v,mask);b=extend(base,rs)
                    if mod(g,b)!=ZERO: new.append((b,guards+(g,)))
            opts=new
        for base,guards in opts:
            if all(mod(g,base)!=ZERO for g in guards) and possible(xs+[z],base):
                out.append((z,base,guards))
    return out

def main():
    count=0;bad=0;observed=[]
    for cells in cube_orbits():
        a,b,c=[tuple(mul(unit(i),((s>>i)&1)-((cells[0]>>i)&1)) for s in cells) for i in range(3)]
        xs=[minus(plus(a,b),c),minus(plus(a,c),b),minus(plus(b,c),a)]
        if not possible(xs,()):
            observed.append((cells,0,0));continue
        aa=extensions(xs,3);bb=extensions(xs,4);n=0
        for z,ba,ga in aa:
            for w,bb0,gb in bb:
                base=extend(ba,bb0);vs=xs+[z,w]
                if not all(mod(g,base)!=ZERO for g in ga+gb) or not possible(vs,base): continue
                n+=1;count+=1
                for i,j in combinations(range(4),2):
                    ext=extend(base,(sub(add(z[i],w[i]),add(z[j],w[j])),))
                    if all(mod(g,ext)!=ZERO for g in ga+gb) and possible(vs,ext): bad+=1
        observed.append((cells,len(aa),n))
    print(observed)
    print('surviving ordered extension pairs',count,'possible missing-edge collisions',bad)
    assert count==2 and bad==0
    assert observed==[((0,1,2,3),0,0),((0,1,2,4),1,0),((0,1,2,5),2,2),((0,1,2,7),1,0),((0,1,6,7),1,0),((0,3,5,6),1,0)]
    print('PASS')
if __name__=='__main__': main()
