"""Exact rational certificates for the attained postage continuum relaxation.

No numerical optimizer, floating-point operation, external library, or
unbounded search is needed to verify either of the two new inequalities.
The candidate upper density was discovered by numerical optimization, then
rounded and certified over the *entire* interval, not sampled points.
"""
from fractions import Fraction as Q


def lower_certificate():
    # p=439/500, r=1-p. Use pi<22/7 to lower bound the odd Fourier
    # coefficients of the uniform law. For y=sin(pi X) the third harmonic
    # is g(y). Each bound below holds on a whole interval, not just its grid.
    p = Q(439, 500)
    r = 1 - p
    A, B = p * Q(7, 11), p * Q(7, 33)
    g = lambda y: 3*y - 4*y**3
    N = 256
    for k in range(N):
        u, v = -1+Q(2*k, N), -1+Q(2*k+2, N)
        candidates = [g(u), g(v)]
        if u <= -Q(1,2) <= v:
            candidates.append(Q(-1))
        # +1/2 is a local maximum of g and cannot decrease its minimum.
        a, b = A + r*u, B + r*min(candidates)
        assert a > 0 and b > 0
        assert a**66 * b**16 > r**43, (k, u, v)
    print('LOWER PASS: all 256 whole intervals; C_* > 500/439')


# sigma has constant density P[k]/10000 on [k/120,(k+1)/120).
# Only k=48,...,107 can be nonzero. Its CDF must be >=0.
P = [0]*48 + [
    15929, 25040, 26684, 28895, 31552, 34851, 39082, 44770,
    52960, 66178, 92838, 200162, -13377, -19335, -19029, -18731,
    -18443, -18164, -17893, -17629, -17374, -17126, -16885, -16650,
    -16422, -16200, -15984, -15774, -15569, -15369, -15175, -14985,
    -14800, -14620, -14443, -14271, -14104, -13940, -13779, -13623,
    -13470, -13320, -13174, -13030, -12890, -12753, -12619, -12487,
    -12253, -11900, -11493, -11047, -10550, -9988, -9341, -8579,
    -7653, -6468, -4795, -1437,
] + [0]*12


def upper_certificate():
    N, D = 120, 10000
    assert len(P) == N and sum(P) == 0
    assert all(v == 0 for v in P[:48])  # sigma support >=2/5 >1/3
    assert all(sum(P[:k]) >= 0 for k in range(N+1))
    # d_j is the numerator of the jump in the step density at j/N.
    d = [P[0]] + [P[j]-P[j-1] for j in range(1,N)] + [-P[-1]]
    c = [sum(d[i]*d[k-i] for i in range(k+1)) for k in range(N+1)]
    # (sigma*sigma)(x)=D^-2 sum_j c_j max(x-j/N,0).
    # tau=sigma-(sigma*sigma)|_[0,1]/2.  On each bin tau=A+B*x.
    # lambda_0+tau >=0 iff 1+x*tau>=0.  Check the quadratic exactly
    # at BOTH one-sided endpoints and, for a convex quadratic, its vertex.
    minimum = Q(1)
    for k in range(N):
        lo, hi = Q(k,N), Q(k+1,N)
        B = -Q(sum(c[:k+1]),2*D*D)
        A = Q(P[k],D)+Q(sum(j*c[j] for j in range(k+1)),2*D*D*N)
        val = lambda x: 1+A*x+B*x*x
        vals = [val(lo),val(hi)]
        if B>0:
            vertex = -A/(2*B)
            if lo<vertex<hi:
                vals.append(val(vertex))
        minimum = min(minimum,*vals)
    assert minimum == Q(29,30000) > 0
    tau_mass = Q(sum(P),D*N)-Q(sum(c[j]*(N-j)**2 for j in range(N)),4*D*D*N*N)
    assert tau_mass == -Q(58397592449,480000000000)
    assert tau_mass < -Q(12,100)
    print('UPPER PASS: minimum 1+x*tau(x) =',minimum,
          '; tau_total =',tau_mass)
    print('C_* <= exp(gamma - 58397592449/480000000000)')


if __name__ == '__main__':
    lower_certificate()
    upper_certificate()
