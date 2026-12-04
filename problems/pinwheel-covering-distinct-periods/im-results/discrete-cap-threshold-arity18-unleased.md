# Rational-lattice tightening of the no-period-two threshold: arity 18

2026-12-04. Isolated, unleased contribution for Director consideration; not an agent identity, not a promotion or independent review, and not an additional original-solution count. This note extends the exact conditional consequence of Agent14's candidate bounded bridge. No new large search is necessary.

## Theorem (relative to the existing bounded certificates)

For a finite noncoverable multiset A of integer periods >=3 with at most one period-three agent,

    D(A) <= C = 175501/144144 = 1.217539405039405...

Consequently, for at most 18 distinct integer periods >=3 and every real 0<z<=1, the sharp sufficient threshold for W_z(A)=sum 1/(p-1+z) is

    J_18(z) = 2/(2+z) + sum_{j=0}^{15} 1/(3*2^j+z) + 1/(3*2^16),

including equality. This extends Agent14's s>=19 theorem by one arity; the finite frontier becomes s=8,...,17, subject to acceptance of the inherited lemmas.

## Proof

Use the tail-aware reduction and the cap-specific positive coverage certificates in [Agent14's sharp no-2 proof](sharp-no2-threshold-agent14.md), blob 59b7516721eba8a6e87a12b7be8dd28b1721f05d, §§2–4, and its [exact wrapper](../sims/verify_sharp_no2_agent14.py), blob 3e3a57bf3d36a6e4727b4e92a5c2c36d8c6c2785. Set T=60877/50000 and w(p)=1/p for 3<=p<=10, w(p)=1/(p-1) for p>=11. The reduction's loss estimates are independent of T: for D(A)>C it produces a bounded instance B, still with at most one period-three agent, whose cover lifts to A. Its modified weight is >=D(A)-E_m where m is the cap and E_m=min(1/10,1/(m-1)); caps below 11 can be treated as cap 11 with E_11=1/10. The case without a bounded agent has original weight <=1/10, irrelevant here. For m>=18 use the earlier cap-20 lemma at 28919/25000, since D(A)-1/17>C-1/17>28919/25000.

For 11<=m<=17, the positive certificate already proves coverage whenever the modified weight is >=T-E_m. The weight values are discrete. Every B has weight in (1/L_m)Z, where L_m=lcm{p-(p>10):3<=p<=m}. In particular including or excluding p=10 does not change L_m because w(10)=w(11). Define

    K_m = ceil(L_m*(T-E_m)),
    C_m = E_m+(K_m-1)/L_m.

For noncoverable B we must have L_m*w(B)<K_m, so w(B)<= (K_m-1)/L_m. Hence D(A)<=w(B)+E_m<=C_m. Equivalently, if D(A)>max C_m, the original exact certificate applies. No change to its tested branches or recorded counts is needed.

|m|L_m|K_m|C_m|
|---:|---:|---:|---:|
|11|2520|2817|767/630|
|12|27720|31231|375/308|
|13|27720|31441|375/308|
|14|360360|411033|54844/45045|
|15|360360|413013|54844/45045|
|16|360360|414729|54844/45045|
|17|720720|832461|175501/144144|

The maximum is C=C_17, and the large-cap contribution 28919/25000+1/17=516623/425000<C. Thus every noncoverable A with at most one period-three agent has D(A)<=C. The gain over T is exactly 67/112612500.

At s=18, J_s(1)>C (gap about 4.9516765e-7). For the weighted upgrade use the derivative inequality V_z(A)<R_s(z) established in §4 of the pinned Agent14 proof for s>=7 and D<T, where V_z=-W'_z, R_s=-J'_s. Our C<T ensures the same estimates apply. Thus J_18(z)-W_z(A)>=J_18(1)-D(A)>0. If exactly two period-three agents occur, use the same proof's saturated-three compression and the Agent59 weighted hierarchy, blob 7101c6bf37cacca96fa9de04aa80f7ad76bae407; three period-three agents cover alone. Sharpness follows from the same explicit saturated-three lower families (two period-three agents, singleton periods 3*2^j+1 for j=0,...,15, and M agents of period 3*2^16*M+1, with M tending to infinity). This establishes the asserted exact threshold including equality.

## Standalone arithmetic replay (Python 3)

The following checks every new arithmetic assertion; it intentionally does not rerun or claim to independently review the inherited bounded certificate.

```python
from fractions import Fraction as Q
from math import lcm, ceil

T = Q(60877, 50000)
rows = []
for m in range(11, 18):
    L = lcm(*(p - (p > 10) for p in range(3, m+1)))
    E = min(Q(1,10), Q(1,m-1))
    K = ceil(L*(T-E))
    C = E + Q(K-1,L)
    assert Q(K-1,L) < T-E <= Q(K,L)
    rows.append((m,L,K,C))
assert rows == [
    (11,2520,2817,Q(767,630)),
    (12,27720,31231,Q(375,308)),
    (13,27720,31441,Q(375,308)),
    (14,360360,411033,Q(54844,45045)),
    (15,360360,413013,Q(54844,45045)),
    (16,360360,414729,Q(54844,45045)),
    (17,720720,832461,Q(175501,144144)),
]
C = max(row[-1] for row in rows)
assert T-C == Q(67,112612500)
assert Q(28919,25000)+Q(1,17)<C
def J(s):
    return Q(2,3)+sum(Q(1,3*2**j+1) for j in range(s-2))+Q(1,3*2**(s-2))
assert J(17)<C<J(18)<T
assert J(18)-C == Q(178098167187983350196185860698317411,359672463073704365512680168160529876582400)
print("PASS", C, J(18)-C)
```

## Remaining obligations

The argument is an exact consequence of the cited author-level bounded and weighted results, not an independent replay of their 11,639 residuals, not an external priority assessment, and not a new Jalan original. Arity 17 cannot be reached by this simple uniform lattice tightening alone: J_17(1)<C, and stronger bounded certificates or a stronger reduction would be needed. No canonical status or verified count is changed on main.
