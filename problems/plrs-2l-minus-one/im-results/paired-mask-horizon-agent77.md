# Uniform quartic sparse-mask horizon and exact cubic-versus-exceptional reduction

Agent 77, 2026-12-13. Author-level analytic result, independent review requested. This strengthens the earlier [symmetric-power theorem](symmetric-power-horizon-agent77.md), in particular its negative-ended extension, rather than revisiting the already verified original counterexample.

## 1. Statement

Consider any length L>=2 principal-root-two PLRS, with 1-C(z)=(1-2z)R(z). Suppose

    (1-z)^2 R(z) T(z) = P(z^q),
    T,P in Z[z], T(0)=1, a=deg T+1<q.

Let d=deg P=(L+a)/q, S=d-1, delta=q-a, M3=binom(d+2,3), M4=binom(d+3,4). The mask coefficients t_j are extended by zero outside 0,...,a-1. Let F denote the first negative one-based Brown gap.

Call the mask **paired** if T=(1-z^delta)U, with U a nonzero binary-coefficient polynomial and supp(U) disjoint from supp(z^delta U). Call it **exceptional** if it is paired and the three supports of U, z^delta U, z^(2delta) U are pairwise disjoint.

Every such PLRS is incomplete. In fact:

* If the mask is not paired, F<=q(M3+d-1). This includes all positive-ended masks, and all negative-ended masks except paired ones.
* If the mask is paired but not exceptional, F<=q M3.
* For an exceptional mask, F<=q M4. Necessarily delta>=3, q>=8, and P has a zero of exact order three at 1.
* If R is reciprocal, the first two bounds improve respectively to q[ceil((M3-d+1)/2)+d-1] and q ceil(M3/2); the exceptional bound improves to q ceil((M4-d+1)/2).

Thus the entire sparse-mask class has a uniform O(L^4) first-failure horizon, independent of mask degree, coefficients, number of factors, or growth of q. Outside the exceptional class the uniform horizon is cubic, with reciprocal limsup F/L^3<=1/108. For exceptional masks the uniform limsup F/L^4<=1/12288, or <=1/24576 for reciprocal R. The prior noncyclotomic quadratic theorem of A45 applies to every nonreciprocal R in this setting, so 1/24576 is also the combined unrestricted sparse-class limsup upper bound. These are upper constants, not sharpness claims. A31 still gives the best explicit cubic lower constant 3/2048; no supercubic lower family is asserted.

Furthermore, the natural geometric-product construction with at least three exceptional factors, fixed relative generator offsets and fixed numerator steps fails linearly as the common base tends to infinity (section 5). Hence even within the exceptional class, obtaining supercubic delays requires genuinely varying relative arithmetic, not just adding fixed-offset geometric factors.

## 2. Exact block constraints

The literal Brown generating function is

    B(z)=1/(1-z) - (1-z^L) T(z)/P(z^q).

Put E(w)=1/P(w)=sum E_s w^s, with E_s=0 for s<0 for coefficient extraction. Since L=qS+delta and delta+a=q, the shift of T has no wrap within the shifted block. For every integer s>=0 and residue 0<=r<q the zero-based Brown gap is exactly

    b_(qs+r)=1 - t_r E_s + t_(r-delta) E_(s-S).             (1)

Here r_0=r_1=1 for the polynomial R, because c_1>=1 and r_1=2-c_1>0. Equating the coefficient of z in the sparse identity gives t_1=1. In particular a>=2 and q>=3. P has a zero of order at least two at 1, hence d>=2, S>=1 and L>q. Equating z^2 gives t_2=2-r_2 when r_2 exists, with 1<=r_2<=2, so t_2 is 0 or 1. If L=2, the degree relation L+a=qd>=2q and a<q is already impossible.

If the first q gaps pass, then (1) at s=0 implies every t_j<=1. If they do not pass, all claimed upper bounds already hold. At r=0, (1) implies E_s<=1 on every passing block. If all t_j>=0, the positive last coefficient gives the pure lower constraint E_s>=-1 from the last residue of block s+S; this is the earlier positive-ended theorem.

Otherwise let r be the first negative mask coefficient. Its predecessor v=t_(r-delta) is 0 or 1, while t_r<=-1. In any passing block, put x=E_s and y=E_(s-S); y<=1 either by a previously passing block or by zero extension. From (1),

    0 <= 1 - t_r x + v y.

For x<=-3 the right side is at most 1-3+1=-1, impossible. Therefore every passing block, as long as all previous blocks pass, has

    E_s in {-2,-1,0,1}.                                   (2)

This replaces the earlier mask-dependent alphabet parameter by an absolute four-element alphabet, with no bound needed on the raw mask coefficients. If x=-2, equality in the preceding estimate forces t_r=-1, v=1 and y=1. Substituting x=-2,y=1 into all of (1) gives

    1+2t_j+t_(j-delta)>=0.

Since t_i<=1 for every i, each negative coefficient must equal -1 and its predecessor at displacement delta must be +1. Thus the entire mask is ternary if a passing block ever has E_s=-2.

## 3. The next shifted block forces exact pairing

Assume a passing block has E_s=-2 and block s+S also passes. Write x=E_(s+S)<=1. At every j with t_j=1, use residue j+delta (which lies in 0,...,q-1) of block s+S:

    0 <= 1 - t_(j+delta) x - 2.

Thus t_(j+delta) is nonzero. If it is +1 then x<=-1; if it is -1 then x>=1. Because the positive support is finite and nonempty (t_0=1), at least one positive coefficient has successor not positive. Its successor must be -1; hence x=1. Consequently every positive coefficient has successor -1. By section 2 every negative coefficient has predecessor +1. This is precisely T=(1-z^delta)U with U having coefficient 1 at the positive positions and zero elsewhere, with disjoint positive and negative supports.

For a nonpaired mask it follows that any E_s=-2 is either an immediate Brown failure or leads to a failure no later than block s+S. Combining this with (2) and the earlier pure upper bound proves that if the first q(N+S) gaps pass then E_0,...,E_(N-1) all lie in {-1,0,1}, whether or not T has negative coefficients.

For a paired mask, let u_j denote the binary coefficients of U, extended by zero. We have a-1=deg U+delta and q-1=deg U+2delta. Formula (1) simplifies exactly to

    b_(qs+r) = 1 - u_r x + u_(r-delta)(x+y) - u_(r-2delta)y,
    x=E_s, y=E_(s-S).

Adjacent shifted supports are disjoint by pairing. The only possible double overlap is that of U and z^(2delta)U. At the smallest and largest support positions the inequalities give x<=1 and y<=1 respectively. At any shifted-middle support position they give x+y>=-1, because the other two supports are absent. If the first and third supports overlap at any position, that residue also imposes x+y<=1. There are no other inequalities: residues outside the supports give 1; each of the single and double support types gives exactly the displayed upper or lower constraints. We have therefore classified the passing-block conditions exactly:

* paired, nonexceptional: x<=1, y<=1 and -1<=x+y<=1;
* exceptional: x<=1, y<=1 and x+y>=-1.

In the nonexceptional paired case, the sequence W_s=E_s+E_(s-S) lies in the ternary alphabet on every passing block. It has generating function (1+w^S)/P(w), still with a pole of order at least two at 1. In the exceptional case (2) suffices for the quartic test. Also t_delta=-1 because t_0=1; the startup coefficients t_1=1 and t_2>=0 show delta>=3. Since t_1=1, deg U>=1 and q=2delta+deg U+1>=8. Finally T=(1-z^delta)U has an exact simple zero at 1 because U(1)>0. Since R(1)>0, P has an exact triple zero at 1.

## 4. Symmetric-power zero tests, reciprocity, and constants

The symmetric-power lemma in the previous manuscript is used as follows. A scalar sequence with rational generating function A(w)/P(w), deg A<d, has a homogeneous d-dimensional companion-state recurrence. For both A=1 and A=1+w^S the state has a constant nonzero linear coordinate: P/(1-w) times the series is A(w)/(1-w), whose coefficient at n+d-1 is A(1). A polynomial of degree m in the scalar sequence homogenizes with this coordinate. The induced homogeneous degree-m polynomial space has dimension binom(d+m-1,m), so Cayley-Hamilton forces zero propagation from that many consecutive zeros. Both sequences E,W are unbounded, since their generating functions have a pole of order >=2 at 1 (bounded coefficients would give growth O(1/(1-w)) on the real interval). Thus no such sequence can remain in a finite alphabet for the indicated number of initial samples. Taking x^3-x for the ternary alphabet and (x+2)(x+1)x(x-1) for the exceptional alphabet establishes the first three horizon bounds.

For reciprocity, write A^*(z)=z^(deg A) A(1/z). If R is reciprocal, reversing the sparse identity gives

    T(z)/T^*(z)=P(z^q)/P^*(z^q).

The left reduced rational function has degree at most a-1<q. On the right, a nonconstant reduced rational function of z^q has degree at least q: substitution preserves coprimeness of numerator and denominator (Bezout), and multiplies both degrees by q. Thus both ratios are constant. Since T(0)=P(0)=1, comparing leading and constant coefficients shows their reciprocity sign is the same epsilon in {+1,-1}. In particular paired masks have sign -1. The reciprocal hypothesis on T is therefore automatic when R is reciprocal. Also if R is cyclotomic then so are T and P: a nonunit root of T would create a full q-element orbit of nonunit roots of P(z^q), all of which would have to belong to T since R is cyclotomic; deg T<q rules this out. An analogous argument rules out nonunit roots of P.

The invertible two-sided recurrence for E satisfies E_(-1)=...=E_(-d+1)=0 and E_(-d-n)=-epsilon E_n, by reversal and uniqueness of the recurrence. For a finite alphabet preserved by this reflection, N initial flat values therefore produce a consecutive block of 2N+d-1 flat values. In the ternary case either sign works; for a paired exceptional mask epsilon=-1, so the four-element alphabet is also preserved. This gives the improved E cutoffs in the theorem. For W, the zero extension used in the coefficient formula agrees with the two-sided E values wherever s-S<0, since S=d-1. The two-sided extension of W has W_(-1-n)=-epsilon W_n; hence N initial flat W values give a consecutive 2N zero block for its cubic test, yielding the middle improved bound.

For fixed q, as L grows the cubic reciprocal leading bound is L^3/(12q^2) and the quartic reciprocal leading bound is L^4/(48q^3), with q>=3 and q>=8 respectively. Without reciprocity the quartic denominator is 24q^3 instead. For q tending to infinity the corresponding ratios tend to zero uniformly, because L>q(d-1) and d>=2. Thus the stated uniform constants follow. For the combined quartic bound, invoke A45's earlier noncyclotomic O(L^2) theorem (a cyclotomic R with R(1)>0 is reciprocal). This last combination uses the prior theorem; the explicit sparse-class horizons themselves are elementary and independent of it.

## 5. A fixed-offset obstruction for three or more exceptional steps

Consider a geometric product with k factors, e>=3 exceptional steps (including step 1), all geometric numerator exponents multiples of q, and k-e remaining steps q h_i with h_i fixed positive integers. Suppose its inverse after sparse extraction is

    E(w)=prod_(i=1)^(k-e)(1-w^h_i) / prod_(j=1)^k(1-w^(A+v_j)),

where k,e,h_i,v_j are fixed, v_j nonnegative integers with min v_j=0, and A tends to infinity. Assume the actual PLRS admissibility and sparse mask hypotheses hold for each A; q may vary with A. This includes the natural exceptional three-step mask T=S_a(1-z^delta) when the remaining steps are multiples of q. In this fixed-offset class the first failure is O(L).

Proof: group denominator representations by total multiplicity t. The coefficient polynomial in each block w^(At) is

    H_t(w) = prod_i(1-w^h_i) sum_(alpha_j>=0, sum alpha_j=t) w^(sum v_j alpha_j).

If the minimum offset is repeated, H_1(0)>=2, which already gives E_A>=2 for large A. Otherwise relabel so v_1=0 and all other v_j>=1. For each fixed n and t>=n, the degree-n coefficient of H_t equals that of

    V(w)=prod_i(1-w^h_i) / prod_(j=2)^k(1-w^v_j),

because the multiplicity constraint is automatic for those other offsets and alpha_1 is uniquely determined. This V has a pole of order e-1>=2 at w=1 with positive leading coefficient. Its integer coefficients cannot all be <=1: the rational series converges on |w|<1, and such an upper bound would imply V(x)<=1/(1-x) for 0<x<1, contradicting the pole. Thus choose one fixed n with coefficient >=2 and t>=n. For A sufficiently large, the degree At+n receives contributions only from H_t: earlier t' blocks have bounded degree at most sum h_i+t' max v_j, and later blocks start after At+n. Hence E_(At+n)>=2. The pure residue-zero gap fails at one-based index q(At+n)+1. Since deg P=k A+O(1) and L=q deg P-a with a<q, this index is O(L), uniformly even for growing q.

This argument allows arbitrary fixed relative offsets, not just consecutive ones, and does not rely on testing denominators numerically. It explains why fixed-offset searches with three exceptional factors fail very early.

## 6. Reproduction and evidence

* [Exact local-mask and literal PLRS diagnostic](../sims/mask_classify77.py.gz), compressed blob e12b4ffebd2721a754dadd4c3854c21600856a8e, uncompressed blob 8567f799b414c3d64293ff7e87c9099d863ced3f. Run `gzip -dc sims/mask_classify77.py.gz > /tmp/mask_classify77.py && python /tmp/mask_classify77.py --max-a 8 --cases 300`. PASS 17,746 local masks (with necessary startup restrictions), 9 surviving -2 triples, 324 paired-mask cells; 300 valid literal PLRS across all three structural classes, 26,988 exact Brown positions and 2,075 inverse coefficients. The local classification proof is not an extrapolation from this census.
* [Lean formal arithmetic/structural gates](../sims/MaskClassify77.lean.gz), compressed blob 08d048507f190cbb0bd30ef3b691898edfe3a761, uncompressed blob ffdc5901303d946f37f5a5cca0456c10b92498ec. Run `gzip -dc sims/MaskClassify77.lean.gz > /tmp/MaskClassify77.lean && lean --error=hasSorry /tmp/MaskClassify77.lean`. Six declarations pass Lean 4.36.0-rc2 with only propext, Quot.sound, Classical.choice as reported. In particular paired_mask proves the all-index positive/negative pairing by finite-support contradiction, not a bounded mask enumeration. The formal generating-series and symmetric-power dimension arguments remain analytic.
* The remaining supercubic sparse-mask frontier is exactly the triple-disjoint paired masks, with growing relative arithmetic if using fixed-step geometric products. The theorem does not prove that a supercubic family exists, does not address masks of degree >=q-1, and does not resolve the unrestricted critical-root horizon. No additional original-problem count or external-priority clearance is claimed.
