#!/usr/bin/env python3
"""Small exceptional orders in the quartic high-p theorem; rational arithmetic only."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import sys
try: from d4_high_cert import ratio,log_bounds,pow_bounds,candidates
except ImportError:
    import importlib.util
    spec=importlib.util.spec_from_file_location('quartic_high',Path(__file__).with_name('quartic-high-agent2.py'));mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
    ratio,log_bounds,pow_bounds,candidates=(getattr(mod,x) for x in ('ratio','log_bounds','pow_bounds','candidates'))

def mat(g):
    n=ord(g[0])-63;a=[[0]*n for _ in range(n)];t=0
    for i in range(n):
        for j in range(i):
            a[i][j]=a[j][i]=((ord(g[1+t//6])-63)>>(5-t%6))&1;t+=1
    assert all(sum(r)==4 for r in a)
    return [[int(i==j)+4*a[i][j]+4*sum(a[i][k]*a[k][j] for k in range(n)) for j in range(n)] for i in range(n)]

def mult(a,b):
    n=len(a);return [[sum(a[i][k]*b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]

def charpoly(a):
    n=len(a);p=a;tr=[0]
    for i in range(1,n+1):
        tr.append(sum(p[j][j] for j in range(n)))
        if i<n:p=mult(p,a)
    c=[1]
    for k in range(1,n+1):
        x=-sum(c[k-j]*tr[j] for j in range(1,k+1));assert x%k==0;c.append(x//k)
    return c[::-1]

def prodpol(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c

def poly(linears,others=()):
    p=[1]
    for x in linears:p=prodpol(p,[-x,1])
    for q in others:p=prodpol(p,q)
    return p

def inertia(B,t):
    # Congruence elimination of B-tI: exact inertia including zero pivots.
    a=[[F(x)-(t if i==j else 0) for j,x in enumerate(r)] for i,r in enumerate(B)];neg=zero=0
    while a:
        k=next((i for i in range(len(a)) if a[i][i]),None)
        if k is not None:
            p=a[k][k];neg+=p<0;r=[i for i in range(len(a)) if i!=k];a=[[a[i][j]-a[i][k]*a[k][j]/p for j in r] for i in r];continue
        ij=next(((i,j) for i in range(len(a)) for j in range(i) if a[i][j]),None)
        if ij is None:zero+=len(a);break
        i,j=ij;p=a[i][j];neg+=1;r=[k for k in range(len(a)) if k not in ij];a=[[a[k][l]-(a[k][i]*a[j][l]+a[k][j]*a[i][l])/p for l in r] for k in r]
    return neg,zero

def intervals(B):
    # Isolate all residual squared eigenvalues, counting multiplicities.
    n=len(B);out=[]
    def rec(l,h,k):
        if not k:return
        if h-l<=F(1,2**20):out.extend([(l,h)]*k);return
        m=(l+h)/2;a,b=inertia(B,l);c,d=inertia(B,m);left=c-a-b;assert 0<=left and 0<=k-left-d
        rec(l,m,left);out.extend([(m,m)]*d);rec(m,h,k-left-d)
    # Split at 1 and 49 (exponent monotonicity), including exact eigenvalues there.
    n0,z0=inertia(B,F(0));assert n0==z0==0
    last=F(0);count=0
    for h in map(F,(1,49,81)):
        k,z=inertia(B,h);rec(last,h,k-count);out.extend([(h,h)]*z);count=k+z;last=h
    assert count==n and out[-1]==(81,81) and out[-2]!=(81,81)
    return tuple(out[:-1])

@lru_cache(None)
def interval_ratio(I,s):
    l,h=I
    if l==h:return ratio(l,s)
    assert s>=1 and 0<l<h
    # Bound the numerator by interval arithmetic; denominator is positive.
    if s==1:
        a,b=log_bounds(F(81));a*=F(81,80);b*=F(81,80)
        g=[x*y for x in (a,b) for y in (l-1,h-1)]
        c,d=log_bounds(l)[0],log_bounds(h)[1];z=[x*y for x in (l,h) for y in (c,d)]
        lo,hi=min(g)-max(z),max(g)-min(z)
    else:
        a,b=pow_bounds(F(81),s);g=[(x-1)*y/80 for x in (a,b) for y in (l-1,h-1)]
        lo,hi=1+min(g)-pow_bounds(h,s)[1],1+max(g)-pow_bounds(l,s)[0]
    fromsys=ratio(F(49),s);assert fromsys==(1,1)
    try: from d4_high_cert import deficit
    except ImportError: deficit=mod.deficit
    a,b=deficit(F(49),s);assert a>0
    return min(lo/a,lo/b),max(hi/a,hi/b)

def envelope(Y,a,b,lower):
    v=F(0)
    for I in Y:
        l,h=I;assert h<=1 or l>=49 or 1<=l<=h<=49
        inside=1<=l<=h<=49
        s=b if (inside==lower) else a
        v+=interval_ratio(I,s)[0 if lower else 1]
    return v

def grids(k,start=1,end=2):return [(F(i,k),F(i+1,k)) for i in range(k*start,k*end)]

def verify(prefix):
    graphs={n:Path(prefix+str(n)+'.g6').read_text().splitlines() for n in (6,7,8,9)}
    assert list(map(len,graphs.values()))==[1,2,6,16]
    spec={g:(charpoly(mat(g)),intervals(mat(g))) for gs in graphs.values() for g in gs}
    winners={6:poly([81,9,9,1,1,1]),7:poly([81,25,9,1,1,1,1]),8:poly([81,49,1,1,1,1,1,1]),9:poly([81,9,9,9,1,1,1],([169,-42,1],))}
    w={n:[g for g in graphs[n] if spec[g][0]==winners[n]] for n in graphs};assert list(map(len,w.values()))==[1,1,1,2]
    print('small winners',w,flush=True)
    # n=7,8,9: all noncanonical components lose to the virtual residue cost.
    min_gap=None
    for n in (7,8,9):
        for g in graphs[n]:
            if n<9 and g in w[n]:continue
            Y=spec[g][1]
            for a,b in grids(8):
                gap=envelope(Y,a,b,True)-candidates(a)[n%5];assert gap>0,(g,a,gap)
                min_gap=gap if min_gap is None else min(min_gap,gap)
            # s>=2: comparison against even one term of comparator non-Perron spectrum.
            # For n=9 virtual comparator has 14 vertices, so append one clique to H.
            T=25 if n==7 else 49;assert sum(h*h for l,h in Y)+(4 if n==9 else 0)<T*T
    print('PASS exceptional replacement, positive rational margin >=',float(min_gap),flush=True)
    # n=8 when original complement is required to be connected. Every type except K44 qualifies.
    p8=poly([81,9,1,1,1,1],([361,-42,1],)) # (21+4 sqrt(5))*(21-4 sqrt(5))=361
    m8=[g for g in graphs[8] if spec[g][0]==p8];assert len(m8)==1
    Y=spec[m8[0]][1][::-1];assert Y[2][0]<=9<=Y[2][1] and all(I==(1,1) for I in Y[3:])
    for g in graphs[8]:
        if g in w[8] or g in m8:continue
        Z=spec[g][1][::-1];assert all(l>=1 for l,h in Z)
        assert Y[0][0]>Z[0][1] and sum(l for l,h in Y[:2])>sum(h for l,h in Z[:2])
    print('PASS connected original order 8',m8,flush=True)
    # n=9: candidate spectra equal. Compare all but one runner-up using narrow exponent intervals.
    C=spec[w[9][0]][1];assert C==spec[w[9][1]][1]
    hard=poly([81,25,25,9,9,1,1,1,1]);hard_count=0;min_gap=None
    for g in graphs[9]:
        if g in w[9]:continue
        Y=spec[g][1]
        if spec[g][0]==hard:
            hard_count+=1;continue
        for a,b in grids(8,end=3):
            gap=envelope(Y,a,b,True)-envelope(C,a,b,False);assert gap>0,(g,a,gap)
            min_gap=gap if min_gap is None else min(min_gap,gap)
        assert sum(h**3 for l,h in Y)<C[-1][0]**3
    assert hard_count==1
    # Hard case: exponential difference a^s+b^s+9^s-2*25^s-1, with roots 0 and 1.
    # Coefficients in order of increasing positive bases have 3 sign changes. Its derivative at 1 is positive.
    a=C[-1];b=next(I for I in C if 4<I[0]<I[1]<5);assert 1<b[0]<b[1]<9<25<a[0]
    derivative=a[0]*log_bounds(a[0])[0]+b[0]*log_bounds(b[0])[0]+9*log_bounds(F(9))[0]-50*log_bounds(F(25))[1]
    assert derivative>0
    print('PASS n=9 maximizers; positive interval margin >=',float(min_gap),'derivative >=',float(derivative),flush=True)
    assert candidates(F(1))[1]<2

if __name__=='__main__':verify(sys.argv[1])
