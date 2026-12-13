#!/usr/bin/env python3
# Exact rational chamber geometry using primitive nonnegative integer rays.
from math import gcd,lcm,comb
from fractions import Fraction as F
import sys

def primitive(v):
    g=gcd(*v);assert g>0
    return tuple(x//g for x in v)

def dot(a,v):return sum(x*y for x,y in zip(a,v))

def cut(vs,a,bit):
    # The vertex set includes the active constraints, as bit masks.
    items=list(vs.items());vals=[dot(a,v) for v,_ in items]
    result={v:(mask|bit if e==0 else mask) for (v,mask),e in zip(items,vals) if e>=0}
    pos=[i for i,e in enumerate(vals) if e>0];neg=[i for i,e in enumerate(vals) if e<0]
    if not pos or not neg:return result
    masks=[mask for _,mask in items]
    for i in pos:
        v,mask=items[i]
        for j in neg:
            w,wmask=items[j];shared=mask&wmask
            # The smallest face containing both vertices has exactly the
            # vertices satisfying all inequalities active at both. It is an
            # edge iff it has exactly two vertices.
            if any(t!=i and t!=j and (m&shared)==shared for t,m in enumerate(masks)):continue
            u=primitive(tuple(vals[i]*y-vals[j]*x for x,y in zip(v,w)))
            assert u not in result
            result[u]=shared|bit
    return result

def setup(n,unit,K):
    # Rays (k,c_1,...,c_n,h) normalized by k=1.
    vs=[primitive((K,*([0]*i+[K]*(n-i)),h)) for i in range(n+1) for h in (0,1)]
    cs=[(0,1,*([0]*n)),(1,*([0]*(n-1)),-1,0),(0,*([0]*n),1),(1,*([0]*n),-K)]
    for i in range(n-1):cs.append((0,*[int(j==i+1)-int(j==i) for j in range(n)],0))
    V={v:sum(1<<j for j,c in enumerate(cs) if dot(c,v)==0) for v in vs}
    extra=[(-2,*([1]*n),0),(0,1,*([0]*(n-1)),-(1 if unit else 2))]
    if unit:extra.append((0,-1,*([0]*(n-1)),1))
    b=len(cs)
    for a in extra:V=cut(V,a,1<<b);b+=1
    return V,b

def chambers(n,unit,K):
    vs,b=setup(n,unit,K)
    subs=[tuple(j for j in range(n) if (s>>j)&1) for s in range(1,2**n-1)]
    subs.sort(key=lambda s:(len(s),s));todo=[(vs,())]
    for sub in subs:
        a=(1,*[-int(i in sub) for i in range(n)],0);neg=tuple(-v for v in a);bit=1<<b;b+=1
        new=[]
        for vs,active in todo:
            vals=[dot(a,v) for v in vs]
            if min(vals)>=0:new.append((vs,active+(sub,)))
            elif max(vals)<=0:new.append((vs,active))
            else:
                for r,act in ((a,active+(sub,)),(neg,active)):
                    w=cut(vs,r,bit);assert w;new.append((w,act))
        todo=new
    return [(vs,active) for vs,active in todo]

def indices(mask):
    while mask:
        bit=mask&-mask;yield bit.bit_length()-1;mask-=bit

def triangulate(vs,d):
    # All facets of a face are maximal proper intersections with global
    # active-constraint hyperplanes. A cone from an arbitrary face vertex
    # over all facets not containing it covers that face.
    R=tuple(sorted(vs));F=len(R);masks=[vs[r] for r in R]
    faces={}
    for i,mask in enumerate(masks):
        for b in indices(mask):faces[b]=faces.get(b,0)|(1<<i)
    from functools import lru_cache
    @lru_cache(None)
    def tri(face,dim):
        if face.bit_count()==dim+1:return (face,)
        cand={f&face for f in faces.values()};cand.discard(face);cand.discard(0)
        maximal=[]
        for f in sorted(cand,key=int.bit_count,reverse=True):
            if not any(f&g==f for g in maximal):maximal.append(f)
        apex=min(indices(face),key=lambda i:sum(not(f>>i&1) for f in maximal));bit=1<<apex
        ans=[]
        for f in maximal:
            if not(f&bit):
                ans.extend(s|bit for s in tri(f,dim-1))
        assert ans and all(s.bit_count()==dim+1 for s in ans)
        return tuple(sorted(set(ans)))
    return R,tri((1<<F)-1,d)

def hweights(n,t):
    D=n-1
    w=[t**m*sum((-1)**j*comb(n,j)*t**j for j in range(D-m+1)) for m in range(D+1)]
    den=lcm(*(x.denominator for x in w)); return [int(x*den) for x in w]

def main():
    n,unit,K=map(int,sys.argv[1:4]);samples=[F(t) for t in sys.argv[4:]]
    assert n>=2 and K==n and unit in (0,1)
    cs=chambers(n,bool(unit),K)
    print(n,len(cs),len(samples),unit)
    for j,t in enumerate(samples):print(*[(-1)**(j+1)*v for v in hweights(n,t)])
    for vs,active in cs:
        R,tri=triangulate(vs,n if unit else n+1)
        print(len(R),len(active)+1,len(tri))
        for r in R:print(*r)
        for s in ((),*active):print(len(s),*s)
        for f in tri:print(*indices(f))
if __name__=='__main__':main()
