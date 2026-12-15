"""Exact checks for sign-specific marked rank caps and central-word removal."""
from fractions import Fraction
from math import comb
from itertools import permutations, product

def differences_nonnegative(values, limit):
    for _ in range(min(limit, len(values) - 1) + 1):
        assert min(values) >= 0
        values = [a-b for a,b in zip(values, values[1:])]

def check(g, a, b, P, Q, baseline):
    assert len(g) == a+b+1
    assert g[a] >= baseline >= 0
    differences_nonnegative([Fraction(g[i], comb(i,a)) for i in range(a,a+b+1)], P-a)
    differences_nonnegative([Fraction(g[a+b-i], comb(i,b)) for i in range(b,a+b+1)], Q-b)

def step(g, a, b, cap, plus, marked):
    if not plus:
        return step(g[::-1], b, a, cap, True, marked)[::-1]
    h=[0]; total=0
    for i, x in enumerate(g):
        total += x
        h.append(cap*total-(i+1)*x if marked else (i+1)*x)
    return h

def visit(g, a, b, P, Q, baseline):
    check(g,a,b,P,Q,baseline)
    count=1
    for plus, remaining in ((True,P-a),(False,Q-b)):
        if remaining == 0:
            continue
        cap=min(P if plus else Q, a+b+1)
        slot=(a if plus else b)+1
        for marked in (False, True):
            h=step(g,a,b,cap,plus,marked)
            count += visit(h,a+plus,b+(not plus),P,Q,baseline*(cap-slot if marked else slot))
    return count

def literal_check(word):
    n=len(word)
    p=word.count(1); q=n-p
    caps=[]; a=b=0
    for sign in word:
        caps.append(min(p if sign else q,a+b+1))
        a+=sign; b+=1-sign
    literal=[0]*(1<<n)
    for perm in permutations(range(n+1)):
        threshold=perm[0]; mask=0
        for j,plus in enumerate(word):
            value=perm[j+1]
            if (value>threshold) if plus else (value<threshold):
                mask |= 1<<j
                threshold=value
        literal[mask]+=1
    for mask in range(1<<n):
        want=0
        sub=mask
        while True:
            coeff=literal[sub]*(-1)**((mask^sub).bit_count())
            for j in range(n):
                if sub>>j&1:
                    coeff*=caps[j]
            want+=coeff
            if sub==0: break
            sub=(sub-1)&mask
        g=[1]; a=b=0
        for j,plus in enumerate(word):
            g=step(g,a,b,caps[j],plus,bool(mask>>j&1))
            a+=plus; b+=1-plus
        assert sum(g)==want>=0

if __name__ == '__main__':
    count=0
    for a0,b0 in product(range(3),repeat=2):
        for p,q in product(range(5),repeat=2):
            if p+q<=6:
                count+=visit([0]*a0+[1]+[0]*b0,a0,b0,a0+p,b0+q,1)
    words=0
    for n in range(7):
        for word in product((0,1),repeat=n):
            literal_check(word); words+=1
    print(f'PASS: {count} exact conditional marked states; {words} literal permutation word checks')
