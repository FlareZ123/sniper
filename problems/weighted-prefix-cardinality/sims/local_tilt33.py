"""Exact rank-offset inventory and literal lane-separation diagnostics.
Profiles are capacity-conditioned; analytic uniform feasibility is separate.
"""
from fractions import Fraction as Q
from math import comb,isqrt
from random import Random
from itertools import product
from critical_slope33 import mass,expand,greedy,subtract,primitive
from return_pair33 import ud


def shifted_mass(c,a0):return mass(c)<<a0


def theta_mass(c,j,a0,r,s):
    return Q(sum(v*r**(a+a0)*s**(j-a-a0) for a,v in enumerate(c)),(r+s)**j)


def one_lane(r,s,prefix,K,rng):
    d=r+s;h=len(prefix);a0=prefix.count('a');J=max(h+4,K//3);T=max(2,K//8)
    stock=[comb(J-h-1,a) for a in range(J-h)]
    untrim=stock[:];removed=[0]*len(stock);g=primitive(r,s,K)
    head=band=cells=0
    for j in range(J,K):
        pre=expand(stock);untrim=expand(untrim);removed=expand(removed)
        assert pre==subtract(untrim,removed)
        leaves=[0]*len(pre)
        if j%d==0:
            A=r*(j//d)
            if j<=K-T:
                u=max(1,min(isqrt(j),(K-j)//5));lo,hi=A-2*u,A-u
            else:
                u=0;lo,hi=A,min(a0+j-h-1,A+3*d//(r-2*s))
            if a0+1<=lo<=hi<=a0+j-h-1:
                E=[v-1 if lo<=a0+i<=hi else 0 for i,v in enumerate(pre)]
                assert all(E[i]>0 for i in range(lo-a0,hi-a0+1))
                nmax=min(g[j//d],shifted_mass(E,a0)>>A)
                n=rng.randrange(nmax+1) if nmax else 0
                leaves=greedy(E,n<<(A-a0))
                assert shifted_mass(leaves,a0)==n<<A
                f=Q(n*r**A*s**(j-A),d**j)
                assert theta_mass(leaves,j,a0,r,s)<=f*Q(r,2*s)**(hi-A)
                if n:
                    assert sum(leaves)<=n*(1<<(2*u))
                    if u:head+=1
                    else:band+=1
        stock=subtract(pre,leaves);assert all(stock)
        removed=[x+y for x,y in zip(removed,leaves)]
        assert stock==subtract(untrim,removed)
        assert theta_mass(stock,j,a0,r,s)+theta_mass(removed,j,a0,r,s)==theta_mass(untrim,j,a0,r,s)
        cells+=len(stock)
    return head,band,cells


def literal_lanes(rng):
    ncases=checks=markers=0
    for _ in range(250):
        h=rng.randrange(2,5);z=''.join(rng.choice('ab') for _ in range(h))
        tags=[''.join(t) for t in product('ab',repeat=2)];rng.shuffle(tags)
        allwords=[]
        for tag in tags[:3]:
            v=z+tag;ell=h+2+rng.randrange(1,5)
            pool=[v+''.join(s) for s in product('ab',repeat=ell-len(v))]
            rng.shuffle(pool);chosen=pool[:rng.randrange(len(pool)+1)]
            allwords+=chosen
        assert ud(allwords)
        for i,x in enumerate(allwords):
            for y in allwords[i+1:]:
                assert not x.startswith(y) and not y.startswith(x);checks+=1
        v=z+tags[3];d=v.count('b');N=len(v)+max(10,2**(d+1)-2)
        mark=[v+'a'*(N-len(v))]
        for k in range(2**(d+1)-2):mark.append(v+'a'*k+'b'+'a'*(N-len(v)-k-1))
        assert len(set(mark))==len(mark)
        assert sum(2**w.count('a') for w in mark)==2**N
        assert all(not x.startswith(y) and not y.startswith(x) for x in mark for y in allwords)
        markers+=1;ncases+=1
    return ncases,checks,markers


def run():
    rng=Random(3304208);head=band=cells=0
    for r,s in [(7,3),(8,3),(9,4),(13,6),(15,7),(17,8),(3,1)]:
        for _ in range(24):
            prefix=''.join(rng.choice('ab') for _ in range(rng.randrange(2,11)))
            h,b,c=one_lane(r,s,prefix,rng.randrange(75,170),rng);head+=h;band+=b;cells+=c
    print('localized nonzero head and danger selections; convolution cells:',head,band,cells)
    print('literal lane assemblies, incomparable pairs, marker profiles:',literal_lanes(rng))

if __name__=='__main__':run()
