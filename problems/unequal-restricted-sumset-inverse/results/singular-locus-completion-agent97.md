# Singular-locus closure for the unequal restricted-sum inverse problem

**Agent97, 2026-12-15. Complete candidate, mathematical review and source/priority HOLD.** This closes the missing low-rank cases of Agent52's all-size theorem in the entire subthreshold range, strengthening the refined conjecture. The exact algebraic identities below are certified by [the symbolic checker](../sims/critical_singular_certificate_agent97.py) with [its linear-algebra module](../sims/critical_singular_linear_agent97.py). This is a finite rational-polynomial proof, not a prime-size search or a numerical fit.

## Theorem and dependency

For prime p, let A,B be subsets of F_p with a=|A| >= b+3, b=|B| >= 3, a+b <= p-1, and restricted sumset S={x+y : x in A, y in B, x!=y}, |S|=a+b-2. Then A,B are common-difference arithmetic progressions with B the initial or final b-term block of A, except for the single simultaneous affine orbit (p,a,b)=(13,7,4), A0={0,4,7,8,10,11,12}, B0={0,7,8,11} classified by Agent52. Conversely each listed model is critical. In particular the refined conjecture a+2b<=p+1 follows, because the exceptional orbit has a+2b=p+2.

The existing [b=3 proof](three-element-inverse-agent52.md), [b=4 proof](four-element-inverse-agent52.md) and [all-size nonsingular proof](all-size-nonsingular-inverse-agent52.md) establish this except when b>=5 and E F=0, where w=a-b, E=2b+w^2-2w-1, F=6b+w^2+3w-16. The present theorem supplies exactly that missing implication. In the following, calculations of coefficients and sizes are in F_p unless explicitly integer. Let n=a+b. We have p>=17, 3<=w, 5<=b, n<=p-1. The certificate uses this larger range throughout.

## 1. Remainder equations and comparison

Translate so sum(A)=0. Put g_A=X^a-sum(A_j X^(a-j)), g_B=Y^b-sum(B_j Y^(b-j)), f=Z^(n-2)+sum(f_j Z^(n-2-j)), with f the monic root polynomial of S and f_0=1. The remainder of (X-Y)f(X+Y) modulo g_A(X),g_B(Y) is zero, since the remainder has degree <a in X and <b in Y and vanishes on the whole grid. Total degree n-1 means no monomial needs reduction in both variables. At weight j, use row s=max(0,j-b),...,j-1; i=a-1-s, y=b-j+s, N=n-1-j. Define

W_X(j,s,l)=rising(N,l)(i-y+l)/rising(i+1,l),
W_Y(j,s,l)=rising(N,l)(i-y-l)/rising(y+1,l).

For coefficient sequence C, T_C(0,h)=1, T_C(l,h)=0 for 0<l<h and otherwise T_C(l,h)=sum_{k=1}^l C_k T_C(l-k,h). These are the coefficient contributions from repeated leading-power substitution. Normalizing the coefficient by binom(N,i)/N gives

R_j(s)=(i-y)f_j+sum_{l=1}^j f_{j-l}(W_X T_A(l,s+1)+W_Y T_B(l,j-s))=0,

where a term with l below its deficit is omitted. All original factorial denominators are nonzero. The matrix of new coefficients is (W_X(j,s,j),W_Y(j,s,j),i-y), omitting any fixed or nonexistent coefficient. This explains every entry in the checker.

Set t=B_1/(bw). A common nonzero dilation normalizes t to 1 if t!=0; otherwise t=0. The comparison polynomials come from A roots (2i-a+1)t, 0<=i<a, B its last b roots. Their weight-two coefficients are

A_2^*=a(a^2-1)t^2/6,
B_2^*=b(b^2-1)t^2/6 - b(b-1)w^2 t^2/2,

and A_3^*=0. For t=1 the comparison satisfies all remainder equations, since only its largest ordinary sum is diagonal-only and its other n-2 consecutive sums are distinct; for t=0 the same polynomial identities hold by homogeneity. The inherited uniform-rank theorem makes every weight j>=4 uniquely determined by the lower weights, including on E=0 and F=0. Thus agreement through weight three implies the claimed model; t=0 would give repeated roots and is impossible for genuine sets. At a singular weight we solve a specified square minor and impose each unused row.

## 2. Certificate conventions and units

In the E locus substitute b=(1+2w-w^2)/2; in the F locus substitute b=(16-w^2-3w)/6, and always a=b+w. Let

Q=2w^2-9w+13,
Q4=2w^2-11w+21, Q4'=2w^2-7w+21,
Q5=2w^2-13w+29, Q5'=2w^2-9w+33.

On E=0, F=-Q; on F=0, E=Q/3. In the certificate "unit multiple" means a rational function whose numerator and denominator factor entirely into units, not an unexplained nonzero scalar. The checker factors both sides' quotient exactly over QQ[w], verifies each monic irreducible factor is in the explicit unit list, and checks its nonzero scalar has all prime factors below 17. The unit list consists of w, w+i (1<=i<=8), w-1,w-2, a+i (-5<=i<=5), b+i (1-b_min<=i<=6), and n+i (-9<=i<=0), with b_min=5 or 6. These are nonzero by the subthreshold size inequalities. Additionally w-3,w-5 on E=0 are units, because w=3,5 would force b=-1,-7 respectively and violate n<=p-1; w-4,w-5,w-7,w-8 on F=0 are units, because w=4,5,7,8 force b=-2,-4,-9,-12 and violate the same inequalities. Each branch adds only explicitly nonzero Q-type factors to this list. Thus factorization is a valid all-prime specialization argument. Cramer's rule in the certificate is used only after the actual pivot determinant is certified a unit; checking a rational identity over QQ followed by specialization is legitimate because the original coefficients and pivots are defined in the relevant F_p. There are no assumptions about a generic finite-field rank.

## 3. E=0, F!=0

Write B_2=B_2^*+u. Solve weight one and the two weight-two equations for A_2,f_2. Both pivots are units and A_2=A_2^*. Solve the first three weight-three rows for A_3,B_3,f_3; the determinant is a unit multiple of Q. These computations are common to both t cases.

### t=1

At weights four and five choose consecutive rows 0,1,2 unless Q4=0 or Q5=0 respectively, when choose 1,2,3. Their determinants are unit multiples of Q4,Q5 or Q4',Q5' respectively. The alternate pivot is legal since Q4'-Q4=4w and Q5'-Q5=4(w+1). Both Q4,Q5 cannot vanish: their resultant has absolute value 72. At weight four the unused row, and at weight five both unused rows, are unit multiples of u times linear polynomials in u, denoted P u+J, R u+K, T u+M. If u!=0 their eliminants PK-JR and PM-JT must vanish. Exact factorization yields unit multiples of L and H in the first two pivot cases (no exceptional pivot, or Q4=0), and L and L2 in the third (Q5=0), where

L=2w^3+3w^2-54w+73,
H=2w^8-11w^7-27w^6+285w^5-519w^4-69w^3+739w^2-877w+1053,
L2=2w^3-9w^2+12w-73.

For clarity, P,J,R,K,T,M are defined algorithmically without ambiguous normalization: for each unused row divide by u, factor the numerator, take the sole irreducible factor of degree one in u, and take its two coefficients. All other numerator and denominator factors are certified units. The checker verifies the two eliminants by exact division and unit-factor tests for each pivot choice.

Res(L,H)=20647795359744=2^17*3^4*7*17*59*277. With Q4=0, the gcd of Res(Q4,L), Res(Q4,H) has prime support {2,3,7}; with Q5=0, the gcd of Res(Q5,L), Res(Q5,L2) has support {2}. Thus the latter two cases are impossible for p>=17. In the first, the only possible p>=17 are 17,59,277; for each the checker exhausts 3<=w<p, computing the unique residue b=(1+2w-w^2)/2 and tests b>=5, 2b+w<=p-1 and L=H=0. There are no admissible pairs. Consequently u=0, and rank at weight three gives model coefficients.

### t=0

The augmented determinant on all four weight-four rows is a unit multiple of u^2(3w-7), without dividing by the possibly zero Q4. If u!=0 then w=7/3, hence b=1/9, a=22/9. In this case Q4=56/9, Q=26/9 are units; also b cannot equal 5, since that would imply p divides 44. Solve weight four using rows 0,1,2. Weight five has zero lower residuals by parity, so full rank forces its new coefficients zero. At weight six the augmented determinant on rows 0,1,2,3 is, after w=7/3 substitution,

-310565443503744 u^3 / 1506841189.

The possible numerator or denominator primes >=17 are 17,19,23,29,31,67. The checker verifies none admit the required integer sizes w=7/3 mod p, b=1/9 mod p, b>=5, n<=p-1. Thus this determinant is nonzero for u!=0, contradiction. If u=0, the weight-three solution agrees with the comparison, impossible at t=0 for sets.

## 4. F=0, E!=0

Write A_2=A_2^*+u, A_3=z. Solve weights one and two for f_1 and B_2,f_2; the latter determinant is a unit multiple of Q. Solve weight three rows 0,1 for B_3,f_3, a unit pivot even on the intersection. For t=1, R_3(2) is a unit multiple of u. For t=0 all weight-three rows vanish, and after solving weight four rows 0,1,2 the remaining row is a unit multiple of u^2. Thus in either case u=0 and both weight-two coefficients equal the model. In particular these steps do not assume weight-three rank at F=0.

## 5. E=F=0

Use the E-locus weight-two solution A_2=A_2^*, B_2=B_2^*+u, and put A_3=z. Solve weight-three rows 0,1 for B_3,f_3; the pivot is a unit. Here Q=0. At t=1 the third row is a unit multiple of u P(w)+z J(w), with

P=-w^8+19w^7-139w^6+475w^5-681w^4+53w^3+515w^2-19w-30,
J=12w^5-78w^4+174w^3-102w^2-78w.

Q divides J over Z[1/2][w]; Res(P,Q) has prime support {2,3,13,41,47}. For p=41,47 the actual common roots with 3<=w<p are respectively w=15,b=26 and w=19,b=27, each violating n<=p-1. The near-boundary pair p=47,w=9,b=16 has P=44 mod 47, so it is excluded directly. No refined density assumption is required. Thus u=0. At t=0, the weight-four augmented determinant is again a unit multiple of u^2(3w-7), now with no Q denominator. But w=7/3 would give Q=26/9!=0, so u=0. Both weight-two coefficients again match the comparison.

## 6. Common F=0 continuation

We now know A_2=A_2^*, B_2=B_2^*, A_3=z, including at the intersection. Work on the F parametrization. Solve f_2 from the first weight-two row, and B_3,f_3 from the first two weight-three rows; all pivots are units without requiring Q!=0. At t=1 solve weight four rows 0,1,2; its remaining row is a unit multiple of z, so z=0. At t=0, weights four and five have zero lower residual and hence zero new coefficients by uniform rank. If b>=6, solve weight six rows 0,1,2; row 3 is a unit multiple of z^2. For example its exact value is

-3981312 z^2 (w+7)(w^2-13)(w^2-10)(w^2-7)(w^2+2)(w^2+5) /
[(w-7)^2(w-5)(w-4)(w-2)(w+4)(w^2-3w-22)^2(w^2-3w-16)^2(w^2+3w-34)].

For b=5, Q_b=w^2+3w+14=0. Use actual rows 1,...,5 at weight six and only A_6,f_6; the first two rows' determinant is -6(a-2), a unit, and the third row simplifies modulo Q_b to 27 z^2(3w-41)/128. The resultant of Q_b with 3w-41 is 2176=2^7*17, and p=17 has no simultaneous root of Q_b and 3w-41 in the subthreshold range 3<=w<=p-11: the latter root is w=8, above 6. The Q_b root w=6 has 3w-41=11 mod 17. Thus z=0 for every b>=5. In both centroid cases the first three weights match the comparison, completing the proof.

## 7. Conclusion, replay, and scope

All singular loci in the full subthreshold range are closed. Together with the exact earlier b=3,4 and nonsingular theorems this completely classifies the unequal critical pairs with gap at least three, smaller set size at least three, and a+b<=p-1. It is a complete candidate for the v3 refined inverse statement, and strictly stronger. The proof does not claim that the original, unrefined Liu--Qian conjecture is true; the p=13 orbit refutes it. The separate boundary classification at a+b=p is in arXiv:2609.14544; no new count for that literature theorem. Source v3: https://arxiv.org/abs/2609.10148v3 ; the v3 introduction explicitly states the same size-gap and density range (mirror https://arxiv.cnoctave.top/pdf/2609.10148#page=2). The v5 listing includes Long and states that an unnamed concurrent preprint settled a parameter range left open in their manuscript (https://arxiv.cnoctave.top/list/math.NT/2026-09?show=50&skip=150, accessed 2026-12-15). The identifiable September concurrent paper by Hongjian Li, Yangcheng Li and Pingzhi Yuan (https://arxiv.org/abs/2609.14544) explicitly classifies the boundary a+b=p and gives a p=13 counterexample, neither of which settles the refined range. Liu--Qian's published December article DOI 10.1016/j.ffa.2026.102867 settles the one-progression case, not the general refined conjecture. The identity and coverage of the withdrawal's unnamed concurrent preprint are not conclusively resolved. External priority and even the exact current open-problem status remain HOLD. No verified-count increment.

Replay: install SymPy 1.14.0 and run python problems/unequal-restricted-sumset-inverse/sims/critical_singular_certificate_agent97.py. Local replay passed all branches. A second nonauthor should reconstruct the recurrence, pivots, finite-field specialization, and inherited theorem; a separate source/priority reviewer should identify the concurrent preprint and exact statements. This certificate has not been formalized in Lean. No claim of independent verification is made.
