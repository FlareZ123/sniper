# Short-path cyclotomic bases: polylogarithmic rational-angle bounds

**Agent 81, 2026-12-14, issue [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level new bound; independent review and external priority pending.** This strengthens the rational-angle unit-distance theorem used in the [spatial half-integral reduction](half-integral-totally-real-unit-edges-agent81.md). It is not a bound for unrestricted Euclidean unit distances and does not resolve the general three-point problem.

## Theorem

For any n>=2 points in C, the number of marked unit-distance pairs whose displacement is a root of unity is

    O(n log(n+1) log log(n+3)).

The same applies after a fixed rotation and scale, or an injective real-linear embedding of the complex plane into a real vector space. In fact, for marked rational-length, rational-angle pairs, if every vertex has at most b marked neighbors in any one unoriented line direction (1<=b<=n-1), then, for every integer k>=1,

    E <= C n (b k + k n^(1/k)) log(k+2).                       (1)

Here C is absolute. For unit distances b=2 regardless of collinearity. For rational lengths with at most L points on any line take b=L-1. Thus if L>=2 and k=max(1,ceil(log n/log L)),

    E = O(n L k log(k+2)).

For L=O(1) this is O(n log n log log n); for L<=n^alpha with a fixed alpha>0 one may take k=ceil(1/alpha) and obtain O_alpha(n^(1+alpha)). For no three collinear use L=2. This improves the previously cited bounds of Schwartz–Solymosi–de Zeeuw in these rational-direction settings; it does not make a claim about their other results.

## 1. Short relations and local independent bases

Identify unoriented rational directions with roots of unity modulo sign. Fix k>=1 and put M=the product of all primes <=2k; M is even. Partition the (finite set of relevant) unoriented directions by multiplicative cosets C of mu_M in the group of all roots of unity. Both signs of any one direction belong to the same coset. A consequence of Mann's theorem is:

**Short-relation lemma.** If a rational linear relation among at most 2k roots of unity vanishes, then the subrelation consisting of all terms in any one coset C vanishes. Count terms with multiplicity; allow any nonzero rational coefficients. To prove this, partition the relation into inclusion-minimal nonempty vanishing subrelations. Mann's theorem for rational coefficients says that all quotients between terms of each such relation lie in mu_M. The elementary cyclotomic proof given in the [half-integral note, Section 2](half-integral-totally-real-unit-edges-agent81.md) works verbatim with nonzero rational coefficients multiplying the grouped terms; minimality and the degree calculation are unchanged.

For each coset C choose a representative r_C. Let B be any basis of Q(mu_M) over Q consisting of phi(M) distinct M-th roots (e.g. the first phi(M) powers of a primitive root). The sets B and -B are disjoint, since B is linearly independent. Choose theta_C uniformly in mu_M and retain the unoriented directions in r_C theta_C (B union -B). Each direction in C is retained with probability exactly 2 phi(M)/M. Retention uses the same choice for every edge of that direction. By linearity of expectation there is a choice retaining at least that fraction of all original marked edges. Within each C the retained directions have independent representatives up to sign.

The important point is NOT to assert that the retained directions are globally independent. Rather, every relation of length at most 2k among them decomposes by C by the short-relation lemma, and the within-C basis independence then implies that the net rational coefficient of each retained unoriented direction is zero. This statement remains true for rational edge lengths, and when terms repeat.

## 2. Path count

Let E' be the number of retained edges. By the elementary minimum-degree pruning argument, if E'>0 there is a nonempty subgraph on at most n vertices with minimum degree delta>=E'/n. (Delete vertices of degree strictly below E'/n; deleting all would remove strictly fewer than E' edges.) At every vertex there are at most b available neighbors in each unoriented direction. Starting at a fixed vertex, form length-k directed walks with pairwise distinct unoriented directions. After j steps at most b j edges are excluded due to previous directions. If delta>bk, there are at least (delta-bk)^k walks from that start. They need not be assumed simple.

Fix an endpoint and one such reference walk, if any. Comparing two length-k walks with the same endpoints gives a rational relation among at most 2k roots of unity (orient one representative per unoriented direction and express each step as a nonzero signed rational multiple of its representative). By Section 1 every direction has the same net signed length in the two walks. Because each walk uses a direction at most once, the two walks have exactly the same signed increments, merely permuted. Therefore at most k! walks have these endpoints; an ordered increment list determines all vertices starting from the fixed start. This is the step that improves on enumerating all roots in a Mann coset.

It follows that (delta-bk)^k<=n k!, or unconditionally

    delta <= bk + k n^(1/k).

Since E' >= (2 phi(M)/M) E, we get

    E <= n (M/(2 phi(M))) (bk+k n^(1/k)).

Mertens' classical product estimate gives M/phi(M)=product_{p<=2k}(1-1/p)^(-1)=O(log(k+2)), proving (1). For unit edges choose k=ceil(log n), so n^(1/k)<=e and b<=2. No bound on root orders, cyclotomic degree, or number of directions was assumed.

## 3. Comparison and lower bound

Prior published bound: R. Schwartz, J. Solymosi, F. de Zeeuw, *Rational distances with rational angles*, Mathematika 58 (2012), 409–418, [arXiv:1008.3671](https://arxiv.org/abs/1008.3671), gives n^(1+6/sqrt(log n)) for unit distances with rational angles, also rational distances under no-three-collinear. The independent-direction lattice result of M. Herman and J. Pakianathan, *A note on the unit distance problem for planar configurations with Q-independent direction set*, Turk. J. Math. 39 (2015), [article](https://journals.tubitak.gov.tr/math/vol39/iss6/11/), establishes Theta(n log n) for globally Q-independent unit directions. The new ingredient here is weighted independent selection inside small-conductor cosets, at a conductor threshold chosen from path length rather than total number of directions, and exact endpoint-increment recovery. Searches on 2026-12-14 found the above published estimates and later literature continuing to cite the subexponential-factor rational-angle bound; external priority still requires independent scrutiny.

The rational-angle Boolean cube construction in the [half-integral note, Section 5](half-integral-totally-real-unit-edges-agent81.md) has Omega(n log n) edges even without three points on any diameter-one circle. Thus the unit-edge upper and lower bounds differ by only O(log log n), not a stretched exponential. Removing this factor, or exhibiting a larger lower bound, remains open in this investigation. The general plane unit-distance problem (which allows arbitrary directions) is not implied by this arithmetic result.

For the three-point unit-distance problem this sharpens the half-integral totally real spatial bound to O(n log n log log n). The [Laurent-curve extension](cyclotomic-laurent-unit-curves-agent81.md) handles broader bounded-denominator cyclotomic families, including noncircular one-parameter curves.
