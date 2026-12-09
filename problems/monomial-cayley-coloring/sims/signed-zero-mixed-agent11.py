#!/usr/bin/env python3
"""Exact signed-coset / direct-zero mixed modulus certificates."""
from fractions import Fraction as Q
from math import gcd,lcm,prod
from itertools import combinations
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
import sys
spec=spec_from_file_location('primary11',Path(__file__).with_name('signed-primary-peeling-agent11.py'))
old=module_from_spec(spec);spec.loader.exec_module(old)
groups,wceil,val=old.groups,old.wceil,old.val
QUADS={}
def exact_quad(p,g,sf,h,signed):
    key=(p,g,sf,h,signed)
    if key not in QUADS:QUADS[key]=old.exact_quad(*key)
    return QUADS[key]
def e_sign(orders):
    if not orders:return 1
    vv={val(h,2) for h in orders}
    return 1 if len(vv)==1 and 0 not in vv else 2

def base_indices(h,others,prior):
    D=gcd(h,lcm(*others,*(H for q,H,hs in prior))*prod(q**val(h,q) for q,H,hs in prior))
    if any(q==2 for q,H,hs in prior):return D,None
    orders=list(others)+[hj for q,H,hs in prior for hj in hs]
    e=e_sign([h]);eo=e_sign(orders);ea=e_sign([h]+orders)
    assert (D*e*eo)%ea==0
    return D,D*e*eo//ea

def bound2(p,row,others,prior):
    g,sf,d,h=row;D,Ds=base_indices(h,others,prior);w=wceil(p**d)
    ans=min(Q(2*w*D,h)**2,Q(D+2*w,h))
    if D==1 and d==1 and h%2==0 and p<=200:ans=min(ans,exact_quad(p,g,sf,h,False)[0]**2)
    if Ds is not None:
        size=h*e_sign([h]);ans=min(ans,Q(2*w*Ds,size)**2,Q(Ds+2*w,size))
        if Ds==1 and d==1 and p<=200:ans=min(ans,exact_quad(p,g,sf,h,True)[0]**2)
    return ans

def zero_bound(p,row,others):
    g,sf,d,h=row;D,Ds=base_indices(h,others,[]);size=h*e_sign([h])
    direct=min(Q(2*p**(d-1)*D,h),Q(2*p**(d-1)*Ds,size))
    fourier=bound2(p,row,others,[]);beta=Q(p-3,3*(p-1))
    return direct<Q(1,3) or fourier<beta**2

def peel_zero(p,G):
    G=list(G);path=[]
    while G:
        i=next((i for i,row in enumerate(G) if zero_bound(p,row,[v[3] for j,v in enumerate(G) if i!=j])),None)
        if i is None:return None
        path.append(G[i][3]);G.pop(i)
    return path

def peel_spectral(p,G,prior):
    G=list(G);path=[]
    while G:
        b,i=min((bound2(p,row,[v[3] for j,v in enumerate(G) if j!=i],prior),i) for i,row in enumerate(G))
        if b>=Q(1,9):return None
        path.append((G[i][3],str(b)));G.pop(i)
    return path

PRIMES=[23,31,37,41,47,59,61,67,73,79,101,103,107,109,113,127,131,137,139,149,151,173,179,191,193,199,211,229,241,257,269,271,277,293,313,317,331,337,347,373,379,389,397,401,409,419,421,439,479,487,491,503,509,523,541,547,557,571,587,593,599,601,607,613,619,631,647,673,677,691,701,709,727,733,743,761,787,809,823,827,829,853,857,859,863,877,883,907,919,929,937,941,967,977,983,991,997]
BASE=[337,977,547,37,127,761,67,79,103,983,101,113,131,179,743,211,967,229,241,373,269,271,331,673,929,347,379,419,503,509,523,599,601,647,691,701,727,733,809,823,829,863,877,883,907,941,997]
ODD=[929,139,587,677,73,487,127,761,67,103,983,991,101,131,179,853,743,211,229,967,241,373,269,331,673,347,379,419,503,509,523,541,977,547,599,601,631,647,691,701,727,733,809,823,829,863,877,883,907,941,997]
PREFIX=[(2,1023,()),(3,59048,()),(5,406901,()),(7,282475248,())]
def row(p,G,H):return (p,H,tuple(v[3] for v in G))
def can_append(p,G,prior):
    if lcm(*(H for q,H,hs in prior))%p==0:return False
    return peel_spectral(p,G,prior) is not None

def verify(data,seq,prefix):
    prior=list(prefix)
    assert len(set(seq))==len(seq) and all(p in data for p in seq)
    for p in seq:
        G,H=data[p];assert can_append(p,G,prior),p
        prior.append(row(p,G,H))
    return len(prior)

def check_prime(p):
    G,H=groups(p);assert peel_zero(p,G) is not None,p
    assert peel_spectral(p,G,[]) is not None,p
    for g,sf,d,h in G:
        if d==1 and p<=200:
            exact_quad(p,g,sf,h,True)
            if h%2==0:exact_quad(p,g,sf,h,False)
    return p,G,H,{k:v for k,v in QUADS.items() if k[0]==p}

def main():
    from multiprocessing import Pool
    workers=int(sys.argv[1]) if len(sys.argv)>1 else 1
    if workers>1:
        with Pool(workers) as pool:out=pool.map(check_prime,PRIMES)
    else:out=list(map(check_prime,PRIMES))
    data={p:(G,H) for p,G,H,C in out}
    for p,G,H,C in out:QUADS.update(C)
    assert len(data)==97
    print('PASS pure odd primes:',len(data),flush=True)
    assert verify(data,BASE,PREFIX)==51
    assert verify(data,ODD,[])==51
    print('PASS mixed supports: 51, 51',flush=True)
    both=one=neither=0
    for p,q in combinations(PRIMES,2):
        G,H=data[p];J,K=data[q]
        n=can_append(q,J,[row(p,G,H)])+can_append(p,G,[row(q,J,K)])
        if n==2:both+=1
        elif n==1:one+=1
        else:neither+=1
    assert (both,one,neither)==(2236,1849,571),(both,one,neither)
    print('PASS pairs:',both+one,'of',both+one+neither,'; both, one, neither:',both,one,neither,flush=True)
if __name__=='__main__':main()
