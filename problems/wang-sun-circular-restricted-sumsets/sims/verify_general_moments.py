#!/usr/bin/env python3
"""Uniform centered-moment rank obstruction for fixed (n,k).
All calculations are over integer polynomials; no finite field/alphabet sampling.
"""
from functools import lru_cache
from math import factorial, gcd
from random import Random
import sympy as sp
import argparse, time, subprocess, sys
from itertools import product
from pathlib import Path
if hasattr(sys,"set_int_max_str_digits"): sys.set_int_max_str_digits(0)

GMP=None
def resultant(a,b):
    if GMP is None:return abs(int(sp.resultant(a,b)))
    x=list(reversed(a.all_coeffs()));y=list(reversed(b.all_coeffs()))
    GMP.stdin.write(" ".join(map(str,[len(x),len(y)]+x+y))+"\n");GMP.stdin.flush()
    return int(GMP.stdout.readline())

z=sp.Symbol('z')

def add(a,b,sa=1,sb=1,shift=0):
    n=max(len(a),len(b)+shift);c=[0]*n
    for i,x in enumerate(a):c[i]+=sa*x
    for i,x in enumerate(b):c[i+shift]+=sb*x
    while len(c)>1 and c[-1]==0:c.pop()
    return c

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):c[i+j]+=x*y
    return c

def shift(a,j):return [0]*j+a

def primitive(a):
    i=next((i for i,x in enumerate(a) if x),len(a))
    if i==len(a):return [0]
    a=a[i:];c=gcd(*a)
    return [x//c for x in a]

def poly(a):return sp.Poly.from_list(list(reversed(a)),z,domain=sp.ZZ)

def strip_smooth(x,E):
    # Remove the prime support of E!, with no factorization of x.
    x=abs(x)
    if not x:return 0
    d=gcd(x,factorial(E))
    while d>1:
        x//=d
        d=gcd(x,d*d)
    return x

@lru_cache(maxsize=16384)
def trace(ds):
    # z^n tr(T(d0)...T(d_{n-1}) diag(z^-n,1))
    a,b,c,d=[1],[0],[0],[1]
    for x in ds:
        a,b,c,d=shift(add(a,b,x,x*(x-1)),1),add(a,b,-1,-x),shift(add(c,d,x,x*(x-1)),1),add(c,d,-1,-x)
    return add(a,d,shift=len(ds))

def orientation_trace(ds):
    n=len(ds);ans=[0]*(2*n)
    for bits in product((0,1),repeat=n):
        c=(-1)**sum(bits)
        for i,d in enumerate(ds):
            m=1-bits[i]+bits[i-1]
            for j in range(m):c*=d-j
        e=n+sum(i*(bits[i]-bits[i-1]) for i in range(n))
        ans[e]+=c
    return add(ans,[0])

def self_check():
    rng=Random(111)
    for n in range(2,8):
        for _ in range(12):
            ds=tuple(rng.randrange(9) for i in range(n))
            assert trace(ds)==orientation_trace(ds),ds
    if GMP is not None:
        for _ in range(100):
            a=poly([rng.randrange(-40,41) for i in range(rng.randrange(1,9))]);b=poly([rng.randrange(-40,41) for i in range(rng.randrange(1,9))])
            assert resultant(a,b)==abs(int(sp.resultant(a,b)))
    trace.cache_clear()

def AB(n,k,r,delta):
    ds=tuple(k-1-x for x in delta)
    assert sum(delta)==r and min(ds)>=0
    D=factorial(2*k-1)
    a=trace(ds);b=[0]
    for i,d in enumerate(ds):
        if d+r<k:continue
        dd=ds[:i]+(d+r,)+ds[i+1:]
        den=factorial(d+r)//factorial(d)
        assert D%den==0
        b=add(b,trace(dd),sb=D//den,shift=i*r)
    return a,b

def deficits(n,k,r):
    # Deterministic sparse rows (one or two changed sites), then random
    # allocations only if needed. The sampled rows are just proof choices;
    # every coefficient/resultant is exact.
    seen=set();t=k-1
    def emit(d):
        d=tuple(d)
        if d not in seen and sum(d)==r and 0<=min(d)<=max(d)<=t:
            seen.add(d);return d
    slots=list(dict.fromkeys([0,1,n-1,2,n-2,n//2]+list(range(n))))
    # Mixing split and single deficits early avoids redundant minors.
    candidates=[]
    if r<=t:
        for i in slots:
            d=[0]*n;d[i]=r;candidates.append(d)
    for a in list(dict.fromkeys([1,r-1,r//2]+list(range(1,r)))):
        if not (a<=t and r-a<=t):continue
        for i in slots:
            for j in slots:
                if i==j:continue
                d=[0]*n;d[i]=a;d[j]=r-a;candidates.append(d)
    first=[]
    if r<=t:
        d=[0]*n;d[0]=r;first.append(d)
    for i,j in [(0,1),(1,0),(0,n-1),(n-1,0),(1,2),(0,2),(1,n-1)]:
        d=[0]*n;d[i]=r-1;d[j]=1;first.append(d)
    if r<=t:
        for i in [1,n-1,2]:
            d=[0]*n;d[i]=r;first.append(d)
    for d in first+candidates:
        x=emit(d)
        if x:yield x
    rng=Random(n*100000+k*100+r)
    for _ in range(1000):
        d=[0]*n
        for _ in range(r):
            i=rng.choice([i for i in range(n) if d[i]<t]);d[i]+=1
        x=emit(d)
        if x:yield x


def certify(n,k,limit=20):
    E=n*(k-2);top=poly(primitive(trace((k-1,)*n)))
    assert not top.is_zero
    assert strip_smooth(abs(int(top.LC())),E)==1
    raw=trace((k-1,)*n);assert strip_smooth(gcd(*raw),E)==1
    results=[]
    for r in range(2,k+1):
        g=0;rows=[];certs=[]
        # Only need gcd of exact resultants, after stripping allowed small primes.
        for d in deficits(n,k,r):
            a,b=AB(n,k,r,d)
            for dd,c,f in rows:
                raw=add(mul(a,f),mul(b,c),sb=-1)
                if not any(raw):continue
                content=abs(gcd(*raw))
                # A nonzero root of a primitive minor is not implied if its
                # removed content vanishes in the field. Keep that content.
                P=poly(primitive(raw))
                rem=sp.prem(P,top)
                if rem.is_zero:continue
                rc,rem=rem.primitive()
                content*=abs(int(rc))
                res=resultant(top,rem)
                if not res:continue
                # resultant(top,content*P)=content^deg(top)*res.
                # After ignoring small primes the exponent can be retained
                # exactly by exponentiation (usually content is smooth).
                res=strip_smooth(res,E)*strip_smooth(content,E)**top.degree()
                g=gcd(g,res);certs.append((d,dd,res.bit_length()))
                if g==1:break
            if g==1:break
            rows.append((d,a,b))
            if len(rows)>=limit:break
        if g!=1:
            return False,{'n':n,'k':k,'r':r,'g':str(g),'rows':len(rows),'certs':len(certs),'top':str(top.as_expr())}
        results.append((r,len(rows)+1,len(certs)))
    trace.cache_clear()
    return True,results

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-k',type=int,default=10);p.add_argument('--min-k',type=int,default=4);p.add_argument('--max-n',type=int,default=1000);p.add_argument('--min-n',type=int,default=4);p.add_argument('--limit',type=int,default=16);p.add_argument('--gmp',action='store_true');a=p.parse_args()
    if a.gmp:GMP=subprocess.Popen([str(Path(__file__).with_name('resultant_gmp'))],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
    assert 4<=a.min_k<=a.max_k and a.min_n>=4 and a.min_n%2==0 and a.max_n>=a.min_n
    self_check()
    start=time.monotonic();done=[];fails=[]
    for k in range(a.min_k,a.max_k+1):
        for n in range(a.min_n,min(4*k-10,a.max_n+2),2):
            now=time.monotonic();ok,info=certify(n,k,a.limit)
            if ok:
                done.append((n,k));print('PASS',n,k,info,'seconds',round(time.monotonic()-now,3),flush=True)
            else:
                fails.append((n,k,info));print('UNRESOLVED',info,'seconds',round(time.monotonic()-now,3),flush=True)
    print('TOTAL',len(done),'PASS',len(fails),'UNRESOLVED','seconds',round(time.monotonic()-start,3),flush=True)
    if GMP is not None:
        GMP.stdin.close();assert GMP.wait()==0
    assert done and not fails
