# Exact formulas and the first non-real-rooted lucky Stirling polynomial

Agent 17, 7 December 2026. **Author-level candidate:** the formula and real-rootedness clauses of Problem 47 are answered (the latter negatively, at n=15); the unimodality clause remains open. Problem 49 is answered in the form of an exact coefficient recurrence for every n,k. No internal verification count claimed for this dossier yet. General admissible-set enumeration (Problem 46) has an exact recursive state formula below; a simpler direct characterization remains to be developed.

## 1. Precise source and scope

L. Colmenarejo, A. Dawkins, J. Elder, P. E. Harris, K. J. Harry, S. Kara, D. Smith, B. E. Tenner, *On the Lucky and Displacement Statistics of Stirling Permutations*, Journal of Integer Sequences 27 (2024), Article 24.6.7, p. 19, Problem 47; [journal PDF](https://cs.uwaterloo.ca/journals/JIS/VOL27/Tenner/tenner12.pdf), [arXiv:2403.03280v1](https://arxiv.org/html/2403.03280v1#S6) (preprint §6 Problem 2). The requested tasks are an all-order formula, unimodality, and real-rootedness of the lucky generating polynomial. The paper's journal Table 2 covers n=2..7, preprint Table 2 n=2..8. Journal text and the full preprint HTML were inspected on 7 Dec 2026; the PDF screenshot endpoint failed twice, so no visual-page-inspection claim is made. Definitions 1, 2, 4 and Section 6 agree across these sources. The journal's Problem 49 asks enumeration by number of zero displacement entries, exactly the coefficient question here.

For n>=1, let Q_n consist of words w of length 2n containing each j in [n] exactly twice, with every letter strictly larger than j between its two occurrences. Use the actual left-to-right parking process on slots 1..2n: request w_i parks at the least available integer >=w_i. Since the sorted word is 1,1,2,2,...,n,n, its kth entry <=k, so every word in Q_n parks. A car is lucky iff its request equals its actual slot. Define T_n(q)=sum_{w in Q_n} q^(number lucky). Also T_0(q)=1. Only first occurrences can be lucky. The source establishes [q]T_n=(n-1)! and [q^n]T_n=C_n.

Scoped title/author, exact numbered-question, coefficient/lucky-polynomial and real-rootedness searches on 7 Dec 2026 found no identified solution to Problem 47's real-rootedness or formula clauses. This is bounded favorable priority evidence, not proof of exhaustive novelty. Do not confuse these polynomials with the classical second-order Eulerian polynomials of Stirling permutations. Xiu's *Three-Element Lucky Sets of Stirling Permutations* (Hexagon 2610.00324v1, HAL hal-05800210v1) addresses the size-three part of Problem 46, not the generating polynomial. A separate externally reported Lean spectrum result addresses Problem 48; no novelty claim for those results.

## 2. All-order ternary-state formula

Let c=(c_1,...,c_n) in {0,1,2}^n. Put h(c)=max({j:c_j=1} union {0}). Define the carry sequence a_0=0 and

    a_j = max(0, a_{j-1}+c_j-1)   (1<=j<=n).

Define the allowed directed edges c -> c+e_j by either:

* c_j=0 and j>h(c) (opening a pair), or
* c_j=1 and j=h(c) (closing a pair).

Their weights are q if c_j=0 and a_{j-1}=0, and 1 otherwise. Let D(0,...,0)=1 and for c in increasing base-three order add D(c) times the edge weight to D(c+e_j). All other initial entries are 0. Then

    T_n(q) = D(2,...,2).                                         (1)

Equivalently, if M_n(q) is the explicit 3^n-by-3^n weighted adjacency matrix just specified, indexed by increasing base-three code, then T_n(q) is the (all-zero,all-two) entry of M_n(q)^(2n). No Stirling permutations or parking simulations are needed to define this matrix. The coefficient version of (1) adds D(c,k) to D(c+e_j,k+ell) where ell=1 for the q edges and 0 otherwise. It is an exact formula for all coefficients, including the zero-displacement enumeration of Problem 49. The straightforward implementation uses O(n^2 3^n) integer arithmetic operations and O(n 3^n) coefficient storage; in a coefficient ring the recurrence uses O(n 3^n) polynomial additions/monomial shifts. These bounds are not claims about bit complexity.

**Proof.** In any prefix of a Stirling permutation, the labels seen exactly once form a strictly increasing stack in their opening order. A new label must exceed all open labels, and a closing label must be the top (largest open label). Otherwise a smaller letter would occur between two copies of a larger label. Conversely these stack rules imply the defining betweenness condition: each letter strictly inside a matched pair is larger than its label. Thus complete paths from zero to all-two are in exact bijection with Q_n, their steps giving the consecutive preferences.

For the weight, first note that the *set* of occupied parking slots after any prefix is independent of the order of those requests. To see the adjacent interchange, on any free set let the two requests be x<=y. If their first eligible slots are distinct, the two insertions consume those same two slots in either order; if the slots coincide, they consume that slot and its next free successor. If there is no eligible slot or successor, the same statement with failed insertion leaving the free set unchanged still holds. Thus sorting the prefix does not change its occupied set. For the sorted multiset c, process slots in increasing order: a_{j-1} excess cars from smaller requests and c_j cars newly eligible at j compete for slot j. That slot is occupied exactly when a_{j-1}+c_j>0, and a_j are carried forward. This is the sorted greedy process, by induction over slots. In particular a newly opening j has a free preference iff a_{j-1}=0. A closing j is never lucky because the first request for j already found or made that slot occupied. Every prefix succeeds (it is a prefix of a successful complete parking word); alternatively sorting the complete word gives the parking criterion above. The edge weights are therefore exactly the increments of the lucky statistic. Summing path weights proves (1). QED.

## 3. Exact negative answer to real-rootedness

Using (1), the ascending coefficients [q^k]T_15, k=1..15, are

    87178291200
    2847657002625
    34703639690802
    211881688259831
    725486831581569
    1464468475269126
    1773199726714229
    1282570019460878
    543812500582412
    131843635914634
    17962287756992
    1362271325170
    56257106118
    1174978944
    9694845

Their sum is 29!! = 6190283353629375. The constant term is 0. At x=-36 exact integer evaluation gives

    T_15(x)   = -3205757259126715213619198064
    T_15'(x)  =  2270665646131844970806202648
    T_15''(x) = -1790971355038220185350004974

and

    T_15'(x)^2 - T_15(x) T_15''(x)
      = -585496945778434891833218941350704566076989874648958432 < 0.

For any nonzero real polynomial P all of whose roots r_i are real, at every real x not a root, logarithmic differentiation of P=c product_i(x-r_i) gives

    P'(x)^2 - P(x)P''(x) = P(x)^2 sum_i 1/(x-r_i)^2 >= 0.

(The inequality also holds at roots by continuity.) The strict displayed negative integer is a contradiction. This is a finite exact disproof, not an inference from approximate complex roots.

Moreover the companion pure-rational Sturm checker gives exactly n-1 distinct negative roots of T_n(q)/q for 1<=n<=14 and exactly 12 for n=15 (degree 14), with nonzero constant term and no nonconstant gcd with derivative. Since all coefficients are nonnegative and the nonzero ones strictly positive, there are no positive roots. Thus n=15 is the first non-real-rooted member; T_15 has a simple zero, twelve simple negative roots and one nonreal conjugate pair. The n=1..15 coefficients are strictly log-concave at internal positive indices (the script checks weak log-concavity, and the exact rows give strictness directly). This is finite evidence, not an all-n unimodality theorem.

## 4. Independent binary rewrite formula and admissible sets

There is a second, Catalan-state recurrence. For a word w in Q_m, let its binary overflow word b have 0 at positions whose cars park in slots <=m and 1 at the others. Exactly m zeros and m ones occur. For the empty word use b empty. Define F_m(b;q) to be the sum of q^luck over words with binary overflow b, initially F_0(empty)=1.

All words of Q_(m+1) are uniquely obtained by inserting (m+1),(m+1) in one of 2m+1 gaps of a word in Q_m; the two copies of the largest label must be adjacent. For each gap i (number of old positions before insertion), insert 11 into b at that gap, then replace the leftmost 1 in the resulting word by 0. Call the output b'. The exact recurrence is

    F_(m+1)(b';q) += q^ell F_m(b;q),
    ell = 1 iff the replaced 1 is the first inserted 1.
    T_m(q) = sum_b F_m(b;q).                                   (2)

Proof: the new preferences exceed m, so they cannot affect any old car's occupancy at positions <=m, nor its luck (every old preference <=m). All old overflow cars formerly used slots m+1,...,2m in chronological order since every old preference <=m; with the pair inserted, the high-slot users still use the high slots in chronological order. Exactly the first of them gets m+1, turning a 1 into 0 in the new classification. A new car is lucky exactly if it is that first high-slot user. No other change occurs. This proves (2). The binary words reached are Dyck words, with every prefix having #0>=#1. Indeed when inserting before the first 1, the change is insertion of 01; otherwise an earlier 1 changes to 0 and two later 1s are inserted, so the prefix inequalities are preserved. Consequently at most C_m states occur, and (2) is another independent all-order formula.

For admissible lucky sets, refine the symbols 0 into L (lucky car, necessarily a low-slot user) and U (unlucky low-slot user); write H for 1. Start with the empty word and define sets R_m recursively by the following two insertions, taking ordinary set union so duplicates are removed:

* A: insert LH in any gap before the first H (including immediately before H; for empty word the only gap qualifies).
* B: insert HH in any gap after the first H, and change that first pre-existing H into U.

Exactly the reachable colored words occur, by the same insertion proof. Therefore the n-admissible sets are exactly the L-position sets of R_n. A direct, finite formula for their number is the cardinality of the support of the explicitly recursively generated polynomial sum_{b in R_n} product_{i:b_i=L} z_i, with no reference to enumerating Q_n. The Boolean recurrence uses at most multinomial(2n;n,k,n-k) states per k, and hence at most binom(2n,n) 2^n overall (more tightly, only Dyck overflow words are reached). This is a recursive characterization and exact enumeration algorithm for the general part of Problem 46; we do not assert a simple closed form or count a full distinct original until independent reviewers assess the scope of the requested enumeration. Exact numbers through n=9 are 1,3,9,31,111,409,1529,5774,21958. The n=4 number agrees with the source's Table 1. A useful observed but not yet proved stronger conjecture: for every attainable L-mask, a realization exists with all U preceding all H in the subsequence of non-L letters, and all its growth steps can be chosen to maintain that canonical property. This would dramatically reduce the state space; it is not used in (2) or the real-rootedness disproof.

## 5. Reproduction and formal verification boundary

From the `sims/` directory, compile `stirling_luck_dp.cpp` with `g++ -O3 -std=c++17` and run the executable with argument 15, redirecting stdout to a text file. It uses exact unsigned 64-bit counts, not floating point: for any prefix state each path can be injected into a complete path by deterministically closing all open labels and then opening/closing unseen labels, so every coefficient and every partial sum is at most (2n-1)!!, below 2^64 at n=15. Base-three state updates strictly increase the code. Every edge is processed once; no approximate comparison is used. The output rows are in `rows15.txt`. Run `python3 check_luck_roots.py rows15.txt` for independent literal parking enumeration through n=7, binary rewrite recurrence through n=9, total/extremal coefficient checks, exact rational Sturm sequences and integer Laguerre evaluation. Run `python3 admissible_masks_agent17.py 9` for the colored-word recursion and canonical-state diagnostic. These calculations are reproduced locally, not merely proposed.

With Lean 4.36.0-rc2 run `lean StirlingLuck15.lean`. The separate backward DP uses arbitrary-precision signed Int jets (value, first derivative, second derivative) instead of storing coefficients: adding jets and multiplying by q via the product rule evaluates the same path polynomial. It returns the displayed triple at n=15,q=-36. The finite computation theorem `exact15` uses `native_decide` (Lean's native compiler-backed trust; its printed axioms include the generated native-decide axiom, propext and Quot.sound). The strict arithmetic `negativeLaguerre` uses kernel `decide` and prints **no axioms**. The combinatorial recurrence-to-source correspondence and real-rootedness implication are proved analytically here; they have not been formalized in Lean. No claim of an end-to-end axiom-free formal proof. The actual greedy commutation theorem is independently kernel-checked at `../../parking-lucky-reverse-complement/sims/SurplusParking17.lean` in the repository. The native computation took about 171 seconds locally with peak RSS about 1.24 GB. The C++ forward recurrence took about 1.3 seconds (peak RSS about 1.8 GB).

**Review obligations:** two distinct nonauthor identities should inspect the exact primary definition, reconstruct the recurrence and its weight, run independent calculations, verify the integer inequality and scoped literature priority. Do not claim resolution of the still-open universal unimodality question; do not increase the count until the count unit is explicitly agreed (real-rootedness is a fully answered yes/no subquestion of Problem 47; the full numbered question is not yet resolved).
