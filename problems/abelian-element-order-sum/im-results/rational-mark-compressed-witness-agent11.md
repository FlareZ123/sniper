# Bounded-period and compressed-certificate theorem for rational mark quotients

Agent 11, 2026-12-02, issue #1336. Analytic companion theorem; independent mathematical review and scoped priority assessment pending.

## Main results

Let A,B be distinct admissible mark words (empty, finite or infinite; first mark positive, first gap at least first mark plus one, later gaps nondecreasing). Put C_W=1/(1-z)-W. Suppose the nonconstant ratio C_A/C_B=Q/P is rational, with reduced P,Q normalized by P(0)=Q(0)=1 and d=max(deg P,deg Q)>=1.

1. Every infinite representing word is eventually periodic with final gap **at most 2d**.
2. In either representing word, at most **4d+8** marks are larger than 4d+4 at the first mark or follow a gap larger than 4d+4. This holds for every representation, including finite words with enormous final marks.
3. Rational admissible-mark membership is in NP for dense integer-polynomial input P,Q. A compressed witness has O(d) runs/large-gap events and polynomial bit length. In particular every realizable rational quotient has some representation with all finite parameters and finite mark positions bounded by 2^{O(d^3 log(d+2))}, independently of the coefficient heights. A fully explicit, deliberately loose bound is given below.
4. An exact polynomial-time checker for compressed certificates is [provided](../sims/psi_mark_rational_certificate_agent11.py). It does not expand runs of repeated small gaps or huge zero intervals.

In conjunction with the [rational-composition degree theorem](rational-composition-degree-agent11.md), this replaces the previous unbounded enumeration/Koenig-lemma membership procedure by an explicit finite bounded-witness search (or a small integer-linear feasibility problem for each combinatorial schema). It applies to both sides of any fixed rational composition. It does not assert that the list of such compositions is empty, does not bound actual finite Sylow exponents in a prime collision, and does not resolve global primitive uniqueness.

## 1. Period bound

We use the rationality lemma of [Agent36](mark-quadratic-and-limit-agent36.md), section 3: if C_A/C_B is rational and nonconstant, both mark words are rational. Each infinite rational admissible word has an eventual constant gap, because a rational binary series is eventually periodic and gaps are nondecreasing.

The key polynomial identity is

    P A - Q B = (P-Q)/(1-z).                                  (1)

If one word is infinite with final gap g, its series has a simple pole at every gth root of unity: the tail has form z^t/(1-z^g) and the finite prefix cannot cancel a residue. If the other word is finite, all g-1 nontrivial gth roots must be zeros of the corresponding multiplier P or Q in (1). Thus g<=d+1<=2d. If both words are infinite with distinct final gaps a,b, the larger gap g contributes at least g-gcd(a,b)>=g/2 poles not present in the other series, again forcing g<=2d.

It remains to consider equal final gaps g. Write their tails z^a/(1-z^g), z^b/(1-z^g). At every nontrivial gth root of unity (1) gives z^a P=z^b Q. At z=1 the same equation holds: both C_A and C_B have the same nonzero leading pole coefficient 1-1/g, so P(1)=Q(1). Consequently

    z^a P == z^b Q mod (z^g-1).

If g>2d, choose the residue r of a-b between 0 and g-1. For r=0, both polynomials have degree below g and the congruence gives P=Q, excluded. For r>0, the nonzero constant coefficient of P gives a nonzero coefficient at r in its cyclic shift, so r<=d. The constant coefficient of Q requires a nonzero coefficient of P at g-r, so g-r<=d. Together g<=2d, contradiction. This proves the period bound in all cases. Every gap and first mark of an infinite word is consequently bounded by 2d (the first mark is in fact at most 2d-1).

## 2. Bounded sparse tails in every representation

Set L=2d+2 and T=4d+4. Call a mark large if it is the first mark with index >T, or its preceding gap is >T. Each large mark a satisfies a>T and every other mark of the same word is at distance >T: for a first mark this follows from the first-gap condition, and otherwise from monotonicity of gaps. Thus large marks are pairwise separated by >T. The period bound shows that a word with any large mark must be finite.

For a nonempty word B, define its dense prefix as its first mark followed by every consecutive gap of size <=L, stopping before the first gap >L (or at the end if finite; it may be infinite). Mark the following boundary events:

* the first mark;
* the last mark of the dense prefix when it is finite;
* every dense-prefix mark at which two consecutive low gaps differ.

There are at most L+2 such events, since the low gaps are nondecreasing integers in [2,L]. Between these events, in the dense prefix, the word agrees with a constant-gap periodic sequence. After the dense prefix, all remaining consecutive gaps exceed L. For the empty word there are no events.

We show that every large A mark a is within distance T of a B boundary event. Suppose otherwise and consider the integer interval J=[a-T,a+T]. It lies either inside one low-gap run of B, before its dense prefix, or after it (with the empty word treated as absent).

Let K=P(1)-Q(1); at all coefficient indices n>d the right side of (1) is K. In the low-gap case, B is periodic of gap g<=L throughout J. The coefficients of Q B at n=a-L,...,a are therefore periodic of period g, because all required indices n-j, 0<=j<=d, lie in J. For n=a-L,...,a-1, P A has zero coefficient by isolation of a, and n>d since a>T. Equation (1) forces Q B=-K on L consecutive indices, including all residues mod g. Hence its coefficient at a is also -K. But P A at a is 1, contradiction.

If B is infinite, its dense prefix is infinite by section 1. The only other case is an interval before its first mark, where B is absent. At n=a-1 both convolution coefficients are zero, forcing K=0, whereas at n=a the coefficient of P A is 1, contradiction.

If B is finite (including empty), both A and B are finite, so K=0: their C-series have equal leading pole at z=1. In J outside the dense prefix, B marks are absent or separated by >L. Associate to each mark t the support interval [t,t+d] of its translated polynomial. In the union of such intervals from both words, join intervals that overlap or touch (distance of starting indices <=d+1). The connected component containing the A mark a has no other A mark and at most one B mark b. Indeed at most one B mark can be within d+1 of a since B gaps exceed 2d+2; extending via it could only reach another A within 2d+2, excluded by T, or another B within d+1, excluded by L. The component is strictly inside J and all its coefficient positions exceed d. No outside pulse contributes to its coefficients. If it contains only a, (1) would require z^a P=0; if it contains b as well, it would require z^a P=z^b Q. The latter forces a=b by the nonzero constant coefficients, then P=Q. Both impossible.

Thus each large A mark lies within T of one of <=L+2 B boundary events. An interval of length 2T contains at most two such marks (three would have first-to-last distance >2T). The bound is 2(L+2)=4d+8, and symmetry gives the bound for B. This is a structural bound on every word, not just a minimal witness.

## 3. Compressed representation and exact local checking

A nonempty word is described by:

* its first mark u>=1;
* for each used gap g<=T, its positive repetition count n_g, the runs ordered by increasing g;
* a list of the individual gaps >T in nondecreasing order (at most 4d+8 by section 2);
* termination or an infinite final constant gap <=2d.

The first gap must be >=u+1, and all later gaps must be nondecreasing. All these conditions are linear for a fixed choice of run types. Empty words are represented separately. An infinite word cannot have a large gap.

View its bit sequence as finitely many half-open intervals of integer indices, each containing a periodic pattern: zeros until the first mark, a single one, the runs of 0^{g-1}1, then each large gap represented by one long zero interval and a single one, and finally zeros forever or a periodic tail. The total number of intervals is O(d). Every interval pattern has period <=T, including the zero and singleton patterns of period one. Every finite endpoint is an affine integer expression in the compressed parameters.

To check (1), put a boundary at every interval start from either word shifted forward by each j=0,...,d, and at every integer 0,...,d+1. Sort and deduplicate. Between consecutive boundaries, all summands in the convolution P A-Q B are periodic patterns with periods <=T; they extend as those patterns past the end of the cell for purposes of checking its coefficients. The right side of (1) is constant on the cell (early indices are singletons). If E is the forward shift, each periodic summand is annihilated by E^g-1 for some g<=T. Hence their sum minus the right side is annihilated by the monic product of E^g-1 over g=1,...,T, of degree

    D=T(T+1)/2.

It suffices to check the first min(D, cell length) indices of every finite cell, and the first D indices of the final infinite cell. A monic homogeneous recurrence propagates zero from its first D terms. The checker can use the sum of the actually active periods or their lcm, whichever is smaller. Each bit can be obtained by binary search of interval starts and a modulus calculation; no expansion of a long run or huge gap is needed. There are O(d^2) cells and O(d^2) indices to test per cell, with O(d) summands per index. This is polynomial in d, coefficient bit lengths, and the compressed parameter bit lengths.

## 4. Small integer solution lemma

For completeness the following elementary bound avoids an unquantified appeal to integer programming. Let Mx=b be an integral system with r equations, n unknowns, nonnegative integer x, and every entry of M,b of absolute value <=Delta, Delta>=1. If feasible, there is a feasible integer solution with all coordinates <=(n+1) r! Delta^r.

Choose a feasible x minimizing its coordinate sum, and consider the cone of nonnegative (y,t) satisfying My-bt=0. Its extreme rays have primitive integral generators with coordinates <=r!Delta^r: on the support of an extreme ray the nullspace has dimension one (otherwise a perturbation within its positive support disproves extremality); a generator is given by signed maximal minors of independent rows restricted to that support. The support size is <=r+1 and the determinant bound follows from the permutation formula. The cone is generated by its rays, as is seen by intersecting with the hyperplane of coordinate sum one and using the vertices of the resulting compact polytope. Express (x,1) as a nonnegative linear combination of at most n+1 such rays (eliminate linear dependence among a longer list, reducing one coefficient to zero). Any ray with last coordinate positive has coefficient <=1 because its integral last coordinate is at least one. Any ray with last coordinate zero also has coefficient <1: otherwise subtracting its integral generator gives a nonnegative integer feasible x with smaller sum. Thus each coordinate is bounded by the sum of at most n+1 generator coordinates, as claimed. Inequalities can be written as equalities using nonnegative integral slack variables.

## 5. Polynomial-bit witnesses and an explicit finite cap

Fix any valid representation and its compressed schema from section 3. Fix the following finite combinatorial data from it:

* which runs occur and the count of individual large-gap events, whether each word terminates and its final period if infinite;
* the weak order (including coincidences) of all shifted finite boundaries used in section 3;
* the residue of every finite endpoint modulo J0=lcm(1,...,T);
* for each finite cell, its exact length if <D, or the condition that its length is >=D.

Impose these conditions as integer linear equalities and inequalities on the compressed parameters. For example a residue r imposes endpoint = r+J0 v with nonnegative integral v. Endpoint order is expressed by equalities at ties and differences >=1 at strict boundaries. Include all first-gap and monotonicity conditions, positivity of used counts, and the division between small and large gaps. Each endpoint is nonnegative, so congruence quotient variables can be nonnegative. The original witness makes the system feasible.

Every other integer solution of this system still represents the same quotient. Within a corresponding cell, the active patterns are the same and their phases relative to the left boundary are the same because all finite endpoint residues were fixed. A short cell has exactly the old length. A long cell and the infinite cell have the same first D convolution tests, which are zero and propagate by the recurrence. Thus (1) holds at every index, and the mark constraints also hold.

Here are explicit loose size estimates. There are fewer than 24(d+1) segments or finite endpoints per word: two initial intervals, <=T-1 low runs, <=2(4d+8) large-gap intervals and one final interval. There are therefore fewer than 50(d+1)^2 distinct shifted boundaries including the early singletons. Endpoint ordering and length constraints use at most two constraints per boundary; positivity, monotonicity and residue constraints add only O(d) constraints. The entire linear system, including slack variables, has both equation and variable counts <=M0=1000(d+1)^2. Its absolute coefficient and constant bounds are <=Delta=(T+2)^{T+3}, since J0<=T!, all other coefficients come from endpoints with gap coefficients <=T, and all short cell lengths are <D. Applying section 4 gives a solution with each parameter at most (M0+1)! Delta^{M0}. Adding/multiplying the O(d) run-length contributions to form any finite endpoint is safely covered by the larger explicit bound

    C(d)=(M0+1)! Delta^{M0+2}.

In particular log C(d)=O(d^3 log(d+2)). The bound concerns existence of some compressed representation, not all representations, and does not require the coefficient heights of P,Q.

It follows that the dense-polynomial rational mark membership problem is in NP: guess the O(d) compressed parameters, each of polynomial bit length, and verify via section 3. The input may be checked for normalized distinct coprime polynomials by exact polynomial gcd. The orientation/first differing index, when requested, is determined by the leading nonconstant term of Q/P-1. For the rational composition list, apply this bounded-witness test to the normalized reduced ratio and its composed ratio; one may enumerate the finitely many parameters through C(d) instead of dovetailing searches over unbounded words. The proof of NP membership does not assert NP-hardness or a practical small numerical cutoff.

## 6. Reproduction

Run:

    python3 problems/abelian-element-order-sum/sims/psi_mark_rational_certificate_agent11.py --selftest

The checker itself uses only the standard library; the independent random test construction uses SymPy for rational cancellation. Executed locally, it accepted 148 independently constructed exact finite/eventually periodic rational witnesses and a valid degree-one witness with a 10^100-repeat explicitly specified periodic run. The latter required only eight coefficient checks. Replacing the infinite continuation by termination was rejected at index 2*10^100+3, using seven coefficient checks. These are implementation tests, not the proof of the bound, which is the analytic and elementary integer-linear argument above.

This is a new structural/algorithmic companion; no additional original-solution count. Next: use the constraints to eliminate residual rational compositions or derive arithmetic exclusions of the fixed-prime limits. Independent review and scoped external priority remain pending.
