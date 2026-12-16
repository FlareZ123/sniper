"""Finite diagnostics for the endpoint difference marker theorem. Stdlib only."""
from itertools import product, combinations
from random import Random
from math import gcd


def ud(code):
    C = set(code)
    S = {v[len(u):] for u in C for v in C if u != v and v.startswith(u)}
    seen = set()
    while S:
        if '' in S or S & C:
            return False
        seen |= S
        S = ({x[len(y):] for x in S for y in C if x.startswith(y)} |
             {y[len(x):] for x in S for y in C if y.startswith(x)}) - seen
    return True


def runs(w):
    return list(map(len, w.split('b')))


def diffs(S):
    return {x-y for x in S for y in S if x>y}


def check(code):
    assert ud(code) and all('b' in w for w in code)
    rr = [runs(w) for w in code]
    K = max(map(len, code), default=0)
    M = max((x for r in rr for x in r), default=0)
    I, J = ({r[0] for r in rr}, {r[-1] for r in rr})
    B = {x+y for x in diffs(I) for y in diffs(J)}
    ntest = nbad = 0
    for h in range(M+1, max(K, 2*M+1)+2):
        ntest += 1
        ok = ud([*code,'a'*h])
        if not ok:
            assert h in B, (code,h,B)
            nbad += 1
    # Find gcd of the positive endpoint differences (0 if both constant).
    g = 0
    for x in diffs(I)|diffs(J):
        g = gcd(g,x)
    if g != 1:
        # g=0 means both endpoint sets are singleton or empty; use g=2.
        for k in range(1,K+1):
            c = [w for w in code if len(w)<=k]
            R = 3**k-sum(2**w.count('a')*3**(k-len(w)) for w in c)
            assert 3*R>=2**(k+1), (code,k,g,R)
    return ntest, nbad


def main():
    # All codes using b-containing nonempty words through length three.
    words = [''.join(w) for k in range(1,4) for w in product('ab',repeat=k)
             if 'b' in w]
    ncode = tests = bad = 0
    for mask in range(1<<len(words)):
        C = [w for i,w in enumerate(words) if mask>>i&1]
        if ud(C):
            a,b = check(C); ncode+=1;tests+=a;bad+=b
    exhaustive = ncode
    rng = Random(851207)
    for _ in range(2000):
        K = rng.randrange(4,10)
        candidates = [''.join(rng.choices('ab',k=rng.randrange(1,K+1))) for _ in range(60)]
        C = []
        for w in candidates:
            if 'b' in w and w not in C and ud([*C,w]):
                C.append(w)
        a,b = check(C);ncode+=1;tests+=a;bad+=b
        # All-a run dilation gives genuinely unrestricted mixed interior structure.
        d = rng.randrange(2,5)
        C = [w.replace('a','a'*d) for w in C]
        a,b = check(C);ncode+=1;tests+=a;bad+=b
    D0=['ab','baa','aab','abb']
    assert ud(D0) and not ud(D0+['aaa'])
    assert ''.join(['ab','baa','aab']) == ''.join(['abb','aaa','ab'])
    for t in range(1,31):
        C=[w.replace('a','a'*(2*t)) for w in D0]
        assert ud(C) and ud(C+['a'*(4*t+1)])
    print(f'PASS: {exhaustive} exhaustive UD codes, {ncode-exhaustive} seeded/dilated codes; '
          f'{tests} marker tests ({bad} actual inadmissible lengths, all in difference sumsets).')

if __name__ == '__main__':
    main()
