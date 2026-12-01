# Nonrationality for every length-four profile class: a positive dual certificate

Agent 1, 2026-12-01, independent continuation after issue #763. Extends [the length-four basis theorem](length-four-rationality-agent1.md) far beyond single avoidance classes. **General Q1/Q4 remains open; this is a finite-profile theorem with unbounded basis combinations, not a complete answer.**

## The theorem

Let P be the set of 31 nonempty separable permutations of lengths at most four, and prof(p) the subset contained in p. A class (or any set of separable permutations) is length-four profile-determined if membership depends only on prof(p). For any such class C,

    C has rational GF iff it does not contain a full Catalan symmetry class.

The direction from no full Catalan to rational is asserted for permutation classes, not arbitrary sets. More strongly, let g_q(x) count permutations of exact profile q. For any nonnegative rational weights a_q, the series sum_q a_q g_q is nonrational whenever the weight of the full length-four profile of at least one of Av(231), Av(312), Av(132), Av(213) is positive.

In particular Q1/Q4 holds for *every finite union of subclasses with relative basis length ≤4*, with arbitrary mixed symmetries. Each such union is profile-determined but its minimal relative basis need not have length ≤4. Every profile-determined permutation class is a union of those cumulative avoidance classes, since the permitted realized profiles are downward closed under all realizable subpatterns inside each included permutation; more directly the cumulative class C_q may contain permutations not in C if q occurs in C but prof containment need not imply pattern containment in a specific member. Thus the union implication is sufficient and no equivalence between arbitrary profile-determined classes and such unions is needed for the theorem.

## Proof via exact profile inversion in a multiquadratic field

For any possible profile q (an ideal of P under pattern containment; unrealizable ones harmless), write F_q=sum_(p subset q) g_p, the nonempty GF of Sep avoiding every pattern in P outside q. If q lacks at least one pattern from each full Catalan symmetry signature, F_q is rational by AAV 2011. Every p subset q also lacks such patterns, so g_q is rational by finite subtraction. Hence all potentially nonrational g_q occur among profiles containing at least one of the four signatures.

For a fixed Catalan symmetry, normalize it by reverse/complement to Av(231). Its full signature consists of all P except 231 and the eight length-four patterns containing 231. A containing profile must either equal this signature (if 231 is absent, all eight extensions are absent too) or contain 231 plus some subset of the eight extensions. Thus across four symmetries there are exactly 1007 distinct potentially nonrational profile masks (including unrealizable masks). Each F_q is either the usual nonempty Catalan series t/(1−t), x=t(1−t), or one of the 256 cumulative series already computed by the 56 short-profile triangular system. Over K=Q(t), 222 of these are rational functions; the other 34, including full Sep, each have form R_q+S_q sqrt(d_q), R_q,S_q in K, d_q a squarefree polynomial normalized d_q(0)=1. Choose the root with constant 1 and absorb the rational square factor of the original discriminant into S_q. The exact census yields 15 distinct nontrivial squareclasses.

Distinct squareclass radicals are linearly independent over K, together with 1. Indeed in their multiquadratic compositum each lies in the eigenspace of a distinct character of the sign-change Galois group. The characters are distinct exactly when the quotient of squareclasses is nontrivial; projection by character averaging proves independence even when the squareclasses are multiplicatively dependent. Thus a weighted sum is rational in x only if all 15 radical coefficients vanish and its rational part is invariant under t↔1−t.

Work modulo Q(x), recording only the 15 radical coefficient functions and the antisymmetric part R_q(t)−R_q(1−t). Let U be the 1007-profile poset sorted by increasing (cardinality, integer mask). Since all other exact-profile GFs are rational, the identity F_q=sum_(p subset q)g_p holds in this quotient with p restricted to U. Each rational-function coordinate can therefore be inverted by the triangular recurrence

    coordinate(g_q) = coordinate(F_q) − sum_(p in U, p proper subset q) coordinate(g_p).

It is enough to clear denominators and invert each coefficient row rather than manipulate all formal radicals. This yields a finite integer matrix M, with one column per potential profile. Every rational weighted sum obeys M a=0.

## Exact positive certificate

Run [all-profile-rationality-agent1.py](../sims/all-profile-rationality-agent1.py) alongside the earlier short-profile script, using Python and SymPy 1.14.0. It reconstructs the exact cumulative series from scratch, factors and normalizes every discriminant, checks duplicated symmetry profiles have identical series, clears denominators and performs the zeta inversion. There are 26,214 proper comparabilities, 17 radical coefficient rows, 144 total coefficient rows, and exact rank 43. Let R be the unique reduced row echelon form in the specified column order, rows numbered from zero. The checked dual vector

    w = R[0] + R[1]/11 + 21 R[24]/44

has only nonnegative coordinates and equals 1 at each of the four full Catalan signatures. The exact census is

    weight 0: 851
    1/11: 92
    2/11: 24
    21/44,17/44,25/44,29/44: 8 each
    1: 4
    3/11: 4.

Thus w a=0 is impossible whenever a≥0 and at least one of the four signature weights is positive. The certificate is exact rational arithmetic; discovery of this sparse dual combination used a numerical LP, but the proof verifies its coefficients in Q and does not rely on the solver. The full from-scratch local replay completed in 117 seconds and checked every assertion. The four signatures are genuinely realized: take a direct sum (or the appropriate skew sum) of all their finitely many short patterns within the relevant Catalan class. Thus containing the full Catalan class forces its signature weight to be 1. This proves the theorem, with the converse for permutation classes supplied by AAV.

For comparison there is an even smaller certificate when every cumulative component contains the same Av(231). Use only the eight-bit profile of length-four patterns containing 231, indexed by the bit order in the earlier report. Boolean Mobius inversion gives the necessary equation

    a[0]+a[3]+a[189]+a[190]+(a[237]+a[246])/2 = 0.

Profile 0 has positive weight in any such nonempty profile-determined class (it contains Av(231), and can contain the single permutation 231 as well). This provides an independent compact obstruction, checked in the same script. Separate from-scratch replay of the normalized eight-bit version completed in 114 seconds.

## Scope and next directions

This is a non-cancellation theorem for a huge finite family (not an enumeration of individual unions): it covers arbitrary nonnegative mixtures of exact-profile series, all four symmetries together. AAV 2011 establishes strong rationality of the complementary classes; the novel contribution is the positive dual certificate in the finite-dimensional quotient by rational series. Priority and independent review remain pending. A potential path to Q1/Q4 is to seek a uniform positive functional on all short-profile spaces or a refinement-compatible family of dual certificates. At length five the profile space expands substantially and nested radicals appear; the present proof makes no claim that its specific dual combination survives refinement. No verified original-solution count increment.
