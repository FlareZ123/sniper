#!/usr/bin/env python3
"""Exact rational diagnostics and finite-field balanced-rank separation.
No sampling claim is a premise of the analytic theorem."""
from fractions import Fraction as F
from math import comb
from random import Random
from itertools import product

# Parameters with both sqrt(a-1) and sqrt(a) rational.
def hyp(p):
    p=F(p)
    return (p-1/p)/2,(p+1/p)/2

def rank(xs):
    piv={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in piv:x^=piv[j]
            else:piv[j]=x;break
    return len(piv)

def rank_table(xs):
    return [rank([x for i,x in enumerate(xs) if k>>i&1]) for k in range(1<<len(xs))]

def tutte(R,x,y):
    return sum((x-1)**(R[-1]-s)*(y-1)**(k.bit_count()-s) for k,s in enumerate(R))

def parameters():
    pvals=[F(5,2),F(8,3),F(3),F(4),F(6),F(10)]
    for p,q in product(pvals,repeat=2):
        if p>q:continue
        x,A=hyp(p);y,B=hyp(q)
        a,b=A*A,B*B
        u,v=x*x,y*y
        for c in [F(1),F(21,20),F(11,10),F(6,5),F(13,10),F(3,2)]:
            if c*c*(c+2)**2*b*u>(1+2*c)**2*a*v:continue
            assert c<=v
            w=c*x/y
            g=min(a*b*c/(x*y*(1+c)**2),A*b*c/(y*(1+2*c)),a*B/(x*(c+2)))
            yield a,b,x,y,w,g

def diagnostics():
    ps=list(parameters())
    ncases=0
    for a,b,x,y,w,g in ps:
        alp,bet=g*w,g/w
        for h in range(1,51):
            assert bet**h*(x+h*w*y)**2<=a*b**h
            assert alp**h*(y+h*x/w)**2<=b*a**h
            ncases+=2
        for t,h in product(range(1,21),repeat=2):
            At=sum(a**i for i in range(1,t+1))
            Bh=sum(b**i for i in range(1,h+1))
            assert At*Bh>=(1+t*h)**2*alp**t*bet**h
            ncases+=1
    print('Exact tilted scalar and exception comparisons:',ncases)
    rng=Random(20261210)
    ncases=0
    for n in range(2,9):
        for trial in range(35):
            k=rng.randrange(1,n)
            cols=[rng.randrange(1,1<<k) for _ in range(n)]
            R=rank_table(cols)
            r=R[-1]
            if any(r>R[((1<<n)-1)^(1<<i)] for i in range(n)):continue
            B=tutte(R,F(1),F(1))
            for a,b,x,y,w,g in ps[::4]:
                L=tutte(R,a,F(0))*tutte(R,F(0),b)/B**2
                assert L>=(g*w)**r*(g/w)**(n-r)
                ncases+=1
    print('Exact binary matroid/tilt comparisons:',ncases)

def separation():
    a,b=F(2),F(49,20);u,v=a-1,b-1
    assert (a*b)**3>81*u*v
    l=150;m1,r1,m2,r2=36*l,25*l,30*l,19*l
    assert m1-r1==m2-r2
    for m,r in [(m1,r1),(m2,r2)]:
        s=min(r,m-r)
        # The connectivity union bound from the profile proof, with
        # floor(s/4) and floor(s^2/16) to keep all numbers rational.
        z=F(m,2**(s//4))
        assert 8*z/(1-z)+F(8*2**m,2**(s*s//16))<F(1,28)
    B=comb(m1,r1)*comb(m2,r2)
    L=F(10240,49)*2**(8*l)*49**(102*l)/(20**(66*l)*29**(36*l)*B**2)
    assert L<F(1,25)
    print('Connected balanced-rank counterexample on',2*(m1+m2)-2,'elements; normalized product <',float(L),'< 1/25')
    print('Self-dual inequality holds at these same parameters, by exact cubic comparison.')

if __name__=='__main__':
    diagnostics();separation()
