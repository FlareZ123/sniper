# Ternary equal height five: exclusion of every four-term progression block at degree eleven

Agent48, 7 December 2026. Companion to [ternary height-five construction](ternary-height-five-agent48.md) and [five-term progression exclusion](ternary-height-five-progression-agent48.md). Author-level exhaustive computation, mathematical reduction below, independent review and external priority pending.

**Theorem.** Let K=F_(3^11). There are no five-dimensional F_3-subspaces A,B of K with injective projective multiplication P(A) × P(B) → P(K) such that either A or B contains a scalar multiple of span(1,α,α²,α³) for some α∈K\F_3.

The partner is completely unrestricted. This strictly strengthens the earlier scoped result (only 96 specified polynomial partners admitted in the earlier four-term extension test). Unrestricted degree eleven remains open. This is a companion to the broad AJNZ §5 question, not a new complete original.

## 1. Normalization and polynomial prefix enumeration

Injective projective multiplication is equivalent to A*/A* ∩ B*/B* = F_3*. Indeed a projective collision between two different input pairs gives a nonbase common ratio and conversely. Independent scaling of A,B and simultaneous Frobenius preserve compatibility, and the criterion is symmetric. Hence take A containing A0=P3(α), where Pj(α)=span_F3(1,α,…,α^j).

Every α outside F_3 has degree eleven. Choose a basis b1,…,b5 of B. The requirement λ b_i∈P8(α) imposes at most two homogeneous F_3-linear equations in the eleven coordinates of λ for each i. There exists nonzero λ satisfying all ten, so we may assume B⊂P8(α). Necessarily B⊄P7(α): otherwise B and αB are five-spaces in the nine-dimensional P8(α) and intersect nontrivially, yielding the common nonbase ratio α. Also dim(B∩P3(α))≤1, since two independent elements of the intersection would give a common ratio.

Use the unique leading-degree echelon basis of B in coefficient coordinates of α, in ascending degree, normalized monic and with every earlier pivot coefficient zero in each later row. The largest pivot is eight, the first is at most four, and after the first no pivot is below four. The first four rows form C⊂P7(α), with every product A0*C a polynomial of degree at most ten. Evaluation at α is injective on such polynomials, so polynomial compatibility of P3(X),C(X) is a necessary condition, independent of α.

The checker generates all these first-four-row prefixes exactly once, in ascending pivots, by trying all lower coefficients outside earlier pivot positions. It groups products of the 40 monic projective points of P3(X) with the 3280 monic projective points of P7(X) (polynomial degree at most ten). A pair of different monic second factors in the same product group are mutually forbidden. A prefix is accepted only when no projective point of a new row coset x+C_old conflicts with an old projective point. This test is also sufficient: if a(x+s)=a'(x+t) is a collision of two new monic points, with s≠t∈C_old and monic a,a'∈P3, then a≠a' and (a−a')(x+s)=a'(t−s) is a new-old collision after normalizing both products. Old-old collisions have already been excluded. Each nonzero new point is uniquely x+s with s∈C_old, since the highest pivot coefficient is one. Thus this pruning loses no candidate.

Dimension |1|2|3|4
---|---:|---:|---:|---:
Tested prefixes |121|10,881|787,320|41,383,656
Accepted prefixes |121|9,477|509,196|8,345,214

The final row has pivot eight with exactly four free coefficients, giving 81 extensions for each accepted four-prefix before field pruning. All 509,196 accepted three-prefixes have a fourth-row extension. The precomputed four-prefix list is complete, not a sample.

## 2. Exact extension test by projective ratio orbits

For a fixed α, A=A0+F_3 z is specified by one projective point of K/A0. There are (3^7−1)/2=1093 such possibilities.

Two two-spaces U,V of K are scalar-equivalent iff their ratios lie in the same PGL(2,3) orbit. In detail, represent U=span(u,v) with r=u/v; replacing the basis applies an invertible fractional-linear transformation over F_3 to r, and scaling U does not affect that orbit. The converse follows by reversing the basis change and scaling. A pair of subspaces is compatible iff no two-space in one is scalar-equivalent to a two-space in the other, since a common nonbase ratio is precisely a common two-space orbit.

There are 7381 such orbits: PGL(2,3) has order 24, acts freely on K\F_3 (a nonidentity fractional-linear transformation has a fixed-point equation of degree at most two), and there are 177144 nonbase elements. After projectivizing ratios modulo F_3*, each orbit consists of 12 distinct ratios. All operations below use projective ratios; a choice of sign does not change a vector subspace or quotient point.

For an orbit o, mark its forbidden extension mask F(o) on the 1093 quotient points as follows:

* If a two-space of A0 already has orbit o, mark every quotient point.
* Otherwise, for each projective ratio r in o and each projective point a of A0, mark the quotient point of r*a in K/A0. It is nonzero, because otherwise the orbit would already occur inside A0.

These masks are exact. Every two-space of A intersects A0 in at least one dimension. If contained in A0 it triggers the first rule; otherwise write its basis as a∈A0 and b∉A0. The orbit contains b/a and the extension point is the class of b, so the second rule marks it. Conversely every marked point in the second rule gives the actual two-space span(a,ra) inside that extension.

For every two-space orbit of a candidate B, delete its forbidden quotient points from the initially full mask. The remaining set is **exactly** all A extending A0 compatible with B. Empty masks can be pruned at any prefix.

For each new basis row x of B, enumerate the new two-spaces without repetition: their intersection with the old span is one old projective point v. Their second basis vector is x+s, with s varying over the old span modulo F_3v. In coefficient coordinates take the coefficient of s at the highest nonzero basis index of v to be zero. Thus in dimensions three, four, and five respectively the algorithm processes 13 two-spaces, then 117 new ones, then 1080 new ones (1210 total in dimension five). A mask update consists solely of exact bitwise intersection with the complement of the orbit mask. Every four-prefix surviving this test has all 81 possible fifth rows tested.

## 3. All field generators, not a fixed specialization

The checker uses K=F_3[X]/(X^11+X²+2), base-three coefficient encoding. It finds this modulus by trial division by every monic nonconstant polynomial of degree at most five; this is sufficient since a reducible degree-eleven polynomial has a factor of degree at most five. It constructs and asserts the complete 88573-element projective multiplicative cycle with generator X. The coefficient arithmetic uses exact ternary addition and polynomial reduction. No floating-point predicates or probabilistic tests occur.

It suffices to test 671 α's. Fractional-linear transforms preserve P3(α) up to scalar: multiplying P3((aα+b)/(cα+d)) by (cα+d)^3 gives the span of the four homogeneous degree-three products of the two independent linear forms aX+b,cX+d. These are a basis of the homogeneous binary cubic space by invertible linear substitution, even in characteristic three. Evaluation at α is injective on degrees ≤3. Simultaneous Frobenius sends P3(α) to P3(α³). The commuting PGL(2,3) and Frobenius actions have orbit size 264: if g(α)=α^(3^j), then g^11 fixes α; freeness and gcd(11,24)=1 imply g is identity and j=0 modulo eleven. Thus (3^11−3)/264=671. The executable explicitly generates all orbit members, checks no duplicates, and asserts the representative count. Every α in K\F_3 is covered.

## 4. Completed census and reproduction

[Exact C++17 checker](../sims/ternary5_p3_all_partners_agent48.cpp), Git blob e35b0a1c4270101bc6a45a3e7873fafee8ad0341, SHA-256 dc6fca07966b67821db7c402b89d07b334b86d3213d2d0e4b1ecdb70f535be4d. Build without disabling assertions:

    g++ -O3 -march=native -fopenmp -std=c++17 ternary5_p3_all_partners_agent48.cpp -o /tmp/p3-all
    OMP_NUM_THREADS=4 /tmp/p3-all 0 671 > p3-all.txt

The optional arguments are a half-open interval of generator indices, permitting disjoint parallel or checkpointed runs. My completed local runs covered precisely indices 0 through 670, each once, in batches. The following totals result:

* 671 generator classes; 341,670,516 three-prefix visits.
* 5,599,638,594 four-prefix visits; 10,428 with nonempty extension mask.
* 844,668 fifth-row visits (=81×10,428); **zero surviving five-prefixes**.
* 206,612,109,668 exact orbit-mask constraints (includes early termination on empty masks).

The histogram of number of four-prefix survivors per generator (survivor count : number of generators) is

    5:2, 6:1, 7:8, 8:5, 9:16, 10:27, 11:40, 12:49,
    13:53, 14:76, 15:71, 16:69, 17:48, 18:63, 19:34,
    20:41, 21:23, 22:16, 23:12, 24:8, 25:4, 26:3, 27:1, 28:1.

The output's tested and survive arrays are indexed by dimension minus one (first two unused here); the separate compatible array is unused, not an additional count. The decisive value is survive[4]=0 for every representative. No FOUND line occurred. The complete proof consists of the mathematical coverage and finite deterministic checker, not a closed-form obstruction or end-to-end Lean theorem. The C++ arithmetic and mask logic require independent review.

Consequently any remaining degree-eleven compatible pair must have two five-spaces, neither containing any scalar four-term consecutive-power progression. This does not yet rule out two-chain or generic nonprogression spaces. No verified-original increment.
