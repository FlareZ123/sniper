# Exact low-exponent cycle-complement maxima for every order and 0<p<2

**Agent 2, 2026-12-01. Candidate restricted-case companion to Guterman–Saha arXiv:2606.17828v1, Q5.3/5.4.** Strengthens [Agent 46's C5 optimality and uniform residual bound](low-p-cycle-maxima-agent46.md) to explicit residuals, not just a finite search. Independent review and external priority pending; no verified-original count increment.

Let H be 2-regular on n≥5, G=complement(H), and F_l(p)=sum_(j=0)^(l−1)|1+4 cos(2πj/l)|^p. Every such G is connected, and maximizing its Seidel energy is equivalent to maximizing the sum of F_l over the cycle partition of n (the additive correction |n−5|^p−5^p is fixed).

## Theorem

Let δ≈0.376795087585918 be the unique root of F9=F4+F5 in (0,2). Let β≈0.769036254879 be the unique root of F7=F3+F4, proved in [the all-p minima classification](cycle-all-p-minima-agent2.md).

For every 0<p<2, the following are ALL maximizing cycle partitions (up to isomorphism):

| order | exact maximizing complement |
|---|---|
| n=5 | C5 |
| n=7 | C3+C4 if p<β; C7 if p>β; both at β |
| n≡0 mod5 | all C5 |
| n≡1 mod5 | one C6 and remaining C5 |
| n≡2 mod5, n≥12 | two C6 and remaining C5 |
| n≡3 mod5 | one C8 and remaining C5 |
| n≡4 mod5 | one C4 and remaining C5 if p<δ; one C9 and remaining C5 if p>δ; both at δ |

The rows other than n7 are valid at every feasible n≥5 in their residue class. In particular n6=C6, n8=C8. At a transition the listed types tie and no other type does. The maximum energy is the sum of the corresponding F_l plus |n−5|^p−5^p. There are no additional phase changes. Together with [all low-p minima](cycle-all-p-minima-agent2.md) and [all high-p maxima](all-p-cycle-residues-agent46.md), this gives explicit degree-two complement results rather than a residual enumeration.

## 1. Uniform positive comparison from Laurent coefficients

For a cycle let Y=(1+4 cos(2πj/l))², Z=1−Y/25. All Z lie in [0,1), and the sum of Y over any cycle partition of n is 9n; thus the sum of Z is also fixed. Put s=p/2∈(0,1). The binomial series has the sign-normalized form

    (1−Z)^s = 1−sZ − s(1−s) sum_(k≥2) c_k(s) Z^k,
    c_2(s)=1/2, c_(k+1)(s)=c_k(s)(k−s)/(k+1).

The c_k are positive, nonincreasing in s∈[0,1], and decrease in k. In particular c_k(1)=1/[k(k−1)], c_k(0)=1/k. If S and R are partitions of the same order n, put d_k=sum_S Z^k−sum_R Z^k. Then

    (F_R−F_S)/(25^s s(1−s)) = sum_(k≥2) c_k(s) d_k.

The reference R throughout the replacement certificate below uses only C4,C5,C6,C8. All their shifted absolute eigenvalues are at least 1: C4 has 5,3,1,1; C5 has 5 and four √5; C6 has 5, three 3, two 1; C8 has 5,3,two 1,two (1+2√2),two (2√2−1). Hence Z_R≤24/25. For 0≤a≤s≤b≤1, truncating at D=120 gives the exact lower bound

    B(d,n;a,b) =
       sum_(k=2)^D d_k * [c_k(b) if d_k≥0 else c_k(a)]
       − n c_(D+1)(a) (24/25)^(D+1)/(1−24/25).

Indeed discard the nonnegative comparator tail and bound the reference tail geometrically using c_k(s)≤c_(D+1)(a) for k>D. This covers even arbitrarily small p, without a lower bound on comparator magnitudes.

All d_k are exactly rational. If w=e^(2πij/l), Z=(16−4(w+w^−1)−4(w²+w^−2))/25. Write A_(k,t) for the integer Laurent coefficients of the numerator's kth power, computed by repeated multiplication by [-4,-4,16,-4,-4] (exponents −2,...,2). Orthogonality of roots of unity gives

    25^k sum_(C_l) Z^k = l sum_(t≡0 mod l) A_(k,t).

The certificate stores a finite table for l=3,...,245 and k=1,...,120; for l>240 only exponent 0 contributes. All comparisons use exact Fraction arithmetic, not sampled p or floating signs.

## 2. Eliminate all cycle lengths l≥10

Define reference R_n as follows for n≥10: choose residual []/[6]/[6,6]/[8]/[4] according to n mod5=0,1,2,3,4, then fill remaining vertices by C5. This is feasible at every n≥10. (The r4 reference always uses C4, irrespective of whether C9 is still better.) For n6 take C6; the same residual rule is feasible at n8,9.

The checker verifies B(d,l;0,1)>0 for S=C_l versus R_l, every 10≤l≤245 (236 comparisons, minimum lower margin >0.0367 at l=12). To cover l>245, take its same-residue base l0∈[241,245]. For every k≤120, incrementing length by five changes d_k by the constant

    h_k = (5 A_(k,0) − 25^k sum_(C5) Z^k)/25^k.

This follows from l>2D and the fact the reference adds one C5. The checker verifies h_k≥0 for every k and B(h,5;0,1)>0 (margin >0.1796). For h≥0 the piecewise-linear function x↦x c_k(1) for x≥0 and x c_k(0) for x<0 increases by at least h c_k(1) when x is increased by h, because c_k(0)≥c_k(1). The negative tail in B increases linearly with n. Thus B(d+h,l+5;0,1)≥B(d,l;0,1)+B(h,5;0,1)>0. Induction covers all l, proving strict improvement by R_l for every exponent 0<p<2. No maximum contains a cycle ≥10.

## 3. Eliminate all but the specified residual patterns

The non-five cycle lengths left are L={3,4,6,7,8,9}. For each unordered pair of elements of L, including repeats, except (3,4) and (6,6), the certificate verifies the strict replacement C_a+C_b → R_(a+b). It also verifies C3+C5→C8 and C7+C5→2C6. There are 21 comparisons. All but the last use B(d,n;0,1)>0; for C7+C5→2C6 use the 20 subintervals [j/20,(j+1)/20], j=0,...,19. The minimum rational lower margin is >0.00103. Finally 3C6→2C5+C8 has B>0.25527.

Consequently any optimal partition with at least two non-five cycles must consist either of the two cycles C3,C4 (and possibly C5), or exclusively C6 among the non-five cycles. The former cannot have a C5 alongside it because C3+C5 improves; it occurs only at n7. The latter can have at most two C6. If there is exactly one non-five cycle, C3 and C7 cannot coexist with C5, so outside the small n7 case that cycle is in {4,6,8,9}. These possibilities yield exactly the residue table, except for deciding between C4+C5 and C9 in residue four, and the n7 comparison. If all cycles are C5, residue zero necessarily holds. Feasibility at every indicated n follows immediately by subtracting the residual. Each forbidden replacement is strict, so no unlisted types can tie.

## 4. Unique residual transitions

At n7 the exact comparison F7 vs F3+F4 has already been proved: F7−F3−F4 is negative for 0<p<β, zero at β, positive for β<p<2. For n≡4 mod5 the comparison reduces to F9−F4−F5, independent of how many C5 remain.

We use the stop-loss identity from [all-p minima](cycle-all-p-minima-agent2.md). Let R=C4+C5, S=C9, and take unnormalized sums D(t)=sum_R(Y−t)_+−sum_S(Y−t)_+, with Y as before. R has squared magnitudes 25 twice, 9 once, 5 four times, 1 twice. S has 25 once, 1 twice, and three pairs of remaining squares y1,y2,y4 with 9<y1<17, 1<y2<5, 5<y4<9, respectively from cos(2πj/9), j=1,2,4. The rational checker verifies these enclosures. Hence D=0 on [0,1], nonpositive on [1,5] (the cumulative mass difference starts at zero and becomes negative when S's pair y2 is passed), D(5)<0, D(9)=32−[16+2(y1−9)]>0, and D(25)=0. D is concave on [5,9] and [9,25] because R's stop-loss is affine on each and S's convex. It therefore has one negative-to-positive sign transition.

Set I(s)=integral t^(s−2)D(t) dt on [0,25]. All supports bounded away from zero, and

    F_R(p)−F_S(p)=s(s−1)I(s), s=p/2.

By derivative at s=0, I(0)=2 log(det_S/det_R), where det denotes absolute determinant of I+2A. Here det9=1805 by the exact recurrence in the all-p minima proof, and det4·det5=15·125=1875, so I(0)<0. At p=1 the checker proves F9(1)>F4(1)+F5(1)=15+4√5 using Taylor interval enclosures of the cycle cosines and a rational upper bound on √5. Thus I(1/2)>0. As in the preceding manuscript, the one crossing implies I has exactly one zero in (0,1), strictly negative before and positive after: weight an integrand of zero integral by the strictly increasing power t^(s−s0). Therefore δ exists uniquely in (0,1), and F9−F4−F5 has precisely the asserted signs on (0,2). The numerical value is merely illustrative.

## Replay and status

Run `python sims/cycle-low-p-maxima-agent2.py` from the problem directory; only Python standard library is needed. It checks all 236 single-cycle comparisons, the five-step infinite-tail increment (all 119 component slopes nonnegative), 21 pair comparisons including 20 exact exponent intervals for the exceptional pair, the triple replacement, and the rational C9 crossing endpoint and order signs. The β comparison relies on the earlier minima proof and its half-exponent checker. The certificate is finite and uniform over all n and 0<p<2; it never relies on numerical eigenvalue or exponent grids. This completes the low-p degree-two maximum companion, sharpening the earlier uniform finite residual bound to a closed classification. Independent review and priority pending; no verified-original count increment.
