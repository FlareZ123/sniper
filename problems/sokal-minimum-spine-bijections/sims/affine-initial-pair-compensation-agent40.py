"""Exact polynomial certificates for the all-rank initial-pair theorem.
Only degree-bounded Newton coefficients are checked, not sampled minors.
"""
from math import comb, prod
from itertools import product
from functools import lru_cache


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


@lru_cache(None)
def b(N,J):
    if not N: return 1
    if any(n<j for n,j in zip(N,J)):return 0
    return sum((-1)**i*C(N[i],J[0])*b(N[:i]+N[i+1:],J[1:])
               for i in range(len(N)))


def multi(n,d):
    if n==0:
        yield ()
        return
    for i in range(d+1):
        for v in multi(n-1,d-i):
            yield (i,)+v


def newton(n,d,f):
    """All multivariate binomial-basis coefficients of degree <= d."""
    vals={g:f(g) for g in multi(n,d)}
    coeff={}
    for a in vals:
        coeff[a]=sum((-1)**(sum(a)-sum(b))*prod(comb(i,j) for i,j in zip(a,b))*vals[b]
                     for b in product(*(range(i+1) for i in a)))
    assert min(coeff.values())>=0,[(g,v) for g,v in coeff.items() if v<0][:10]
    return len(coeff),sum(v!=0 for v in coeff.values()),min(v for v in coeff.values() if v)


def holes(g,a0,weights,goal):
    a=0 if a0 else g[0]+1
    H=[a]
    for q in g if a0 else g[1:]:H.append(H[-1]+q+1)
    H=tuple(H)
    v=-goal[1]*b(H,goal[0])
    for i in range(len(H)):
        if H[i]==0 or (i and H[i]-1==H[i-1]):continue
        HH=H[:i]+(H[i]-1,)+H[i+1:]
        v+=sum(w*b(HH,L) for L,w in weights)
    return v


def unbordered_B(g):
    k=g[0]+3;r=k+g[1]
    def d(p,j,l):return C(j,p)*C(l,5)-C(j,5)*C(l,p)
    return sum(w*(d(p,k,r+2)+d(p,k+1,r+1)) for p,w in [(4,3),(3,2),(2,1)])-3*d(4,k+1,r+2)


if __name__=='__main__':
    report=[('unbordered B',newton(2,9,unbordered_B))]
    for m,weights,goal in [
          (3,[((0,1,3),1),((0,1,2),1)],((0,1,3),1)),
          (4,[((0,1,4,5),3),((0,1,3,5),2),((0,1,2,5),1)],((0,1,4,5),3))]:
        d=max(sum(L) for L,w in weights+[goal])
        for a0 in (True,False):
            report.append((f'bordered {m}, first hole zero={a0}',
              newton(m-int(a0),d,lambda g:holes(g,a0,weights,goal))))
    for row in report:print(*row)
    print('PASS: total',sum(v[0] for _,v in report),'exact Newton coefficients; nonzero',sum(v[1] for _,v in report))
