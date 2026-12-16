#!/usr/bin/env python3
"""Independent folded-rank and affine-template diagnostics (Agent15).

No dependency on Agent17's implementation. All arithmetic is integer exact.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from math import comb, prod


def poly_add(p, q, scale=1):
    p = p.copy()
    for i, c in q.items():
        p[i] += scale*c
        if p[i] == 0:
            del p[i]
    return p


def poly_mul(p, q):
    r = Counter()
    for i, a in p.items():
        for j, b in q.items():
            r[i+j] += a*b
    return Counter({i: c for i, c in r.items() if c})


def block_poly(*gaps):
    p = Counter({0:1})
    for g in gaps:
        p = poly_mul(p, Counter({0:1,g:-1}))
    return p


def H2(S, L):
    p = Counter()
    for a,b in combinations(S,2):
        p = poly_add(p, block_poly(a,b-a,L-b))
    return p


def fold(S, L):
    return tuple(sorted(Counter(min(p,L-p) for p in S).items()))


def singles(f,L):
    return tuple(x for x,c in f if 2*x<L and c==1)


def difference(x,y,L):
    return poly_mul(Counter({y-x:-1}),poly_mul(poly_mul(block_poly(x),block_poly(x)),block_poly(L-2*y)))


def predicted_delta(S,T,L):
    fs = fold(S,L)
    assert fs == fold(T,L)
    x = singles(fs,L)
    a,b = set(S),set(T)
    p = Counter()
    for i,j in combinations(x,2):
        same1 = (i in a)==(j in a)
        same2 = (i in b)==(j in b)
        p = poly_add(p,difference(i,j,L),int(same1)-int(same2))
    return p


def orbit(S,L):
    return min(S,tuple(L-p for p in S[::-1]))


def continuant(S,n,amplitude):
    # exact polynomial in t, stored low-to-high
    prev,cur=[0],[1]
    S=set(S)
    for i in range(1,n+1):
        a=amplitude if i in S else 0
        nxt=[0]*(len(cur)+1)
        for j,c in enumerate(cur):
            nxt[j+1]+=c
            nxt[j]-=a*c
        for j,c in enumerate(prev):
            nxt[j]-=c
        prev,cur=cur,nxt
    return tuple(cur)


def folded_check(nmax=13):
    words=relations=fibres=0
    for n in range(1,nmax+1):
        L=n+1
        groups=defaultdict(list)
        for k in range(n+1):
            for S in combinations(range(1,n+1),k):
                groups[fold(S,L)].append((S,H2(S,L)))
                words+=1
        for f,items in groups.items():
            S,H=items[0]
            x=singles(f,L)
            mult=Counter(b-a for a,b in zip(x,x[1:]))
            bound=prod(comb(c,c//2) for c in mult.values())
            by_h=defaultdict(set)
            for T,K in items:
                assert poly_add(K,H,-1)==predicted_delta(T,S,L),(n,S,T)
                by_h[tuple(sorted(K.items()))].add(orbit(T,L))
                relations+=1
            for fibre in by_h.values():
                assert len(fibre)<=bound,(n,f,bound,fibre)
                fibres+=1
    print('PASS folded exact: words',words,'rank differences',relations,'fibres',fibres)


def amplitude_check(nmax=12):
    good=words=0
    for n in range(1,nmax+1):
        L=n+1
        for k in range(n+1):
            buckets=defaultdict(list)
            for S in combinations(range(1,n+1),k):
                x=singles(fold(S,L),L)
                ds=[b-a for a,b in zip(x,x[1:])]
                regular=len(ds)==len(set(ds))
                buckets[continuant(S,n,2)].append((orbit(S,L),regular))
                words+=1
                good+=regular
            for bucket in buckets.values():
                if any(reg for _,reg in bucket):
                    assert len({o for o,_ in bucket})==1,(n,k,bucket)
    print('PASS exact amplitude 2:',words,'words,',good,'regular')


# Template quotient: different construction from author's ordered endpoint /
# interior matchings. Here enumerate arbitrary position subsets, map labels by
# a full injection, use weak-order masks, and canonically sort variable columns
# ASCENDING (author uses descending). Counts should be invariant under either
# choice of canonical representative.
E={0,5}
def placements(r):
    for gp in combinations(range(6),r):
        for hp in permutations(range(6),r):
            if all((a in E)==(b in E) for a,b in zip(gp,hp)):
                yield gp,hp


def weak_orders(r):
    # Ordered set partitions, encoded via an ordered sequence of disjoint
    # nonempty blocks. No dependence on rank-assignment implementation.
    def go(left, blocks):
        if not left:
            rank=[None]*r
            for t,block in enumerate(blocks):
                for i in block: rank[i]=t
            yield tuple(rank)
            return
        left=tuple(sorted(left))
        for m in range(1,len(left)+1):
            for block in combinations(left,m):
                yield from go(set(left)-set(block),blocks+[block])
    yield from go(set(range(r)),[])


def canonical(g,h,groups):
    # Each group is a permutable variable-coordinate class; all other columns
    # are singleton classes. Store least row-major representative under path
    # reversals/exchange and canonical column sorting.
    z=[]
    for a,b in [(g,h),(h,g)]:
        for A in [a,a[::-1]]:
            for B in [b,b[::-1]]:
                rows=A+B
                order=[]
                for group in groups:
                    order.extend(sorted(group,key=lambda i:tuple(row[i] for row in rows)))
                z.append(tuple(tuple(row[i] for i in order) for row in rows))
    return min(z)


def low_templates(r):
    result=set()
    orders=list(weak_orders(r))
    for gp,hp in placements(r):
        G=[i for i in range(6) if i not in gp]
        H=[i for i in range(6) if i not in hp]
        for rank in orders:
            t=max(rank)+1
            # Distinct equally spaced sample values suffice to order pair
            # sums for <=3 labels: any two pairs share a vertex. Ties are exact
            # rank ties. No inequality assumption is made by this sample.
            counts=defaultdict(lambda:[0,0])
            for i,j in combinations(range(r),2):
                e=int(gp[i] in E)+int(gp[j] in E)
                if e<2:
                    key=tuple(sorted((rank[i],rank[j])))
                    counts[key][e]+=int(abs(gp[i]-gp[j])==1)-int(abs(hp[i]-hp[j])==1)
            diff=[(key,v) for key,v in sorted(counts.items()) if any(v)]
            if not diff: continue
            (a,b),(d0,d1)=diff[0]
            S=(-d0+2*d1,-d1)
            for high in product((False,True),repeat=2*(6-r)):
                gh=[i for i,up in zip(G,high) if up]
                hh=[i for i,up in zip(H,high[6-r:]) if up]
                if bool(gh)!=bool(hh): continue
                if any(sum((i in E)==bool(e) for i in G if i not in gh)-sum((i in E)==bool(e) for i in H if i not in hh)!=S[e] for e in (0,1)): continue
                n=t+len(gh)+len(hh)
                s=tuple(int(i<=a)+int(i<=b) if i<t else 0 for i in range(n))
                g=[s]*6;h=[s]*6
                for i,u,v in zip(range(r),gp,hp):
                    g[u]=h[v]=tuple(int(j<=rank[i]) if j<t else 0 for j in range(n))
                for z,(rows,j) in enumerate([(g,i) for i in gh]+[(h,i) for i in hh],t):
                    rows[j]=tuple(a+int(i==z) for i,a in enumerate(s))
                result.add(canonical(g,h,[[i] for i in range(t)]+[list(range(t,n))]))
    return result


def four_templates():
    result=set()
    for gp,hp in placements(4):
        G=[i for i in range(6) if i not in gp]
        H=[i for i in range(6) if i not in hp]
        for mode in (0,1):
            n=7 if mode==0 else 6
            u=lambda *js:tuple(js.count(i) for i in range(n))
            for gg in permutations(G):
                for hh in permutations(H):
                    if mode==1 and ((gg[0] in E)==(hh[0] in E)):continue
                    if mode==1 and ((gg[1] in E)==(hh[1] in E)):continue
                    g=[None]*6;h=[None]*6
                    for i,a,b in zip(range(4),gp,hp):g[a]=h[b]=u(i)
                    g[gg[0]]=u(4)
                    if mode==0:
                        g[gg[1]]=u(4,5,6);h[hh[0]]=u(4,5);h[hh[1]]=u(4,6)
                    else:
                        g[gg[1]]=u(4,5);h[hh[0]]=u(4);h[hh[1]]=u(4,5)
                    result.add(canonical(g,h,[list(range(4)),[4],list(range(5,n))]))
    return result


def template_check():
    counts=(24,len(low_templates(2)),len(low_templates(3)),len(four_templates()))
    assert counts==(24,306,1358,372),counts
    print('PASS independently constructed affine-template orbit counts:',counts)

if __name__=='__main__':
    folded_check();amplitude_check();template_check()


def extension_regular(x,L):
    ds=[b-a for a,b in zip(x,x[1:])]
    counts=Counter(ds)
    repeated={i for i,d in enumerate(ds) if counts[d]>1}
    if any(j-i<=2 for i,j in combinations(sorted(repeated),2)):
        return False
    objects=[]
    for i in range(len(ds)-1):
        objects.append((ds[i]+ds[i+1],{i,i+1}))
    for i,d in enumerate(ds):
        objects.append((x[i+1],{i}))
        objects.append((L-x[i]-x[i+1],{i}))
    all_values=Counter(v for v,_ in objects)
    return all(v not in counts and all_values[v]==1
               for v,I in objects if repeated&I)


def extension_check():
    import random
    rng=random.Random(1503870)
    tried=good=good_repeated=patterns=0
    tests=[((20,23,30,41,44),200)]
    for _ in range(500):
        L=rng.randrange(40,400)
        m=(L-1)//2
        s=rng.randrange(2,min(m,9)+1)
        tests.append((tuple(sorted(rng.sample(range(1,m+1),s))),L))
    for x,L in tests:
        tried+=1
        if not extension_regular(x,L):continue
        good+=1
        ds=[b-a for a,b in zip(x,x[1:])]
        good_repeated+=len(set(ds))<len(ds)
        seen=set()
        for bits in product((0,1),repeat=len(x)-1):
            eps=(0,)+bits
            S=tuple(sorted(a if not e else L-a for a,e in zip(x,eps)))
            h=H2(S,L)
            key=tuple(sorted((j,c%4) for j,c in h.items() if c%4))
            assert key not in seen,(x,L,S)
            seen.add(key)
            patterns+=1
    assert good_repeated>=1
    print('PASS extension regularity:',tried,'fold sets,',good,'regular,',good_repeated,'with repeated spacings,',patterns,'mod-4 orientation classes')

if __name__=='__main__': extension_check()
