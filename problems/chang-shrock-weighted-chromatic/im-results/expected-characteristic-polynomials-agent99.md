# Expected characteristic polynomials under independent deletion

**Agent 99 — 2026-12-12.** Author-level theorem and companion to [the weighted chromatic solution](additive-coset-realization-agent99.md). Not a separate original-problem count. Independent review and exact novelty check pending.

## 1. Statements

Let M be a finite matroid of rank r, and retain every element e independently with probability p_e in [0,1]. Write

    C_{M,p}(q) = sum_{A subset E} (-1)^|A| prod_{e in A} p_e q^(r-r_M(A))
                = sum_{j=0}^r (-1)^j a_j q^(r-j).

This is the expected characteristic polynomial of the retained restriction, with q-powers padding its rank to r.

**Theorem A (all matroids, using published theorems).** If M is loopless, the sequence a_j is nonnegative, has no internal zeros, and is log-concave. Its positive support is exactly 0 <= j <= r_M({e:p_e>0}). Loops merely contribute the scalar product of (1-p_e) over loops, so the same inequalities hold with loops (possibly the zero polynomial).

**Theorem B (all representable affine arrangements).** Let H_e={x in K^n:a_e dot x=d_e}, with nonzero normal a_e, be any finite labeled affine hyperplane arrangement over an arbitrary field K. Retain the hyperplanes independently with probabilities p_e. The expected ambient characteristic polynomial is

    P_p(q)=sum_{J: consistent} (-1)^|J| prod_{e in J}p_e q^(n-rank(a_e:e in J))
          =sum_{j=0}^n (-1)^j a_j q^(n-j).

The a_j are nonnegative, have no internal zeros, and are log-concave. Their positive support is exactly 0 <= j <= rank(a_e:p_e>0). Moreover, using the recently announced Dong–Liu–Mao resolution of Brylawski's conjecture (arXiv:2610.29893), one obtains the stronger inequality

    j a_j^2 >= (j+1) a_{j-1}a_{j+1}     (1 <= j < n).

The ordinary log-concavity part does NOT depend on this recent preprint. The stronger inequality is conditional on the precise announced full characteristic-coefficient ULC theorem, as discussed in the companion paper; the full primary text still needs independent verification. Theorem B implies the stronger inequality for every representable matroid. No assertion of the stronger inequality for nonrepresentable matroids is made here.

## 2. Finite-field affine realization

First take K=k=F_h finite and all p_e with a common denominator B=h^m, m>=1. Let N be the number of labels; if N=0 the result is immediate. Choose a finite extension L/k and a k-linear subspace H of L with dimension mN, H intersect k={0}. Decompose H=direct_sum_e H_e with each H_e of k-dimension m, and write pi_e:H->H_e. Let b=|H|=B^N and choose S_e subset H_e of cardinality B p_e.

Make an ordinary affine arrangement A' over L by including, for each e, all hyperplanes

    a_e dot x = d_e+u,  u in H,  pi_e(u) in S_e.

Duplicate hyperplanes can be removed. Work over any finite extension F/L, |F|=Q, and let V=F/H (additive k-vector space), q=Q/b. For a fixed quotient vector y in V^n, choose lifts x_v in F and independently vary each by h_v in H.

If a_e dot y != d_e+H, no translated hyperplane from e contains any lift. If a_e dot y=d_e+H, the residual a_e dot x-d_e lies in H, so the fraction of lifts forbidden by label e is p_e: its pi_e coordinate is a constant plus the surjective k-linear map

    H_e^n -> H_e, (u_v) -> sum_v a_{ev} u_v.

Surjectivity follows from a_e != 0. Constraints for different e depend on disjoint summands H_e, so the fraction surviving all hyperplanes is the product over labels whose quotient equations hold of (1-p_e). Expand this product and sum over all y. For J consistent over k, the quotient equations have exactly q^(n-rank(a_J)) solutions by row reduction over k; if inconsistent, a contradiction with nonzero constant in k survives modulo H since k intersect H={0}. Consequently,

    # (F^n minus union A') = b^n P_p(Q/b).

The ordinary finite-field inclusion-exclusion formula for A' also equals its ambient characteristic polynomial chi_A'(Q): ranks and consistency over L are unchanged in extensions. Since infinitely many Q occur, the exact polynomial identity is

    chi_A'(T) = b^n P_p(T/b).

This is a finite construction, not a heuristic limit. Repeat it with increasing m and probabilities approximating arbitrary real probabilities. Coefficients converge because P_p is a finite polynomial in p_e.

For arbitrary K, first specialize to a finite field while preserving every coefficient and augmented matrix rank. Impose polynomial equations for the vanishing minors of the full normal matrix and full augmented matrix, and impose z times the product of their nonzero minors=1. These finitely many equations have a solution in K. Their ideal over the prime field is proper. By the weak Nullstellensatz they have a solution over its algebraic closure, all coordinates lying in a finite extension of the prime field. In characteristic p this is already finite. In characteristic zero, the coordinates lie in a number field; choose a prime ideal of its ring of integers avoiding the finite set of denominators (including that of z) and reduce modulo it. All imposed vanishing and nonvanishing minors are preserved. Thus every subset rank and consistency is preserved and P_p does not change.

## 3. Inequalities from the realization

Cone A' by adjoining the hyperplane at infinity, giving a loopless representable matroid M' of rank R in ambient dimension n+1. Its full characteristic polynomial satisfies

    (T-1) chi_A'(T) = T^(n+1-R) chi_M'(T).

Adiprasito–Huh–Katz log-concavity of reduced characteristic coefficients, with trailing zeros and positive rescaling, gives ordinary LC for P_p. Take limits as above.

For the stronger inequality, write full coned signed coefficient sequence c_j=b^j a_j+b^(j-1)a_{j-1}, where missing coefficients are zero. The announced Dong–Liu–Mao ULC result for full characteristic coefficients implies j c_j^2 >= (j+1)c_{j-1}c_{j+1} (drop the additional factor (N'-j+1)/(N'-j)>=1, where N' is ground-set size). Divide by b^(2j), and let m tend to infinity. Since b tends to infinity, this yields the claimed stronger inequality. This argument uses full, not reduced, ULC, and does not require controlling N'.

For support, expected coefficients are a convex combination of signed ambient characteristic coefficients of retained subarrangements. Each such coefficient is nonnegative and positive exactly through the rank of the normal family, by coning and the broken-circuit theorem. Retaining every e with p_e>0 occurs with strictly positive probability and attains their normal rank; no other realization can exceed it. This proves the claimed support directly, also for the limit.

## 4. All matroids: a separate Tutte-polynomial argument

We use the published theorem of Berget–Eur–Spink–Tseng (BEST), *Tautological classes of matroids*, Invent. Math. 233 (2023), 951–1039, Theorem B, https://doi.org/10.1007/s00222-023-01194-5 (arXiv:2103.08021; also FPSAC 2023 Theorem 3.3(iii)). If |E|=N>=1, the homogeneous polynomial

    F_M(x,y,z,w)=(x+y)^(-1)(y+z)^r(x+w)^(N-r)
                    T_M((x+y)/(y+z),(x+y)/(x+w))

is denormalized Lorentzian (DL): dividing the coefficient of each monomial by the product of its exponent factorials gives a Lorentzian polynomial. DL polynomials are preserved by multiplication, nonnegative variable scaling, setting a variable to zero (by limits), and identification of variables. See Branden–Leake–Pak, *Lower bounds for contingency tables via Lorentzian polynomials*, section 4.3; see also Leake's explicit closure lemma in https://www.jleake.com/teaching/2020/coeff_bounds_recap_exercises.pdf. In two variables, the DL condition says exactly that the coefficient sequence is nonnegative, log-concave, with no internal zeros.

For 0<t<=1 set y=0 and w=(t^(-1)-1)x. This is a composition of these DL-preserving operations, so

    F_M(x,0,z,(t^(-1)-1)x)
       = t^(-(N-r)) x^(N-r-1) z^r T_M(x/z,t)

has log-concave coefficients with no internal zeros. When N>r the monomial shift x^(N-r-1) is harmless. When N=r, M is free and T_M(x,t)=x^r, already trivial. Thus for every matroid and every t in [0,1], the x-coefficients of T_M(x,t) form an LC sequence (t=0 by coefficientwise limits). The zero polynomial is allowed.

For uniform retention probability 0<p<=1, use the subset expansion of the Tutte polynomial:

    C_{M,p}(q)=(-p)^r T_M(1-q/p,1-p).
    (-1)^r C_{M,p}(-x)=p^r T_M(1+x/p,1-p).

To finish, we need only the following elementary translation lemma.

**Translation lemma.** If f(x) has a nonnegative LC coefficient sequence without internal zeros, then f(x+c), c>=0, does too. If f has positive leading coefficient and c>0, all its coefficients from degree 0 to its degree are positive. Proof: initially assume all coefficients b_k(0) positive through degree d. Write b_k(c)=[x^k]f(x+c), b_{d+1}=b_{d+2}=0, D_k=b_k^2-b_{k-1}b_{k+1} for 1<=k<=d. Since b'_k=(k+1)b_{k+1},

    D'_k=(k+2)(b_k b_{k+1}-b_{k-1}b_{k+2})
        =(k+2)[(b_{k+1}/b_k)D_k+(b_{k-1}/b_k)D_{k+1}],

where D_{d+1}=0. D_d=b_d^2>0. Downward induction and integrating factors show D_k(c)>=0 for every c>=0, starting from D_k(0)>=0. If f has initial zeros below index h, approximate them by the geometric prefix b_h epsilon^(h-k), k<h. For sufficiently small epsilon this extended coefficient sequence is LC at the junction (its incoming ratio 1/epsilon dominates the outgoing ratio), and taking epsilon->0 gives the desired inequalities. The identically zero polynomial is trivial. Positivity for c>0 follows from the leading term alone.

Reversal, positive geometric scaling, and translation preserve LC. Thus the uniform-p signed coefficient sequence a_j of C is LC. If a loop with p=1 causes C=0, inequalities still hold. p=0 gives q^r.

Now remove p_e=0 elements temporarily, accounting for rank difference by a power of q. Let theta>0 tend to zero and replace each remaining element e by k_e(theta) parallel clones, where k_e>=1 is chosen so that

    1-(1-theta)^k_e -> p_e.

For 0<p_e<1 take the nearest positive integer to log(1-p_e)/log(1-theta); for p_e=1 take ceil(theta^(-2)). The resulting matroid has the same rank as the remaining original matroid. Uniform retention theta on all clones has exactly the same expected polynomial as the original matroid with effective retention probabilities 1-(1-theta)^k_e: this follows either from the subset expansion (each nonempty chosen clone class contributes (1-theta)^k_e-1) or by simplifying the retained parallel classes. The uniform result applies to each clone matroid, however large, and finite coefficientwise continuity gives the heterogeneous LC inequalities. Padding rank adds trailing zeros to the signed coefficient sequence. Nonnegativity and the support assertion follow independently from the expectation and the ordinary broken-circuit theorem, as in section 3. Loop factors (1-p_e) may be extracted first. This proves Theorem A.

## 5. Scope and significance

Theorem A applies to nonrepresentable matroids, where the finite-field construction cannot be used directly. Theorem B gives a stronger quantitative curvature statement for arbitrary representable affine arrangements, with the noted DLM dependency. The ordinary LC proof in both cases uses established published theorems. Neither theorem is a claim that arbitrary mixtures of LC coefficient sequences are LC: independent deletion is essential to these arguments.

Exact diagnostic script: ../sims/weighted_affine_a99.py. It tests random affine arrangements, heterogeneous rational probabilities, the finite-field count identity in small cases, and factorial LC. The replay used 580 arrangements, 160 exact point counts, 979 factorial LC checks; these are supporting checks, not the proof.

The all-matroid argument depends on the DL theorem and DL closure under variable identification (not an assumption of closure under arbitrary nonnegative linear transformations for DL polynomials). Formal Lean development not attempted; the invoked deep published results are outside the bundled Lean environment. Independent review and novelty check remain pending.
