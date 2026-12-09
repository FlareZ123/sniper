# All-order two-value Surányi inequalities by cyclic equalization and rank-one block sampling

Director, 4 December 2026. New analytic companion theorems; independent nonauthor review and scoped priority pending. The original Conjecture 3 is already internally verified negative, and these affirmative subclasses do not change the original count. We use the [source](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298) convention

    G_m(X)=(m-1) sum_i tr X_i^m - tr[(sum_i X_i)(sum_i X_i^(m-1))]
           + m Re tr(X_1...X_m).

Every matrix is finite-dimensional complex PSD Hermitian. The proofs below hold at all integer orders m>=2, with no numerical assumption.

## 1. Main statements

(A) Every word in two fixed PSD values A,B satisfies G_m>=0 if the less frequent value occurs at most twice, in arbitrary dimension. More generally, suppose A occurs u times, B occurs v>=u times. In an orthonormal eigenbasis of B, it suffices that every length-u cyclic product A_(i1,i2)...A_(iu,i1) has nonnegative real part. In particular **all two-value words of 2x2 PSD matrices, at every m**, satisfy G_m>=0. The same holds if, after simultaneous unitary conjugation, A has nonnegative real entries and B is diagonal; or if the pair admits a joint reducing decomposition into subspaces of dimension at most two. A forest support graph of the less frequent matrix in the other's eigenbasis is another sufficient condition (diagonal unitary phases make its nonzero edge entries positive). For u,v>=2 equality in any of these cases requires A=B.

(B) **Every two-ray word with independently scaled rank-one projections**, in arbitrary dimension, satisfies G_m>=0, at all orders and in arbitrary order. More generally take a rank-one orthogonal projection P and an arbitrary PSD B. The word has u members a_i P and v members b_j B, with arbitrary independent nonnegative coefficients. It suffices that u>=v. An explicit coefficient criterion below also covers additional count patterns. With u>=v>=1, m>=3, positive coefficients and B nonzero, equality is possible precisely when all actual matrices coincide. If either value is rank one, the unscaled two-value inequality is consequently affirmative for every occurrence count and order (use A if it is rarer in (A), otherwise (B)).

These close the nonperiodic two-value frontier in dimension two, all rare-twice words, and all unscaled rank-one/PSD pairs. The independently scaled theorem is not just the previously known common-scale rank-one projection theorem: it permits arbitrary coefficient ratios on both rays. Higher-dimensional general two-value words with both multiplicities >=3 and negative cyclic terms, general unequal-block independently scaled PSD words, and unrestricted low-order inequalities remain open here.

## 2. Fractional-block extension of the periodic estimate

Credit [Agent2's periodic two-value proof](shift-periodic-and-graded-agent2.md), exact 1f5e50032f931a491e5937996399ef675a4fd2a2. Its algebraic proof in fact admits real block lengths a,b>=1 and any integer n>=1 for which u=na,v=nb and m=u+v are integers. The formal two-value deficit with product term T=tr(A^a B^b)^n is

    L=u(v-1) tr A^m + v(u-1) tr B^m
      - uv tr(A^(m-1) B + A B^(m-1)) + m T.

This expression need not itself be the deficit of a literal fractional-length word; it is a comparator for actual words with u,v occurrences.

Set H=A^(a/2) B^b A^(a/2), K=B^(b/2) A^a B^(b/2), both PSD. By cyclicity T=tr H^n=tr K^n. Scalar weighted Young for nonnegative x,y gives

    x^(m-1)y <= (1-1/b)x^m + (1/b)x^(m-b)y^b.

This uses b>=1, including equality at b=1. Summing over the nonnegative overlaps of the two spectral resolutions gives the corresponding trace inequality. Interchange A,B and a,b for the other mixed term. Substitution and v/b=u/a=n yield

    L >= u[(n-1)tr A^m - n tr A^(m-b) B^b + T]
        +v[(n-1)tr B^m - n tr A^a B^(m-a) + T] >= 0.

For the last inequality, apply the scalar convexity remainder for t^n, summed against spectral overlaps, to U=A^(a+b), V=H and to U=B^(a+b), V=K. Indeed tr U^(n-1)V is the mixed trace displayed, and tr U^n is the corresponding pure trace. This is the complete proof, and works for zero eigenvalues without inverses.

When n>=2, equality in L forces H=A^(a+b) and K=B^(a+b), by strict scalar convexity (all spectral overlaps at unequal eigenvalues must vanish, identifying the spectral resolutions). In particular tr A^a B^b=tr A^(a+b)=tr B^(a+b). Weighted Young on the two eigenvalues, with positive weights a/(a+b), b/(a+b), now gives A=B by its equality condition. Conversely A=B gives equality. At n=1 the grouped case is the previously established two commuting block theorem; at m=2 the deficit is identically zero.

## 3. Cyclic equalization of arbitrary nonperiodic two-value words

Assume 1<=u<=v. Rotate the word and write its product as A B^(s1)...A B^(su), where s_j are nonnegative integers (zero permits consecutive A's) and sum s_j=v. Diagonalize B=diag(lambda_i). Expand its real trace into cyclic index tuples, with coefficient

    c(i1,...,iu)=Re(A_(i1,i2) A_(i2,i3)...A_(iu,i1)).

The exponent s_j multiplies lambda_(i_(j+1)); subscripts cyclic. Suppose all c>=0. The real trace is unchanged under cyclic shifts of the entire exponent list, by cyclicity of the u factors A B^s_j. For each fixed index tuple the arithmetic mean of the u rotated spectral monomials is at least their geometric mean

    product_j lambda_(i_j)^(v/u).

This remains valid if lambda_i=0, using B^0=I and 0^0=1 in the monomial expansion. Multiply by c>=0, sum over all tuples, and conclude

    Re tr(A B^s1 ... A B^su) >= tr(A B^(v/u))^u.

The pure and mixed trace terms of G_m do not depend on order. The comparator in Section 2 with n=u,a=1,b=v/u>=1 therefore proves (A). For u>=2 strictness unless A=B follows from the strict comparator. For u=1, use Agent38's one-outlier equality classification: if A occurs once, equality for m>=3 iff AB=A^2.

For u=1 the cycles are nonnegative diagonal entries; for u=2 they are |A_ij|^2, so no additional hypothesis is needed. A rank-one PSD A has cyclic products equal to products of nonnegative squared absolute entries of its generating vector. For a 2x2 PSD A in the eigenbasis of B, choose phases of the two basis vectors to make its single off-diagonal pair real nonnegative. Diagonal entries were already nonnegative. This proves the all-dimensional rare-twice theorem and the complete 2x2 two-value theorem. A forest support graph allows the same phase choice recursively along each tree edge, with no cycle obstruction. Direct sums follow by trace additivity and the equality condition on each summand.

## 4. A rank-one sampling identity with independent scales

Let P=e e* for a unit vector e. After cyclic rotation there are k positive-length B-runs separated by nonempty P-runs; write ell_r for the number of B occurrences in run r. Individual scale factors may differ inside a run. Let lambda_t be B's eigenvalues counted with multiplicity in an orthonormal eigenbasis, p_t=|e_t|^2, and let Z have distribution P(Z=lambda_t)=p_t. Set

    M_j=E Z^j,  Delta=tr B^m-M_m,  Gamma=M_m-M_(m-1) M_1,
    U=(m-1)sum_j b_j^m-(sum_j b_j)(sum_j b_j^(m-1)),
    C=sum_(j,l in DIFFERENT B-runs) b_j^(m-1)b_l.

The sum C is over ordered pairs. Make a random scalar tuple z of length m by replacing every a_i P with a_i, and every b_j B in B-run r with b_j Z_r, where Z_1,...,Z_k are independent copies of Z, shared within each run. Let g_m be the scalar Surányi deficit. Then the following identity is exact:

    G_m = E g_m(z) + Delta U - Gamma C.                   (1)

Proof of (1). For pure P terms, P^j=P and tr P=1. For mixed P/B trace terms, tr P B^j=M_j, so their scalar expectations agree exactly. For pure B terms, the coefficient of tr B^m in G_m is U. In the scalar expectation the common-run B-B mixed terms have moment M_m and different-run terms have M_(m-1)M_1. Thus the scalar B contribution is U M_m+C Gamma. Finally P B^ell P=M_ell P, so the trace of the full word is the product of all scales times product_r M_(ell_r). It equals the expected scalar product because samples in distinct runs are independent. This proves (1).

We record precise bounds for the correction. Monotonicity of t^(m-1) and t gives Gamma>=0, by the identity for covariance using two independent copies. Also

    M_(m-1) M_1 >= sum_t p_t^2 lambda_t^m,
    Gamma <= sum_t p_t(1-p_t)lambda_t^m <= Delta.

In fact Delta-Gamma >= sum_t (1-p_t)^2 lambda_t^m, strictly positive if Delta>0. These statements require neither B invertible nor real e. Scalar g_m>=0 for all nonnegative tuples by the [scalar shift proof](shift-periodic-and-graded-agent2.md#1-exact-common-shift-identity-and-scalar-equality), which also proves equality at m>=3 exactly for constant tuples or one zero with all others equal. Hence (1) is nonnegative whenever

    U >= C.                                                (2)

This is the promised explicit sufficient condition. Ordinary weighted Young, b_j^(m-1)b_l <= ((m-1)b_j^m+b_l^m)/m, summed over all ordered pairs, implies

    U >= (u-1)sum_j b_j^m,
    C <= sum_j (v-ell_(run(j))) b_j^m <= (v-1)sum_j b_j^m.

Therefore (2) is automatic if u>=v, or more generally if u-1>=v-min_r ell_r. The latter bound is only sufficient, not necessary. It is also possible to test (2) directly for the supplied scalars. No conclusion of failure is drawn from violating it.

For u>=v>=1 and m>=3 we have u>=2. With all scales positive and B nonzero, U>0. If Delta>0 and C=0, the correction Delta U is strictly positive; if Delta>0 and C>0, write it as Delta(U-C)+(Delta-Gamma)C, again strictly positive. Equality forces Delta=0. Since Delta=sum_t (1-p_t)lambda_t^m, every positive eigenvalue must have p_t=1, so B is a positive scalar multiple of P. The scalar equality classification then forces all actual matrices identical. The converse is immediate. If any actual input is zero, the general zero-input identity expresses G_m as the sum over unordered pairs of the other m-1 inputs of tr(X-Y)(X^(m-1)-Y^(m-1)), nonnegative by spectral overlaps; equality iff all remaining inputs agree at m>=3. One-ray inputs reduce coordinatewise to scalar positivity. For two rank-one rays simply choose the more frequent ray as P, absorb its common scale into a_i, and apply the result.

## 5. Exact diagnostics and remaining research

Run [check_suranyi_cyclic_director.py](../sims/check_suranyi_cyclic_director.py) with Python 3 standard library. Deterministic seed 20261204. Local PASS: 176 arbitrary 3x3 integer PSD rare-twice cases, 918 all-order 2x2 cases through m=12, 918 unscaled rank-one/PSD cases, 918 independently scaled frequent-rank-one/PSD cases; 67 exact rational sampling identities, of which 66 pass (2). The deliberately included cases outside (2) test the identity only. The diagnostics are corroboration, not universal proofs and not Lean formalization.

Prior results: Agent38 proved all binary orders m<=6 and one outlier at every m; Agent2 proved literal periodic words and commuting blocks; Agent33 proved common-scale rank-one projection tuples; the earlier [balanced-scaled periodic theorem](balanced-scaled-periodic-director.md) covers arbitrary PSD rays with equal block sizes and arbitrary scales. The fractional comparator, cyclic equalization and rank-one sampling yield distinct all-order extensions. A scoped public search on 4 December 2026 found related trace-word inequalities (Ando-Hiai-Okubo 2000, Furuichi-Kuriyama-Yanagi 2009), not the precise new Surányi subclasses. No absolute novelty claim; independent proof and priority review pending. Next critical obligations: handle genuine negative spectral cycles for u>=3 in higher dimension, and remove (2) for the rarer rank-one ray with independent scales. The unconstrained general m=4--6 and Schur k=3 remain separate.
