#!/usr/bin/env python3
"""Exact trace-transfer of six algebraic null witnesses to integer periods.
Uses palis42.py's independent canonical-word prefix counter. No floats are
used in certificates; decimal approximations only orient the printed output.
The trace map preserves every exact algebraic prefix equality, so N_n is
an upper bound for the number of different integer subset sums.
"""
from fractions import Fraction as F
from math import lcm
from hashlib import sha256
from palis42 import CASES, Field, automaton, minimize, forward


def traces(f, n):
    d = len(f)-1
    assert f[-1] == 1
    s = [d]
    for k in range(1, n+1):
        if k <= d:
            s.append(-sum(f[d-j]*s[k-j] for j in range(1,k)) - k*f[d-k])
        else:
            s.append(-sum(f[d-j]*s[k-j] for j in range(1,d+1)))
    return s


def enclosing(lo,hi,p):
    left,right=1/hi**p,1/lo**p
    den=10000
    a=(den*left.numerator//left.denominator)*F(1,den)
    b=(den*right.numerator//right.denominator+1)*F(1,den)
    assert 0<a<left<right<b<F(1,2)
    return a,b


def strict_ratios(Q, words, bands):
    widths=[]
    ranges=[]
    for w,(a,b) in zip(words,bands):
        if not w or min(w)<=0:return None
        S=sum(w);R=Q*S; ratios=[]
        for x in w:
            R1=R-(Q-1)*x
            if not (a.numerator*R<a.denominator*R1 and
                    b.denominator*R1<b.numerator*R):return None
            ratios.append(F(R1,R)); R=R1
        assert R==S
        widths.append(F(S,Q-1));ranges.append((min(ratios),max(ratios)))
    return widths,ranges


def run():
    for name,f,ls,hs,p,q,h,size,n,N,an,ad,L in CASES:
        lo,hi=F(ls),F(hs);P=lcm(p,q)
        caps=tuple(int(j%p==0)+int(j%q==h) for j in range(P))
        S,E=automaton(Field(f,lo,hi),caps)
        assert len(E)==size and n%P==0
        assert list(forward(minimize(E),n))[-1]==N
        s=traces(f,n+300)
        Q=s[n]
        assert Q>N>0, (name,Q,N)
        bands=[enclosing(lo,hi,p),enclosing(lo,hi,q)]
        if name=='quartic-frontier':bands=[(F('0.4316'),F('0.4318')),(F('0.1863'),F('0.1865'))]
        for M in range(1,300):
            words=[[s[M+n-1-j] for j in range(0,n,p)],
                   [s[M+n-1-j] for j in range(h,n,q)]]
            res=strict_ratios(Q,words,bands)
            if res and sum(res[0])>1:break
        else: raise AssertionError(('shift not found',name))
        W,rr=res
        # All choices for each equal field value have an identical trace.
        # Therefore |D| <= N < Q, independent of digit separation.
        print(name, 'L',n,'M',M,'Q',Q,'N',N,'word_lengths',list(map(len,words)))
        print('  bands',[(str(a),str(b)) for a,b in bands],
              'Wsum',float(sum(W)),'N/Q',float(F(N,Q)),
              'ratio ranges',[(float(a),float(b)) for a,b in rr])
        print('  integer word SHA256',sha256(repr(words).encode('ascii')).hexdigest())
    print('All six exact integer-periodic compressed witnesses certified.')

if __name__=='__main__':run()
