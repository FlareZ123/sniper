#!/usr/bin/env python3
"""Exact certificates for n=p^h*q^2, h>=3, p,q distinct primes.
The proof covers h>=21 analytically; only explicit finite pair loops remain.
"""
from collections import Counter
from math import isqrt
from pathlib import Path
# Companion script in same directory (repository name or development name).
import importlib.util
other=Path(__file__).with_name('omega4-agent17.py')
if not other.exists():other=Path(__file__).with_name('omega4.py')
spec=importlib.util.spec_from_file_location('omega4',other);om=importlib.util.module_from_spec(spec);spec.loader.exec_module(om)

def phi_power(p,v):return 1 if v==0 else (p-1)*p**(v-1)

def signed_rows(p,q,h):
    m=(h-1)//2;L=m+1
    S=p**h;P=p**(h-1);Q=q-1
    b_low=Q*(S-p**(h-L))
    yield 1,0,q*Q*P+b_low
    for u in range(L,h+1):
        b=Q*phi_power(p,h-u)
        yield b,1,q*Q*P+Q*(S-p**u)
    for j in range(m+1):
        a_prefix=q*Q*(P-p**j)
        c_prefix=S-p**(h-j);c=phi_power(p,h-j)
        F=a_prefix+c_prefix+b_low
        yield 1,0,F+c;yield -1,0,F
        for u in range(L,h-j):
            b=Q*phi_power(p,h-u)
            F=a_prefix+c_prefix+Q*(S-p**u)
            yield b,1,F+c;yield -b,1,F
    for j in range(L,h):
        c=phi_power(p,h-j)
        F=q*Q*(P-p**j)+q*(S-p**j)
        yield c,1,F

def conservative_mass_gate(p,q,h):
    s=h//2;L=h-s
    # B <= ((q-1)(1+2s)+1)p^s, D >= (q-1)(p+q-1)p^(h-1).
    return 3*((q-1)*(1+2*s)+1)<=(q-1)*(p+q-1)*p**(L-1)

def run():
    prime_bound=max(3*(h+2)+1 for h in range(3,7))
    # for n/ell^2<C, q<=sqrt(C/2^(h-2)) when q>p; both primes bounded.
    prime_bound=max(prime_bound,max(isqrt((12*(h+1)*(7*((h-1)//2+2)-1)**2-1)//2**(h-2)) for h in range(3,21)))
    P=om.primes_upto(prime_bound)
    stats=Counter();mx=Counter();by_h={}
    for h in range(3,21):
        K=7*((h-1)//2+2);C=12*(h+1)*(K-1)**2
        for p in P:
            # Bad mass only if h<=6, p+q-1<3(h+2); coarse failure p^h<C.
            if p**h>=C and (h>=7 or p>=3*(h+2)):continue
            for q in P:
                if p==q:continue
                if p**h*q*q>=C*min(p,q)**2 and conservative_mass_gate(p,q,h):continue
                n,N,E=om.graph_stats([(p,h),(q,2)])
                rows=list(signed_rows(p,q,h))
                D=max(r+d for c,r,d in rows if c>0)
                B=sum(abs(c) for c,r,d in rows if r==1 and d+1<D)
                # Verify the analytic degree and mass estimates as extra invariants.
                assert D>=(q-1)*(p+q-1)*p**(h-1)
                assert B<=((q-1)*(1+2*(h//2))+1)*p**(h//2)
                assert sum(c for c,r,d in rows if r==0 and c>0 and d<=D-2)<=(h-1)//2+2
                if 3*B>D:
                    count,dd=om.checked(rows,D,N);key='full'
                    assert dd==D
                elif (K-2)*(2*N+8*E)<=N*N and 4*E*((K-1)**2-1)<N*(N+1):
                    key='early';count=0
                else:
                    count,dd=om.checked(rows,K-1,N);key='exact'
                    assert dd==D
                stats[key]+=1;stats['indices']+=count;mx[key]=max(mx[key],n)
                by_h.setdefault(h,Counter())[key]+=1
    print('prime bound',prime_bound,'totals',dict(stats),'largest',dict(mx))
    print('by exponent', {h:dict(c) for h,c in by_h.items()})

if __name__=='__main__':run()
