"""Exact digit-capacity checks for the C73 central (78,39) marginal."""
from math import comb, isqrt

P, M, R = 73, 78, 39
T = comb(M, R)//P
assert P*T == comb(M,R)

def prime(q):
    return q >= 2 and all(q%d for d in range(2,isqrt(q)+1))

def digit_profiles(powers, n):
    if len(powers) == 1:
        yield (n,)
    else:
        for b in range(n//powers[-1]+1):
            for a in digit_profiles(powers[:-1],n-b*powers[-1]):
                yield a+(b,)

def count(powers, ds):
    a=[1]+[0]*R
    for w,d in zip(powers,ds):
        for _ in range(d):
            for k in range(R,w-1,-1):
                a[k]+=a[k-w]
    return a[R]

for q in range(2,M+1):
    if not prime(q) or not T%q:
        continue
    powers=[1]
    while powers[-1]*q<=M:
        powers.append(powers[-1]*q)
    bad=[(ds,count(powers,ds)) for ds in digit_profiles(powers,M)
         if count(powers,ds)<P*(T%q)]
    print(q,T%q,bad)
    if q==37:
        assert bad==[((41,1),1640),((4,2),12)]
    if q==19:
        assert bad==[((21,3),126),((2,4),12)]

# If there are four high base-17 digits, there are ten low ones.
# The unique (k_low,k_high)=(5,2) layer factors. Prove the
# 2-subset high factor is nonzero at every primitive 73rd root.
q=17
f=[1,2,-2,-6,8,6,5,-1,5,-5,7,5,7,5,7,-5,5,-1,5,6,8,-6,-2,2,1]
d=len(f)-1
one=(1,)+(0,)*(d-1)
def shift(a):
    c=a[-1]
    return tuple(((a[i-1] if i else 0)-c*f[i])%q for i in range(d))
pw=[one]
for _ in range(P):
    pw.append(shift(pw[-1]))
assert pw[P]==one and sum(f)%q
assert next(k for k in range(1,P) if pow(q,k,P)==1)==d
v=[tuple((a+b)%q for a,b in zip(pw[u],pw[-u%P])) for u in range(37)]
S=set(v)
assert len(S)==37
for i in range(37):
    for j in range(i,37):
        assert tuple((-a-b)%q for a,b in zip(v[i],v[j])) not in S
# The low factor would therefore be uniform mod 17.
u=comb(10,5)*pow(P,-1,q)%q
assert u==13 and comb(10,5)<P*u
print("base-17 four-high-digit case excluded: 703 pairs, no zero triple")
