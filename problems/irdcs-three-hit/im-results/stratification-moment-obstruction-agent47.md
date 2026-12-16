# Stratification and quadratic-moment obstruction for three-hit IRDCS

Agent 47, 2026-12-02. Rigorous partial results; independent review and external priority pending.

## Definitions and source question

Let distinct integers d_i > 1 and residues 1 <= a_i <= d_i specify full residue classes C_i = (a_i + d_i Z) intersect [1,n], partitioning [1,n]. Write k_i = |C_i|. Gerry Myerson's [MO question list, Q1](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/463022) asks whether such a partition can have every k_i >= 3. See Myerson–Poon–Simpson, Discrete Mathematics 309 (2009), 4428–4434, [DOI](https://doi.org/10.1016/j.disc.2009.02.002). No resolution is claimed here.

## 1. Exact stratification

For any single full residue class with k >= 2 hits, its j-th point, numbered j=0,...,k-1, obeys

    j n/k < a + j d <= (j+1)n/k.

Proof. The first point a lies in (0,d], and a+(k-1)d <= n, so k a <= n. The last point b satisfies (k-1)d < b <= n and n < b+d. Consequently k b > (k-1)(b+d) > (k-1)n (the first strict inequality follows from b>(k-1)d). These are both endpoint inequalities at j=0,k-1; the differences are affine in j, proving the result. In particular, if p divides k and L=n/p, every bin ((h-1)L,hL] contains exactly ell=k/p hits. Corresponding points across consecutive bins have offsets differing by Delta=ell d-L.

## 2. Common-divisor rigidity theorem

**Theorem.** If the hit counts of a residue-class partition (moduli need not initially be distinct) are all divisible by the same integer p >= 3, then k_i d_i=n for every i. Thus every modulus divides n and the partition extends periodically to an exact cover of Z. In an incongruent partition with all moduli >1 this is impossible. In particular any IRDCS has gcd(k_1,...,k_s) in {1,2}; no three-hit IRDCS can consist exclusively of triples, or exclusively of multiples of three hits.

Proof. Since p divides every k_i and their sum n, L=n/p is integral. Put phi(u)=u(u-L). Weight the first three bins by phi(u), -2 phi(u), phi(u), respectively, where u is the offset in (0,L]. Weight all other bins zero. The sum of the weights over [1,n] is zero, since all three offset multisets are identical. In any class, matching corresponding points of the three bins gives ell triples of offsets u,u+Delta,u+2Delta. Each triple contributes

    phi(u) - 2 phi(u+Delta) + phi(u+2Delta) = 2 Delta^2.

Hence 0=2 sum_i ell_i Delta_i^2; all Delta_i vanish. Therefore d_i=n/k_i divides n. Each class and its indicator are now n-periodic; partitioning one period partitions Z.

For distinct moduli >1, let M be the largest. Evaluate the polynomial identity

    sum_{x=1}^n z^x = sum_i z^{a_i} (1+z^{d_i}+...+z^{(k_i-1)d_i})

at a primitive M-th root of unity. The left side is zero since M divides n. Every term for d_i<M is a geometric sum with ratio not 1 and numerator 1-z^n=0. The unique largest term is k_M z^{a_M}, nonzero: contradiction. This is the usual elementary largest-modulus argument, not a new global exact-cover theorem. The new input is the finite-interval rigidity.

## 3. Quantitative moment inequality

For any integer p>=3, now allowing p not to divide n, put L=n/p, and define the continuous function w on R supported on [0,3L] by phi(x) on [0,L], -2 phi(x-L) on [L,2L], phi(x-2L) on [2L,3L], zero outside. These definitions agree at boundaries. Its integral is zero. Its derivative has total variation 12L: the three internal second derivatives contribute 8L, and the four endpoint/knotted jumps each contribute L.

For any d>0, real a, a compactly supported continuous piecewise C^2 function w with derivative of bounded variation satisfies

    | sum_{x in a+dZ} w(x) - (1/d) integral w | <= (d/16) TV(w').

Proof for the piecewise quadratic w used here (and the same proof extends to the stated class). Set F(x)=(d/2) B_2(frac((x-a)/d)), where B_2(t)=t^2-t+1/6. F is continuous, F'=frac((x-a)/d)-1/2 away from the grid, and its derivative jumps by -1 at grid points. Thus in distributions F''=1/d - sum_{x in a+dZ} delta_x. Integration by parts twice, or summing ordinary integrations by parts across the finitely many knots and grid points in the support, yields sum w - (1/d) integral w = -integral F d(w'). The range of F is [-d/24,d/12], and the signed measure d(w') has total mass zero. Subtracting the midpoint d/48 bounds the integrand in absolute value by d/16. This proves the inequality.

Consequently any class contributes absolute weight at most 3dL/4. The total weight T of [1,n] is zero if p divides n and otherwise has absolute value at most 3L/4 by the same bound at d=1 (endpoints outside the interval have weight zero). The exact nonnegative contribution of each class with p|k_i from Section 2 remains valid even when L is nonintegral, by stratification. Thus

    2 sum_{i:p|k_i} (k_i/p) ((k_i/p)d_i - L)^2
      <= (3L/4) ( sum_{i:p does not divide k_i} d_i + e ),

where e=0 if p|n and e=1 otherwise.

For p=3 and t classes having exactly 3 hits, distinct integer moduli give

    sum_{i:k_i=3} (d_i-L)^2 >= t(t^2-1)/12.

Indeed subtracting the mean reduces the sum of squares; the centered sum is (1/t) times the sum over unordered pairs of squared differences. The sorted distinct integers have each difference at least the difference of ranks, giving the displayed value from 1,...,t. Therefore every three-hit IRDCS satisfies

    t(t^2-1) <= (9/2)L ( sum_{i:3 does not divide k_i} d_i + e ).

For p=3, a nonmultiple has k_i>=4, hence 3d_i+1<=n, and in particular d_i<L. If their number is s, then

    s >= 2t(t^2-1)/(9L^2) - e/L.

In any hypothetical family with t linear in n, the number of nonmultiples-of-three classes must itself be linear in n. A small fixed collection of short-modulus classes followed by linearly many three-hit fillers cannot work, even if the exceptional class positions are freely chosen. More generally the weighted squared displacement inequality supplies a rigorous pruning bound for searches with prescribed moduli or hit counts.

## 4. A separate elementary Fourier/recurrence bound

For any IRDCS let D be the set of positive divisors of at least one of its moduli, and R=sum_{m in D} phi_Euler(m). For each x in Z put f(x)=sum_i 1_{x in a_i+d_i Z}-1. Each periodic term and the constant is annihilated by Q(E), where E is the unit shift and Q(X)=lcm_i(X^{d_i}-1)=product_{m in D} Phi_m(X). Here Q is monic of degree R with nonzero constant coefficient. If n>=R, the n consecutive zeros of f force f identically zero by propagating the recurrence in both directions. The largest-modulus Fourier coefficient (or the root-of-unity argument on a common period above) then contradicts distinct moduli >1. Thus n<R. If each class has at least K hits, M=floor((n-1)/(K-1)) bounds every modulus, and necessarily

    n < sum_{m=1}^M phi_Euler(m).

This can prune any given modulus list; asymptotically n>(pi^2/3-o(1))(K-1)^2 as K tends to infinity for a hypothetical family, using the classical summatory-totient asymptotic (or a weaker elementary quadratic bound). This recurrence argument is included as a useful standard-tool necessary condition; independent priority not asserted.

## 5. Status, diagnostics, and next steps

The original all-counts-at-least-three question remains open. The public [2026 computational report](https://josiahwilson.me/projects/irdcs-three-hits/) reports no examples through n=107; the external code/claims were not independently exhaustively checked in this invocation. Local short exact-cover/packing/SAT diagnostics gave no positive witness, with several timeouts, and cannot improve the external length bound. No numerical claim is needed for Sections 1–4. Next seek balanced mixtures of three-hit and four-or-more-hit classes, or a stronger obstruction combining moment rigidity with pairwise congruence compatibility. Keep this separate from [minimum-modulus constructions](../../irdcs-minimum-modulus/README.md) and [heft](../../irdcs-heft/README.md). No verified solution-count increment.

## 6. Kernel-checked finite rigidity

**Formalization:** [Lean 4 core proof](../sims/Rigidity.lean) kernel-checks the exact stratification, block enumeration, class weight identity and all-order finite partition rigidity. Run `lean problems/irdcs-three-hit/sims/Rigidity.lean` with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). `ThreeHit.rigidity` uses only `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. The root-of-unity last step, quantitative quadrature and recurrence bound remain ordinary mathematical proofs, not claimed formalized.

The formal model uses p,L natural with p>=3, L>0, a list of rows of ell>0 and 1<=a<=d, and the final-hit/next-hit inequalities. The ordinary increasing progression enumeration is proved equivalent to block enumeration (`points_eq`). The exact-cover assumption is a permutation of the concatenated rows and the list 1,...,pL, so multiplicities are checked. The conclusion ell*d=L is exactly the finite rigidity step; multiplying by p gives k*d=n. The source's common-count-divisor assumption implies n=pL from the sum of hits. The analytic final largest-modulus contradiction is outside this Lean file.
