"""Exact certificates and direct evaluation of the uniform grid sixth-moment lift."""
from fractions import Fraction as F
from itertools import product
from math import prod
import random

TABLE = {
 (2,2,2,2,2,2):(8,[(9,1),(14,1),(19,1),(20,1),(34,1),(37,1),(56,1),(63,1)]),
 (2,2,2,2,3):(36,[(3,4),(5,4),(6,4),(9,4),(10,4),(12,4),(16,3),(17,1),(18,1),(20,1),(24,1),(31,5)]),
 (2,2,2,4):(8,[(1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(8,1),(15,1)]),
 (2,2,3,3):(36,[(1,6),(2,6),(3,4),(4,4),(5,2),(6,2),(8,5),(9,1),(10,1),(11,1),(15,4)]),
 (2,2,5):(20,[(0,3),(1,5),(2,5),(3,3),(4,2),(7,2)]),
 (2,3,4):(24,[(0,5),(1,7),(2,4),(3,2),(4,3),(5,1),(7,2)]),
 (3,3,3):(9,[(0,2),(1,2),(2,2),(4,2),(7,1)]),
}

def parts(n,m=1):
    if n==0: yield ()
    for x in range(m,n+1):
        for p in parts(n-x,x): yield (x,)+p

def test_table(ms,den,weights):
    t=len(ms); assert sum(w for _,w in weights)==den
    def mass(mask): return sum(w for s,w in weights if s&mask==mask)
    for i,m in enumerate(ms):
        assert mass(1<<i)*m==den
        for j in range(i): assert mass((1<<i)|(1<<j))*m*ms[j]==den
    assert 16*mass((1<<t)-1)>den
    for abc in product(range(t+1),repeat=3):
        def val(s,i):return 1 if i==t else (s>>i)&1
        def coeff(s):
            a,b,c=(val(s,i) for i in abc); return 15 if a==b==c else -1
        actual=F(sum(w*coeff(s) for s,w in weights),den)
        independent=F(0)
        for s in range(1<<t):
            p=prod(F(1 if s>>i&1 else m-1,m) for i,m in enumerate(ms))
            independent+=p*coeff(s)
        assert actual==independent

def evaluate(ms,den,weights,z):
    t=len(ms); N=prod(ms)
    vals=[sum(z[i][a] for i,a in enumerate(ix)) for ix in product(*(range(m) for m in ms))]
    q=F(sum(x**4 for x in vals),N); A=F(sum(x*x for x in vals),N)
    ev6=F(sum(x**6 for x in vals),N)
    total=F(0)
    for mask,w in weights:
        opts=[[(a,a) for a in range(m)] if mask>>i&1 else [(a,b) for a in range(m) for b in range(m) if a!=b] for i,m in enumerate(ms)]
        plus=minus=0
        for pairs in product(*opts):
            x=sum(z[i][a] for i,(a,b) in enumerate(pairs)); y=sum(z[i][b] for i,(a,b) in enumerate(pairs))
            plus+=(x+y)**6; minus+=(x-y)**6
        total+=F(w*(plus+minus),den*64*prod(map(len,opts)))
    assert 16*total-ev6==15*q*A

if __name__=='__main__':
    large={tuple(x+1 for x in p) for p in parts(6) if prod(x+1 for x in p)>16}
    assert large==set(TABLE)
    rng=random.Random(59); checks=0
    for ms,(den,ws) in TABLE.items():
        test_table(ms,den,ws)
        for _ in range(25):
            z=[[rng.randrange(-5,6) for _ in range(m)] for m in ms]
            evaluate(ms,den,ws,z); checks+=1
    print('PASS',len(TABLE),'couplings, all cubic collision moments,',checks,'exact direct evaluations')
