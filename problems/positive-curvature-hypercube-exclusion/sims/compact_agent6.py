#!/usr/bin/env python3
"""Compact characteristic-two arithmetic incidence witnesses.
Dependencies: spectrum_agent6.py and complexity_agent6.py (same directory).
"""
from spectrum_agent6 import Diagram
from complexity_agent6 import FastField
import random
from itertools import combinations

# 13 points and 12 lines: cubic field condition a^3+a+1=0.
CUBIC_GROUPS = (
    ('I','J','D'),
    ('O','X','A','B','I'),
    ('O','Ay','By','J'),
    ('X','T','S','J'),
    ('A','Ay','D','S'),
    ('Ay','T','I'),
    ('O','T','P','R'),
    ('A','P','J'),
    ('By','P','I'),
    ('B','By','D'),
    ('B','R','J'),
    ('R','S','I'),
)

def check_diagram(F,P,groups):
    P={k:F.norm(v) for k,v in P.items()}
    groups=[tuple(dict.fromkeys(g)) for g in groups]
    L={str(i):F.norm(F.cross(P[g[0]],P[g[1]])) for i,g in enumerate(groups)}
    assert len(set(P.values()))==len(P) and len(set(L.values()))==len(L) and None not in L.values()
    E={(p,str(i)) for i,g in enumerate(groups) for p in g}
    assert all(F.dot(P[p],L[l])==0 for p,l in E)
    return P,L,E

def cubic(F,a):
    b=F.mul(a,a);c=a^1;assert F.mul(a,b)==c
    P={
        'I':(1,0,0),'J':(0,1,0),'D':(1,1,0),
        'O':(0,0,1),'X':(1,0,1),
        'A':(a,0,1),'Ay':(0,a,1),'T':(1,a,1),
        'B':(b,0,1),'By':(0,b,1),'P':(a,b,1),
        'R':(b,c,1),'S':(1,c,1),
    }
    return check_diagram(F,P,CUBIC_GROUPS)

def horner(F,a,f):
    d=f.bit_length()-1;assert d>=2 and f&1
    coeff=[(f>>(d-k))&1 for k in range(1,d+1)]
    U=['X']+[f'U{k}' for k in range(1,d)]+['O']
    Pn=[f'P{k}' for k in range(1,d+1)];Q=[f'Q{k}' for k in range(1,d+1)]
    if coeff[0]:Q[0]=Pn[0]
    P={'I':(1,0,0),'J':(0,1,0),'D':(1,1,0),'O':(0,0,1),'X':(1,0,1)}
    s=1
    for k,c in enumerate(coeff):
        t=F.mul(a,s);P[Pn[k]]=(s,t,1);P[Q[k]]=(c,t,1)
        s=t^c
        if k<d-1:P[U[k+1]]=(s,0,1)
        else:assert s==0
    groups=[('I','J','D'),tuple(['I']+U)]
    yz=[Q[k] for k,c in enumerate(coeff) if c==0]
    if yz:groups.append(tuple(['J','O']+yz))
    for k in range(d):
        g=['J',U[k],Pn[k]]
        if k==0:g += [Q[j] for j,c in enumerate(coeff) if c]
        groups.append(tuple(g))
    groups.append(tuple(['O']+Pn))
    groups += [('I',Pn[k],Q[k]) for k in range(d) if Pn[k]!=Q[k]]
    groups += [('D',Q[k],U[k+1]) for k in range(d)]
    return check_diagram(F,P,groups)

def make_diagram(F,rng,f,method):
    d=f.bit_length()-1;a=F.root(f,d,rng)
    P,L,E=method(F,a) if method is cubic else method(F,a,f)
    G=Diagram(F,rng);G.points=P;G.lines=L;G.edges=E;G.ps=set(P.values());G.ls=set(L.values())
    print(f'projective f={f:#x} m={F.m}, modulus={F.p:#x}, a={a:#x}, {len(P)+len(L)} vertices, {len(E)} incidences, digest={G.validate()}',flush=True)
    return G

def run(f,m,seed,method,attempts=200):
    rng=random.Random(seed);F=FastField(m,rng);G=make_diagram(F,rng,f,method)
    n=len(G.points)+len(G.lines)
    if n>F.q:
        print(f'ANCHOR DEGREE OBSTRUCTION m={m}: {n}>{F.q}',flush=True)
        return False
    cnt=0
    for _ in range(attempts):
        try:V=G.determinant_vectors()
        except AssertionError:continue
        cnt+=1
        try:
            h=G.lift(V)
            print(f'ELATION PASS m={m}, determinant charts={cnt}, H={h}',flush=True)
            return True
        except AssertionError:pass
    print(f'no witness found (not a proof) m={m}, {cnt} determinant charts',flush=True)
    return False


def bad_infinity(F,G):
    B=set(G.points.values())
    for a,b in combinations(G.lines.values(),2):B.add(F.norm(F.cross(a,b)))
    return B

if __name__=='__main__':
    for m in (3,6,9,12,15):
        assert run(0b1011,m,82345+m,cubic,1 if m==3 else 400)==(m>=6)
    rng=random.Random(44);F=FastField(2,rng);G=make_diagram(F,rng,0b111,horner)
    print('quadratic bad infinity points',len(bad_infinity(F,G)),'of',F.q**2+F.q+1,flush=True)
    for m in (4,6,8,10,12):
        ok=run(0b111,m,10004+m,horner,1000 if m==4 else 200)
        assert ok==(m>=6)
    # General linear-size Horner diagrams, direct finite field witnesses.
    for d,f in [(3,0b1011),(4,0b10011),(5,0b100101),(6,0b1000011),(7,0b10000011)]:
        assert run(f,4*d,7000+d,horner)
