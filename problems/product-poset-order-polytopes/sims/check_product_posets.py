"""Exact order-polytope face and h*-vectors via the ideal transfer."""
from itertools import product
from math import comb

def ideals(pred):
    n=len(pred)
    out=[0]
    for i,p in enumerate(pred):
        out += [x | 1<<i for x in out if x&p == p]
    return out

def close(n, edges):
    pred=[0]*n
    for a,b in edges:
        assert 0<=a<b<n
        pred[b] |= 1<<a
    for i in range(n):
        for j in range(i):
            if pred[i]>>j&1: pred[i] |= pred[j]
    return tuple(pred)

def neighbors(pred):
    n=len(pred)
    nbr=list(pred)
    for i in range(n):
        for j in range(i):
            if pred[i]>>j&1: nbr[j]|=1<<i
    return nbr

def components(mask,nbr):
    out=[]
    while mask:
        q=mask&-mask
        c=q
        mask^=q
        while q:
            b=q&-q; q^=b
            add=nbr[b.bit_length()-1]&mask
            mask ^= add; q |= add; c |= add
        out.append(c)
    return out

def incl(a,b): return a&b==a

def face_h(pred):
    I=ideals(pred); n=len(pred); nbr=neighbors(pred)
    states=[]; H=[0]*(n+2); F=[0]*(n+1)
    for J in I:
        h=[0]*(n+2); h[1]=1; g=[1]+[0]*n
        for K,f,a in states:
            if not incl(K,J): continue
            c=len(components(J^K,nbr)); assert c>0
            for i,v in enumerate(f[:n+1-c]):g[i+c] += (-1)**(c+1)*v
            for i in range(1,n+1):h[i+1]+=a[i]
        states.append((J,g,h))
        for i,v in enumerate(g):F[i]+=v
        for i,v in enumerate(h):H[i]+=v
    return tuple(F), numerator(H,n)

def numerator(H,n):
    hp=[0]*(n+2)
    for i in range(n+2):hp[i]=(-1)**i*comb(n+1,i)
    for s in range(1,n+2):
        for i in range(n+2-s):hp[s+i]+=H[s]*(-1)**i*comb(n+1-s,i)
    assert hp[-1]==0
    return tuple(hp[:-1])

def product_poset(p,r):
    n,m=len(p),len(r); q=[]
    for j in range(m):
        for i in range(n):
            mask=p[i]<<j*n
            for k in range(j):
                if r[j]>>k&1: mask |= (p[i]|1<<i)<<k*n
            q.append(mask)
    return tuple(q)

def interval_product(p,r):
    """Layer graph formulation (no construction of product-poset comparisons)."""
    n,m=len(p),len(r); J=ideals(p); nQ=n*m
    U=neighbors(p)
    # Component cache for the base-ideal differences.
    comps={b^a:components(b^a,U) for b in J for a in J if incl(a,b)}
    states=[]
    F=[0]*(nQ+1); H=[0]*(nQ+2)
    for y in product(J, repeat=m):
        if any(not incl(y[j],y[k]) for j in range(m) for k in range(j) if r[j]>>k&1):continue
        h=[0]*(nQ+2);h[1]=1;g=[1]+[0]*nQ
        for x,f,a in states:
            if not all(incl(xj,yj) for xj,yj in zip(x,y)):continue
            groups=[]
            for j in range(m):groups.extend((j,b) for b in comps[y[j]^x[j]])
            roots=list(range(len(groups)))
            def find(k):
                while roots[k]!=k:
                    roots[k]=roots[roots[k]];k=roots[k]
                return k
            # Comparability-layer edges also work: intermediate layers lie in
            # the ideal interval by order-convexity.
            for i,(j,b) in enumerate(groups):
                for k,(l,c) in enumerate(groups[:i]):
                    if (r[j]>>l&1) and b&c:roots[find(i)]=find(k)
            C=sum(find(i)==i for i in range(len(groups))); assert C>0
            for i,v in enumerate(f[:nQ+1-C]):g[i+C]+=(-1)**(C+1)*v
            for i in range(1,nQ+1):h[i+1]+=a[i]
        states.append((y,g,h))
        for i,v in enumerate(g):F[i]+=v
        for i,v in enumerate(h):H[i]+=v
    return tuple(F),numerator(H,nQ)

def cover_count(pred):
    return sum(sum(not any((p>>k&1) and (pred[k]>>j&1) for k in range(i))
                   for j in range(i) if p>>j&1) for i,p in enumerate(pred))

def diamond_count(I):
    return sum(sum(incl(a,b) and incl(b,c) for b in I)**2 for c in I for a in I if incl(a,c))

def target(t,u):
    """0, t singleton; interior height antichains of u colors (t>=1)."""
    assert t>=1 and u>=0
    return [(0,0)]+[(i,j) for i in range(1,t) for j in range(u)]+[(t,0)]

def le_target(a,b): return a==b or a[0]<b[0]

def le_tuple(a,b): return all(le_target(x,y) for x,y in zip(a,b))

def trace_power(A,n):
    k=len(A);B=[[int(i==j) for j in range(k)] for i in range(k)]
    def mul(X,Y):
        Yt=list(zip(*Y));return [[sum(x*y for x,y in zip(row,col)) for col in Yt] for row in X]
    while n:
        if n&1:B=mul(B,A)
        n//=2
        if n:A=mul(A,A)
    return sum(B[i][i] for i in range(k))

def polygon_trace(n,t,u,prism=False):
    assert n>=3
    T=target(t,u);r=(0,0,3) if prism else (0,1)
    maps=[x for x in product(T,repeat=len(r)) if all(le_target(x[i],x[j]) for j in range(len(r)) for i in range(j) if r[j]>>i&1)]
    lows=[(s,)*len(r) for s in T] if prism else maps
    total=0
    for a in lows:
        for b in maps:
            if not le_tuple(a,b):continue
            S=[x for x in maps if le_tuple(a,x) and le_tuple(x,b)]
            up=[sum(1<<j for j,y in enumerate(S) if le_tuple(x,y)) for x in S]
            M=[[(x&y).bit_count() for y in up] for x in up]
            total+=trace_power(M,n)
    return total

def crown_lattice(n,include_bottom=True):
    off=int(include_bottom);ed=[]
    if off:ed += [(0,i) for i in range(1,n+1)]
    for i in range(n):ed += [(i+off,n+i+off),((i+1)%n+off,n+i+off)]
    ed += [(n+i+off,2*n+off) for i in range(n)]
    return close(2*n+off+1,ed)

def pyramid_prism(n,prism=False):
    p=product_poset(crown_lattice(n,not prism),(0,0,3) if prism else (0,1))
    return (0,)+tuple((a<<1)|1 for a in p) if prism else p

def weighted_chains(pred,t,u):
    """W(t,u) independently by strict ideal chain counts weighted by c."""
    I=ideals(pred);nbr=neighbors(pred);states=[];ans=0
    for J in I:
        h=[1]+[0]*len(pred)
        for K,a in states:
            if incl(K,J):
                c=len(components(J^K,nbr));w=u**c
                for s in range(len(pred)):h[s+1]+=w*a[s]
        ans+=sum(comb(t-1,s)*v for s,v in enumerate(h) if s<t)
        states.append((J,h))
    return ans

def facet_face_vectors(pred):
    """Independent face-intersection enumeration, exact rational rank."""
    from fractions import Fraction
    I=ideals(pred);n=len(pred);fac=[]
    for j in range(n):
        if not pred[j]:fac.append(sum(1<<k for k,x in enumerate(I) if x>>j&1))
        if not any(p>>j&1 for p in pred):fac.append(sum(1<<k for k,x in enumerate(I) if not x>>j&1))
        for i in range(j):
            if pred[j]>>i&1 and not any((pred[j]>>k&1) and (pred[k]>>i&1) for k in range(j)):
                fac.append(sum(1<<k for k,x in enumerate(I) if ((x>>i)^(x>>j))&1==0))
    faces={(1<<len(I))-1}
    for f in fac:faces.update(x&f for x in tuple(faces) if x&f)
    out=[0]*(n+1)
    for f in faces:
        X=[x for k,x in enumerate(I) if f>>k&1];x0=X[0];basis={}
        for x in X[1:]:
            v=[Fraction((x>>j&1)-(x0>>j&1)) for j in range(n)]
            for k in sorted(basis):
                if v[k]:
                    q=v[k];v=[a-q*b for a,b in zip(v,basis[k])]
            if any(v):
                k=next(j for j,w in enumerate(v) if w);basis[k]=[w/v[k] for w in v]
        out[len(basis)]+=1
    return tuple(out)

if __name__=='__main__':
    p=(0,1,3,3);q=(0,1,1,7);r=(0,1)
    assert face_h(p)==face_h(q)==((6,13,13,6,1),(1,1,0,0,0))
    assert diamond_count(ideals(p))==166 and diamond_count(ideals(q))==168
    assert cover_count(p)==3 and cover_count(q)==4
    assert interval_product(p,r)==((20,108,279,411,370,207,70,13,1),(1,11,22,11,1,0,0,0,0))
    assert interval_product(q,r)==((20,110,293,447,415,236,79,14,1),(1,11,24,11,1,0,0,0,0))
    p=(0,0,3);q=(0,1,1);r=(0,0,3)
    assert face_h(p)==face_h(q)==((5,8,5,1),(1,1,0,0))
    assert interval_product(p,r)[0][0]==48 and interval_product(q,r)[0][0]==50
    for p in [(0,1,3,3),(0,1,1,7),(0,0,3),(0,1,1)]:
        for r in [(0,1),(0,0,3)][:1 if len(p)==4 else 2]:
            q=product_poset(p,r)
            assert interval_product(p,r)==face_h(q)
            assert face_h(q)[0]==facet_face_vectors(q)
    for pr in [False,True]:
        q=pyramid_prism(3,pr)
        for t,u in [(1,1),(2,0),(2,1),(2,2),(3,1)]:
            a=polygon_trace(3,t,u,pr);b=weighted_chains(q,t,u)
            print('prism' if pr else 'pyramid',t,u,a,flush=True)
            assert a==b
    print('All exact tests passed.')
