#!/usr/bin/env python3
"""Finite arithmetic for the all-order four-prime short-arc theorem."""
from check_three_prime59 import R,rot
from check_roots210_weights59 import arc_weights

D={v for v,bs in R.items() if any(b&3==3 for b in bs)}
zero=(0,0)
sub=lambda a,b:(a[0]-b[0],a[1]-b[1])

assert D=={(-1,1),(-1,2),(0,0),(0,1),(0,2),(1,-1),(1,0),(1,1),(2,-1),(2,0)}
assert {b for b in R[zero] if b&3==3}=={27,63}
phases=[{rot(v,k) for v in D} for k in range(6)]
opp=[{sub(x,y) for x in phases[(k+3)%6] for y in phases[k]} for k in range(6)]
for j in range(6):
    for step in (1,-1):
        idx=[(j+step*t)%6 for t in range(5)]
        assert set.intersection(*(phases[i] for i in idx))=={zero}
        assert set.intersection(*(opp[i] for i in idx))=={zero}

# p=5,q=11, row step 3q mod p. All columns, including wraparound.
p,q=5,11; L=p*q;u=pow(L,-1,6)
I={(i%p,i%q):i for i in range(L)}
allowed=[]
for a in range(p):
    c=(a+3*q)%p
    E=set.intersection(*[{sub(x,y) for x in phases[u*I[c,b]%6] for y in phases[u*I[a,b]%6]} for b in range(q)])
    allowed.append(E)
assert allowed==[{zero},{zero},{zero,(0,-1)},{zero,(1,-1)},{zero,(1,0)}]
assert all(x>=0 and y<=0 for E in allowed for x,y in E)
print('Four-prime arc: five-phase and (5,11) exceptional tables verified exactly.')
print('Only rad(n)=210 permits odd weight and full initial n/3 among orders with exactly four primes.')

if __name__=='__main__':
    arc_weights()
