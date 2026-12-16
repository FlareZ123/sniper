"""Pure Python exact verifier for 74 even strict-cut incidence certificates.
No LP solver, numpy, scipy, random choices or floating point required.
Run from anywhere; default certificate file is next to ../im-results/.
"""
from fractions import Fraction
from itertools import product, combinations
from math import comb, lcm, prod
from pathlib import Path
import json
import sys


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def options(K, a, b, s, t, kind):
    # The local class counts are own T,H,O, opposite T,H,O.
    A = (a, s, K-a-s)
    B = (b, t, K-b-t)
    cap = list(A)
    cap[kind] -= 1
    assert cap[kind] >= 0
    for iT, iH, iO in product(*(range(v+1) for v in cap)):
        i = iT+iH+iO
        if kind != 1 and i > 1:
            continue
        if kind == 0 and (i != 1 or (iT and t == 2*a and a >= 2)):
            continue
        for cT, cH, cO in product(*(range(v+1) for v in B)):
            c = cT+cH+cO
            if c <= i:
                continue
            if kind == 0 and c != 2:
                continue
            if kind == 1 and cT == 0:
                continue
            if s == 2*b and b and cT != (kind == 1):
                continue
            if t == 2*a and a and kind == 0 and (cT or cO):
                continue
            if kind == 0 and a == 1 and cH != t:
                continue
            if kind == 0 and cH < max(0, t-2*(a-1)):
                continue
            xT = cT*min(1, iH if s == 2*b and b else i)
            xN = ((iH+iO)*(cH+cO)
                  + iT*(min(2,cH) if t == 2*a and a else min(2,cH+cO)))
            non = cT+cO
            ecross = C(cH,2)+(non if cH else non//2)
            eown = C(iH,2)
            for low in range(3):
                if kind == 0:
                    if low:
                        continue
                elif (i+c+low < 3 or c+low < 3
                      or (i+low >= 2) != (kind == 1)):
                    continue
                # For >=2 low neighbors, keep the full actual high-neighbor
                # vector (for incidence balance), but allow any triangle label.
                U = min(C(i+c,2),xT+xN+ecross+eown)+low if low < 2 else 2*K+1
                yield (iT,iH,iO,cT,cH,cO), low, min(2*K,max(1,U))


def count(N, d, q, low):
    """Number of samples avoiding center and containing >=2-low neighbors."""
    B = prod(C(n,k) for n,k in zip(N,q))
    zero,one = 1,0
    for n,r,k in zip(N,d,q):
        zz = C(n-r,k)
        oo = r*C(n-r,k-1)
        zero,one = zero*zz,one*zz+zero*oo
    return B-(zero if low < 2 else 0)-(one if low == 0 else 0)


def profiles(K):
    for a in range(4):
        for b in range(4-a):
            for s in range(min(2*b,K-a)+1):
                for t in range(min(2*a,K-b)+1):
                    if (a,b,s,t) <= (b,a,t,s):
                        yield (a,b,s,t)


def verify(row):
    K,a,b,s,t,samples,beta,gamma = row
    sizes = (a,s,K-a-s,b,t,K-b-t)
    assert all(n>=0 for n in sizes)
    active = [j for j,n in enumerate(sizes) if n]
    assert len(beta) == len(active)
    beta = dict(zip(active,beta))
    pairs = list(combinations(range(6),2))
    if not gamma:
        gamma = [0]*len(pairs)
    assert len(gamma) == len(pairs)
    ptotal = sum(p for q,p in samples)
    assert ptotal > 0 and all(isinstance(p,int) and p>0 for q,p in samples)
    denoms=[]
    for q,p in samples:
        N = (K,K) if len(q)==2 else sizes
        assert len(q)==len(N) and all(0<=k<=n for n,k in zip(N,q))
        denoms.append(prod(C(n,k) for n,k in zip(N,q)))
    common = lcm(*denoms)
    den = ptotal*common
    alpha = [None]*(2*K)
    count_opts=0
    for j in active:
        N = list(sizes)
        N[j] -= 1
        if j<3:
            op=options(K,a,b,s,t,j)
        else:
            op=((d[3:]+d[:3],low,U) for d,low,U in options(K,b,a,t,s,j-3))
        for d,low,U in op:
            count_opts+=1
            assert all(0<=r<=n for r,n in zip(d,N))
            cost=0
            for (q,p),D in zip(samples,denoms):
                if len(q)==2:
                    NN=[K,K]
                    NN[j//3]-=1
                    dd=(sum(d[:3]),sum(d[3:]))
                else:
                    NN=N
                    dd=d
                v=count(NN,dd,q,low)
                assert 0<=v<=D
                cost+=p*(common//D)*v
            balance=sum(g*(d[v] if j==u else -d[u] if j==v else 0)
                        for g,(u,v) in zip(gamma,pairs))
            residual=cost-beta[j]-balance
            if alpha[U-1] is None or residual<alpha[U-1]:
                alpha[U-1]=residual
    # For label x, take the min residual over every option with U>=x.
    # This construction proves all dual inequalities by definition.
    for j in range(len(alpha)-2,-1,-1):
        if alpha[j+1] is not None and (alpha[j] is None or alpha[j+1]<alpha[j]):
            alpha[j]=alpha[j+1]
    if any(v is None for v in alpha):
        return None,count_opts  # impossible label, no graph realizes this profile
    lower=Fraction(sum(alpha)+sum(sizes[j]*beta[j] for j in active),den)
    assert lower>K,(K,a,b,s,t,lower)
    return lower,count_opts


def main(path):
    rows=json.loads(Path(path).read_text())
    seen=set();results={};options_checked=0
    for row in rows:
        K,*p=row[:5]
        key=(K,*p)
        assert key not in seen and tuple(p) in set(profiles(K))
        seen.add(key)
        lower,c=verify(row)
        options_checked+=c
        results.setdefault(K,[]).append((lower,tuple(p)))
    expected={(K,*p) for K in (12,13) for p in profiles(K)}
    assert seen==expected
    for K in (13,12):
        vals=results[K]
        mix=sum(bool(row[-1]) for row in rows if row[0]==K)
        print('K=',K,'profiles=',len(vals),'incidence-dual=',mix,
              'min=',min((v,p) for v,p in vals if v is not None),flush=True)
    print('PASS: 74 exact profile certificates;',options_checked,'local options checked; no floating point or optimizer.')


if __name__=='__main__':
    default=Path(__file__).resolve().parent.parent/'im-results'/'strict-cut-balance-certs-agent18.json'
    main(sys.argv[1] if len(sys.argv)>1 else default)
