"""Exact certificate for bounded simple-cubic edge replacement (Agent 70).
No third-party packages. Enumerates inclusion-exclusion profiles of five caps,
then computes polynomial coordinates for 24 explicit rooted cap recipes.
The determinant is certified nonzero by one modular evaluation; no numerical
rank or extrapolation from sampled groups is used.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache, reduce
from math import gcd, prod

CAPS = (
    (((0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,4)),3),
    (((0,3),(0,4),(1,2),(1,3),(1,4),(2,5),(2,6),(3,6),(4,5),(5,6)),0),
    (((0,1),(0,5),(0,6),(1,2),(1,6),(2,3),(2,4),(3,4),(4,5),(5,6)),3),
    (((0,1),(0,3),(0,5),(1,2),(1,5),(2,3),(2,6),(3,6),(4,5),(4,6)),4),
    (((0,1),(0,5),(0,6),(1,2),(1,4),(2,3),(2,5),(3,4),(3,6),(4,5)),6),
)
RECIPES = tuple(range(5)) + tuple((i,j) for i in range(5) for j in range(i,5)
                                if (i,j)!=(3,3)) + (
    (0,(0,0)),(0,(0,1)),(0,(0,2)),(0,(0,4)),(1,(0,0)),
)
COORDS = ('g','z',-12) + tuple(range(-10,0)) + tuple(range(1,11)) + (12,)
PRIME = 1000000007
SAMPLE = 1009
units = set()

def unit(n):
    assert n != 0
    units.add(abs(n))

def primitive(row):
    g=reduce(gcd,row,0)
    if not g:return tuple(row)
    unit(g)
    if next(x for x in row if x)<0:g=-g
    return tuple(x//g for x in row)

def subtract(a,b,k):
    unit(b[k])
    return primitive(tuple(b[k]*x-a[k]*y for x,y in zip(a,b)))

def forward(row,basis):
    for i,b in basis:
        if row[i]:row=subtract(row,b,i)
    return row

@lru_cache(maxsize=200000)
def canon(rows):
    """Equivalent equations in the two boundary labels, over groups where
    the recorded integer factors act by automorphisms."""
    a=[tuple(r)for r in rows if any(r)];rank=0
    for k in range(2):
        i=next((i for i in range(rank,len(a))if a[i][k]),None)
        if i is None:continue
        a[i],a[rank]=a[rank],a[i]
        a[rank]=primitive(a[rank])
        for j in range(len(a)):
            if j!=rank and a[j][k]:a[j]=subtract(a[j],a[rank],k)
        rank+=1
    return tuple(a[:rank])

# Polynomials: tuple of integer coefficients in increasing degree.
def pol(c):
    if not c:return ()
    if isinstance(c,int):return (c,)
    p=[0]*(max(c)+1)
    for i,x in c.items():p[i]=x
    while p and not p[-1]:p.pop()
    return tuple(p)

def add(*ps):
    c=Counter()
    for p in ps:
        for i,x in enumerate(p):c[i]+=x
    return pol(c)

def neg(p):return tuple(-x for x in p)

def mul(*ps):
    c=(1,)
    for p in ps:
        if not p:return ()
        d=Counter()
        for i,x in enumerate(c):
            for j,y in enumerate(p):d[i+j]+=x*y
        c=pol(d)
    return c

Q=(0,1); Q1=(-1,1); Q2=(-2,1)

def profile(edges,port):
    n=len(edges);v=max(max(e)for e in edges)+1
    assert len(set(edges))==n and all(i<j for i,j in edges)
    assert [sum(i in e for e in edges)for i in range(v)]==[2 if i==port else 3 for i in range(v)]
    reached={port}
    for _ in range(v):reached|={j for e in edges if any(i in reached for i in e)for j in e}
    assert len(reached)==v
    W=[tuple(int(i in e)for e in edges)+(int(i==port),0)for i in range(v)]
    rows=[tuple(int(i==j)for i in range(n+2))for j in range(n)]+[tuple(x-y for x,y in zip(W[i],W[j])) for i,j in edges]
    fixed=tuple(int(port in e)for e in edges)+(0,-1)
    k=next(k for k in range(n)if fixed[k]);basis=[(k,fixed)];out=defaultdict(Counter)
    def visit(i,basis,res,sign):
        if i==len(rows):out[res][n-len(basis)]+=sign;return
        visit(i+1,basis,res,sign)
        a=forward(rows[i],basis);k=next((k for k in range(n)if a[k]),None)
        if k is None:
            z=canon(res+(a[n:],))
            # Skip iff residual equations imply a=0 (external label nonzero).
            if canon(z+((1,0),))!=z:visit(i+1,basis,z,-sign)
        else:
            unit(a[k]);visit(i+1,basis+[(k,a)],res,-sign)
    visit(0,basis,(),1)
    result={}
    for z,c in out.items():
        p=pol(c)
        if not p:continue
        if not z:result['generic']=p
        else:
            assert len(z)==1
            a,b=z[0];unit(b)
            result[Fraction(-a,b)]=p
    return result

def base_k(W):
    w=W['generic'];exc={r:p for r,p in W.items()if r!='generic'}
    total=add(mul(Q,w),*exc.values())
    g=add(total,neg(w));z=add(g,neg(exc.get(Fraction(-1),())))
    out={'g':g,'z':z}
    for r,x in exc.items():
        if r==-1:continue
        unit((1+r).numerator)
        j=2/(1+r);assert j.denominator==1 and j
        unit(j.numerator);out[int(j)]=neg(x)
    return {k:x for k,x in out.items()if x}

def finite(v):return {0:neg(v.get('g',())),**{k:x for k,x in v.items()if isinstance(k,int)}}

def join(a,b):
    g1=a.get('g',());g2=b.get('g',());s1=finite(a);s2=finite(b)
    c={}
    for i,x in s1.items():
        for j,y in s2.items():c[i+j]=add(c.get(i+j,()),mul(x,y))
    bg=add(mul(Q,g1,g2),mul(g1,add(*s2.values())),mul(g2,add(*s1.values())))
    w0=mul(Q2,a.get('z',()),b.get('z',()))
    S=add(w0,mul(Q1,bg),*(x for j,x in c.items()if j!=2))
    out={'g':add(S,neg(bg)),'z':add(S,neg(w0))}
    for j,x in c.items():
        if j!=2 and x:unit(2-j);out[2-j]=neg(x)
    return {k:x for k,x in out.items()if x}

def value(p,x,mod=None):
    s=0
    for a in reversed(p):
        s=s*x+a
        if mod:s%=mod
    return s

def determinant(M,p):
    A=[[x%p for x in row]for row in M];d=1
    for i in range(len(A)):
        k=next((j for j in range(i,len(A))if A[j][i]),None)
        if k is None:return 0
        if k!=i:A[k],A[i]=A[i],A[k];d=-d
        x=A[i][i];d=d*x%p;inv=pow(x,-1,p)
        for j in range(i+1,len(A)):
            f=A[j][i]*inv%p
            for k in range(i+1,len(A)):A[j][k]=(A[j][k]-f*A[i][k])%p
            A[j][i]=0
    return d%p

def build():
    unit(2)
    bases=[base_k(profile(e,r))for e,r in CAPS]
    @lru_cache(None)
    def K(t):return bases[t]if isinstance(t,int)else join(K(t[0]),K(t[1]))
    @lru_cache(None)
    def size(t):return max(max(e)for e in CAPS[t][0])+1 if isinstance(t,int)else 1+size(t[0])+size(t[1])
    columns=[K(t)for t in RECIPES]
    assert len(columns)==len(COORDS)==24
    assert max(map(size,RECIPES))==19
    assert set().union(*(c.keys()for c in columns))==set(COORDS)
    M=[[c.get(r,())for c in columns]for r in COORDS]
    d=determinant([[value(x,SAMPLE,PRIME)for x in row]for row in M],PRIME)
    assert d==619672245
    print('determinant at',SAMPLE,'mod',PRIME,'=',d)
    print('unit factors:',sorted(units))
    primes=set()
    for x in units:
        p=2
        while p*p<=x:
            if x%p==0:
                primes.add(p)
                while x%p==0:x//=p
            p+=1
        if x>1:primes.add(x)
    print('excluded primes:',sorted(primes))
    assert primes=={2,3,5,7}
    print('coprimality modulus:',prod(primes))
    return M

def det_integer(M):
    """Fraction-free Bareiss determinant, over Z."""
    A=[row[:]for row in M];d=1;sign=1;n=len(A)
    for i in range(n-1):
        k=next((j for j in range(i,n)if A[j][i]),None)
        if k is None:return 0
        if k!=i:A[k],A[i]=A[i],A[k];sign=-sign
        p=A[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                x,r=divmod(p*A[j][k]-A[j][i]*A[i][k],d)
                assert r==0
                A[j][k]=x
            A[j][i]=0
        d=p
    return sign*A[-1][-1]

def all_orders(M):
    # The determinant degree is at most the sum of the row-degree maxima.
    degree=sum(max(len(p)-1 for p in row)for row in M)
    def d(h):return det_integer([[value(p,h)for p in row]for row in M])
    # Newton forward expansion D(16+n)=sum_i Delta^i D(16)*binom(n,i).
    # Nonnegative coefficients and strictly positive constant prove D(h)>0
    # at every integer h>=16; degree bound makes the certificate exhaustive.
    a=[d(h)for h in range(16,16+degree+1)];diff=[]
    while a:
        diff.append(a[0]);a=[y-x for x,y in zip(a,a[1:])]
    assert diff[0]>0 and min(diff)>=0
    assert max(i for i,x in enumerate(diff)if x)==155
    assert all(d(h)!=0 for h in range(2,16)if gcd(h,210)==1)
    print('determinant degree bound:',degree,'actual:',155)
    print('Newton coefficients:',sum(x>0 for x in diff),'strictly positive,',sum(x==0 for x in diff),'zero, no negatives')
    print('D(11)<0:',d(11)<0,'D(13)>0:',d(13)>0)
    print('PASS: determinant nonzero at every integer h>=2 coprime to 210')

if __name__=='__main__':
    M=build();all_orders(M)
    print('PASS: 24 polynomial coordinates and cap recipes of order <=19')
