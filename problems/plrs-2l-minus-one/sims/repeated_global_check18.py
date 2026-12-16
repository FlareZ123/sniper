"""Exact diagnostics for the CRT Fourier support and finite-difference budgets."""
from math import lcm, gcd, comb
from random import Random
from fractions import Fraction

def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]

def check_support():
    rng=Random(1802)
    tests=0
    for P in [60,120,360,420,840,2520]:
        ds=divisors(P)
        for m in ds:
            # Sharpness: the indicator of one residue mod m has exactly P/m hits.
            assert sum(i%m==0 for i in range(P))*m==P
            tests+=1
        for _ in range(80):
            mods=rng.sample(ds, rng.randint(1,min(10,len(ds))))
            M=max(mods)
            tables=[[rng.randrange(-3,4) for _ in range(m)] for m in mods]
            f=[sum(a[r%m] for a,m in zip(tables,mods)) for r in range(P)]
            count=sum(x!=0 for x in f)
            if count:
                assert count*M>=P,(P,mods,count)
                tests+=1
    return tests

def check_budget():
    rng=Random(1803)
    eps=Fraction(1,16)
    tests=0
    for P in [6,12,30,60,120]:
        for M in divisors(P):
            for s in range(1,12):
                # Leading nonzero residues from a period-M indicator.
                support=list(range(0,P,M))
                values=[]
                for _ in range(s+2):
                    v=[rng.randrange(100) for _ in range(P)]
                    total=sum(v)
                    values.append([Fraction(P*x,total)-eps for x in v])
                score=[values[0][r]+eps+sum(Fraction(comb(s,j),2**s)*(values[j+1][r]+eps) for j in range(s+1)) for r in support]
                r=support[min(range(len(support)),key=score.__getitem__)]
                assert min(score)<=2*M
                bound=4*M+4
                assert values[0][r]<bound
                shifted=[values[j+1][r]+eps for j in range(s+1)]
                assert sum(comb(s,j)*abs(shifted[j]) for j in range(s+1))<=2**s*bound
                tests+=1
    return tests

if __name__=='__main__':
    print('CRT support tests:',check_support())
    print('sample budget tests:',check_budget())
