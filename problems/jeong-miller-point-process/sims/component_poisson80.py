"""Finite exact tests of the denominator cancellation in the Palm coupling."""
from fractions import Fraction as Q
from itertools import product
import random
rng=random.Random(80)

def check(n,p,V,neighbors):
    F=[e for e in neighbors if not e&V]; N=[e for e in neighbors if e&V]
    PI=PA=PIA=PF=PIF=Q(0)
    W=Q(0)
    for bits in product([0,1],repeat=n):
        S={i for i,b in enumerate(bits) if b};w=p**len(S)*(1-p)**(n-len(S))
        i=V<=S;f=all(not e<=S for e in F);a=f and all(not e<=S for e in N)
        PI+=w*i;PA+=w*a;PIA+=w*(i and a);PF+=w*f;PIF+=w*(i and f)
        W+=w*sum(i and e<=S for e in N)
    assert PIF==PI*PF
    assert 0<=PI*PA-PIA<=W
    if PA:assert 0<=PI-PIA/PA<=W/PA

for n in range(1,8):
    for k in range(120):
        V={i for i in range(n) if rng.randrange(2)}
        neighbors=[{i for i in range(n) if rng.randrange(3)==0} for _ in range(rng.randrange(1,6))]
        check(n,rng.choice([Q(1,10),Q(1,3),Q(2,5)]),V,neighbors)
print('PASS 840 exact Palm-denominator tests')
