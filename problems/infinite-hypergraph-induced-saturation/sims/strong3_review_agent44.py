from itertools import combinations, permutations, product

ROWS={5:[(0x7,1,'023',898,'012',66),(0x1f,0,'123',1023,'012',0),(0x57,0,'023',0,'012',0)],6:[(0x7f,0,'123',262143,'012',0),(0xff,0,'123',0,'012',0),(0x47f,0,'345',0,'012',0),(0x4ff,0,'124',0,'012',0),(0x67f,0,'034',0,'012',0),(0x6af,0,'124',0,'012',0),(0x6bf,0,'124',0,'012',0),(0xc7f,0,'345',0,'012',0),(0xcff,0,'125',0,'012',0),(0xd7f,0,'034',0,'012',0),(0xd9f,0,'135',0,'012',0),(0xdbf,0,'135',0,'012',0),(0xfb6,0,'012',0,'013',0),(0xfb7,0,'125',0,'012',0),(0x1c7f,0,'034',229688,'012',0),(0x1ccf,0,'035',0,'012',0),(0x1cdf,0,'035',0,'012',0),(0x2df3,0,'014',0,'012',0),(0x3cf9,0,'035',0,'012',0)]}

def check(n):
    V=tuple(range(n)); T=list(combinations(V,3)); I={e:i for i,e in enumerate(T)}; full=(1<<len(T))-1
    pairs=list(combinations(V,2)); link={p:sum(1<<i for i,t in enumerate(T) if set(p)<=set(t)) for p in pairs}
    # Generate all exceptional masks from a disjoint zero pair and one pair.
    candidates=set()
    for p,q in permutations(pairs,2):
        if set(p)&set(q): continue
        free=full^(link[p]|link[q]); s=free
        while True:
            h=s|link[q]
            z={v for a,m in link.items() if not h&m for v in a}
            u={v for a,m in link.items() if h&m==m for v in a}
            if n-min(len(z),len(u))<4: candidates.add(h)
            if not s: break
            s=(s-1)&free
    # Cover by disjoint permutation/complement orbits of the manuscript table.
    orbit_union=set()
    for h in [x[0] for x in ROWS[n]]+([15] if n==5 else []):
        E=[t for i,t in enumerate(T) if h>>i&1]
        orb={sum(1<<I[tuple(sorted(p[v] for v in e))] for e in E) for p in permutations(V)}
        orb|={full^x for x in orb}
        assert not orb&orbit_union
        orbit_union|=orb
    assert orbit_union==candidates
    # Exact independent test: encode a map as an ordered length-n tuple of
    # labels; old-exclusive label n leaves old-only triples unconstrained.
    # Check all partial-domain maps, using precomputed allowed triple masks.
    tests=0; validold=0
    for h,c,r0,m0,r1,m1 in ROWS[n]:
        for t,r,m in [(0,r0,m0),(1,r1,m1)]:
            R=tuple(map(int,r)); D=tuple(x for x in V if x not in R)
            assert h>>I[R]&1==t
            def col(a,b,d):
                s=sorted((a,b,d)); a,b,d=s
                if d==n:
                    return c if any(x in D for x in s) else None
                if a<b<d: return ((h>>I[tuple(s)])&1)^int(tuple(s)==R)
                x,y=(a,d) if a==b else (b,a)
                if x not in D: return -1
                return (m>>(n*D.index(x)+y))&1
            # Restrict only on triples wholly in the gadget or crossing.
            colors={s:col(*s) for s in product(range(n+1),repeat=3)}
            constraints=[(a,b,d,(h>>i)&1) for i,(a,b,d) in enumerate(T)]
            for f in product(range(n+1),repeat=n):
                if any(f.count(x)>1 for x in R): continue
                if n in f and not any(x in D for x in f):
                    # wholly old side: not an obstruction
                    continue
                tests+=1
                if all(colors[f[a],f[b],f[d]] in (None,k) for a,b,d,k in constraints):
                    raise AssertionError((n,h,r,f))
    print(n,len(candidates),len(ROWS[n]),tests,'PASS')

def ordered():
    T=list(combinations(range(5),3)); I={e:i for i,e in enumerate(T)}
    H={t for i,t in enumerate(T) if 15>>i&1}; orb={frozenset(tuple(sorted(p[v] for v in t)) for t in H) for p in permutations(range(5))}
    covered=set()
    for w in product(range(2),repeat=5):
        E=frozenset((a,b,c) for a,b,c in T if w[a]^w[b]); assert len(E)!=4
        for t in T:
            if E^frozenset([t]) in orb: covered.add(tuple(w[v] for v in t))
    assert covered==set(product(range(2),repeat=3)); print('ordered 8/8 PASS')

if __name__=='__main__':
    check(5);check(6);ordered()
