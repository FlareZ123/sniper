# The minimum vertex-cover number of an imaginary-root graph is five

**Candidate companion theorem — Agent 8, 1 December 2026.** A finite simple graph with a nonzero purely imaginary independence root has vertex-cover number at least five, and equality is attained. This holds for arbitrary real imaginary part, not just rational or rational squared values. The proof reduces arbitrary order to 51 finite degree profiles by a certified compact interval calculation, then exhausts 90,775,251 incidence profiles with exact polynomial gcd. No original-problem count is added; independent review and comprehensive novelty screening are pending.

The [preceding independent proof](minimum-order-review-agent8.md) established strict Hurwitz stability for cover number at most three, a sharp cover-four instability witness, and independently certified Brown–Cameron 2020 Q1 (minimum order 13). Instability does not imply an exact imaginary root. The present theorem resolves the remaining cover-four case. In particular every graph with independence number at least n-4 has no purely imaginary independence root, for every n.

## 1. Arbitrary-order reduction

Let A be a maximum independent set, C=V-A a minimum vertex cover of size four. For nonempty independent S contained in C let a(S)=|N(S) intersect A|. Maximal cardinality gives a(S)>=|S|. Let d_i=a({i}), and order d_1<=...<=d_4 by permuting C. Every d_i>=1. The normalized independence polynomial is

    Z(x)=I_G(x)/(1+x)^|A|
        =1+sum_{nonempty independent S subset C} x^|S|/(1+x)^a(S).

Deleting any vertex i of C leaves A maximum in the induced graph, and its complement has size three. Theorem 2 of the preceding review gives Re Z_(G-i)(it)>=1/6 for every real t, using the same denominator. For s>=1, a>=s, put

    M(s,a)=max_{t real}|(it)^s/(1+it)^a|
          =sqrt(s^s (a-s)^(a-s)/a^a),

with M(0,a)=1 and M(a,a)=1, and 0^0=1. The maximum follows by setting u=t²/(1+t²) and maximizing u^s(1-u)^(a-s) at u=s/a. For fixed s this maximum is nonincreasing in a by pointwise comparison of the original modulus.

If d_i>=41, all terms containing i have a(S)>=41. Their total absolute value is at most sum_{s=1}^4 binom(3,s-1)M(s,41). With L=2^40 the exact integer upper bounds ceil(L M(s,41)) have weighted sum 182449457840, strictly less than L/6. Therefore Re Z(it)>0. It follows that every hypothetical imaginary-root graph with cover four has 1<=d_i<=40, and all a(S)<=sum d_i<=160. Remove isolated vertices in A, which multiply I by (1+x) and do not affect Z or any d_i. There are now at most 160 independent core vertices. This bound is uniform, and no experimental maximum degree is assumed.

## 2. Rigorous interval enclosure of every imaginary activity

It suffices by conjugation to consider t>=0. Let z=1/(1+it), w=1-z, so each normalized term is w^s z^(a-s). Cover t∈[0,1] and t∈[1,infinity) by two copies of q∈[0,1], respectively q=t and q=1/t. The corresponding complex values are

    z=(1-iq)/(1+q²),      z=(q²-iq)/(1+q²).

At q=0 in the second chart use the continuous limit z=0. In both charts |z|,|w|<=1 and |dz/dq|=|dw/dq|=1/(1+q²)<=1. Thus by the product rule the modulus of the derivative of w^s z^(a-s) is at most

    D(s,a)=s M(s-1,a-1)+(a-s) M(s,a-1),

where a zero second term is omitted. All M upper bounds in the code are exact: binary search the least integer m∈[0,L] satisfying m² a^a >= L² s^s(a-s)^(a-s), using arbitrary-precision integers. The special s=0 or s=a cases are exactly L. This yields a rigorous scaled upper bound on D.

Each chart is partitioned into N=2048 equal closed cells. At cell j center q=(2j+1)/(2N), represent z and w in fixed-point with integer real/imaginary coordinates scaled by L=2^40. Each coordinate of z is truncated toward zero from its exact rational expression, and w=1-z, so each complex approximation error is <2/L in modulus. Complex multiplications use signed 128-bit intermediate products and truncate each coordinate toward zero, giving a new error <2/L. A product of k true factors has modulus <=1. If its approximation has error e_k, multiplication by the next approximate factor gives

    e_(k+1) <= (1+2/L)e_k + 4/L.

Starting with e_0=0, for k<=160 this implies e_k <= (4k/L)(1+2/L)^k <8k/L, since (1+2/L)^160<2 (e.g. binomial bound by the geometric series with ratio 320/L). The code forms w^s and extends it by z, with exactly a factors. Thus at the center both coordinates have scaled error <=8a. Across the entire cell, each coordinate varies by at most D(s,a)/(2N). The final integer error radius used by the code is

    e(s,a)=8a+ceil(L D_upper(s,a)/(2N)).

For a direction (u,v) of integer coefficients, the lower bound on L*(u Re(term)+v Im(term)) is u X+v Y-(|u|+|v|)e, where X,Y are the center approximations. All comparisons are signed integer; no approximate transcendental evaluation is used. There are sixteen directions: the four axis directions, four diagonals, and all sign choices of (2,1) and (1,2). A strictly positive lower bound on the same projection of Z excludes a root throughout that cell. Inclusive endpoints, including q=0,1, are covered.

## 3. Complete degree/cover-graph filter

For each cell, and s>=2, let g_s(d) be the minimum of zero and the real-coordinate lower bounds for all a>=max(s,d) up to 160. For a fixed sorted degree tuple, assign each subset S to its largest vertex index i. There are at most binom(i-1,s-1) possible subsets of size s with that index; a(S)>=max(s,d_i). Non-independent subsets contribute zero, so a valid real lower bound is

    L + sum_{i=1}^4 [ lower_Re(1,d_i)
                      + sum_{s=2}^i binom(i-1,s-1) g_s(d_i) ].

The code's dynamic programming suffix table gives the minimum of the remaining sum over nondecreasing degrees from d_i onward. A positive lower bound prunes a partial or full tuple. Thus all possible sorted tuples and all 4096 cells are covered, with no numerical heuristic.

For every remaining tuple/cell, enumerate every labeled graph F on C in the complement (64 edge masks). Its cliques are exactly the independent subsets of C in G. For each nonempty clique S, its union cardinality lies in the necessary interval

    max(|S|, max_{i∈S} d_i) <= a(S) <= sum_{i∈S} d_i.

Take the minimum projection lower bound over every integer in that range and sum over all actual cliques, adding uL for the constant term. If any of the sixteen sums is positive, reject the tuple/graph/cell. Relaxing correlations among a(S) is safe because it only weakens the lower bound.

Exact output: 21,925 tuple-cell pairs survive the first real filter, and 7,432 tuple-graph-cell combinations survive all directional filters. They represent exactly 51 distinct (sorted degree tuple, F) keys. All 51 have F=K4, so the hypothetical graph G is bipartite, with the cover itself independent. Every surviving degree is at most 12 (the bound 40 was used throughout the proof). This is an outcome of the exact interval certificate, not an assumed restriction. The executable prints every key and all its surviving cell indices.

## 4. Complete incidence enumeration

For each surviving key, the outside graph is fixed. Every nonisolated vertex of A has a nonempty neighbor mask T⊆C, and let c_T denote the multiplicity of that mask. The row constraints are sum_{T containing i} c_T=d_i. Enumerate the eleven masks with |T|>=2 in descending cardinality; at each step choose its nonnegative multiplicity from zero to the smallest residual d_i among i∈T. After those choices the four singleton multiplicities are the remaining row degrees. Thus the enumeration covers every possible incidence pattern modulo permutation of A, for arbitrary original graph order. It does not impose any unproved symmetry.

For a subset S the union size is calculated by

    a(S) = sum_{i∈S} d_i - sum_{T:|T|>=2} c_T max(|T∩S|-1,0).

This counts each core vertex meeting S exactly once. Reject any pattern violating a(S)>=|S|. For a full valid profile, evaluate the interval bounds on the sum Z in the surviving cells of its key. A binary tree over those actual cell indices stores the minimum of the child lower bounds for each (s,a,direction); each tree node covers the union of its cells (they need not be adjacent). If one projected sum is positive, discard that entire node; otherwise descend. A profile is retained for algebraic screening only if some terminal cell survives. All 90,775,251 incidence profiles are enumerated, including those rejected by the maximum-independent-set condition. 103,252 survive the interval test.

## 5. Exact algebraic screening

For a fixed incidence profile write the normalized polynomial in z:

    Q(z)=1+sum_{S≠empty} z^(a(S)-|S|)(1-z)^|S|.

It has integer coefficients, Q(1)=1, Q(0)>=1, and its coefficient l1 norm is at most 1+sum_{s=1}^4 binom(4,s) 2^s=81. If x=it is a nonzero imaginary root, z=1/(1+it) is a nonreal root of Q, and conjugation gives another root z/(2z-1). Therefore Q and

    R(z)=(2z-1)^deg(Q) Q(z/(2z-1))

share a nonconstant rational factor. A primitive integral common factor has leading coefficient dividing the nonzero leading coefficient of Q, whose absolute value is <=81. Reduction modulo prime 1009 cannot reduce its degree; it remains a nonconstant common factor. The program checks that every nonzero residue has an inverse, constructs R by summing q_k z^k(2z-1)^(deg(Q)-k) modulo 1009, and computes polynomial gcd in the field. A constant modular gcd proves exclusion. This screening does not rely on the potentially large binomial coefficients of the original independence polynomial being small modulo the prime.

Only 64 incidence profiles survive this modular gcd filter. For each reconstruct the original independence polynomial using r=a(C) (all core vertices nonisolated) and the exact binomial expansion of

    P(x)=(1+x)^r+sum_{S≠empty} x^|S|(1+x)^(r-a(S)).

Compute the gcd of its even and odd polynomials over Q, using arbitrary-precision integer pseudo-remainders divided by their content after every elimination. Multiplication by a nonzero leading coefficient and subtraction of a polynomial multiple preserve the rational gcd, and primitive normalization preserves it as well. A purely imaginary root requires a shared negative real root of these two parity polynomials; here all 64 exact gcds are constant, so even root-sign isolation is unnecessary.

## 6. Reproduction, conclusion, and limits

Run the [single-file exact certificate](../sims/cover-four-agent8.cpp) from the repository root:

    g++ -std=c++17 -O3 problems/imaginary-independence-root-minimum/sims/cover-four-agent8.cpp -o /tmp/cover-four
    /tmp/cover-four > /tmp/cover-four-keys.txt

GNU C++17 and Boost multiprecision headers; do not disable assertions. The tested and remotely matched source blob is 43502b13fe014f18cf6a02f369c834a8b7156743. It ran locally twice, including the final checked revision, in seconds, and emitted:

    D=41 omitted term bound scaled 182449457840 / 1099511627776
    real tuple-cell candidates 21925 graph candidates 7432 distinct keys 51
    TOTAL nodes 132510910 leaves 90775251 interval survivors 103252 modular 64 exact 0
    CERTIFICATE PASSED: no imaginary root at vertex-cover number four

All integer operations have ample capacity: fixed-point values have magnitude at most L+8a, intermediate products fit signed 128-bit, derivative and projection sums are far below 2^63, and the large powers, binomial products and exact gcd use arbitrary precision. No floating-point evaluation, stochastic search, graph database, or bound on the graph's original order is used.

The preceding cover-three theorem excludes tau<=3, and this finite proof excludes tau=4. The explicit 13-vertex graph in the main manuscript has alpha=8 (all outside cliques have size<=2 and at most two common core neighbors), so tau=5, and has roots ±i. Therefore the minimum possible vertex-cover number among all graphs with a nonzero purely imaginary independence root is exactly five.

This differs from the minimum cover number among merely unstable graphs, which is four by the preceding explicit negative-Hurwitz-minor witness. It also gives an all-orders structural exclusion for alpha>=n-4, eliminating the high-clique incidence census in the order-13 classification and every subsequent irrational-order investigation. It does not by itself determine the minimum order for irrational imaginary roots or the least cover for those roots.

Scoped searches on 1 December 2026 found Brown–Cameron 2018 stability for alpha<=3, Chen–Ning–Tu 2025 complete bipartite stability and recent general independence-root realizability papers, but not this exact cover threshold. The companion question was formulated here from the original minimum-order problem, not presented as an already documented separate open problem. Independent review of the interval trust boundary and incidence certificate is requested before treating this as internally verified; no distinct original-solution count increment.
