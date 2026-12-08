"""Exact rational diagnostics for three-level spectral equality; not proof premises."""
from fractions import Fraction as F
from math import comb
from itertools import combinations
from random import Random


def elementary(n, a, S, P, k):
    def c(n,k):
        return comb(n,k) if 0 <= k <= n else 0
    return (c(n,k)*a**k+c(n-1,k-1)*a**(k-1)*S
            +c(n-2,k-2)*a**(k-2)*P)


def case(n, a, b, d, k, mode):
    S, P = b+d, b*d
    C = P/(n-1)
    if mode == 'direct':
        y = (k+1)*elementary(n,a,S,P,k+1)/elementary(n,a,S,P,k)
        u = y-(n-k)*a
        assert 0 < u < S
        w0 = (a*(S-u)/k+C)/(a+u)
        tau = ((k-1)*(2*a+u)-a*(n-2))/(a*(a+u))
        l = k
    else:
        l = n-k
        y = (n-l+1)*elementary(n,a,S,P,l-1)/elementary(n,a,S,P,l)
        z = l-a*y
        assert 0 < z < 2
        if z >= 1:
            return False
        w0 = a*z/(l*(1-z))
        tau = (l-1)*(2-z)/(a*(1-z))
    w1 = S-(n-1)*w0
    assert w0 > 0 and w1 == w0-tau*C
    M = C/w0
    if w1 < M:
        return False
    # Rank-two rows: n-1 copies sqrt(w0)e1 and one
    # sqrt(w1-M)e1+sqrt(M)e2. Squared minors are rational.
    w = [w0]*(n-1)+[w1]
    def minor(i,j):
        return C if (i == n-1) != (j == n-1) else F(0)
    assert sum(w)==S and sum(minor(i,j) for i,j in combinations(range(n),2))==P
    def moments(indices):
        return sum(w[i] for i in indices), sum(minor(i,j) for i,j in combinations(indices,2))
    def det(indices):
        m = len(indices)
        W,D = moments(indices)
        return a**m+a**(m-1)*W+a**(m-2)*D
    # Only two subset types, by the repeated-row symmetry.
    for I in [tuple(range(l)), tuple(range(l-1))+(n-1,)]:
        if mode == 'direct':
            value = sum(det(I+(h,)) for h in range(n) if h not in I)/det(I)
        else:
            W,D = moments(I)
            value = (l*a**(l-1)+(l-1)*a**(l-2)*W+(l-2)*a**(l-3)*D)/det(I)
        assert value == y, (n,a,b,d,k,mode,value,y)
    return True


def all_k_family(n, a, w, k):
    N = n-1
    v = a*w*(a+N*w)/((a+(k-1)*w)*(a+k*w))
    E0 = (N-k)*(a+a*w/(a+k*w))+a+v
    E1 = (N-k+1)*(a+a*w/(a+(k-1)*w))
    assert E0 == E1 and 0 < v < N*w
    eig = [a]*(n-2)+[a+N*w,a+v]
    coeff = [F(1)]+[F(0)]*n
    for x in eig:
        for j in range(n,0,-1):
            coeff[j] += x*coeff[j-1]
    assert E0 == (k+1)*coeff[k+1]/coeff[k]
    return v


def covariance_cases():
    rng = Random(551219)
    count = strict = direct_strict = 0
    for n,r in [(5,2),(7,3),(10,4),(12,2),(13,3),(6,2)]:
        for spread in [F(0),F(1,100),F(1,10),F(1),F(3)]:
            b = [F(1)+spread*j for j in range(r)]
            S, P = sum(b), sum(x*y for x,y in combinations(b,2))
            rho = [x/S for x in b]
            alpha0 = 1-F(1,r)
            gamma = sum(x*x for x in rho)-F(1,r)
            alpha = alpha0-gamma
            m = min(n,r*(r+1)//2)
            for a in [F(1,10),F(1),F(10)]:
                e2 = comb(n,2)*a*a+(n-1)*a*S+P
                e3 = (comb(n,3)*a**3+comb(n-1,2)*a*a*S+(n-2)*a*P
                      +sum(x*y*z for x,y,z in combinations(b,3)))
                eta = e2/((n-1)*(n*a+S))
                A0, B0 = eta-a, 2*a*eta-a*a
                L = F(n)/S
                gap = alpha*alpha*m/(m-1)-alpha0*alpha*n/(n-1)-A0*A0*gamma/B0
                slope = 2*((1-min(rho))*L+a*alpha0*L*L)
                G = 1/(eta+max(F(0),gap)/slope)
                T = n*a+S
                upper = min(3*e3/e2,T-4*a-2*min(b)+a*(a+min(b))*G)
                strict += G < 1/eta
                direct_strict += upper < 3*e3/e2
                # Rational orthogonal orientations by Givens rotations.
                for trial in range(3):
                    U = [[F(int(i==j)) for j in range(r)] for i in range(n)]
                    for _ in range(3*n):
                        i,j = rng.sample(range(n),2)
                        c,s = rng.choice([(F(3,5),F(4,5)),(F(5,13),F(12,13))])
                        x,y = U[i][:],U[j][:]
                        U[i] = [c*v-s*w for v,w in zip(x,y)]
                        U[j] = [s*v+c*w for v,w in zip(x,y)]
                    def gram(i,j,p):
                        return sum(U[i][k]*U[j][k]*b[k]**p for k in range(r))
                    inv, errs = [], []
                    for i,j in combinations(range(n),2):
                        di,dj,h = a+gram(i,i,1),a+gram(j,j,1),gram(i,j,1)
                        det = di*dj-h*h
                        g = (di+dj)/det
                        cap = (dj*gram(i,i,2)+di*gram(j,j,2)-2*h*gram(i,j,2))/det
                        inv.append(g)
                        errs.append(T-4*a+a*a*g-cap)
                    assert min(inv) <= G and min(errs) <= upper
                    count += 1
    print('covariance:',count,'exact orientations; strict inverse/direct spectra',strict,direct_strict)


def main():
    vals = [F(1,10), F(1,2), F(1), F(2), F(5), F(20)]
    counts = {m:[0,0] for m in ('direct','inverse')}
    for n in range(5,13):
        for a in [F(1,3),F(1),F(3)]:
            for i,b in enumerate(vals):
                for d in vals[:i+1]:
                    for k in range(2,n-1):
                        for mode in counts:
                            ok = case(n,a,b,d,k,mode)
                            counts[mode][int(ok)] += 1
                            if b == d and k in (2,n-2):
                                # Only the matching pair-size orientation is covered
                                # by the earlier all-rank projection theorem.
                                if (mode=='direct' and k==2) or (mode=='inverse' and k==n-2):
                                    assert not ok
    families = 0
    for n in range(5,19):
        for a in [F(1,3),F(1),F(3)]:
            for w in [F(1,7),F(1),F(9)]:
                for k in range(1,n):
                    v = all_k_family(n,a,w,k)
                    if 2 <= k <= n-2:
                        assert case(n,a,(n-1)*w,v,k,'direct')
                    families += 1
                v = a*a*w/(a*a+2*a*w+2*w*w)
                assert case(n,a,(n-1)*w,v,n-2,'inverse')
    print('rank-two spectrum grid (strict, equality):',counts)
    print('all-k exact mean-attaining cases:',families)
    print('PASS: direct and inverse orthogonal singleton boundaries')
    covariance_cases()

if __name__ == '__main__':
    main()
