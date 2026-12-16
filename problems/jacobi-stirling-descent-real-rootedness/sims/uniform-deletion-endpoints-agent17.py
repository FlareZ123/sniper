#!/usr/bin/env python3
"""Exact reciprocal-series, expansion, and finite endpoint diagnostics."""
from fractions import Fraction as Q
from math import comb

def D(p,k,cap=None):
    n=len(p)+1
    if cap is not None:n=min(n,cap+1)
    q=[0]*n
    for r,a in enumerate(p):
        if r<n:q[r]+=(k+r)*a
        if r+1<n:q[r+1]+=(k+r+1)*a
    return q

def add(a,b):
    n=max(len(a),len(b));p=[0]*n
    for i,x in enumerate(a):p[i]+=x
    for i,x in enumerate(b):p[i]+=x
    return p

def nextrow(row,k,cap=None):
    return [D(add(D(row[i],k,cap) if i<len(row) else [],row[i-1] if i>0 else []),k,cap) for i in range(len(row)+1)]

def coeff_e(xs,r):
    e=[Q(1)]+[Q(0)]*r
    for x in xs:
        for j in range(r,0,-1):e[j]+=x*e[j-1]
    return e[r]

def reciprocal_checks():
    row=[[1,2],[1]];n=0
    for k in range(1,11):
        for z in map(Q, ['1/3','2','7/2','50']):
            a=[sum(z**i*(p[r] if r<len(p) else 0) for i,p in enumerate(row)) for r in range(2*k)]
            ratios=[]
            P=Q(1)
            for r in range(2*k):
                if r:P*=(k+r)*(k+r+z)
                ratios.append(P*coeff_e((1/(Q(l)*(l+z)) for l in range(1,k+r+1)),r))
            for h in range(2*k):
                value=sum((-1)**r*ratios[r]*comb(k+h+1,h-r) for r in range(h+1))
                assert value == (-1)**h*a[h]/a[0],(k,z,h)
                n+=1
        row=nextrow(row,k+1)
    print('PASS reciprocal identities:',n,flush=True)

def eval_sign(p,w):
    n,d=w.numerator,w.denominator
    z=p[-1];power=1
    for a in p[-2::-1]:
        power*=d
        z=a*power-n*z
    return (z>0)-(z<0)

def sign_checks():
    row=[[1,2],[1]];checks=0
    for k in range(1,129):
        if k in [32,64,128]:
            for name,s in [('sublinear',Q(2*int(k**.5))),('linear',Q(k)),('superlinear',Q(k*k//8)),('near-terminal',Q(k*k//2))]:
                mean=sum(s/(l+s) for l in range(1,k+1));i=round(mean);i=min(k-1,max(1,i))
                lam=s/(k+s)
                signs=[eval_sign(row[i],lam*u/k) for u in map(Q,['1/2','3/2','5/2','7/2','9/2'])]
                print(k,name,'i',i,'s',s,'signs',signs,flush=True)
                checks+=len(signs)
        if k<128:row=nextrow(row,k+1)
    print('Exact endpoint evaluations:',checks,flush=True)

def expansion_checks():
    # Coefficients of P_r(eps,q) times e_j(extra weights).
    # Degree in r is <= 2*h for coefficient eps^h, and zero if j>h.
    H=5;checks=0
    def mul(a,b):
        c=[Q(0)]*(H+1)
        for i,x in enumerate(a):
            for j,y in enumerate(b[:H+1-i]):c[i+j]+=x*y
        return c
    for q,W in [(Q(1,2),Q(-3,4)),(Q(0),Q(7,3)),(Q(-1,5),Q(1))]:
        vals={}
        for r in range(2*H+5):
            # Directly sum all choices of j indices: the factor at a chosen
            # index is eps*W, otherwise (1+l eps)(1+q l eps).
            poly=[[Q(1)]+[Q(0)]*H]+[[Q(0)]*(H+1) for _ in range(H)]
            for l in range(1,r+1):
                fac=[Q(1),(1+q)*l,q*l*l];chosen=[Q(0),W]
                poly=[add(mul(poly[j],fac),mul(poly[j-1],chosen) if j else [Q(0)]*(H+1)) for j in range(H+1)]
            for h in range(H+1):
                for j in range(H+1):
                    vals.setdefault((h,j),[]).append(poly[j][h])
                    if j>h:assert poly[j][h]==0
        for (h,j),v in vals.items():
            for _ in range(2*h+1):v=[b-a for a,b in zip(v,v[1:])]
            assert all(x==0 for x in v),(q,W,h,j,v)
            checks+=1
    print('PASS polynomial expansion checks:',checks,flush=True)

if __name__=='__main__':
    reciprocal_checks();expansion_checks();sign_checks()
