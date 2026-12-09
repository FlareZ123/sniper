"""Exact projected low-kernel certificate for the constant 4/12 branch.

All coordinates are binary. See the accompanying manuscript for the
finite relaxation and the analytic contradiction; no full matrix search.
"""
from itertools import combinations, product
from functools import lru_cache
from collections import Counter

A = (102,156,250,375,397,491)  # heavy Singer sextet
B = (115,142,253,354,415,492)  # light Singer sextet
I = 273
L = frozenset((0,1,2,4))       # tetrahedron in Z = F_2^4
R = frozenset(range(8))        # direction of its affine hull

def span(xs):
    s = {0}
    for x in xs:
        s |= {x ^ y for y in s}
    return frozenset(s)

def rank(xs):
    return len(span(xs)).bit_length()-1

def ev(M,x):
    v = 0
    for i in range(3):
        if x >> i & 1:
            v ^= (M >> (3*i)) & 7
    return v

V = span((I,A[0],A[1]))
W = span((I,B[0],B[1]))
H = span(V | W)
assert V == frozenset((0,I)+A) and W == frozenset((0,I)+B)
assert len(H)==32 and V&W=={0,I}
assert all(len({ev(a,x) for a in V})==8 for x in range(1,8))
assert span(L)==R

def coords(U):
    # Put a basis of U first and extend to a basis of H.
    bas=[]; s={0}
    for x in list(sorted(U))+list(sorted(H)):
        if x not in s:
            bas.append(x); s |= {x^y for y in s}
    tab={0:0}
    for j,b in enumerate(bas):
        tab.update({x^b:k^(1<<j) for x,k in list(tab.items())})
    assert len(tab)==32
    return tab

def bins(U,d):
    tab=coords(U); out=[[] for _ in range(1<<(5-d))]
    for t in A+B:
        out[tab[t]>>d].append((t in A,tab[t]&((1<<d)-1)))
    return out

def low_types():
    out={}
    for d in (2,3):
        candidates={span(z) for z in combinations(H-{0},d)}
        out[d]=sorted((U for U in candidates if len(U)==1<<d
            and all(len({ev(t,x)^j for t in U for j in (0,x)})==8
                    for x in range(1,8))
            and all(sum(12 if h else 4 for h,t in b)==3*(1<<d)
                    for b in bins(U,d))),key=lambda s:sorted(s))
    assert [len(out[d]) for d in (2,3)]==[4,25]
    assert all(U&V=={0} for U in out[2])
    assert all(len(U&V)==2 for U in out[3])
    assert Counter(tuple(sorted(map(len,bins(U,3)))) for U in out[3])=={(2,2,4,4):24,(2,2,2,6):1}
    return out

@lru_cache(None)
def flats(qdim,mass,cap):
    # Complete list of weighted affine flats on the vertical quotient.
    ff={}; n=1<<qdim
    for w in (1,2):
        if w>cap or mass%w:
            continue
        sz=mass//w
        if sz>n or sz==0 or sz&(sz-1):
            continue
        d=sz.bit_length()-1
        spaces={span(c) for c in combinations(range(1,n),d) if rank(c)==d}
        for S in spaces:
            for p in range(n):
                if p!=min(x^p for x in S):
                    continue
                f=tuple(w if x^p in S else 0 for x in range(n))
                ff[f]=(w,S,p)
    return ff

@lru_cache(None)
def splits(f,cap):
    qdim=len(f).bit_length()-1; mass=sum(f)
    ff=flats(qdim,mass//2,cap); full=[]
    for rf,r in ff.items():
        g=tuple(x-y for x,y in zip(f,rf))
        if g in ff:
            full.append((r,ff[g]))
    return full,flats(qdim,mass,cap).get(f)

def affdir(pts):
    p=next(iter(pts))
    return span(x^p for x in pts)

@lru_cache(None)
def geometry(fs,cap):
    """All ordered/unordered possible constituent weights (sufficient here).

    Also count distinct unordered direction pairs, to make the census
    reproducible. Offsets are exhaustively varied before deduplication.
    """
    qdim=len(fs[0]).bit_length()-1; bdim=len(fs).bit_length()-1
    opts=[splits(f,cap) for f in fs]; out=set()
    # The disjoint half-support case over H/U.
    if all(b is not None for a,b in opts):
        for l in range(1,1<<bdim):
            dirs=[]; good=True
            for c in (0,1):
                js=[j for j in range(len(fs)) if (j&l).bit_count()%2==c]
                r=[opts[j][1] for j in js]; w,S,p=r[0]
                if any((ww,SS)!=(w,S) for ww,SS,pp in r):
                    good=False; break
                D=affdir({(j<<qdim)^pp^s for j,(_,_,pp) in zip(js,r) for s in S})
                if len(D)!=16//w:
                    good=False; break
                dirs.append((w,D))
            if good:
                (w,D),(v,E)=dirs
                if rank(D|E)==(6 if cap==1 else 5):
                    out.add(tuple(sorted(((w,tuple(sorted(D))),(v,tuple(sorted(E)))))))
    # Both constituents have full projection to H/U. Every bin is split.
    if all(a for a,b in opts):
        for r,s in opts[0][0]:
            w,S,p=r; v,VV,q=s
            options=[[(a[2],b[2]) for a,b in o
                      if (a[0],a[1],b[0],b[1])==(w,S,v,VV)] for o,_ in opts]
            if any(not x for x in options):
                continue
            for ps in product(*options):
                F={(j<<qdim)^a^x for j,(a,b) in enumerate(ps) for x in S}
                G={(j<<qdim)^b^x for j,(a,b) in enumerate(ps) for x in VV}
                D=affdir(F); E=affdir(G)
                if len(D)!=16//w or len(E)!=16//v:
                    continue
                # The original directions sum to a hyperplane of dimension 6.
                # With a one-line quotient, its image has dimension 5 iff
                # the projected affine constituents remain disjoint.
                target=6 if cap==1 or F&G else 5
                if rank(D|E)!=target or (cap==1 and F&G):
                    continue
                out.add(tuple(sorted(((w,tuple(sorted(D))),(v,tuple(sorted(E)))))))
    return frozenset(out)

def quot4(k):
    if not k:
        return list(range(16)),4
    tab={0:0,k:0}; i=0
    for j in range(4):
        t=1<<j
        if t not in tab:
            tab.update({t^x:z^(1<<i) for x,z in list(tab.items())}); i+=1
    return [tab[x] for x in range(16)],i

def run():
    Us=low_types(); totals={}
    for d,cap,kvals in ((2,1,[0]),(2,2,range(1,16)),(3,2,[0])):
        hist=Counter(); perU=Counter(); perK=Counter()
        for U in Us[d]:
            tab=coords(U); bs=bins(U,d)
            for k in kvals:
                qmap,qdim=quot4(k); n=1<<qdim
                heavy=Counter(qmap[z] for z in range(16) if z not in L)
                light=Counter(qmap[z] for z in L)
                arr={(h,t):tuple((heavy if h else light)[x^t] for x in range(n))
                     for h in (False,True) for t in range(n)}
                for coeff in product(range(n),repeat=d):
                    off=[0]*(1<<d)
                    for t in range(1,1<<d):
                        off[t]=off[t&(t-1)]^coeff[(t&-t).bit_length()-1]
                    fs=tuple(tuple(cap-sum(arr[h,off[t]][z] for h,t in b)
                                   for z in range(n)) for b in bs)
                    if any(min(f)<0 for f in fs):
                        continue
                    geom=geometry(fs,cap)
                    if not geom:
                        continue
                    assert cap==2, (U,k,coeff)
                    hist['kernels']+=1; perU[U]+=1; perK[k]+=1
                    # Crucial: the projected kernel misses Gbar=V+R.
                    if d==2:
                        assert k not in R and U&V=={0}
                    else:
                        a=next(x for x in U&V if x)
                        assert off[tab[a]] not in R
                    for (w,D),(v,E) in geom:
                        assert w==v==1 and rank(set(D)&set(E))==3
                        hist['directions']+=1
        print(d,cap,dict(hist),'per-U',dict(Counter(perU.values())),
              'per-vertical-kernel',dict(sorted(perK.items())),flush=True)
        totals[d,cap]=(hist['kernels'],hist['directions'])
    assert totals=={(2,1):(0,0),(2,2):(672,2016),(3,2):(12768,38304)}
    print('PASS: nonvanishing T, unweighted projected constituents, and Gbar complement at every low input.')

if __name__=='__main__':
    run()
