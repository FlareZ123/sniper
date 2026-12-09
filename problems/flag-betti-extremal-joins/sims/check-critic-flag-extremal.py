"""Independent Critic regressions for flag Betti extrema and split asymptotics."""
from fractions import Fraction as F
from math import isqrt, comb
from itertools import combinations
from random import Random

def pre(a,b):
    # Rank-sum along optimal capped bipartite growth.
    n=a*b
    rsum=1+sum(k*2*k+(k+1)*(2*k+1) for k in range(1,a))+sum(a*(a+j-1) for j in range(a+1,b+1))
    return n*(n+1)//2-rsum

def post(a,b):
    # Independent merge DP, no smoothing or source balanced-case formula.
    d=[[0]*(b+2) for _ in range(a+2)]
    for i in range(a,0,-1):
        for j in range(b,0,-1):
            v=[]
            if i<a:v.append(i*(a-i-1)*(b-j)+d[i+1][j])
            if j<b:v.append(j*(b-j-1)*(a-i)+d[i][j+1])
            d[i][j]=max(v,default=0)
    return d[1][1]

def gap(n):
    a=(4*n+4)//9;b=n-a;p=n//2;q=n-p
    return pre(a,b)+(a-1)*comb(b,3)+comb(a,3)-pre(p,q)-post(p,q)

def sq_bounds(x,scale=10**14):
    k=isqrt(x.numerator*scale**2//x.denominator)
    return F(k,scale),F(k+1,scale)

def point_bounds(t,g):
    h=t*t*g
    q=1-4*h
    sl,sh=sq_bounds(q)
    return h/2+(q*sl-1)/12,h/2+(q*sh-1)/12,t*g*(1-sh),t*g*(1-sl)

def integrals(t,m=4096):
    flat=point_bounds(t,F(3,16))
    vals=[point_bounds(t,u*(1-u)) for u in (F(3,4)+F(i,4*m) for i in range(m+1))]
    return tuple(F(3,4)*flat[k]+sum(v[k] for v in (vals[1:] if k%2==0 else vals[:-1]))/(4*m) for k in range(4))

def D_bounds(t,ab):
    l,h,dl,dh=ab
    base=F(1,6)+t/2-t*t
    c=1-3*t
    return base+min(c*l,c*h)+t*(1+t)*dl,base+max(c*l,c*h)+t*(1+t)*dh

def split_checks():
    assert (pre(5,7),post(5,7),pre(6,6),post(6,6))==(370,150,395,124)
    mins=[float('inf')]*5
    for n in range(20,92):
        vals=[gap(n+72*z) for z in range(5)]
        for k in range(5):
            mins[k]=min(mins[k],vals[0]);vals=[b-a for a,b in zip(vals,vals[1:])]
    assert mins==[8,24611,223635,465408,270356]
    print('finite-difference minima independent DP',mins)
    lo,hi=F(7623,10000),F(7625,10000)
    aa,bb=integrals(lo),integrals(hi)
    d1,d2=D_bounds(lo,aa),D_bounds(hi,bb)
    assert d1[0]>0>d2[1]
    base=lo*lo/2+lo/6
    fl=(base+lo*aa[0])/(1+lo)**4
    fu=(base+lo*aa[1])/(1+lo)**4+(hi-lo)*d1[1]/(1+lo)**5
    assert F(437272,10**7)<fl<=fu<F(437274,10**7)
    print('D lower-end bounds:',*[float(v) for v in d1])
    print('D upper-end bounds:',*[float(v) for v in d2])
    print('F optimum bounds:',float(fl),float(fu))
    print('a/n bounds:',float(lo/(1+lo)),float(hi/(1+hi)))

def pairs(n): return list(combinations(range(n),2))
def beta(n,h):
    g=[e for e in pairs(n) if e not in h]; idx={e:i for i,e in enumerate(g)}
    p=list(range(n))
    def root(a):
        while p[a]!=a:
            p[a]=p[p[a]];a=p[a]
        return a
    for a,b in g:p[root(a)]=root(b)
    c=len({root(a) for a in range(n)})
    basis={}
    for a,b,c0 in combinations(range(n),3):
        if (a,b) not in idx or (a,c0) not in idx or (b,c0) not in idx:continue
        x=(1<<idx[a,b])^(1<<idx[a,c0])^(1<<idx[b,c0])
        while x:
            k=x.bit_length()-1
            if k in basis:x^=basis[k]
            else:basis[k]=x;break
    return len(g)-n+c-len(basis)

def bound(c):
    b=1
    while comb(b+1,2)<=c:b+=1
    return b

def construction(n,c,connected):
    b=bound(c+1 if connected else c+2)
    d=(c+1 if connected else c+2)-comb(b,2)
    h=set(combinations(range(b+1),2))
    if connected:
        u,v=b+1,b+2
        h.update([(0,u),(u,v)])
        leaves=list(range(b+3,n))
    else:
        v=b+1
        leaves=list(range(b+2,n))
    h.update((v,w) for w in leaves)
    h.update((leaves[0],w) for w in leaves[1:d+1])
    assert len(h)==n+c and beta(n,h)==b
    return h

def dense_checks():
    rng=Random(20261201);tested=0;random_tests=0;connected_tests=0;leafless=0
    for n in range(7,31):
        es=pairs(n)
        for c in range(-2,n-6):
            b=bound(c+2)
            construction(n,c,False);tested+=1
            if c>=-1:construction(n,c,True);tested+=1
            for _ in range(3):
                h=set(rng.sample(es,n+c))
                assert beta(n,h)<=b;random_tests+=1
                if c>=-1:
                    order=list(range(n));rng.shuffle(order)
                    h={tuple(sorted((order[j],order[rng.randrange(j)]))) for j in range(1,n)}
                    h.update(rng.sample([e for e in es if e not in h],c+1))
                    assert beta(n,h)<=bound(c+1);connected_tests+=1
                    if c>=0:
                        h={tuple(sorted((order[j],order[(j+1)%n]))) for j in range(n)}
                        h.update(rng.sample([e for e in es if e not in h],c))
                        assert beta(n,h)<=bound(c+1);leafless+=1
    print('construction checks',tested,'arbitrary',random_tests,'connected',connected_tests,'leafless connected',leafless)
    try:
        import networkx as nx
    except ImportError:
        print('optional graph atlas skipped (NetworkX unavailable)')
        return
    count=0;maximizers=[]
    for h in nx.graph_atlas_g():
        if len(h)!=7 or h.number_of_edges()!=7:continue
        count+=1
        value=beta(7,{tuple(sorted(e)) for e in h.edges()})
        assert value<=2
        if value==2:maximizers.append(h)
    assert count==65 and len(maximizers)==4 and sum(nx.is_connected(h) for h in maximizers)==1
    print('atlas',count,'maximizers',len(maximizers),'connected',sum(nx.is_connected(h) for h in maximizers))

if __name__=='__main__':
    split_checks()
    dense_checks()
