"""Exact bounded FIFO classification and diagnostics for the width-one theorem.
No external libraries. All times zero-based and parking sites one-based.
"""
from itertools import product, permutations, combinations
from collections import Counter
from math import prod


def starts(q):
    if q == 0:
        return [()]
    return [p + (j,) for p in starts(q-1)
            for j in range(p[-1] if p else 0, q)]


def connected_contents(q):
    if q == 0:
        return [()]
    return [p + (j,) for p in connected_contents(q-1)
            for j in range(p[-1] if p else 1, q+1)]


def trace(word, L):
    parked = []
    for j, a in enumerate(word):
        while a in parked[L[j]:j]:
            a += 1
        parked.append(a)
    return parked


def from_times(times, meter):
    return tuple(next(i for i in range(j+1) if times[j]-times[i]<=meter)
                 for j in range(len(times)))


def classification(q):
    pats, contents = starts(q), connected_contents(q)
    wordsets = [set(permutations(c)) for c in contents]
    hist = {}
    for p in pats:
        for c, ws in zip(contents, wordsets):
            h = Counter(max(trace(w, p)) for w in ws)
            hist[p, c] = [sum(v for k,v in h.items() if k <= l)
                          for l in range(1,q)]
    bad = []
    checks = pairs = 0
    for p in pats:
        for r in pats:
            if p==r or any(a<b for a,b in zip(p,r)):
                continue
            pairs += 1
            for c in contents:
                for l,(a,b) in enumerate(zip(hist[p,c],hist[r,c]),1):
                    checks += 1
                    if a<b:
                        bad.append((p,r,c,l,a,b))
    return bad, (len(pats), len(contents), sum(map(len,wordsets)),pairs,checks)


A = (0,1,1,1,2)
AA = (0,0,1,1,2)
B = (0,1,1,2,2)
BB = (0,0,1,2,2)
EXPECTED = [(A,AA,(1,1,1,1,2),3,4,5),
            (A,AA,(1,1,1,2,2),3,7,8),
            (B,BB,(1,1,1,2,2),3,9,10)]


def full_polynomial(n,p,r):
    D = Counter()
    for w in product(range(1,n+1), repeat=len(p)):
        a,b = max(trace(w,p))<=n, max(trace(w,r))<=n
        D[tuple(w.count(k) for k in range(1,n+1))] += int(a)-int(b)
    return {c:v for c,v in D.items() if v}


def weighted_value(poly, weights):
    return sum(v*prod(w**c for w,c in zip(weights,e)) for e,v in poly.items())


def path_polynomial(n, k, previous=0):
    """Independent DP for width-one continuation by content."""
    states = {(previous,(0,)*n):1}
    for _ in range(k):
        new = Counter()
        for (p,e),v in states.items():
            for a in range(1,n+1):
                j=a+int(a==p)
                if j<=n:
                    f=list(e); f[a-1]+=1
                    new[j,tuple(f)]+=v
        states=new
    result=Counter()
    for (_,e),v in states.items():
        result[e]+=v
    return result


def mul(P,Q):
    R=Counter()
    for a,v in P.items():
        for b,w in Q.items():
            R[tuple(x+y for x,y in zip(a,b))]+=v*w
    return +R


def subsets(n):
    for mask in range(1<<n):
        yield tuple((mask>>i)&1 for i in range(n))


def denominator_B(n):
    """Positive kernel polynomial B, using total degree as length."""
    D=Counter()
    for S in subsets(n):
        if sum(S)>=2:
            D[S]+=sum(S)-1
        for i in range(n):
            if S[i] and not all(S[j] for j in range(i,n)):
                e=list(S); e[i]=2
                D[tuple(e)]+=1
    return D


def path_diff_coeffs(n, k, p):
    """Coefficient [z^k] of product_{i<p}(1+z*x_i)*
    product_{i>=p}(z*x_i)/(1-B), expanded in positive monomials."""
    numerator=Counter()
    for S in subsets(p-1):
        numerator[S+(1,)*(n-p+1)]+=1
    kernel=denominator_B(n)
    power={(0,)*n:1}
    inv=Counter(power)
    for _ in range(k//2):
        power={e:v for e,v in mul(power,kernel).items() if sum(e)<=k}
        inv.update(power)
    return Counter({e:v for e,v in mul(numerator,inv).items() if sum(e)==k})


def main():
    for q in range(1,6):
        bad, stats=classification(q)
        assert bad == (EXPECTED if q==5 else []), (q,bad)
        print('classification',q,stats,'negative',len(bad))
    D=full_polynomial(3,A,AA)
    assert D=={(1,1,3):2,(1,2,2):2,(2,0,3):1,(2,1,2):3,
               (2,2,1):1,(3,0,2):1,(3,2,0):-1,(4,1,0):-1}
    assert weighted_value(D,(1,1,1))==8
    assert weighted_value(D,(100,1,1))==-99949600
    assert weighted_value(D,(3,1,1))==-24
    assert weighted_value(D,(10,1,0))==-11000
    print('full polynomial',sorted(D.items()))
    for t in range(3,81):
        for s in range(t+1,2*t-1):
            delta=s-t
            for gaps,p,r in [((t+1,delta+1,1,t-1),A,AA),
                             ((t+1,t,delta+1,1),B,BB)]:
                I=[0]
                for g in gaps: I.append(I[-1]+g)
                assert from_times(I,t)==p and from_times(I,s)==r
    tests=0
    for n in range(1,6):
        for k in range(0,9):
            F0=path_polynomial(n,k)
            for p in range(1,n+1):
                Fp=path_polynomial(n,k,p)
                diff=path_diff_coeffs(n,k,p)
                assert all(F0[e]-Fp[e]==diff[e] for e in set(F0)|set(Fp)|set(diff))
                tests+=1
    print('parameter witness and positive width-one GF diagnostics PASS', tests)

if __name__=='__main__': main()
