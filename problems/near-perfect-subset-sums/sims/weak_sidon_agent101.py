#!/usr/bin/env python3
"""Exact weak-Sidon difference packing screen for the gradient-lattice theorem.
Imports the prior reproducible coordinate/profile utilities; no external libs.
"""
from collections import Counter
from math import comb
from functools import lru_cache
import argparse
from gradient_lattice_agent101 import primes,logarithms,component,torsion_cap,packing_bounds,factorial_val

def centre_cap(q,lam):
    if q<3 or lam==2:return 0
    if q==3 and lam%3:return 1
    return q

@lru_cache(None)
def binary_ball(q,t,J):
    rad=min(J//2,t*(q//2)); a=[comb(q,2*h) for h in range(min(q//2,rad)+1)]; b=[1]
    for _ in range(t):
        c=[0]*min(len(a)+len(b)-1,rad+1)
        for i,u in enumerate(b):
            for j,v in enumerate(a[:len(c)-i]):c[i+j]+=u*v
        b=c
    return sum(b)

def griesmer(k,d):
    ans=0
    for _ in range(k):
        ans+=d;d=(d+1)//2
    return ans

@lru_cache(None)
def binary_tests(q,t,J,cap):
    assert cap>0 and cap&(cap-1)==0
    v=cap.bit_length()-1;tests=[]
    if binary_ball(q,t,J)>cap:tests.append('binary-even-ball')
    n=t*q
    # Ordinary binary Hamming bound for the kernel in the ambient cube.
    if sum(comb(n,j) for j in range(min(J,n)+1))>cap*2**t:tests.append('binary-hamming')
    # Use any number of full components as a shorter binary linear code.
    if any((k:=u*(q-1)-v)>0 and griesmer(k,2*J+2)>u*q for u in range(1,t+1)):
        tests.append('binary-griesmer')
    # Linear even-weight subspace on at most 2*j_i+1 slots per component.
    if q%2:dim=2*min(J,t*(q//2))
    else:
        z=t*(q//2-1);dim=2*min(J,z)+min(max(J-z,0),t)
    if 2**dim>cap:tests.append('binary-even-subspace')
    return tuple(tests)

def sidon_violations(q,t,J,lam,cap,cap2):
    if J<2:return ()
    if lam==1:return ('trivial',)
    tests=[]
    # At most 2 AP edge-pair repetitions per centre, plus at most one
    # extra directed representation of each nonzero order-two difference.
    if t*(q*(q-1)-2*centre_cap(q,lam))+2>cap+cap2:tests.append('ordered-differences')
    if lam==2:
        if 1+t*comb(q,2)>cap:tests.append('exponent-two')
        tests.extend(binary_tests(q,t,J,cap))
    if lam==3 and 1+t*(q*(q-1)-4*(q//3))>cap:tests.append('exponent-three')
    return tuple(tests)

def screen(pmax,cmax):
    total=eligible=prev=new=0;by=Counter();examples=[]
    for p in primes(pmax):
      if p<11:continue
      logs=logarithms(p)
      for s in range(3,p):
        d,t,g=component(p,s,logs);q=d//g
        if q<2:continue
        for c in range(1,cmax+1):
          m=c*p+2
          for B in range(c):
            r=B*p+s
            if 2*r>m:continue
            total+=1;J=r//(2*c*g)
            if J<1:continue
            eligible+=1;lam=comb(c-1,B);cap=torsion_cap(m,r,p,lam)
            cap2=2**(factorial_val(m,2)-factorial_val(r,2)-factorial_val(m-r,2)) if lam%2==0 else 1
            prior=packing_bounds(q,t,J)[1];old=prior>cap
            tests=sidon_violations(q,t,J,lam,cap,cap2)
            prev+=old;new+=old or bool(tests)
            if not old and tests:
              by.update(tests)
              if len(examples)<20:examples.append((p,c,r,d,t,g,q,J,lam,cap,cap2,prior,tests))
    print('profiles',total,'eligible',eligible,'prior excluded',prev,'new excluded',new,'strict additional',new-prev)
    print('strict extra breakdown (overlap allowed):',sorted(by.items()))
    print('(p,c,r,d,t,g,q,J,lambda,cap,cap2,prior,tests)')
    for x in examples:print(x)

# Exact weak-Sidon diagnostic in cyclic groups, with any one or two components.
# Full exhaustive for each N<=maxn; cross-component condition is disjoint D.
from itertools import combinations, product

def diffs(S,N):return {(x-y)%N for x in S for y in S if x!=y}
def weak(S,N):
    sums=[(x+y)%N for x,y in combinations(S,2)]
    return len(sums)==len(set(sums))
def diagnostic(maxn):
    sets=pairs=0
    for N in range(2,maxn+1):
        families=[];cap2=2 if N%2==0 else 1
        # All translated sets contain 0 (translation preserves every condition).
        for q in range(2,N+1):
            if comb(q,2)>N:break
            fs=[]
            for T in combinations(range(1,N),q-1):
                S=(0,)+T
                if not weak(S,N):continue
                D=diffs(S,N);sets+=1
                assert not sidon_violations(q,1,2,N,N,cap2),(N,S,D)
                fs.append(D)
            for i,D in enumerate(fs):
                for E in fs[:i+1]:
                    if D.isdisjoint(E):
                        assert not sidon_violations(q,2,2,N,N,cap2)
                        pairs+=1
    print('PASS cyclic diagnostic:',sets,'weak Sidon sets,',pairs,'disjoint pairs through N=',maxn)

def binary_diagnostic():
    maps=valid=0
    for q in range(2,7):
      for t in range(1,4):
        n=t*(q-1)
        if n>5:continue
        weights=[0]*(1<<n); active=(1<<(q-1))-1
        for x in range(1,1<<n):
            c=[((x>>(i*(q-1)))&active).bit_count() for i in range(t)]
            weights[x]=sum(a+(a&1) for a in c)
        for v in range(1,4):
          for cols in product(range(1<<v),repeat=n):
            maps+=1;dist=2*t*(q//2)+2;values=[0]*(1<<n)
            for x in range(1,1<<n):
                b=x&-x;values[x]=values[x^b]^cols[b.bit_length()-1]
                if values[x]==0:dist=min(dist,weights[x])
            J=dist//2-1
            if J>=2:
                valid+=1
                assert not sidon_violations(q,t,J,2,1<<v,1<<v),(q,t,v,cols,J)
    print('PASS binary diagnostic:',maps,'maps,',valid,'with J>=2')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--pmax',type=int,default=499);p.add_argument('--cmax',type=int,default=12);p.add_argument('--maxn',type=int,default=18);a=p.parse_args();diagnostic(a.maxn);binary_diagnostic();screen(a.pmax,a.cmax)
