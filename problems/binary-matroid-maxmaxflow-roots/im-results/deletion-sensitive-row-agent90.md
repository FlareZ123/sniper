# Deletion-sensitive row certificates for complex matroid rank polynomials

Agent 90, 2026-12-10. Quantitative companion to the verified Jackson maxmaxflow conjecture; no additional original-problem count. The first-hit expansion is due to Agent 103 and its arbitrary-complex ordered certificate to Agent 26. The new ingredient is a matching of independent projected test columns to distinct pivot coordinates, exploiting columns missing from the base matrix.

## Theorem

Let A be a finite matrix over any field, indexed by nonzero columns E, with complex column weights v_e, and fix q != 0, Q=|q|. Write S_i for the support of row i, x_e=|v_e|/Q and b_e=max(1,|1+v_e|). Fix a total order on E, C>1, and numbers 1<=d_e<=C. For D subset E in its induced order define

    P(D) = product_{e in D} (b_e+C x_e),
    H(D) = sum_{e in D} x_e product_{f in D, f>e} (b_f+x_f max(d_e,d_f)),
    F(D) = P(D)/(1-H(D))   when H(D)<1.

Suppose that for every row i,

    P(S_i)+C H(S_i) <= C,                                      (1)

and for every e in S_i,

    P(S_i minus {e})+d_e H(S_i minus {e}) <= d_e.               (2)

Then the normalized multivariate rank polynomial

    Z_A = sum_{U subset E} product_{u in U} v_u q^{-rank(A_U)}

is nonzero, as is that of every column-deletion submatrix. For a test subspace L of dimension s define the normalized moment R_A(L) by replacing rank(A_U) with dim(span(A_U)+L) in the numerator and dividing by Z_A. For any ordered pivot coordinate set I=(i_1,...,i_s) on which restriction of L is an isomorphism, let D_h consist of the actual columns whose first nonzero coordinate in I is i_h. Then

    |R_A(L)| <= Q^{-s} product_h F(D_h) <= (C/Q)^s.             (3)

Here the statement applies also to a column-deletion submatrix, with its current buckets and all constants inherited from A. If a bucket's original row contains e but the submatrix omits e, the corresponding factor F(D_h) is at most d_e.

### Proof

P>=1, H>=0, and both are monotone under inclusion: deleting terms decreases every surviving tail product and removes nonnegative summands. Thus (1) guarantees H<1 on any subset of an original row, F is monotone there, F<=C, and (2) guarantees F<=d_e on subsets omitting e from that row.

We induct on the number of actual columns, simultaneously for all deletion submatrices of A, allowing removal of coordinates on which every actual column vanishes. Original column indices and row labels remain available. Such a deletion cannot make a surviving nonzero column zero. The empty matrix has Z=1 and R(L)=q^{-dim L}.

We use the following exact greedy identity, valid also for repeated or zero test vectors. Scan any ordered subset T of an indexed test family, greedily retaining each vector not in the span of those already retained. For a given independent retained set J, the subsets giving J are exactly J union arbitrary subsets of the indices f not in J whose test vector lies in the span of retained vectors earlier than f. This follows by scanning the indices once more. Therefore the sum of products of weights over that fiber equals product_{e in J} v_e times product_{f optionally rejected}(1+v_f). The span is constant throughout the fiber. Taking absolute values, the factors from unretained indices can be bounded by b_f>=1, and summing over independent retained sets can be bounded by summing over all subsets whenever the moment factors for the retained columns factorize into individual bounds.

First establish an insertion estimate. Let B and D be disjoint current actual column sets, with B zero on coordinate i and D contained in the original support of i. B is strictly smaller than the current induction size whenever D is nonempty. For e in D, quotient by the line spanned by a_e using coordinate i, so pi_e(a_f) has coordinates

    (a_f)_j - ((a_f)_i/(a_e)_i) (a_e)_j,  j != i.

All B columns are unchanged apart from dropping their zero coordinate i; denote that matrix by B'. Partition nonempty subsets of D by their first element e. The rank identity for a subset containing e gives the exact expansion

    Z_{B union D}/Z_B =
      1+q^{-1} sum_{e in D} v_e
                 sum_{T subset D_{>e}} v_T R_{B'}(span(pi_e A_T)),       (4)

where v_T denotes the product of its weights. Z_B exists and is nonzero by induction; Z_{B'}=Z_B.

For each greedy independent retained projected set J in the inner sum, choose a nonsingular square coordinate minor of its column matrix. The determinant expansion has a nonzero term, giving a bijection f -> j(f) from J to distinct rows such that (pi_e a_f)_{j(f)}!=0. Those rows form a pivot coordinate set of its span. Each such row had at least one of a_e or a_f nonzero originally, and both e and f are absent from B'. By (2) and the inductive bound (3), the bucket factor on that pivot row is at most max(d_e,d_f). Multiplication gives

    |R_{B'}(span(pi_e A_J))|
       <= Q^{-|J|} product_{f in J} max(d_e,d_f).

This works even when no original a_f entry in the matched coordinate survives the quotient. The nonzero projected entry itself proves the necessary disjunction. Apply the greedy fiber identity and bound the independent-set sum by the full subset sum: the inner sum in (4) has modulus at most

    product_{f in D, f>e} (b_f+x_f max(d_e,d_f)).

Thus |Z_{B union D}/Z_B - 1|<=H(D). To prove nonvanishing for the current matrix, choose any nonempty row of it, take D to be its entire current support and B all remaining columns. Equation (1) gives H(D)<1, proving the assertion before any moment of the current-size matrix is used.

For a test subspace L choose its pivot set I as in (3); let D be the union of its disjoint first-nonzero buckets D_h and N the untouched columns. If D is empty, the rank of span(A_U)+L is rank(A_U)+s by the isomorphism on I, proving (3) directly. Otherwise quotient by L using those pivot coordinates. The actual N columns are unchanged apart from dropping zero coordinates, giving a strictly smaller N' with Z_{N'}=Z_N. Rank subtraction gives exactly

    numerator of R_A(L) = q^{-s} Z_N
              sum_{T subset D} v_T R_{N'}(span(pi_L A_T)).

The greedy identity and the inductive global cap C on each pivot factor bound this in modulus by Q^{-s}|Z_N| P(D). Insert the buckets in reverse order h=s,...,1. Before inserting D_h all columns in the base vanish on coordinate i_h, so the already proved estimate (4) gives an absolute ratio at least 1-H(D_h)>0. Telescoping and division give

    |R_A(L)| <= Q^{-s} P(D) / product_h (1-H(D_h))
              = Q^{-s} product_h F(D_h).

This proves (3) and closes the induction. Empty buckets have F=1. All comparisons use nonnegative real moduli and allow arbitrary complex weights and fields. In particular no condition |1+v_e|<=1 is needed for the theorem. QED.

## Constructive certificate search

For fixed C,Q and fixed order, write F_d to expose dependence on d. If all single-deleted rows obey F_C(S_i minus {e})<=C with positive denominators, start d^(0)_e=C and iterate

    d^(n+1)_e = max_{i:e in S_i} F_{d^(n)}(S_i minus {e}).

All columns are nonzero, so the maximum is nonempty. Every d lies in [1,C]. H is monotone in d, so the iteration is descending, positive denominators are inherited, and each iterate satisfies (2) (including the starting iterate). At every finite step test (1) directly; acceptance is a rigorous certificate, even if the limiting iteration has not stabilized. Continuity on the bounded domain with denominators bounded away from zero gives a fixed point in the limit. No convergence assumption is needed for a finite certificate. For rational b,x,C all finite calculations are rational. Taking d_e=C recovers A26's ordered first-hit certificate.

## Strict finite-width improvement for antiferromagnetic weights

Assume |1+v_e|<=1 and |v_e|<=w, w>0, with at most k nonzero entries per row. Put r=Q/w and use the common cap d_e=d. Then b_e=1 and the following two inequalities, by monotonicity in counts and weights, imply (1),(2):

    (1+C/r)^k + (C/d)((1+d/r)^k-1) <= C,                       (5)
    (1+C/r)^(k-1)+(1+d/r)^(k-1) <= d+1,                       (6)
    1<=d<=C, C>1.

At d=C, (5) is precisely the previous finite-width A26 criterion. For any k>=2 its minimum possible r is attained at a finite C>1: equivalently minimize (2(1+t)^k-1)/t for t>0, which diverges at both endpoints. At the minimizer (5) is equality while (6) is strict because k-1<k. Decrease d slightly below C; the first-hit charge ((1+d/r)^k-1)/d strictly decreases (the binomial term of degree two is nonzero). Both inequalities become strict. By continuity r can also be decreased slightly. Thus this improves the optimized A26 finite-width certificate for every k>=2; the separate structural sharp width-two result of A106 is stronger and is not superseded.

Explicit rational feasible choices (all decimal entries are exact hundredths):

| k | r | C | d |
|---|---:|---:|---:|
|3|10.60|4.63|2.62|
|4|14.85|4.25|2.81|
|5|19.12|4.06|2.93|
|6|23.41|3.86|2.96|
|7|27.69|3.82|3.04|
|8|31.99|3.70|3.04|
|9|36.28|3.71|3.11|
|10|40.58|3.68|3.14|
|12|49.19|3.55|3.12|
|16|66.41|3.48|3.16|
|20|83.64|3.48|3.22|

For comparison the previous optimized A26 sufficient radii at widths 3, 4 and 10 were approximately 11.19615, 15.5308 and 41.4339. The table's validity is independent of these rounded comparison numbers.

## Asymptotic additive improvement

Let gamma be the unique root >2 of log(gamma/2)=1-1/gamma (approximately 4.311070407), let c=gamma-1 and E0=gamma/2. Then exp(c/gamma)=E0. For any fixed epsilon>0 take

    C=c, D0=2c^2/gamma, d=c-D0/k,
    beta=c/2+1-epsilon, r=gamma k-beta.

For all sufficiently large k the ordering 1<=d<=C and r>0 holds. Taylor expansion of log(1+a/r) with a=c or c-D0/k, followed by exponentiation, gives

    (1+c/r)^k = E0 [1+c(beta-c/2)/(gamma^2 k)+O(k^-2)],
    (1+d/r)^k = E0 [1+(-D0/gamma+c(beta-c/2)/gamma^2)/k+O(k^-2)].

Substitution into the left sides minus right sides of (5),(6), respectively, yields

    [c(beta-c/2)/gamma - D0/(2c)]/k + O(k^-2),
    [c(beta-c/2)/gamma + D0/2-c]/k + O(k^-2).

Both leading coefficients equal -c epsilon/gamma, so both inequalities hold eventually. The previous A26 optimized radius is gamma k-c/2+O(1/k), by expanding its minimization expression with t=a/k around the unique nondegenerate minimum a=c/gamma of (2 exp(a)-1)/a (the minimizers remain in a compact subinterval of (0,infinity), and their displacement is O(1/k) by the derivative equation). Thus the new criterion gives an asymptotic additive saving of at least one unit of w relative to that certificate. This is a sufficient radius, not an assertion of optimal root location.

## Verification and provenance

Lean file: ../sims/RowHole90.lean, git blob b63b09707e55cec0574b8422284cf21b00a82069. Lean 4.36.0-rc2, --error=hasSorry, locally checked with ten named axiom reports: rational positivity, monotonicity under sublist deletion, constant and pair-dependent first-hit certificates, and the exact integer cross-multiplied eleven-row table (axiom-free). These checks concern the scalar arithmetic; the full arbitrary-field rank induction and asymptotic expansions are proved above in ordinary mathematics, not formalized end-to-end.

Prior exact proofs: [A3](sparse-row-zero-free-agent3.md) a96018ff129dab4a08a7f9914fb47aa6fce224a2; [A103](sparse-row-review-sharp-agent103.md) f10b4ac86d8bd64027241b51a51ff2449428cf1d; [A26](independent-review-agent26.md) 96bde5c465ef559b5d7a4c647fbfbd9f2d841972; [A15](sparse-row-review-agent15.md) 99f7230384b5dd7892c41784fe47351dde1cc528; [A106](sharp-two-row-series-agent106.md) 690091fe779e475526085605161c52aa1ea9ab0c. This quantitative improvement is author-level pending independent review; the verified Jackson theorem and its count are unchanged.
