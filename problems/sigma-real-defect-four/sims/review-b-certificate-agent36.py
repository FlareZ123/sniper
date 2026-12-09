#!/usr/bin/env python3
"""Independent exact certificates for the rank-four sigma-realness proof.
Usage: g++ -O3 -std=c++17 stable-core-agent36.cpp -o /tmp/stable
       /tmp/stable | python3 review-b-certificate-agent36.py
Requires SymPy only for exact factorization in the M1 certificate.
"""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter
import sys
import sympy as sp

# Small exact polynomial arithmetic, ascending coefficient order.
def trim(p):
    p=list(p)
    while len(p)>1 and not p[-1]:p.pop()
    return tuple(p) or (0,)
def add(*ps):
    out=[0]*max(map(len,ps))
    for p in ps:
        for i,x in enumerate(p):out[i]+=x
    return trim(out)
def mul(*ps):
    a=(1,)
    for b in ps:
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):c[i+j]+=x*y
        a=trim(c)
    return a
def neg(p):return tuple(-x for x in p)
def scale(p,c):return trim(c*x for x in p)
def sub(a,b):return add(a,neg(b))
def diff(a):return trim([i*a[i] for i in range(1,len(a))])
def value(a,x):
    v=0
    for c in reversed(a):v=v*x+c
    return v
def rem(a,b):
    a=list(a);assert b[-1]==1
    while len(a)>=len(b):
        c=a[-1];d=len(a)-len(b)
        for i,x in enumerate(b):a[i+d]-=c*x
        a.pop()
    return trim(a)
def sums(p,K):
    d=len(p)-1;assert p[-1]==1
    s=[d]
    for k in range(1,K+1):
        v=-sum(p[d-i]*s[k-i] for i in range(1,min(d,k-1)+1))
        if k<=d:v-=k*p[d-k]
        s.append(v)
    return s
def det(a):
    if not a:return 1
    return sum((-1)**i*x*det([row[:i]+row[i+1:] for row in a[1:]]) for i,x in enumerate(a[0]) if x)
def hermite(p,h=(1,)):
    h=rem(h,p);d=len(p)-1;s=sums(p,2*(d-1)+len(h)-1)
    return [[sum(c*s[i+j+k] for k,c in enumerate(h)) for j in range(d)] for i in range(d)]
def psd(a):
    for k in range(1,len(a)+1):
        for I in combinations(range(len(a)),k):
            if det([[a[i][j] for j in I] for i in I])<0:return False
    return True

def stable_cert():
    counts=Counter()
    for line in sys.stdin:
        t,*cs=line.split();c=list(map(int,cs))
        if t=='S':
            assert len(c)==5
            p=tuple(c[::-1]);assert psd(hermite(p)),p
            counts['stable quartics']+=1
        elif t=='P':
            assert len(c)==9
            q=tuple(c[:4][::-1]);p=tuple(c[4:][::-1]);h=hermite(q)
            assert psd(h) and det(h)>0,q
            assert psd(hermite(q,neg(mul(p,diff(q))))),(p,q)
            counts['stable-three pencils']+=1
        else:raise ValueError(t)
    assert counts=={'stable quartics':156,'stable-three pencils':260},counts
    print(dict(counts),flush=True)

y=(0,1);one=(1,)
def linear(d):return (-d,1)
def p4_cert():
    # The seven small-root possibilities are exhaustive by analytic inequality.
    params=[(1,1,2,1),(1,2,2,1),(2,1,1,1),(2,2,1,1),(1,1,3,1),(3,1,1,1),(2,1,2,2)]
    for da,db,dc,t in params:
        a,b,c=map(linear,(da,db,dc));A=sub(mul(b,c),y);B=sub(mul(a,c),(t,));E=sub(mul(a,b),y)
        q=sub(mul(b,B),mul(y,add(a,c)))
        assert psd(hermite(q)) and det(hermite(q))>0
        for k,l in [(0,0),(t,0),(t,t)]:
            S=add(mul(y,A),scale(add(E,b),k),scale(add(B,a,one),l))
            check=psd(hermite(q,mul(B,S)))
            assert check!=((da,db,dc,t,k,l)==(1,1,2,1,1,0)),(da,db,dc,t,k,l)
    # Exceptional P4 endpoint configuration is checked directly by sign alternation.
    p=(1,-10,20,-9,1)
    assert [value(p,x)>0 for x in map(F,(0,F(1,4),1,3,6))]==[True,False,True,False,True]
    print('P4: 21 exact Hermite residue matrices, sole failed corner as claimed',flush=True)

def matching_cert():
    count=0;corners=0
    for da,db,dc in [(2,2,2),*[(3,b,c) for b in (2,3) for c in (2,3)]]:
        a,b,c=map(linear,(da,db,dc));A=sub(mul(b,c),y)
        for t in range(1,min(da,db)+1):
            for s in range(1,min(da,dc)+1):
                for w in range(max(0,t+s-da),min(t,s)+1):
                    if (t,s,w)==(1,1,1):continue
                    B=sub(mul(a,c),(s,));E=sub(mul(a,b),(t,))
                    q=sub(mul(a,A),add(scale(c,t),scale(b,s),(w,)))
                    assert psd(hermite(q)) and det(hermite(q))>0
                    count+=1
                    for i,j,m in product((0,t-w),(0,s-w),(0,w)):
                        S=add(mul(y,A),scale(add(B,c),i),scale(add(E,b),j),scale(add(B,E,a,b,c,(3,)),m))
                        assert psd(hermite(q,mul(A,S))),(da,db,dc,t,s,w,i,j,m)
                        corners+=1
    assert (count,corners)==(41,328),(count,corners)
    print('2K2: 41 parameter tuples, 328 exact Hermite residue matrices',flush=True)

# Compute all rank counts from disjoint nontrivial clique sets by a support DP.
def rank_poly(adj,d):
    n=len(adj);full=(1<<n)-1
    cl=[True]*(1<<n)
    dp=[[0]*(d+1) for _ in range(1<<n)];dp[0][0]=1
    for c in range(1,1<<n):
        v=(c&-c).bit_length()-1;rest=c^(1<<v)
        cl[c]=cl[rest] and adj[v]&rest==rest
        k=c.bit_count()-1
        if not cl[c] or not 1<=k<=d:continue
        free=full^c;m=free
        while True:
            for j in range(d-k+1):dp[m|c][j+k]+=dp[m][j]
            if not m:break
            m=(m-1)&free
    return tuple((-1)**j*sum(row[j] for row in dp) for j in range(d,-1,-1))
def adj(n,edges):
    a=[0]*n
    for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
    return a

def m1_cert():
    cyc=[(i,(i+1)%5) for i in range(5)]
    q=(5,-5,1)
    P=[]
    for m in range(32):
        edge=cyc+[(i,5) for i in range(5) if m>>i&1]
        p=rank_poly(adj(6,edge),3);a=m.bit_count();b=sum(bool(m>>i&1 and m>>j&1) for i,j in cyc)
        assert p==sub(mul(linear(a),q),scale((-2,1),2*a-b)),(p,a,b)
        P.append(p)
    cases=set();nonnegative_by_shift=0;failed=[]
    for d in (0,1):
        for u,v in product(range(32),repeat=2):
            edge=cyc+[(i,5) for i in range(5) if u>>i&1]+[(i,6) for i in range(5) if v>>i&1]+([(5,6)] if d else [])
            p=rank_poly(adj(7,edge),4)
            D=sub(mul(P[u],P[v]),mul(p,q))
            if not u or not v:
                assert D==scale(mul(y,q,q),d)
                continue
            threshold=F(1,5) if max(u.bit_count(),v.bit_count())>=2 else F(1,8)
            cases.add((D,threshold))
    X=sp.symbols('X')
    for D,a in cases:
        if D==(0,):continue
        poly=sp.Poly.from_list(list(reversed(D)),gens=X,domain=sp.QQ)
        c,factors=poly.factor_list();assert c>0
        # All even-multiplicity factors are nonnegative on the real line.
        # For odd factors, try coefficientwise positivity after shifting the threshold.
        odd=sp.Poly(1,X,domain=sp.QQ)
        for f,e in factors:
            if e%2:odd*=f
        shift=sp.Poly(odd.as_expr().subs(X,X+sp.Rational(a.numerator,a.denominator)),X,domain=sp.QQ)
        if all(c>=0 for c in shift.all_coeffs()):nonnegative_by_shift+=1
        else:failed.append((D,a,shift))
    assert len(cases)==61 and nonnegative_by_shift==1 and len(failed)==60
    print('M1: 2048 labelled cores, 61 distinct nonempty-mask tests; 1 by shifted coefficients, 60 by subdivision',flush=True)
    leaves=0;maxdepth=0;maxtail=0
    # Exact remaining positive-half-line certificate: Descartes with rational
    # Möbius subdivision on finite intervals; handle a distant positive tail.
    for D,a,p in failed:
        assert p.LC()>0
        # Find positive coefficient tail p(X+T).
        T=1
        while not all(c>=0 for c in sp.Poly(p.as_expr().subs(X,X+T),X).all_coeffs()):
            T*=2;assert T<=1024
        maxtail=max(maxtail,T)
        # Bernstein coefficients: (1+z)^d p((l+r*z)/(1+z)).
        n=p.degree();terms=list(reversed(p.all_coeffs()))
        stack=[(sp.Rational(0),sp.Rational(T),0)]
        while stack:
            l,r,depth=stack.pop();assert depth<=30
            b=sp.Poly(sum(c*(l+r*X)**i*(1+X)**(n-i) for i,c in enumerate(terms)),X)
            if all(c>=0 for c in b.all_coeffs()):
                leaves+=1;maxdepth=max(maxdepth,depth);continue
            m=(l+r)/2;stack.extend([(l,m,depth+1),(m,r,depth+1)])
    print('M1 rational nonnegative Bernstein certificates:',leaves,'intervals; maximum depth',maxdepth,'maximum tail shift',maxtail,flush=True)

if __name__=='__main__':
    stable_cert();p4_cert();matching_cert();m1_cert()
