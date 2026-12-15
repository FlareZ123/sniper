#!/usr/bin/env python3
"""Exact finite certificate for the step-two AP sharp boundary theorem.

Only Python's standard library. See ordinary-mixed-gap-finite-sharp-agent126.md
for the analytic reduction and completeness of the forest enumeration.
Usage: python mixed_gap_finite_sharp_agent126.py [first_k [last_k]]
Default covers every residual size 4..25.
"""
from fractions import Fraction as F
from math import lcm, isqrt
from collections import Counter
import sys

# Analytic endpoint inequalities (monotonicity in the proof).
assert F(8*26*27, 3*25**2) < 3
assert 4*25**3 > 9*26**2
assert F(1,79) > F(1,125)+F(1,15625)
assert F(6*65,66*67) <= F(4,45)
assert F(1,9)+F(62,5)**2/40 < 4
assert F(1,3)+F(1,5) > F(1,2)


def patterns(k):
    L = lcm(*range(1,k+1))
    threshold = F(8*k*(k+1),3*(k-1)**2)
    limit = (threshold*L).__ceil__()
    bound = isqrt((2*k*threshold).__ceil__()-1)
    opts = [(m,z) for m in range(1,k+1)
            for z in range(-bound,bound+1) if z%2 and m*abs(z)<=bound]

    def rec(ms,zs,cs,used,l0,s0,l1,s1,cost):
        if used==k:
            total=cost+s0*s0*(L//l0)+s1*s1*(L//l1)
            if total<limit:
                yield tuple(ms),tuple(zs),tuple(cs),F(total,L)
            return
        prev=zs[-1]
        for m,z in opts:
            if used+m>k: continue
            x=m*z
            # c=0: parity 0 continues, parity 1 closes; z must increase.
            if z>prev:
                c=cost+s1*s1*(L//l1)
                if c+L<limit:
                    yield from rec(ms+[m],zs+[z],cs+[0],used+m,l0+m,s0+x,m,x,c)
            # c=1: parity 1 continues, parity 0 closes; z must decrease.
            if z<prev:
                c=cost+s0*s0*(L//l0)
                if c+L<limit:
                    yield from rec(ms+[m],zs+[z],cs+[1],used+m,m,x,l1+m,s1+x,c)
            # c=2: neither continues; close both current components.
            c=cost+s0*s0*(L//l0)+s1*s1*(L//l1)
            if c+L<limit:
                yield from rec(ms+[m],zs+[z],cs+[2],used+m,m,x,m,x,c)

    for m,z in opts:
        # Translation exchanges parities. The first common block is a leaf.
        if z>=0 or m*z*z>=threshold: continue
        yield from rec([m],[z],[],m,m,m*z,m,m*z,0)


def stats(ms,zs,cs,T):
    k=sum(ms); cuts=[]; j=0; extra0=extra1=0
    for i,c in enumerate(cs):
        j+=ms[i]
        w=F(ms[i]+ms[i+1],2); diff=(zs[i+1]-zs[i])//2
        if c<2: cuts.append((j,w))
        if c==0: extra1+=diff
        elif c==1: extra0-=diff
        else:
            extra0+=1+max(0,-diff); extra1+=1+max(0,diff)
    C2=4*sum(w*v*(min(j,l)-F(j*l,k)) for j,w in cuts for l,v in cuts)
    C2+=F(sum(m**3 for m in ms)-k,3)
    Q=[]; Tcheck=F(0)
    for p in (0,1):
        comps=[[0]]
        for i,c in enumerate(cs):
            if c==p: comps[-1].append(i+1)
            else: comps.append([i+1])
        q=[F(0)]*k; pos=[0]
        for m in ms: pos.append(pos[-1]+m)
        for comp in comps:
            mass=sum(ms[i]*zs[i] for i in comp)
            size=sum(ms[i] for i in comp)
            avg=F(mass,size)
            Tcheck+=F(mass*mass,size)
            for i in comp: q[pos[i]:pos[i+1]]=[avg]*ms[i]
        Q.append(q)
    assert T==Tcheck
    A=abs(sum(w*sum(Q[0][i]-Q[1][i] for i in range(j)) for j,w in cuts))
    off=max(2*extra0,zs[0]+2*extra1)-min(0,zs[0])
    assert off>=1 and C2<=F(k*(k*k-1),3)
    return C2,A,off


def cert(a,k,T,C2,A,off):
    n=2*a*(k-1)+off
    Fa2=F(a*(a*a-1),12); h2=F(6*(a-1),a*(a+1)); B2=2*h2*A*A/T
    r=F(n**3)*T/(192*Fa2)-C2-B2
    return r>0 and r*r>4*C2*B2


# The entire residual list is reproducible and fixed, not a random search.
EXPECTED=(23,24,28,40,30,54,75,103,165,266,133,214,342,174,244,347,494,710,101,111,122,133)

def main(first=4,last=25):
    totals=Counter()
    for k in range(first,last+1):
        counts=Counter()
        for ms,zs,cs,T in patterns(k):
            counts['patterns']+=1
            # T=2 odd-gap theorem; matching graphs; genuinely empty parity.
            if T==2 or (0 not in cs and 1 not in cs) or (
                    all(m==1 for m in ms) and (0 not in cs or 1 not in cs)):
                counts['prior_analytic_patterns']+=1
                continue
            C2,A,off=stats(ms,zs,cs,T)
            for a in range(max(abs(z) for z in zs)+1,66):
                if cert(a,k,T,C2,A,off):
                    counts['two_witness_cases']+=1
                else:
                    assert (ms,zs,cs,T,C2,A,off)==((1,2,1),(-1,1,-1),(0,1),F(8,3),20,4,3), (k,a,ms,zs,cs,T)
                    assert 4<=a<=21
                    counts['reflection_cases']+=1
        assert counts['patterns']==EXPECTED[k-4], (k,counts)
        assert counts['reflection_cases']==(18 if k==4 else 0)
        totals.update(counts)
        print(k,dict(counts),flush=True)
    print('PASS',dict(totals),flush=True)

if __name__=='__main__':
    main(*map(int,sys.argv[1:]))
