#!/usr/bin/env python3
"""Exact finite certificate for the even-shift binomial-normalized LC theorem.

Analytic reductions, including the convolution-minor bound and all unbounded
parameter coverage, are in ../im-results/even-shift-ulc-agent21.md.
No float arithmetic, third-party libraries, or empirical cutoff assumptions.
"""
from math import comb

def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def pre(t, c, k):
    return t*(t+1)*C(k+t-1, t) >= c*(k+t)*(k+1)*(t+2)**2

def near(t, c, k):
    a = t*(c-1)//2
    return t*(t+1)*C(a+t, t) >= c*(k+t)*(k+1)*(t+2)**2

def boundary(t, c, k):
    d, E, N = c+1, t*c, t*(c+1)
    if (N+1)*(k+1)**d > (k+1+t)**d:
        return False
    q, p = (k+t)**d, (N+1)*k**d
    v, w = k*(k+t+1), k*(E-k)
    return (q-p)**2*(v+d*t)*w >= q*q*v*(w+E+1)

def h_prefix(t, d, K):
    # Literal generating function coefficients, independent of the recurrence.
    p = [C(C(j+t, t), d) for j in range(K+1)]
    b = [(-1)**j*C(t*d+1, j) for j in range(K+1)]
    return [sum(b[j]*p[k-j] for j in range(k+1)) for k in range(K+1)]

def ulc(h, E, k):
    return h[k]**2*k*(E-k) >= h[k-1]*h[k+1]*(k+1)*(E-k+1)

def residual(t, c):
    a, b = t*(c-1)//2, t*c//2
    candidates = []
    # Monotonicity of F(t,k), and F(t,k)>=5k^2/216 for k>=224.
    for k in range(2, min(223, a+1, b)+1):
        if pre(t, c, k):
            break
        candidates.append(k)
    # The worst near-center bound is at b.
    if not near(t, c, b):
        candidates.extend(k for k in range(a+2, b+1) if not near(t, c, k))
    return [k for k in candidates if C(k-1+t,t)>=c+1 and not boundary(t,c,k)]

def check_high_t():
    # The analytic monotonicities in t and c reduce t>=20, c<1024
    # to these six intervals and eleven exceptional near-center constants.
    bounds = [(2,2,3),(3,12,4),(13,61,5),(62,253,6),
              (254,924,7),(925,1023,8)]
    assert [c for lo,hi,K in bounds for c in range(lo,hi+1)] == list(range(2,1024))
    n = 0
    for lo,hi,K in bounds:
        assert pre(20, hi, K)
        assert K-1 <= 10*(lo-1)
        for k in range(2,K):
            assert boundary(20,lo,k)
            n += 1
    for c in range(2,13):
        assert near(20,c,10*c)
    # Independent exhaustive confirmation of every integer c in the range.
    for c in range(2,1024):
        K = next(k for k in range(3,9) if pre(20,c,k))
        assert K-1 <= 10*(c-1)
        assert near(20,c,10*c)
        assert all(boundary(20,c,k) for k in range(2,K))
    print("high-t intervals:", len(bounds), "boundary constants:", n,
          "near-center constants: 11; exhaustive c=2..1023 also PASS")

def check_low_t():
    assert 5*224**2 >= 216*1023
    total=0
    all_res={}
    for t in range(4,20,2):
        r={}
        for c in range(2,1024):
            ks=residual(t,c)
            if not ks:
                continue
            h=h_prefix(t,c+1,max(ks)+1)
            assert all(x>=0 for x in h)
            for k in ks:
                assert ulc(h,t*c,k), (t,c,k)
            r[c]=ks
        all_res[t]=r
        cnt=sum(map(len,r.values()))
        total += cnt
        print("t",t,"residual c-count",len(r),"max c",max(r,default=0),
              "inequalities",cnt)
    assert total==4198
    print("literal exact residual inequalities:",total)
    return all_res

def check_recurrence(all_res):
    # Independent full-vector recurrence for every d up to the largest
    # residual d for that t. Not used to bound any unbounded parameter range.
    total = 0
    for t,r in all_res.items():
        H=[1]
        local=0
        for c in range(1,max(r,default=0)+1):
            d,E=c+1,t*c
            h=[0]*(E+1)
            for i,x in enumerate(H):
                if not x: continue
                for j in range(t+1):
                    ker=C(i+t,t-j)*C(E-i,j)-c*(-1)**j*C(t,j)
                    assert ker>=0
                    h[i+j]+=x*ker
            assert all(x%d==0 for x in h)
            H=[x//d for x in h]
            assert H==H[::-1] and min(H)>=0
            for k in range(1,E):
                assert ulc(H,E,k), ("recurrence",t,c,k)
                local += 1
            if c in r:
                K=max(r[c])+1
                assert H[:K+1]==h_prefix(t,d,K)
        total += local
        print("t",t,"independent full-vector checks",local)
    print("independent recurrence inequalities:",total)

if __name__=="__main__":
    assert 5**17>4101000*2**17
    assert 999**2*51>1000**2*50
    assert 5*72>2*3*49
    assert 5*49>216
    check_high_t()
    check_recurrence(check_low_t())
