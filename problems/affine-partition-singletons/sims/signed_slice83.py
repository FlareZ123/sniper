"""Exact signed GF(11) ridge profile certificate. Python 3 + NumPy."""
from collections import Counter
from itertools import combinations, product
from math import prod
import numpy as np

p=11
X=np.arange(p,dtype=np.int64)
POW=np.array([X**j % p for j in range(6)])

def signed_profiles():
    minima=[]
    mass11=Counter()
    negative22=Counter()
    for d in range(1,6):
        low=1000
        for start in range(0,(p-1)*p**(d-1),50000):
            n=np.arange(start,min(start+50000,(p-1)*p**(d-1)),dtype=np.int64)
            a=np.zeros((len(n),d+1),dtype=np.int64)
            a[:,d]=n//p**(d-1)+1
            for j in range(d-1):
                a[:,j]=(n//p**j)%p
            v=a@POW[:d+1]%p
            mass=v.sum(axis=1)
            low=min(low,int(mass.min()))
            if d<=2:
                assert not np.any((mass==33)&(v==10).any(axis=1))
            for i in np.flatnonzero(mass==11):
                z=list(map(int,v[i]))
                mass11[d,int(a[i,d]),tuple(sorted(z)),sum((x-1)**2 for x in z)]+=1
            for i in np.flatnonzero((mass==22)&(v==10).any(axis=1)):
                z=list(map(int,v[i]))
                assert z.count(10)==1
                z[z.index(10)]=-1
                negative22[d,int(a[i,d]),sum((x-1)**2 for x in z)]+=1
        minima.append(low)
    assert minima==[55,33,33,22,11]
    assert mass11==Counter({(5,a,tuple(sorted([0]*5+[1]+[2]*5)),10):1 for a in (1,10)})+Counter({(5,a,tuple(sorted([0]*5+[1]*5+[6])),30):1 for a in (5,6)})
    assert negative22==Counter({(5,3,24):5,(5,8,24):5})
    print('PASS signed profile classification',mass11,negative22)


def variance_obstruction():
    vmap={1:10,10:10,5:30,6:30,3:24,8:24}
    checked=0
    before_clean_constraint=0
    for T in combinations(range(p),6):
        W=[pow(prod((t-u)%p for u in T if t!=u)%p,-1,p) for t in T]
        V=sorted(set(tuple(vmap[w*a%p] for w in W) for a in range(1,p)
                     if all(w*a%p in vmap for w in W)))
        pre=False
        for n in product(range(13),repeat=len(V)):
            if sum(n)>12:
                continue
            checked+=1
            total=[sum(k*v[j] for k,v in zip(n,V)) for j in range(6)]
            if any(t not in (110,132) for t in total) or 132 not in total:
                continue
            # A clean slice cannot have a negative-only profile. For a dirty
            # slice the variance 132 forces at least one such profile mod 10.
            if not all((t==132)==any(k and v[j]==24 for k,v in zip(n,V))
                       for j,t in enumerate(total)):
                continue
            pre=True
            # Moment separator on each clean 11-point slice: exactly zero
            # or two 6-secant directions (type B, variance 30).
            assert any(t==110 and sum(k for k,v in zip(n,V) if v[j]==30) not in (0,2)
                       for j,t in enumerate(total)),(T,V,n,total)
        before_clean_constraint+=pre
    assert before_clean_constraint==77
    print('PASS all 462 coordinate sets;',checked,'count vectors;',before_clean_constraint,
          'coordinate sets survive variance alone, none survives clean moment separator')

if __name__=='__main__':
    signed_profiles()
    variance_obstruction()
