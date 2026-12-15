#!/usr/bin/env python3
"""Finite certificates for asymptotic Mahler-valuation distributions."""
from fractions import Fraction
from math import comb
from collections import Counter
from verify_three_exact_agent141 import sequence, vp


def betas(p,H,L):
    nmax=(p-1)*(H+1);mod=p**(H+L)
    row=sequence(p,nmax+1,mod)[1:]
    result={}
    for n in range(nmax+1):
        if n:
            h,r=divmod(n-1,p-1);r+=1
            assert row[0]%p**h==0
            result[r,h]=row[0]//(-p)**h%p**L
        row=[(b-a)%mod for a,b in zip(row,row[1:])]
    return result


def polynomial(p,vals,L):
    row=list(vals);coeff=[];M=p**L
    while row:
        coeff.append(row[0]);row=[(b-a)%M for a,b in zip(row,row[1:])]
    d=min(vp(x,p) if x else L for x in coeff)
    if d>=L or d>=len(coeff) or d>=p-1:return None
    assert all(c%p**d==0 for c in coeff)
    # g_m divisible by p^m, so m>d makes no contribution.
    assert all(c%p**(d+1)==0 for c in coeff[d+1:])
    c=[(x//p**d)%p for x in coeff[:d+1]]
    # Convert binomial basis to monomial basis modulo p.
    poly=[0]*(d+1);b=[1]
    for m in range(d+1):
        for i,v in enumerate(b):poly[i]=(poly[i]+c[m]*v)%p
        if m<d:
            z=[0]*(len(b)+1);inv=pow(m+1,-1,p)
            for i,v in enumerate(b):z[i]=(z[i]-m*v*inv)%p;z[i+1]=(z[i+1]+v*inv)%p
            b=z
    roots=[]
    for x in range(p):
        if sum(v*pow(x,i,p) for i,v in enumerate(poly))%p==0:
            slope=sum(i*v*pow(x,i-1,p) for i,v in enumerate(poly) if i)%p
            roots.append((x,slope))
    return d,c,poly,roots


def classify(p,L=3):
    H=p*(L+1)-1
    table=betas(p,H,L)
    counts=Counter();details=[];unsolved=[]
    for r in range(1,p):
        for a in range(p):
            v=[table[r,a+p*(1+m)] for m in range(L)]
            z=polynomial(p,v,L)
            if z is None:
                unsolved.append((r,a,'precision',v));continue
            d,c,poly,roots=z
            if any(not slope for _,slope in roots):
                unsolved.append((r,a,'multiple',z));continue
            counts[d,len(roots)]+=1
            if d:details.append((r,a,d,c,roots))
    return counts,details,unsolved,table


def density(p,counts,k):
    v=Fraction(0)
    for (d,t),count in counts.items():
        if k<=d:v+=Fraction(count,p*(p-1))
        else:v+=Fraction(count*t,(p-1)*p**(1+k-d))
    return v

# Direct structured-branch trace coefficient, reduced modulo p.
def j_one(p,r,a):
    D=p-r
    f=[(-1)**d*pow(d+1,-1,p)%p for d in range(D+1)]
    H=[sum(comb(3,j)*(-pow(2,-1,p))**(d-j) for j in range(min(3,d)+1))%p
       for d in range(D+1)]
    def mul(a,b):
        return [sum(a[i]*b[d-i] for i in range(d+1))%p for d in range(D+1)]
    poly=H
    for _ in range(a):poly=mul(poly,f)
    return sum((-1)**d*x for d,x in enumerate(poly))%p


def wilson(p,L=3):
    v=1
    for j in range(1,p):v=v*j%p**L
    assert (v+1)%p==0
    return (v+1)//p


# Column order: (d,t)=(0,0),(1,0),(1,1),(2,0),(2,1),(2,2).
EXPECTED={
    5:(17,1,1,1,0,0), 7:(36,2,4,0,0,0), 11:(97,3,8,0,1,1),
    13:(140,1,10,5,0,0), 17:(247,7,18,0,0,0), 19:(315,8,19,0,0,0),
    23:(465,10,31,0,0,0), 29:(766,14,32,0,0,0), 31:(862,15,51,0,2,0),
    37:(1267,17,47,0,1,0), 41:(1577,18,43,0,2,0), 43:(1740,20,46,0,0,0),
}
TAGS=((0,0),(1,0),(1,1),(2,0),(2,1),(2,2))


def main():
    total=0;structured=0
    for p,want in EXPECTED.items():
        counts,details,unsolved,table=classify(p)
        assert not unsolved,(p,unsolved)
        assert sum(counts.values())==p*(p-1)
        assert tuple(counts[t] for t in TAGS)==want,(p,counts,want)
        total+=p*(p-1)
        W=wilson(p)
        for r in range(3,p-1,2):
            a=(r+3)%p;h=a+p;J=j_one(p,r,a)
            b=table[r,h]
            assert b%p**2==p*(3*W*J%p),(p,r,h,b,J,W)
            if W%p==0 and p>=7 and r>=5:
                assert b%p**3==p**2*(3*(W//p)*J%p),(p,r,h,b,J,W)
            structured+=1
        assert j_one(p,p-2,1)==-pow(6,-1,p)%p
        print('p',p,'counts',want,'density k=1..4',
              [str(density(p,counts,k)) for k in range(1,5)],flush=True)
    for p,w in [(5,1),(13,4),(563,290)]:
        assert wilson(p)%p==0 and wilson(p)//p%p==w
    print('all-depth branch certificates:',total,'; structured trace cases:',structured,'PASS')
    print('Wilson order two checks for 5, 13, 563 PASS')

if __name__=='__main__':main()
