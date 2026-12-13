"""Exact residue and prime-tail certificate for the 12/5 lower obstruction.
The first fourteen rows are A99's catalog, the last is OEIS A334013(4)
(indices shifted from T_n to B(a)=T_{a+1}). No external Python packages.
"""
from fractions import Fraction
from math import comb, prod, isqrt

CAT = [
 [(19,613),(187,607),(347,573)],
 [(55,1001),(287,993),(763,823)],
 [(73,1061),(191,1059),(801,879)],
 [(148,1406),(246,1404),(889,1276)],
 [(74,2974),(298,2973),(2258,2454)],
 [(587,3043),(1105,3001),(2277,2549)],
 [(384,3879),(718,3872),(2438,3528)],
 [(773,6845),(1165,6837),(4307,6225)],
 [(2880,7004),(2915,6998),(4308,6600)],
 [(189,7579),(1273,7567),(3759,7257)],
 [(429,7609),(1523,7589),(5615,6411)],
 [(1842,8840),(2010,8832),(3812,8625)],
 [(238,9228),(1598,9212),(5821,8380)],
 [(2453,9247),(4009,9049),(7179,7579)],
 [(60499,33759),(53310,47681),(63382,17422),(63494,15789)],
]
B=lambda a:comb(a+3,3)

def primes(n):
    z=bytearray(b'\1')*(n+1);z[0:2]=b'\0\0'
    for p in range(2,isqrt(n)+1):
        if z[p]:z[p*p:n+1:p]=b'\0'*((n-p*p)//p+1)
    return [p for p in range(2,n+1) if z[p]]

def prime_factors(n):
    out=[]
    for p in range(2,isqrt(n)+1):
        if p*p>n:break
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
    if n>1:out.append(n)
    return out

# Exact representation identities and unlisted brackets.
for row in CAT:
    D=B(row[0][0])+B(row[0][1])
    assert all(a!=b and B(a)+B(b)==D for a,b in row)
    assert len({tuple(sorted(x)) for x in row})==len(row)
    lo=0;hi=2*max(max(x) for x in row)+10
    while hi-lo>1:
        m=(lo+hi)//2
        if B(m)<=D:lo=m
        else:hi=m
    assert B(lo)<D<B(hi)

P=[2,3,5,7,11,13];mod=prod(P);den=mod**3
cut=10000
# Product tail lower bounds: for p>cut, sum_{n>cut} 1/n^2 <= 1/cut.
TI=prod((Fraction(p**3-2*p+1,p**3) for p in primes(cut) if p>13), start=Fraction(1))*(1-Fraction(2,cut))
TP=prod((Fraction(p*p-1,p*p) for p in primes(cut) if p>13), start=Fraction(1))*(1-Fraction(1,cut))
scale=10**6
rows=[]
for row in CAT:
    arow=[]
    for a,b in row:
        tI,tP=TI,TP
        for p in prime_factors(abs(a-b)):
            if p>13:
                tI*=Fraction(p**3-3*p+2,p**3-2*p+1)
                tP*=Fraction(p-1,p)
        # round DOWN, still exact lower bounds
        iFloor,pFloor=int(scale*tI),int(scale*tP)
        iTables=[];pTables=[]
        for p in P:
            ii=[];pp=[]
            for r in range(p):
                k=int(r==a%p)+int(r==b%p)
                ii.append((p**3-p+1,p**3-2*p+1,p**3-3*p+2)[k])
                pp.append((p*p-1)*(p-1 if k==2 else p))
            iTables.append(ii);pTables.append(pp)
        arow.append((iFloor,pFloor,iTables,pTables))
    rows.append(arow)

# Exact integral numerators from critical4_integral67.cpp 7 12 5.
JI=78161390254964160;JP=3563171184849600;JD=351843720888320
best_min=None;argmin=[]
for h in range(mod):
    rs=[h%p for p in P]
    best=0;winner=-1
    for j,row in enumerate(rows):
        i_sum=p_sum=0
        for iF,pF,iT,pT in row:
            i_sum+=iF*prod(t[r] for t,r in zip(iT,rs))
            p_sum+=pF*prod(t[r] for t,r in zip(pT,rs))
        val=JI*i_sum+JP*p_sum
        if val>best:best=val;winner=j
    if best_min is None or best<best_min:
        best_min=best;argmin=[(h,winner)]
    elif best==best_min:argmin.append((h,winner))
expected=4219941352328729491744464513322752000
assert best_min==expected and argmin==[(1089,14)]
# 2 ordered offset pairs per unordered pair, divide by 8*24.
bound=Fraction(best_min,JD*scale*den*96)
margin=bound-Fraction(12,5)**3/3
assert margin==Fraction(64744581029627425008742711,12030692315931523153920000000)>0
print('catalog rows',len(CAT),'representation pairs',sum(map(len,CAT)))
print('residues',mod,'min numerator',best_min,'denominator',JD*scale*den*96,'argmin',argmin)
print('strict rational margin',margin,'approx lower',float(bound))
