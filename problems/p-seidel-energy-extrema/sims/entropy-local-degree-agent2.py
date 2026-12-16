#!/usr/bin/env python3
"""Exact rational certificate for regular shifted spectral entropy.
No external package or optimizer. See entropy-degree-range-agent2.md.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
import json,sys
from pathlib import Path
S=10**20
DEN=10**9

@lru_cache(None)
def reduced_log(q):
    """Integer enclosure of S*log(q), 1 <= q <= 2."""
    assert 1<=q<=2
    t=(q-1)/(q+1);a,b=t.numerator,t.denominator
    aa,bb=a*a,b*b;num,den=a,b;lo=0
    for k in range(24):
        lo+=(2*S*num)//((2*k+1)*den)
        num*=aa;den*=bb
    # 24 rounded terms; omitted atanh tail < 2*(1/3)^49/(49*(1-1/9)) < 1/S.
    assert 2*S*9 < 49*8*3**49
    return lo,lo+25

@lru_cache(None)
def log_bounds(q):
    assert q>0
    if q<1:
        a,b=log_bounds(1/q);return -b,-a
    k=q.numerator.bit_length()-q.denominator.bit_length()
    r=q/(2**k)
    if r<1:k-=1;r*=2
    assert k>=0 and 1<=r<2
    a,b=reduced_log(F(2));u,v=reduced_log(r)
    return k*a+u,k*b+v


def certify(d,norm,p):
    N=(2*d+1)**2;glo,ghi=log_bounds(F(N))
    @lru_cache(None)
    def data(x):
        y=(1+2*d*x)**2
        if y in (1,N):return y,F(0)
        l=F(N*(glo if y>=1 else ghi),N-1)*(y-1)
        if y:l-=y*log_bounds(y)[1]
        return y,l/(S*norm)
    c=[-F(v,DEN) for v in p]
    def rec(a,b,depth):
        ya,wa=data(a);yb,wb=data(b)
        assert ya!=yb
        h=(wb-wa)/(yb-ya);k=wa-h*ya
        v=c.copy();v[0]+=k+h;v[1]+=4*d*h;v[2]+=4*d*d*h
        # Power basis at x=a+(b-a)*t, followed by Bernstein coefficients.
        z=[sum(v[j]*comb(j,i)*a**(j-i)*(b-a)**i for j in range(i,5)) for i in range(5)]
        if min(sum(z[j]*F(comb(i,j),comb(4,j)) for j in range(i+1)) for i in range(5))>=0:
            return 1,depth
        assert depth<20,(d,p,a,b)
        mid=(a+b)/2
        u,s=rec(a,mid,depth+1);v,t=rec(mid,b,depth+1)
        return u+v,max(s,t)
    m=F(-1,2*d)
    a,b=rec(F(-1),m,0);c,e=rec(m,F(1),0)
    return a+c,max(b,e)


def verify(d,norm,polys):
    assert isinstance(norm,int) and norm>0
    limit=d*(d-1)//2-1;first=0;least=None;count=depth=0
    for l,r,p in polys:
        assert l==first and l<=r<=limit
        assert len(p)==5 and all(isinstance(v,int) for v in p) and p[4]<=0
        for i in (l,r):
            t=2*i
            # Local fourth-moment upper bound, x=lambda/d.
            m=[F(1),F(0),F(1,d),F(t,d**3),(d**3-d*t+F(t*t,d))/d**4]
            v=sum(a*b for a,b in zip(p,m))/DEN
            assert v>0,(d,l,r,i,v)
            least=v if least is None else min(least,v)
        a,b=certify(d,norm,p);count+=a;depth=max(depth,b)
        first=r+1
    assert first==limit+1
    print('degree',d,'polynomials',len(polys),'intervals',count,'maxdepth',depth,'margin>=',int(least*10**12),'/10^12',flush=True)
    log_bounds.cache_clear();reduced_log.cache_clear()
    return count,depth,least

if __name__=='__main__':
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('entropy-degree-cert-agent2.json')
    data=json.loads(path.read_text());degrees=sorted(map(int,data));assert degrees==list(range(degrees[0],degrees[-1]+1))
    total=0;maxdepth=0;least=1
    for d in degrees:
        a,b,c=verify(d,*data[str(d)]);total+=a;maxdepth=max(maxdepth,b);least=min(least,c)
    print('PASS degrees',degrees[0],degrees[-1],'total intervals',total,'maxdepth',maxdepth,'minimum scaled margin',int(least*10**12),'/10^12')
