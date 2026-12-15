#!/usr/bin/env python3
"""Integer-only replay of Agent 8's order-23 complete-rectangle theorem."""
from functools import lru_cache
from itertools import combinations, product

@lru_cache(None)
def mul(a,b):
    c=[0]*7
    for i in range(4):
        for j in range(4): c[i+j]+=a[i]*b[j]
    for i in (6,5,4):
        c[i-4]-=c[i]; c[i-2]-=3*c[i]
    return tuple(c[:4])

ONE=(1,0,0,0); X=(0,1,0,0); Y=(1,1,0,0)
@lru_cache(None)
def power(v,k):
    return ONE if k==0 else mul(power(v,k-1),v)
@lru_cache(None)
def block(a,b):
    return tuple(u+v-(i==0) for i,(u,v) in enumerate(zip(power(Y,a),power(Y,b))))
def dot(a,b): return sum(x*y for x,y in zip(a,b))

def shapes(q,r,lo=(1,1)):
    # Each positive-row complete component is sorted lexicographically.
    # Hall requires b>=a. The remaining columns are isolated.
    if q==0:
        yield ((0,r),); return
    for a in range(lo[0],q+1):
        for b in range(max(a,lo[1] if a==lo[0] else a),r-q+a+1):
            for tail in shapes(q-a,r-b,(a,b)): yield ((a,b),)+tail

@lru_cache(None)
def states(ws):
    if not ws: return {(0,0,ONE)}
    a,b=ws[-1]
    return {(i+j,k+max(j,l),mul(v,block(j,l)))
            for i,k,v in states(ws[:-1])
            for j in range(a+1) for l in range(b+1)}

def profiles(h):
    edges=list(combinations(range(h),2)); out=set()
    for m in range(1<<len(edges)):
        E={e for i,e in enumerate(edges) if m>>i&1}
        out.add(tuple(sum(all(e in E for e in combinations(c,2))
                      for c in combinations(range(h),t)) for t in range(1,h+1)))
    return out

def base_target(ws):
    v=ONE
    for a,b in ws: v=mul(v,block(a,b))
    return tuple(-x for x in v)

def vectors(ws,h):
    q=sum(a for a,b in ws);r=sum(b for a,b in ws); S=states(ws)
    return [{mul(power(X,t),v) for a,b,v in S if a+t<=q and b+t<=r}
            for t in range(1,h+1)]

# Proposed integer directions only; the verification below maximizes on the
# complete exact lattice of admissible count profiles, not a floating hull.
DIRS={
7:[(-10000,-792,3849,314),(-10000,-3904,3837,1510),(-10000,-10000,3871,3904),(-10000,308,3895,-118),(-10000,-2828,3885,1114),(-10000,-4006,3958,1585),(-100,-100,40,40),(100,100,100,100),(28,-100,-10,40),(-10000,1399,3858,-534),(100,100,66,100),(-10000,2832,3874,-1091),(-100,-100,39,39),(-10000,-89,3848,44),(-100,2,40,-1),(-18,-100,8,40),(-100,-100,41,39)],
8:[(-10000,-10000,3842,3846),(10000,-10000,-3749,3928),(-100,-22,40,8),(-100,-100,42,39),(100,100,100,100),(100,100,76,100),(-100,-100,41,40),(100,-100,100,41),(-100,-100,41,39)]}
ROOT={
((1,2),(1,2),(5,8),(0,0)):(-100,11,39,-4),
((1,2),(6,9),(0,1)):(-100,31,39,-12),
((1,2),(6,10),(0,0)):(-100,40,39,-15),
((1,3),(6,9),(0,0)):(-100,43,39,-17),
((2,3),(5,9),(0,0)):(-100,44,39,-17),
((2,4),(5,8),(0,0)):(-100,41,39,-16)}

def rooted_gap(ws,L):
    q=sum(a for a,b in ws);r=sum(b for a,b in ws)
    assert (q,r)==(7,12)
    dims=tuple(x+1 for pair in ws for x in pair)
    # Lex order visits every immediate predecessor before its child.
    down=[{} for _ in range(4)]; best=None
    for z in product(*(range(d) for d in dims)):
        row=sum(z[::2]);rank=sum(max(a,b) for a,b in zip(z[::2],z[1::2]));v=ONE
        for a,b in zip(z[::2],z[1::2]):v=mul(v,block(a,b))
        w=[dot(L,mul(power(X,t),v)) for t in range(1,5)]
        for t in range(1,5):
            opts=[w[t-1]] if row+t<=q and rank+t<=r else []
            for i,a in enumerate(z):
                if a:
                    p=z[:i]+(a-1,)+z[i+1:]
                    x=down[t-1][p]
                    if x is not None:opts.append(x)
            down[t-1][z]=max(opts) if opts else None
        if row+1<=q and rank+1<=r:
            vals=[d[z] for d in down]
            assert all(x is not None for x in vals)
            s=12*w[0]+18*vals[1]+12*vals[2]+3*vals[3]
            best=s if best is None else max(best,s)
    assert best is not None
    return 3*dot(L,base_target(ws))-best

def main():
    for q in (7,8):
        h=11-q; P=profiles(h); seen=set(); ordinary=0; rooted=0; margin=None; rgaps=[]
        for ws in shapes(q,12):
            assert ws not in seen;seen.add(ws)
            assert sum(a for a,b in ws)==q and sum(b for a,b in ws)==12
            assert all(a<=b for a,b in ws)
            b=base_target(ws);V=vectors(ws,h);remain=set(P)
            for L in DIRS[q]:
                M=[max(dot(L,v) for v in A) for A in V];goal=dot(L,b)
                for c in tuple(remain):
                    gap=goal-sum(x*y for x,y in zip(c,M))
                    if gap>0:
                        remain.remove(c);ordinary+=1
                        margin=gap if margin is None else min(margin,gap)
                if not remain:break
            if remain:
                assert q==7 and ws in ROOT and remain=={(4,6,4,1)},(q,ws,remain)
                g=rooted_gap(ws,ROOT[ws]);assert g>0,(ws,g)
                rooted+=1;rgaps.append(g)
            # Bound caches on a small verifier; no effect on enumeration.
            if len(seen)%50==0:states.cache_clear();mul.cache_clear()
        assert len(seen)=={7:555,8:561}[q]
        assert len(P)=={7:9,8:4}[q]
        assert ordinary+rooted==len(seen)*len(P)
        print(f'q={q}: shapes={len(seen)}, profiles={len(P)}, separate={ordinary}, rooted={rooted}, min separate gap={margin}, rooted gaps={sorted(rgaps)}')
    print('PASS: all complete-rectangle components, both clique caps, arbitrary marks')

if __name__=='__main__':main()
