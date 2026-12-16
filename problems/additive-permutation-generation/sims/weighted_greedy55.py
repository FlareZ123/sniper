#!/usr/bin/env python3
"""Exact diagnostics for weighted partial-matching drift and degree identities."""
from random import Random
from fractions import Fraction

def hypergraph(q):
    r=q//2; I=range(-r,r+1)
    return {((0,x),(1,y),(2,-x-y)):max(abs(x),abs(y),abs(x+y)) for x in I for y in I if -r<=x+y<=r and max(abs(x),abs(y),abs(x+y))>0}

def check_degrees(q):
    r=q//2; d={ (j,a):0 for j in range(3) for a in range(-r,r+1) }
    for e,w in hypergraph(q).items():
        for v in e:d[v]+=w
    assert set(d.values())=={r*(r+1)}
    return len(d)

def drift_trials(q,rng):
    r=q//2; H=hypergraph(q); seen=0
    alive={(j,a) for j in range(3) for a in range(-r,r+1)}
    for t in range(q):
        if not H:break
        D={v:0 for v in alive}; W=sum(H.values())
        for e,w in H.items():
            for v in e:D[v]+=w
        # All weights here are integer r*w_e; ratios still exact.
        for v in sorted(alive):
            Wv=W-D[v]
            if Wv==0:continue
            direct=0
            for f,w in H.items():
                if v in f:continue
                direct+=w*sum(we for e,we in H.items() if v in e and set(e)&set(f))
            formula=sum(w*(sum(D[x] for x in e if x!=v)-2*w) for e,w in H.items() if v in e)
            assert direct==formula,(q,t,v,direct,formula)
            seen+=1
            R=q-t;h=Fraction((r+1)*R*R,q*q)
            M=max(abs(Fraction(D[x],r)-h) for x in alive)
            if R>=6 and M<=h/2:
                mu=Fraction(-formula,r*Wv)
                delta=Fraction((r+1)*(2*(-R)+1),q*q)
                assert abs(mu-delta)<=50*(M+1)/R
        edges=list(H); e=rng.choices(edges,weights=[H[e] for e in edges])[0]
        alive.difference_update(e)
        H={f:w for f,w in H.items() if not set(f)&set(e)}
    return seen

if __name__=='__main__':
    count=sum(check_degrees(q) for q in range(3,202,2))
    rng=Random(5502)
    trials=sum(drift_trials(q,rng) for q in range(3,22,2) for _ in range(3))
    print(f'PASS {count} exact initial weighted degrees; {trials} conditional drift identities and applicable bounds')
