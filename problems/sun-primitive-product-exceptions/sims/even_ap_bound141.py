"""Exact arithmetic reduction for the even-field three-label theorem.
No external factor tables, floating point or unproved primality tests.
"""
from math import isqrt, prod

LIMIT=1_000_000
is_prime=bytearray(b'\x01')*(LIMIT+1)
is_prime[:2]=b'\x00\x00'
for p in range(2,isqrt(LIMIT)+1):
    if is_prime[p]:
        is_prime[p*p::p]=b'\x00'*((LIMIT-p*p)//p+1)
primes=[p for p in range(2,LIMIT+1) if is_prime[p]]
odd_primes=primes[1:20]
P18=prod(odd_primes[:18]); F18=prod(p-1 for p in odd_primes[:18])
P19=prod(odd_primes); F19=prod(p-1 for p in odd_primes)
# theta sqrt(n) >= 8 W^2 for n>=2^88-1.
# For <=18 distinct primes, use theta >= F18/P18, W<=2^18.
assert F18**2*((1<<88)-1) >= 64*(1<<72)*P18**2
# For >=19 distinct primes, use monotone product (p-1)/(4 sqrt(p)).
assert F19**2 >= 64*(1<<76)*P19
assert all((p-1)**2>16*p for p in primes[20:40])

def phi_lower_W_upper(n):
    v=n; phi=n; r=0
    for p in primes:
        if p*p>v:
            if v>1:
                # All smaller possible prime factors have been tested.
                r+=1; phi=phi//v*(v-1)
            break
        if v%p==0:
            r+=1; phi=phi//p*(p-1)
            while v%p==0: v//=p
    else:
        # Every unknown factor is strictly larger than LIMIT, so the
        # number of unknown prime factors (with multiplicity) is bounded
        # by repeatedly dividing by LIMIT+1. Repeated conservative floors
        # yield a lower bound for phi even if some unknown factors repeat.
        z=v
        while z>=LIMIT+1:
            r+=1; phi=phi*LIMIT//(LIMIT+1); z//=LIMIT+1
    return phi,1<<r

residual=[]
for f in range(3,88):
    q=1<<f;n=q-1
    phi,W=phi_lower_W_upper(n)
    t=isqrt(q)+(isqrt(q)**2!=q)
    S=1+(W-1)*t
    # d^2 > W*lambda*(n+lambda), with d=phi(n)-1,
    # lambda<=phi(n)/n * S. After clearing denominators the test is
    # monotone in phi(n) and antitone in W, hence valid for bounds above.
    if not ((n*(phi-1))**2>W*S*(n*n*phi+S*phi**2)):
        residual.append(f)
assert residual==[3,4,6,8,10,12,16,20,24]
print('EVEN arithmetic residual exponents',residual)
