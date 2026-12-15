#!/usr/bin/env python3
"""Exact rational enumeration of the six-double-avoiding separable class."""
from itertools import permutations
from sympy.polys.fields import field
from sympy.polys.domains import QQ
import argparse
P2=tuple(permutations(range(2)));P3=tuple(permutations(range(3)))
PAT=((0,),)+P2+P3
bit={p:1<<i for i,p in enumerate(PAT)}
ONE=bit[(0,)]
ASC=bit[(0,1)];DESC=bit[(1,0)]
BAD=sum(bit[p] for p in ((1,2,0),(2,0,1),(2,1,0)))

def comp(s):
    return sum(bit[tuple(len(p)-1-x for x in p)] for p in PAT if s&bit[p])

def plus(s,t):
    if s&t&BAD:return None
    u=s|t|ASC
    if (s|t)&ASC:u|=bit[(0,1,2)]
    if s&DESC:u|=bit[(1,0,2)]
    if t&DESC:u|=bit[(0,2,1)]
    return u

def reachable():
    states=set()
    while True:
        old=states.copy()
        children={ONE}|{comp(s) for s in states}
        seq=children.copy()
        while True:
            oldseq=seq.copy()
            for s in oldseq:
                for t in children:
                    u=plus(s,t)
                    if u is not None:seq.add(u);states.add(u)
            if oldseq==seq:break
        if old==states:return tuple(sorted(states))

EXPECTED_NUM=[0,1,-10,34,-33,-51,113,3,-130,38,85,-23,-39,4,18,6]
EXPECTED_DEN=[1,-12,52,-87,-15,213,-139,-194,200,101,-127,-39,42,12,-6,-2]
EXPECTED_SERIES=[0,1,2,6,22,90,388,1696,7400,32088,138264,592668,2530336,10770980,45749504,194011576,821800996,3478085568,14711195276,62195951328]

def derive():
    K,x=field('x',QQ)
    S=set(reachable());C={ONE}|{comp(s) for s in S};U=S|C
    assert len(S)==32 and len(U)==56
    G={};F={}
    def child(t):return x if t==ONE else G.get(comp(t),K.zero)
    for card in sorted({s.bit_count() for s in U}):
        current=sorted(s for s in U if s.bit_count()==card)
        alpha={};beta={}
        for u in current:
            const=K.zero; coeff=K.one; loop=K.zero
            if u==ONE:
                alpha[u]=x;beta[u]=K.zero;continue
            for t in C:
                if t&~u:continue
                if plus(u,t)==u:
                    assert t!=u,(u,t)
                    loop+=child(t)
                for v in U:
                    if v!=u and v&~u==0 and plus(v,t)==u:
                        if t==u:coeff+=F[v]
                        else:const+=F[v]*child(t)
            alpha[u]=const/(1-loop)
            beta[u]=coeff/(1-loop)
        for u in current:
            if u not in S:continue
            v=comp(u)
            if v not in S:G[u]=alpha[u]
            elif v==u:G[u]=alpha[u]/(2-beta[u])
            else:G[u]=(alpha[u]+(beta[u]-1)*alpha[v])/(1-(beta[u]-1)*(beta[v]-1))
        for u in current:F[u]=alpha[u]+beta[u]*child(u) if u!=ONE else x
    # Verify original, unsolved recurrence independently of elimination.
    for u in U:
        total=child(u)
        for v in U:
            for t in C:
                if plus(v,t)==u:total+=F[v]*child(t)
        assert F[u]==total,u
        if u in S:assert G[u]==F[u]-child(u),u
        else:assert F[u]==child(u),u
    A=x+2*sum(G.values())
    p=sum(c*x**i for i,c in enumerate(EXPECTED_NUM))
    q=sum(c*x**i for i,c in enumerate(EXPECTED_DEN))
    assert A==p/q
    assert q==(1-x)**4*(1-x-x*x)**2*(1-2*x-3*x*x-x**3)*(1-4*x-2*x*x+4*x**3+2*x**4)
    assert p.numer.gcd(q.numer).degree()==0
    return S,C,U,G,F,A

def coeffs(n):
    a=[]
    for j in range(n+1):
        c=EXPECTED_NUM[j] if j<len(EXPECTED_NUM) else 0
        a.append(c-sum(EXPECTED_DEN[i]*a[j-i] for i in range(1,min(j+1,len(EXPECTED_DEN)))))
    return a

def direct_census(n):
    from separable_interval_obstructions83 import sep,downset,combine
    bad={combine(p,p,'+') for p in ((1,2,0),(2,0,1),(2,1,0))}
    bad|={tuple(len(p)-1-x for x in p) for p in list(bad)}
    a=coeffs(n)
    for k in range(1,n+1):
        c=sum(not bool(bad & downset(t)) for t in sep(k))
        assert c==a[k],(k,c,a[k]);print('direct',k,c,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--direct',type=int,default=8);a=ap.parse_args()
    S,C,U,G,F,A=derive()
    print('positive-root states',len(S), 'all sequence states',len(U))
    assert coeffs(19)==EXPECTED_SERIES
    print('numerator',EXPECTED_NUM);print('denominator',EXPECTED_DEN)
    print('coefficients',coeffs(19));print('rational recurrence identities PASS')
    direct_census(a.direct)
    print('PASS')
