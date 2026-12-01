#!/usr/bin/env python3
"""Agent 15: exact finite path and theta-block slot certificates.
No external libraries. Python 3.10+; run without -O (assertions are checks).
"""
from collections import defaultdict, Counter
from functools import lru_cache, reduce
from itertools import product

I = (1, 2, 4, 8)
R = (0, 0, 1, 2)
def edge(w):
    out = [0]*4
    for r,b,q in product(range(2),repeat=3):
        l = 1-q
        if w == 1 and r == l:
            out[2*r+b] |= 1 << (2*q+(b^(1-r)))
        if w == 2 and r+l <= 1:
            out[2*r+b] |= 1 << (2*q+(b^(r+l)))
    return tuple(out)
A,B = edge(1),edge(2)
@lru_cache(None)
def mul(a,b):
    return tuple(reduce(int.__or__,(b[i] for i in range(4) if x>>i&1),0) for x in a)
def closure(gens):
    out = [I]; seen = {I}
    for m in out:
        for g in gens:
            n = mul(m,g)
            if n not in seen: seen.add(n); out.append(n)
    return out
TAIL = closure((A,B))
assert len(TAIL) == 29
assert len(closure((A,B,R))) == 102
def mask(m):
    return sum(1 << (4*s+2*t+p) for s,t,p in product(range(2),repeat=3)
               if m[2*s] >> (2*(1-t)+p) & 1)
@lru_cache(None)
def masks_with_tail(m):
    return sum(mask(mul(m,t)) << (8*j) for j,t in enumerate(TAIL))
FULL = (1 << (8*len(TAIL)))-1
@lru_cache(None)
def root_products(w):
    """All subsets of actual internal vertices, indexed by bits 0..n-2."""
    n = len(w); out=[]
    for m in range(1<<(n-1)):
        z=I
        for i,x in enumerate(w,1):
            z=mul(z,A if x==1 else B)
            if i<n and m>>(i-1)&1: z=mul(z,R)
        out.append(z)
    return tuple(out)
def robust_union(w, f, full, maxslots=3):
    """Union over slot systems of the intersection over their independent choices.
    Only ordered noninterleaving two-vertex pairs are enumerated.
    f maps each root product to the bit mask of accepted obligations.
    """
    ms=[f(z) for z in root_products(w)]; ans=0; n=len(w)-1
    def visit(choices,last,k):
        nonlocal ans
        if ans==full:return
        ans |= reduce(int.__and__,(ms[m] for m in choices),full)
        if k==maxslots:return
        for a in range(last+1,n-1):
            for b in range(a+1,n):
                visit([m|1<<j for m in choices for j in (a,b)],b,k+1)
    visit([0],-1,0)
    return ans

def threshold_words(w=(),L=0):
    if L>=11:yield w;return
    for x in (1,2):yield from threshold_words(w+(x,),L+x)
def short_words(w=(),L=0):
    if L:yield w,L
    for x in (1,2):
        if L+x<=10:yield from short_words(w+(x,),L+x)

def check_paths():
    words=list(threshold_words())
    assert len(words)==233
    for w in words:assert robust_union(w,masks_with_tail,FULL)==FULL,w
    print('universal path: 233 prefixes,',len(words)*len(TAIL)*8,'obligations, all pass')
    profiles=defaultdict(set)
    for w,L in short_words():profiles[L].add(robust_union(w,mask,255))
    print('short profiles:',{L:[hex(m) for m in sorted(v)] for L,v in sorted(profiles.items())})
    P=[(L,m) for L,vs in sorted(profiles.items()) for m in sorted(vs)]+[(15,255)]
    assert len(P)==30
    return P

@lru_cache(None)
def combine(A,B,e):
    return sum(1<<(4*s+2*t+p) for s,t,p in product(range(2),repeat=3)
      if any((A>>(4*s+2*x+k)&1) and (B>>(4*y+2*t+(k^p))&1)
             for x,y,k in product(range(2),repeat=3) if x+y+e==1))
@lru_cache(None)
def feasible(a,b,c):
    return any(all(M>>(4*int(i==u)+2*int(i==v)+p)&1 for i,M in enumerate((a,b,c)))
               for u,v,p in product(range(3),range(3),range(2)))

def check_theta(P):
    # Path with prescribed parent x is split u--x--v. The other paths c,d go u--v.
    # Universal >=11 segment has conservative length 15 for testing weighted girth.
    # Deduplicate only by combined exact feasible endpoint mask and capped sum.
    D=defaultdict(set)
    for (La,ma),(Lb,mb),e in product(P,P,range(2)):
        D[min(15,La+Lb),combine(ma,mb,e),e].add(((La,ma),(Lb,mb)))
    assert len(D)==217
    checked=0; bad=[]; actual_bad=set()
    for (L,m,e),ab in sorted(D.items()):
        for Lc,mc in P:
            if L+Lc<15:continue
            for Ld,md in P:
                if min(L+Ld,Lc+Ld)<15:continue
                checked+=1
                if not feasible(m,mc,md):
                    bad.append((L,m,e,Lc,mc,Ld,md))
                    for a,b in ab:actual_bad.add((a,b,e,(Lc,mc),(Ld,md)))
    expected={(a,b,1,(8,c),(8,d))
              for a,b in (((2,0x28),(5,0x6a)),((5,0x6a),(2,0x28)))
              for c,d in product((0x7e,0xfe),repeat=2)}
    assert checked==45001 and len(bad)==8 and actual_bad==expected
    print('theta: 217 split profiles,',checked,'checks, 8 exceptional profiles')
    for a,b,e,c,d in sorted(actual_bad): print('exception',a,b,e,c,d)

def check_optional_paths():
    # One fixed slot system must cover all eight endpoint states at each tail.
    # For each endpoint state, the subset of used slots may be different.
    def words(w=(),L=0):
        if L>=13:yield w;return
        for x in (1,2):yield from words(w+(x,),L+x)
    goal=(1<<len(TAIL))-1
    by_depth=Counter(); prefixes=0
    for w in words():
        prefixes+=1; needed=goal; n=len(w)-1
        ms=[masks_with_tail(z) for z in root_products(w)]
        # coverage = union of intersections for all subsets of the optional slots.
        def visit(subsets,coverage,last,k,budget):
            nonlocal needed
            cover=0
            for j in range(len(TAIL)):
                if (needed>>j&1) and (coverage>>(8*j)&255)==255:cover|=1<<j
            by_depth[k]+=cover.bit_count();needed&=~cover
            if k==budget or not needed:return
            for a in range(last+1,n-1):
                for b in range(a+1,n):
                    new=[];cv=coverage
                    for choice in subsets:
                        other=[m|1<<j for m in choice for j in (a,b)]
                        cv|=reduce(int.__and__,(ms[m] for m in other),FULL)
                        new.append(other)
                    visit(subsets+new,cv,b,k+1,budget)
                    if not needed:return
        for k in range(min(4,n//2)+1):
            visit([[0]],ms[0],-1,0,k)
            if not needed:break
        assert not needed,w
    assert prefixes==610 and sum(by_depth.values())==610*29
    print('optional universal path: 610 prefixes,',610*29,'all-state obligations, all pass',dict(sorted(by_depth.items())))

if __name__=='__main__':
    check_theta(check_paths())
    check_optional_paths()
