"""Exact rational diagnostics for padded-renewal-marker-agent35.md.
Not a substitute for the analytic all-n, all-p proof.
"""
from fractions import Fraction as Q
from math import comb


def core_mass(l, p):
    q = 1-p
    if l == 3: return 3*p*p*q
    if l == 4: return 4*p**3*q+3*p*p*q*q
    if l >= 5: return p*q**(l-1)
    return Q(0)


def fast_renewal(L, p, N):
    q = 1-p
    f3, f4, f5 = (core_mass(l,p) for l in (3,4,5))
    u = [Q(1)]+[Q(0)]*N
    V = [Q(0)]*(N+1)
    tail = reward = Q(0)
    for n in range(1,N+1):
        def prev(k): return u[k] if k>=0 else Q(0)
        z = f5*prev(n-L-5)
        reward = q*(reward+tail)+5*z
        tail = q*tail+z
        a = f3*prev(n-L-3)
        b = f4*prev(n-L-4)
        u[n] = a+b+tail
        V[n] = 3*a+4*b+reward
    return u,V


def direct_renewal(L,p,N):
    h = [core_mass(j-L,p) for j in range(N+1)]
    u = [Q(1)]+[Q(0)]*N
    V = [Q(0)]*(N+1)
    conv = u[:]
    for m in range(1,N//(L+3)+1):
        conv = [sum(h[j]*conv[n-j] for j in range(L+3,n+1)) for n in range(N+1)]
        for n in range(1,N+1):
            u[n] += conv[n]
            V[n] += Q(n-L*m,m)*conv[n]
    return u,V


def check():
    grid = sorted({Q(a,d) for d in range(2,12) for a in range(1,d)} | {Q(1,100),Q(1,1000),Q(999,1000)})
    modes = small = large = 0
    for p in grid:
        q = 1-p
        prev = Q(1)
        for r in range(1,61):
            j = min(r, int((r+1)*p))
            now = comb(r,j)*p**j*q**(r-j)
            assert (r+1)*now >= r*prev
            prev = now
            modes += 1
        for L in (1,7,21):
            u,V = fast_renewal(L,p,45)
            x,y = direct_renewal(L,p,45)
            assert u == x and V == y
            for n in range(1,46):
                assert u[n] <= Q(31,32) and V[n] <= 21
                if p<=Q(1,8): assert u[n]<=p and V[n]<=Q(49,8)
                small += 1
    for p in (Q(1,1000),Q(1,100),Q(1,8),Q(1,2),Q(2,3),Q(5,6),Q(999,1000)):
        u,V = fast_renewal(672,p,1500)
        for n in range(1,1501):
            assert u[n]+V[n]/672<=1
            large += 1
    for K in range(5,101):
        R = 1
        for k in range(1,K+1):
            W = {3:12,4:44}.get(k,2 if k>=5 else 0)
            R = 3*R-W
        assert R==1
        for L in (1,13,672):
            A = 3**L
            for k in range(1,K+1):
                W = {3:12,4:44}.get(k,2 if k>=5 else 0)
                A = 3*A-(3**L)*W
            assert A==3**L
    print(f'PASS mode-ratio {modes}; exact convolution/reward {small}; padded L=672 bound {large}; residual 288 cases')

if __name__=='__main__': check()
