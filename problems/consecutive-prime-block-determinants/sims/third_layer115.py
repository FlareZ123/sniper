#!/usr/bin/env python3
"""Exact finite algebra checks for Agent115's third-layer SCC and order bounds.
The affine-cell check is exhaustive for the continuous normalized geometry.
The prime samples test the order-factor and cofactor arithmetic, not the
universal prime-block conjecture or a new source-indexed census.
"""
from fractions import Fraction as F
from itertools import permutations, product, combinations
from math import gcd, isqrt

def det(M):
    n=len(M)
    return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
               * prod(M[i][p[i]] for i in range(n)) for p in permutations(range(n)))

def prod(xs):
    a=1
    for x in xs: a*=x
    return a

def strongly_connected(M):
    n=len(M)
    for i in range(n):
        S={i}
        while True:
            T=S|{k for j in S for k in range(n) if M[j][k]}
            if T==S: break
            S=T
        if len(S)!=n: return False
    return True

def candidates(pos):
    s=max(pos)-min(pos)
    return [sorted({abs(pos[i]-pos[j])/k for i in range(len(pos)) if i!=j
                    for k in (1,2) if 3*abs(pos[i]-pos[j])/k>s})
            for j in range(len(pos))]

def matrix(pos,hs):
    return [[int((pos[i]-pos[j]) % hs[j]==0) for j in range(len(pos))]
            for i in range(len(pos))]

def cell_points(lo,hi):
    """Every candidate label, gap, and span/3 is an affine function.
    Their order/equality is constant on each open cell.  Include all
    isolated critical values as well as a rational point in every cell.
    """
    points=[(F(0),F(0)),(F(0),F(1)),(F(0),F(2)),(F(1),F(0))]
    mid=(lo+hi)/2
    forms={(F(0),F(1))}
    for a,b in combinations(points,2):
        c,d=a[0]-b[0],a[1]-b[1]
        if c*mid+d<0: c,d=-c,-d
        forms.add((c,d)); forms.add((c/2,d/2))
    forms.add((F(0),F(2,3)) if hi==1 else (F(1,3),F(0)))
    cuts={lo,hi}
    for (a,b),(c,d) in combinations(forms,2):
        if a!=c:
            w=(d-b)/(a-c)
            if lo<w<hi: cuts.add(w)
    cuts=sorted(cuts)
    return sorted(set(cuts[1:-1])|{(a+b)/2 for a,b in zip(cuts,cuts[1:])})

def verify_geometry():
    # A branch triple can be normalized to 0,1,2. Reflection covers
    # w in (-1,0) or (1,2) by w in (2,3) or (0,1).
    count=0; shapes=set(); cells=0
    for lo,hi in [(F(0),F(1)),(F(2),F(3))]:
        for w in cell_points(lo,hi):
            cells+=1
            pos=(F(0),F(1),F(2),w)
            labs=candidates(pos)
            x,y,z,t=(0,1,2,3) if w<1 else (2,1,0,3)
            for b in (0,1,2):
                allowed=[([F(1)] if j==b else [h for h in hs if h!=1])
                         for j,hs in enumerate(labs)]
                for hs in product(*allowed):
                    if len(set(hs))!=4: continue
                    M=matrix(pos,hs)
                    if not strongly_connected(M): continue
                    count+=1
                    assert sum(sum(row[j] for row in M)>2 for j in range(4))==1
                    assert sum(row[b] for row in M)==3
                    if w<1: assert w<F(1,3)
                    u=abs(pos[t]-pos[y]);v=abs(pos[t]-pos[z])
                    assert v==u+1
                    if b==x:
                        edges={(y,x),(z,x),(x,z),(z,t),(t,y)}
                        assert (hs[x],hs[y],hs[z])==(1,u,2)
                        assert hs[t] in (v,v/2)
                        expected=-1
                    elif b==y:
                        edges={(x,y),(z,y),(z,x),(y,t),(t,z)}
                        assert (hs[x],hs[y],hs[t])==(2,1,u)
                        assert hs[z] in (v,v/2)
                        expected=1
                    else:
                        assert b==z
                        edges={(x,z),(y,z),(z,x),(z,t),(t,y)}
                        assert (hs[x],hs[y],hs[z])==(2,u,1)
                        assert hs[t] in (v,v/2)
                        expected=1
                    assert {(i,j) for i in range(4) for j in range(4)
                            if i!=j and M[i][j]}==edges
                    assert det(M)==expected
                    shapes.add((w<1,b==x,b==y,b==z,expected))
    assert len(shapes)==6
    # Three points in a branch AP cannot themselves form a distinct-order SCC.
    pos=(F(0),F(1),F(2))
    for b in range(3):
        for hs in product(*[([F(1)] if j==b else [h for h in H if h!=1])
                            for j,H in enumerate(candidates(pos))]):
            if len(set(hs))==3: assert not strongly_connected(matrix(pos,hs))
    print("AFFINE_CELLS",cells,"SCC_LABEL_ASSIGNMENTS",count,"PATTERNS",len(shapes))

def v2(n):
    assert n>0
    return (n & -n).bit_length()-1

def qr_compatible(p,h):
    # For p>3, chi_2(p)=+1 iff p mod 8 is 1 or 7.
    # h=lcm(2,d); if v2(p-1)>=2, h and d are equivalent for this test.
    if v2(p-1)==1: return True
    return (v2(h)<v2(p-1))==(p%8 in (1,7))

def verify_exception():
    # The exceptional inner congruence c*m=k with k in {1,2}.
    # c=1 gives odd (X-1)/h; c=2 forces the four exact polynomials.
    count=0; survivors=0
    for a in range(7,200):
        for c in (1,2):
            if gcd(a,c)!=1 or 3*c>=a: continue
            b=a-c
            for k in (1,2):
                if k%c: continue
                m=k//c
                for g in range(2,52,2):
                    h=g*a;u=g*b;v=h+u
                    if v%k: continue
                    H=v//k
                    T=1+g*b*(a+b)*m//k
                    X=T-g*c;Y=X+h;Z=X+2*h
                    if (X-1)%(2*h): continue
                    count+=1
                    assert c==k==2 and m==1 and a%2==1
                    assert (X,Y,Z,T)==(1+g*a*(a-3),1+g*a*(a-2),
                                       1+g*a*(a-1),1+g*(a-2)*(a-1))
                    for hs,bpos in [((h,u,2*h,H),0),((2*h,h,H,u),1),
                                    ((2*h,u,h,H),2)]:
                        if all(qr_compatible(p,s) for p,s in zip((X,Y,Z,T),hs)):
                            survivors+=1
                            assert bpos==0 and g%4==2 and a%4==3
    assert survivors>0
    print("EXCEPTION_ARITHMETIC",count,"QR_COMPATIBLE",survivors)

def primes_upto(N):
    sieve=bytearray(b"\x01")*(N+1);sieve[:2]=b"\x00\x00"
    for p in range(2,isqrt(N)+1):
        if sieve[p]: sieve[p*p::p]=b"\x00"*((N-p*p)//p+1)
    return [p for p in range(2,N+1) if sieve[p]]

def order(p):
    d=p-1;n=d;q=2
    factors=[]
    while q*q<=n:
        if n%q==0:
            factors.append(q)
            while n%q==0: n//=q
        q+=1
    if n>1:factors.append(n)
    for q in factors:
        while d%q==0 and pow(2,d//q,p)==1:d//=q
    return d

def reduced(p):
    d=order(p);h=d if d%2==0 else 2*d
    if h%6==0:
        e=h//3;A=1<<(h//6)
        N=A*A-A+1 if d%2==0 else A*A+A+1
        typ=1
    else:
        e=h//2;A=1<<e
        N=A+1 if d%2==0 else A-1
        typ=0
    assert N%p==0 and (N//p)%2==1
    assert qr_compatible(p,h)
    return h,e,typ,N//p

def verify_order_bounds():
    ps=[p for p in primes_upto(20000) if p>3]
    R={p:reduced(p) for p in ps}
    passes=0;mixed=[]
    for i,p in enumerate(ps):
        h,e,t,m=R[p]
        for q in ps[i+1:]:
            W=q-p
            if W>128: break
            H,E,T,n=R[q];L=isqrt(p)-1
            if (1<<max(e,E))*(W*(L*L+L+1)+2*p*(L+1))>=p*p*L*L:
                continue
            passes+=1
            assert e==E and m==n==1 and t!=T
            g,three=(p,q) if t==0 else (q,p)
            assert R[three][0]%3==0 and (g-three)%R[three][0]!=0
            assert g==(1<<e)+1 and W==1<<(e//2)
            mixed.append((g,three))
    # (13,17) is a direct exceptional pair, but the sufficient bound is
    # deliberately conservative at small a; (241,257) passes the bound.
    assert R[17][1]==R[13][1] and R[17][3]==R[13][3]==1
    assert (257,241) in mixed
    print("REDUCED_FACTORS",len(ps),"SEPARATION_PAIRS",passes,"MIXED",mixed)

if __name__=="__main__":
    verify_geometry()
    verify_exception()
    verify_order_bounds()
    print("PASS third-layer affine-cell, exceptional congruence and order-factor certificates")
