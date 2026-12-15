#!/usr/bin/env python3
"""Exact scalar/tree/orbit diagnostics for the weighted fragmentation transfer.
The probabilistic and analytic estimates are proved separately in the notes.
"""
from fractions import Fraction as F
from itertools import permutations, product
from math import comb
import random
from check_shared_smoothing44 import replay, split_vector, pick_open


def check_tree():
    rng = random.Random(2026121502)
    cases = 0
    for _ in range(24):
        levels = [[(F(0), F(1), ())]]
        for _ in range(5):
            children = []
            for lo, hi, path in levels[-1]:
                cuts = [lo]
                for v in split_vector(rng):
                    cuts.append(cuts[-1] + (hi-lo)*v)
                for j in range(3):
                    children.append((cuts[j], cuts[j+1], path+(j,)))
            levels.append(children)
        nodes = {p:(lo,hi) for level in levels for lo,hi,p in level}
        mass = lambda p: nodes[p][1]-nodes[p][0]
        # w(x)=1+x, with lower bound 1, upper bound 2, Lipschitz 1.
        weight = lambda p: mass(p)*(1+sum(nodes[p])/2)
        leaves = [p for _,_,p in levels[-1]]
        for p,(lo,hi) in nodes.items():
            if len(p)==5: continue
            for j in range(3):
                child = p+(j,)
                v = mass(child)/mass(p)
                assert abs(weight(child)-v*weight(p)) <= mass(p)**2*v
                cases += 1
        for power in (2,3,4):
            lhs = sum(mass(p)**power for p in nodes)
            rhs = sum(mass(p)*sum(mass(p[:j])**(power-1) for j in range(6)) for p in leaves)
            assert lhs==rhs
            cases += 1
        for a,b in ((F(5),F(2)),(F(17,3),F(3,5)),(F(1,7),F(2))):
            phi = lambda p: min(a*mass(p)**2,b*weight(p))
            lhs = sum(phi(p) for p in nodes)
            rhs = sum(weight(p)*sum(phi(p[:j])/weight(p[:j]) for j in range(6)) for p in leaves)
            assert lhs==rhs
            assert all(phi(p)/weight(p)<=min(a*mass(p),b) for p in nodes)
            cases += len(nodes)+1
    print('rational weighted tree identities and gates:',cases)


def check_poisson():
    cases=0
    for p in (2,3,4,7):
        rate=F(3,2*(p-1))
        moments=[F(1)]
        cumulant=lambda j: (1 if j==1 else 0)+rate/j
        for k in range(1,31):
            mult=lambda j: rate/(rate+j)
            fixed=sum(F(comb(k,j))*mult(j)*moments[j] for j in range(k))/(1-mult(k))
            bell=sum(F(comb(k-1,j-1))*cumulant(j)*moments[k-j] for j in range(1,k+1))
            assert fixed==bell
            moments.append(fixed)
            cases+=1
    print('size-biased path perpetuity / Poisson cumulants:',cases)


def check_convolution():
    cases=0
    for theta,bias in product((F(1,4),F(1,2),F(1),F(2),F(4)),(F(-1,5),F(0),F(3,2))):
        b=[F(1)];g=[F(1)];c=[F(1)]
        for n in range(1,81):
            b.append(b[-1]*(n-1+theta)/n)
            g.append(sum(bias/r*g[n-r] for r in range(1,n+1))/n)
            c.append(sum((theta+bias/r)*c[n-r] for r in range(1,n+1))/n)
            assert c[n]==sum(g[k]*b[n-k] for k in range(n+1))
            cases+=1
    print('exact convolution coefficient identities:',cases)


def check_excursions():
    rng=random.Random(2026121503)
    d=F(1,8);cases=0
    for _ in range(24):
        m=96
        points=tuple(F(i,2*m+1) for i in range(1,2*m+1))
        highs=tuple(sorted(rng.sample([x for x in points if x>d],m)))
        cmp=tuple(sorted(d+(1-d)*F(rng.randrange(1,2001),2002) for _ in range(m)))
        state=(points,highs,cmp)
        # All low inputs occupy distinct old gaps below d.
        low=[((points[i]+points[i+1])/2,split_vector(rng)) for i in rng.sample(list(range(1,18)),5)]
        for r in range(2,6):
            for flush in (r-1,r):
                lowr=low[:r]
                tmp,_,_=replay(state,tuple(lowr))
                high=[]
                for j in range(flush):
                    u=pick_open(rng,F(1,2),F(1),tmp[0]+tmp[2]);ev=(u,split_vector(rng));high.append(ev)
                    tmp,_,_=replay(tmp,(ev,))
                baseline=None
                for perm in permutations(lowr):
                    end,l,k=replay(state,perm+tuple(high))
                    if baseline is None:baseline=end
                    assert end==baseline and l==k and all(z==0 for z in l[r:])
                    cases+=1
        # Interleaved busy primitive low/high skeleton, ending at height 0 or 1.
        for r in (3,4,5):
            for flush in (r-1,r):
                h=r+flush
                for pattern in product((0,1),repeat=h):
                    if sum(pattern)!=r:continue
                    height=0;ok=True
                    for j,bit in enumerate(pattern):
                        height+=2*bit-1
                        if height<=0 and j<h-1:ok=False;break
                    if not ok or height!=r-flush:continue
                    high=[(F(3,4)+F(j+1,100),split_vector(rng)) for j in range(flush)]
                    baseline=None
                    for perm in (tuple(low[:r]),tuple(reversed(low[:r]))):
                        it=iter(perm);jt=iter(high)
                        events=tuple(next(it) if bit else next(jt) for bit in pattern)
                        end,l,k=replay(state,events)
                        if baseline is None:baseline=end
                        assert end==baseline and l==k and all(l[j]==0 for j,bit in enumerate(pattern) if not bit)
                        cases+=1
    print('common permutation-orbit and primitive-excursion replays:',cases)


if __name__=='__main__':
    check_tree();check_poisson();check_convolution();check_excursions()
    print('PASS: exact finite checks; asymptotic/probability arguments are separate')
