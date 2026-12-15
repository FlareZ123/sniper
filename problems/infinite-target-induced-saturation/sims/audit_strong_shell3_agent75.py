#!/usr/bin/env python3
"""Independent witness and exact isomorphism audit of order-ten C++ output."""
import itertools as I
import re
import sys
from collections import Counter

def clique(g, s):
    return all(g[a] >> b & 1 for a,b in I.combinations(s,2))

def triangle(g,s):
    return any(clique(g,t) for t in I.combinations(s,3))

def free(g):
    V=range(len(g))
    return all(not triangle(g,[v for v in V if (g[a]&g[b])>>v&1])
               for a,b in I.combinations(V,2) if not g[a]>>b&1)

def validate(g,h,r,gaps):
    V=range(len(g)); n=len(g)
    assert free(g) and free(h)
    assert all(not clique(g,[b for b in V if g[a]>>b&1]) and
               triangle(g,[b for b in V if g[a]>>b&1]) for a in V)
    assert r[3]==max(r) and all(r[a+1]>=r[a]+2 for a in range(3))
    for k,gap in enumerate(gaps):
        assert r[4+k]==r[gap]+1==r[gap+1]-1
    for a,b in I.combinations(V,2):
        assert bool(g[a]>>b&1)==bool((h[a]>>b&1) and abs(r[a]-r[b])>=2)
    for a in V:
        s=[b for b in V if g[a]>>b&1 and r[b]<r[a]]
        assert clique(h,s) or not triangle(h,s)
    bad=[]
    for s in I.combinations(V,4):
        if triangle(h,s) and not clique(h,s):
            co=[v for v in V if all(h[v]>>b&1 for b in s)]
            if co:bad.append((set(s),set(co)))
    for m in range(1,1<<n):
        s={v for v in V if m>>v&1}
        cl=set(s)
        while True:
            new=cl.union(*(co for p,co in bad if p<=cl))
            if new==cl:break
            cl=new
        assert max(r[v] for v in cl)<=1+max(r[v] for v in s)

def iso(g,h):
    n=len(g); V=range(n)
    gd=[x.bit_count() for x in g]; hd=[x.bit_count() for x in h]
    if sorted(gd)!=sorted(hd):return False
    d=sorted(set(gd)); src=[[i for i in V if gd[i]==k] for k in d]
    dst=[[i for i in V if hd[i]==k] for k in d]
    for imgs in I.product(*(I.permutations(t) for t in dst)):
        p=[None]*n
        for a,b in zip(src,imgs):
            for i,j in zip(a,b):p[i]=j
        if all(bool(g[i]>>j&1)==bool(h[p[i]]>>p[j]&1)
               for i,j in I.combinations(V,2)):
            return True
    return False

def main():
    reps=[]; count=0
    for line in open(sys.argv[1]):
        if not line.startswith("STRONG"):continue
        gaps,g,h,r=[tuple(map(int,re.search(k+r"=([\d,]+)",line)[1].strip(",").split(",")))
                    for k in ("gaps","J","H","ranks")]
        validate(g,h,r,gaps); count+=1
        for rep in reps:
            if iso(g,rep):break
        else:reps.append(g)
    assert count==37 and len(reps)==14,(count,len(reps))
    print("PASS: 37 independently checked witnesses, 14 exact isomorphism classes",
          Counter(sum(x.bit_count() for x in g)//2 for g in reps))
    for g in reps:print("representative",g)

if __name__=="__main__":main()
