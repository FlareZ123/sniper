"""Independent exact clipped-product vertex audit for Agent 15's star cone.
Regular-only section maximum follows from bracketing vertices: for low b<x<a
on the regular simplex edge, q=b+(x-b)^2/(a-b), monotone increasing in b
and decreasing in a. Every special-vertex edge is checked directly.
"""
from fractions import Fraction as F
from functools import lru_cache

ordinary=(3,6,6,6,6)
modified=((63,62),(125,124))
@lru_cache(None)
def vertices(n,l):
    return ((F(0),F(0),0),)+tuple((F(1,min(k,l)),F(k,min(k,l)**2),k) for k in range(1,n+1))

@lru_cache(None)
def ordinary_sums(ns):
    sums={F(0)}
    for n in ns:
        sums={a+b for a in sums for b,_,_ in vertices(n,n) if a+b<=1}
    return sorted(sums)

@lru_cache(None)
def max_section(n,l,x):
    assert 0<=x<=1
    regular=sorted((a,q,k) for a,q,k in vertices(l,l))
    if x in {a for a,_,_ in regular}:
        best=x
    else:
        b=max(a for a,_,_ in regular if a<x)
        a=min(a for a,_,_ in regular if a>x)
        best=b+(x-b)**2/(a-b)
    if n==l:
        return best
    # No special edge is omitted (including equal-coordinate endpoints).
    sx,sq,sk=vertices(n,l)[-1]
    for vx,vq,vk in regular:
        if vx==sx:
            if x==sx:
                best=max(best,sq,vq)
            continue
        if min(vx,sx)<=x<=max(vx,sx):
            t=(x-vx)/(sx-vx)
            dot=F(min(vk,sk),max(1,vk)*l)
            q=(1-t)**2*vq+t*t*sq+2*t*(1-t)*dot
            best=max(best,q)
    return best

def run():
    counts=[0,0,0]
    maxima=[F(0)]*3
    def check(i,q):
        counts[i]+=1
        maxima[i]=max(maxima[i],q)
        assert q<=1,(i,q)
    for u in ordinary_sums(ordinary):
        for x,q,_ in vertices(*modified[0]):
            for y,r,_ in vertices(*modified[1]):
                if u+x+y<=1:
                    check(0,u+q+r)
        for arm,other in (modified,modified[::-1]):
            for x,q,_ in vertices(*other):
                z=1-u-x
                if 0<=z<=1:
                    check(2,u+q+max_section(*arm,z))
    for n in sorted(set(ordinary)):
        others=list(ordinary); others.remove(n)
        for u in ordinary_sums(tuple(others)):
            for x,q,_ in vertices(*modified[0]):
                for y,r,_ in vertices(*modified[1]):
                    z=1-u-x-y
                    if 0<=z<=1:
                        check(1,u+q+r+max_section(n,n,z))
    print('All exact checks passed; counts A,B,C:',counts)
    print('Maxima:',*[str(q) for q in maxima])
    print('Independent section cache:', max_section.cache_info())

if __name__=='__main__': run()
