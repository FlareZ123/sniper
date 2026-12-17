#!/usr/bin/env python3
"""Exact maximal quartic multiplicity classifier and central Markov exclusions.
All enumeration and coefficient tests use integers; no sampled grid.
"""
from math import gcd,isqrt,comb,factorial,prod
from fractions import Fraction
from argparse import ArgumentParser
from collections import Counter

def square(n):
    if n < 0: return None
    t=isqrt(n)
    return t if t*t==n else None

def classify(p,q,candidate_U=None):
    assert p>0 and q>0 and gcd(p,q)==1
    l=2*p+q
    out=[]
    Umax=isqrt(8*l*l//(q*q))
    for U in (range(1,Umax+1) if candidate_U is None else candidate_U):
        assert 1<=U<=Umax
        c2=8*l*l*q-3*U*U*q**3
        c1=12*U**4*l*q*q-72*U*U*l*q*q-24*U*U*l**3
        c0=-8*U*U*l*l*q*(U*U-4)*(U*U-16)
        assert c2 != 0
        z=square(c1*c1-4*c2*c0)
        if z is None:continue
        for numerator in set([-c1+z,-c1-z]):
            denominator=2*c2
            if numerator%denominator: continue
            X=numerator//denominator
            if X<=0 or X%U:continue
            vprod=X//U
            k=3*X*q
            if k%(2*l):continue
            vnorm=k//(2*l)+20-U*U
            sp=square(vnorm+2*vprod);sm=square(vnorm-2*vprod)
            if sp is None or sm is None or (sp-sm)%2:continue
            V=(sp-sm)//2;W=(sp+sm)//2
            if V<U or W<V or U%2!=V%2 or U%2!=W%2:continue
            if U*V*W!=X:continue
            Hd=32*l*p*(p+q);Hn=X*q**3
            if Hn%Hd:continue
            H=Hn//Hd
            if H<4 or (4*H*p)%q:continue
            c=4*H*p//q+6
            v=[c+U+V+W,c+U-V-W,c-U+V-W,c-U-V+W]
            if any(j%4 or j<=0 for j in v):continue
            roots=tuple(sorted(j//4 for j in v))
            if len(set(roots))!=4:continue
            # Independent coefficient check via finite differences.
            h=H-3
            values=[prod(root-i for root in roots) for i in range(5)]
            for k in range(5):
                diff=sum((-1)**i*comb(k,i)*values[i] for i in range(k+1))
                assert diff==factorial(k)*comb(4,k)*prod(range(h+k,h+4))*Fraction(p,q)**(4-k)
            out.append((H,roots))
    return sorted(set(out))

def spf_table(n):
    s=list(range(n+1))
    for i in range(2,isqrt(n)+1):
        if s[i]==i:
            for j in range(i*i,n+1,i):
                if s[j]==j:s[j]=i
    return s

def add_factorization(n,s,out):
    n=abs(n);assert n>0
    while n>1:
        p=s[n];out[p]+=1;n//=p

def eligible_pairs(factors):
    # i*j divides K, i=l-q, j=l+q, gcd(l,q)=1.
    # Odd primes occur in at most one factor. For 2, both factors are
    # odd, or both even with exactly one valuation 1 and the other >=2.
    e=factors.get(2,0)
    pairs=[(1,1)]
    for r in range(2,e):pairs.extend([(2,2**r),(2**r,2)])
    for p,e in factors.items():
        if p==2:continue
        pp=[p**r for r in range(1,e+1)]
        pairs=[(i*a,j*b) for i,j in pairs for a,b in [(1,1)]+[(r,1) for r in pp]+[(1,r) for r in pp]]
    return pairs

def candidates(limit):
    L=2*limit+1
    Umax=isqrt((8*L*L).numerator//(8*L*L).denominator)
    s=spf_table(Umax+4)
    for U in range(1,Umax+1):
        f=Counter()
        for k in ({2:[6],4:[24]}.get(U,[U,U,U-2,U+2,U-4,U+4])):add_factorization(k,s if len(s)>abs(k) else spf_table(abs(k)),f)
        for i,j in eligible_pairs(f):
            if i>=j:continue
            l=(i+j)//2;q=(j-i)//2
            assert gcd(l,q)==1
            if i*limit.denominator>(j-i)*limit.numerator or U*U*q*q>8*l*l:continue
            lam=Fraction(i,j-i)
            yield U,lam.numerator,lam.denominator

def prime_table(n):
    p=bytearray(b'\x01')*(n+1);p[0:2]=b'\x00\x00'
    for i in range(2,isqrt(n)+1):
        if p[i]:p[i*i::i]=b'\x00'*((n-i*i)//i+1)
    return p

def central_markov_test():
    for r,limits,k,xmin in [(4,[(3,6),(4,4)],6,96),(5,[(3,17),(4,7),(5,5)],10,200)]:
        hits=[];rows=0
        for a,bmax in limits:
            for b in range(a,bmax+1):
                d=square((a*b)**2-4*(a*a+b*b-5))
                if d is None:continue
                for num in set([a*b-d,a*b+d]):
                    if num%2 or num//2<b:continue
                    c=num//2;x=a*b*c;rows+=1
                    if x<xmin or x%(24 if r==4 else 40):continue
                    if k*(a*a*b*b+a*a*c*c+b*b*c*c)==x*x+k*k*x+4*k: hits.append((a,b,c))
        assert not hits
        print('central degree',r,':',rows,'Markov triples; no admissible solutions')

def bounded_test(limit):
    count=0;params=set();hits=[]
    for U,p,q in candidates(limit):
        count+=1;params.add((p,q));hits.extend(classify(p,q,[U]))
    assert not hits
    L=2*limit+1
    umax=isqrt((8*L*L).numerator//(8*L*L).denominator)
    print('bounded exact classifier: lambda <=',limit,'Umax',umax,'divisor rows',count,'distinct rational candidates',len(params),'hits',len(hits))

def prime_test(pmax):
    primes=prime_table(2*pmax);count=rows=0;hits=[]
    for p in range(2,pmax+1):
        for q in range(1,p):
            if not (primes[p] or primes[p+q]) or gcd(p,q)!=1:continue
            count+=1
            r=(p+q if primes[p+q] else p)
            umax=isqrt(8*(2*p+q)**2//(q*q))
            if r>=5:us={u for c in (-4,-2,0,2,4) for u in range(c%r,umax+1,r) if u>0}
            else:us=set(range(1,umax+1))
            if q!=4 and q in (1,2,3,5,6):us={u for u in us if u%2==0}
            rows+=len(us);hits.extend(classify(p,q,sorted(us)))
    assert not hits
    print('prime-exception exact classifier: p <=',pmax,'pairs',count,'least-pair-sum rows',rows,'hits',len(hits))

if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('--lambda-max',type=Fraction,default=Fraction(10));ap.add_argument('--prime-max',type=int,default=999);args=ap.parse_args()
    central_markov_test();bounded_test(args.lambda_max);prime_test(args.prime_max)
