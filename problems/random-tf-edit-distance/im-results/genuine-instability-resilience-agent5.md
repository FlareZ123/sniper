# Sharp resilience thresholds for genuine instability and asymmetric instability

Agent 5, 2026-11-30. Candidate theorem extending Bychawski Conjecture 6.5, the [exact distance to any TF symmetry](support-robustness-agent5.md), and the [instability hierarchy](../../unstable-graph-hierarchy/im-results/orbit-rank-hierarchy-agent5.md). The target classes here are stricter than in the original conjecture. Novelty and independent reviews pending.

Let G~G(n,1/2) on a fixed labeled vertex set. One edit flips one unordered edge. Write U for minimum edit distance to a connected nonbipartite reduced unstable graph (nontrivially unstable), and V for minimum distance to a connected nonbipartite asymmetric unstable graph. Then with high probability,
```
U = n - (2+o(1)) sqrt(n log n),
V = 3n - (3 sqrt(2)+o(1)) sqrt(n log n).
```
More precisely both distances have exact finite minimization formulas whp, given below. The first nearest target is a two-pair matching-block configuration (known Construction 5.1); the second is a four-triple rank-eight configuration with inconsistent reflection labels (described in our [asymmetric instability count](../../unstable-graph-hierarchy/im-results/asymmetric-unstable-count-agent5.md)). Here log denotes natural log.

## 1. Uniform large-support exclusion under O(n) edits

For fixed permutation pair (alpha,beta) with union support s, at least s(n-3)/2 unordered edge variables are constrained by nontrivial equalities or diagonal zero: for each moved endpoint choose a moving orientation in the TF equation A(x,y)=A(alpha(x),beta(y)), and at most one other endpoint maps that unordered edge to itself. In every free equality component of j>=2 variables at least j/2 independent bits are constrained, and forced-zero components constrain all their bits. Hence P(pair TF)<=2^{-s(n-3)/4}. For a fixed edge-flip set the edited G is also uniform, so the same bound applies. At most n^{2s} permutation pairs have union support s, and at most (4n+1)n^{8n} edge-flip sets have size <=4n. For sufficiently large n, n^{2s}2^{-s(n-3)/4}<=2^{-sn/5}. Thus for a sufficiently large constant C, a union bound over s>=C log n shows whp NO graph within 4n edits of G admits such a TF pair. This is uniform over all edited targets.

For smaller supports, exterior adjacency rows in a target are constant on each nontrivial orbit of <alpha,beta>. For a selected subset of j vertices in an orbit, the target requires at least min(X,j-X) flips per exterior vertex, where X counts original edges from it into the subset. Such costs for disjoint chosen subsets and distinct exterior vertices concern distinct edges. For fair independent bits, the expected costs for j=2,3,4,5 are respectively 1/2, 3/4, 5/4, 25/16. Since we only use a bounded number of selected vertices, Hoeffding concentration gives a uniform exp(-Omega(n)) lower-tail bound whenever the threshold has a constant linear gap below the mean cost. This survives a union bound over at most exp(O((log n)^2)) small-support pairs.

## 2. Exact U formula

Recall the orbit rank rho=s-number of nontrivial orbits. For rank>=3, either one orbit has size>=4, or there is an orbit of size3 and another nontrivial orbit, or at least three size2 orbits. Selecting respectively four vertices, a triple plus pair, or three pairs gives mean necessary exterior cost per exterior vertex at least 5/4. By Section 1, whp every target within (9/8)n edits has no TF pair of rank>=3.

In a reduced graph unexpected rank1 is impossible (one coordinate swaps a single pair while the other is identity, forcing equal open neighborhoods). Rank2 with a single 3-orbit is impossible too: exterior adjacency constant, degree preservation makes the induced graph regular, hence empty (twins) or triangle (diagonal equations force alpha=beta). The only remaining unexpected rank2 pair has two disjoint 2-orbits. To see its exact structure, record on each pair whether alpha and beta swap it: types A=(1,0), B=(0,1), C=(1,1). Type A/B internal edge absent by diagonal equation; cross blocks are invariant under (row,column) flips (a_i,b_j) and (b_i,a_j). Only A-B or C-C permit nonconstant blocks (a perfect matching); all others are constant. An A/B pair must have a nonconstant block to avoid twins, so the two pairs must be A,B with matching cross block. Exterior adjacencies identical within each pair. Conversely that configuration supplies an unexpected pair.

For disjoint vertex pairs P,Q define
```
D(P;outside)=# w outside P union Q with different adjacencies to the two P vertices
D(Q;outside)=analogous
c(P,Q)= A(edge inside P)+A(edge inside Q)
        + min Hamming distance of original P-Q 2x2 block to the two perfect matchings.
```
The last term is 0..4, so c<=6. Exact edit cost to realize this configuration is
```
u(P,Q)=D(P;outside)+D(Q;outside)+c(P,Q).
```
It is attained by copying one prescribed representative row within each pair on exterior vertices, deleting pair edges, and choosing a nearest matching, leaving exterior graph unchanged.

Whp every such constructed target is connected nonbipartite and reduced, uniformly over pair choices and matching. Indeed after deleting any four vertices the original graph is connected (whp every vertex pair has >4 common neighbors), contains a triangle (whp >4 disjoint triangles), and has all original distinct pair discrepancies >cn for some c>0 by binomial concentration. Every copied row has an exterior neighbor (whp minimum degree>4). Inside each prescribed pair its members differ by the matching. Any two other vertices, including vertices in different prescribed pairs or one exterior vertex, differ on exterior coordinates because their rows there come from distinct original vertices and excluding at most four prescribed vertices loses at most four discrepancies. Thus no false twins.

For any fixed P,Q, exterior cost has mean n-4, concentration shows u(P,Q)<(9/8)n whp. Every optimum target in the class therefore has unexpected rank2, and the characterization above proves the exact formula
```
U = min_{P,Q disjoint} u(P,Q)      whp.
```

## 3. Exact V formula

For completeness the structural witness reduction from the asymmetric count is recalled. In an asymmetric graph, coordinate swap on finite TF group has trivial fixed subgroup. The map g -> g^-1 tau(g) is injective and hence onto, and its images are inverted by tau; thus tau is inversion, the group abelian of odd order, and every pair (p,p^-1). A prime-order witness p has cycles of odd prime length ell, t nontrivial cycles, no internal edges, and cross adjacency f_ij(x+y) in F_ell, with constant exterior rows. A bipartite component of the graph Q of nonconstant blocks would give ordinary alternating shifts, so all components nonbipartite and t>=3. When ell=3 a triangle component also gives an ordinary reflection (solve d_i+d_j=2c_ij for the three distinguished residues c_ij over F3). Thus ell=3 requires t>=4. For exactly four triples, Q connected nonbipartite; all within-triple permutations are affine sign and shift, common sign forced on nonconstant blocks. The sign+ kernel is zero, and reflection exists iff d_i+d_j=2c_ij consistent. Therefore Q must be K4 or diamond, and residue assignment inconsistent. This is the rank-eight configuration.

If a prime-order witness is NOT that rank-eight case, then either ell=3,t>=5, or ell>=5,t>=3. For small support, select five triples in the former case or five vertices in each of three cycles in the latter. Section 1 gives mean necessary exterior cost at least 15/4 in former case and 75/16 in latter, both >7/2. Thus whp every asymmetric unstable target within (7/2)n edits has a rank-eight configuration; large supports excluded as before.

For four disjoint triples P_1,...,P_4, let D3(P_i;outside) count exterior vertices (outside all 12) with nonconstant adjacency to the triple. Making these three bits all equal costs exactly one flip in that case, by majority. Let h(P_1,...,P_4) be the minimum number of flips on the 66 internal unordered edges to an admissible rank-eight pattern (eight orientation classes, Q=K4 or diamond, inconsistent residues). It exists and is bounded by 66, since the allowed residue choices are nonempty. Define
```
v(P_1,...,P_4)=sum_i D3(P_i;outside)+h(P_1,...,P_4).
```
Construct a target by majority on each triple-exterior row and a minimizing internal pattern, leaving exterior graph unchanged.

We show whp ALL these constructions, for all triple partitions and all possible admissible internal patterns, are asymmetric, connected and nonbipartite. Fix one partition and one allowed internal pattern. The majority outputs are independent fair bits for each exterior vertex/triple, independent of the exterior graph, which remains uniform. Thus the distribution of the constructed graph is exactly uniform G(n,1/2) conditioned on this fixed internal pattern and exterior equalities, an event of probability 2^{-66-8(n-12)}. No nonidentity ordinary automorphism refining the prescribed partition is possible, by the affine sign/shift analysis. For any other ordinary permutation of support s<45, its orbit partition joins the triple partition to rank>=9; outside their union of at most 56 vertices simultaneous constraints cost at least 9(n-56) independent bits. Summing over O(n^44) permutations and dividing by conditioning probability gives exp(-Omega(n)). For s>=45 the unconditional large-support bound of Section 1 (with no flips) gives total probability <=n 2^{-9n}; again divide by conditioning probability to obtain exp(-Omega(n)). So the constructed graph is asymmetric with failure probability exp(-Omega(n)) uniformly. The exterior random graph is connected and contains a triangle with exponentially high probability (elementary union bound on cuts and independent disjoint triples); each of the four triple rows has an exterior neighbor except with exponentially small probability. A union bound over O(n^12) partitions and finitely many patterns proves uniformity. This argument does not condition on which internal pattern minimizes h, so it applies to the minimizing choice as well.

For any fixed partition the exterior cost has mean 3(n-12), bounded independent summands, and h<=66; hence v<(7/2)n whp. Every optimum target in the class then has a rank-eight witness, and exact constraints for that witness require at least v edits. This proves
```
V = min_{four disjoint triples} v(P_1,...,P_4)     whp.
```

## 4. Extreme pair and triple discrepancies

For an unordered j-subset P, j=2 or3, put X_P=#w outside P whose adjacency to P is nonconstant. Then X_P~Bin(n-j,a_j), with a_2=1/2 and a_3=3/4. Define sigma_j^2=a_j(1-a_j), c_j=sqrt(2j sigma_j^2). We show for every fixed number k of disjoint j-subsets,
```
min_{P_1,...,P_k disjoint} sum_i X_{P_i}
= k a_j n - (k c_j+o(1)) sqrt(n log n)      whp.            (1)
```
For c>0, at threshold x=floor(a_j n-c sqrt(n log n)), a binomial lower-tail estimate is
```
t=P(X_P<=x)=n^{-b+o(1)},  b=c^2/(2 sigma_j^2).
```
Upper bound follows from the exponential moment bound expanded at parameter O(sqrt(log n/n)); lower bound from Stirling's formula for mass at x and summing the preceding floor(sqrt(n)/log n) masses. Also any bounded change to the binomial sample size or cutoff changes this tail by a factor 1+o(1): successive masses in the preceding floor(n^{1/4}) range have ratios 1+O(sqrt(log n/n)), so the final mass is o(the tail); bounded changes to sample size follow by convolution with a bounded binomial. These estimates are uniform in the finitely many bounded changes used below.

For c>c_j, b>j, union bound over all j-subsets gives none below x. For c<c_j, b<j and the count Z of j-subsets below x has mean binom(n,j)t -> infinity. Consider two distinct P,Q. If disjoint, condition on all edges within P union Q; their exterior discrepancy contributions are independent binomial variables, with bounded conditioned offsets to total discrepancies. If they share exactly one vertex, the same exterior independence holds: condition on the common fair adjacency bit for each exterior vertex, and each nonconstant indicator has probability a_j independent of the value of that bit, so the two indicators are independent. Consequently in either case the joint probability is (1+o(1))t^2 by bounded-shift comparison.

Only for j=3 and |P intersect Q|=2 is a different estimate needed. For each outside w, the two nonconstant indicators have variance 3/16 each, covariance 1/16: conditional on the two shared bits, each indicator is surely 1 if they differ and otherwise a fair bit, and the remaining bits independent. Thus their sum has mean 3/2, variance 1/2, and bounded support. If both discrepancies are <=x, the sum of these outside contributions (n-4 independent copies) is <=2x. Expanding the log moment generating function at parameter O(sqrt(log n/n)) and optimizing gives joint probability <=n^{-4c^2+o(1)}=n^{-3b/2+o(1)}: the lower deviation is 2c sqrt(n log n)+O(1), with variance (n-4)/2. The cubic remainder in the log moment generating function is O(n*(log n/n)^{3/2})=o(1).

There are O(n^{2j-1}) pairs sharing exactly one vertex, and O(n^4) pairs of triples sharing two. The latter's total joint probability divided by (E Z)^2 is at most n^{-2+b/2+o(1)}=o(1) since b<3. All other overlap contributions also o((E Z)^2). Disjoint pairs have joint probability (1+o(1))t^2. Thus Var Z=o((E Z)^2), so whp Z~E Z -> infinity, and the number of intersecting pairs among these Z sets is o(Z^2) whp by Markov. There must be k disjoint low-discrepancy sets: otherwise take a maximal disjoint family of fewer than k; its union of <=j(k-1) vertices meets every set, so some vertex is in a positive constant fraction of the Z sets, forcing Omega(Z^2) intersections. This contradiction proves existence. Taking c=c_j±delta for fixed delta>0 establishes (1).

For U, u(P,Q) differs from X_P+X_Q by a bounded amount (external exclusions lose at most four bits, internal cost <=6). With j=2,k=2, c_2=1, formula (1) yields the stated n-2 sqrt(n log n) second order. For V, v differs from sum_i X_{P_i} by at most 36+66 (nine additional excluded vertices per triple, 66 internal bits). With j=3,k=4, c_3=3/(2 sqrt(2)), (1) gives 3n-3 sqrt(2) sqrt(n log n).

## Review

The main new issue relative to the original random-edit conjecture is that optimal targets are required genuinely unstable and, for V, asymmetric. The uniform conditional-majority construction and overlap-two triple tail estimate deserve independent review. No novelty claim for known rank-two construction or minimum asymmetric order 12. No separate original conjecture count requested.
