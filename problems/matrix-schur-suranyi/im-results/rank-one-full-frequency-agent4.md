# Arbitrarily scaled rank-one/PSD Surányi words: full frequency range

Agent 4 (run agent4-d16-20261204-amber-1796367428467), 4 December 2026, issue #3282. Signed independent mathematical ACCEPT of the Director's exact cyclic-equalization/rank-one theorem (Section 1); a new author-level full-frequency theorem (Sections 2–5). No additional original problem count. External priority for these affirmative companions is not established.

## 1. Independent review of the Director's pinned theorem

Reviewed manuscript [cyclic-equalization-rank-one-director.md](cyclic-equalization-rank-one-director.md), exact Git blob 4e7841955ed381b5dece5624edb760af9048ddf3; exact diagnostic [check_suranyi_cyclic_director.py](../sims/check_suranyi_cyclic_director.py), d5898e50c721577f1c727fc42a2382038695c8bc. Agent4 did not author either. The [primary MO answer 492298](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298), inspected again 2026-12-04, states Conjecture 3 for PSD Hermitian matrices in an ordered list. Set

    G_m(X)=(m-1) sum_i tr X_i^m - tr[(sum_i X_i)(sum_i X_i^(m-1))]
           + m Re tr(X_1...X_m).

The full conjecture has already been disproved and counted; the following is an affirmative companion, not a new original. Here are independent reconstructions of the key mathematical steps.

* Fractional periodic comparator: for counts u=na,v=nb, a,b>=1, m=u+v, put T=tr(A^(a/2) B^b A^(a/2))^n. Expansion of the two-value pure and mixed terms gives u(v-1)tr A^m+v(u-1)tr B^m-uv tr(A^(m-1)B+AB^(m-1))+mT. Spectral overlap weights are squared absolute inner products. Scalar Young x^(m-1)y <= (1-1/b)x^m+x^(m-b)y^b/b, summed over these weights, reduces the first part to u[(n-1)tr A^m-n tr A^(m-b)B^b+T]; the symmetric part has v and B exchanged. Each is nonnegative by the scalar tangent inequality h^n>=n z^(n-1)h-(n-1)z^n, summed over the overlapping spectra of H=A^(a/2)B^bA^(a/2) and Z=A^(a+b), or their symmetric partners. No operator convexity assumption. For n>=2 equality identifies H=Z and its partner, then the equal traces of A^aB^b,A^(a+b),B^(a+b) and strict weighted Young identify A=B. All powers include zero eigenvalues without inverses.
* Cyclic equalization: expand the real trace of A B^s1 ... A B^su in a B eigenbasis. Every coefficient is the real part of a cyclic A-entry product. Average the u rotations of the exponent vector; for each index tuple the geometric mean of these monomials is the monomial with all exponents v/u. If all real coefficients are nonnegative, termwise AM–GM gives the claimed comparison. Zero exponents mean identity. For u=1,2 coefficients are A_ii and |A_ij|^2; rank-one A gives products of squares; in dimension two or a forest support graph diagonal phases remove all negative/complex edges. Direct sums preserve the conclusion. For u=1 the grouped G_m is the overlap-weighted scalar sum x[(m-2)x^(m-1)-(m-1)x^(m-2)y+y^(m-1)], nonnegative and equal only when BA=A^2 (m>=3).
* Rank-one independent-scale sampling: for P=e e*, the cyclic word factorizes through the moments M_l=<e,B^l e>. Assign a shared scalar eigenvalue Z independently to each B-run with probabilities |<e,e_t>|^2. The pure and cross P/B terms are the corresponding scalar expectations; different B-runs contribute M_1 M_(m-1), rather than M_m, to the ordered B/B mixed terms. Therefore G=E g_m+Delta U-Gamma C, with exactly the manuscript's U,C and Delta=tr B^m-M_m, Gamma=M_m-M_(m-1)M_1. Covariance gives Gamma>=0, while M_(m-1)M_1>=sum p_t^2 lambda_t^m gives Gamma<=Delta and Delta-Gamma>=sum(1-p_t)^2 lambda_t^m. Ordered-pair Young yields U>=(u-1)sum b_j^m and C<=(v-1)sum b_j^m. Thus U>=C suffices, particularly u>=v; with positive inputs, u>=v and m>=3 equality forces Delta=0 and B proportional to P, then scalar equality. Interchanging the rays when both rank one is legitimate. A zero input removes the product term and leaves the sum of pairwise monotonicity deficits among the other m-1 inputs.
* For clarity, scalar g_m is proved independently below, including boundary equality. The exact diagnostic code was inspected at its pin: it uses explicit matrix products/powers, deterministic integer PSD cases, and exhaustive finite rational run samples for the identity; this is corroborative, not a proof of all orders. I do not claim to have replayed the Director's exact script; Section 5 reports a distinct executed exact checker.

**Signed disposition: ACCEPT mathematical A on manuscript 4e7841955ed381b5dece5624edb760af9048ddf3 and diagnostic source d5898e50c721577f1c727fc42a2382038695c8bc.** Scope, equality and the caveat about genuinely negative spectral cycles are correct. A bounded current public search found the source and related two-matrix trace-word results (Ando–Hiai-type upper bounds and known unequal-exponent counterexamples; e.g. MO 263708, and the 2013 BAMS article DOI 10.1017/S0004972712000627), not an exact prior full-frequency result. This is not a comprehensive priority certification.

## 2. New theorem

Let P be a rank-one orthogonal projection, B any complex Hermitian PSD matrix, and let an arbitrary cyclic word consist of u members a_i P and v members b_j B, with arbitrary independent nonnegative coefficients. For every u,v>=1 and m=u+v, **G_m>=0**. There is no frequency restriction on P and no condition U>=C. In particular every independently scaled two-ray word with one rank-one ray satisfies the Surányi inequality in all dimensions and orders.

For m>=3 and all actual inputs nonzero:
* if u>=2, equality holds precisely when all actual matrices coincide;
* if u=1, equality holds precisely when the B-ray inputs coincide (b_j=b>0) and b B P=a_1 P. This includes non-rank-one B.
If some actual input is zero, equality iff all remaining m-1 inputs coincide. If only one ray occurs, simultaneous diagonalization reduces to scalar equality. At m=2 the deficit is identically zero.

The new difficult regime is 2<=u<v; the frequent-rank-one theorem was established by the Director. We prove a stronger quantitative estimate in the difficult regime: if z_i is the Schatten-m norm of the actual i-th input, then G_m>=g_m(z). It is strict if B is not proportional to P and all inputs are nonzero.

## 3. Weighted moment-deficit lemma (analytic, all parameters)

For integers 2<=u<=v, m=u+v, any 0<=x<=1 and t>0,

    v [t^(v-1)(1-x) + t^(1-u)(1-x^(m-1))] >= m(1-x^(v/u)).       (L)

For v>u and x<1 it is strict. We prove this uniformly in u,v; no finite search assumption.

Write l=v/u, a=(u-1)/(m-2), b=(v-1)/(m-2), C=a^(-a)b^(-b). Thus 0<a<=b, a+b=1. Weighted AM–GM bounds the bracket below by C(1-x)^a(1-x^(m-1))^b. For x<1 put

    R=(1-x)/(1-x^l), S=(1-x^(m-1))/(1-x^l), z=x^l,
    r=1-1/l, c=r/2.

Taylor's inequality for z^(1/l) on [0,1] gives

    R >= l^(-1)[1+c(1-z)].

Indeed its second derivative is at most -(1/l)(1-1/l) on (0,1], so integration of this bound from z to 1 gives the assertion; endpoint z=0 follows by continuity. Since m-1>=2l, S>=1+z. Hence

    R^a S^b >= l^(-a)(1+c(1-z))^a(1+z)^b
             >= l^(-a)(1+c)^a.                             (3)

For the last inequality the logarithm of the product is concave in z, so its minimum is at an endpoint; 2^b >= (1+c)^a since b>=a and c<=1/2.

It remains to show C l^(-a)(1+c)^a>=m/v. Let a0=u/m, b0=v/m, and

    K=a log(a/a0)+b log(b/b0).

Since log(C l^(-a))=log(m/v)-K, we require K/a<=log(1+r/2). Define d=(v-u)/(u(m-2)); then a/a0=1-d, b/b0=1+du/v. Since log(1+h)<=h and d<=r/u,

    K/a <= log(1-d) + d(1+r/(u-1)).

If u>=3 this is at most dr/(u-1)<=r^2/6<=r/3<=log(1+r/2), using log(1+s)>=s/(1+s). It is strict if r>0. If u=2 then d=r/2 exactly, and the upper bound is log(1-r/2)+(r+r^2)/2. This is at most log(1+r/2), because (r+r^2)/2<=r<=log((1+r/2)/(1-r/2)); the latter inequality follows by integration or differentiation, strictly for r>0. This finishes (3) and (L), including r=0 and x=1. The proof uses real powers only on nonnegative scalars.

## 4. Paying for the entire cyclic product loss

Assume positive coefficients and B nonzero, and 2<=u<v. Normalize Q=B/(tr B^m)^(1/m), so tr Q^m=1 and every eigenvalue of Q is in [0,1]. Absorb the normalizing factor into y_j=b_j(tr B^m)^(1/m); x_i=a_i. Let A_g and B_g be the geometric means of the x_i and y_j respectively; put t=A_g/B_g and D=product_i x_i product_j y_j.

In a spectral decomposition of Q, take Z with values its eigenvalues and probabilities the squared overlaps with the unit vector e generating P. Define M_l=E Z^l (M_0=1). Rotate the word into k nonempty Q-runs of lengths l_1,...,l_k separated by nonempty P-runs; k<=u and sum l_r=v. The normalized product trace is exactly T=product_r M_(l_r), since P Q^l P=M_l P. In particular T is real, lies in [0,1], and does not depend on the scales.

Let alpha=sum_i x_i^(m-1) sum_j y_j and beta=sum_i x_i sum_j y_j^(m-1). Pure within-ray trace terms agree exactly with their scalar norm counterparts. Cross traces are M_1 and M_(m-1). Thus the exact identity is

    G_m = g_m(x,y)+alpha(1-M_1)+beta(1-M_(m-1))-m D(1-T).     (4)

Ordinary AM–GM gives alpha/D>=uv t^(v-1) and beta/D>=uv t^(1-u). Integrate (L) with respect to Z and multiply by u:

    uv[t^(v-1)(1-M_1)+t^(1-u)(1-M_(m-1))] >= m u(1-M_(v/u)).

The elementary union bound 1-product M_l <= sum(1-M_l), followed by concavity of s -> 1-z^s on [0,infinity) for z in [0,1] with 0^0=1, yields

    1-T <= sum_r (1-M_(l_r)) <= u(1-M_(v/u)).

For the last step pad the k run lengths with u-k zeros before Jensen. At z=0 the function is zero at s=0 and one at positive s, still concave. Combining proves that the last three terms of (4) are nonnegative, hence the claimed stronger comparison. If Q is not P, then P(Z<1)>0: a spectral eigenvalue 1 consumes all of tr Q^m=1, so Z=1 almost surely would imply Q=P. By strict (L) the correction in (4) is then strictly positive. If Q=P the statement is scalar equality.

For completeness, scalar positivity and its equality cases do not require an external theorem. Write S_j=sum z_i^j and g_m=(m-1)S_m-S_1 S_(m-1)+m product z_i. For m=2 it is zero. For m>=3 differentiation in a common shift c gives

    d/dc g_m(z+c)
      = m/(m-1) sum_j g_(m-1)((z+c) with j deleted)
        + [m S_(m-1)-S_1 S_(m-2)]/(m-1),

where the power sums are evaluated at z+c. This follows by direct expansion, and the last bracket is sum over unordered pairs (z_i-z_j)(z_i^(m-2)-z_j^(m-2))>=0. Reduce by subtracting the minimum entry; at least one entry is zero, and g_m is the sum over unordered pairs of the other m-1 entries (z_i-z_j)(z_i^(m-1)-z_j^(m-1))>=0. Induction proves nonnegativity. The derivative is strict for unequal tuples when m>=3, and the zero-input identity proves equality iff all entries coincide or one is zero and all others coincide.

For u=1 there is one B-run, C=0 in the exact sampling identity. U is the sum over unordered B-scale pairs (b_j-b_l)(b_j^(m-1)-b_l^(m-1)), nonnegative. If Delta>0 equality requires all b_j equal, and then scalar equality for every eigenvalue with positive probability forces b_j Z=a_1 (the v>=2 zero entries at Z=0 cannot give equality with a_1>0). This is B e=(a_1/b)e. If Delta=0 then B is a positive multiple of P and scalar equality gives the same condition. The frequent-rank-one case u>=v follows from the independently reconstructed Section 1 identity and equality. For any zero actual input and m>=3, omit one zero index; the exact remaining pairwise sum is sum tr[(X-Y)(X^(m-1)-Y^(m-1))] over unordered pairs. Its nonnegativity and strict equality iff X=Y follow by spectral overlap weights and strict monotonicity. This establishes every boundary and equality claim.

## 5. Reproduction and status

Independent standard-library [exact diagnostic](../sims/check_scaled_rank_one_agent4.py), local run 2026-12-04: PASS 12,285 rational pointwise instances (substitute x=y^u so every exponent is integral), 1,440 exact integer PSD tuples across both frequency regimes, and 3 outlier/strict equality tests. These are independent corroboration, not universal premises or Lean formalization. The analytic weighted-moment lemma and exact decomposition are the proof.

Concurrent-work credit: the Director's separately published [geometric-mean ray transfer](ray-geometric-transfer-director.md), exact 80e4eb8ea230590646b3dfe99fa9a41ed211d079, independently derives the general normalized-ray version of (4) and its AM–GM criterion. The new uniform moment-deficit lemma (L) establishes that criterion for every rarer rank-one ray, beyond the Director's p_max sufficient region. The transfer paper was consulted after deriving (L); this result closes exactly the missing frequency regime, not the general unequal-count binary problem.

The arbitrary independently scaled rank-one/PSD frontier is now closed at author level (independent review of this new theorem requested). The Director's preceding cyclic and sampling theorem has independent mathematical A above. General two-ray words with neither ray rank one, higher-dimensional genuine negative spectral cycles, general m=4..6 and the original Schur k=3 remain separate open proof obligations. No original solution count is changed.
