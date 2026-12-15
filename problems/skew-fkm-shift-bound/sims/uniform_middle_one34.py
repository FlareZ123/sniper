"""Exact diagnostics for A34's S >= (c+2)^2 four-run theorem.

No third-party packages. Polynomial coefficients and residue reassembly are
integer/rational; the unbounded theorem is the analytic manuscript, not a
finite sweep. The small literal count uses an independent enumeration of the
three chains, and the scalar checker is the exact proof-relevant finite branch.
"""
from fractions import Fraction as F
from math import comb, factorial, prod
import argparse

EPS = F(1, 128)


def rising(x, n):
    return prod(range(x, x+n))


def word(shifts):
    out = [1]
    for a in shifts:
        nxt = [0]*(len(out)+1)
        for i, v in enumerate(out):
            nxt[i] += a*v
            nxt[i+1] += v
        out = nxt
    return out


def part(r, s, c):
    n = r+s
    C = rising(n+1, c)*comb(n, s)
    U = [F(0)]*(c+1)
    v = F(s, s+c)
    for i in range(c, -1, -1):
        for j, p in enumerate(word(range(i))):
            U[j] += v*p/factorial(i)
        if i:
            v *= F(i, s+i-1)
    # W assembled independently from the telescoping recurrence, not a fit.
    alpha = [F(r+i, n+i+1) for i in range(c)]
    W = [F(0)]*c
    suffix = F(1)
    for i in range(c-1, -1, -1):
        scalar = F(s, rising(r+1, i+1)*(n+i+1))*suffix
        for j, p in enumerate(word(range(r, r+i))):
            W[j] += scalar*p
        suffix *= alpha[i]
    P = U[:]
    P[0] -= suffix*F(s,n)
    for j, w in enumerate(W):
        P[j] += w
        P[j+1] -= w
    assert W[0] <= (1-suffix)/r
    ans = [C*p for p in P]
    assert all(v.denominator == 1 for v in ans)
    return C, [int(v) for v in ans]


def residues(r, s, c):
    return [rising(r+1,c-1)*r*s*comb(r-1,k)*comb(s-1,k)
            for k in range(min(r,s))]


def quotient(shifts, k):
    p = word(shifts)
    q = [0]*(len(p)-1)
    q[-1] = p[-1]
    for j in range(len(q)-2, -1, -1):
        q[j] = p[j+1]-k*q[j+1]
    return q, p[0]-k*q[0]


def radix(n, bases):
    assert n >= 0 and all(b >= 1 for b in bases)
    if not bases:
        if n:
            yield (), n
        return
    digits = []
    for b in bases:
        n, a = divmod(n, b)
        digits.append(a)
    if n:
        yield tuple(bases), n
    for i, a in enumerate(digits):
        if a:
            yield tuple(bases[:i])+ (a,) + (1,)*(len(bases)-i-1), 1


def carry_bounds(c,S,K):
    eta = F(c,S)
    lo = 1-4*eta-EPS
    hi = 1/(1-eta)**2+eta**2+2*eta+EPS
    f0 = F(1,2)+F(2,S)
    q = F(c*c,K)
    x = F(c*(c-1),2*K)
    assert q < 1 and x < F(1,2)
    assert f0*q + EPS < lo
    assert f0*q*F(c,2*K) + hi*x/(1-x/2)+EPS < lo
    return lo,hi,f0


def construct(r,s,c):
    R,S = max(r,s),min(r,s)
    assert S >= (c+2)**2
    K = R-1+int(r==s and c%2==0)
    C,orig = part(r,s,c)
    H = residues(r,s,c)
    f = orig[:]
    res_words = []
    for k,h in enumerate(H):
        if k == 0:
            bases, signs = [K]*(c+1), [1]*(c+1)
        elif c%2:
            bases, signs = [k]*(c+1), [-1]*(c+1)
        else:
            bases, signs = [k]*c+[K-k], [-1]*c+[1]
        total = 0
        for offsets, m in radix(h,bases):
            sh = tuple(k+d*a for d,a in zip(signs,offsets))
            assert all(0<=a<=K for a in sh) and m>=1
            qq, rem = quotient(sh,k)
            total += m*rem
            for j,a in enumerate(qq):
                f[j] -= m*a
            res_words.append((k,sh,m))
        assert total == h
    lo,hi,f0 = carry_bounds(c,S,K)
    p = word(range(c))
    assert 0 < f[0] <= C*f0,(r,s,c,'constant')
    assert all(C*lo*p[j] <= f[j]*factorial(c) <= C*hi*p[j]
               for j in range(1,c+1)),(r,s,c,'margin')
    regular = []
    for j in range(c+1):
        assert f[j]>=0,(r,s,c,j)
        for sh,m in radix(f[j],[K]*(c-j)):
            sh = (0,)*j+sh
            assert all(0<=a<=K for a in sh) and m>=1
            for i,a in enumerate(word(sh)):
                f[i] -= m*a
            regular.append((sh,m))
    assert f == [0]*(c+1)
    # Independent reassembly at positive integer probes: avoids trusting
    # the synthetic-division reassembly as the only verification route.
    for t in (1,2,7):
        target = sum(v*t**j for j,v in enumerate(orig)) + sum(F(h,t+k) for k,h in enumerate(H))
        total = sum(F(m*prod(t+a for a in sh),t+k) for k,sh,m in res_words)
        total += sum(m*prod(t+a for a in sh) for sh,m in regular)
        assert total == target
    return len(res_words)+len(regular)


def literal(r,s,c,t):
    # Count by first and last middle labels (inclusive), independently of
    # U,V and residue recurrences. A_min<=last, B_min<=first.
    count = 0
    for u in range(1,t+1):
        for v in range(u,t+1):
            if c==1:
                middle = int(u==v)
            else:
                middle = comb(v-u+c-2,c-2)
            A = comb(t+r-1,r)-comb(t-v+r-1,r)
            B = comb(t+s-1,s)-comb(t-u+s-1,s)
            count += middle*A*B
    return count


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-c',type=int,default=10)
    args=ap.parse_args()
    for c in range(1,32):
        S=(c+2)**2
        carry_bounds(c,S,S-1)
    print('PASS 31 proof-relevant exact scalar endpoints',flush=True)
    n=0
    for r in range(1,5):
        for s in range(1,5):
            for c in range(1,7):
                C,p=part(r,s,c)
                H=residues(r,s,c)
                for t in range(1,r+s+c+2):
                    q=sum(v*t**i for i,v in enumerate(p))+sum(F(h,t+k) for k,h in enumerate(H))
                    assert q*rising(t,r)*rising(t,s)==factorial(r+s+c)*literal(r,s,c,t),(r,s,c,t)
                    n+=1
    print('PASS',n,'independent literal order-polynomial evaluations',flush=True)
    n=0
    for c in range(1,args.max_c+1):
        S=(c+2)**2
        for r,s in ((S,S),(S,S+1),(S+1,S),(S,2*S),(2*S,S),(S,3*S+2),(3*S+2,S)):
            construct(r,s,c)
            n+=1
        print('PASS exact certificate orientations through c=',c,'cases=',n,flush=True)
    print('ALL THRESHOLD-ONE DIAGNOSTICS PASSED',flush=True)

if __name__=='__main__':
    main()
