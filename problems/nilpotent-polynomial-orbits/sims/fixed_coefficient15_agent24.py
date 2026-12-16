#!/usr/bin/env python3
"""Exact bounded-coefficient census for normalized quotient 15.
LLL is untrusted discovery. A certificate consists only of c, X and h rows.
All polynomial identities, height inequalities, and finite exclusions are exact.
Run Python 3 + SymPy, assertions enabled.
"""
import argparse
import json
from math import gcd, isqrt
from pathlib import Path
from time import monotonic
import sympy as sp
import sympy.polys.matrices.lll as _lll
# Avoid PythonMPQ -> float conversion in SymPy's nearest-integer routine.
_lll.mfloor = lambda x: x.numerator // x.denominator
A = sp.Symbol('A')
N = 16
PRIMES = (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131)

def conv(h,s,n=N):
    return [sum(h[i]*s[j-i] for i in range(max(0,j-len(s)+1),min(j+1,len(h)))) for j in range(n)]

def coeffs(c):
    return [([-1]*14+[0]*N)[:N],([c-2,1-c]+[0]*N)[:N],
            ([1,1-2*c,3*c-1,-c]+[0]*N)[:N],
            ([0,-1,c+1,-2*c,c]+[0]*N)[:N]]

def series(c):
    f0,f1,f2,l=coeffs(c);u=[];b=[];d=[]
    for n in range(N):
        u.append(f2[n]-sum(l[i]*b[n-i] for i in range(1,n+1)))
        b.append(f1[n]-sum(u[i]*b[n-i]+l[i]*d[n-i] for i in range(1,n+1)))
        d.append(f0[n]-sum(u[i]*d[n-i] for i in range(1,n+1)))
    assert u[0]==1 and b[0]==c-2 and d[0]==-1
    # Independent coefficient identity: F=(l K+u)(K^2+b K+d) mod A^N.
    assert conv(u,d)==f0
    assert [x+y for x,y in zip(conv(u,b),conv(l,d))]==f1
    assert [x+y for x,y in zip(u,conv(l,b))]==f2
    return b,d

def poly(cs):
    return sp.Poly.from_list(list(reversed(cs)),A,domain=sp.ZZ)

def polynomials(h,b,d):
    assert len(h)==N-6 and any(h)
    g=conv(h,d);f=conv(h,b)
    assert f[N-3:]==[0]*3
    return g,f[:N-3],list(h)

def ratio_num(c):
    # r/100 >= (11/10)/cbrt(|c|); checked exactly.
    return next(r for r in range(1,111) if abs(c)*r**3>=110**3)

def height(c,h,b,d,x):
    r=ratio_num(c);cs=polynomials(h,b,d)
    return sum(abs(t)*x**(i+3*j)*r**j*100**(2-j)
               for j,row in enumerate(cs) for i,t in enumerate(row)) < 10000*x**N

def obstruction(c,h,b,d):
    g,f,e=map(poly,polynomials(h,b,d))
    dd,cc,bb,aa=map(poly,coeffs(c))
    r1=aa*(f*f-e*g)-bb*e*f+cc*e*e
    r0=aa*f*g-bb*e*g+dd*e*e
    P=g*r1*r1-f*r0*r1+e*r0*r0
    if P.is_zero:return P
    while P.eval(0)==0:P=P.exquo(poly([0,1]))
    return P.primitive()[1]

def verify_large(c,x,hs):
    assert abs(c)>=2 and x>=243
    b,d=series(c); G=poly([0])
    for h in hs:
        assert height(c,h,b,d,x)
        G=G.gcd(obstruction(c,h,b,d))
    assert G.degree()==0 and not G.is_zero

def discover(c):
    b,d=series(c);l=N-6;r=ratio_num(c)
    x=max(243,1<<(4*abs(c)**3-1).bit_length())
    for _ in range(10):
        w=[x**(i+3*j)*r**j*100**(2-j) for j,m in enumerate((N,N-3,l)) for i in range(m)]
        basis=[];penalty=10000*x**N
        for i in range(l):
            h=[int(i==j) for j in range(l)]; f=conv(h,b)
            row=conv(h,d)+f[:N-3]+h
            basis.append([a*t for a,t in zip(row,w)]+[z*penalty for z in f[N-3:]])
        L=sp.Matrix(basis).lll(delta=sp.Rational(3,4)).tolist()
        found=[]
        for row in L:
            if sum(abs(t) for t in row)>=penalty:continue
            assert row[-3:]==[0]*3 and all(t%v==0 for t,v in zip(row,w))
            h=[int(row[j]//w[j]) for j in range(2*N-3,2*N-3+l)]
            g=gcd(*h);assert g
            h=[z//g for z in h]
            # Reconstruct independently, not from the untrusted scaled row.
            assert height(c,h,b,d,x)
            lo,hi=242,x
            while hi-lo>1:
                m=(lo+hi)//2
                if height(c,h,b,d,m):hi=m
                else:lo=m
            found.append((hi,h))
        G=poly([0]);hs=[]
        for cut,h in sorted(found):
            hs.append(h);G=G.gcd(obstruction(c,h,b,d))
            if G.degree()==0:
                verify_large(c,cut,hs);return cut,hs
        x*=2
    raise RuntimeError(('large certificate not found',c))

def mod_tables():
    tables={}
    for p in PRIMES:
        assert p>=2 and all(p%d for d in range(2,isqrt(p)+1))
        ok=[bytearray(p) for _ in range(p)]
        for a in range(p):
            q=a-1;R=sum(pow(a,i,p) for i in range(14))%p
            for k in range(p):
                d=k*(a*k-1);B=1+a*q*k
                v=(d*((2-a)+q*k)-R)%p
                w=d*q*B%p
                if w:ok[(-v*pow(w,-1,p))%p][a]=1
                elif not v:
                    for row in ok:row[a]=1
        tables[p]=ok
    return tables

def finite_roots(a,c):
    q=a-1;D=q*(1+c*a*q);E=1+q*(c-1)
    f3=a*D;f2=a*E-D;f1=-E;f0=-sum(a**i for i in range(14))
    assert f3
    if f3<0:f3,f2,f1,f0=-f3,-f2,-f1,-f0
    M=1+(max(abs(f2),abs(f1),abs(f0))+f3-1)//f3
    def F(k):return ((f3*k+f2)*k+f1)*k+f0
    points={-M,M};disc=4*f2*f2-12*f3*f1
    if disc>=0:
        s=isqrt(disc)
        for v in ((-2*f2-s)//(6*f3),(-2*f2+s)//(6*f3)):
            points.update(i for i in range(v-2,v+3) if -M<=i<=M)
    points=sorted(points);hits={v for v in points if F(v)==0}
    for l,r in zip(points,points[1:]):
        fl,fr=F(l),F(r)
        if r-l<=1 or fl*fr>=0:continue
        # All derivative roots lie within the adjacent tested integer windows.
        while r-l>1:
            m=(l+r)//2;fm=F(m)
            if fm==0:hits.add(m);break
            if fm*fl>0:l,fl=m,fm
            else:r,fr=m,fm
    for k in hits:
        B=1+a*q*k
        assert k and a**15==1+q*B+(k-1)*B*(B-1)+c*B*(B-1)*(B-a)
    return sorted(hits)

def verify_finite(c,x,tables):
    allowed={p:tables[p][c%p] for p in PRIMES}
    W=[0];M=1
    for p in PRIMES[:6]:
        inv=pow(M,-1,p)
        W=[r+M*((s-r)*inv%p) for r in W for s in range(p) if allowed[p][s]]
        M*=p
    visits=surv=0;hits=[]
    tests=[(p,allowed[p]) for p in PRIMES[6:]]
    for r in W:
        start=r+M*((-x+1-r+M-1)//M)
        for a in range(start,x,M):
            if abs(a)<2:continue
            visits+=1
            if any(not ar[a%p] for p,ar in tests):continue
            surv+=1
            for k in finite_roots(a,c):hits.append([a,k,c])
    return [2*(x-2),visits,surv,hits]

def targets(first,last):
    return [sgn*c for c in range(max(2,first),last+1) if not sp.integer_nthroot(c,3)[1] for sgn in (1,-1)]

def run():
    p=argparse.ArgumentParser();p.add_argument('--first',type=int,default=2);p.add_argument('--last',type=int,default=64);p.add_argument('--cert',type=Path,required=True);p.add_argument('--verify',action='store_true');args=p.parse_args()
    ts=targets(args.first,args.last);tables=mod_tables();total=[0,0,0];hits=[];mx=0;rows=0;t=monotonic()
    data=json.loads(args.cert.read_text()) if args.cert.exists() else {}
    for c in ts:
        key=str(c)
        if key in data:x,hs=data[key]
        else:
            assert not args.verify,('missing certificate',c)
            x,hs=discover(c);data[key]=[x,hs]
            args.cert.write_text(json.dumps(data,separators=(',',':'),sort_keys=True)+'\n')
        verify_large(c,x,hs);domain,visits,surv,hh=verify_finite(c,x,tables)
        for i,z in enumerate((domain,visits,surv)):total[i]+=z
        hits+=hh;mx=max(mx,x);rows+=len(hs)
        print('VERIFIED',c,'cutoff',x,'rows',len(hs),'domain',domain,'visits',visits,'survivors',surv,'hits',hh,flush=True)
    print('COMPLETE',len(ts),'coefficients',rows,'rows','maxX',mx,'domain',total[0],'visits',total[1],'survivors',total[2],'hits',hits,'seconds',round(monotonic()-t,2),flush=True)

if __name__=='__main__':run()
