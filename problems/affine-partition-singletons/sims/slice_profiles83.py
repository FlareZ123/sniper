"""Exact GF(11) ridge profile obstruction; Python 3 + NumPy.
No solver or probabilistic step. All arrays are small signed integers.
"""
from collections import defaultdict
from itertools import combinations, product
from math import comb, prod
import numpy as np

p = 11
X = np.arange(p, dtype=np.int64)
POW = np.array([X**j % p for j in range(7)])

def value(a, x):
    return sum(c*x**j for j, c in enumerate(a)) % p

def variance(a, mean):
    return sum((value(a, x)-mean)**2 for x in range(p))

def translate(a, s):
    d = len(a)-1
    return tuple(sum(a[k]*comb(k,j)*s**(k-j) for k in range(j,d+1))%p
                 for j in range(d+1)) + (0,)*(6-d)

def enumerate_profiles():
    # Normalize degree-(d-1) coefficient to zero by unique translation.
    out = {0: [(1,0,0,0,0,0,0)]}
    minima = []
    for d in range(1,7):
        low = 1000
        small = []
        count = (p-1)*p**(d-1)
        for start in range(0,count,50000):
            n = np.arange(start,min(start+50000,count),dtype=np.int64)
            a = np.zeros((len(n),d+1),dtype=np.int64)
            a[:,d] = n//p**(d-1)+1
            for j in range(d-1):
                a[:,j] = (n//p**j)%p
            mass = (a @ POW[:d+1] % p).sum(axis=1)
            low = min(low,int(mass.min()))
            for i in np.flatnonzero(mass==p):
                small.append(tuple(map(int,a[i])))
        minima.append(low)
        out[d] = sorted({translate(a,s) for a in small for s in range(p)})
        print('degree',d,'normalized cases',count,'min mass',low,
              'normalized mass-11',len(small),flush=True)
    assert minima == [55,33,33,22,11,11]
    assert [len(out[d]) for d in range(1,7)] == [0,0,0,0,44,220]
    return out

def affine_orbits(r):
    unseen = set(combinations(range(p),r))
    while unseen:
        T = min(unseen)
        orbit = {tuple(sorted((a*t+b)%p for t in T))
                 for a in range(1,p) for b in range(p)}
        unseen -= orbit
        yield T,len(orbit)

def weights(T):
    return [pow(prod((t-u)%p for u in T if t!=u)%p,-1,p) for t in T]

def valid(T,aa):
    return all(sum(a[d]*t**j for a,t in zip(aa,T))%p==0
               for d in range(1,len(T)) for j in range(d))

def six_vectors(T,ex,P5):
    W = weights(T)
    out = set()
    count = 0
    for lam in range(1,p):
        top = [w*lam%p for w in W]
        if any(top[i] not in {1,5,6,10} for i in range(6) if i!=ex):
            continue
        for u,v in product(range(p),repeat=2):
            a4 = [w*(u+v*t)%p for w,t in zip(W,T)]
            if any((top[i],a4[i]) not in P5 for i in range(6) if i!=ex):
                continue
            aa = [None if i==ex else P5[top[i],a4[i]] for i in range(6)]
            # The j=0 constraints determine every nonconstant coefficient
            # of the unique mass-22 profile. Test all constant coefficients.
            z = [0]+[-sum(a[d] for a in aa if a is not None)%p for d in range(1,7)]
            if z[4]!=a4[ex] or z[5]!=top[ex]:
                continue
            for c in range(p):
                z[0]=c
                a=tuple(z)
                if sum(value(a,x) for x in range(p))!=22:
                    continue
                aa[ex]=a
                if valid(T,aa):
                    count+=1
                    out.add(tuple(variance(a,2 if i==ex else 1)
                                  for i,a in enumerate(aa)))
    return out,count

def interp(xs,ys,t):
    return sum(y*prod((t-u)%p for u in xs if u!=x)*
               pow(prod((x-u)%p for u in xs if u!=x)%p,-1,p)
               for x,y in zip(xs,ys))%p

def seven_vectors(T,P5,P6):
    W=weights(T)
    out=set()
    counts=[0,0]
    for lam in range(1,p):
        top=[w*lam%p for w in W]
        for u,v in product(range(p),repeat=2):
            a5=[w*(u+v*t)%p for w,t in zip(W,T)]
            opts=[P6[a,b] for a,b in zip(top,a5)]
            # Degree-4 vector is W times a quadratic, so its first three
            # values determine all seven. Enumerate all permitted triples.
            for first in product(*opts[:3]):
                z=[a[4]*pow(w,-1,p)%p for a,w in zip(first,W)]
                a4=[w*interp(T[:3],z,t)%p for w,t in zip(W,T)]
                rem=[[a for a in opts[i] if a[4]==a4[i]] for i in range(3,7)]
                for tail in product(*rem):
                    aa=first+tail
                    if valid(T,aa):
                        counts[0]+=1
                        out.add(tuple(variance(a,1) for a in aa))
    for u,v in product(range(p),repeat=2):
        if u==v==0:
            continue
        a5=[w*(u+v*t)%p for w,t in zip(W,T)]
        if any(a not in (0,1,5,6,10) for a in a5):
            continue
        for z0,z1,z2 in product(range(p),repeat=3):
            a4=[w*(z0+z1*t+z2*t*t)%p for w,t in zip(W,T)]
            if any((a,b) not in P5 for a,b in zip(a5,a4)):
                continue
            aa=tuple(P5[a,b] for a,b in zip(a5,a4))
            if valid(T,aa):
                counts[1]+=1
                out.add(tuple(variance(a,1) for a in aa))
    return out,counts

def impossible(vectors,target):
    V=sorted(vectors)
    return not any(sum(n)<=12 and all(sum(k*v[j] for k,v in zip(n,V))==t
                    for j,t in enumerate(target))
                   for n in product(range(13),repeat=len(V)))

def main():
    P=enumerate_profiles()
    P5={(a[5],a[4]):a for a in P[5]+P[0]}
    assert len(P5)==45
    P6=defaultdict(list)
    for a in P[6]:
        P6[a[6],a[5]].append(a)
    s6=s7=0
    for T,o in affine_orbits(6):
        s6+=o
        for ex in range(6):
            V,c=six_vectors(T,ex,P5)
            target=tuple(198 if i==ex else 110 for i in range(6))
            assert impossible(V,target),(T,ex,V)
            print('r6',T,'orbit',o,'double',ex,'families',c,'V',sorted(V))
    for T,o in affine_orbits(7):
        s7+=o
        V,c=seven_vectors(T,P5,P6)
        assert impossible(V,(110,)*7),(T,V)
        print('r7',T,'orbit',o,'families',c,'V',sorted(V))
    assert (s6,s7)==(462,330)
    print('PASS: all six- and seven-slice profiles violate planar pair variance')

if __name__=='__main__':
    main()
