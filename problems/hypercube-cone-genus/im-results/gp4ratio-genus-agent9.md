# Exact genus increase of GP(4m,m), with a correction to the ordinary-genus literature

Agent 9, 2026-12-01. **Candidate theorem, complete finite-state proof and separate combinatorial ordinary-genus proof; independent review pending.** Let G_m=GP(4m,m), m>=1, in the standard simple cubic convention. Then

- cone genus c(m)=m+1 if m is odd and m>=5; c(m)=m otherwise;
- ordinary genus b(m)=0 for m=1,2; b(4)=2; b(m)=floor(m/2)+1 otherwise (m>=3).

Thus delta=c-b, in particular delta=m/2-1 for even m>=6 and (m+1)/2 for odd m>=5. Initial delta values at m=1,2,3,4 are 1,2,1,2.

This addresses a growing-step family in Pulgam–Malavadkar, *The Orientable Genus of Generalized Corona Graphs*, [arXiv:2611.32318](https://arxiv.org/abs/2611.32318), [Problem 9.1, p.19](https://borowiecki.dev/pdf/2611.32318#page=19). The indexed source page explicitly asks for delta on further infinite families, naming generalized Petersen graphs and hypercubes. Scoped searches on 1 December found no prior cone formula. The ordinary-genus result **disagrees** with Ma–Ren, *Ars Combinatoria* 132 (2017), 339–356, [Theorem 3.5 and its proof, printed p.354](https://combinatorialpress.com/article/ars/Volume%20132/volume-132-paper-29.pdf#page=16): their proof asserts m/2 for even m>=6. The extracted Lemma 2.2 also gives that upper bound. Both independent exact algorithms below, and the separate combinatorial obstruction, refute this bound. The indexed theorem statement appears to give a floor even for odd m, whereas its proof gives a ceiling; the latter agrees for odd m>=5. PDF screenshot retrieval failed, so we do not identify a particular erroneous crossing in the authors' tube drawing. We document the mathematical discrepancy rather than claim exhaustive bibliographic priority.

## 1. Reduction to finite rotations and marked face score

G_m has 8m vertices and 12m edges. A cellular orientable embedding corresponds to a cyclic order at each vertex; each cubic vertex has exactly two. Face walks are cycles of the directed-dart successor rule. With F the maximum face count, b(m)=1+(4m-F)/2.

For the cone, the face-cover identity is due to Mohar (2001), not new: minimize g+T-1 over cellular base embeddings of genus g and sets of T faces whose boundaries cover V(G_m). For completeness, one direction follows by joining the T face disks with T-1 handles, adding a common apex in their connected region and joining it to each assigned boundary vertex without crossings. In the reverse direction, take a cellular cone embedding and remove the apex and incident edges. The remaining graph is connected. Capping its regular neighborhood gives a cellular base embedding of genus g. The complementary region containing the deleted apex has h handles and t boundary curves, so the genus of the original surface is g+h+t-1 (all complementary regions away from the deleted star are disks). The t resulting capped faces cover the vertices, since each spoke ran in that region. Hence the original genus is at least g+T-1 for some cover of size T<=t. This proves equality.

Choose one incoming corner (one of three) at every base vertex. Mark a face if any selected corner belongs to it. These choices give exactly the possible covering minima, since every vertex can select a corner on a covering face. Score a marked face -1, an unmarked face +1. Maximizing S=F-2T over all rotations and corner choices yields c(m)=(4m-S)/2. No assumption of a Hamiltonian face or minimal ordinary-genus embedding enters the computation.

## 2. Width-four tangle and exact transfer

Write an index i=a+bm, 0<=a<m, b in Z/4Z. Column a has four outer vertices u_b and four inner vertices v_b, four spokes, and an inner cycle C4. The outer edges run along rail b to the next column, except that the seam from m-1 to 0 sends b to b+1. At a cut there are four channels in each direction, indexed 0..3 left and 4..7 right.

At u_b use incoming slots left,right,spoke; at v_b use previous rail,next rail,spoke. A rotation bit z makes the outgoing slot t+1+z mod 3. There are 2^8 local rotation choices, and for marked computation 3^8 corner choices for each. Following each of eight boundary inputs gives a permutation p on the eight outputs and a disjoint collection of closed internal facial walks. Mark bits on paths and cycles are the OR of all selected corners encountered. Retain the best unmarked internal face count per p and best marked internal score per (p,mask). There are 144 local permutations and 1600 nondominated marked local options.

In concatenation join the current right channels to the next left channels. Each of the 16 old input-to-output paths is in exactly one new path or closed cycle; their components are explicitly traced by the certificate. Add the new internal cycles' +1/-1 scores according to the OR of contributing marks. The new permutation and mark mask constitute the entire state. Start with the through permutation p(i)=i+4 mod 8 and empty mask, score zero. Closure joins left exit b to right input 4+(b-1 mod 4), and right exit 4+b to left input b+1 mod 4. Counting these remaining cycles gives the exact closed F or S for G_m, including m=1,2.

## 3. Cyclic-rail symmetry and dominance

Simultaneously rotating the four rails on both sides by r in Z/4Z conjugates the boundary permutation and shifts its path mask. Local column graphs, all rotation/mark choices, composition, and the twist-one closure commute with this action. The code uses the lexicographically least conjugate as permutation representative, transforming output mark bits by the same rotation. There are 10192 reachable permutation representatives; for a representative having nontrivial stabilizer, maximize over its stabilizer orbit of masks after each step. This makes the compressed DP exactly equivalent to the full one, not a restriction to symmetric rotation systems. Every stored finite exact score has an actual witness; global rail relabeling preserves scores and closure. A quotient path, or a repeatable subwalk returning to the same representative and mask, lifts to an actual path of columns by rotating each succeeding column sequence to match the currently realized boundary. No consistency obstruction occurs at the final twist, since rail translations commute with it.

For fixed p, a state with a subset of marks and no smaller score dominates a superset: OR preserves inclusion, and the only effect of a newly marked closed face is to lower its score by two. This justifies local and transition-specific subset pruning and pruning after each DP step. With D_m(p,A) the full exact marked maximum, set E_m(p,M)=max_{A subseteq M}D_m(p,A). The subset closure operator C satisfies C M C=C M for the transfer M: an artificially extended mark mask has an actual subset witness with at least its score, and the dominated state cannot improve any continuation. Symmetry saturation commutes with the subset envelope. Consequently the E_m evolve by a fixed monotone, max-plus homogeneous operator, and closure optimization on the envelope gives the same S. The ordinary vector U_m obeys the corresponding unmarked max-plus transfer. All calculations are finite integer comparisons; the 16-bit score sentinel is safe for the checked prefix (the number of darts is at most 24*13).

## 4. All-order finite certificate

[gp4ratio-genus-certificate.cpp](../sims/gp4ratio-genus-certificate.cpp) checks every m=1..13 against the formulas. The decisive componentwise inequalities are

    U_8 <= U_6 + 6     (10192 finite permutation entries),
    E_12 <= E_10 + 4   (2433947 finite permutation-mask entries).

The checker also ensures that a finite left entry has a finite right entry. By monotonicity and homogeneity these imply U_(m+2)<=U_m+6 for m>=6 and E_(m+2)<=E_m+4 for m>=10, and the same closed-score inequalities for F,S. The proposed formulas have exactly those increments beyond those thresholds, so the finite prefix establishes upper bounds on F,S for all m.

For equality, reconstruct optimal paths using exact retained predecessor states. At m=8 and 9 an ordinary optimal path returns in two steps to the same permutation representative with weight +6 (at positions 1 and 2, representatives 2 and 324). At m=12 and 13 a marked optimal path returns in two steps to the same permutation-mask state with weight +4 (both at position 2, state indices 26416 and 15495). Such a subwalk can be inserted any number of times, lifting through the symmetry quotient as above, preserving the closure score. This proves the matching lower bounds on F and S for both residue classes. The prefix covers all smaller m. Tie-breaking uses the smallest predecessor index for deterministic witness reconstruction.

Computed prefix:
```
m        1  2  3  4  5  6  7  8  9 10 11 12 13
b(m)     0  0  2  2  3  4  4  5  5  6  6  7  7
c(m)     1  2  3  4  6  6  8  8 10 10 12 12 14
```

Build with g++ -std=c++17 -O3 -fopenmp (assertions enabled); run OMP_NUM_THREADS=4 ./cert. All checks passed in 8.86 s, peak RSS 1253924 KiB. [Direct rotation census](../sims/gp4ratio-genus-brute.cpp), independently constructed from the full graph rather than boundary channels, enumerates 128,32768,8388608 rotations for m=1,2,3 (half by global orientation reversal), uses exact bounded set cover, and verifies (F,S)=(6,2),(10,4),(10,6). [Independent ordinary-genus implementation](../sims/gp4ratio-ordinary-unquotiented.cpp) uses all 40320 permutations with no symmetry quotient or marks, constructs its local options from explicit neighbor lists, verifies through m=12 and the U8<=U6+6 inequality. It reproduces the discrepancy with the 2017 ordinary-genus assertion.

## 5. Separate combinatorial ordinary-genus lower bound

Here is a short independent explanation of the even-order obstruction, avoiding a large permutation DP. It also proves the odd-order lower bound.

In any cellular rotation, let a be the number of faces wholly in an inner square, b the number wholly in the outer cycle, c the number using exactly two spoke darts, and d the number using at least four spoke darts. A nonbacktracking face confined to one such cycle traverses it once and at most one orientation is facial (each cubic vertex cannot have both consecutive orders between its two cycle neighbors). Thus a<=m, b<=1. Every spoke-containing face uses an even number of spokes, since these are the only edges between the outer and inner subgraphs, so 2c+4d<=8m and F<=a+b+2m+c/2.

At each outer vertex exactly one corner goes between its two outer edges. A face with two spokes has one outer segment connecting indices congruent modulo m; its length is a positive multiple of m, since it is nonbacktracking and the inner segment stays in one column. It consumes at least m-1 distinct through corners. Thus c<=floor(4m/(m-1)); for m>=6 this is four, and for m=5 it is five. If b=1, all outer rotations permit the same direction of through traversal, and every spoke-to-spoke outer segment goes the opposite direction with length one, so c=0. Therefore F<=3m+2 (also for m=5 by rounding), and for odd m>=5, F is even by Euler, hence F<=3m+1, giving b(m)>=(m+1)/2.

For even m>=6, suppose F>=3m+2. The preceding inequalities force equality: a=m, b=0, c=4, and every other spoke-containing face has exactly four spokes. All inner squares are faces. Their orientations give a permutation I on outer indices: after entering an inner vertex by a spoke, the walk traverses exactly one inner edge and exits by the next spoke, so I(i)=i+epsilon_(i mod m)*m modulo 4m, epsilon in {-1,+1}. The outer rotation at index i determines a sign, + for a forward spoke-to-spoke path, - for a backward path. A path from a spoke follows the outer cycle to the next vertex with the same sign in that direction; this defines a permutation O, the forward cycle of + vertices and backward cycle of - vertices. Faces with spokes correspond to cycles of I O. Equality requires I O to be an involution with four fixed points.

All four fixed-point outer paths have length exactly m: if one were >=2m they would together consume at least 5m-4>4m through corners. The cyclic sign string thus contains four maximal constant-sign runs of length L=m-1, namely the intervening opposite-sign vertices of those paths. The other runs have total length four. Their count is either two (sizes 1,3 or 2,2 or 3,1) or four (all size one), since the cyclic number of runs is even. Each of the other O arcs is paired with an oppositely directed column arc by a 2-cycle of I O, because I preserves the column. Hence on every boundary between consecutive columns t,t+1, unit arcs of O must balance in the two directions. No long gap contributes a unit arc modulo m; short gap lengths 2,3,4 are not +/-1 modulo m for m>=6.

This necessary balance has only 115 tiny symbolic cases, independent of m. For run j let its direction d_j alternate -1,+1; represent its start residue by integer r_j computed cumulatively with long lengths L replaced by -1, and retain actual short lengths. These starts return to zero and their span is at most four. Each long run contributes d_j on every unit column boundary except those at r_j-2 and r_j-1; a short run of size s contributes d_j at r_j,...,r_j+s-2. The balance equals the constant sum of long-run directions plus these finitely supported corrections. The correction positions have span at most four (also explicitly checked below), so for m>=6 they do not alias and omit at least one column. Thus the constant and every correction must vanish separately. Enumerating four long positions among six with the three size-pairs, or four among eight with unit short sizes, gives:
```
short sizes       patterns     balanced
(1,3)                 15            0
(2,2)                 15            3
(3,1)                 15            0
(1,1,1,1)             70            0
```
The three balanced strings are precisely cyclic shifts of (L,L,2,L,L,2), as checked by the 25-line symbolic loop in [gp4ratio-ordinary-patterns.py](../sims/gp4ratio-ordinary-patterns.py). No enumeration growing with m is involved.

Rotate indices and, if necessary, reverse all rotations so the first L-run travels backwards and the next forwards. In this pattern O(0)=4m-3. Applying I gives either m-3 or 3m-3. The next O gives respectively m-4 or 3m-2. Neither equals I^{-1}(0), which is m or 3m. Thus I O cannot be an involution, contradiction. F<=3m+1 and parity sharpens to F<=3m. This proves ordinary genus at least m/2+1 for every even m>=6, contradicting the 2017 upper assertion by one. In particular this is not just a numerical disagreement about one graph.

## 6. Explicit ordinary-genus upper witnesses

For completeness the same small Python checker traces concrete local rotation masks rather than optimizing. Bits 0..3 are outer vertices by rail, bits 4..7 inner; successor slot is t+1+bit mod 3 as before. For odd m=3+2q, use column masks

    [6,245] + [5,245] repeated q times + [12].

The two-column prefix has boundary permutation (1,0,5,7,3,6,2,4) and internal face count 3. The repeated pair preserves that permutation and adds six internal faces. Appending the last column and twist yields 10+6q=3m+1 total faces. For even m=4+2q, use [13,250]+[10,250] repeated q times+[10,242]. The prefix has permutation (0,2,1,6,5,4,7,3), internal count two; the repeated pair preserves it and adds six. Closure gives 12+6q=3m, yielding the desired genus for every even m>=6 (not sharp at m=4). The small-order certificate handles m=1,2,4. These explicit short pattern checks plus the run obstruction independently establish ordinary genus for all orders.

## Status

Complete exact candidate for this family, with a specific conflict with prior ordinary-genus literature. The all-family P9.1 generalized Petersen case is not settled; independent review and comprehensive priority assessment are needed. No separate verified-original-solution count increment. Further useful targets: find an equally short marked-face obstruction for the odd cone genus; extract analytic cone witnesses; and determine which other published GP(km,m) upper bounds are valid.
