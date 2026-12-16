#!/usr/bin/env python3
"""Exact diagnostics for entropy-amplified parity-pattern counting.
No external dependencies.  All finite probabilities are Fractions.
"""
from collections import Counter
from fractions import Fraction
from math import comb
from random import Random

rng = Random(30151703)

def parity(x): return x.bit_count() & 1

def rank(xs):
    p = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in p: x ^= p[j]
            else:
                p[j] = x
                break
    return len(p)

def span(xs):
    s = [0]
    for x in xs: s += [x ^ y for y in s]
    return s

def basis(xs):
    p = []
    for x in xs:
        if rank(p + [x]) > len(p): p.append(x)
    return p

def q(x): return (x.bit_count() // 2) & 1

def K(d,t,h):
    return sum((-1)**j * comb(h,j) * comb(d-h,t-j)
               for j in range(max(0,t-d+h), min(t,h)+1))

def threshold(k):
    return 2 if k == 0 else 4*(k + (k+1).bit_length()-1)-2

def ceil(x): return -(-x.numerator // x.denominator)

def fwht(v):
    a = v[:]
    step = 1
    while step < len(a):
        for i in range(0,len(a),2*step):
            for j in range(i,i+step):
                x,y = a[j],a[j+step]
                a[j],a[j+step] = x+y,x-y
        step *= 2
    return a

families = sphere_checks = bernoulli_checks = certificate_checks = 0
ambient_checks = residual_points = 0
for n in (8,12,16,20):
    # Representatives of E_n/<1> with final coordinate 0.
    even = [x for x in range(1<<(n-1)) if parity(x)==0]
    for rep in range(20 if n<20 else 5):
        r = rng.randint(1,min(5,n//2-2))
        W = []
        while len(W)<r:
            x = rng.choice(even)
            if rank(W+[x])>len(W): W.append(x)
        wc = span(W)
        b = rng.randint(r+1,min(n//2-1,1<<r))
        labels = list(range(1<<r))
        # Force affine spanning, then add distinct labels.
        B = [0]+[1<<i for i in range(r)]
        B += rng.sample([x for x in labels if x not in B],b-len(B))
        d = r+1
        aug = [(1<<r)|x for x in B]
        target = [q(wc[x]) for x in B]
        weights = [sum(t != parity(a&l) for a,t in zip(aug,target))
                   for l in range(1<<d)]
        star = min(range(1<<d),key=lambda l: weights[l]); kstar=weights[star]
        good = [a for a,t in zip(aug,target) if t==parity(a&star)]
        I = basis(good)
        assert len(I)==d
        reprs = {x:i for i,x in enumerate(span(I))}
        S = [reprs[a] for a in aug]
        err = [t^parity(a&star) for a,t in zip(aug,target)]
        for a,s,e in zip(aug,S,err):
            assert parity(s)==1
            if e: assert s.bit_count()>=3
            if a in I: assert s.bit_count()==1 and e==0
        h = min((s.bit_count() for s,e in zip(S,err) if e),default=3)
        # Enumeration in independent coordinates of affine-pattern flips.
        ks = [sum(e^parity(s&u) for s,e in zip(S,err)) for u in range(1<<d)]
        assert sorted(ks)==sorted(weights)
        beta = rank([sum(parity(w&v)<<j for j,v in enumerate(W)) for w in W])
        D = n-2-r; R = n-2-2*r+beta
        eligible = [k for k in range(b+1) if threshold(k)<=R]
        # Exact sphere moment and Markov count.
        bounds = [0]*(b+1)
        for t in range(d+1):
            sphere = [ks[u] for u in range(1<<d) if u.bit_count()==t]
            count = comb(d,t)
            mu = Fraction(b,2)-sum(Fraction((1-2*e)*K(d,t,s.bit_count()),2*count)
                                  for s,e in zip(S,err))
            assert mu==Fraction(sum(sphere),count)
            sphere_checks+=1
            for J in eligible:
                L=max(0,ceil(count*(1-mu/Fraction(J+1))))
                assert L<=sum(k<=J for k in sphere)
                bounds[J]+=L
                certificate_checks+=1
        for theta in (Fraction(0),Fraction(1,3),Fraction(2,3),Fraction(3,4),Fraction(1)):
            p=(1-theta)/2
            mu=sum(Fraction(k)*p**u.bit_count()*(1-p)**(d-u.bit_count())
                   for u,k in enumerate(ks))
            exact=(b-sum((1-2*e)*theta**s.bit_count() for s,e in zip(S,err)))/2
            upper=(b-d*theta+kstar*theta**h)/2
            assert kstar<=mu==exact<=upper
            assert kstar<=(b-d*theta)/(2-theta**h)
            bernoulli_checks+=1
        if eligible and (n<=12 or rep<2):
            # Count actual witnesses, disjointly by the full parity pattern.
            pats=Counter()
            centers=[wc[x] for x in B]
            for x in even:
                dots=[n-2*(x^c).bit_count() for c in centers]
                if 0 not in dots:
                    k=sum(z%8==0 for z in dots)
                    pats[k]+=1
            residual_points+=sum(pats.values()); ambient_checks+=1
            # Compare exact number of patterns and weighted-sphere certificate.
            for J in eligible:
                factor=1<<(D-threshold(J))
                assert sum(pats[k] for k in range(J+1))>=factor*bounds[J]
        families+=1
# Sharp Fourier-lattice barrier.  H=2^a*(chi_S-chi_complement)/2.
sharp=0
for p in range(1,8):
    h=p//2; a=(p+1)//2+1; N=1<<(2*p)
    f=[]
    for x in range(N):
        u=sum((x>>(2*i)&1)*(x>>(2*i+1)&1) for i in range(h))&1
        v=sum((x>>(2*i)&1)*(x>>(2*i+1)&1) for i in range(h,p))&1
        z=(((-1)**u)-((-1)**v))//2
        assert (z&1)==(u^v)
        f.append(z)
    w=fwht(f)
    assert all((z*(1<<a))%N==0 for z in w)
    assert any((z*(1<<(a-1)))%N for z in w)
    sharp+=1
print(dict(families=families,sphere_checks=sphere_checks,bernoulli_checks=bernoulli_checks,
           finite_certificates=certificate_checks,ambient_checks=ambient_checks,
           residual_points=residual_points,sharp_lattice_examples=sharp))
