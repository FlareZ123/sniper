#!/usr/bin/env python3
"""Exact scalar certificate for conditional K2,3-free quartile-four reduction.
No external dependencies. Analytic inequalities justify the unbounded tails.
"""
from fractions import Fraction as Q
from itertools import combinations

p=Q(1,5); t=1-p; u=Q(2,5)
P=Q(256,625); R=Q(7,10); K=t*t*p*P*P
beta=Q(3,25)

def F2(k):
    return 1-t**k-k*p*t**(k-1)
def tau(d):
    return min(Q(1),u/F2(d-1))
def B(k):
    return Q(1) if k<=1 else u**(k-1)*(k-(k-1)*u)
def B1(k):
    return Q(1) if k<=1 else u**(k-1)+R*(k-1)*(1-u)*u**(k-2)
def e(c):
    return p+t*B(c)-tau(c)*F2(c)
def q0(c):
    return K*max((c-1)*B1(c-2),3*B(c-3))
def qL(c,L):
    m=min(c,L+1)
    E=m*c-m*(m+1)//2
    return min(K*E*B(c-3-L),t*(c*u/Q(c-1)-B(c)))

# P=max_{k>=1} k p t^(k-1) (k=4,5), tau<=1.
assert P==4*p*t**3==5*p*t**4
assert all(k*p*t**(k-1)<=P for k in range(1,6))
assert t*Q(6,5)<1
# R bounds tau(d)*(1-t^(d-2)); d>=20 by F2(d-1)>=F2(19).
assert all(tau(d)*(1-t**(d-2))<=R for d in range(3,20))
assert u/F2(19)<=R
# Conservative nonincreasing weights, strict margin -0.15 M.
weights={3:Q(4421,10000),4:Q(2270,10000),5:Q(496,10000),6:Q(-833,10000),7:Q(-1910,10000)}
wtail=Q(-1999,10000)
for c in range(3,31):
    assert e(c)+q0(c)<weights.get(c,wtail),(c,float(e(c)+q0(c)),float(weights.get(c,wtail)))
# Tail c>=31: F2(c)>=u so gain >=u. B nonincreasing.
# q0(c) <= K max(c B(c-3),3 B(c-3)) = K*c*B(c-3)
# because B1(c-2)<=B(c-3) (discard boosted Bernoulli).
# c B(c-3)=c*u^(c-4)*((c-3)-(c-4)*u), and decreases for c>=31:
# successive ratio <= u*(c+1)/c*(c-2)/(c-3) <= u*32/31*29/28 < 1.
assert F2(31)>=u
assert u*Q(32,31)*Q(29,28)<1
assert p-u+t*B(31)+K*31*B(28)<wtail
assert list(weights.values())==sorted(weights.values(),reverse=True)
assert weights[7]>=wtail
margin=-(sum(weights.values())+3*wtail)
assert margin>Q(3,20)
# Extra low-edge charge at most beta L. L>=4 via Markov <=t*3u/2=0.48.
assert t*3*u/2==4*beta
for c in range(3,31):
    for L in range(1, min(3,c*(c-1)//2)+1):
        assert qL(c,L)<=q0(c)+beta*L,(c,L,float(qL(c,L)-q0(c)))
# c>=31, L<=3: qL<=4K*c*B(c-6) decreases (same ratio argument).
assert u*Q(32,31)*Q(26,25)<1
assert 4*K*31*B(25)<beta
# Degree-three vertices have direct charge at most K*C(v); summed C(v)=L.
# Replace their baseline 3K by K*L/M and omit their extra low-edge charges.
assert q0(3)==3*K
assert (K+beta)*Q(3,2)<margin+3*K
# Small exact graph certificate: no two disjoint edges with no extra low cross
# implies matching number <=1 when L=0; otherwise low nonisolated vertices
# form connected set of size <=L+1 and meet every edge. Exhaust all edge
# states (absent/high/low) on 5 vertices as a diagnostic only.
from itertools import product
n=5; pairs=list(combinations(range(n),2)); checked=0
for states in product(range(3),repeat=len(pairs)):
    E={e for e,s in zip(pairs,states) if s}
    low={e for e,s in zip(pairs,states) if s==2}
    if any(not (set(a)&set(b)) and not any(set(h)<=set(a+b) and h not in (a,b) for h in low) for a,b in combinations(E,2)):
        continue
    if not low:
        assert len(E)<=max(n-1,3)
    else:
        S=set().union(*(set(e) for e in low)); reached={next(iter(S))}
        while True:
            more=reached|set().union(*(set(e) for e in low if set(e)&reached))
            if more==reached: break
            reached=more
        assert reached==S and len(S)<=len(low)+1
        assert all(set(e)&S for e in E)
    checked+=1
print('PASS: exact all-degree margin',margin,'low-edge charge',beta,'structural diagnostics',checked)
