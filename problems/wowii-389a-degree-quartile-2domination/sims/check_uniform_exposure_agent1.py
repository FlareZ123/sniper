"""Exact certificates for uniform high matching + low-cut exposure (WOWII 389a).
All bounds use Fraction; the graph fixtures are constructed, not searched.
"""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache

P=F(11,50)
T=1-P
Z=1-2*P


def mul01(a,b):
    """Convolution truncated at exactly one."""
    return a[0]*b[0], a[0]*b[1]+a[1]*b[0]


def low01(groups):
    a=(F(1),F(0))
    for x,y in groups:
        a=mul01(a,(F((x==0)+(y==0),2), F((x==1)+(y==1),2)))
    return a


def high01(h,r,j,p=P):
    """Joint probabilities: vertex absent (if r=0 or 1), high count 0,1.
    r=-1 is an unconditioned neighbor count at a low vertex.
    """
    t=1-p; z=1-2*p
    k=h-max(0,r)-2*j
    assert r in (-1,0,1) and k>=0
    b0=z**j*t**k
    b1=b0*(2*j*p/z+k*p/t)
    if r==1:return z*b0,z*b1+p*b0
    if r==0:return t*b0,t*b1
    return b0,b1


@lru_cache(None)
def H(h,r,a0=F(1),a1=F(0),p=P):
    return max(b0*(a0+a1)+b1*a0 for j in range((h-r)//2+1)
               for b0,b1 in [high01(h,r,j,p)])

OPP=(F(0),F(1)); IND=(F(1,4),F(1,2)); SAME=(F(1,2),F(0))


def baseline(a,p=P,r=1):
    return 2+24*p+sum(H(d-2,r,*a,p) if d<=11 else H(d,r,p=p)
                      for d in range(7,31))


def check_scalar():
    assert low01([(1,1)])==OPP
    assert low01([(1,0),(1,0)])==IND
    assert low01([(2,0)])==SAME
    # Verify exact low-group convolution against literal component orientations.
    count=0
    for n in range(1,5):
        for groups in product([(0,1),(1,1),(2,0),(2,1)],repeat=n):
            counts=[sum(groups[i][c] for i,c in enumerate(bits)) for bits in product(range(2),repeat=n)]
            assert low01(groups)==(F(counts.count(0),2**n),F(counts.count(1),2**n))
            count+=1
    # High block profile check using independent finite sample space.
    # Formula is proved for all h; direct finite checks cover all block types through h=10.
    hc=0
    for r in (-1,0,1):
        for h in range(max(0,r),11):
            for j in range((h-max(0,r))//2+1):
                k=h-max(0,r)-2*j
                blocks=[(Z,2*P)]*j+[(T,P)]*k
                if r==1:blocks.append((Z,P))
                if r==0:blocks.append((T,F(0)))
                vals=[F(0),F(0)]
                for bits in product(range(2),repeat=len(blocks)):
                    s=sum(bits)
                    if s<=1:
                        val=F(1)
                        for b,c in zip(blocks,bits):val*=b[c]
                        vals[s]+=val
                assert tuple(vals)==high01(h,r,j)
                hc+=1
    Bopp=baseline(OPP); Bind=baseline(IND); Bsame=baseline(SAME)
    assert Bopp<F(8844,1000)
    assert Bind<F(9002613,10**6)
    assert baseline(OPP,r=0)<F(896,100) # envelope even with empty matching
    # Relative to independent-pair baseline: opposite pair saves >= .027,
    # same-side pair costs <= .035, any unmatched high costs <= .018.
    for d in range(7,12):
        assert H(d-2,1,*IND)-H(d-2,1,*OPP)>=F(27,1000)
        assert H(d-2,1,*SAME)-H(d-2,1,*IND)<=F(35,1000)
        for a in (OPP,IND,SAME):
            assert H(d-2,0,*a)-H(d-2,1,*a)<=F(18,1000)
    for d in range(12,31):
        assert H(d,0)-H(d,1)<=F(18,1000)
    assert Bind-F(27,1000)*F(1,10)<9
    # Integer safe linear certificate: 27O-35S-18U >= 3M.
    assert Bind-F(3,1000)<9
    # Opposite-pair class no matching assumption: no restriction high-high incidence.
    # For r=0 and OPP, complete-neighbor pairs can only decrease zero probability.
    for d in range(7,12):assert H(d-2,0,*OPP)==T**(d-1)
    for d in range(12,31):
        assert H(d,0)==T**d*(T+d*P)
    print('exact group orientation profiles',count,'literal high block profiles',hc)
    print('baseline all opposite, matched',float(Bopp),'all independent',float(Bind),'all same',float(Bsame))
    print('all opposite, no matching',float(baseline(OPP,r=0)))


def fixture(M):
    """All degree bins 3..30 saturated; all 10M cross stubs to opposite
    low pairs, and 2M long 7--30 edges. All M divisible by 8, M>=64.
    """
    assert M>=64 and M%8==0
    adj=[set() for _ in range(28*M)]
    def v(d,i):return (d-3)*M+(i%M)
    def add(a,b):
        assert a!=b and b not in adj[a]
        adj[a].add(b);adj[b].add(a)
    def rem(a,b):
        adj[a].remove(b);adj[b].remove(a)
    def swap(a,b,c,d):
        rem(a,b);rem(c,d);add(a,d);add(b,c)
    for d in range(3,31):
        k=2 if d<=6 else d-2 if d<=11 else d
        for i in range(M):
            for s in range(1,k//2+1):add(v(d,i),v(d,i+s))
        if k%2:
            for i in range(M//2):add(v(d,i),v(d,i+M//2))
    ports=[d for d in range(3,7) for _ in range(d-2)]
    assert len(ports)==10
    for k,d in enumerate(ports):
        h=7+k//2;off=(k%2)*(M//2)
        for j in range(M//2):
            add(v(h,off+j),v(d,2*j));add(v(h,off+j),v(d,2*j+1))
    # Swap the entire step-two layers, preserve step-one cycles.
    for i in range(M):swap(v(7,i),v(7,i+2),v(30,i),v(30,i+2))
    # Connect consecutive high classes without touching the 7--30 layer
    # or the step-one perfect matchings. Low cycles attach by ports.
    for d in range(7,30):
        a,b=(v(d,0),v(d,M//2)) if d==7 else (v(d,4),v(d,6))
        c,e=(v(d+1,0),v(d+1,3)) if d+1==30 else (v(d+1,0),v(d+1,2))
        swap(a,b,c,e)
    assert sorted(map(len,adj))==[d for d in range(3,31) for _ in range(M)]
    assert all(v(d,i+1) in adj[v(d,i)] for d in range(3,31) for i in range(M))
    seen={0}; todo=[0]
    while todo:
        a=todo.pop()
        for b in adj[a]-seen:seen.add(b);todo.append(b)
    assert len(seen)==len(adj)
    lo=4*M
    for a in range(lo,len(adj)):
        low=[b for b in adj[a] if b<lo]
        if len(adj[a])<=11:
            assert len(low)==2 and low[0]//M==low[1]//M and (low[0]-low[1])%2==1
        else:assert not low
    long=sum(v(30,j) in adj[v(7,i)] for i in range(M) for j in range(M))
    assert long==2*M
    # Old sharp gradient alone exceeds .103M.
    p=F(376,1000);q=F(159,1000)
    assert long*(1-p)*max(F(1,2),2*p)*(p-q)>F(103,1000)*M
    # Literal matching and exact graph-specific expected cardinality.
    mate={}
    for d in range(7,31):
        for i in range(0,M,2):
            a,b=v(d,i),v(d,i+1);assert b in adj[a];mate[a]=b;mate[b]=a
    expected=2*M+24*M*P
    for a in range(lo,len(adj)):
        N=adj[a];Nh={b for b in N if b>=lo};h=len(Nh)
        r=1;j=sum(b<mate[b] and mate[b] in Nh for b in Nh if b!=mate[a])
        b0,b1=high01(h,r,j)
        a0,a1=OPP if len(N)<12 else (F(1),F(0))
        expected+=b0*(a0+a1)+b1*a0
    assert expected<=M*baseline(OPP)<9*M
    print('M',M,'long edges',long,'exact expectation/M',float(expected/M))

if __name__=='__main__':
    check_scalar()
    for M in (64,96,128):fixture(M)
    print('PASS uniform-exposure exact certificates and three connected saturated fixtures')
