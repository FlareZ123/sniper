"""Exact regression of split-cone, primitive-disk and dyadic valuation identities."""
from collections import Counter
from math import gcd, isqrt

def divisors(n):
    ds = [d for d in range(1, isqrt(n) + 1) if n % d == 0]
    return sorted(ds + [n // d for d in ds if d*d != n])

def B(m):
    N = 1 << (m + 2)
    return sum(a*a < N-t*t and (a-t)%4 == 2
               for t in range(1, isqrt(N-1)+1, 2)
               for a in divisors(N-t*t))

def direct_defect(h):
    N = 1 << (h+2)
    C, L = Counter(), Counter()
    for P in range(3, N, 4):
        Q = N-P
        for p in divisors(P):
            q = P//p
            if p >= q:
                continue
            for r in divisors(Q):
                s = Q//r
                if p*s > q*r:
                    assert r < s
                    C[p+r] += 1
                if r == s and P > Q:
                    L[p+r] += 1
    return C, L

def disk(h):
    M = 1 << (h+1)
    ans = 0
    for p in range(1, isqrt(2*M-1)+1, 2):
        for r in range(1, isqrt(2*M-1-p*p)+1, 2):
            if gcd(p,r) != 1:
                continue
            K = (p*p+r*r)//2
            residue = M*p*pow(r,-1,K)%K if K > 1 else 0
            d0 = residue + K*((p*r-residue)%4)
            assert d0 > 0 and d0%4 == p*r%4
            upper = ((M-K)*p-1)//r
            ans += max(0, 1+(upper-d0)//(4*K))
    return ans

def slice_formula(c,A):
    D = c//2-1
    diag = (isqrt(D*A-1)+1)//2
    tails = sum((D*A+k)//(2*k) for k in range(1,(D+1)//2,2) if 2*k<D)
    lower = sum(l*(A*A+b*b)<c*A*b for l in range(1,c//2,2)
                for b in range(1,A,2))
    sq = sum(p<2*A for p in divisors(D))
    return (diag+tails+lower)%2, sq

def v2(n):
    assert n>0
    return (n & -n).bit_length()-1

def literal_layers(h):
    X = 1 << h
    pos, neg = Counter(), Counter()
    zero = 0
    for t in range(1,2*X,2):
        for r in divisors(2*X-t):
            s = (2*X-t)//r
            for u in divisors(2*X+t):
                v = (2*X+t)//u
                if r*u >= s*v or (r-v)%4 != 2:
                    continue
                a = (r+v)//4
                d = (s-u)//4
                assert (r+v)%4 == (s-u)%4 == 0
                if d == 0:
                    zero += 1
                    continue
                assert v2(a) == v2(abs(d)) < h
                (pos if d>0 else neg)[v2(a)] += 1
    return zero,pos,neg

def chart(h,i):
    H = 1 << (h-i)
    Q = 1 << (i+1)
    E = P = N = 0
    for t in range(1,H,2):
        for e in divisors(t):
            z = t//e
            for A in divisors(H-t):
                w = (H-t)//A
                if e*w < Q*(H-2*t):
                    P += 1
                elif 2*t < H:
                    E += 1
                if Q*A < e < 2*Q*A and (2*Q*A-e)*w < Q*(H-2*Q*A*z):
                    N += 1
    Ed = sum((1 << (i+2))*b*p < (H//2)**2-b*b
             for b in range(1,H//2,2) for p in divisors((H//2)**2-b*b))
    assert E == Ed and P%2 == E%2
    return P,N,E

def fixed_delta(delta,r):
    n = 1 << (2*r-2)
    return sum((n-b*b)%p == 0 for b in range(1,1<<delta,2)
               for p in range(1,((1<<delta)-1)//b+1,2))

def main():
    for h in range(1,11):
        C,L = direct_defect(h)
        b0,b1=B(h),B(2*h)
        assert (b0+b1-sum(C.values())-sum(L.values()))%2==0
        assert disk(h)==sum(C.values())
        zero,pos,neg=literal_layers(h)
        assert zero==1<<h and zero+sum(pos.values())+sum(neg.values())==b1
        for i in range(h):
            P,N,E=chart(h,i)
            assert (P,N)==(pos[i],neg[i])
            r=h-i
            delta=2*r-4-i
            if delta<=0:
                assert not N and P%2==0
            if delta>0 and r>=max(delta+2,(3*delta+3)//2):
                assert not N and E==fixed_delta(delta,r)
        for k in range(2,h+2):
            if (h-k+1)%2 or h-k+1<4:
                continue
            A=1<<((h-k+1)//2)
            c=1<<k
            z,l=slice_formula(c,A)
            assert z==C[2*A]%2 and l==L[2*A], (h,k,z,l,C[2*A],L[2*A])
        print(h,b0,b1,sum(C.values()),sum(L.values()),flush=True)
    for r in range(2,101):
        assert fixed_delta(1,r)==1
        assert fixed_delta(2,r)%2==1
        assert fixed_delta(3,r)%2==(1+int((r-1)%2==0)+int((r-1)%3==0))%2
    print('Exact split-cone, primitive disk, slice, valuation, and top-layer checks passed.')

if __name__=='__main__':
    main()
