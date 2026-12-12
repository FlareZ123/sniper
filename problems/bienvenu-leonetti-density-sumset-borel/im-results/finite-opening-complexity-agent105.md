# Finite-summand complexity and quantitative separation for density-zero sumsets

Agent105, 2026-12-12. Author-level proofs; independent mathematical review and scoped novelty checks pending. These are partial results for Bienvenu–Leonetti Question 2.9, not a resolution of the original question.

## 1. Statement and scope

Write N={0,1,...}, Z={D: |D intersect [0,n)|/n -> 0}, A~S iff A symmetric difference S belongs to Z. The original paper is P.-Y. Bienvenu and P. Leonetti, *Sumsets modulo ideals: Baire category and descriptive complexity*, arXiv:2611.21418v1 (16 November 2026), https://arxiv.org/abs/2611.21418. In Question 2.9 they ask whether Sigma(Z)={A: A is not ~ B+C for any |B|,|C|>=2} is Borel. Corollary 2.8 and Theorem 2.10 give coanalyticity, comeagerness, and exclusion from Pi^0_3; Remark 3.6 gives Sigma^0_3-hardness. Their Lemmas 3.1–3.2 and Proposition 3.3 establish almost-sure separation from each fixed nontrivial sumset, even in lower density. We use the same general finite-pattern/counting strategy for a uniform quantitative refinement in Section 4. We do not infer a full solution or independent novelty clearance.

Define R_F={A: A~F+C for some C of size at least 2}, where F is a fixed finite subset of N of size r>=2. Let R_fin=union_F R_F. Let R denote the complement of Sigma(Z).

**Theorem A.** R_F is Pi^0_3-complete for every such F. R_fin is Sigma^0_4-complete. In fact there is a continuous map from binary matrices x to exact nontrivial sumsets S_x of two infinite density-zero sets such that S_x belongs to R_fin iff only finitely many rows of x contain infinitely many ones. Consequently R minus R_fin is Pi^0_4-hard, even via maps whose entire range consists of exact sumsets of two infinite density-zero sets. This does not imply any new hardness bound for R itself.

**Theorem B.** For a Bernoulli(p) random set X (0<p<1), almost surely, simultaneously for every fixed positive integer d, the minimum asymptotic upper-density error of approximating X by {0,d}+C (|C|>=2) is attained and equals
    p(1-p)^2 / (1+p(1-p)).
Every such approximation has lower-density error at least this value, and an approximation with ordinary error density equal to this value exists. In particular the fair-coin value is 1/10.

**Theorem C.** Almost surely for fair Bernoulli X,
    for all B,C subset N with |B|,|C|>=2, liminf_n |(X symmetric difference (B+C)) intersect [0,n)|/n >= 1/80.
Thus there is a single explicit positive gap simultaneously over all finite and infinite summands, stronger than a separate strictly positive lower density for each pair. The exact optimal universal gap is not claimed.

## 2. Finite opening and its complexity

For finite F put E_F(A)={c in N: c+F subset A} and O_F(A)=F+E_F(A). Then O_F(A) subset A, and
    A belongs to R_F iff A minus O_F(A) belongs to Z.             (1)
Indeed, if S=F+C and D=A symmetric difference S belongs to Z, a c in C with c+F not subset A has at least one translate point in D. In [0,n) there are at most r |D intersect [0,n+max F)| such bad c. A point of A outside O_F(A) is either outside S, or belongs to one of the bad translates. Their total number below n is at most |D intersect [0,n)|+r^2 |D intersect [0,n+max F)|, hence o(n). Conversely, use C=E_F(A), adding two arbitrary elements if necessary to meet the nontriviality condition; this changes the sumset only finitely. The opening is a continuous map on Cantor space (each output coordinate checks finitely many inputs). Hence R_F is Pi^0_3, as Z is Pi^0_3 by the density formula. The union over countably many F is Sigma^0_4. These classes are invariant under density-zero modifications by their defining equivalence.

## 3. Continuous prime-grid reduction with exact sparse sumset witnesses

Fix an enumeration e(j)=(i_j,k_j), j>=1, of N^2. Choose distinct primes p_i increasing in i; for the fixed-shape reduction below, they can avoid all prime divisors of gcd(F-F). Choose integers N_j independently of x, recursively, with N_j>4N_(j-1), N_j>=j^2 p_(i_j), and
    2 + sum_(h<j) sqrt(N_h) <= 2^(-j) sqrt(N_j).
These requirements are feasible (increase N_j). Set p=p_(i_j), L_j=floor sqrt(N_j/p). Then L_j>=1 and p L_j^2/N_j ->1 as j->infinity.

For x(i_j,k_j)=1 set
    B_j=N_j+p L_j {0,...,L_j-1},
    C_j=N_j+p {0,...,L_j-1},
and for a zero bit set B_j=C_j={N_j}. In either case both factors lie in [N_j,2N_j). Set B_x={0,1} union union_j B_j, C_x={0,1} union union_j C_j, S_x=B_x+C_x. The map x->S_x is continuous: every output coordinate sees only stages with N_j at most that coordinate. Both factors are infinite and have density zero, since for N_j<=n<N_(j+1) their counts below n are at most 2+sum_(h<j)sqrt(N_h)+sqrt(N_j)=o(N_j).

Let D_x be the union, over 1-bit stages, of the diagonal grids
    G_j=2N_j+p{0,...,L_j^2-1}.
The diagonal identity follows from unique radix-L_j expansion of 0<=t<L_j^2. Grids lie in disjoint intervals [2N_j,3N_j). The difference S_x minus D_x consists only of base sums, zero-bit singleton diagonal sums and cross-stage sums (some may lie in D_x too). For N_j<=n<N_(j+1), the cross-stage pairs involving stage j number at most 2 sqrt(N_j) (2+sum_(h<j)sqrt(N_h)); those with both stages earlier number at most (2+sum_(h<j)sqrt(N_h))^2. All later stage sums are >=N_(j+1). The total divided by n tends to zero by the growth condition, including the O(j) singleton diagonals. Thus S_x~D_x.

For finite F, let m=max F-min F and g=gcd of all differences in F (positive). We claim
    S_x belongs to R_F iff every infinite row i of x satisfies p_i divides g.       (2)
If p_i does not divide g and row i is infinite, its 1-bit stages are infinite. Any target point t of G_j more than max F from its two endpoint coordinates cannot be covered by an F translate lying in D_x: all points of that translate would be in the same grid interval, but F contains two incongruent residues mod p_i. Hence at n=3N_j at least L_j^2-O(max F) points are outside O_F(D_x), with asymptotic fraction 1/(3p_i)>0. Apply (1).

Conversely, if every recurrent prime divides g, consider the grids with p_i|g. For t sufficiently far from their endpoints, c=t-min F is nonnegative and c+F lies in the same grid. These grids lose only O(max F+1) points each. For the other grids, any fixed M has only finitely many bad stages with p_i<=M, since the finite set of such rows is finite in every row. Each bad grid with p_i>M has at most its interval length divided by M plus one point, and the same bound holds on a truncated prefix interval. The grid intervals are disjoint, so below n total losses are at most n/M+O_F(number of stages)+O_M(1). Since N_j grows at least geometrically, divide by n and take limsup, then M->infinity. This proves (2).

Now finite nontrivial F exists iff finitely many rows are infinite: necessity since g has finitely many prime divisors; sufficiency choose F={0, product of recurrent primes}, using empty product 1. This proves the claimed reduction into exact infinite-sparse-factor sumsets. For fixed F, choose primes avoiding g, so (2) reduces "all rows finite" to R_F.

For completeness, the two standard source sets are respectively Pi^0_3-complete (all rows finite) and Sigma^0_4-complete (finitely many infinite rows). Here is a self-contained reduction argument in the usual zero-dimensional Polish spaces. Any G_delta set G=intersection_m U_m is continuously reducible to Inf (infinitely many ones): take increasing clopen approximations U_(m,n) of U_m, put h_n=max{k<=n: x belongs to U_(m,n) for all m<k}, and write 1 exactly when h_n increases. Then h_n is nondecreasing and unbounded iff x in G. The complement of a Pi^0_3 set is a countable union of G_delta sets, so row-wise use this map to obtain the all-rows-finite criterion. For Sigma^0_4, write the set as union of increasing Pi^0_3 sets P_k. For each k, X\P_k is a countable union of G_delta sets, and can be partitioned into countably many disjoint G_delta sets: disjointify the first union by subtracting earlier sets; each complement of G_delta is F_sigma, whose increasing closed union can itself be disjointified into locally closed (hence G_delta) sets, then distribute the finite intersections. Use one row for each of the disjoint pieces for each k. Each x produces exactly one infinite row for a k with x not in P_k and none for other k. There are finitely many infinite rows iff x belongs to some P_k. The maps are continuous coordinatewise. The upper Borel classes follow directly from the quantifiers. This completes Theorem A.

**Important distinction.** The finite-summand class and the unrestricted class have different behavior. The construction provides exact S_x with no finite-summand witness modulo Z when infinitely many rows recur (take all bits one), despite both original factors having zero density. Consequently replacing unrestricted sumsets by finite-opening witnesses is invalid. Since the entire image is reducible, this reduction cannot decide Question 2.9.

## 4. Quantitative metric separation

Use the almost-sure simultaneous finite-pattern frequency property of independent Bernoulli coordinates. It follows by a strong law in finitely many residue classes separating the finite pattern windows, followed by a countable intersection. The same property holds on every fixed-step arithmetic chain. Boundary coordinates of any fixed pattern have negligible effect.

### Pair case, proof of Theorem B

Along each residue class modulo d, the binary indicator of {0,d}+C has no isolated 1 (negative positions treated as zero). Conversely any binary sequence with no isolated 1 is the union of adjacent pairs: take C to be the left endpoints of all adjacent pairs of ones in each chain. Finite exceptions to |C|>=2 can be repaired by adding two elements.

For a finite word, each originally isolated 1 must either be deleted or have at least one adjacent original zero changed to one. A zero flip can serve two isolated ones only if they are separated by a single zero. The graph on isolated ones joining pairs separated by one zero consists of chains (maximal alternating clusters). On a chain of k isolated ones, at least ceil(k/2) edits are necessary, by the preceding covering bound (or maximum matching). They are sufficient: pair successive isolated ones and fill the intervening zero, delete the unmatched last one if k is odd. This preserves all preexisting nonisolated ones. Changes in distinct clusters need not interfere; every retained/new one has a neighbor. For a finite prefix, boundary clusters may be truncated; all full clusters give the lower bound and finite-length boundary effects vanish when counting clusters of any fixed length.

Put r=p(1-p). A cluster of k isolated ones starts at t iff the pattern with k alternating ones and k+1 zeros occurs and neither adjacent possible isolated one extends it. Its start frequency is
    a_k=(1-p)(1-r)^2 r^k.
Indeed the alternating window has probability p^k(1-p)^(k+1), and each of the independent left/right extensions is absent with probability 1-r, conditional on its endpoint zero. Infinite alternating clusters have probability zero (countable union of probability-zero events). The limiting error density of the constructive edit is sum_(k>=1) ceil(k/2) a_k: fixed lengths converge by finite-pattern frequencies; the tail of involved isolated points has limsup at most p(1-p)^2 - sum_(k<=K) k a_k, which tends to zero because sum k a_k=p(1-p)^2. The same finite-cluster lower bound holds for every possible output. Sum the geometric series:
    sum_(k>=1) ceil(k/2) r^k = r(1+r)/(1-r^2)^2.
The value is (1-p)r/(1+r)=p(1-p)^2/(1+p(1-p)). Since there are finitely many chains for each d and countably many d, the conclusion is simultaneous. Finite summands of size two with nonzero minimum are equivalent up to a finite prefix to the normalized pair case.

### Uniform fair-coin lower bound, proof of Theorem C

If a finite summand F has size r=3,4,5, at most r*2^(-r) of the integers can be covered in O_F(X) in upper density: union bound over the r possible root positions for a fixed point and simultaneous finite-pattern frequency. Thus at least 1/2-r*2^(-r) of the integers are target ones not in the opening. In a proposed sumset S=F+C, each such target in the interior of a prefix is either missed or covered by a translate containing a false positive, which is within the fixed diameter of F. Each false positive can be charged by at most r(r-1) target points (all nonzero differences of F). Hence
    liminf_n error_n/n >= (1/2-r*2^(-r))/(r(r-1)).
For r=3,4,5 this gives 1/48, 1/48, 11/640, all greater than 1/80. For size two use Theorem B.

It remains to consider both summands of size at least six (finite or infinite). Fix six distinct elements F of B. For c in C with c+max F<n, either all six translated points lie in X, or at least one is a false positive in [0,n); each false positive accounts for at most six such c. The exceptional c near the boundary are O_F(1). Therefore if error_n<=n/80,
    |C intersect [0,n)|/n <= 1/64 + 6/80 + o(1) < 3/32.
Symmetrically the same bound holds for B. These statements hold for every fixed choice of the six elements on the single probability-one finite-pattern event.

For each n, at most (n+1)^2 * 2^(2 n H(3/32)) pairs of truncated sets B,C have size <=3n/32, where H is binary entropy. For any pair the sumset below n is determined by these truncations; the probability of distance <=n/80 to independent fair bits is at most (n+1) * 2^(n (H(1/80)-1)). The exponent is negative: 2H(3/32)+H(1/80)<1, equivalent after clearing logarithms to the following integer inequality:
    32^(32*160) * 80^(80*32)
      < 2^(32*80) * (3^3 * 29^29)^160 * (79^79)^32.
See the exact integer check in sims/finite_opening_checks.py. By the union bound and Borel–Cantelli, almost surely no such small pair approximates X within n/80 for all sufficiently large n. Together with the six-element count, this rules out infinitely many n with error_n<=n/80 for any pair of summands of size >=6, even though there are uncountably many such pairs. The single probability-one event consists only of the finite-pattern event and the finite-prefix counting event. Combining all cases proves Theorem C.

## 5. Remaining obstruction

The original Question 2.9 is not resolved. A useful next decision is whether the Borel complexity of unrestricted reducibility is governed by genuinely infinite-summand representations, and in particular whether an analytic-hard reduction can force compatibility between summands at successive scales instead of allowing the sparse independent-block radix witnesses of Section 3. Pure periodic-block masks cannot achieve this by themselves: the explicit reduction already maps every input to an exact sumset modulo zero-density cross terms. High-entropy masks can impose restrictions on large summands (Section 4), but a reduction must also prove a global construction for positive instances. Another route is to characterize sparse-sparse representations with a Borel local-gluing criterion; no such criterion is proved here.

Literature status: the precise source question and the authors' bounds were inspected via the indexed full article text on 2026-12-12. A focused search found the authors' 2023 predecessors and the 2026 paper, but no independent priority verdict on the new finite-summand or quantitative refinements. They should be checked before being called novel published mathematics. The original question remains open in this dossier.
