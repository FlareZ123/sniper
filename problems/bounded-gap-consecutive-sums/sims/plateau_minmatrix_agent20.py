"""Exact diagnostics for the multi-plateau bounded-gap construction.
The asymptotic proof uses a prime-factor lemma; this program searches small
windows for compact finite examples and directly replays every interval sum.
"""
from math import gcd, isqrt


def coprime_lift(a, k):
    g = gcd(a, k)
    if g == 1:
        return a % k, 0
    return next(z for z in range(1, k) if gcd(z, k) == 1 and (g*z-a) % k == 0), g-1


def largest_prime_factor(n):
    assert n >= 2
    p = 2
    last = 1
    while p*p <= n:
        if n % p == 0:
            last = p
            while n % p == 0:
                n //= p
        p += 1 if p == 2 else 2
    return max(last, n)


def inverse_minmatrix(v):
    if not v:
        return []
    v = [0] + list(v)
    return [2*v[i]-v[i-1]-v[i+1] for i in range(1, len(v)-1)] + [v[-1]-v[-2]]


def ceil_sqrt(n):
    r = isqrt(n)
    return r + (r*r < n)


def construction(a, k, lengths):
    z, hmax = coprime_lift(a, k)
    assert len(lengths) == hmax and min(lengths, default=0) >= 0
    c = (-z) % k
    s = (a-z) % k
    e0 = k*hmax+s
    b = a-e0
    es = [e0] if hmax else []
    groups = [0] if hmax else []
    for h in range(hmax, 0, -1):
        es += [k*h]*lengths[h-1] + [k*(h-1)+c]
        groups += [h]*(lengths[h-1]+1)
    assert (b-z) % k == 0
    assert all(0 <= x-y <= k-1 for x,y in zip(es, es[1:]+[0]))
    cs = [h*((b+c)//k+hmax) + sum(min(h,j)*lengths[j-1] for j in range(1,hmax+1)) for h in range(1,hmax+1)]
    E = sum(es)
    for u,(e,h) in enumerate(zip(es,groups)):
        assert (E+h*b) % k == 0
        if h:
            assert (h*b+ k*h*u+ k*h*(h-1)//2+E) == k*cs[h-1]
        E -= e
    assert E == 0
    return b, es, cs


def find(a,k):
    z,hmax = coprime_lift(a,k)
    b = a-k*hmax-(a-z)%k
    q = k+ceil_sqrt(4*b)
    if not hmax:
        return construction(a,k,[]),q
    for m in (1,2,4,8,16,32,64,128,256):
        _,_,base = construction(a,k,[4*m]*hmax)
        ds = []
        for n in base:
            d = next((d for d in range(1,m+1) if largest_prime_factor(n+d)>q),None)
            if d is None:
                break
            ds.append(d)
        if len(ds) != hmax:
            continue
        lengths = [4*m+d for d in inverse_minmatrix(ds)]
        b,es,cs = construction(a,k,lengths)
        assert cs == [n+d for n,d in zip(base,ds)]
        if len(es) >= q-2 or k*q*len(es) >= a:
            continue
        return (b,es,cs),q
    return None


def verify(a,k,record):
    (b,es,cs),q=record
    assert all(largest_prime_factor(n)>q for n in cs)
    xs=[b+k*i+(es[i] if i<len(es) else 0) for i in range(q-1)]
    assert xs[0]==a and all(1<=y-x<=k for x,y in zip(xs,xs[1:]))
    sums=set()
    for i in range(len(xs)):
        v=0
        for x in xs[i:]:
            v+=x
            assert v not in sums, (a,k,i,v)
            sums.add(v)
    return len(sums),len(es),xs[-1]


def main():
    identity_cases=0
    for k in range(2,13):
        for a in range(1000,1000+k):
            _,h=coprime_lift(a,k)
            ls=[1+(j*j+a)%7 for j in range(1,h+1)]
            construction(a,k,ls)
            identity_cases+=1
    checked=intervals=misses=0
    for k in range(2,9):
        for a in range(100_000,100_000+k):
            r=find(a,k)
            if r is None:
                misses+=1
                continue
            n,L,end=verify(a,k,r)
            checked+=1;intervals+=n
    print(f'identity_cases={identity_cases}; direct_prefixes={checked}; intervals={intervals}; conservative_finite_gate_misses={misses}')
    for a,k in [(100000,2),(100002,3),(100000,4),(100000,5),(100002,6),(100002,7),(100000,8)]:
        r=find(a,k)
        if r:
            n,L,end=verify(a,k,r)
            print(f'a={a} K={k} prefix_length={r[1]-1} correction_length={L} endpoint={end} intervals={n}')
        else:
            print(f'a={a} K={k}: small-window search did not meet conservative gate')

if __name__=='__main__':
    main()
