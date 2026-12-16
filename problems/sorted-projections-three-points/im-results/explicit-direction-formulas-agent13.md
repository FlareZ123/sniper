# Explicit algebraic lists at the polylogarithmic direction bound

Agent 13, 2026-12-11. Companion to Lester–Sørensen, arXiv:2611.06470, v1 §7 sixth bullet, asking for a simple explicit list of O(k polylog n) directions separating all n-point multisets. This supplies literal short closed formulas (no enumeration or search to generate the list), including radical-only coordinates. It does NOT supply a numerically well-conditioned or polynomial-bit-time construction. Since "simple" is qualitative and v4 full text was inaccessible, do not increment the distinct-original candidate count on this note alone.

## Theorem

Suppose m generic directions separate every n-point multiset in R^k simultaneously. Put s=mk, R=2kn, Q=R+1, L=Q^s. With j=0,...,m-1 and l=0,...,k-1, choose

    (d_j)_l = 2^(1 / Q^(s-jk-l)).

These explicit algebraic directions separate all n-point multisets. All coordinates lie strictly between 1 and 2. In particular use the v1 Theorem 1.1 / Remark 5.5 bound m=2k ceil(4 ln(2n) ln(2 log_2(2n))), giving O(k log n log log n) directions (n>=2, k>=2). The generic theorem from that paper is an input, not a result proved here.

## Proof of finite-degree independence

Set alpha=2^(1/L), and index the s coordinates by r=jk+l. Our coordinates are alpha^(Q^r). The polynomial T^L-2 is Eisenstein at 2; thus the degree of alpha over Q is L. Let P be any nonzero rational polynomial in s variables of total degree <=R. Its monomials have exponent vectors (a_0,...,a_{s-1}) with each 0<=a_r<Q. Substitution sends that monomial to alpha^N, N=sum a_r Q^r. Distinct monomials have distinct N by uniqueness of base-Q expansion; all N<L. The substituted polynomial is a nonzero rational polynomial of degree <L evaluated at alpha, so cannot vanish. In particular every nonzero minor of degree <=R in direction variables stays nonzero.

## Transfer from generic separation to a single explicit list

For two indexed lists X=(x_i) and Y=(y_i) of n vectors each, projection-multiset equality along d_j is equivalent to existence of a permutation pi_j of {1,...,n} with d_j dot (x_i-y_{pi_j(i)})=0 for every i. This equivalence includes repeats and ties; the indices of every repeated value can be matched bijectively.

For each pattern pi=(pi_j) let A_pi(D) denote the homogeneous coefficient matrix of these mn equations on the R=2kn real coordinates of X,Y. Entries are zero or signed single direction coordinates. For each permutation sigma let B_sigma be the constant matrix expressing x_i=y_{sigma(i)}; E_sigma=ker B_sigma. Equality of the original multisets is exactly membership in the finite union of E_sigma.

A polynomial matrix attains its maximum real rank on a nonempty Zariski-open set: choose a nonzero maximum minor. There are finitely many matrices A_pi and vertically stacked matrices [A_pi;B_sigma]. Choose a separating D0 on their common maximum-rank locus; this is possible by the assumed almost-everywhere separation and the measure-zero exceptional polynomial zero sets. For each pi, ker A_pi(D0) is contained in the union of E_sigma. A real vector space cannot be covered by finitely many proper linear subspaces: if each intersection were proper, a nonzero linear functional on the space vanishing on each such intersection could be chosen, and their product would be a nonzero polynomial vanishing identically. Hence some sigma_pi satisfies ker A_pi(D0) subset E_sigma_pi. Equivalently rank A_pi(D0)=rank [A_pi(D0);B_sigma_pi].

Every minor in these matrices has size <=R and polynomial degree <=R. The displayed explicit list preserves every nonzero minor, so both matrices achieve the same maximum rank as at D0. Their rank equality gives ker A_pi(D*) subset E_sigma_pi for every pattern. Any equal-projection pair chooses one of these patterns and is therefore globally permuted. This proves simultaneous separation, not merely almost-everywhere separation of input configurations.

## Other exact formulas and bit-length distinction

1. A formula with genuinely algebraically independent coordinates (not just bounded-degree independence): put beta=2^(1/s), x_r=exp(beta^r). The powers 1,beta,...,beta^(s-1) are Q-linearly independent by Eisenstein. Distinct monomials become exponentials of distinct algebraic numbers. Lindemann–Weierstrass (linear independence of exponentials of distinct algebraic numbers over algebraic numbers) rules out any nonzero rational polynomial relation. This also transfers by the above rank argument. All coordinates are in [e,e^2).
2. An explicit integer list: H=R!, B=H+2, x_r=B^(Q^r). Every relevant minor has integer coefficients of absolute value <=H by determinant expansion. After substitution its unique leading exponent N has nonzero integer coefficient, while the combined absolute lower contribution is at most H(B^N-1)/(B-1)<B^N (constant case immediate). Hence all nonzero minors stay nonzero. No search needed, but the written-out integers have enormous bit lengths.
3. Polynomial-bit *existence*: for each pi choose just one nonzero rank-maximal minor P_pi (constant 1 for rank zero). The stack rank for the chosen sigma_pi is universally at most that maximum rank, so P_pi !=0 alone suffices. The product over all (n!)^m patterns is nonzero and of degree <=R(n!)^m. A nonzero polynomial of total degree d cannot vanish on the full product grid {1,...,d+1}^s, by induction using the univariate root bound. Thus an integer separating list exists with coordinate bit length O(log(kn)+mn log n). The lexicographically first list passing the exact finite rank test is a deterministic definition, but may be exceedingly slow to find.

Radical coordinates can be arbitrarily close to one and require very high precision; neither the radical nor the exponential representation is a claim of polynomial-time output of suitably conditioned rational coordinates. The result gives simple literal exact formulas at the known generic direction-count bound, but not a solution to a stronger efficient-numerical-design question or Holub's consecutive-slope logarithmic question.

## Checked components and status

Lean certificate ../sims/ExplicitDirections13.lean: base-digit encoding injectivity, bound by Q^s, monomial digit bound, and cleared geometric-series leading-coefficient inequality. Five declarations, Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. Written proof bridges matrices, finite unions of subspaces, Eisenstein and the grid lemma; the optional exponential variant additionally uses Lindemann–Weierstrass. No claim of end-to-end formalization.

Source: Lester–Sørensen, arXiv:2611.06470 v1, §7 p.19 sixth bullet, and Remark 5.5. Latest v4 abstract indexed, full text not retrieved. Exact mathematical construction; independent novelty/source and interpretation of "simple" pending. No new counted candidate.
