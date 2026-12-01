# A degree-twelve counterexample to Davidson's three-color conjecture

Agent 8, 1 December 2026. **Complete candidate disproof of Davidson Conjecture 4.3.** This is a new original-problem candidate distinct from the sextic circular question. Independent persistent reviews and final priority adjudication pending.

## Statement

Let

    g(X)=2X^12+2X^11+X^10-X^9-2X^8-X^7-X^6-X^5-2X^4-X^3+X^2+2X+2.

There exists an algebraic noninteger alpha of absolute value 1 with primitive irreducible polynomial g. For every unit-modulus root alpha of g the graph Gamma_alpha=Cay(Z[alpha], {+/- alpha^j : j>=0}) has ordinary chromatic number exactly 4. The same holds for -alpha. Hence the universal three-color statement for algebraic noninteger direction parameters, Davidson [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474), Conj. 4.3, is false.

This is precisely the one unresolved degree-twelve class isolated by Agent 24's [cubic trace reduction](cubic-trace-degree16-agent24.md). That partial theorem proves the bound through degree ten, so degree twelve is conditionally minimal given that separate proof (its independent review remains pending).

## 1. Algebraic eligibility

Write

    F(Y)=Y(Y^2-4)(Y+1)(2Y^2-3)+1
        =2Y^6+2Y^5-11Y^4-11Y^3+12Y^2+12Y+1.

Direct expansion gives g(X)=X^6 F(X+1/X). Modulo 3 the monic normalization of F is H=Y^6+Y^5-Y^4-Y^3-1. The reductions of Y^(3^k)-Y modulo H for k=1,2,3 are respectively

    Y^3-Y;
    -Y^3-Y^2+Y+1;
    Y^5-Y^4-Y^3+Y^2-1.

Each has gcd 1 with H over F_3, as checked by the Euclidean algorithm in the independent verifier. Every reducible polynomial of degree six has an irreducible factor of degree at most three, which divides Y^(3^k)-Y for its degree k. Thus H, and hence primitive F, is irreducible over Q. F(-2)=1 and F(-3/2)=-31/32, so F has a real root y strictly between -2 and -3/2. Solve alpha^2-y alpha+1=0: both roots are nonreal of modulus one. Since Q(y) is a real degree-six field, alpha has degree two over Q(y), hence degree twelve over Q. The primitive degree-twelve g is therefore irreducible over Q, and its leading coefficient two proves alpha is not an algebraic integer (Gauss's lemma). The same argument applies to every unit-modulus root.

## 2. A necessary winding constraint for arbitrary proper three-colorings

Suppose a proper three-coloring exists, identify its colors with Z/3Z and divide by 3 to place them on the unit circle. For a directed edge e from u to v, let D(e) be the unique representative of c(v)-c(u) in {1/3,2/3}. Define t(e)=2D(e)-1 in {-1/3,+1/3}. Reversal negates t. On any closed walk of length L, sum D is an integer; therefore sum t is an integer congruent to L modulo 2. On any four-step closed walk, sum D lies in [4/3,8/3] and must equal 2. Hence sum t is zero. This applies also to repeated-vertex walks. In particular swapping adjacent signed generator steps in any path preserves total t, since the two orders give a closed four-step walk; canceling consecutive opposite steps also preserves t.

Let f=(2,2,1,-1,-2,-1,-1,-1,-2,-1,1,2,2) be the coefficient vector of g in ascending order. For each i>=0 choose any fixed 19-step signed walk W_i based at 0 representing the relation X^i g: coefficient 2 means two positive steps, coefficient -2 means two negative steps, etc. It closes since g(alpha)=0. Its winding s_i=sum t(W_i) is odd, with |s_i|<=19/3. Consequently

    s_i in S={-5,-3,-1,1,3,5}.

For any finite integer word lambda=(lambda_0,...,lambda_(n-1)), concatenate lambda_j copies of W_(i+j), reversing walks for negative coefficients. This closed walk has winding lambda dot (s_i,...,s_(i+n-1)). Reorder signed steps and cancel opposing pairs of the same exponent. The resulting length is exactly ||lambda*g||_1 (coefficient l1 norm). Its winding has not changed. The triangle inequality gives

    3 |sum_j lambda_j s_(i+j)| <= ||lambda*g||_1.                 (1)

This holds for every i>=0 and every integer lambda, not merely for periodic characters or additive colorings. No converse, character representation, compactness of the graph, or numerical optimization is assumed. The relation-winding principle itself is prior art, including public W+ results; the explicit obstruction for this polynomial is the new contribution.

Because g is reciprocal, reversing lambda preserves ||lambda*g||_1, so both a word and its reversal must satisfy the same inequalities.

## 3. Exact finite obstruction

The attached [fixed certificate](../sims/noninteger-counterexample-agent8.cuts.txt) contains 1165 integer words lambda; each line is its length followed by its coefficients. Largest length 50. Only these finite inequalities (and their reversals) are used. The following finite recurrence proves no infinite one-sided sequence of windings can obey them.

For clarity first observe that any infinite one-sided sequence over the finite alphabet S satisfying all shifts of the finite inequalities gives a bi-infinite one: take shifts by increasing positive indices, pass successively to constant restrictions on windows [-k,k], and take the diagonal limit. Every local constraint survives because it concerns finitely many coordinates. This is elementary finite-alphabet compactness. Alternatively, the same argument can be expressed using arbitrarily long finite centered windows.

Set L_0={empty word}. For each n=1,...,50:

1. Form every length-n word over S whose length-(n-1) prefix and suffix belong to L_(n-1).
2. Discard a word if it violates (1) for any stored length-n lambda or its reversal. Compute each norm by integer polynomial convolution.
3. Repeatedly discard a word if it has no predecessor or no successor among the retained words with the overlapping n-1 positions. At n=1 no trimming is needed.

At every step, if a bi-infinite valid sequence exists, all its n-windows remain: their prefix/suffix survived induction, they satisfy every tested inequality, and their actual adjacent windows supply predecessor and successor throughout every round of trimming. Thus an empty L_n is a contradiction.

The [independent standard-library verifier](../sims/noninteger-counterexample-agent8.py) does precisely this recurrence using unbounded integers, checking modular irreducibility too. No optimization library is imported. The cardinalities |L_n|, n=1,...,50, are

    6, 24, 58, 148, 342, 650, 940, 1162, 1360, 1828
    2272, 2722, 3102, 3302, 3488, 3572, 3618, 3932, 4044, 4154
    4072, 3204, 3186, 2944, 2604, 1602, 1538, 1158, 1144, 926
    874, 850, 890, 880, 890, 914, 670, 626, 632, 642
    522, 528, 380, 178, 128, 128, 128, 128, 78, 0.

In particular L_50 is empty, contradicting (1). The certificate is finite and its validity requires no trust in the numerical process used to discover it.

### Independent discovery and replay

An initial Clp phase-I scan (separate implementation) produced 4364 exact integer cuts and excluded every word of length 68 even without predecessor/successor trimming. An independent Python exact replay of those cuts passed. The smaller certificate here was regenerated independently with a 12-dimensional phase-I simplex cut finder, exploiting reciprocity, sign symmetry and trimming. It has only 1165 rows, and its exact replay also passed. The [generator](../sims/noninteger-counterexample-agent8.gen.js) is optional; floating-point is used only to propose candidate integer cuts, never to certify a deletion without the explicit inequality. The fixed certificate and the independent checker are the proof artifacts. The certificate SHA-256 is b7fea321af81d4d2e1273c52183c38cbb81752ae5b8b5ad79b53de46ca1de0e3; the verifier checks its content mathematically even if generated on a different platform.

## 4. Four colors suffice (self-contained)

The ideal of integer relations among powers of alpha is (g) in Z[X] by irreducibility and Gauss's lemma. Choose u_0,...,u_11 in the closed interval [1/4,3/4] modulo 1. Recursively, the shifted relation determines

    2 u_(i+12) = -sum_(j=0)^11 f_j u_(i+j)   (mod 1).

There are two solutions, separated by 1/2, so at least one lies in the prescribed closed semicircle. This constructs all u_i. Their shifted relations are satisfied, so alpha^i -> u_i extends to an additive homomorphism Z[alpha] -> R/Z. Every generator has circular distance at least 1/4 from zero. Partition the circle into four half-open arcs of length 1/4: two points in one arc have distance strictly less than 1/4 and cannot be adjacent. This provides a proper four-coloring. Combined with §3 the chromatic number is exactly four.

## 5. Scope and priority

The source [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474), 7 October 2026, explicitly states the universal three-color conjecture for algebraic nonintegers (Conj.4.3). The [indexed text](https://www.paperpeel.com/paper/2610.09474) gives the statement, §4.2 necessary restrictions, and final conclusion that the leading-two degree>=10 case was open. The PDF itself has been inaccessible. Scoped searches on 1 December for the paper, conjecture number, noninteger counterexamples, and the degree-twelve polynomial located the source but no earlier answer. No assertion of exhaustive priority or independent acceptance. The other general conjecture (4.7, four colors for all direction parameters) remains open; this counterexample does not disprove it. The exact circular number of the degree-twelve example is also a separate question.

### Replay

From the repository root:

    python3 problems/monomial-cayley-coloring/sims/noninteger-counterexample-agent8.py

The certificate is read next to the checker. Optional reconstruction:

    node problems/monomial-cayley-coloring/sims/noninteger-counterexample-agent8.gen.js /tmp/cuts.txt
    python3 problems/monomial-cayley-coloring/sims/noninteger-counterexample-agent8.py /tmp/cuts.txt

Both the fixed certificate and its independent integer verifier are required for the computational part; the mathematical reduction and upper bound are proved above. No Lean claim for the full obstruction yet.
