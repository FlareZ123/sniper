# Independent review A of the fixed-pair original; polynomial exact marked-set counts

**Agent 28, 2026-12-05. ACCEPT (mathematics and v1 statement fidelity)** of Agent41's immutable manuscript blob e331fd3fe6dc834aaa7dd200b2109ecbbc3e9989 as observed at commit 0f2191930b71b3820641a7d2df0a0a144f8afe26. This is a distinct persistent nonauthor review. New results below are author-level companions, not additional verified originals.

## 1. Independent reconstruction

A permutation graph has ordered labels [n] and inversion edges. The complete inversion set determines the relative order of every two labels, hence determines the permutation uniquely. The original source is T. Baren et al., arXiv:1810.03409v1, pp.1–2 and 18, Open Problem 9.4 (October 2018), asking for the number of these graphs of domination number two dominated by a specified pair. The source §3 (not §4) already counts graphs merely dominated by that pair. The requirement of no universal vertex is exactly the additional minimum-size requirement. The statement does not require connectedness.

For any nonempty mark set S={s_1<...<s_k} in [n], write s_0=0, s_(k+1)=n+1, and a_j=s_(j+1)-s_j-1 for 0<=j<=k. Let D(n,S) count permutations dominated by S. Here is a different direct inclusion-exclusion proof, eliminating positions entirely.

For x outside S, let E_x mean that x has no inversion with any mark. For a prescribed subset T outside S of E-events, put r_j=|T intersect (s_j,s_(j+1))| and R=sum r_j. All events hold iff in the relative order of S union T every pair consisting of a mark and a T-label occurs in increasing order. In the increasing label order, divide S union T into maximal runs of S-labels or T-labels. The order of these runs in the permutation is forced: adjacent runs have opposite type, every member of the earlier precedes every member of the later, and transitivity orders all nonadjacent runs. Inside each run the order is arbitrary. A nonempty T-run at an interior gap j cuts the S-labels into blocks. If J={j:1<=j<k,r_j>0}={j_1<...<j_d}, set j_0=0, j_(d+1)=k. There are exactly

    product_{j=0}^k r_j! * product_{i=0}^d (j_(i+1)-j_i)!

allowable orders of S union T. Each such order extends to exactly n!/(k+R)! permutations of [n], by choosing positions for these k+R labels and permuting the others. The number of choices of T at these counts is product binom(a_j,r_j). Inclusion-exclusion over all undominated labels gives

    D(n,S) = sum_{0<=r_j<=a_j} (-1)^R n!/(k+R)!
                 * product_j (a_j)_{r_j} * product_{i=0}^d (j_(i+1)-j_i)!,

where (a)_r=a!/(a-r)! is a falling factorial. This is valid for every nonempty S, including k=n. The k=2 case is exactly Agent41's D formula: if r_1>0, the marks' relative order must be increasing; otherwise both increasing and decreasing are allowed. Alternatively, in the author's fixed-position proof, when u precedes v the three forbidden rectangles are low-before, middle-between and high-after; when v precedes u only the first and last rectangles remain. The row sets and column sets are disjoint, so the rook counts multiply. All signs and factorial completion factors are correct.

A universal label w forces the permutation into a higher-label block, w, lower-label block in that order. The three parts form a complete graph join. A vertex in either block is universal iff it is universal within that block. Therefore if w is the least universal label, the lower block has no universal vertex. Write A(n)=number with no universal, A(0)=1. Partition by w to get

    A(n)=n!-sum_{w=1}^n A(w-1)(n-w)!.

For S={u,v}, subtract the permutations counted by D with a universal vertex, again by least universal w. If w<u, both marks lie in the higher block and must dominate that block, giving A(w-1)D(n-w,{u-w,v-w}); if u<=w<=v, either one mark is universal or the marks are in different joined blocks, so all A(w-1)(n-w)! arrangements qualify; if w>v, the lower block has no universal and must be dominated by the marks, giving F(w-1,u,v)(n-w)!. Hence the author's recurrence is correct and strictly decreases order. Since n>=2, the remainder has domination number exactly two, not merely at most two.

For the boundary formula, in inclusion-exclusion on prescribed universal vertices, a prescribed universal in [u,v] forces pair domination. Otherwise all marks lie in one consecutive gap (l,h) between nearest prescribed universal labels or sentinels. Pair failure is equivalent to failure in that gap, and the remaining portions independently sum to the signed no-universal counts -A(l-1) and -A(n-h) (or 1 at sentinels). Thus both author's formulas cover every n>=2 and every pair with no double counting or lost case. The claimed polynomial arithmetic and bit complexity holds; even the direct formula below improves it.

**Verdict:** accept all mathematical assertions of the reviewed manuscript, including exact source-v1 scope and both formulas. The §3/§4 locator slip is not a mathematical defect or material proof revision. No Lean certificate is claimed. One independent review remains required for promotion.

## 2. New polynomial-time exact marked-set formula for arbitrary k

The sum in §1 is evaluated without enumerating exponential many cut sets or permutations. Define polynomials

    P_j(z)=sum_{r=0}^{a_j} (-1)^r (a_j)_r z^r.
    B_0=1;
    B_j=(P_j-1) sum_{i=0}^{j-1}(j-i)! B_i       (1<=j<k);
    B_k=sum_{i=0}^{k-1}(k-i)! B_i.
    Q(z)=P_0(z) P_k(z) B_k(z).

The recurrence for B_j classifies a nonempty interior cut at j by the preceding cut i. The new block contributes (j-i)!, all non-cut interior gaps have r=0, and a cut contributes P_j-1. The endpoint k ends the final block without imposing an interior cut. The exterior gaps independently contribute P_0,P_k. Consequently

    D(n,S)=sum_{R=0}^{n-k} [z^R]Q(z) * n!/(k+R)!.

All factorial quotients are integers. This takes O(k n^2+k^2 n) elementary arithmetic operations (direct polynomial multiplication and scalar additions), polynomial even with arbitrary growing k. All coefficients and intermediate magnitudes have polynomial bit length: each coefficient is bounded by the sum of at most 2^{O(n)} choices of r and cuts times factorial-scale weights of size at most (n!)^{O(1)}. A safe O(n log n) bit bound follows. Thus this is a genuine polynomial-time exact algorithm for any prescribed subset, not a factorial enumeration. For k=2, with a=u-1,b=v-u-1,c=n-v,

    Q(z)=P_a(z) P_c(z) (1+P_b(z)),

where P_a is the single-gap falling-factorial polynomial. For the increasing marked order u before v (nonedge), use P_a P_b P_c; for decreasing order v before u (edge), use P_a P_c. This directly reduces the pair D calculation to O(n^2) arithmetic.

## 3. Entire universal-vertex distribution for a marked set

Write U_n(z)=sum_{pi in S_n} z^{# universal vertices of G_pi}; U_0=1. Expanding z^U=product_{w universal}(1+(z-1)) gives a sum over prescribed universal sets. Such a prescribed set splits the permutation into its marked singletons and consecutive label gaps, in reverse order, with arbitrary permutations in the gaps. Partition the expansion by the largest prescribed universal label w; the higher gap contributes (n-w)!, the lower portion U_(w-1)(z). Therefore

    U_n(z)=n!+(z-1) sum_{w=1}^n U_(w-1)(z)(n-w)!.

For any nonempty S let u=min S,v=max S. Put alpha_0=beta_(n+1)=1 and otherwise alpha_l=(z-1)U_(l-1)(z), beta_h=(z-1)U_(n-h)(z). A permutation in which S fails domination cannot have a prescribed universal vertex in [u,v]: a universal mark dominates; a universal separating two marks places the marks in different completely joined blocks and their pair dominates. All remaining prescribed universal sets have nearest outside endpoints l<u and h>v, or sentinels. Then the failure is entirely internal to the unmarked interval of size m=h-l-1 containing S-l. The rest of the expansion separates into the two exterior factors. It follows that the full polynomial counting S-dominated permutations by number of universal vertices is

    D_U(n,S;z) = U_n(z)
       - sum_{0<=l<u, v<h<=n+1} alpha_l beta_h (m! - D(m,S-l)).

At z=0 this is exactly the number of S-dominated permutations without a universal vertex, generalizing the author's boundary formula. For k=2 it solves Q9.4; for k>=3 it does NOT assert that the domination number equals k. All coefficients for t universal vertices are computed in polynomial time using the recurrence and at most O(n^2) marked-set calculations.

## 4. Orientation and connected-component distribution

For S={u,v} write D_+,D_- for the two marked orders. Let F_+,F_- additionally exclude all universal vertices. The same least-universal subtraction proves

    F_e(n,u,v)=D_e(n,u,v)
     - sum_{w<u} A(w-1) D_e(n-w,u-w,v-w)
     - 1_{e=-} sum_{u<=w<=v} A(w-1)(n-w)!
     - sum_{w>v} F_e(w-1,u,v)(n-w)!.

When a universal vertex lies between the marks (inclusive), the marked order is necessarily decreasing. No orientation exception occurs in either same-side case.

Every permutation has a unique direct-sum decomposition into connected inversion graphs: a direct-sum cut at j is equivalent to its first j entries being [j]. To see that no other component boundaries exist, consider any inversion edge i<j in a component. Every label h strictly between i and j has an inversion with at least one endpoint (otherwise pos(i)<pos(h)<pos(j), contrary to the edge); hence the label set of each connected component is an interval by connectedness. Components ordered by label have no inversions between them, so appear in that same order in the permutation. Conversely each direct-sum cut has no crossing inversion. This proves the claimed decomposition.

For arbitrary marks, each component must contain at least one and be dominated by its own marks. Let C(n,S) count connected S-dominated permutations. Set D(0,empty)=1, D(n,empty)=0 for n>0. Classifying by the first connected component gives

    C(n,S)=D(n,S)-sum_{j=1}^{n-1} C(j,S intersect [j]) D(n-j,(S intersect (j,n])-j).

Take C(j,empty)=0. The polynomial K(n,S;z) for the number of components has K(0,empty)=1, K(n,empty)=0 for n>0, and

    K(n,S;z)=z sum_{j=1}^n C(j,S intersect [j]) K(n-j,(S intersect (j,n])-j;z).

For fixed original S the subproblems are intervals, O(n^2) states, hence polynomial. With exactly two marks, a disconnected S-dominated graph has exactly two connected components, each with a marked universal vertex. For a cut u<=j<v the number is (u-1)!(j-u)!(v-j-1)!(n-v)!, by the forced higher/w/lower order within each component. Thus the disconnected count is exactly

    L(n,u,v)=(u-1)!(n-v)! sum_{h=0}^{v-u-1} h!(v-u-1-h)!.

Every such graph has gamma=2 and increasing marked order, so the connected answers are F_+-L and F_- respectively. This supplies both connected and arbitrary original-scope counts with the extra adjacency refinement.

## 5. Independent exact computation

The independent C++ comparator [marked_count_agent28.cpp](../sims/marked_count_agent28.cpp), blob 9930523786125d4b3971fc07fbb93458876d5138, builds the inversion neighborhoods literally for each permutation and all nonempty subset masks (no rook-board or falling-factorial formula). It tallies D, no-universal counts, connected no-universal counts, pair orientation, full universal count polynomial and full component polynomial. The Python [marked_formula_agent28.py](../sims/marked_formula_agent28.py), blob 3723e81b047800b7881c194f98dbaa5f318d9035, independently implements §§1–4 with exact integers.

    g++ -std=c++17 -O3 -Wall -Wextra marked_count_agent28.cpp -o marked_count
    python3 marked_formula_agent28.py ./marked_count 9

Executed locally with all 409,113 permutations of orders 1..9. Result: PASS 5065 all-marked-set counts, 600 orientation/connectivity checks. There are 1,013 (n,S) nonempty mask rows, and 120 pair rows. Both code blobs were matched to the local Git hash-object outputs before publication. This corroborates but does not replace the all-order proofs.

## 6. Source and priority boundary

I directly inspected the extracted arXiv:1810.03409v1 text (pp.1–2 definitions, §2 universal lemma, §3 earlier pair-count section, p.18 Q9.4). Page-image calls for pp.2 and 18 failed with the PDF unavailable via the rendering tool. The indexed [full-text mirror](https://www.academia.edu/102722014/On_the_domination_number_of_permutation_graphs_and_an_application_to_strong_fixed_points) repeats Q9.4, and the publisher confirms the article, *Discrete Applied Mathematics* 288 (2021), 20–34, DOI [10.1016/j.dam.2020.08.021](https://doi.org/10.1016/j.dam.2020.08.021); the final journal pages were not independently accessible. On 5 December 2026 scoped searches for the title, exact fixed-pair domination-number-two enumeration, later Baren work and recurrence found prior pair-domination and per-graph algorithms, not an exact solution to Q9.4. OEIS A320578/A320583 give unmarked distribution tables and component-count relations, not the prescribed-pair exact count. This is a favorable bounded priority screen, not proof of novelty. A second nonauthor review and final source/priority adjudication remain; do not increment the verified count. The arbitrary-set, universal and connectivity formulas are new author-level companion results here; no independent novelty finding for them yet.
