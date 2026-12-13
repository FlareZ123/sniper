#!/usr/bin/env python3
"""Exact sixth-index bridge from certified path/meet-in-middle windows to analytic tail.
Requires Python 3 and sympy==1.14.0 for basis discovery only; all gates exact.
Run the companion C++ path and meet-in-middle checks first.
"""
from collections import Counter
from fractions import Fraction as Q
from math import comb, ceil, floor
from sympy import Matrix, Rational
from steiner4_packed_bridge127 import switch, packing_cost

K=6
PATH=[(42,76040310,115805578),(44,105048784,163241030),(46,133945281,235491369),
      (48,172595611,329002442),(52,275744099,614773361),(54,397401539,769330391),
      (60,648516919,1828213755),(68,1534023872,4507524784)]
# n, m, c, initial switch order, seed window length, seed lower, final lower, final upper
MITM=[(76,24,2,1,16108764,2954862268,4249316518,7304429411),
 (82,24,2,1,24040016,4563456612,6638805888,13302213182),
 (90,26,2,2,2225895,8769486800,13254724407,18427309954),
 (94,26,2,2,2672670,11211887973,17043824166,26613980426),
 (100,26,2,2,3464840,15873161264,24343460870,44565644941),
 (108,28,2,2,4780230,27421232670,40888042060,80170325111),
 (120,28,2,2,7413705,49233816041,74618857715,186672432883),
 (140,28,2,2,14043870,114771443922,178862883424,618306329713),
 (160,28,2,2,24359335,236891895754,387479338469,1575370102397),
 (200,28,2,3,1235780,783319892459,1504303019541,4660403307532),
 (240,28,2,3,2162940,2056594578207,4131237581159,22060289584524),
 (300,30,2,3,4278680,7503959123338,15526241098527,114069832487407)]
LATTICE=[(380,24,Q(3,4),109971097299600,261458594612171),
 (400,20,Q(99,100),137864194973935,478079963166276),
 (450,24,Q(99,100),295154740618977,1335958767894224),
 (600,24,Q(3,4),1335465661097601,13323831776060912),
 (800,28,Q(99,100),8155304070362587,114787486522578765),
 (1200,24,Q(99,100),67939774851872561,2266078433080358781)]
PACK=[(2000,1256835710488614953,16331050451713876940),
 (3000,12812731062917381433,752219220160658793350),
 (5000,233409798724120865909,40164922902735572242797),
 (8000,3317700259540732357721,1335716056519014702266672),
 (16000,182467504202319576182480,208969313382601242322545331),
 (32000,10540265554014076234727754,29841608743877331090528339902)]

def f(n,a):return comb(n,K)-comb(a,K)-comb(n-a,K)-comb(n-1,K-1)
def g(n):return (n-1)*comb(n-1,K-1)

def weight(n,r,ell):
    E,O=switch(r,ell)
    assert all(1<=a<=n//2 for a in E.keys()|O.keys())
    base=sum(f(n,a)*m for a,m in E.items())
    w=sum(f(n,a)*m for a,m in O.items())-base
    assert w>0
    return base,w,E,O

def append_switch(n,c,r,ell,copies=1):
    base,w,E,O=weight(n,r,ell)
    for a,m in (E|O).items():
        if a>1:c[a]+=copies*m
    return copies*base,w

def fill(n,c,L):
    cost=packing_cost(c,n)
    assert cost<=n-1
    def fill_free():
        nonlocal L
        h=0;free=[]
        for a in range(n//2,1,-1):
            h=max(h,c[a])
            if c[a]<h:free.append((a,h-c[a]))
        for a,m in reversed(free):
            w=f(n,a)
            if w>L+1:break
            assert w>0
            L+=m*w;c[a]+=m
        assert packing_cost(c,n)==cost
    fill_free()
    while cost<n-1:
        found=False
        for a in range(n//2,1,-1):
            w=f(n,a)
            if not 1<=w<=L+1:continue
            c[a]+=1;nc=packing_cost(c,n)
            if cost<nc<=n-1:
                L+=w;cost=nc;found=True;fill_free();break
            c[a]-=1
        if not found:break
    assert packing_cost(c,n)==cost<=n-1
    return L,cost

def extend_orders(n,c,B,L,start,seed_used=False):
    for r in range(start,1,-1):
        target=f(n,2) if r==2 else weight(n,r-1,0)[1]
        ell=1 if seed_used and r==K-1 else 0
        while L<target-1:
            be,w=append_switch(n,c,r,ell)
            assert 1<=w<=L+1
            assert packing_cost(c,n)<=n-1
            B+=be;L+=w;ell+=1
    L,cost=fill(n,c,L)
    return B,B+L,cost

def mitm_interval(n,m,c0,r,Lseed,lo):
    assert m+1<=n//2 and c0*(m+1)<=n-1
    total=c0*sum(f(n,a) for a in range(2,m+2))
    assert lo==total//2-Lseed//2
    c=Counter({a:c0 for a in range(2,m+2)})
    return extend_orders(n,c,g(n)+lo,Lseed-1,r)

def gs(rows):
    ortho=[];norms=[]
    for b in rows:
        v=list(map(Q,b))
        for u,nu in zip(ortho,norms):
            t=sum(x*y for x,y in zip(b,u))/nu
            v=[x-t*y for x,y in zip(v,u)]
        nv=sum(x*x for x in v)
        assert nv>0
        ortho.append(v);norms.append(nv)
    return ortho

def lattice_interval(n,m,delta):
    sizes=list(range(2,m+2));F=[f(n,a) for a in sizes];C=10**6
    assert all(w>0 for w in F)
    # LLL is merely a reproducible certificate-finder. Exact checks below
    # establish an integer unit solution and m-1 independent kernel vectors.
    A=Matrix([[int(i==j) for j in range(m)]+[C*F[i]] for i in range(m)])
    R=A.lll(delta=Rational(delta.numerator,delta.denominator)).tolist()
    B=[list(map(int,r[:-1])) for r in R if r[-1]==0]
    P=[r for r in R if abs(r[-1])==C]
    assert len(B)==m-1 and P
    p=[int(x*int(P[0][-1]//C)) for x in P[0][:-1]]
    assert sum(x*y for x,y in zip(p,F))==1
    assert all(sum(x*y for x,y in zip(b,F))==0 for b in B)
    V=gs(B);rho=[sum(abs(v[i]) for v in V)/2 for i in range(m)]
    margin=[max(Q(0),v-Q(999,1000)) for v in rho]
    c=Counter({a:ceil(2*v) for a,v in zip(sizes,margin)})
    cost=packing_cost(c,n);assert cost<=n-1
    lo=ceil(sum(x*y for x,y in zip(margin,F)))
    hi=floor(sum((c[a]-x)*y for a,x,y in zip(sizes,margin,F)))
    while hi-lo<f(n,2)-1:
        opts=[]
        for a,w in zip(sizes,F):
            c[a]+=1;nc=packing_cost(c,n);c[a]-=1
            if nc<=n-1:opts.append((Q(w,max(1,nc-cost)),w,a,nc))
        assert opts
        _,w,a,cost=max(opts);c[a]+=1;hi+=w
    assert all(margin[i]<=c[a]-margin[i] and rho[i]-margin[i]<1 for i,a in enumerate(sizes))
    assert hi>=lo
    L,cost=fill(n,c,hi-lo)
    return g(n)+lo,g(n)+lo+L,cost

def packed_interval(n):
    c=Counter();B=g(n);q=n-K-1;W=ell=0
    while W<2*q-1:
        be,w=append_switch(n,c,K,ell);B+=be
        assert w==2**(ell+1) and w<=W+2
        W+=w;ell+=1
    assert q%2==1 and q<=W
    be,w=append_switch(n,c,K-1,0,2);B+=be
    assert w==q and q<=W-q+1
    return extend_orders(n,c,B+q,W,K-1,True)

def uniform_tail_start(n=65536):
    M=0;B=g(n);W=0
    t=n.bit_length()-1
    for ell in range(t+1):
        be,w,E,O=weight(n,K,ell);B+=be;M+=sum(a*m for a,m in E.items())
        assert w==2**(ell+1) and w<=W+2;W+=w
    q=n-K-1;assert q%2==1 and q<=W and q<=W-q+1
    L=W-q
    for r in range(K-1,1,-1):
        for ell in range(t+1):
            be,w,E,O=weight(n,r,ell)
            copies=2 if r==K-1 and ell==0 else 1
            B+=copies*be;M+=copies*sum(a*m for a,m in E.items())
            if copies==2:
                assert w==q;L+=w # one q already used in parity seed
            else:
                assert 1<=w<=L+1;L+=w
    H=n//8;assert M+H<=n-1
    for a in range(2,H+1):
        w=f(n,a);assert 1<=w<=L+1;L+=w
    return B+q,B+q+L,M,H

def main():
    lo,hi=PATH[0][1:]
    for n,a,b in PATH[1:]:
        assert a<=hi+1 and lo<=b+1;hi=max(hi,b)
    print('path',lo,hi)
    for n,m,c,r,Lseed,s,a,b in MITM:
        u,v,cost=mitm_interval(n,m,c,r,Lseed,s)
        assert (u,v)==(a,b),(n,u,v,a,b)
        assert u<=hi+1 and lo<=v+1;hi=max(hi,v)
        print('mitm',n,u,v,cost)
    for n,m,delta,a,b in LATTICE:
        u,v,cost=lattice_interval(n,m,delta)
        assert (u,v)==(a,b),(n,u,v,a,b)
        assert u<=hi+1 and lo<=v+1;hi=max(hi,v)
        print('lattice',n,u,v,cost)
    for n,a,b in PACK:
        u,v,cost=packed_interval(n)
        assert (u,v)==(a,b),(n,u,v,a,b)
        assert u<=hi+1 and lo<=v+1;hi=max(hi,v)
        print('packed',n,u,v,cost)
    a,b,M,H=uniform_tail_start()
    assert a==759931319398935393452239239
    assert a<=hi+1 and lo<=b+1
    print('analytic tail start',a,b,M,H)
    print('cofinite start',lo)

if __name__=='__main__':main()
