#!/usr/bin/env python3
"""Exact diagnostics for q=2 Boolean matching and cyclic constant carry."""
from itertools import product
from math import factorial
from random import Random

def top_coeff(p, ds, es, alpha, beta):
    inv2=pow(2,-1,p)
    ans=0
    for signs in product((-1,1), repeat=len(ds)):
        l=(alpha+inv2*sum(x*s for x,s in zip(ds,signs)))%p
        h=(beta+inv2*sum(x*s for x,s in zip(es,signs)))%p
        sign=(-1)**sum(s==-1 for s in signs)
        ans=(ans+sign*pow(l,p-1,p)*h)%p
    return ans

def coefficient_checks():
    rng=Random(632)
    count=0
    for p in (5,7,11,13):
        for q in (0,1,2):
            n=p-q
            for _ in range(20):
                ds=[rng.randrange(1,p) for _ in range(n)]
                es=[rng.randrange(p) for _ in range(n)]
                alpha,beta=rng.randrange(p),rng.randrange(p)
                R=sum(e*pow(d,-1,p) for d,e in zip(ds,es))%p
                S=sum(d*d for d in ds)%p
                V=sum(e*d for d,e in zip(ds,es))%p
                if q==0: z=R
                elif q==1: z=beta+alpha*R
                else: z=beta*alpha+(alpha*alpha*pow(2,-1,p)+S*pow(24,-1,p))*R+V*pow(12,-1,p)
                prod=factorial(p-1)%p
                for d in ds: prod=prod*d%p
                assert top_coeff(p,ds,es,alpha,beta)==prod*z%p,(p,q)
                count+=1
    print('PASS centered Boolean top coefficients',count)

def power_checks():
    count=0
    for p in (11,13,17,19,23,29,31,37,41,43,47):
        for D1 in range(p):
            for D2 in range(p):
                D3=p-1-D1-D2
                if D3<0: continue
                ds=[(3*d+1)%p for d in (D1,D2,D3)]
                if 0 in ds: continue
                xs=[pow(d,-1,p) for d in ds]; e=sum(xs)%p;t=xs[0]*xs[1]*xs[2]%p
                assert (xs[0]*xs[1]+xs[0]*xs[2]+xs[1]*xs[2])%p==0
                S=[sum(pow(s*x,j,p) for d,x in zip((D1,D2,D3),xs) for s in range(1,d+1))%p for j in range(1,5)]
                expect=[(3-2*e)*pow(18,-1,p),-(e+3)*(2*e-3)*pow(162,-1,p),
                        (4*e**3-4*e**2-3*e+12*t+6)*pow(324,-1,p),
                        (10*e**4+13*e**3-20*e**2+40*e*t-10*e+39*t+15)*pow(2430,-1,p)]
                assert S==[v%p for v in expect]
                F=320*e**3-216*e**2-162*e+864*t+81
                G=2240*e**4+3048*e**3-4050*e**2+8640*e*t-2025*e+8424*t+1215
                assert (4*G-(40*e+39)*F+3*(2*e-3)*(4*e+3)*(8*e-3)*(20*e-21))%p==0
                count+=1
        for D1 in range(p-1):
            D2=p-2-D1
            ds=[(3*d+1)%p for d in (D1,D2)]
            if 0 in ds: continue
            xs=[pow(d,-1,p) for d in ds];e=sum(xs)%p
            S1=sum(s*x for d,x in zip((D1,D2),xs) for s in range(1,d+1))%p
            S3=sum(pow(s*x,3,p) for d,x in zip((D1,D2),xs) for s in range(1,d+1))%p
            assert S1==-(e+1)*pow(9,-1,p)%p
            assert (S3+pow((1+e)*pow(9,-1,p)%p,3,p))%p==(e+1)*(5*e-4)*(8*e-1)*pow(2916,-1,p)%p
            count+=1
    print('PASS forbidden-progression power identities',count)

def compositions(n,k,cap,prefix=()):
    if k==1:
        if n<=cap: yield prefix+(n,)
    else:
        for j in range(min(n,cap)+1):
            yield from compositions(n-j,k-1,cap,prefix+(j,))

def consistent(p,h):
    types=[(i,x) for i,x in enumerate(h,1) if x]
    m=len(types); basis=[]
    for counts in product(*(range(x+1) for i,x in types)):
        if not any(counts) or sum(a*i for a,(i,x) in zip(counts,types))%p: continue
        row=list(counts)+[1]
        for j,b in basis:
            c=row[j]
            row=[(v-c*w)%p for v,w in zip(row,b)]
        j=next((i for i in range(m) if row[i]),None)
        if j is None:
            if row[m]: return False
        else:
            z=pow(row[j],-1,p)
            basis.append((j,[v*z%p for v in row]))
    return True

def cyclic_checks():
    count=0
    for p in (7,11):
        for h in compositions(p,p-1,p-3):
            assert not consistent(p,h),(p,h)
            count+=1
    print('PASS cyclic constant-carry profiles',count)

if __name__=='__main__':
    coefficient_checks()
    power_checks()
    cyclic_checks()
