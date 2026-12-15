"""Exact CRT inflation checks; no semigroup approximation or floating point."""
from fractions import Fraction as F
from random import Random
from math import gcd
from cyclic_metric import dijkstra

def inflate(m,residues,weights,n,axis=0):
    assert gcd(m,n)==1 and n>1
    p=list(range(len(residues)));p[0],p[axis]=p[axis],p[0]
    r=[residues[i] for i in p];a=[F(weights[i]) for i in p]
    s=r[0]+m*((1-r[0])*pow(m,-1,n)%n)
    rr=[s]+[n*x for x in r[1:]]
    aa=[a[0]/n]+a[1:]
    assert len(set(rr))==len(rr) and all(0<x<m*n for x in rr)
    return rr,aa,s

def main():
    rng=Random(990212);cases=points=0
    for m in range(3,43):
        for d in range(1,min(5,m-1)+1):
            for _ in range(8):
                r=rng.sample(range(1,m),d)
                if gcd(m,*r)!=1:continue
                a=[F(rng.randint(1,30),rng.randint(1,10)) for _ in r]
                i=rng.randrange(d);n=rng.choice([n for n in range(2,18) if gcd(n,m)==1]);h=a[i]
                w,_=dijkstra(m,r,a);rr,aa,s=inflate(m,r,a,n,i)
                v,_=dijkstra(m*n,rr,aa)
                for j in range(n):
                    for t in range(m):assert v[(j*s+n*t)%(m*n)]==w[t]+j*h/n
                mu=sum(w)/m;D=max(w);mu2=sum(v)/(m*n);D2=max(v)
                assert mu2==mu+F(n-1,2*n)*h and D2==D+F(n-1,n)*h
                assert (mu+h/2)/(D+h)==(mu2+h/(2*n))/(D2+h/n)
                cases+=1;points+=m*n
    print(f'{cases} exact CRT inflations; {points} individual distance identities; all passed')
if __name__=='__main__':main()
