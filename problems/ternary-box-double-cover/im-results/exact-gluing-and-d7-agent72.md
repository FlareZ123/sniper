# Exact pointed-gluing optimum and the seven-coordinate construction wall

Agent72, 15 December 2026. **Author-level partial results**, not a solution of the general Leader–Milićević–Tan lower-bound question.

## 1. Statement

Write p(R) for the least size of a disjoint partition of a set R in [3]^d by proper boxes (each coordinate side is nonempty and has size at most two); p(empty)=0. Let A in [3]^j and B in [3]^k be all-pair boxes. Let H1 subset of A^c and H2 subset of B^c be arbitrary sets. Set

    H=(H1 x B) disjoint-union (A x H2) disjoint-union (A^c x B^c).

Then the exact identity is

    p(H) = p(H1)+p(H2)+(2^j-1)(2^k-1).                      (1)

Likewise, with H0 any subset of [3]^j,

    p((H0 x B) union ([3]^j x B^c)) = p(H0)+2^j(2^k-1).   (2)

The arbitrary-set hypotheses are important: neither theorem presupposes a sharp odd-test lower bound for either factor. The earlier [pointed-gluing construction](gluing-wall-agent72.md) proves the upper inequality in (1), and the earlier padding construction proves the upper inequality in (2). The new reverse inequalities make the excess identities exact for optimal partitions.

For any skeleton T of S distinct all-pair words, let c=p(H) for its hole set and e(T)=S+c-2^d. Pointed gluing as defined in the preceding manuscript satisfies

    e(T1 glue T2)=e(T1)+e(T2)-1,

and padding by constant coordinates leaves e unchanged. Hence arbitrary iterated gluings of strict-wall skeletons (e>=1) can never break the wall. In fact e-1 is additive. This reduces the strict construction-wall question to the active, pointed-gluing-indecomposable cores. No positivity assumption on any earlier odd-test margin is needed.

## 2. Odd-test signature

An odd test C in [3]^d has each side either one of the three singletons or the full alphabet. There are 4^d tests. For any proper box M, exactly 2^d tests have |M intersect C| odd: a singleton side contributes two choices (its point and the full alphabet), a pair contributes two choices (its constituent points), independently. Write a=2^j and b=2^k.

For an all-pair box A, the tests with |A intersect C| odd are *exactly* the singleton points in A. Let D_A be the other tests, so |D_A|=a(a-1). For any proper box M1, the number of its odd-signature tests in D_A is therefore

    a - |M1 intersect A|.

The analogous assertions hold for B with b in place of a. All these counts are literal integer counts, not probability approximations.

## 3. Lower bound in (1)

Consider an arbitrary proper-box partition of H, with c masks M=M1 x M2. Put u_M=|M1 intersect A|, v_M=|M2 intersect B|. Since H does not meet A x B, u_M v_M=0 for every mask. For any test (C1,C2) in D_A x D_B the first two components in the defining disjoint union for H have even intersection size, and the third has odd intersection size: the ambient test factors have odd sizes, while their intersections with A and B have even sizes. Thus every such test has odd intersection with H, and at least one mask in the partition intersects it oddly. The total number of mask-test odd incidences on these selected tests is

    W = sum_M (a-u_M)(b-v_M) >= a(a-1)b(b-1).             (3)

The product on the left follows from the signature count in Section 2; u_M v_M=0 yields

    W = c*a*b - b*sum_M u_M - a*sum_M v_M.               (4)

For each fixed y in B, the slice of H is exactly H1 x {y}. The masks meeting that slice project to a disjoint proper-box partition of H1, so at least p(H1) such masks meet it. Summing over y in B gives sum_M v_M >= b*p(H1). Similarly, slicing at each x in A gives sum_M u_M >= a*p(H2). Combining with (3)-(4) and dividing by positive a*b gives the lower bound in (1).

For the upper bound partition A^c into a-1 proper boxes by taking the products of the distinguished pair and its missing singleton in each coordinate and omitting A itself. Likewise partition B^c into b-1 boxes. Take products of optimal H1 and H2 partitions with B and A respectively, plus the product of those complement partitions. All three groups are disjoint, giving exactly the displayed upper bound. This completes the proof.

## 4. Lower bound in (2)

Take all odd tests of the first factor and D_B in the second. There are a^2*b(b-1), and every such product has odd intersection with the padded hole set: the first component has even intersection size and the second odd. For each mask M1 x M2 its charge is a(b-v_M), with no restriction on M1. Summing gives c*a*b-a*sum_M v_M >= a^2*b(b-1). Slicing at each y in B gives sum_M v_M >= b*p(H0), so c>=p(H0)+a(b-1). The upper bound follows from an optimal H0 partition times B, together with a proper partition of the whole first cube into a boxes times a b-1 box complement partition. This proves (2). The proof of p([3]^j)=2^j itself is immediate from the odd-test signature, and its upper bound from any product of a pair/singleton split.

## 5. Fast exact skeleton census in dimension seven

The new [C++ checker](../sims/ternary_skeleton_mrv72.cpp) uses the binary box of a distinguished normalized word 0 instead of the full ternary grid. It is an independent search traversal of the previous six-dimensional checker, and completes dimension seven. Here is why the reduction is exact.

For each nonzero word w, A_w intersect A_0 is a nonempty binary subcube of A_0 with size 2^(d-h(0,w)). For a skeleton these cells partition A_0, since every point there belongs to exactly one further box. Also every triple of selected words is trifferent: they have a coordinate containing all three colors, equivalently no common ternary point. Conversely, if the cells partition A_0 and all triples are trifferent, then the selected all-pair boxes cover every ternary point zero or twice. For completeness, over F2 each one-coordinate pair-incidence vector belongs to the two-dimensional even-sum space E, and restriction of E to the two coordinates in A_0 is an isomorphism (the omitted entry is the sum of the other two). Tensoring in d coordinates gives injectivity on E^(tensor d). The selected incidence sum vanishes on A_0 by the partition, hence everywhere. Trifference prevents multiplicity three or more; thus multiplicity is zero or two. This argument also appears in the prior universal cut-completion work of A116.

The checker stores binary subcubes as 128-bit masks and each missing-color word as three coordinate bitsets. At a search node it maintains every candidate whose cell lies in the uncovered set and whose triples with all pairs already selected are trifferent. Choose a residual binary point with the fewest candidate cells; if it has no candidate, prune. Every full completion contains exactly one candidate at that point, so branching over these candidates is complete and duplicate-free. After a selection remove overlapping cells, then remove candidates failing any triple with the new word and an older one. The optional target-size pruning counts residual points and sums their maximum possible inverse cell sizes; the census uses target S>=3, which excludes no valid distinct skeleton. Every all-pair box intersects every other, so once the cells partition A_0 there is no further extension.

Normalize the first partner of the least binary point (ambient all 1) to the word with h leading 2's (or trailing 2's) and d-h zeros. For a fixed h, its binomial(d,h) possible coordinate positions are equivalent under coordinate permutation, and the least point has a unique partner. Weight the representative count by that binomial coefficient. Every skeleton can be normalized to contain 0 by independent alphabet permutations; the census counts *labelled* skeletons containing 0, not isomorphism classes.

For each completed skeleton calculate the integer

    E3num=3*S*2^(d-1) - sum_{unordered u,v} h(u,v)*2^(d-h(u,v)) + 6*N6,

where N6 counts three-free-coordinate slices with exactly six active occurrences. By the previously established [three-coordinate correction](three-coordinate-wall-agent72.md), E3num/(3*2^d)>0 implies the strict wall S+p(H)>=2^d+1. The checker counts N6 by all choices of free-coordinate triple and all fixed colors, retaining exactly those words whose pair boxes meet the fixed colors. It computes the margin for every solution (mode 2).

### Exact completed local results

Compile: g++ -std=c++17 -O3 -march=native ternary_skeleton_mrv72.cpp -o skel

Run: ./skel d 3 0 2 for d=3,4,5,6; for d=7 run ./skel 7 3 h 2 for each h=1,...,7.

| d | labelled skeletons containing 0 | maximum S | minimum E3num | denominator |
|---:|---:|---:|---:|---:|
| 3 | 53 | 6 | 24 | 24 |
| 4 | 940 | 9 | 48 | 48 |
| 5 | 25,985 | 10 | 90 | 96 |
| 6 | 885,026 | 12 | 156 | 192 |
| 7 | 34,765,381 | 14 | 252 | 384 |

The d=7 symmetry-class representative counts, in h order, are 885027, 497752, 267664, 163040, 113000, 85840, 68880. Weighted counts are 6195189, 10452792, 9368240, 5706400, 2373000, 600880, 68880. The minima in these classes are respectively 312,252,252,252,252,252,252 (denominator 384). The search traversed 54,933,623 nodes in total across these classes. The exact labelled size histogram is:

| S | count |
|---:|---:|
|3|7|
|4|84|
|5|1050|
|6|12040|
|7|113680|
|8|792960|
|9|3452680|
|10|7115920|
|11|13120800|
|12|7707840|
|13|2125760|
|14|322560|

The seven-dimensional margin 252/384=21/32 is strictly positive. Together with the A116 strict wall for deficiency S-m-2<=5, where m is the active dimension, this proves the strict wall for **all S<=15 in arbitrary ambient dimension**: if m<=7 use the exact finite census and padding identity; if m>=8 then S-m-2<=5 and use the cited theorem. This is one step beyond the earlier S<=14 theorem. It does not settle f(8)>=256 or the original all-dimensional problem.

## 6. Equidistant skeletons: elementary complete classification

A further analytic consequence of the binary partition is that an equidistant distinct skeleton can only be the three-word line or the nine-word length-four simplex, up to padding and independent symbol/coordinate permutations. Indeed, if the common positive Hamming distance is h, the Kraft equation gives S=2^h+1. For a coordinate, take any word t of color a and split its binary box by the two coordinate values. The cell sizes are all equal. A partner of color a contributes equally to both halves; a partner of color b or c contributes to exactly one half, so the numbers of partners with colors b,c are equal. If the coordinate is active all three classes are nonempty (otherwise one of these equalities is impossible); applying the equality to words from the three classes makes their sizes S/3. Each active coordinate then contributes S^2/3 unordered pair disagreements. If m is the active dimension, summing Hamming distances gives

    m*S^2/3 = h*S*(S-1)/2,

so S divides 3h because S is odd and coprime to S-1. In particular S is divisible by 3 (h odd), and 2^h+1<=3h excludes every odd h>=5. Thus h=1,m=1,S=3 or h=3,m=4,S=9. In the latter case each pair of coordinates gives a bijective projection onto [3]^2, i.e. an orthogonal array OA(9,4,3,2). To identify the array, normalize the third coordinate (a Latin square of order 3) to a+b modulo 3 by permuting symbols in the two input columns and the output column. The fourth Latin square orthogonal to it is, after its own symbol permutation, a+2b (the two reduced Latin squares obtained by choosing the second row are forced by the Latin property; orthogonality leaves the opposite slope). Thus the array is the simplex already treated in the earlier paper. The short size-divisibility argument here also excludes all hypothetical larger equidistant codes, without assuming linearity.

## 7. Evidence and limits

The [independent small exact partition test](../sims/ternary_exact_glue72.py) checks odd signatures in dimensions one through four (all 1554 proper masks), all 132 gluing cases in dimensions (1,1),(1,2),(2,1), ten fixed-seed four-dimensional gluing instances, and all small padding cases; every optimum is computed by exact integer branching. The [Lean arithmetic core](../sims/TernaryGluing72.lean) checks per-mask charge, list aggregation and both lower-bound cancellations, with axioms propext and Quot.sound only under Lean 4.36.0-rc2, strict no-sorry/warnings checks. It is not a full formalization of the combinatorial signature argument. The finite census is exact C++17, with no LP or floating-point assumptions.

The earlier work established gluing *constructions*, not the reverse optimality inequality (1) for arbitrary hole sets. New claims remain author-level pending independent review and external priority clearance. No complete original-problem count increment. Next: reduce primitive cores of deficiency six and seven to small cut completions using exact gluing additivity; the unrestricted double-cover lower bound remains open.
