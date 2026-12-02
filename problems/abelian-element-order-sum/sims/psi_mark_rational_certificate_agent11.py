#!/usr/bin/env python3
"""Exact verifier for compressed rational mark certificates; P*C_A=Q*C_B.
JSON P,Q are ascending integer coefficients; A,B each have first (integer/null),
runs ([[gap,count],...]), tail (gap/null). No expansion of long small-gap runs.
"""
from bisect import bisect_right
from fractions import Fraction
import argparse
import json
from math import lcm
from pathlib import Path


def require(ok, message):
    if not ok:
        raise ValueError(message)


def trim(a):
    a = list(a)
    while a and not a[-1]:
        a.pop()
    return a


def coprime(a, b):
    a, b = list(map(Fraction, a)), list(map(Fraction, b))
    while b:
        while len(a) >= len(b):
            c = a[-1] / b[-1]
            j = len(a) - len(b)
            for i, t in enumerate(b):
                a[i+j] -= c*t
            a = trim(a)
        a, b = b, a
    return len(a) == 1


def isint(x):
    return type(x) is int


class MarkStream:
    """Disjoint half-open segments (start, end, period, one residue or None)."""
    def __init__(self, word, d):
        self.parts = []
        self.starts = []
        self.T = T = 4*d+4
        first = word.get('first')
        runs = word.get('runs', [])
        tail = word.get('tail')
        require(isinstance(runs, list), 'runs must be a list')
        if first is None:
            require(not runs and tail is None, 'empty word has no runs or tail')
            self.add(0, None, 1, None)
            return
        require(isint(first) and first >= 1, 'positive integer first mark')
        require(len(runs) <= T + 4*d+8, 'too many distinct runs')
        self.add(0, first, 1, None)
        self.add(first, first+1, 1, 0)
        pos = first+1
        prev = None
        large_count = int(first > T)
        for pair in runs:
            require(isinstance(pair, list) and len(pair)==2, 'run [gap,count]')
            g, count = pair
            require(isint(g) and isint(count) and count >= 1, 'integer run and positive count')
            require(g >= first+1 and (prev is None or g > prev), 'first-gap/monotonicity violation')
            prev = g
            if g <= T:
                self.add(pos, pos+g*count, g, g-1)
                pos += g*count
            else:
                large_count += count
                require(large_count <= 4*d+8, 'too many large marks for degree bound')
                for _ in range(count):
                    self.add(pos, pos+g-1, 1, None)
                    self.add(pos+g-1, pos+g, 1, 0)
                    pos += g
        if tail is None:
            self.add(pos, None, 1, None)
        else:
            require(isint(tail) and first+1 <= tail <= 2*d, 'tail period bound')
            require(prev is None or tail >= prev, 'decreasing tail gap')
            self.add(pos, None, tail, tail-1)

    def add(self, start, end, period, residue):
        if start == end:
            return
        self.starts.append(start)
        self.parts.append((start, end, period, residue))

    def period(self, n):
        if n < 0:
            return 1
        return self.parts[bisect_right(self.starts, n)-1][2]

    def bit(self, n):
        if n < 0:
            return 0
        start, end, g, r = self.parts[bisect_right(self.starts, n)-1]
        return int(r is not None and (n-start) % g == r)


def verify(cert, check_gcd=True):
    P, Q = cert['P'], cert['Q']
    require(isinstance(P,list) and isinstance(Q,list) and P and Q, 'nonempty coefficient lists')
    require(all(isint(t) for t in P+Q), 'integer polynomial coefficients')
    P, Q = trim(P), trim(Q)
    require(P and Q and P[0] == Q[0] == 1 and P != Q, 'distinct normalized polynomials')
    if check_gcd:
        require(coprime(P,Q), 'P and Q are not reduced')
    d = max(len(P),len(Q))-1
    require(d >= 1, 'positive degree')
    A, B = MarkStream(cert['A'],d), MarkStream(cert['B'],d)
    P += [0]*(d+1-len(P)); Q += [0]*(d+1-len(Q))
    rhs=[]; r=0
    for p,q in zip(P,Q):
        r+=p-q; rhs.append(r)
    boundaries=set(range(d+2))
    for st in A.starts+B.starts:
        boundaries.update(st+j for j in range(d+1))
    boundaries=sorted(boundaries)
    checks=0
    for i, lo in enumerate(boundaries):
        hi=boundaries[i+1] if i+1<len(boundaries) else None
        periods={1}|{W.period(lo-j) for W in (A,B) for j in range(d+1)}
        D=min(sum(periods),lcm(*periods))
        count=D if hi is None else min(D,hi-lo)
        for n in range(lo,lo+count):
            lhs=sum(P[j]*A.bit(n-j)-Q[j]*B.bit(n-j) for j in range(d+1))
            expected=rhs[min(n,d)]
            checks+=1
            if lhs != expected:
                return False, {'degree':d,'checks':checks,'bad_index':n,'lhs':lhs,'rhs':expected}
    return True, {'degree':d,'checks':checks,'cells':len(boundaries)}


def from_marks(marks, tail=None):
    if not marks:
        return {'first':None,'runs':[],'tail':None}
    runs=[]
    for a,b in zip(marks,marks[1:]):
        g=b-a
        if runs and runs[-1][0]==g:
            runs[-1][1]+=1
        else:
            runs.append([g,1])
    return {'first':marks[0],'runs':runs,'tail':tail}


def explicit_c_numerator(marks, tail=None):
    # Independent test construction, not used by compressed verification.
    if tail is None:
        D=[1,-1]
        N=[0]*(max(marks,default=0)+2)
        N[0]=1
        for m in marks:
            N[m]-=1;N[m+1]+=1
        return trim(N),D
    t=marks[-1]
    N=[0]*max(t+1,(max(marks[:-1],default=0)+tail+1),tail)
    for i in range(tail): N[i]+=1
    for m in marks[:-1]: N[m]-=1;N[m+tail]+=1
    N[t]-=1
    return trim(N),[1]+[0]*(tail-1)+[-1]


def selftest():
    c={'P':[1],'Q':[1,1],'A':from_marks([]),'B':from_marks([1],2)}
    assert verify(c)[0]
    c['B']['runs']=[[2,10**100]]
    ok,stats=verify(c); assert ok and stats['checks']<1000
    print('HUGE_PERIODIC_WITNESS',stats)
    c['B']['tail']=None
    ok,stats=verify(c); assert not ok and stats['bad_index']>10**100
    print('HUGE_FINITE_REJECTION',stats)
    import random
    import sympy as sp
    z=sp.Symbol('z')
    rng=random.Random(112)
    def word():
        if rng.randrange(8)==0: return [],None
        marks=[rng.randint(1,5)]
        g=marks[0]+1
        for _ in range(rng.randrange(6)):
            g+=rng.randrange(4)
            marks.append(marks[-1]+g)
        tail=g+rng.randrange(3) if rng.randrange(2) else None
        return marks,tail
    def poly(a):return sum(c*z**i for i,c in enumerate(a))
    def coeff(f):
        p=sp.Poly(f,z)
        return [int(p.nth(i)) for i in range(p.degree()+1)]
    passed=0
    for _ in range(150):
        am,at=word();bm,bt=word()
        if (am,at)==(bm,bt):continue
        an,ad=explicit_c_numerator(am,at);bn,bd=explicit_c_numerator(bm,bt)
        q,p=sp.fraction(sp.cancel(poly(an)*poly(bd)/(poly(ad)*poly(bn))))
        if sp.expand(q-p)==0:continue
        p=p/p.subs(z,0);q=q/q.subs(z,0)
        cert={'P':coeff(p),'Q':coeff(q),'A':from_marks(am,at),'B':from_marks(bm,bt)}
        ok,stats=verify(cert)
        assert ok,(cert,stats)
        passed+=1
    print('EXACT_RANDOM_RATIONAL_WITNESSES',passed)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('certificate',nargs='?',type=Path)
    ap.add_argument('--selftest',action='store_true')
    args=ap.parse_args()
    if args.selftest:selftest()
    elif args.certificate:
        try:
            ok,stats=verify(json.loads(args.certificate.read_text()))
            print('PASS' if ok else 'FAIL',json.dumps(stats,sort_keys=True))
            raise SystemExit(0 if ok else 1)
        except (ValueError,KeyError,TypeError) as e:
            print('FAIL',str(e));raise SystemExit(1)
    else:ap.error('supply a certificate or --selftest')


if __name__=='__main__':main()
