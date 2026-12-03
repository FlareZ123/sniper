"""Exact capacity diagnostics for the all-order padding theorem (stdlib only)."""
import math
import random

def test(t, k, s):
    N = 2*k*t
    X = N-1
    assert t >= 2 and s % 2 == 1 and s >= max(37, 4*(t+3))
    assert X >= (256*t*s*s)**2
    m = math.isqrt(X) + (math.isqrt(X)**2 < X)
    q = m + (s-m) % (2*t)
    Q = s*X//q + 1
    qp = Q-(s-1)*q
    H = (s*s-1)//2
    P = (t-1)*H
    R = N-Q-P
    h = s//16
    L = t*X
    D1 = L-q*q-(t-1)*R
    D2 = L-q*qp-(t-1)*R
    D3 = L-q*(q-1)-(t-1)*R
    total = math.comb(s-1,2)*D1+(s-1)*D2+(s-1)//2*D3
    assert q >= 256*t*s*s and q*q-X < 4*t*q
    assert q-4*t*s < qp <= q+1 and qp > 0
    assert min(D1,D2,D3) >= 0
    assert max(D1,D2,D3) <= 6*t*s*q
    assert R-h >= q*q//2
    assert total <= h*(R-h)
    rem = q*(N-Q)-(q-s)*X
    assert 0 <= rem < q
    u = qp*(N-Q)//L
    assert 0 <= qp-t*u <= s+t
    used = H*L+(s-1)*((q-s)//t)*L+u*L
    assert used <= N*(N-1)//2
    assert (N*(N-1)//2-used) % L == 0
    assert 2*(s-t-3-4*h) >= s

if __name__ == "__main__":
    rng = random.Random(12)
    n = 0
    for t in range(2,101):
        base = max(37,4*(t+3))
        if base % 2 == 0:
            base += 1
        for s in [base,base+2,base+10,base+50,2*base+1,10*base+1]:
            k0 = ((256*t*s*s)**2+1+2*t-1)//(2*t)
            for k in [k0,k0+1,k0+1000,k0+2*t*s,k0*2,k0*10]+[
                    k0+rng.randrange(1,k0) for _ in range(12)]:
                test(t,k,s)
                n += 1
    print(n, "exact integer cases passed")
