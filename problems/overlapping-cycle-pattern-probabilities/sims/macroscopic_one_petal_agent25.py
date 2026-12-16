"""Independent exact enumeration of the one-petal conditional Ewens formula.

Run: python3 macroscopic_one_petal_agent25.py
No third-party packages. Exhaustive set partitions, not the insertion recursion.
"""
from collections import defaultdict
from fractions import Fraction as F
from math import factorial, prod


def rising(x, d):
    return prod((x+j for j in range(d)), start=F(1))


def partitions(n):
    if n == 0:
        yield ()
        return
    for p in partitions(n-1):
        yield p + ((n-1,),)
        for i in range(len(p)):
            yield p[:i] + (p[i]+(n-1,),) + p[i+1:]


def restriction(p, R):
    return tuple(sorted(q for b in p if (q := tuple(i for i in b if i < R))))


def formula(p, k, m, n, h, sigma):
    R = k+n
    D = m-k
    # First k labels are core, next n are private, remaining D core.
    coeff = [1] + [0]*n
    for b in p:
        if b[0] >= k:
            s = len(b)
            for i in range(n, s-1, -1):
                coeff[i] -= coeff[i-s]
    den = rising(R+h, D)
    u = sum(c*rising(R+h-s, D) for s,c in enumerate(coeff) if c)/den
    v = sum(c*rising(R-h-s, D) for s,c in enumerate(coeff) if c)/den
    e = (-1)**m*rising(-h,m)/rising(h,m)
    A = rising(m,n)/rising(m+h,n)
    return u, v, (u+sigma*(-1)**((m-len(p))%2)*v)/(A*(1+sigma*e))


def main():
    checks = 0
    scenarios = 0
    for M in range(2, 8):
        ps = [(p, prod(factorial(len(b)-1) for b in p)) for p in partitions(M)]
        for m in range(2, M+1):
            n = M-m
            for k in range(m+1):
                R = k+n
                for h in (F(1,2),F(1),F(3,2),F(2)):
                    total = defaultdict(F)
                    hit = defaultdict(F)
                    signed = defaultdict(F)
                    parity = {1:defaultdict(F),-1:defaultdict(F)}
                    for p, mult in ps:
                        w = mult*h**len(p)
                        q = restriction(p,R)
                        total[q] += w
                        if any(all(k <= i < R for i in b) for b in p):
                            continue
                        hit[q] += w
                        signed[q] += w*(-1)**(len(p)-len(q))
                        parity[(-1)**((m-len(p))%2)][q] += w
                    norm = {sg:sum(counts.values()) for sg,counts in parity.items()}
                    allw = sum(total.values())
                    assert allw == rising(h,M)
                    for sg in (-1,1):
                        assert norm[sg]/allw == rising(m,n)/rising(m+h,n)*(1+sg*(-1)**m*rising(-h,m)/rising(h,m))/2
                    for p,w in total.items():
                        for sg in (-1,1):
                            u,v,L = formula(p,k,m,n,h,sg)
                            assert u == hit[p]/w, (M,m,k,h,p,'u')
                            assert v == signed[p]/w, (M,m,k,h,p,'v')
                            assert L == parity[sg][p]*allw/(norm[sg]*w), (M,m,k,h,p,sg)
                            checks += 3
                    scenarios += 1
    print(f'PASS {scenarios} scenarios; {checks} exact conditional-likelihood identities')

if __name__ == '__main__':
    main()
