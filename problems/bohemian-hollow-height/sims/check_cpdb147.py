#!/usr/bin/env python3
"""Independent exact CPDB11 replay and finite incidence checks, no third-party deps."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction


def matrix(n, lengths):
    return [[1 if i == j + 1 else 2 if j-i+1 in lengths else 0
             for j in range(n)] for i in range(n)]


def literal_coefficients(H):
    n = len(H)
    @lru_cache(None)
    def det(i, cols):
        if not cols:
            return (1,)
        out = [0] * (len(cols)+1)
        for p,j in enumerate(cols):
            if i != j and not H[i][j]:
                continue
            sub = det(i+1, cols[:p]+cols[p+1:])
            sign = (-1)**p
            if i == j:
                for k,v in enumerate(sub):
                    out[k+1] += sign*v
            else:
                for k,v in enumerate(sub):
                    out[k] -= sign*H[i][j]*v
        return tuple(out)
    return det(0, tuple(range(n)))


# Every composition of n is represented by one cut subset of n-1 gaps.
# Retain only nonsingleton blocks, including their 0-based start positions.
def terms(n):
    out = []
    for mask in range(1 << (n-1)):
        cuts = [0] + [i for i in range(1,n) if mask >> (i-1) & 1] + [n]
        out.append(tuple((a,b-a) for a,b in zip(cuts,cuts[1:]) if b-a>1))
    return out


def profile(t):
    return tuple(sorted(l for _,l in t))


def envelope(ts):
    out = Counter()
    for t in ts:
        if t:
            out[sum(l for _,l in t),len(t)%2] += 2**len(t)
    return out


def split4(t):
    out = []
    for i,l in t:
        out.extend(((i,2),(i+2,2)) if l==4 else ((i,l),))
    assert sum(l==4 for _,l in t)==1
    return tuple(out)


def select(ts, p):
    return [t for t in ts if profile(t)==tuple(p)]


def incidence(ts, n, length):
    return [sum((i,length) in t for t in ts) for i in range(n-length+1)]


def r9(n,ts,target):
    p4=select(ts,(2,2,2,3)); neg=select(ts,(3,3,3))
    paired=select(ts,(4,5)); p2=select(ts,(2,7))+select(ts,(3,6))
    raw=envelope(ts)[9,0]
    assert raw == 16*len(p4)+4*(len(p2)+len(paired))
    # Any absent length-two variable makes the raw bound sufficient.
    assert raw-16*min(incidence(p4,n,2)) <= target
    # With all length-two variables present, split length four into 2+2.
    images=list(map(split4,paired)); assert len(set(images))==len(images)
    assert set(images)<=set(select(ts,(2,2,5)))
    # Missing a length-three variable loses at least the negative saving.
    assert all(16*a>=8*b for a,b in zip(incidence(p4,n,3),incidence(neg,n,3)))
    assert 16*len(p4)+4*len(p2)-8*len(neg)==target
    print('r9',n,'raw',raw,'min2',min(incidence(p4,n,2)),
          'pos4',len(p4),'pos2 unpaired',len(p2),'neg333',len(neg))


def r10_n12(ts):
    n=12; target=2240
    A=select(ts,(2,2,3,3)); B=select(ts,(2,2,2,4))
    C=select(ts,(3,3,4)); D=select(ts,(2,4,4))
    all4=A+B; raw=envelope(ts)[10,0]
    assert raw==2568 and raw-16*min(incidence(all4,n,2))<=target
    # For all length-two variables present, each negative 3,3,4 term
    # pairs injectively with a positive 2,2,3,3 term. Both use the same
    # two length-three variables; positivity proves monotonicity in them.
    images=list(map(split4,C)); assert len(set(images))==len(images)
    assert set(images)<=set(A)
    weights=[16*a-8*b for a,b in zip(incidence(B,n,4),incidence(C,n,4))]
    d=incidence(D,n,4)
    base=raw-16*len(B)+sum(weights)
    assert (len(A),len(B),len(C),len(D),base)==(90,60,30,30,2328)
    assert min(weights)==40 and max(x for w,x in zip(weights,d) if w<88)==6
    # If omitted weights >=88, done; otherwise at most two omissions,
    # each eliminates <=6 of the 30 negative D terms, so >=18 remain.
    assert base-88==target and base-8*(len(D)-12)<=target
    # A stronger optional exact relaxed-mask check, with all 3s present.
    best=-1
    for mask in range(1<<(n-3)):
        has=lambda i: bool(mask>>i&1)
        v=16*len(A)+4*42+sum(w for i,w in enumerate(weights) if has(i))
        v-=8*sum(all(has(i) for i,l in t if l==4) for t in D)
        best=max(best,v)
    assert best==2096
    print('r10 n12 raw',raw,'weights',weights,'negative incidences',d,'relaxed upper',best)


def main():
    expected=[2,4,6,12,24,48,100,246,488,976,2240]
    sizes=[(2,),(2,),(2,),(2,),(2,),(2,3),(2,3,7),(2,3,7),(2,3,7),(2,3,6,7),(2,3,6,7)]
    for n,(want,L) in enumerate(zip(expected,sizes),2):
        p=literal_coefficients(matrix(n,L)); assert max(map(abs,p))==want
        if n==8: assert p==(-8,-100,-56,80,60,-12,-14,0,1)
        ts=terms(n); assert len(ts)==1<<(n-1)
        up=envelope(ts)
        exclude={(9,0)} if n==11 else {(9,0),(10,0)} if n==12 else set()
        assert max(v for k,v in up.items() if k not in exclude)<=want
        if n>=11: r9(n,ts,want)
        if n==12:r10_n12(ts)
        print(n,p,'height',want)
    R=Fraction(463,200); assert R*(R-1)**2>4
    r=Fraction(51,25); assert 1/r+sum(2/r**l for l in (2,6,10))>1
    print('PASS: literal cofactor witnesses, all partition incidences and rational rates')


if __name__=='__main__':main()
