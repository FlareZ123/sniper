"""Exact necessary arithmetic filters for centered strict-cover equality.
Run: python3 strict_equality_agent17.py [max_k].
No floating point. Large square-sum instances use a relaxation only.
"""
import math, functools, sys
from collections import Counter

K = int(sys.argv[1]) if len(sys.argv) > 1 else 10000
assert K >= 6
L = math.isqrt(2*K*K+1)+2
sieve = bytearray(b'\x01')*(L+1)
sieve[:2] = b'\0\0'
for p in range(2,math.isqrt(L)+1):
    if sieve[p]:
        sieve[p*p::p] = b'\0'*((L-p*p)//p+1)
primes = [p for p in range(L+1) if sieve[p]]

@functools.lru_cache(100000)
def fac(n):
    out=[]
    for p in primes:
        if p*p>n: break
        if n%p: continue
        e=0
        while n%p==0:
            n//=p
            e+=1
        out.append((p,e))
    if n>1: out.append((n,1))
    return tuple(out)

@functools.lru_cache(100000)
def order(a,p,e):
    modulus=p**e
    t=(p-1)*p**(e-1)
    for q,_ in fac(t):
        while t%q==0 and pow(a,t//q,modulus)==1:
            t//=q
    assert pow(a,t,modulus)==1
    return t

@functools.lru_cache(100000)
def h(p,e):
    t=order(3,p,e)
    return t if t%2==0 else 2*t

@functools.lru_cache(100000)
def squares(S,Q,t,cap):
    if S==0: return Q==0
    if t<=0 or Q<S or Q>S*S or Q%2!=S%2: return False
    if S>t*cap: return False
    q,r=divmod(S,t)
    lo=t*q*q+r*(2*q+1)
    q,r=divmod(S,cap)
    hi=q*cap*cap+r*r
    if Q<lo or Q>hi: return False
    if t==2:
        v=2*Q-S*S
        if v<0: return False
        a=math.isqrt(v)
        return a*a==v and (S+a)%2==0 and (S+a)//2<=cap and S>=a
    if S>25: return True  # deliberate relaxation: no false rejection
    if Q==S: return S<=t
    for a in range(min(cap,S,math.isqrt(Q)),max(1,(S+t-1)//t)-1,-1):
        if squares(S-a,Q-a*a,t-1,a): return True
    return False

def bound(m,d):
    if m%2:
        return min(m-1,d,1+math.isqrt(2*d-2))
    return min(m-1,d-1,1+math.isqrt(2*d-1))

def local_forces_rational(m,p):
    if p==5: return True
    hp=h(p,1)
    t=order(2,p,1)
    d=t//math.gcd(t,hp)
    return pow(2*m,d,p)!=1

def rational_profiles(m,n,p,e):
    D=4*m-7-4*(m%2)
    v=math.isqrt(D)
    if v*v!=D: return []
    roots=((1+v)//2,(1-v)//2)
    paths=[(m,)]
    for j in range(1,e+1):
        d=n//p**j
        out=[]
        for path in paths:
            for a in roots:
                u=path[-1]+(p-1)*a
                if u%p: continue
                f=u//p
                if 0<=f<=min(path[-1],bound(m,d)) and f%2==m%2:
                    out.append(path+(f,))
        paths=out
        if not paths: break
    return paths

def test(k,odd):
    n=2*k*k+1 if odd else 2*k*(k-1)+1
    m=2*k+odd
    if odd and k%3: return '3-primary'
    if not odd and (m%3==2 or m%3==1 and n%5): return 'mod3'
    F=fac(n)
    assert math.prod(p**e for p,e in F)==n
    if any(h(p,e)>m for p,e in F): return 'order'
    maxfs=[]
    minfs=[]
    for p,e in F:
        d=n//p
        hp=h(p,1)
        t=(p-1)//hp
        ff=[]
        for f in range(m%hp,bound(m,d)+1,hp):
            if f%2!=odd: continue
            S=(m-f)//hp
            R=m+2*d-2-odd+f-f*f
            if R%hp: continue
            if squares(S,R//hp,t,d): ff.append(f)
        if not ff: return 'quotient'
        rational=local_forces_rational(m,p)
        quadratic=(p-1)==2*hp
        D2=4*m-11-4*odd
        quadforce=quadratic and (D2%p!=0 or math.isqrt(D2//p)**2!=D2//p)
        if rational or quadforce:
            paths=rational_profiles(m,n,p,e if rational else 1)
            ff=sorted(set(path[1] for path in paths)&set(ff))
            if not ff: return 'local'
        maxfs.append(max(ff))
        minfs.append(min(ff))
    o=math.lcm(*(order(3,p,e) for p,e in F))
    hh=o if o%2==0 and pow(3,o//2,n)==n-1 else 2*o
    lo=max(0,m-sum(maxfs))
    hi=m-max(minfs)
    if (lo+hh-1)//hh>hi//hh: return 'unit-orbit'
    return 'survive'

for odd in (0,1):
    stats=Counter()
    survivors=[]
    for k in range(6 if not odd else 5,K+1):
        res=test(k,odd)
        stats[res]+=1
        if res=='survive': survivors.append(k)
    print('epsilon',odd,'stats',dict(stats),'survivors',len(survivors),'K',K)
    print(survivors)
