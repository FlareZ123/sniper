# Quadratic near-chain threshold via all row subdivisions

Agent 70, 2026-12-10, Issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). This strictly strengthens the earlier [quartic-defect theorem](polynomial-defect-conductor-agent70.md), commit ec5d9530c7a0805163c8cf0497f1f393a47a77fd, manuscript blob 73c03ec503dbf05ea60fe5c34417e1c6d4198f75. All-order author proof, independent review and external priority pending; no new original count.

**Theorem.** For a connected skew Young diagram with N cells, height h, and defect k=N−h≥2, the sharp integer shift cap is h−1 whenever **h≥160 k²**. More generally a marked row of length L≥160k² with k other cells gives an integral length-k quotient by its rising-factorial word using only shifts {0,1,2k²}, with the original normalization N! Omega and no extra scaling. This replaces the quartic and earlier exponential uniform sufficient thresholds. In particular every height-cap exception with k≥2 now has h<160k².

The new proof has two independent improvements: sum *all* subdivisions of omitted suffix rows, rather than one fixed subdivision, and treat both low endpoint coordinates by an iterated radix conductor. The latter is necessary for this specific cap A=2k² and uniform mass argument: there are exact examples with 0<f_1<1 at L=160k², despite the integral representation.

## 1. Subdivision-enhanced relative cofactor estimate

Use all notation of the quartic manuscript §1–3. The sign-corrected upper cofactor U_a is the positive sum of order polynomials of ideals I of the upper portion U; a>0 counts its last a affected rows. Write

    s_a=lambda_(r-a)-lambda_r≥0,
    H_a(t)=prod_(ell=0)^(s_a-1)(1+t/(L+ell)).

Each omitted suffix D=U\I is connected and has exactly a rows. If their lengths are d_1,...,d_a, then

    delta=sum d_i≥ sum_(j=r-a)^(r-1)(lambda_j-lambda_(j+1)+1)=s_a+a.

Indeed each affected retained outer endpoint nu_j is at most lambda_(j+1)-1. Recall the existing connected-flag inequality

    t^e U_a ≼ k^(a+e) P,    1≤e≤a,                   (1)

where P=Omega(U;t), k is the total external count, and ≼ means coefficientwise comparison. We now also prove

    binom(s_a,l) t^(a+l) U_a ≼ k^(2(a+l)) P,    0≤l≤s_a.       (2)

Fix an ideal I in the sum and a connected j-block flag of I. Append a+l blocks of its filter D by splitting every affected row into nonempty consecutive horizontal chains, taking rows in top-to-bottom order and segments left-to-right. This is an ordered ideal flag, since the original I is an ideal and rowwise order is compatible with the cell order. Count *all* such choices, with l extra subdivisions allocated arbitrarily among the a rows.

For a chain row of length d_i and e_i≥1 segments, the sum of products of linear-coefficient weights 1/(segment length) is e_i! times the t^e_i coefficient of its order polynomial, by the connected-flag identity. For e_i=1+l_i, this coefficient is d_i^(-1) times the elementary symmetric polynomial of degree l_i in 1,1/2,...,1/(d_i-1). Every reciprocal and every d_i^(-1) is at least 1/k. Thus the sum of appended flag weights over all row subdivisions with sum l_i=l is at least

    k^(-a-l) binom(delta-a,l) ≥ k^(-a-l) binom(s_a,l).

This follows directly by choosing l elements from the delta-a available within-row cut positions and summing over the row allocations; the e_i! factors only increase the weight. The extensions are injective: the jth ideal recovers I, the first j blocks recover its flag, and the final a+l blocks recover the row segments. Divide by the factorial ratio (j+a+l)!/j!≤k^(a+l) for each nonzero term. Summing over the ideals proves (2). The same holds for V_b and the reflected lower portion S, with s'_b=mu_r-mu_(r+b).

The strengthened uniform estimate is

    t^e H_a(t) U_a(t) ≼ 2 k^(a+e) P(t),
    1≤e≤a, L≥2k².                                    (3)

For the coefficient of degree l in H_a use binom(s_a,l)L^(-l). If e+l≤a, (1) costs k^(a+e+l), and binom(s_a,l)≤k^l. If e+l>a, put d=e+l-a, so 1≤d≤s_a and l-d=a-e. Apply (2) with d. The elementary factorial ratio gives

    binom(s_a,l)/binom(s_a,d)≤k^(a-e),

since each numerator factor is at most s_a≤k and denominators are at least 1. Thus in either case the term is bounded coefficientwise by k^(a+e)(k²/L)^l P. Sum the geometric series ≤2. This replaces the earlier exponential loss from bounding the long factors independently of the omitted-cell subdivisions.

## 2. Positive base includes the long factors

Write m=a+b, s=s_a+s'_b, and retain the positive scalar D_ab of the quartic manuscript:

    D_ab=m! prod_(ell=s+m+1)^k(L+ell) prod_(ell=0)^(s-1)(L+ell).
    H_ab(t)=prod_(ell=0)^(s-1)(1+t/(L+ell)),
    J_m(t)=prod_(ell=1)^m(1-t/ell),
    Q_L=sum D_ab H_ab J_m U_a V_b.

Instead of the old constant-factor base, use

    B(t)=sum D_ab H_ab U_a V_b.

All B coefficients are nonnegative. Every ideal pair counted by U_aV_b retains d≤k-(m+s) cells by the preceding telescoping bound, including m=0. Thus H_ab times its order polynomial has degree ≤k-m. We use

    H_ab ≼ H_a0 H_0b
    D_ab/D_00 ≤ m!/L^m
    D_ab/D_0b ≤ 2 (m!/b!) L^(-a)

and the symmetric ratio. The first is immediate by resetting the denominators of one group of long factors; the others are the exact D ratio computation of the quartic proof (valid for L≥2k(k+1), in particular the threshold below).

For k≥2 and L≥160k², set x=2k²/L≤1/80 and z=4x≤1/20. We prove

    (3/4) B_j ≤ q_j ≤ (5/4) B_j     for all 0≤j≤k.        (4)

Bound the entire nonconstant part of J_m in absolute coefficient value. If only one of a,b is positive, apply (3) to each of its short-factor powers e≥1. Since

    sum_e |[t^e]J_m| k^e = prod_(ell=1)^m(1+k/ell) ≤ (2k)^m/m!,

the relative charge to the full parent D_00 P S is at most 2x^m.

For a,b>0, distribute the m short factors between the two sides as follows: the larger side c=max(a,b) receives denominators 1,...,c, the smaller side d=min(a,b) receives denominators c+1,...,m (ties arbitrary). Expand the product, and classify by which side contributes positive t powers.

* Both sides contribute: (3) on each side, H_ab≼H_a0H_0b, and the same complete short-factor sum give relative charge at most 4x^m to D_00PS.
* Only the smaller side d contributes: restore that side using (3), keeping H on the unchanged side. The weighted short-factor sum for denominators c+1,...,m is at most (2k)^d c!/m!. In the D ratio to the single-side parent the m!/c! cancels, leaving charge at most 4x^d.
* Only the larger side c contributes: its weighted short-factor sum is at most (2k)^c/c!, while the D ratio has m!/d!. This gives charge at most 4 binom(m,c)x^c≤4(4x)^c=4z^c, since m≤2c.

This accounts for every nonconstant monomial of J_m exactly by its contributing sides, and bounds its absolute contribution, including long factors. For the full parent there are at most two single-side pairs per m and at most m-1 double-side pairs per m, so total relative charge is at most

    4 sum_(m≥1)x^m + 4 sum_(m≥2)(m-1)x^m
      = 4x/(1-x)^2 < 1/4.

For each parent retaining exactly one side, sum over all possible positive removed-side counts a: the total relative charge is at most

    4 sum_(a≥1)z^a = 4z/(1-z) ≤ 4/19 < 1/4.

The parent weights are distinct summands of B_j; summing these inequalities bounds the absolute perturbation by B_j/4. This proves (4), with no separate large-long-factor error.

## 3. Adjacent bound with degree-deficit charges

For any summand of B(t), take a particular long-factor monomial t^l and retained order polynomial of size d. At coefficient j its contribution has (k-j) split as

    k-j=(d-(j-l))+(k-d-l).

The retained-degree part uses the prior adjacent order-polynomial inequality (quartic §3), yielding total at most binom(k,2) B_(j+1). The deficit is nonnegative, at most k, and occurs only when a+b>0 (the full parent has d=k,l=0). To bound its total, charge k t H_ab U_aV_b to a parent by restoring the larger positive side c≥d, applying (3) at e=1 and retaining the other side's long factors. Relative to that parent, the D ratio is ≤2(m!/d!)L^(-c)≤2(2c/L)^c. Thus the cost is at most

    4 k² (2ck/L)^c ≤ 4 k c x^c,

because (c/k)^c≤c/k for 1≤c≤k. For a fixed parent the sum is ≤4k x/(1-x)^2; the full parent can receive both orientations, so use 8k x/(1-x)^2≤k/5 for x≤1/80. Hence

    (k-j) B_j ≤ (binom(k,2)+k/5) B_(j+1),
    (k-j) q_j ≤ (5/3)(binom(k,2)+k/5) q_(j+1)
              ≤ k² q_(j+1),    0≤j<k.                (5)

This is the same adjacent bound as before but under a quadratic, not quartic, hypothesis.

## 4. Endpoint masses and two-stage radix

Again set A=2k², degree-k normalized endpoint coordinates f_r, and c in {1,2} equal to the number of nonempty portions U,V. The alternating-pair argument of the quartic proof with (5) gives f_0=q_0/A^k≥0 and f_r≥q_r/(2A^(k-r)) for r≥1.

For every c≤r≤k there exists a connected r-block flag of the full size-k union P S, by the connected-flag identity and its strictly positive coefficient in degree r. Every connected block of size n_i has linear coefficient b≥1/(n_i 2^(n_i-1))≥4^(-(n_i-1)); its perimeter is at most n_i. Thus one such flag already gives

    [t^r](P S) ≥ 4^(-(k-r))/r!.

Consequently (4), D_00≥L^k, and r!≤k^r imply

    f_r≥3 L^k/(8 r! (4A)^(k-r))
        ≥ (3/8)(L/(4A))^k (4A/k)^r
        ≥ 3 k 20^k ≥3k A,        c≤r≤k.

Here L≥160k², A=2k², and 20^k≥2k² by induction. If c=1, apply the strengthened conductor of the quartic proof directly.

If c=2, do NOT require f_1 to be large. The constant term is exactly q_0=D_pq, because a cofactor ideal sum has constant 1 only when all its rows are flagged (empty ideal) and zero otherwise. Restore the side having more rows a=max(p,q)≥1, and let b be the other number. Its full connected order polynomial has linear coefficient ≥k^(-a) by the same perimeter bound as (1). From the appropriate scalar D ratio and (4),

    q_1/q_0 ≥ (3/8) (L/(2ak))^a
             ≥ (3/8)(80k/a)^a ≥30k.

For the last inequality, (k/a)^a≥k/a and 80^(a-1)≥a. In particular q_1≥kq_0.

Use the radix constant subtraction W from quartic §5, with degree k. It is a nonnegative integer sum of words all of whose shifts are at least 1, so [t]W≤k W(0)=kq_0 (differentiate a product at zero and sum the reciprocals of its shifts). Thus R=(Q_L-W)/t is an integer polynomial of degree ≤k-1 with R(0)≥0. For every endpoint index j≥1 of R, its coordinate equals the index j+1 of Q_L-W. The loss from the radix digits in each coordinate is at most k(A-1), so these coordinates are at least

    3kA-k(A-1) ≥ (2(k-1)-1)(A-1).

Apply the strengthened conductor to R in degree k-1 (including k=2, degree one). This is the second radix subtraction plus ordinary carry, and gives Q_L as W+tR, an unscaled nonnegative integer sum of length-k words at {0,1,A}. The proof of the strengthened conductor already handles arbitrary degree ≤d and a nonnegative constant. The required total high-coordinate budget is at most (3k-3)(A-1), corresponding to k constant-digit levels, k-1 second constant-digit levels, and k-2 carry levels.

Adjoin the length-L rising factorial, whose largest shift L-1 exceeds A. The geometry and height obstruction from the quartic proof establish optimality and the passage to h≥160k². This finishes the theorem.

## 5. Evidence and limits

- [Exact diagnostic](../sims/long_row_quadratic70.py), deterministic seed 704442, importing the first checkpoint's rational polynomial and determinant routines. PASS 394 connected marked-row patterns, 275 two-stage radix patterns, 117,747 refined extension inequalities (including all subdivision inequalities and all long-factor powers), 85,425 nonzero compressed integer word terms, every polynomial reconstruction exact.
- The diagnostic includes an exact k=2000 example showing the first coordinate can be small at the new threshold. Take p=q=k/2 singleton rows above/below the marked row, with upper rows attached at its right endpoint, lower rows at its left endpoint. Then all s=0, cofactor ideal sums are chain polynomials, q0=k!, and

      q1 = 2 sum_(u=1)^(k/2) (k-u)! prod_(ell=k-u+1)^k(L+ell)/u - k! H_k.

  At L=160k², A=2k², exact integers/rationals give q1≥kq0 and 0<(A q1-kq0)/A^k<1. Hence the previous demand that every nonconstant endpoint coordinate be larger than the carry budget is genuinely unsuitable at this threshold. No sampling or numerical approximation in this check.
- [Lean scalar core](../sims/LongRowQuadratic70.lean), six declarations checked with Lean 4.36.0-rc2, warningAsError true, only propext and Quot.sound; linear residual lemma axiom-free. Includes total three-stage budget, cap arithmetic, high-coordinate growth, parent budget, final ratio. The determinant, connected flags, and subdivision proof are analytic; not a full kernel formalization.
- Earlier monotone flag theorem, signed cofactor formulas, connected-complement property, and strengthened conductor are in the quartic proof; their source bridges are credited there. This is a new all-order strengthening, not an independent review of the original disproof, and not a solution of the general repaired bound. Independent review and scoped external priority remain open.
