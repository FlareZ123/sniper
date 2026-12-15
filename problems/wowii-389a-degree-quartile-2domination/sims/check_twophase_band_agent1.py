"""Two-phase degree-band alteration: exact rational certificates.
The analytic proof handles arbitrary order and local packing deficits.
"""
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache

SCHEDULE=(195,173,156,142,131,122,114,108,102,97,92,88,84,81,77,75,72,70,67,65,63,62,60,58,57,55,54,53,52,50)
BANDS=tuple(range(7,66,2))
P={l:F(a,1000) for l,a in zip(BANDS,SCHEDULE)}
PT=F(86,1000)


def band(d):
    return 3 if d<=6 else 67 if d>=67 else d if d%2 else d-1


@lru_cache(None)
def f(l,e):
    if e==0:return F(1)
    p=P[l];t=1-p;s=1-t**l
    return p+t**(e+1)+e*p*t**e*s**(e-1)


def tail(e):
    p=PT;t=1-p
    return p+t**(e+1)+e*p*t**e


@lru_cache(None)
def lam(l):
    fun=tail if l==67 else lambda e:f(l,e)
    d=67 if l==67 else l+1
    return max(F(0),*(fun(e)-fun(e+1) for e in range(d)))


@lru_cache(None)
def weight(d):
    if d<=6:return F(1,2)
    if d>=67:return tail(67)
    return max(weight(d+1),f(band(d),d))


def envelope(q):
    return sum(weight(d) for d in range(3,4*(q-2)+3))


def loss(l,e,ks):
    if e==0:
        assert not ks
        return F(0)
    assert len(ks)==e and all(0<=k<=e-1 for k in ks)
    p=P[l];t=1-p;s=1-t**l
    return p*t**e*sum(s**k-s**(e-1) for k in ks)


def check_scalar():
    assert len(P)==30
    assert all(weight(d)>=weight(d+1) for d in range(3,68))
    for l in (*BANDS,67):
        assert lam(l)<=F(113,1000)
        if l==67:continue
        assert f(l,0)==f(l,1)==1
        for d in (l,l+1):
            for e in range(d+1):assert f(l,e)<=weight(d)+lam(l)*(d-e)
        for e in range(1,l+2):
            assert loss(l,e,[0]*e)<=F(232,1000)
            assert loss(l,e,[e-1]*e)==0
    for e in range(68):assert tail(e)<=tail(67)+lam(67)*(67-e)
    for q in range(4,19):
        b=envelope(q)
        assert b+F(215,1000)<q
        assert F(113,1000)*F(19,10)<=F(215,1000)
        print('q',q,'baseline',float(b),'margin',float(q-b))
    print('PASS 15 strict envelopes, monotone weights, exact cross and short-cycle charges')


def literal_small_profile():
    """Exhaustive seed sets on small graphs: compare exact two-phase expectation
    with local-packing certificate, using actual induced degrees <= band cap.
    This checks the probability bridge, not all graphs.
    """
    graphs=[
        [(0,1),(1,2),(2,3),(3,4),(4,0)], # girth 5
        [(0,1),(1,2),(2,3),(3,0),(0,2)], # triangle and C4
        [(0,1),(0,2),(0,3),(1,4),(2,4),(3,4)], # overlapping external sets
        list(combinations(range(5),2)), # clique
        [(0,1),(1,2)], # includes isolates
    ]
    n=5;l=7;p=P[l];t=1-p
    for edges in graphs:
        A=[set() for _ in range(n)]
        for u,v in edges:A[u].add(v);A[v].add(u)
        expectation=F(0)
        for mask in range(1<<n):
            R={v for v in range(n) if mask>>v&1}
            A0={v for v in range(n) if v not in R and not A[v]&R}
            S=R|A0
            D=S|{v for v in range(n) if v not in S and len(A[v]&S)<2}
            assert all(v in D or len(A[v]&D)>=2 for v in range(n))
            expectation+=p**len(R)*t**(n-len(R))*len(D)
        bound=F(0)
        for v in range(n):
            e=len(A[v]);ks=[]
            for w in A[v]:
                used=set();count=0
                for u in sorted(A[v]-{w}-A[w]):
                    ext=A[u]-A[v]-{v}
                    if used.isdisjoint(ext):used|=ext;count+=1
                ks.append(count)
            bound+=f(l,e)+loss(l,e,ks)
        assert expectation<=bound
    print('PASS literal two-phase sample spaces for five local graphs')


def price_family(q,M):
    D=4*q-6
    # One full long matching layer, plus consecutive class swaps.
    const=2*lam(7)
    for d in range(8,D,2):const+=2*(lam(band(d))+lam(band(d+1)))
    return M*(lam(7)+lam(band(D)))+const


def cyclic_shifts(D):
    c=2*D+1
    s=[i+c*i*(i-1)//2 for i in range(D)]
    assert s[0]==0 and s[1]==1
    dif=[s[j]-s[i] for i in range(D) for j in range(i+1,D)]
    assert len(set(dif))==len(dif)
    return s


def fixture(q,prime):
    """Small field-Sidon instance of the same swap construction.
    The all-even-M cyclic version is proved separately by explicit differences.
    """
    D=4*q-6;N=prime**2;M=2*N;size=(D-2)*M
    assert prime>=D and all(prime%i for i in range(2,int(prime**.5)+1))
    A=[set() for _ in range(size)]
    def v(d,side,i):return (d-3)*M+side*N+i
    def add(a,b):
        assert a!=b and b not in A[a]
        A[a].add(b);A[b].add(a)
    def rem(a,b):A[a].remove(b);A[b].remove(a)
    def shift(i,k):return ((i//prime+k)%prime)*prime+(i%prime+k*k)%prime
    def edge(d,i,k):return v(d,0,i),v(d,1,shift(i,k))
    def swap(e1,e2):
        a,b=e1;c,d=e2;rem(a,b);rem(c,d);add(a,d);add(c,b)
    for d in range(3,D+1):
        for i in range(N):
            for k in range(d):add(*edge(d,i,k))
    # Full shift-3 matching layer swapped between degree 7 and top degree.
    for i in range(N):swap(edge(7,i,3),edge(D,i,3))
    # Adjacent classes: degree 3 has only shift 2 available beyond 0,1;
    # preserve the generating shifts 0,1,2 in every other class.
    for d in range(3,D):
        k=2 if d==3 else 4 if d in (7,D) else 3
        h=4 if d+1 in (7,D) else 3
        swap(edge(d,1,k),edge(d+1,0,h))
    assert all(len(A[a])==a//M+3 for a in range(size))
    assert all((a%M<N)!=(b%M<N) for a in range(size) for b in A[a])
    seen={0};todo=[0]
    while todo:
        u=todo.pop()
        for w in A[u]-seen:seen.add(w);todo.append(w)
    assert len(seen)==size
    C={l:0 for l in BANDS}
    for a in range(size):
        d=a//M+3;l=band(d)
        cross=sum(band(b//M+3)!=l for b in A[a])
        if l==3:assert d-cross>=2
        else:C[l]+=cross
    assert sum(C[l]*lam(l) for l in BANDS)==price_family(q,M)
    assert envelope(q)+price_family(q,M)/M<q
    # Direct C4 test within each finite high band: distinct left vertices
    # cannot share a pair of right neighbors. Bipartition already checked.
    for l in BANDS:
        if l>D:break
        pairs=set()
        for d in (l,l+1):
            if d>D:continue
            for i in range(N):
                nb=sorted(b for b in A[v(d,0,i)] if band(b//M+3)==l)
                for pair in combinations(nb,2):
                    assert pair not in pairs
                    pairs.add(pair)
    print('q',q,'M',M,'long edges',M,'normalized bound',float(envelope(q)+price_family(q,M)/M))


if __name__=='__main__':
    check_scalar()
    literal_small_profile()
    for q,p in [(5,17),(6,19),(7,23),(8,29)]:
        D=4*q-6;s=cyclic_shifts(D);M0=2*(2*s[-1]+1)
        assert envelope(q)+price_family(q,M0)/M0<q
        fixture(q,p)
    print('PASS all-even-M symbolic construction budgets and four literal field-Sidon fixtures')
