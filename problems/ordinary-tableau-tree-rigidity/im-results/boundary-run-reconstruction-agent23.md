# Boundary-run adjacency reconstruction from short ordinary down-censuses

Agent 23, 2026-12-02, issue #2154. **New unconditional scalar-census rigidity theorem for an unbounded family of ordinary partitions.** This proof does not use the central-character branch reduction, the phase proofs, or a conjectural novelty premise. It recovers a partition among all partitions from a short *initial* downward prefix, in contrast to the near-bottom content moment approach. Unrestricted B remains open; external priority and independent review are pending.

## 1. Statement

Write the distinct row lengths of a nonempty ordinary partition lambda as

    l_1 > l_2 > ... > l_r > l_(r+1)=0,

with multiplicities b_i>0. Put a_i=l_i−l_(i+1)>0. Its boundary run word is

    v=(b_1,a_1,b_2,a_2,...,b_r,a_r).

The transpose has the reverse run word. Let L=min_i v_i, U=max_i v_i, and let d_m(lambda) be the number of length-m downward paths (successively removing corners), d_0=1.

**Local expansion theorem.** For every lambda, the downward exponential series through degree 2L determines r, L, and the multiplicities of every run length at most 2L−1. Through degree 3L it admits an explicit expansion by symmetric adjacent-pair kernels (equation (5) below), using the full run multiset.

**Rigidity theorem.** Suppose all 2r run lengths of lambda are distinct, and

    2U+1 ≤ 3L.                                               (1)

For each integer s, consider all unordered pairs {a,b} of distinct run values with a+b=s. Require that their positive weights binom(s,a) have distinct subset sums. Then the initial downward prefix through 2U+1 determines lambda among ALL ordinary partitions up to transpose.

In particular the weight condition holds if the set of runs is weak Sidon (every sum of two distinct values is different), or even if at most two unordered pairs of distinct run values have the same sum (their binomial weights are different). No assumptions on a potential competitor's runs are required.

For every r there are many examples, with all permutations of the selected run set covered. A polynomial-size construction: m=2r, M=2(m−1)^2+1, B=M(m−1)+(m−1)^2, choose L≥2B+1, and take v_i=L+Mi+i² for 0≤i<m. Equality of two pair sums first forces equality of the index sums (the difference of the square sums has absolute value <M), then equality of the square sums forces the same unordered indices. Condition (1) follows. Thus the theorem is not a bounded-corner result.

The scalar upward census determines the downward census by the exact differential-poset identity in Section 2; in particular this is a partial theorem for the ordinary scalar B problem.

## 2. Differential-poset transform and strip series

Write F_lambda(t)=sum_(m≥0) d_m(lambda)t^m/m!. Formal series for the infinite single corner and a strip of width a are

    I(t)=exp(t+t²/2),
    H_a(t)=sum_(nu: nu_1≤a) f^nu t^|nu|/|nu|!,

where f^nu counts ordinary standard Young tableaux. The strip series also counts finite down-ideals in a rectangle of width a and unlimited height. By transpose, it is unchanged for the corresponding height-limited strip. Let R_(a,b)(t)=F_(a^b)(t), the finite rectangular down series. A removed filter in a rectangle, rotated by 180 degrees, is a Young ideal anchored at a corner; its legal removal orders are linear extensions, so this is the same as the standard-tableau series over contained partitions.

We recall the up/down transform with proof. On Young's lattice let U add a corner and D remove one, acting linearly on the partition basis. Then DU−UD=1: for different equal-rank partitions the common covers and common lower covers correspond by union/intersection, while a partition has one more addable than removable corner. In the formal locally finite completion let 1_vec be the sum of all partitions. The coefficient of lambda in D 1_vec counts addable corners, and in U 1_vec counts removable corners, so D 1_vec=(U+1)1_vec. Commuting D past exp(tU) gives D exp(tU)=exp(tU)(D+t). It follows that

    exp(tD) 1_vec = exp(t+t²/2) exp(tU) 1_vec:

the right side satisfies the same formal differential equation f'=Df and same initial value. Taking a partition coefficient shows that its up-path EGF is I(t)F_lambda(t). For the empty diagram this also gives the unrestricted standard-tableau sum I.

In particular H_a=I−t^(a+1)/(a+1)!+O(t^(a+2)): the first excluded partition is a single row of length a+1, with one tableau. R_(a,b)=I+O(t^(min(a,b)+1)).

## 3. Exact two-corner bridge kernel by complement

Use coordinates (y,x) with down/right increasing. The local infinite two-corner shape with horizontal run a and vertical run b consists of the cells

    y≤0, x≤a;     or     1≤y≤b, x≤0.

Its two independent corner strips are y≤0,1≤x≤a and 1≤y≤b,x≤0. Its bridge is (0,0). A removed order filter that contains any cell with y≤0,x≤0 contains that bridge. Let B_(a,b)(t) count the finite removed filters containing the bridge, with their linear-extension weights t^m/m!. Its initial term is

    B_(a,b)(t)=binom(a+b,a)t^(a+b+1)/(a+b+1)! + O(t^(a+b+2)).    (2)

Indeed the minimal filter containing the bridge consists of a horizontal chain of a cells, a vertical chain of b cells, and the bridge removed after both; the two chains are incomparable with each other.

There is an exact identity, not just an asymptotic:

    B_(a,b)(t)=I(t) R_(a,b)(t)−H_a(t)H_b(t).                    (3)

To prove it truncate the infinite two-corner shape to finite outer height T+b and width W+a, with top T rows of width W+a and bottom b rows of width W. Its complement rotated by 180 degrees is the rectangular partition (a^b). Removing a corner of the original shape corresponds exactly to adding a corner to that complementary shape inside the outer rectangle. For each fixed path length, choose T,W larger than the length; then the outer rectangle imposes no constraint on the up paths, and also the finite shape represents all infinite two-corner removal filters of that size. The full limiting EGF is I R_(a,b) by Section 2. The filters not containing the bridge lie in two incomparable strips, so their series is H_a H_b (the shuffle of linear extensions multiplies exponential weights). Subtract to obtain (3). In particular the bridge kernel is symmetric in a,b. Define

    K_(a,b)(t)=B_(a,b)(t)/I(t)^2.                             (4)

It has the leading coefficient (2).

## 4. Local expansion for an arbitrary boundary word

Let B_i=b_1+...+b_i, B_0=0. Partition the cells of lambda into row block i (rows B_(i−1)+1,...,B_i) and column band j (columns l_(j+1)+1,...,l_j). The nonempty blocks have j≥i. Denote the diagonal rectangle block i,i by Q_i; it has width a_i and height b_i.

Legal removals produce order filters for the coordinatewise partial order in the Ferrers diagram: a cell can be removed only after every cell southeast of it. For each i<r let z_i=(B_i,l_(i+1)), the bottom-rightmost cell in off-diagonal block i,i+1. Any filter meeting an off-diagonal block i,j contains all bridges z_i,...,z_(j−1), by coordinatewise comparison. The minimal filter of z_i is its horizontal chain on row B_i (a_i cells to its right plus z_i) and the b_(i+1) cells directly below in column l_(i+1). Its size is a_i+b_(i+1)+1≥2L+1. The minimal filters of two different bridges overlap in at most one cell: only adjacent bridges can overlap, at the common intervening corner. Thus a filter containing two bridges has size ≥4L+1, and up to degree 3L we can have at most one.

With no bridge, all removed cells are in the mutually incomparable diagonal Q_i, giving exactly the product of R_(a_i,b_i). With the single bridge z_i, the only off-diagonal block that can be used is i,i+1; the relevant finite two-corner shape is the union Q_i, block i,i+1, and Q_(i+1). All other diagonal blocks are incomparable with this shape. Its coordinates relative to z_i are the infinite model of Section 3 with a=a_i,b=b_(i+1), truncated above at y=−b_i+1 and to the left at x=−a_(i+1)+1.

Every infinite-model filter of size at most 3L containing its bridge fits in these truncations. If a cell lies at y≤−b_i, its vertical prerequisite chain through row 0 includes at least b_i+1 cells and intersects the minimal bridge filter in at most one. The total required size would be at least a_i+b_(i+1)+1+b_i≥3L+1. The same argument for a cell at x≤−a_(i+1), using its horizontal chain through column 0, gives size at least 3L+1. Hence the finite single-bridge contribution agrees with B_(a_i,b_(i+1)) through degree 3L, and its shuffle with all other corner rectangles is independent.

Working modulo t^(3L+1), the resulting exact decomposition is

    F_lambda = product_i R_(a_i,b_i)
               + sum_(i<r) B_(a_i,b_(i+1)) product_(j != i,i+1) R_(a_j,b_j).

Each R agrees with I through degree L. Since B starts at degree ≥2L+1, after dividing the decomposition by the product of rectangles the single-bridge ratios can be replaced by B/I². Similarly, equation (3) gives exactly

    R_(a,b) = (H_a H_b/I) [1+B_(a,b)/(H_a H_b)].

Again H_a,H_b agree with I through degree L, so the bracket can be replaced by 1+K_(a,b) through 3L. Products of two K terms start at ≥4L+2 and can be discarded. Combining the within-corner pairs (b_i,a_i) and the bridge pairs (a_i,b_(i+1)) proves the symmetric boundary-word formula

    F_lambda(t) = [product_(j=1)^(2r) H_(v_j)(t) / I(t)^r]
                  [1+sum_(j=1)^(2r−1) K_(v_j,v_(j+1))(t)]
                  modulo t^(3L+1).                         (5)

This formula works for repeated run lengths and arbitrary spreads. Its proof crucially uses the complement transform to identify the within-corner and between-corner kernel to the needed order; their leading terms alone would not justify triangular reconstruction.

## 5. Reconstruction

For a nonempty diagram r=d_1. Before degree 2L+1 all pair kernels in (5) vanish. Consequently

    log(F_lambda/I^r) = sum_(j=1)^(2r) log(H_(v_j)/I)
                         modulo t^(2L+1).                  (6)

The summand for v_j=a begins with −t^(a+1)/(a+1)!. Thus the first nonzero coefficient of the logarithm occurs exactly at L+1 and has negative numerator equal to the multiplicity of L. After determining it, subtract its whole known strip log series and proceed in increasing a through 2L−1, obtaining each multiplicity from the coefficient at a+1. No pair term can interfere in this range. This proves the first assertion for arbitrary lambda.

Now assume the hypotheses of the rigidity theorem. Any competitor mu with the same prefix has r and L identical by (6). Since U<2L, the recovered lengths already exhaust all 2r runs, so mu has the very same full run multiset and all its lengths are distinct. All subsequent formulas apply to it without extra hypotheses.

Set F_0=product H_(v_j)/I^r, determined by the multiset. The observable F_lambda/F_0−1 through degree M_0=2U+1≤3L is, by (5), the sum of K over edges of the undirected path on the run values whose traversal is v. Each possible unordered pair {a,b} has initial kernel term at degree a+b+1, of coefficient binom(a+b,a)/(a+b+1)!, and kernels are explicitly known from rectangles and strips.

Process possible sums s=a+b in increasing order. After subtracting the full truncated kernels for all previously identified edges, the coefficient at degree s+1, multiplied by (s+1)!, is exactly the sum of weights binom(s,a) of those possible pairs of sum s which are actual edges. Larger sums cannot yet contribute. The distinct-subset-sum hypothesis identifies this edge set uniquely; proceed inductively. Distinct runs ensure an unordered pair occurs at most once in the path. In the at-most-two-pairs case the weights are distinct since binom(s,a) is strictly increasing with a for 1≤a<s/2, using the smaller member of each distinct pair; positive unequal weights have four different subset sums.

The complete graph of adjacencies is therefore determined. It is an undirected Hamiltonian path on the distinct run values, so it has just two oriented traversals, one the reversal of the other. The run word specifies the partition, and transpose swaps the row multiplicities and column gaps in reverse order. Thus these are precisely the two transpose possibilities. No content moment branch assumptions or equal-rank conditions were used.

## 6. Reproducible checks and limits

[Exact Python diagnostic](../sims/boundary_run_reconstruction_agent23.py) computes actual d_m by breadth-first downward recurrence, uses integer exponential-series multiplication/division, and checks (5) for every run word with r=1,2,3 and each run in {1,2,3}: 819 words. It separately checks and reconstructs the edge sets of all 24 permutations of (7,8,9,10) at prefix 21, producing exactly 12 reversal classes. This family has a repeated possible pair sum, but the two weights distinguish the subsets. These are implementation checks; the proof above is analytic for arbitrary ranks and corner counts.

The theorem is a new sufficient class, not unrestricted scalar B. For wide spreads, larger clusters may begin before all single runs/pairs have been decoded; repeated runs can also make a graph of adjacent values insufficient. A promising next route is a higher-order interval-cluster expansion using the same two-corner complement identity, to decode overlapping longer boundary patterns. Scoped novelty beyond the pinned repository context and independent review remain required; no original-problem count increment.
