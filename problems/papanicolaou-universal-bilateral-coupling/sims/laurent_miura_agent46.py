#!/usr/bin/env python3
"""Finite exact Miura certificates for the companion all-frequency theorem.

V = delta W - W^2. The arbitrary-frequency proof reduces the exceptional
constant-plus-three-mode cases to ten primitive ratios and the two-opposite-
pair case to three. Every case is certified by H_1,H_3,H_5,H_7. Polynomial
multipliers are integral; the finder uses rational arithmetic, the checker
only exact integer arithmetic. The optional generated Lean file independently
computes coefficients using the first seven total-derivative density identities
and checks every literal integer certificate by ordinary kernel decide.
"""
import argparse
from collections import defaultdict, Counter
from fractions import Fraction
from math import gcd,lcm,factorial
from pathlib import Path
import json
import laurent_short_returns13 as core
Z=(0,0,0,0)


def cases():
    constants=[(True,p,q) for p in range(1,6) for q in range(1,7-p)
               if p!=q and gcd(p,q)==1]
    pairs=[(False,p,q) for p in range(1,6) for q in range(p+1,7-p)
           if gcd(p,q)==1 and ((p+q)%2==0 or 2*(p+q)<=6)]
    assert len(constants)==10 and pairs==[(False,1,2),(False,1,3),(False,1,5)]
    return constants+pairs


def miura_means(S,N):
    # Exponent tuples count superpotential amplitudes; the corresponding
    # Fourier frequency is exactly their dot product with S.
    e=[tuple(int(i==j) for i in range(4)) for j in range(4)]
    W=dict.fromkeys(e,1)
    w1=core.add(core.mul(W,W),{t:-s for t,s in zip(e,S) if s})
    ws=[{},w1]
    for j in range(1,N):
        p={t:-core.dot(S,t)*v for t,v in ws[j].items() if core.dot(S,t)}
        for a in range(1,j//2+1):
            b=j-a;p=core.add(p,core.mul(ws[a],ws[b]),-1 if a==b else -2)
        ws.append(p)
    H=[{t:v for t,v in w.items() if core.dot(S,t)==0} for w in ws]
    assert all(not h for j,h in enumerate(H) if j%2==0)
    assert all(sum(t)%2==0 for h in H for t in h)
    return H


def weight(j,d,Q2,Q4,Q6):
    # 24 times coefficient divided by the multinomial, for balanced multisets.
    return {(1,2):24,(3,2):12*Q2,(3,4):-24,(5,2):12*Q4,
            (5,4):-20*Q2,(5,6):48,(7,2):12*Q6,
            (7,4):-7*(Q2*Q2+2*Q4),(7,6):56*Q2,(7,8):-120}.get((j,d),0)


def small_means(S):
    H=[{} for _ in range(8)]
    for d in (2,4,6,8):
        for m in core.rows(d):
            if core.dot(S,m):continue
            c=factorial(d)
            for k in m:c//=factorial(k)
            Q2,Q4,Q6=[sum(a*s**k for a,s in zip(m,S)) for k in (2,4,6)]
            for j in range(d-1,8,2):
                v=c*weight(j,d,Q2,Q4,Q6)
                assert v%24==0,(S,j,m)
                if v:H[j][m]=v//24
    return H


def substitute(constant,h):
    if not h:return {}
    out=defaultdict(int)
    if constant:
        # W=c+a*z^p+b*z^-p+d*z^q, a=1, b=-c^2/2 from H1=0.
        K=max(t[2] for t in h)
        for (i,j,k,l),v in h.items():
            out[(i+2*k,l,0,0)] += v*(-1)**k*2**(K-k)
    else:
        # W=a*z^p+b*z^-p+c*z^q+d*z^-q, a=1, b=-cd from H1=0.
        for (i,j,k,l),v in h.items():
            out[(j+k,j+l,0,0)] += v*(-1)**j
    return {t:v for t,v in out.items() if v}


def primitive(g):
    shift=tuple(min(t[i] for t in g) for i in range(4))
    d=gcd(*g.values())
    return {tuple(t[i]-shift[i] for i in range(4)):v//d for t,v in g.items()}


def inputs(constant,p,q):
    S=(0,p,-p,q) if constant else (p,-p,q,-q)
    H=miura_means(S,7)
    assert H==small_means(S),(constant,p,q)
    assert substitute(constant,H[1])=={}
    F=[{(1,1,1,0):1,Z:-1}]  # c*d*u=1
    for h in H[1:8:2]:
        g=substitute(constant,h)
        if g:F.append(primitive(g))
    return F


def generate(constant,p,q):
    F=inputs(constant,p,q)
    C=core.find_certificate(F)
    if C is None:raise RuntimeError(f'No H7 certificate: {(constant,p,q)}')
    D=lcm(*(Fraction(v).denominator for g in C for v in g.values()))
    C=[{k:int(v*D) for k,v in g.items()} for g in C]
    assert core.check(F,C,D),(constant,p,q)
    return {'constant':constant,'p':p,'q':q,'D':D,
            'C':[[[*t,v] for t,v in sorted(g.items())] for g in C]}


def readcert(x):
    F=inputs(x['constant'],x['p'],x['q'])
    C=[{tuple(row[:4]):row[4] for row in g} for g in x['C']]
    assert all(len(g)==len(c) for g,c in zip(x['C'],C))
    assert core.check(F,C,x['D']),(x['constant'],x['p'],x['q'])
    return F,C


def verify(data):
    assert [(x['constant'],x['p'],x['q']) for x in data]==cases()
    for x in data:readcert(x)
    return Counter('constant' if x['constant'] else 'two-pair' for x in data)


def pack(t):
    assert len(t)==4 and all(isinstance(a,int) and 0<=a<64 for a in t)
    return sum(a*64**i for i,a in enumerate(t))


def poly(p):
    return '['+','.join(f'({pack(k)},{v})' for k,v in sorted(p.items(),key=lambda x:pack(x[0])))+']'


def emit_lean(data,path):
    s=[Path(__file__).with_name('LaurentMiura46.lean').read_text(),
       '\nopen LaurentMiura46\n']
    for j in range(1,8):s.append(f'#print axioms density{j}\n')
    for name in ['next_factor','fourth_factor','fourth_moments','fourth_slope_nonzero','constant_census','pair_census']:
        s.append(f'#print axioms {name}\n')
    for i,x in enumerate(data):
        F,C=readcert(x)
        assert all(all(a+b<64 for a,b in zip(u,v)) for f,c in zip(F,C) for u in f for v in c)
        s.append(f'def f{i} : List Poly := ['+','.join(poly(p) for p in F)+']\n')
        s.append(f'def c{i} : List Poly := ['+','.join(poly(p) for p in C)+']\n')
        s.append(f'theorem coeff_{i} : inputs {str(x["constant"]).lower()} {x["p"]} {x["q"]} = f{i} := by decide\n')
        s.append(f'theorem id_{i} : explicitIdentity f{i} c{i} {x["D"]} = true := by decide\n')
        s.append(f'#print axioms coeff_{i}\n#print axioms id_{i}\n')
    path.write_text(''.join(s))


def main():
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path);p.add_argument('--verify',type=Path)
    p.add_argument('--lean',type=Path);a=p.parse_args()
    data=json.loads(a.verify.read_text()) if a.verify else [generate(*case) for case in cases()]
    print('All',len(data),'integer identities verified:',dict(verify(data)))
    if a.output:a.output.write_text(json.dumps(data,separators=(',',':'))+'\n')
    if a.lean:emit_lean(data,a.lean)


if __name__=='__main__':main()
