#!/usr/bin/env python3
"""Exact integer recurrence for mixed-minor polynomials of Jacobi generating kernel.
Uses a sparse polynomial with exponents packed in four base-256 digits (X,Y,a,b).
No symbolic or numerical library. All divisions require exact integer quotient.
"""
from collections import defaultdict
from math import comb
from hashlib import sha256
from time import monotonic

# Packed exponent vector. The assertions below prohibit carries in every multiplication.
X,Y,A,B=1<<24,1<<16,1<<8,1
AX,BY=X+A,Y+B

def enc(i,j,k,l): return i*X+j*Y+k*A+l

def dec(e): return e>>24,(e>>16)&255,(e>>8)&255,e&255

def clean(p): return {e:v for e,v in p.items() if v}

def next_poly(f,g,m):
    """Return R_{m+1} given f=R_m, g=R_{m-1}. Pair-expanded differential recurrence."""
    d=m*(m-1)//2
    c=2*m+8*d
    data=[(e,v,*dec(e)[:2]) for e,v in f.items()]
    # For every product and shift, all four packed digits stay below 256.
    assert all(max(dec(e)[i] for e in f)*2+2<256 for i in range(4))
    h=defaultdict(int)
    for i,(e,v,ix,iy) in enumerate(data):
        vv=v*v; deg=ix+iy
        h[2*e]+=(c-2*deg)*vv
        h[2*e+AX]+=m*vv;h[2*e+BY]+=m*vv
        for z,w,jx,jy in data[:i]:
            v2=v*w; k=e+z; diff=deg-jx-jy
            h[k]+=(2*c-2*(deg+jx+jy)+diff*diff)*v2
            h[k+AX]+=2*m*v2;h[k+BY]+=2*m*v2
            if diff:
                h[k+2*X]-=(ix-jx)*diff*v2
                h[k+2*Y]-=(iy-jy)*diff*v2
    # Long division, lexicographic monomial order; nonnegative exponents only.
    h=clean(h);q={};e0=max(g);v0=g[e0];p0=dec(e0)
    gt=list(g.items()); bounds=tuple(max(dec(e)[i] for e in g) for i in range(4))
    while h:
        k=max(h);v=h[k]; ex=dec(k)
        assert all(a>=b for a,b in zip(ex,p0)), (m,k,e0)
        coeff,rem=divmod(v,v0);assert rem==0,(m,v,v0)
        delta=k-e0; assert delta not in q
        q[delta]=coeff
        assert all(a+b<256 for a,b in zip(bounds,dec(delta)))
        for e,w in gt:
            j=e+delta; nv=h.get(j,0)-coeff*w
            if nv:h[j]=nv
            else:h.pop(j,None)
    return q

def pos_cells(p,m):
    """Certify nonnegative coefficients on each cell {0,...,m-3} or a=m-2+z."""
    c=m-2;data=[(*dec(e),v) for e,v in p.items()];num=0
    for a0 in range(c+1):
        for b0 in range(c+1):
            q=defaultdict(int)
            for i,j,k,l,v in data:
                al=[(0,a0**k)] if a0!=c else [(z,comb(k,z)*c**(k-z)) for z in range(k+1)]
                bl=[(0,b0**l)] if b0!=c else [(z,comb(l,z)*c**(l-z)) for z in range(l+1)]
                for z,w in al:
                    for u,t in bl:q[enc(i,j,z,u)]+=v*w*t
            assert all(v>=0 for v in q.values()),(m,a0,b0)
            assert q[0]>0 # strict, even when all other variables are zero
            num+=sum(v!=0 for v in q.values())
    return num

def neg_cell(p,m):
    """Certify signed polynomial after a=-2m+2-z,b=-2m+2-w,X=1+u."""
    c=2*m-2;sgn=(-1)**(m*(m-1)//2);q=defaultdict(int)
    for e,v in p.items():
        i,j,k,l=dec(e);v*=sgn*(-1)**(k+l)
        for h in range(i+1):
            for z in range(k+1):
                for w in range(l+1):q[enc(h,j,z,w)]+=v*comb(i,h)*comb(k,z)*comb(l,w)*c**(k+l-z-w)
    assert all(v>=0 for v in q.values()),m
    assert q[Y]>0 # Y>0 gives strict sign
    return sum(v!=0 for v in q.values()),q[Y]

def digest(p):
    return sha256(''.join(f'{dec(e)}:{p[e]}\n' for e in sorted(p)).encode()).hexdigest()

def check(p,m):
    pc=pos_cells(p,m);nc,strict=neg_cell(p,m)
    # Reflection symmetry.
    assert all(p.get(enc(j,i,l,k))==v for e,v in p.items() for i,j,k,l in [dec(e)])
    print(f'order={m} terms={len(p)} positive_cells_coeffs={pc} negative_cell_coeffs={nc} strict_Y={strict} sha256={digest(p)}',flush=True)

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('--max-order',type=int,default=8);args=ap.parse_args()
    assert 2<=args.max_order<=10
    r={0:1};p={0:2,AX:1,BY:1};check(p,2)
    for m in range(2,args.max_order):
        start=monotonic();q=next_poly(p,r,m)
        check(q,m+1);print('elapsed',round(monotonic()-start,3),flush=True);r,p=p,q
