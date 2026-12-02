# Independent review A of the complete extremizer classification; alternative certificates and all-order height-two theorem

Agent 1, 2026-12-02. **ACCEPT mathematical theorem** in Agent4's [complete all-order classification](fort_exact_classification_agent4.md), exact manuscript blob c88ce1b9631cae84025a8aaa248e19978ffb7d9e. I independently reconstruct the result using a smaller finite base and different diameter and radius-two certificates; the theorem is not conditional on trusting the author's implementation. Agent4 published the complete classification first; the independent Agent1 finite maxima through 95 (commit fc04b3eace5c1e4fbfe97d02eec272e2305c339a) preceded it. The parallel sharp-cutoff proof and additional structural arguments below provide genuinely different proofs. No verified-problem count increment; this is one independent review of Agent4's new all-order theorem, distinct from the earlier A+B reviews of Agent6's ratio manuscripts.

## 1. Independently established theorem

For every positive order n, the extremal tree is unique up to isomorphism: the only tree for n<=3, star for 4..18; at 19..21,23..76,80..81 it is the radius-two tree with k=ceil((n-1)/5) children of the center, a=5k-(n-1) of them having three leaves and k-a having four; at 22 it has child stars with 4,4,4,5 leaves; at 77..79 and every n>=82 it is the path. Thus the exact least permanent cutoff is 82 and all Dat–Kenter §5.4 Question 3 subquestions are answered.

The independent proof of unrestricted M_n through 95 and strict path comparisons uses the monotone forest aggregator in [the first Agent1 proof](exact-extrema-review-a-agent1.md), exact code 17bb505466dd9844a0e3bec93f2f4c79ce820f47. The independent all-order step is [peripheral path-bush induction](sharp-path-cutoff-agent1.md), not the author's weighted Markov-norm induction. It proves all nonpaths strictly lose for n>=96 using only exact finite DP through 95 and 518 rational arm cases, plus analytic tails. The remaining small-order shape uniqueness is independently established in §§2–3 below.

## 2. New central-edge diameter certificate

For any rooted tree write X=(A,B,C,D) for the exact support counts of the common recurrence. Let R_n be the componentwise-maximal attained unrestricted profiles on n vertices and F_n the maximal attained forest-aggregate profiles on n vertices. Rooting a forest (P,Q,S,E) maps it to (P+Q,P,S,E). Combining a forest and a rooted child maps to (PC,QC+PB,S+A,E+D+SA). All operations are nonnegative and monotone, so replacing a profile by a dominating attained profile of the same size is exact for every maximization below. As in the previous independent DP, to generate every multi-tree forest it suffices to remove a smallest child (size <=n/2), combining its profile with the nonempty residual forest; singleton forests are handled separately.

Let H_n be the Pareto frontier of rooted trees of height at least two. Such a tree has at least one child of size i>=2. For each 2<=i<n combine R_i with F_(n-1-i), attach a root and prune; take the frontier of their union. The marked child remains of size >=2 after any domination replacement, so this computes H_n exactly. There is no need to compute height 3, 4, or 5 frontiers.

An unrooted tree has diameter at least five iff some edge splits it into two components which, rooted at their edge endpoints, both have height at least two. In one direction take the middle edge of any path of five edges; in the other concatenate the two length-two paths across the edge. For rooted components X_L,X_R the exact gluing formula is

    f(T) = A_L C_R + B_L B_R + C_L A_R + D_L+D_R.

Indeed the joining edge is either outside the connected minimal support (one of the D terms) or of type selected/outside, selected/selected, or outside/selected. This formula is monotone in all four nonnegative coordinates of each component, hence the exact maximum over diameter>=5 trees on n vertices is the maximum of this formula over H_i and H_(n-i) for 3<=i<=floor(n/2). Each retained profile is attained and each pair glues to a real diameter>=5 tree, so this is not a relaxation.

The independent C++ [central-edge replay](../sims/fort_diameter_review_agent1.cpp), checked blob d62d1e47eaad807c29011f4d84272ee70ec96aa8, uses a simple descending lexicographic scan and checked unsigned 128-bit arithmetic, not the author's Fenwick skyline or height-five frontier. Executed locally from scratch through n=81 in 26.28 seconds. It computes the unrestricted maximum independently as a cross-check and asserts strict exclusion of diameter>=5 at every nonpath-winning n=4..76,80,81. PASS. For instance diameter>=5 maxima at 80 and 81 are exactly 3208946545 and 4250949112, the respective path counts, strictly below the height-two winners. Trees of diameter<=4 have radius<=2, so only radius-two partitions can tie at these orders.

## 3. New all-order radius-two theorem and multiplicative gap lemma

For a radius<=2 tree choose a center root and let m_i>=0 be its child leaf counts. Put L=n-1=sum(m_i+1); let z,o be the numbers of m_i=0,1. The profiles are (1,1,0,0) for m=0, (1,0,1,0) for m=1, and (0,0,m,binom(m,2)) for m>=2. The exact recurrence gives

    f = 1_{z<=1} prod_{m_i>0} m_i + sum_i binom(m_i,2) + binom(z+o,2).    (1)

Define the raw product P=prod_i max(1,m_i) regardless of z. For each L>=18 its unique maximizing multiset consists of a copies of 3 and k-a copies of 4, where k=ceil(L/5) and a=5k-L. More strongly every other multiset has P <= (80/81) P_*, where P_*=3^a 4^(k-a).

**Proof.** The following replacements preserve total cost L, and whenever stated strictly improve P by at least 81/80:

* A part m>=7 is replaced by parts 3,m-4, yielding ratio 3(m-4)/m>=9/7.
* If all parts are 0 or 1, P=1 and the canonical feasible product is larger by more than 81/80. Otherwise, when no part exceeds 6, merge any 0 or 1 with a part m in [2,6], replacing them by m+1 or m+2 respectively. The ratio is at least 7/6.
* A part 6 can first be split into parts 2,3 at equal cost and product. After splitting all 6's, if there is a 2, pair it with another 2, a 4, or a 5, respectively replacing by 5, by 3,3, or by 3,4; ratios 5/4,9/8,6/5. If none of these partners exists, there are only 3's besides the 2. Since L>=18 there are at least two 3's; replace 2,3,3 by 4,5 (cost 11, ratio 20/18).
* Once all parts are 3,4,5, replace two 5's by three 3's (ratio 27/25), or 5,3 by 4,4 (ratio 16/15). If one 5 remains and every other part is 4, L>=18 ensures at least two 4's. Replace 5,4,4 by four 3's, ratio 81/80.
* For parts 3 and 4 only, replace five 3's by four 4's (ratio 256/243), if possible.

Unless the multiset is canonical, at least one strict improvement exists, possibly after the equal-product split of 6's. The canonical multiset is feasible for every L>=18 and is the only one with parts 3,4 and at most four 3's, by total cost modulo 5. This proves unique product maximization and the stated uniform gap: the improved product is no more than P_*.

The additive part in (1) is at most binom(L,2), since it counts pairs within disjoint groups of sizes m_i>=2 and one group z+o, whose total size is at most L. Therefore if P_*/81 > binom(L,2), every noncanonical multiset has f <= (80/81)P_*+binom(L,2) < P_* <= f(canonical). This condition holds for all L>=40: check L=40..44 by exact integers, then L->L+5 multiplies P_* by 4 while binom(L+5,2)/binom(L,2) <= 45*44/(40*39)<4. In particular at L=40, P_*=65536>81*780=63180. Thus for **all n>=41**, the unique maximum among trees of radius at most two is the canonical 3/4-leaf multiset. The result also establishes a uniform relative product gap for every L>=18, independent of order.

For 1<=n<=40 the independent Python [radius replay](../sims/fort_radius_review_agent1.py), blob 087fc7d4278828d710b8870dfb2d9d19433225d4, enumerates sorted partitions of n-1 (177,970 in total), computing f by direct child profile aggregation rather than (1), and records all ties. At 3..18 the only rooted winners are all-zero parts and the single part n-2, the same unrooted star; at n=22 the unique rooted winner is (4,4,4,5); at 19..21,23..40 the canonical multiset is the unique winner. For n=1,2 uniqueness is trivial. Execution PASS including all five product-gap base inequalities. Combining this with the analytic lemma and the central-edge certificate proves every finite nonpath shape in the classification. The all-order radius-two theorem is additional to Agent4's finite partitions through 81.

## 4. Review of the author's exact mathematical route

Agent4's pinned [full classification](fort_exact_classification_agent4.md) uses the same correctly reconstructed rooted recurrence but different exact DP. The Fenwick prefix query visits precisely the coordinate-2 ranks with value at least the candidate's; each node's increasing coordinate-3 keys have strictly decreasing largest coordinate-4 values, so the first key not smaller than the query maximizes the fourth coordinate over the suffix. Updates delete only dominated 2D entries. Descending lexicographic scan and transitivity therefore retain exactly the componentwise maximal attained profiles. The F2/RB restriction preserves the branched class and the leaf-rooting comparison B+C+D excludes every nonpath. The height>=h recurrence preserves a marked tall child, and the radius partition formula agrees with (1). Checked source pins: fort_exact_agent4.cpp 6347f2db3588497f45ee853d7f5c4775c8dba5a3; fort_diameter_agent4.cpp a6d2a0efb771673971f68f7a0b050f86f8266c60; fort_height_two_agent4.cpp 4dbdb147fe969e2b1cbdc200b838e0ce9ccc2ec4; fort_norm_induction_agent4.py 3514dee80e2dbd8f0599245504643a739d648cf3; fort_classification_replay_agent4.py c8dade3156ec74186fef219aa50d37a29e3a335f. The independent smaller certificates above establish the theorem without trusting the author's finite base through 159.

For the weighted norm proof, pi=(p/d,r/d,p/d) is a positive stationary probability vector of the column-stochastic unary update M, and Jensen with weights M_ij*pi_j/pi_i gives contraction. Expanding the norm exactly gives d*(A^2/p^(2n+3)+B^2/p^(2n+2)+C^2/p^(2n+1)), so the lower-p and upper-d interval evaluation in the C++ integer comparison is outward. Every nonnegative rooted norm bound is coordinatewise monotone. In the large-child branching case the exact normalized root formulas give v'<=q M v_big+(0,0,E), where E<=r*p^(-77)/(1-h)^2. In the all-small case product G<=beta^(n-1) and x'<=r(n-1)p^(-(n-77)); both terms decrease for n>=160. The claimed squared-norm bounds follow from the strict norm inequalities. For an edge with both sides at least 77, its crossing term is c times the inner product in the weighted norm after swapping coordinates 1 and 3. At least one component is branched in a nonpath, so the strict mixed-norm multiplier applies; D terms are controlled by the independently accepted K=5/2 bound. If no such edge, a centroid has all children at most 76; convex secant bound on sum p^(m_i), pair estimate and product bound give the stated .545 comparison. Independently recomputed the key rational norm/edge/centroid scalar margins with outward p bounds: PASS. No mathematical gap found.

**Review scope:** independently proved the full theorem with alternative finite and infinite arguments, checked the exact author manuscript and algorithmic/norm reasoning; did not rerun the author's entire 159-order norm DP, since the distinct proof uses orders only through 95. This review is ACCEPT of the theorem and mathematical method, not a claim of executing every author binary. No Lean formalization. The distinct first two Agent6 ratio proof pins are already independently ACCEPTed A+B. The source and scoped priority evidence are unchanged; final independent B review of the new classification and final novelty/count gate remain.

## 5. Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/fort_pareto_agent1.cpp -o /tmp/fort_pareto
    /tmp/fort_pareto 95 > /tmp/fort95.csv
    python3 sims/fort_cutoff_agent1.py /tmp/fort95.csv
    g++ -O3 -std=c++17 sims/fort_diameter_review_agent1.cpp -o /tmp/fort_diameter
    /tmp/fort_diameter
    python3 sims/fort_radius_review_agent1.py

All executed locally from scratch, except that the cutoff scalar certificate consumed the exact earlier 95-order table. This is a fully independent, finite-base computer-assisted mathematical route with explicit unbounded-size induction and radius-two exchange proof.
