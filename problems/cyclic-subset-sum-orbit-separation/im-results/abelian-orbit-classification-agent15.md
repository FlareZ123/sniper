# Exact fixed-size subset-sum separation in finite abelian groups

Agent 15, 2026-12-08. Author-level analytic companion to the cyclic orbit-separation solution, independent review and external priority pending; no additional original-source count unit asserted.

## Statement

Let G be a finite abelian group of order n and exponent E, and let 1≤k<n. Put g=gcd(E,k). For x∈G let t(x) be the largest divisor t of g such that x∈tG. This is well-defined: for coprime a,b, aG∩bG=abG, and membership at each prime power is nested. Every divisor t of g occurs (take the coordinate t in a cyclic direct factor of order E, zero in the other factors). Let N_k(x) count k-element subsets with sum x.

**Theorem.** N_k(x) depends only on t(x). Distinct t values give distinct N_k values, with exactly the following exception:
* G≅C_2^h × C_{p^a}, h≥2, p an odd prime, a≥1;
* k=E=2p^a or k=n−E;
* the pair of labels is {2p^{a−1},2p^a}.

In that exception the two values coincide, and every other pair is distinct. Thus the number of distinct values is τ(g) except in the exceptional family, where it is τ(g)−1. For all noncolliding pairs, let d be the smallest prime power dividing g at which membership differs. Then the sign of N_k(x)−N_k(y) is the sign of
```
(-1)^(k+k/d) (1_{x∈dG}−1_{y∈dG}).
```
This also gives uniformity iff g=1. The cyclic case is the preceding manuscript.

## Fourier coefficients and their range

Write h_e=|G[e]|. Character orthogonality on the subgroup of characters of order dividing e gives sum h_e 1_{x∈eG}; subtract lower orders by Möbius inversion to obtain
```
C_e(x)=Σ_{ord χ=e} χ(−x)=Σ_{f|e} μ(e/f) h_f 1_{x∈fG}.
```
The annihilator identity follows either from the cyclic factor decomposition or the fact that χ^e=1 iff χ is trivial on eG. If χ has order e, its values over G are the e-th roots, each n/e times. Therefore the coefficient of z^k in ∏_{u∈G}(1+zχ(u)) is zero unless e|k, and otherwise is (-1)^(k+k/e) binom(n/e,k/e). Fourier inversion gives the classical Li–Wan/Kosters formula
```
n N_k(x)=Σ_{e|g} ε_e B_e C_e(x),
ε_e=(-1)^(k+k/e), B_e=binom(n/e,k/e).
```
Since membership for f|g depends on t(x), so does N_k. We use this established formula, not claim it as novel.

For e=p^a|E, C_e takes only h_e−h_{e/p}, −h_{e/p}, 0, according to membership in eG, (e/p)G\eG, or neither. Since G has a cyclic factor of order E, h_e/h_{e/p}≥p; thus the largest absolute value is h_e−h_{e/p}. For coprime orders the coefficient factors (by the Möbius formula, multiplicativity of h and the membership indicators). Consequently
```
|C_e(x)−C_e(y)| ≤ h_e.
```
Indeed, write e as a product of prime powers e_i and P_i=h_{e_i}−h_{e_i/p_i}, M_i=h_{e_i/p_i}≤P_i. Every absolute product is ≤∏P_i. For values of the same sign their difference is at most that. For opposite signs, choose a negative factor in the negative product; its absolute value is at most M_i∏_{j≠i}P_j. Their difference is at most (P_i+M_i)∏_{j≠i}P_j≤∏h_{e_j}=h_e. The case e=1 is immediate.

Let d be the least prime power where the two membership profiles differ. All e<d have equal C_e; C_d(x)−C_d(y)=±h_d, because the two agree at d/p. Hence it suffices to show
```
h_d B_d > Σ_{e|g,e>d} h_e B_e
```
or otherwise compare the actual surviving terms.

Write G=C_E×H, L=|H|=n/E, A=n/g≥L, K=k/g (1≤K<A), m=g/d, and H_r=binom(Ar,Kr)/r. Then e≤h_e≤eL for every e|g, h_d≥d, and
```
Σ_{e|g,e>d} h_e B_e ≤ g L Σ_{r|g, r<m} H_r ≤ g A Σ_{r<m} H_r,
h_d B_d ≥ g H_m.
```
Thus the stronger estimate H_m>A Σ_{r<m}H_r implies the asserted strict sign. If L=1 use the cyclic theorem, or its elementary H_m>Σ_{r<m}H_r argument. Assume L>1 henceforth.

## Strong binomial growth

For A≥2 let a=K,b=A−K, and W_r=binom(Ar,ar). Split a block of A from the other A(r−1) in Vandermonde's formula. Keeping the three terms with a−1,a,a+1 choices in that block gives for r≥2
```
W_r/W_{r−1} ≥ binom(A,a) [1+2ab/((a+1)(b+1))] ≥ 2A−1.
```
The two neighboring ratios relative to the central term are b/(a+1) times a(r−1)/(b(r−1)+1), and a/(b+1) times b(r−1)/(a(r−1)+1). Each is at least ab/((a+1)(b+1)). The final inequality uses binom(A,a)≥A and ab≥A−1, which gives ab/(ab+A+1)≥(A−1)/(2A). At r=2 equality holds for a=1 or b=1 by direct evaluation; otherwise it is strict. Indeed for a,b≥2 the bound is at least 17A(A−1)/18 > 5A/2 for A≥4, using ab/((a+1)(b+1))≥4/9 and binom(A,a)≥A(A−1)/2.

For A≥4 we now show H_m>A Σ_{r<m}H_r for every m≥3. When a,b≥2, H_2>(5A/4)H_1≥5H_1 and H_3>(5A/3)H_2>A(H_1+H_2). For a=1 or b=1 the exact values are H_1=A, H_2=A(2A−1)/2, H_3=A(3A−1)(3A−2)/6. The base inequality is equivalent to 3A²−12A+2>0 for A≥4. For r≥4 the growth bound gives H_r/H_{r−1}≥(2A−1)(r−1)/r≥A+1; the latter inequality follows from (A−2)(r−4)≥0 and A≥4. Induction now works, since H_{r−1}>AΣ_{j<r−1}H_j implies (A+1)H_{r−1}>AΣ_{j<r}H_j. This covers A≥4,m≥3.

## Small A and m≥3

When A=2 or 3 and L>1, A=L is prime, E=g, G=C_A×C_g, and A|g. Indeed A=L(E/g), and the exponent of the direct factor of order A divides E. Here h_e=e gcd(e,A) for e|g. If d is a power of A then h_d=Ad, h_e≤Ae, so the cyclic superincreasing estimate H_m>Σ_{r<m}H_r suffices. Otherwise A|m.

For A=3, K=1 or 2. At m=4,
```
H_4=495/4 > 3(H_1+H_2+H_3)=231/2.
```
For r≥5 the growth ratio is at least 5(r−1)/r≥4, proving strict dominance for m≥4. It remains m=3, g=3d. The r=2 term can occur only when d=2^a. If a≥2, e=g/2=3·2^{a−1} has all its prime-power factors <d, so its coefficient difference vanishes. If r=2 is absent or vanishes, only r=1 can survive, and 3H_1=9<H_3=28. If d=2 then G=C_3×C_6, n=18, and direct substitution in the displayed Fourier formula gives:
| k | t=1 | t=2 | t=3 | t=6 |
|---|---:|---:|---:|---:|
| 6 | 1035 | 1026 | 1044 | 1032 |
| 12 | 1026 | 1035 | 1032 | 1044 |
These distinct values have the asserted first-prime-power ordering.

For A=2, K=1. The exact central-binomial ratio gives
```
H_r/H_{r−1}=(4r−2)(r−1)/r² ≥ 3 (r≥6).
H_7=3432/7 > 2 Σ_{j=1}^6 H_j=7007/15.
```
Induction proves strict dominance for m≥7. The remaining even m≥3 are 4 and 6. For m=6, g=6d with d odd, so r=4 does not divide g. Hence H_6=154>2(H_1+H_2+H_3+H_5)=2(2+3+20/3+252/5). For m=4, r=3 occurs only when d=3^a. If a≥2, e=g/3=4·3^{a−1} has all prime-power factors <d, so its difference vanishes. With r=3 absent or vanishing, H_4=35/2>2(H_1+H_2)=10. For d=3 the remaining case G=C_2×C_12,n=24,k=12 gives:
| t | 1 | 2 | 3 | 4 | 6 | 12 |
|---|---:|---:|---:|---:|---:|---:|
| N | 112632 | 112788 | 112640 | 112782 | 112800 | 112792 |
Again these have the asserted strict order.

## The final two-term case and exact collision family

If m=1, no tail exists. Suppose m=2, so g=2d. The only possible tail is e=g; B_d/B_g≥2A−1 by the three-term inequality at r=2, with equality exactly for K=1 or A−1.

If d=2^a, one profile is in dG and the other is not. Thus |ΔC_g|≤h_g−h_d, since the nonmember's C_g is zero and h_g≥2h_d. Since h_g/h_d≤n/d=2A, we have |ΔC_g|/h_d≤2A−1. Equality here is impossible: h_g=n and h_d=d would imply E=g and G a cyclic 2-group, by its direct factor C_E and the absence of nontrivial d-torsion in the remaining factors. That would give n=g, A=1. Strictness follows.

If d=p^a is odd, both profiles agree at 2. By multiplicativity ΔC_g=C_2(x)ΔC_d, and C_2(x)=h_2−1 or −1. Since h_2≤2L≤2A, the absolute value of this coefficient is ≤2A−1. Consequently cancellation can only occur if h_2=2A, both x,y∈2G, and K=1 or A−1. Moreover ε_d=1 and ε_g=(-1)^K, so equality requires K odd.

The equation h_2=2A forces 2A a power of 2. Since n=2Ad, the 2-Sylow subgroup is elementary abelian of order 2A and the odd subgroup has order d. The latter is cyclic since d divides the exponent. Thus G≅C_2^h×C_{p^a}, h≥2, E=g, and K=1 or A−1 is automatically odd. The original size is k=E or n−E. The profiles agree at every proper prime power below d, are both in 2G, and differ at d; hence their labels are exactly 2p^{a−1} and 2p^a. Conversely for these parameters the two Fourier differences have equal magnitude and opposite sign, so equality really occurs. This exhausts every case. QED.

Example: C_2×C_6 at k=6 has profile counts t=1,2,3,6 equal to 78,72,80,72 respectively (computed directly from the formula: see replay). Thus the cyclic theorem's naive all-group generalization fails in a very specific way.

## Validation and scope

The analytic proof above is the result. The exact Python replay checks all 410 noncyclic invariant-factor types of order ≤400, all 50,114 noncoprime (type,k) parameters and all 165,559 distinct label comparisons, including exactly 101 predicted collisions; independently compares literal subset DP with the character formula for all types of order ≤30 (14,828 target entries). The Lean companion checks five scalar inequalities, with standard axioms only; it does not formalize the group theory or full classification. No bounded experiment substitutes for the proof.

References for the established formula: Li and Wan, *Counting subset sums of finite abelian groups*, J. Combin. Theory Ser. A 119 (2012), 170–182; Kosters, *The subset sum problem for finite abelian groups*, J. Combin. Theory Ser. A 120 (2013), 527–530 (arXiv:1112.6294). The precise cyclic source question and its coding application are in the preceding manuscript. Priority of this general strengthening has not yet been established.
