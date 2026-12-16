"""Finite diagnostics for the clipped-arc comparability and band split.
Proof does not depend on these tests. Uses exact Fraction arithmetic.
"""
from fractions import Fraction as F
import random


def val(line, x):
    a,b=line
    return a*x+b


def cross(a,b):
    if a[0]==b[0]: return None
    return F(b[1]-a[1],a[0]-b[0])


def clip(v,bot,top,x):
    return min(val(top,x),max(val(bot,x),val(v,x)))


def status(v,bot,top,x):
    z=val(v,x)
    return -1 if z<val(bot,x) else (1 if z>val(top,x) else 0)


def main():
    rng=random.Random(15)
    ncases=300
    compared=0
    group_rows=0
    longest=0
    for _ in range(ncases):
        n=rng.randrange(6,33)
        # Distinct slopes; reject triple/concurrent crossing abscissae.
        while True:
            lines=[(-1,-50000),(1,50000)]+[(a,rng.randrange(-100000,100001)) for a in rng.sample([a for a in range(-100,101) if a not in (-1,1)],n-2)]
            cxs=[cross(lines[i],lines[j]) for i in range(n) for j in range(i)]
            if len(set(cxs))==len(cxs): break
        bot,top=lines[:2]
        lo,hi=F(-rng.randrange(1,2001)),F(rng.randrange(1,2001))
        # All critical x coordinates of pair and parent-boundary crossings.
        xs=[lo]+sorted(x for x in cxs if lo<x<hi)+[hi]
        mid=[(a+b)/2 for a,b in zip(xs,xs[1:])]
        # Use each midpoint and several vertical positions in its cell.
        active=[]
        for l in lines:
            if l in (bot,top): continue
            if any(status(l,bot,top,x)==0 for x in mid): active.append(l)
        types={l:(status(l,bot,top,mid[0]),status(l,bot,top,mid[-1])) for l in active}
        p=[]
        for x in rng.sample(mid,min(len(mid),30)):
            a,b=val(bot,x),val(top,x)
            for k in (1,3,7):
                y=a+(b-a)*F(k,8)
                if all(val(l,x)!=y for l in lines): p.append((x,y))
        supports={l:frozenset(i for i,(x,y) in enumerate(p) if y<val(l,x)) for l in active}
        edges=set()
        for i,l in enumerate(active):
            for z in active[:i]:
                x=cross(l,z)
                inside=lo<x<hi and val(bot,x)<val(l,x)<val(top,x)
                if inside: edges.add(frozenset((l,z)))
                if types[l]==types[z] and not inside:
                    compared+=1
                    assert supports[l]<=supports[z] or supports[z]<=supports[l],(l,z,types[l])
                    # Stronger pointwise clipped comparability.
                    ds=[clip(l,bot,top,x)-clip(z,bot,top,x) for x in mid]
                    assert all(d<=0 for d in ds) or all(d>=0 for d in ds)
        degree={l:sum(l in e for e in edges) for l in active}
        h=rng.randrange(1,10)
        groups={t:sorted([l for l in active if types[l]==t and degree[l]<=h],key=lambda l:(len(supports[l]),l)) for t in set(types.values())}
        for group in groups.values():
            B=(len(group)+h-1)//h
            for i in range(len(p)):
                bits=[i in supports[l] for l in group]
                one=[j for j,v in enumerate(bits) if v]
                zero=[j for j,v in enumerate(bits) if not v]
                first=one[0]//h if one else B
                last=zero[-1]//h if zero else -1
                exceptional=list(range(first,last+1)) if first<=last else []
                assert len(exceptional)<=3
                longest=max(longest,len(exceptional))
                if one and zero and one[0]<zero[-1]:
                    window=bits[one[0]:zero[-1]+1]
                    assert len(window)<=2*h and sum(window)<=h and len(window)-sum(window)<=h
                got=[]
                for j,v in enumerate(bits):
                    block=j//h
                    exc=block in exceptional and v
                    full=block>last
                    assert not (exc and full)
                    assert v==bool(exc or full)
                    got.append(exc or full)
                assert got==bits
                group_rows+=1
    print(f'PASS {ncases} exact rational arrangements; {compared} same-type noncrossing pairs; {group_rows} row/group splits; max exceptional bands {longest}')

if __name__=='__main__': main()
