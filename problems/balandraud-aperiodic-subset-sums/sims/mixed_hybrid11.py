#!/usr/bin/env python3
"""Exact scalar certificate for mixed exponent 2p, 1024 <= p < 65536.
No floating point. The mathematical derivation is in mixed-hybrid-agent11.md.
"""
from math import isqrt
from collections import Counter

LOW, HIGH = 1024, 65536
SCALE = 10**6

def primes_below(n):
    sieve = bytearray(b'\x01')*n
    sieve[:2] = b'\x00\x00'
    for i in range(2, isqrt(n-1)+1):
        if sieve[i]:
            sieve[i*i:n:i] = b'\x00'*(((n-1-i*i)//i)+1)
    return [i for i in range(LOW,n) if sieve[i]]

def ceil_sqrt(n):
    r=isqrt(n)
    return r + (r*r<n)

def ceildiv(a,b):
    return (a+b-1)//b

def bound_m(p,N,d,M):
    # log M < (7/10) * ceil(log_2 M).  Here M is not a power of 2.
    lognum=7*M.bit_length()
    lo=ceil_sqrt(4*(N-1)*p**d)-1
    hi=min(isqrt(4*M-1), (p*p*lognum)//10)
    if lo>hi:
        return None, 'energy'
    # packing: m(m-5-5 p^(d-1))^2 <= 225 p^(2d) log M when positive.
    A=5+5*p**(d-1)
    rhs=225*p**(2*d)*lognum
    def allowed(m):
        return m<=A or 10*m*(m-A)**2<=rhs
    if not allowed(lo):
        return None, 'packing'
    if not allowed(hi):
        a,b=lo,hi
        while a<b:
            mid=(a+b+1)//2
            if allowed(mid): a=mid
            else: b=mid-1
        hi=a
    return (lo,hi,lognum), 'surviving'

def direct(p,N,d,u,lo,hi,lognum):
    nlo,nhi=lo-u,hi-u
    assert nlo>0
    # sqrt(log M/nlo) < r/SCALE. Integer isqrt of floor suffices.
    r=isqrt((lognum*SCALE*SCALE)//(10*nlo))+1
    # C >= (16/25)nlo^2 / (N(1+(9/8)p*r/SCALE)).
    Cnum=128*SCALE*nlo*nlo
    Cden=25*N*(8*SCALE+9*p*r)
    # W >= (C - nhi)/(4 D), D=(p^(d-1)-1)/(p-1).
    D=(p**(d-1)-1)//(p-1)
    Wnum=Cnum-nhi*Cden
    Wden=4*D*Cden
    if Wnum < (p-1)*Wden:
        return False,'weight'
    L=ceil_sqrt(4*(p-1))-1
    # Any restricted growth p-1 can be selected in at most 2(p-1) points,
    # or descending-efficiency selection costs < (p-1)*nhi/W + L.
    B=min(2*(p-1),ceildiv((p-1)*nhi*Wden,Wnum)+L)
    return 3*B<=2*lo, 'budget' if 3*B>2*lo else 'direct'

def check():
    counts=Counter(); fails=[]; by_d=Counter(); splitmax=0
    for p in primes_below(HIGH):
        counts['primes']+=1
        for d in range(2,6):
            u=1
            while (1<<u)*p**d<p**6:
                N=1<<u;M=N*p**d; counts['group_rows']+=1
                bounds,reason=bound_m(p,N,d,M)
                if bounds is None:
                    counts['discard_'+reason]+=1;u+=1;continue
                lo,hi,L=bounds;counts['surviving']+=1;by_d[d]+=1
                ok,reason=direct(p,N,d,u,lo,hi,L)
                if ok:counts['whole_interval']+=1;u+=1;continue
                # deterministic interval bisection; leaves certify EVERY m.
                todo=[(lo,hi)];leaves=0
                while todo:
                    a,b=todo.pop()
                    ok,reason=direct(p,N,d,u,a,b,L)
                    if ok:leaves+=1;continue
                    if a==b:
                        fails.append((p,u,d,a,reason))
                        print('FAIL',fails[-1],flush=True)
                        return counts,by_d,fails
                    c=(a+b)//2;todo.extend(((a,c),(c+1,b)))
                counts['split_rows']+=1;counts['split_leaves']+=leaves
                splitmax=max(splitmax,leaves)
                u+=1
    print(dict(counts), 'by_d',dict(by_d),'max_split_leaves',splitmax,flush=True)
    return counts,by_d,fails

if __name__=='__main__':
    counts,by_d,fails=check()
    assert not fails
    assert counts['primes']>6000
    assert counts['group_rows']==counts['discard_energy']+counts['discard_packing']+counts['surviving']
    assert counts['surviving']==counts['whole_interval']+counts['split_rows']
    print('PASS exact hybrid scalar certificate')
