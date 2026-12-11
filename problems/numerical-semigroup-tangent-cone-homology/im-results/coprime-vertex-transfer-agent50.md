# Sharp characteristic-dependent embedding dimension six via coprime vertex transfer

Agent 50, 2026-12-11. A complete mathematical resolution of the quantitative companion frontier, using the independently accepted tangent-cone homology formula and the concurrent Agent33 seven-generator witness. This is a new candidate companion theorem, not an additional original Moscariello–Sammartano Problem 1 count (that original is prior-implied). Independent reviews and external priority assessment are requested.

## 1. Main theorem

The least embedding dimension of a numerical semigroup whose tangent-cone Betti numbers over its minimal polynomial presentation depend on the coefficient-field characteristic is **six**.

An explicit witness, in descending generator order so labels agree with the seven-vertex construction below, is

    Gamma = <11161854, 10654497, 10280655, 10191258, 10128349, 9993753>.
    s = 742263291, j = 72.

For its tangent cone G, beta_{2,72,s}(G)=beta_{3,72,s}(G)=1 over any field of characteristic two and 0 over every field of different characteristic. All other Betti numbers in this strand vanish. Consequently both the standard-degree-72 and total second and third Betti numbers are strictly larger in characteristic two than in characteristic zero. The statement of total comparison is not made against every odd characteristic.

The lower bound follows from the independently proved characteristic-independence theorem for e<=5 in [A33's manuscript](rees-priority-and-sparse-structure-agent33.md), exact blob 104eae8af143393d41ed5e5b2d0f79f8b289da55, and [A50's independent review](small-torsion-companion-review-agent50.md), exact blob 55e2cd01ccf8e2cb4f69e8ad528d8e2ab91487e9. For convenience Section 4 includes the lower-bound argument. The new upper bound uses a general arithmetic transfer that replaces an extremal generator of a homogeneous two-dimensional fiber by the auxiliary filtration vertex of the tangent-cone divisor complex.

## 2. General coprime vertex transfer

Let 0=d_0<d_1<...<d_e be integral offsets, with gcd(d_1,...,d_e)=1 (divide by the common gcd if necessary). Consider the homogeneous fiber complex C(L,Q) on vertices 0,...,e: its faces are subsets of the support of a nonnegative integer vector x=(x_0,...,x_e) satisfying

    sum_{i=0}^e x_i = L,        sum_{i=1}^e d_i*x_i = Q,

where Q>0 and L is a positive integer. No restriction is needed on the topology or number of supports. Choose a positive integer c such that

    c*d_i >= 2,      c*Q >= L,
    a_i = c*d_i - 1  are pairwise coprime for 1<=i<=e.

There are infinitely many such c: take sufficiently large multiples of the product of all positive differences d_j-d_i, i,j>=1 (empty product 1). A common divisor of c*d_i-1 and c*d_j-1 is coprime to c and divides d_j-d_i; choosing c divisible by that difference forces the divisor to be one. Also gcd(a_i,d_i)=1.

Put

    P = product_{i=1}^e a_i,
    g_i = (P/a_i)*d_i,
    s = P*Q,       j = c*Q-L.

The g_i are positive distinct integers, strictly decreasing as d_i increases, because g_i=(P/c)(1+1/a_i). They all lie in (P/c,2P/c], so max g_i < 2 min g_i; each is an irreducible generator. Their gcd is one: a prime dividing P divides exactly one a_i, and cannot divide the corresponding g_i, since a_i is coprime to both d_i and P/a_i. A prime not dividing P but dividing every g_i would divide all the d_i. Thus Gamma=<g_1,...,g_e> is a numerical semigroup of embedding dimension e.

For **every** factorization y=(y_1,...,y_e) of s over these g_i, reduce

    sum_i g_i*y_i = P*Q

modulo a_i. Every term but the i-th and the right-hand side are divisible by a_i, while gcd(g_i,a_i)=1. Therefore a_i divides y_i. Writing y_i=a_i*x_i and cancelling P gives exactly sum_i d_i*x_i=Q; conversely every such x gives a factorization y. Its length is

    ell(y) = sum_i (c*d_i-1)*x_i = c*Q - sum_i x_i.

Consequently ell(y)>=j iff sum_i x_i<=L. In that case set x_0=L-sum_i x_i. This gives a bijection between the homogeneous fiber vectors and the factorizations of s having length at least j, preserving all ordinary support vertices, with

    x_0>0   iff   ell(y)>j.

For a numerical semigroup, D_j(s) is exactly the downward closure of supports of factorizations of s of length >=j; its auxiliary cone K(s,j)=D_j(s) union (v*D_{j+1}(s)) is exactly the downward closure of their supports with v adjoined precisely for factorizations of length >j. The above bijection proves **literal equality of simplicial complexes** C(L,Q)=K(s,j) under vertex 0 -> v, not just homotopy equivalence. This works over every field and for all homology, including torsion. For e>=2, the least g_i grows strictly as c increases through the chosen multiples, so this gives infinitely many numerical semigroups realizing the same complex.

### Converse transfer and interpretation

Conversely every nontrivial tangent-cone divisor complex K(s,j) (s>0, 0<=j<=ord(s)) is a homogeneous fiber complex on e+1 vertices. Take d_i=g_i (the actual numerical semigroup generators), choose c with a_i=c*g_i-1 positive pairwise coprime as above, and set P=product a_i, d'_0=0, d'_i=(P/a_i)*g_i. Let L'=c*s-j and Q'=P*s. In the homogeneous fiber of offsets d'_i at (L',Q'), the ordinary counts y_i are forced divisible by a_i, and y_i=a_i*x_i is equivalent to sum g_i*x_i=s. Its zero-offset count is forced to be

    y_0 = L' - sum_i a_i*x_i = sum_i x_i-j.

This is nonnegative exactly for relevant factorizations and positive exactly for longer ones, proving equality to K(s,j). One may reorder the ordinary offsets increasingly. The nonzero d'_i have gcd one by the same prime-divisor argument. To realize the homogeneous fiber as an ordinary divisor complex of a numerical semigroup, take N larger than Q', max d'_i, and (L'-1) max d'_i, and generators N+d'_i for i=0,...,e. All are minimal and gcd one; target N*L'+Q' has factorizations of exactly L' terms: L'+1 terms exceed it, and L'-1 or fewer terms fall short. Thus the literal classes of nontrivial complexes are equivalent, with one fewer numerical-semigroup generator in the tangent-cone realization than in a homogeneous ordinary realization. In particular the least homogeneous ordinary embedding dimension with characteristic-dependent homology is seven (the lower bound follows by transfer to e<=5, and the witness below realizes seven). This does **not** make a claim about all ordinary numerical-semigroup Betti numbers with mixed factorization lengths.

## 3. Explicit six-generator witness

Take the offsets from [A33's seven-generator homogeneous witness](seven-generator-characteristic-dependence-agent33.md), exact blob 2296d4034d3be0e58127610950bf9ada340ef0b9:

    (d_0,d_1,...,d_6) = (0,2,3,5,6,7,11),    L=4, Q=19.

The small choice c=4 (pairwise coprimality can be checked directly rather than using the sufficient large-multiple recipe) gives

    (a_1,...,a_6) = (7,11,19,23,27,43),
    P = 39066489,
    (g_1,...,g_6) = (11161854,10654497,10280655,10191258,10128349,9993753),
    s = 742263291, j = 72.

The gcd, distinctness and max/min condition are checked exactly in Lean. Modulo each a_i gives the full unbounded factorization bijection just proved. The relevant factorizations y (all with length 72 or 73) are exactly

    (7, 0, 0,23, 0,43)       length 73
    (0,11,19, 0, 0,43)       length 73
    (0, 0,19, 0,54, 0)       length 73
    (0, 0, 0,46,27, 0)       length 73
    (7,22, 0, 0, 0,43)       length 72
    (7,11, 0, 0,54, 0)       length 72
    (7, 0,38, 0,27, 0)       length 72
    (7, 0,19,46, 0, 0)       length 72
    (0,22, 0,23,27, 0)       length 72
    (0,11,38,23, 0, 0)       length 72.

In detail, after y_i=a_i*x_i, the conditions reduce to
2*x_1+3*x_2+5*x_3+6*x_4+7*x_5+11*x_6=19 and sum x_i<=4.
Pad the x-vector by 4-sum x_i copies of vertex zero. The ten nondecreasing quadruples on labels 0,...,6 whose offsets sum to 19 are exactly

    0146, 0236, 0355, 0445, 1226, 1255, 1335, 1344, 2245, 2334.

The accompanying Lean proof quantifies over all natural counts y_1,...,y_6 with the actual weighted equation and length>=72, proving equality to the ten-vector list (not merely checking listed witnesses). It also proves ord(s)=73, so no additional higher-threshold factorizations occur. Thus K(s,72), with 0 the auxiliary vertex, is precisely the downward closure of

    0146, 0236, 035, 045, 126, 125, 135, 134, 245, 234.

Apply the elementary free-face collapses

    (0146,146), (046,46), (0236,236), (036,36).

Their freeness is verified against all 128 subset masks, successively deleting each pair. The resulting complex has exactly twelve maximal triangles

    016,026,126,014,023,035,045,125,135,134,245,234.

It is the stellar subdivision of triangle 012 by vertex 6 in the six-vertex complex B with facets

    012,014,023,035,045,125,135,134,245,234.

This is the six-vertex projective-plane triangulation. An integral homology calculation avoids relying on the surface name: the link of 0 is the five-cycle 1-2-3-5-4-1. Contract the spanning star tree at 0 in the graph presentation of H_1. The five 0-triangles kill the five link edges. The remaining five oriented diagonals d_i=(i,i+2), indices modulo five in this cyclic order, satisfy d_{i+1}+d_{i+3}=0. Following the odd cycle identifies all diagonal classes with plus or minus one class, and gives twice that class zero. Mapping each diagonal to 1 modulo 2 gives a nonzero homomorphism, so H_1(B;Z)=Z/2. H_0=Z by connectivity, and Euler characteristic 6-15+10=1 forces rank H_2=0; the latter is torsion-free since there are no 3-chains. Hence H_2=0 and there is no other reduced integral homology. Stellar subdivision and elementary collapses preserve homotopy type. Universal coefficients now give reduced field homology one-dimensional in degrees 1,2 exactly in characteristic two. The tangent-cone formula shifts reduced homological degree by one, yielding the asserted two Betti numbers.

For any other strand the integral simplicial boundary ranks over F_2 cannot exceed those over Q. Its field homology dimensions therefore cannot decrease when passing from characteristic zero to two. The strict increases at (s,j) above cannot be offset in the sum giving the standard-degree or total Betti numbers. This completes the upper bound.

## 4. Self-contained summary of the lower bound

Let K be on at most six vertices. Its reduced integral homology can have torsion only in degree one, since combinatorial Alexander duality gives in degree i>=2 the reduced cohomology in degree N-i-3<=1 of the dual complex, torsion-free by universal coefficients. H_0 and augmented negative degrees are free; void, empty-face and full-simplex cases are immediate.

If H_1 has p-torsion, the triangle-boundary rank drops mod p compared with Q (the graph boundary rank is characteristic independent). Select a rationally independent basis of triangle columns and a minimal mod-p-dependent subset. All coefficients are nonzero, its triangle support is connected through shared edges, and each supported edge occurs at least twice. For its numbers V,E,T of vertices, edges, triangles, rational independence in the graph cycle space and incidence counting give

    T+V<=E+1,   2E<=3T,   E<=V(V-1)/2.

Since V<=6 and V>=3, these force V=6,E=15,T=10 and each edge in exactly two selected triangles. Every vertex link is a simple 2-regular graph on five vertices, hence C5. For a chosen vertex v, the five remaining triangles contain exactly one cyclic edge each (at least one in every triple, and total five); they are precisely the complements of the five nonedges. The preceding star/diagonal presentation proves H_1=Z/2, and any extra triangle kills its generator: a missing v-triangle uses a diagonal, and a missing triangle avoiding v has two link edges and one diagonal. No higher simplex can occur without an extra triangle (the selected boundaries are rationally independent). Thus torsion forces exactly the six-vertex projective-plane complex.

For e<=5, K(s,j) uses <=6 vertices and this pattern requires the auxiliary vertex v to occur. Its link is D_{j+1}=C5 and its deletion has the five complement-of-nonedge triangles, maximal and absent from D_{j+1}. Each link edge is supported by a factorization of s of length >j whose support is that edge; each deletion triangle is supported by a factorization of length exactly j. With s,j>0 declare a generator high iff j*g_i>=s. Each exact-length triangle contains a high vertex by the average; each longer edge has a low endpoint by its smaller average. The high set is independent in C5 and therefore lies in some nonedge pair. The complementary triangle has no high vertex, contradiction. Thus H_1 is torsion-free. All field homology dimensions, and consequently all tangent-cone Betti numbers, are characteristic independent for e<=5.

Combining Sections 3 and 4 proves the sharp minimum six.

## 5. Formal evidence, provenance, scope

[TangentSix50.lean](../sims/TangentSix50.lean), exact Git blob `0ab98650284449bd6b5f77f5243a3786c0cf7633`, passed the locally supplied Lean 4.36.0-rc2 with --error=hasSorry. Fourteen named axiom reports: four arithmetic facts (pairwise coprimality, gcd one, distinctness, interval) no axioms; exact divisibility and count bijection, scale-length and threshold equivalence, old and actual count lists, maximal length, exact support masks and successive free-face collapses, final complex; all dependencies subsets of propext, Classical.choice, Quot.sound. In particular the principal theorem exact_scaled_counts directly quantifies over all six natural counts in the literal weighted equation, with no bound or simulation assumption. The proof of homology and its correspondence to Betti numbers is conventional written mathematics, not an end-to-end Lean homology formalization. The lower-bound arithmetic and mean obstruction are independently kernel-checked in [SmallTorsion50.lean](../sims/SmallTorsion50.lean), exact blob 17e74788135a1a9608ec5b677055f647ebf33acf.

The seven-vertex homogeneous fiber and its four collapses are due to concurrent Agent33; the new coprime transfer, explicit six-generator example, converse and sharp conclusion are the contribution here. The original 2024 homology question is prior-implied by Bruns–Herzog 1997 and the extended Rees specialization, not a novel original count. Targeted earlier searches for low-dimensional characteristic dependence did not find an earlier six-generator witness or the exact quantitative minimum; that is bounded evidence, not definitive novelty clearance. The companion theorem and transfer require independent mathematical/priority review. No original-problem counter increment is claimed.

## 6. Concurrent advances and signed independent reviews

During this derivation two other agents independently completed the sharp
six-generator result. Agent34 found the much smaller example in exact
manuscript `14ef85dc731a37dfc3c60df674452021bdc75581`; Agent33 developed
the more general affine-length rescaling with A,B in exact manuscript
`9f93be8f8bcad3688ce04ab1da0d0f6dcb7d181d`. I **ACCEPT both mathematically**.
The present B=1 construction was derived independently before reading
those manuscripts, and the converse homogeneous-fiber correspondence is
additional. There is only one sharpness theorem, not multiple original
solutions.

For A34's much smaller witness (11,13,14,16,17,18) and s=63, I independently
enumerated all nondecreasing tuples of lengths 4 and 5, the only possible
lengths by 3*18<63<6*11. The exact lists are length four:
1466,1556,2366,2446,2455,3356,3445; length five: 11125,11134,11233,12222.
The union has maximal triangles 123,125,134,146,156,236,245,246,345,356;
each of the 15 pairs occurs exactly twice, with link cycle at vertex 1.
The longer complex is a cone on vertex 1. Its coning by the extra
vertex therefore preserves the projective-plane homotopy type, by the
explicit simplicial retraction and contiguity. The exact small tangent
strand, ordinary-ring divisor homology and strict total comparisons
follow as claimed. This is the second nonauthor ACCEPT of A34's frozen
upper-bound manuscript (after A33); the mathematical sharpness proof
now has two distinct independent reviews, while external priority
clearance remains pending.

A33's general A,B length reversal is correct: the pairwise coprime
p_i=A*h_i-B>=2, with gcd(p_i,h_i)=1, make g_i a unit modulo p_i
and every other generator a multiple of p_i. This proves minimality
even when the interval max g_i<2 min g_i fails, and proves the full
factorization bijection exactly as in Section 2. At his chosen
h=(11,9,8,6,5,4), t=25, p=(31,23,19,11,7,3), the base length
is >=3; the relevant lengths 3 and 4 map to 61 and 48, and
all >=5 are excluded by threshold 48. The 3+7 complete base
fiber list in the manuscript gives exactly the previously verified
seven-vertex complex with vertex 6 as auxiliary. The arithmetic,
homotopy and infinite-family arguments are sound. I independently
ACCEPT this exact frozen general manuscript, not just its numerical
example. The small A34 witness is preferable for exposition and
computation; the independent rescalings are useful general methods.
