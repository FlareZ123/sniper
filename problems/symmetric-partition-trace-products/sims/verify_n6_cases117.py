"""Enumerate all pure-diagonal support cases for n=6 and their proof targets.
Output rows: case id, target numerator (denominator 64), 6 diagonal colors,
15 edge support masks, 15 quadratic weights. Pipe to verify_n6_agent117.
Case 552 is replaced by three endpoint subcases, with the fourth proved in
trace_product_n6_117.md. All other cases are tested directly.
"""
from itertools import combinations, permutations, product
n=6
E=list(combinations(range(n),2)); idx={e:i for i,e in enumerate(E)}
P=list(permutations(range(3))); V=list(permutations(range(n)))
VP=[tuple(idx[tuple(sorted((v[a],v[b])))] for a,b in E) for v in V]
MT={p:{m:sum(1<<p[c] for c in range(3) if m>>c&1) for m in (1,2,4,3,5,6)} for p in P}
patterns=[(0,)*6,(0,)*5+(1,),(0,)*4+(1,1),(0,)*4+(1,2),(0,)*3+(1,1,1),(0,)*3+(1,1,2),(0,0,1,1,2,2)]
expected=[156,544,1144,996,704,3568,868]

def cases():
    for pat,count in zip(patterns,expected):
        d=pat
        choices=[(1<<d[a],7^(1<<d[a])) if d[a]==d[b] else (7^(1<<d[a]),7^(1<<d[b])) for a,b in E]
        group=[(vp,MT[p]) for v,vp in zip(V,VP) for p in P if all(p[d[a]]==d[v[a]] for a in range(n))]
        seen=set(); k=0
        for masks in product(*choices):
            if masks in seen:continue
            for vp,mt in group:
                out=[0]*15
                for e,f in enumerate(vp):out[f]=mt[masks[e]]
                seen.add(tuple(out))
            w=tuple(0 if m.bit_count()==1 else 2 if d[a]==d[b] else 1 for m,(a,b) in zip(masks,E))
            k+=1;yield d,masks,w
        assert seen==set(product(*choices)) and k==count

def k33(m):
    H=[e for e,a in zip(E,m) if a==6]
    return len(H)==9 and any(all((u in U)!=(v in U) for u,v in H) for U in combinations(range(6),3))

if __name__=='__main__':
    count=0;k33_count=0;hard_count=0
    for i,(d,m,w) in enumerate(cases()):
        count+=1
        if i==552:
            assert d==(0,0,0,0,0,1)
            assert m==(1,1,6,6,6,1,6,6,6,6,6,6,1,5,5)
            # t1,t2 are the edges 35,45. Their 00 endpoint is analytic.
            for k,(t1,t2) in enumerate(((0,1),(1,0),(1,1)),1):
                mm=list(m);ww=list(w)
                for e,t in ((13,t1),(14,t2)):
                    mm[e]=4 if t else 1;ww[e]=0
                print(8000+k,848-64*(t1+t2),*d,*mm,*ww)
            hard_count+=1;continue
        target=849
        if len(set(d))==1:
            if k33(m):target=864;k33_count+=1
            else:target=863
        print(i,target,*d,*m,*w)
    assert count==7980 and k33_count==1 and hard_count==1
