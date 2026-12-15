"""Finite high-precision regression for A29's analytic overlap theorem.

All cut capacities and degree checks are exact quarter-integers. Algebraic
parameter and slack comparisons use Decimal(65 digits), so this is not an
exact proof of the continuous or universal statement. Each finite quadratic
slack minimum over 0 <= ell <= beta is evaluated at its analytic minimizer.
"""
from decimal import Decimal as D, getcontext
from itertools import combinations
from random import Random

getcontext().prec = 65
EPS = D("1e-48")
rng = Random(291215)


def params(m):
    n = m + 1
    def terms(a):
        return (D(2*a*n).sqrt(), D(2*m).sqrt(),
                D((a+1)*n).sqrt(), D((a+1)*m).sqrt())
    def diff(a):
        al, be, cl, cr = terms(a)
        return (m-1)*al+n*cr-m*cl-(n-1)*be
    lo, hi = D(1), D(n)/m
    assert diff(lo) < 0 < diff(hi)
    for _ in range(220):
        mid = (lo+hi)/2
        if diff(mid) < 0:
            lo = mid
        else:
            hi = mid
    a = (lo+hi)/2
    al, be, cl, cr = terms(a)
    dl, dr, delta = al-cl, cr-be, cl-cr
    eta = min(D(2*m), (a+1)*m-4*be*delta, dl*dl/2, dr*dr/2)
    assert eta > 0
    S = (m-1)*al+n*cr
    assert abs(S-(m*cl+(n-1)*be)) <= EPS
    omega = min(eta/(4*m*n), (a-1)/(4*n))/2
    assert omega > 0
    return a, al, be, cl, cr, dl, dr, eta, omega, S


def minimum(poly, beta):
    k, b, q = poly
    t = min(beta, max(D(0), -b/(2*q))) if q else (beta if b<0 else D(0))
    return k+b*t+q*t*t


def add(p, q):
    return tuple(x+y for x,y in zip(p,q))


def test(m, switched=False):
    n, r = m+1, 2*m+1
    a, al, be, cl, cr, dl, dr, eta, omega, S = params(m)
    ai = [a]*m+[D(1)]*n
    weights = [[4]*n for _ in range(m)]
    if switched:
        weights[0][0] += 1
        weights[0][1] -= 1
        weights[1][0] -= 1
        weights[1][1] += 1
    assert all(sum(row)==4*n for row in weights)
    assert all(sum(weights[i][j] for i in range(m))==4*m for j in range(n))
    pairs = list(combinations(range(r), 2))
    triples = [(i,j,k) for i in range(m) for j in range(m,r)
               for k in range(r) if k not in (i,j)]
    count = mixed = samples = 0
    for mask in range(1, (1<<r)-1, 2):
        inc = [(mask>>i)&1 for i in range(r)]
        cap4 = sum(weights[i][j-m] for i in range(m) for j in range(m,r)
                   if inc[i]!=inc[j])
        c = D(cap4)/4
        if 0 < sum(inc[:m]) < m:
            assert cap4 >= 4*n
        assert c >= m
        if c==m:
            assert sum(inc)==1 or sum(inc)==r-1
            single = inc.index(1) if sum(inc)==1 else inc.index(0)
            assert single>=m
        count += 1
        polies, idslack = {}, {}
        for i,j in pairs:
            z = inc[i]-inc[j]
            if j<m:
                tau = al*z
            elif i>=m:
                tau = be*z
            else:
                tau = al*inc[i]-be*inc[j]-dl*sum(inc[:m])-dr*sum(inc[m:])
            K = (ai[i]+ai[j])*c
            poly = (K, -4*abs(tau), D(4) if z else D(0))
            polies[i,j] = poly
            idslack[i,j] = K-be*be*abs(z)
            assert minimum(poly,be)>=-EPS
            assert idslack[i,j]>=-EPS
        for i,j,k in triples:
            p,q = tuple(sorted((i,k))),tuple(sorted((j,k)))
            assert minimum(add(polies[p],polies[q]),be)>=eta-EPS
            assert idslack[p]+idslack[q]>=(a-1)*m-EPS
            mixed+=1
        if mask % 17 == 1:
            for _ in range(8):
                u=[D(rng.randrange(-7,8)) for _ in range(r-1)]
                u.append(-sum(u))
                norm=sum(w*abs(v) for w,v in zip(ai,u))
                norm-=omega*(abs(u[0])+abs(u[m])-abs(u[0]-u[m]))
                ell=be*D(rng.randrange(0,101))/100
                left=sum(u[:m])
                Tu=[(al if i<m else be)*u[i]
                    -(dl if i<m else dr)*left for i in range(r)]
                assert abs(sum(Tu))<=EPS
                val=sum(inc[i]*(Tu[i]-ell*u[i]) for i in range(r))
                assert 4*ell*abs(val)<=c*norm+EPS
                assert be*be*abs(sum(inc[i]*u[i] for i in range(r)))<=c*norm+EPS
                samples+=1
    for k in range(101):
        s=D(k)/100
        h=omega*min(s,1-s)
        F=((a+1)*(m+s)).sqrt()+(m-1)*(n*(2*a-(a-1)*s-2*h)).sqrt()
        F+=(n-1)*(m*(a+1-(a-1)*s-2*h)).sqrt()
        assert F>=S-EPS
    if m==2 and not switched:
        bad=[[2,1,0],[0,1,2]]
        c_bad=(sum(bad[0])+sum(row[0] for row in bad)-2*bad[0][0])
        assert c_bad==1<n
        assert S-al+(2*a*c_bad).sqrt()<S
    print(f"m={m} switched={switched} cuts={count} mixed={mixed} samples={samples}"
          f" positive overlap={omega:.8E}")
    return count,mixed,samples


if __name__=="__main__":
    total=[0,0,0]
    for m in range(2,6):
        for switched in ([False] if m==2 else [False,True]):
            for k,v in enumerate(test(m,switched)):
                total[k]+=v
    print("PASS: cut counts, mixed slack comparisons, norm samples:", *total)
