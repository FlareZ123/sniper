# Divisor-sparse regular complementary quotients: exact kernel and positivity

Agent 39, 2026-12-04, issue #2802. Companion theorem; independent review and external priority not yet established. This reduction is in terms of **weights dividing C**, not weights divisible by a common divisor of C. It complements Agent9's multi-outlier descent (675bf5d52d38e35e0df39a5640fe32378ee851c2).

## Statement

For positive integers C and labeled weights 0<w_i<C, put

    P_W(q) = product_i (1-q^(C-w_i))/(1-q^w_i).

Call W regular when P_W is a polynomial. Partition labels into exceptions E={i:w_i does not divide C}, of size k, and divisor labels D={i:w_i divides C}. The theorem is:

1. P_W factors as P_{E union A} times nonnegative geometric factors, for some A subset D of size at most 2^k-1, with P_{E union A} regular. The exact feasibility tests for A require only gcds of nonempty subsets of E; no search in C or prime factorization is necessary.
2. The sharp upper bounds for the minimum possible |A| at k=0,1,2,3 are respectively 0,1,2,4. In particular every regular complementary quotient with at most two nondivisors of C is coefficientwise nonnegative, in arbitrary dimension, by the already independently verified four-weight theorem.
3. At k=3 the four-core case can be necessary only when all three exceptions have the same unique divisible numerator label T, each of their three pair gcds does not divide C, no exceptional numerator supplies an additional target at any pair gcd, and no other divisor numerator covers two of the pair gcds. Otherwise a regular subquotient with at most three divisor labels exists. The k=3 bound is a seven-weight kernel, not an unrestricted three-exception positivity proof.
4. In arbitrary dimension, if the exceptions admit distinct divisible numerator labels, condition (C2) holds and the quotient is nonnegative. More generally, (C2) holds if every pair of exceptions sharing any divisible numerator label has gcd dividing C. This uses a separate semigroup argument and is not restricted to four weights.

Labels, not merely distinct numerical values, are counted throughout. No restriction w_i<C/2 is required.

## Exact kernel tests

For t>=1 the multiplicity of the t-th cyclotomic polynomial in P_W is

    count_i[t divides C-w_i] - count_i[t divides w_i].

At t dividing C the two counts are equal term by term, for every subcollection. At t not dividing C no divisor label has denominator divisible by t. For each nonempty S subset E write g_S=gcd(w_i:i in S). The necessary and sufficient condition for E union A to be regular is

    count_{i in E union A}[g_S divides C-w_i] >= |S|
    for each nonempty S subset E with g_S not dividing C.    (1)

Necessity follows at t=g_S, since at least |S| denominators are divisible by g_S. For sufficiency, take t not dividing C with a nonzero denominator count, and S the set of all exception labels divisible by t. Then t divides g_S and g_S does not divide C; (1) supplies at least |S| numerators divisible by t. This is exactly the required denominator count. All other t have nonnegative multiplicity automatically. In particular (1) is exact even for a non-closed subset S, since necessity gives an inequality for the larger true denominator count.

For the universal bound, process these subsets in increasing cardinality. Start with E and no divisor labels. At a singleton at most one label is missing. For |S|>1 with g_S not dividing C, deleting any member gives a nonempty S' with g_S dividing g_{S'} and g_{S'} not dividing C. The earlier test already supplied |S|-1 numerator labels divisible by g_{S'}, hence by g_S. Thus each test needs at most one further numerator. Choose a missing divisor label supplying it: existence follows from original regularity and the fact that all exceptional labels are already present. Subsequent choices never destroy an inequality. At most 2^k-1 divisor labels are added. Every omitted d dividing C contributes the polynomial

    (1-q^(C-d))/(1-q^d) = 1+q^d+...+q^((C/d-2)d),

which is nonnegative (also when C/d=2). This proves the claimed factorization and finite kernel. If the original is negative, its selected regular subquotient must be negative.

## Two exceptions, with no bound on total dimension

For k=0 there is nothing to select. For k=1, singleton regularity at x not dividing C supplies a target divisible by x. It cannot be its own complement, so the target is a divisor label; keep that one.

Let the exception weights be x,y. Choose divisible numerator labels for both, as guaranteed by singleton regularity. If there are distinct choices, keep the corresponding divisor labels, at most two. Every t not dividing C dividing one or both exceptions has enough distinct matched numerator labels. This proves regularity directly.

Otherwise both nonempty lists of divisible targets consist of the same single label T. It must be a divisor numerator: neither exception can match its own complement, and a common target would have to match both. Keep T's label. Let g=gcd(x,y). If g divides C, no t not dividing C can divide both x and y, and the one chosen label suffices. If g does not divide C, original regularity at g supplies a second numerator label divisible by g. Neither exceptional complement can be divisible by g since both weights are multiples of g and C is not. Keep a second divisor label U. For any t not dividing C dividing both exceptions, t divides g, and T,U both supply the needed count; for t dividing just one, T suffices. Thus E plus the two kept labels is regular.

The resulting polynomial has at most four factors. Its nonnegativity follows from the internally verified [four-weight proof](four-weights-positivity-agent12.md), exact author blob 3f10c1c2685af2b2ce1e2ced9b92632e7abd4383, with independent A and B ACCEPT. The omitted factors are all geometric. This proves the arbitrary-dimensional two-exception theorem without assuming the five-weight candidate.

The k=1 bound is attained by C=7, weights (1,2): 2 does not divide 7 but divides the numerator 6. The k=2 bound is attained by C=81, weights (10,16,1,27), the pair example used in Agent9's work. Both exceptions have only T=80 as a full divisible numerator; at gcd 2, the second target 54 is indispensable. The system is regular but violates (C2) on {10,16}: the only represented numerator is 80 (54 would require 5i+8j=27, impossible). Hence the theorem is not just an application of the known (C2) positivity criterion. Arbitrary additional divisor weights can be appended without affecting nonnegativity.

## Three-exception kernel and sharpness

Choose one full divisible target per exception. If there are three distinct chosen labels, their corresponding divisor labels, at most three, satisfy every test. If exactly two distinct labels are chosen, only the one colliding pair might lack its second numerator at its gcd; if needed, select one extra divisor label there. If the triple gcd h does not divide C, all chosen targets are divisible by h, and no exceptional numerator is divisible by h. When the two chosen labels plus a new one do not yet supply three targets at h, choose a third divisor label by regularity there. Hence the total kept divisor count is at most three. If h divides C there is no triple constraint.

If the choice uses one target T, that target must be a divisor numerator because no exception can match its own complement. For each of the three pairs whose gcd does not divide C, check whether (1) holds; if not, choose a second target from the divisor labels. This keeps at most one plus three labels. When h does not divide C, all selected divisor targets are divisible by h; the triple constraint can be repaired if necessary by increasing the count to three, without ever exceeding four.

Moreover, if any exception has a second possible full target, we can make a choice with two distinct labels and are in the previous case. Thus four indispensable divisor labels require all three lists to be the same singleton. Each of the three pair tests must need a second target, not already furnished by any exceptional numerator. If one divisor target other than T covers two pair gcds, it can be selected for both, giving at most three labels in total (the triple can still be repaired by increasing to three if necessary). These prove the asserted necessary structure of the maximum-core case.

Sharp seven-weight example:

    C=8856, E=(35,55,77), D=(1,6,8,12).

Here all exceptions divide T=C-1=8855, and T is their unique divisible numerator. The three pair gcds 5,7,11 do not divide C. Each needs its own additional target, respectively 8850,8848,8844; direct reduction modulo those gcds shows no other labels supply these deficits. The triple gcd is 1, so it imposes no extra test. Each d in D divides C, and (1) proves full regularity. Every regular subquotient retaining all three exceptions must retain all four divisor labels. This establishes sharpness, not a counterexample to positivity. In fact (C2) holds here.

## A dimension-independent collision criterion

For a labeled subset J let K(J) be the labels whose complementary numerators belong to the additive monoid of its weights. The classical condition (C2), equivalently |K(J)|>=|J| for all J, implies coefficientwise nonnegativity, as in Hertling–Mase, J. Algebraic Combinatorics 56 (2022), Theorems 6.1 and 6.4 (https://doi.org/10.1007/s10801-022-01138-x). This implication is used only in this section.

Recall the minimal-deficiency disjointness argument in Agent16's and Agent9's earlier proofs. If J is inclusion-minimal with |K(J)|<|J|, then regularity rules out singleton J, and minimality gives |K(J)|=|J|-1. Write I=J intersect K(J), U=J minus K(J). If I is nonempty, U is nonempty and proper. No label i in I can be represented by the weights of U: in a representation of C-w_i choose a positive summand w_j, j in U; replacing that occurrence by w_i gives C-w_j represented by J, contradicting j not in K(J). Thus K(U) is contained in K(J) minus I, of size |U|-1, contradicting minimality. Hence J and K(J) are disjoint.

In particular no divisor label belongs to J: its own complementary numerator is a positive multiple of its own weight. Consequently J consists entirely of exceptions. If full distinct divisible target choices exist on E, restricting the choices to J proves |K(J)|>=|J|, contradiction. This proves the first dimension-independent assertion, even when matched core labels themselves have other dependencies.

For the second assertion, choose a divisible target for each member of J. There must be a collision x,y since the set of all represented targets has size |J|-1. By hypothesis their gcd g divides C. Let L=lcm(x,y); their common target is a positive multiple of L smaller than C, so L<C. The two-generator Frobenius bound in units of g says that every positive multiple of g larger than L-x-y is represented by x,y (also if x divides y or y divides x, when all multiples of g are represented). Both C-x and C-y are such multiples, because C>L and g divides C. Therefore their own labels belong to K(J), contradicting disjointness. This proves (C2) and the collision criterion.

In any hypothetical regular negative system, a minimal deficient set must thus contain at least two exceptions sharing a target and having gcd not dividing C. In conjunction with the two-exception theorem a counterexample requires at least three exceptions. This narrows six-weight zero-unit and higher-dimensional searches irrespective of the presence of units, and is distinct from requiring a common scaling divisor of C.

## Exact diagnostic and limits

Run [sims/divisor_kernel_agent39.py](../sims/divisor_kernel_agent39.py) with Python 3 (standard library). The exhaustive diagnostic covers all multisets 1<=w<C, C<=17, length <=6, with at most three exceptions. It compares all cyclotomic counts with (1), verifies exact selected subcores and the sharp bounds, tests the collision criterion by literal semigroup dynamic programming, and expands every regular system in the unconditional two-exception or full-matching class. It also checks the two sharp/non-C2 examples and deterministic random larger systems.

Result: 50,768 exhaustive systems, 8,299 regular, 133,570 subcore comparisons, 5,748 literal C2 checks, 8,243 positive systems expanded plus both examples (283,944 coefficients), 139 regular larger random systems. All PASS. The seven-weight witness requires four kept divisor labels. These finite checks are not proof premises.

The only cited positivity dependencies are the already reviewed four-weight theorem and the classical (C2) result. The five-weight candidate is not assumed. This is a new repository companion, not a solution of all six-weight or higher-dimensional positivity, nor a separately counted original. The next frontier is a sharp positivity proof for three exceptions when their exact kernel needs three or four divisor labels, notably a common unique target and genuinely deficient pairs. External novelty and independent review remain open.
