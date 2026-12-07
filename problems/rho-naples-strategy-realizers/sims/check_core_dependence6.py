#!/usr/bin/env python3
"""Exact checks for the cycle-splicing negative association theorem.
Only Python standard library. The analytical proof uses Reimer, not these tests.
"""
from collections import Counter
from itertools import combinations, product
from math import prod
from random import Random


def trace(f, x, R):
    seen=[]
    while x not in R and x not in seen:
        seen.append(x)
        x=f[x]
    return seen,x


def cycles(f,R):
    cs=set()
    for x in f:
        path,end=trace(f,x,R)
        if end not in R:cs.add(frozenset(path[path.index(end):]))
    return cs


def splice(f,R,special,order):
    # End each opened cycle at its maximum; order cycle maxima decreasingly.
    rank={v:i for i,v in enumerate(order)}
    maxima=sorted((max(c,key=rank.__getitem__) for c in cycles(f,R)),key=rank.__getitem__,reverse=True)
    g=dict(f)
    for i,x in enumerate(maxima):
        g[x]=f[maxima[i+1]] if i+1<len(maxima) else special
    return g,f[maxima[0]] if maxima else special


def unsplice(g,R,special,mark,order):
    rank={v:i for i,v in enumerate(order)}
    path,end=trace(g,mark,R)
    assert end==special
    record=-1; ends=[]
    for i in range(len(path)-1,-1,-1):
        if rank[path[i]]>record:
            record=rank[path[i]]; ends.append(i)
    f=dict(g); start=0
    for endpos in reversed(ends):
        f[path[endpos]]=path[start];start=endpos+1
    assert start==len(path)
    return f


def core(f,R,r,E,survive=False):
    C={r}
    for v in E:
        path,end=trace(f,v,R)
        if set(path)<=E and (end==r or (survive and end not in R)):
            C.add(v)
    return frozenset(C)


def mappings(V,R):
    U=tuple(v for v in V if v not in R)
    for par in product(V,repeat=len(U)):
        yield dict(zip(U,par))


def is_forest(f,R):
    return all(trace(f,x,R)[1] in R for x in f)


def forest_weight(f,w):return prod(w[y] for y in f.values())


def exhaustive():
    pair_count=0; core_count=0; weighted_count=0; rootsets=0; arbitrary_count=0
    rng=Random(62026120702)
    for N in range(1,7):
        V=tuple(range(N)); w={v:2*v+1 for v in V}; W=sum(w.values())
        for q in range(1,N+1):
            for rt in combinations(V,q):
                R=frozenset(rt); U=tuple(v for v in V if v not in R); rootsets+=1
                Fs={tuple(f.items()):f for f in mappings(V,R) if is_forest(f,R)}
                num=0; aggregate=Counter(); expected=sum(forest_weight(f,w) for f in Fs.values())
                assert expected==sum(w[r] for r in R)*W**(len(U)-1) if U else expected==1
                for r in R:
                    pairs=set()
                    for f in mappings(V,R):
                        g,mark=splice(f,R,r,U)
                        assert is_forest(g,R) and unsplice(g,R,r,mark,U)==f
                        key=tuple(g.items()); pair=(key,mark)
                        assert pair not in pairs and key in Fs
                        pairs.add(pair); pair_count+=1
                        # Exact weighted bijection identity and marginal forest law.
                        wf,wg=forest_weight(f,w),forest_weight(g,w)
                        assert w[r]*wf==w[mark]*wg
                        aggregate[key]+=w[r]*wf
                        # All initial segments, arbitrary roots (nested profiles).
                        for k in range(len(U)+1):
                            E=frozenset(U[:k]); Cs=[]
                            for s in R:
                                C=core(f,R,s,E,survive=(s==r))
                                assert C==core(g,R,s,E)
                                assert all(not C&D for D in Cs)
                                Cs.append(C);core_count+=1
                                if s==r:assert core(f,R,s,E)<=C
                        # Reorder to accommodate arbitrary allowed sets at special root.
                        # One deterministic seeded random E per mapping; exhaustive
                        # all E separately for N<=4 to cover all small patterns.
                        Es=[frozenset(v for v in U if rng.randrange(2))]
                        if N<=4:
                            Es=[frozenset(U[i] for i in range(len(U)) if mask>>i&1) for mask in range(1<<len(U))]
                        for E in Es:
                            order=tuple(v for v in U if v in E)+tuple(v for v in U if v not in E)
                            gg,mm=splice(f,R,r,order)
                            assert unsplice(gg,R,r,mm,order)==f
                            assert core(gg,R,r,E)==core(f,R,r,E,True)
                            for s in R-{r}:
                                other=frozenset(v for v in U if rng.randrange(2))
                                assert core(gg,R,s,other)==core(f,R,s,other)
                            arbitrary_count+=1
                    # Exact surjectivity (not just output size): each rooted forest
                    # plus every marked vertex of its selected component.
                    expected_pairs={(key,v) for key,g in Fs.items() for v in V if trace(g,v,R)[1]==r}
                    assert pairs==expected_pairs
                assert set(aggregate)==set(Fs)
                for key,g in Fs.items():
                    assert aggregate[key]==W*forest_weight(g,w)
                    weighted_count+=1
    print('cycle-splice PASS',rootsets,'root sets',pair_count,'bijection pairs',core_count,'nested cores',arbitrary_count,'arbitrary order checks',weighted_count,'weighted forest masses')


def upper_event(profile,patterns):
    # Up-set generated by arbitrary antichain of required sets; groups may
    # contain multiple roots, so these are not only coordinate tail tests.
    return any(all(req<=got for req,got in zip(p,profile)) for p in patterns)


def negative_association_checks():
    rng=Random(62026120703)
    tested=0; strict=0; thresholds=0; witnessed=0
    for N in range(3,8):
        V=tuple(range(N))
        for trial in range(30 if N<7 else 12):
            q=rng.randrange(2,N+1); R=frozenset(rng.sample(V,q)); roots=sorted(R); U=tuple(v for v in V if v not in R)
            w={v:rng.randrange(1,6) for v in V}
            # Arbitrary nonnested allowed sets at different roots; singleton
            # family at each root. The theorem permits nested profiles too.
            Es={r:frozenset(v for v in U if rng.randrange(2)) for r in R}
            mass=Counter()
            for f in mappings(V,R):
                if is_forest(f,R):
                    mass[tuple(core(f,R,r,Es[r]) for r in roots)]+=forest_weight(f,w)
            total=sum(mass.values())
            for i,j in combinations(range(q),2):
                for a in range(2,len(Es[roots[i]])+2):
                    for b in range(2,len(Es[roots[j]])+2):
                        A=B=AB=0
                        for cs,z in mass.items():
                            x=len(cs[i])>=a;y=len(cs[j])>=b
                            A+=z*x;B+=z*y;AB+=z*(x and y)
                        assert AB*total<=A*B
                        thresholds+=1;strict+=AB*total<A*B
            for _ in range(25):
                cut=rng.randrange(1,q); order=rng.sample(range(q),q); I=order[:cut]; J=order[cut:]
                pat=lambda L:[tuple(frozenset(v for v in Es[roots[i]] if rng.randrange(2)) for i in L) for _ in range(rng.randrange(1,4))]
                pa,pb=pat(I),pat(J)
                A=B=AB=0
                for cs,z in mass.items():
                    a=upper_event([cs[i] for i in I],pa); b=upper_event([cs[j] for j in J],pb)
                    A+=z*a;B+=z*b;AB+=z*(a and b)
                assert AB*total<=A*B
                tested+=1;strict+=AB*total<A*B
            # Independent random modifications outside each witness: check that
            # all memberships certified by the witness remain present.
            for _ in range(50):
                f={v:rng.choice(V) for v in U}; special=rng.choice(roots)
                Cs={r:core(f,R,r,Es[r],r==special) for r in R}
                for i,j in combinations(roots,2):assert not Cs[i]&Cs[j]
                for r in R:
                    g={v:f[v] if v in Cs[r] else rng.choice(V) for v in U}
                    assert Cs[r]<=core(g,R,r,Es[r],r==special)
                    witnessed+=1
    print('negative association PASS',thresholds,'tail checks',tested,'group upset checks',strict,'strict',witnessed,'witness modifications')

if __name__=='__main__':
    exhaustive()
    negative_association_checks()
