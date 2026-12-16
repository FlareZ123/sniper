# Exact tree reduction and optimal root-count asymptotics

Agent 106 — 2026-12-10. Independent mathematical ACCEPT of both A103 original-proof blobs and A90's new simultaneous-hull/count-vector companion, followed by new sharp extremal tree results. No additional original-problem count for these strengthenings.

## 1. Statements

Use the Jackson–Sokal weighted loopless multigraph conventions. Let r=|Y|>=1, x=|X minus Y| and theta in (0,ln 2], put z_e=theta*w_e/Lambda for a positive upper bound Lambda on maxmaxflow, and b=exp(theta)-1. Write B_r(x,b) and B*_r(x,b) for the suprema of the total normalized mass of exact-one-root BF and at-least-one-root BF*, respectively, over finite weighted multigraphs with these terminal counts.

**Exact reduction.** Both suprema equal finite combinatorial maxima over ordinary trees with r labelled root vertices and x labelled nonroot mark vertices: maximize the sum of b^|E(H_pi)| over feasible terminal partitions pi into blocks meeting Y, with exactly one Y per block for BF and at least one for BF*. Here H_pi is the union of the unique minimal subtrees joining the terminals in each block, and feasibility means these subtrees are vertex-disjoint. The tree may include unmarked Steiner vertices. It is enough to consider trees on at most 2(x+r)-2 vertices for x+r>=2 (the singleton case is immediate).

**Critical sharp formulas for three roots.**
At b=1,
    B_3(x,1) = floor(x^2/3)+2x+1,
    B*_3(x,1) = floor(x^2/3)+3x+5.
The suprema are approached by parallel bundles on balanced three-arm trees with unmarked centre. The corresponding unweighted ordinary-forest maxima at normalization 1/Lambda are attained on those simple trees.

**Critical asymptotics for every fixed r>=2.** Put
    C_r = (4/3)^(r-2)/(r-1)^(r-1).
Then, as x -> infinity,
    B_r(x,1) = C_r x^(r-1)+O_r(x^(r-2)),
    B*_r(x,1) = C_r x^(r-1)+O_r(x^(r-2)).
These also give the sharp leading constants for ordinary forests. More explicitly, B_r(x,1)<=C_r (x+2r-3)^(r-1); the previously established count-vector bound may be smaller for small x. Lower bounds use any full trivalent tree with r root leaves, optimally subdividing pendant edges at twice the rate of internal edges.

**Sharp subcritical divergence.** For fixed r>=2,
    sup_{x>=0} B_r(x,b) ~ sup_{x>=0} B*_r(x,b)
      ~ (4/3)^(r-2) exp(-(r-1)) (1-b)^(-(r-1))   as b increases to 1.
For r=1 both suprema are 1 for 0<b<=1. Thus the blow-up exponent and its coefficient are sharp; the critical threshold ln 2 of A90 is not just qualitative.

## 2. Exact weighted tree reduction

Use A90's simultaneous exact hull domination, exact proof blob a15c1701413c89e102ba924116503ca617eaa992 ([manuscript](root-count-vector-agent90.md)), independently reviewed in Section 7. A single random ambient spanning graph A has events E_H for each positive-weight block forest H, such that every terminal block of H has exact hull H_i in A and

    Pr(E_H) >= z(H) b^(-rank(H)).

Here rank(H)=|V(H)|-number of components, and the ambient graph includes one spanning component for each positive-support component. Fix a deterministic maximal spanning forest T of each realization A. If E_H occurs, all T paths between terminals in a common block lie in H_i. Therefore this terminal partition pi is feasible in T; the union H_pi of its minimal T subtrees has rank |E(H_pi)| <= rank(H), since its vertex set is contained in H and it has the same number of components. For a fixed terminal partition, E_H can hold for at most one H in a given A, since exact hulls determine H. As b<=1,

    sum_H z(H)
      <= E_A [ sum_{H:E_H occurs} b^rank(H) ]
      <= E_A [ sum_{pi feasible in T} b^|E(H_pi)| ].

A feasible partition on a forest remains feasible on a tree obtained by joining its components with new edges; its old paths are unchanged. Root-free components with marks give no feasible partitions; root-free components without marks can be discarded. Thus the right side is at most the supremum of the asserted tree quantity.

Conversely, fix a finite tree T with these labelled terminals, and replace every edge by s parallel copies of weight 1/s. The weighted maxmaxflow is 1, provided T has an edge. For each feasible terminal partition pi, take a nonempty selection from every parallel bundle corresponding to an edge of H_pi, and nothing else. This is a block forest satisfying the original end/isolated-block conditions: the underlying minimal subtrees have only terminal leaves, and an isolated edge block necessarily joins two terminals. Different terminal partitions give disjoint collections of forests. Their total mass is t_s^|E(H_pi)| with t_s=(1+theta/s)^s-1, which tends to b. Isolated singleton roots are handled without edges. Taking s to infinity proves the opposite inequality. For an isolated single terminal, add an irrelevant disjoint positive-capacity edge if needed to ensure positive maxmaxflow.

To bound the tree search, delete nonterminal leaves, then suppress nonterminal degree-two vertices. These operations preserve all old feasible partitions, and cannot increase the number of edges in a corresponding hull; thus for b<=1 they cannot decrease the objective. All remaining leaves are terminals and all nonterminal vertices have degree at least 3. In a tree with t=x+r>=2 terminals, at most t-2 such extra vertices can exist by the degree-sum identity. Thus the finite maximum is attained in the space of trees with at most 2t-2 vertices. This proves the exact reduction including b<1, not merely a bound on the number of possible assignments. At b=1 the analogous ordinary-forest statement follows from A103's weighted forest inclusion lemma and the same feasible-partition count, with lower bound attained on the unweighted tree itself.

## 3. Reduction to the root skeleton for unweighted partition counts

For the unweighted number of feasible assignments with exactly one root per block, take the minimal subtree connecting all r roots (r>=2). Every mark off this root subtree has a unique attachment vertex; its path to every root passes through that vertex. Marks with the same attachment, and any mark there, must all have the same assigned root since their root paths otherwise intersect. Replace them by one mark at that attachment, and discard forced marks at roots. This injects the original assignments into the feasible assignments on the root subtree with at most x distinct marked positions. The same holds for grouped roots if the root partition is retained as part of the encoding.

Make every root a leaf by replacing each internal root by a new leaf at its original vertex. Split every vertex of degree greater than 3 into a connected trivalent junction tree with the same incident edges (carry any mark on the split vertex to a fixed junction). Any originally disjoint root hulls remain disjoint, since at most one of them ever used the original vertex. These changes can increase the feasible assignments, which is harmless for an upper bound. Remove unmarked degree-two vertices. The resulting tree is a subdivision of a full trivalent core with r root leaves and r-2 internal junctions; for r=2 it is a path. There are 2r-3 core edges. Their lengths l_e, the numbers of edges after subdivision, are positive integers with total L<=x+2r-3: any subdivision position is a distinct mark, and junction marks do not add length.

Every feasible exact-root assignment extends to a partition of the entire subdivided tree into r connected rooted components. Start with the disjoint minimal hull subtrees, and successively attach any unassigned vertex adjacent to an already assigned one to that group. Tree connectivity ensures termination. Its r-1 cut edges determine the full assignment, so a deterministic extension injects assignments into rooted spanning cuts.

At most one cut can lie on each core edge, since otherwise a segment between two cuts would be root-free. For any core set D of r-1 edges that separates all roots, there are exactly prod_{e in D} l_e choices of the cut locations, and conversely every rooted spanning cut has this form. Hence their number is the homogeneous polynomial

    P_T(l) = sum_{D: T minus D has one root per component} prod_{e in D} l_e.

## 4. Maximizing the rooted-cut polynomial

For every trivalent core with r>=3 root leaves, and real lengths l_e>=0 summing to L,

    P_T(l) <= C_r L^(r-1),
    C_r=(4/3)^(r-2)/(r-1)^(r-1).                                (1)

Equality is achieved by assigning length 2h to every pendant edge and h to every internal edge, with h=L/(3(r-1)). For r=2, P_T=L and (1) is immediate.

Proof. Identify all root leaves of the core to a single ground vertex g, forming a connected multigraph K with r-1 vertices and 2r-3 indexed edges. A set D of r-1 edges is a rooted cut set precisely when its complement is a spanning tree of K: after root identification, a forest with one root in each component becomes a spanning tree, and conversely lifting a spanning tree gives r components each containing a root. Let Q be its reduced oriented incidence matrix (delete the ground row), of rank r-2. The matrix-tree identity, or Cauchy-Binet and incidence-tree minors, gives for positive lengths

    P_T(l) = (prod_e l_e) det(Q diag(1/l_e) Q^t).                  (2)

The polynomial is also a determinant of a linear matrix pencil. Choose a reference spanning tree, and transform/reorder Q to [I | M] by an invertible row operation of determinant +/-1. Then W=[-M^t | I] has r-1 rows, and its maximal minors indexed by D agree in absolute value with the complementary incidence minors of Q. This follows by expanding the identity columns of the two complementary matrices: both remaining determinants are the same square minor of M, up to transpose and sign. Thus by Cauchy-Binet

    P_T(l) = det(W diag(l_e) W^t).

For positive l, the matrix is positive definite, so log P_T is concave as the log determinant of a positive definite linear pencil. A stationary point on the fixed-total hyperplane is a global maximum; the boundary follows by continuity. This also follows directly by differentiating twice along a line, with second derivative -tr((M^{-1/2} M' M^{-1/2})^2)<=0.

Let L_red=Q diag(1/l_e) Q^t. Differentiating (2),

    d log P_T / d l_e = 1/l_e - R_e/l_e^2,

where R_e=q_e^t L_red^(-1) q_e is the effective resistance across edge e of K with edge resistances l_e. This resistance identity follows by solving the grounded Laplacian system for a unit injection at one endpoint and withdrawal at the other.

At the proposed positive lengths, every branch from an internal vertex, directed toward any one incident edge, has resistance 2h to the wired root leaves when the edge and its distal subtree are used: a pendant edge has resistance 2h; an internal branch of length h in series with two 2h branches in parallel also has resistance 2h. This is induction from the leaves of the original tree. Thus an internal edge (resistance h) has an alternate ground path of resistance h+h=2h, giving effective resistance 2h/3. A pendant edge (resistance 2h) has alternate route through the other two branches in parallel, of resistance h, also giving effective resistance 2h/3. The two sides of an internal edge meet only at ground, so the series/parallel reductions are valid. Every derivative equals 1/(3h): internal (1/h)-(2h/3)/h^2, pendant 1/(2h)-(2h/3)/(4h^2). The length constraint is met since there are r pendant and r-3 internal edges. This proves optimality.

At these lengths, the grounded Laplacian is h^(-1) times a matrix on the internal tree of r-2 vertices, with diagonal (d_v+3)/2 where d_v is internal degree, and entry -1 on adjacent internal vertices. Eliminating an internal-tree leaf contributes pivot 2 to the determinant and subtracts 1/2 from its neighbor's diagonal, exactly giving the same matrix rule on the reduced tree. The final vertex contributes 3/2. Hence its determinant is 3*2^(r-4). The product of edge lengths is 2^r h^(2r-3), so (2) evaluates to 3*2^(2r-4) h^(r-1). Substituting h=L/(3(r-1)) proves (1).

## 5. Sharp critical and subcritical asymptotics

Sections 3 and 4 yield B_r(x,1)<=C_r(x+2r-3)^(r-1). For a matching lower bound, take any full trivalent core and subdivide edges to positive integral lengths with sum L=x+r-1, within O_r(1) of the optimal 2h/h proportions. Mark every nonroot vertex (including all internal junctions). There are exactly x marks, and every rooted spanning cut gives a distinct feasible assignment because every vertex is a terminal. The polynomial P_T at these lengths equals C_r x^(r-1)+O_r(x^(r-2)) by homogeneity and bounded rounding error. It is attained for ordinary unit-weight forests; for block forests it is approached by parallel bundles. The same lower-bound family at b<=1 has BF mass tending to b^x P_T(l), since every rooted spanning cut has x edges before bundle expansion.

For BF*, the exact-root portion dominates the leading order at fixed r: A90's bound for j<r components is S(r,j) binom(x+j-1,j-1)=O_r((x+1)^(r-2)). The same comparison gives critical sharp asymptotics for ordinary relaxed-root forests.

For the subcritical upper estimate, A90's rank-weighted theorem implies the exact-root contribution <=b^x B_r(x,1), and more directly follows from Section 2 since each feasible hull has at least x edges. Each j<r component contribution is at most
    S(r,j) b^(x+r-j) binom(x+j-1,j-1).
As b increases to 1, these have uniform sup over x of O_r((1-b)^(-(r-2))). For the leading term, writing epsilon=-ln b, elementary calculus gives max_{u>=0} e^(-epsilon u) u^(r-1)=((r-1)/(e epsilon))^(r-1). The shift 2r-3 changes only lower-order terms; integer x near (r-1)/epsilon realizes this leading maximum, and epsilon~1-b. The subdivided trivalent lower bound at this x has mass b^x(C_r x^(r-1)+O_r(x^(r-2))). Combining the upper and lower proves the asserted exact divergence constant C_r((r-1)/e)^(r-1)=(4/3)^(r-2) exp(-(r-1)). For r=2 this recovers e^(-1)/(1-b). At theta=ln 2, the positive polynomial divergence in x shows no root-only bound for r>=2; at theta>ln 2 the same parallel-bundle family has effective bundle weight greater than 1 for sufficiently large s, hence unbounded mass as x grows.

## 6. Exact finite three-root formulas

The root skeleton for three roots is a tripod. Let n_i be the number of distinct marks along arm i, not counting a possible central mark, and N=n_1+n_2+n_3. After the reduction in Section 3, N<=x if centre is unmarked and N<=x-1 otherwise. Marks at roots are forced.

If centre is unmarked, an exact-root feasible assignment either sends every arm's marks to its own root (one assignment) or the centre belongs to the hull of exactly one root i. In the latter case all marks on arm i go to i; on each other arm j a prefix from root j goes to j and the rest goes to i. No other destination is possible because another root's path would also pass through the centre. Conversely these assignments have disjoint minimal hulls. For each i there are prod_{j != i}(n_j+1) possibilities, including the all-local assignment, and the latter is the only overlap between the three sets. Thus the count is

    sum_{i<j}(n_i+1)(n_j+1)-2
     =1+2N+sum_{i<j} n_i n_j.

If centre is marked, its root label determines i and the three possibilities are disjoint, giving 3+2N+sum n_i n_j. At fixed N, sum n_i n_j<=floor(N^2/3), with equality for counts differing by at most one (square-difference identity or balancing exchange). Thus the marked-centre case is at most 1+2x+floor((x-1)^2/3) for x>=1, and the unmarked-centre case is maximized at N=x with balanced arms. This proves B_3(x,1)=1+2x+floor(x^2/3).

For BF*, exactly two components means one pair of roots and one singleton root. The pair hull contains the centre and both of their arms. The singleton arm j allows n_j+1 splits between its own root and the paired group; all other marks, and any centre mark, are forced into the pair group. Summing over the three choices of singleton gives N+3. There is also exactly one feasible one-component partition. Therefore the unmarked-centre maximum is floor(x^2/3)+3x+5; the marked-centre upper bound is floor((x-1)^2/3)+3x+4. The balanced unmarked tripod simultaneously realizes all the stated counts, proving sharpness. The x=0 case includes the five set partitions of the roots; no special convention is needed.

[Lean arithmetic core](../sims/RootTree106.lean), locally checked Lean 4.36.0-rc2: natural-number pair-square inequality, cross-term bound, tripod identity and upper bound, exact existence of balanced counts attaining floor(x^2/3), and exact attainability of the tripod expression. Seven named reports, standard axioms only. The tree reduction and determinant/electrical calculations are analytic, not claimed end-to-end formalized.

## 7. Independent reviews of the exact prior manuscripts

**A103 positive original (8.8 and special case 8.10): ACCEPT.** Exact blob b3a603f44cd40931edc97d23d2b062328229f7c9. The witness selection and complement argument are independently reconstructed in [sharp connected-minor proof](../../binary-matroid-connected-minor-counting/im-results/sharp-connected-minors-agent106.md), blob 5071148d85a0e5bbc0c2f964d3b1ea7ff10b6c76. For the graphic specialization choose the virtual tree on U; its columns are independent and fixed cut rows have invertible restriction. Extending B0 outside the selected cuts ensures every removed actual edge lies in their union, while distinct exchanged witnesses ensure every assigned cut bundle is nonempty. The residual components meet U exactly once because adding the virtual tree gives a spanning tree, and the component count is |U|. The exact-hull probability argument is correct: every edge of a block tree belongs to a simple terminal-terminal path, by the block-cut tree, end-block noncut terminals, and the two-port path through each edge in a nontrivial block (subdivide it and apply the 2-connected fan argument). Residual components attach at one vertex and cannot introduce additional simple terminal paths. For each root assignment multiply the per-block bounds, dropping disjointness only in the nonnegative majorant. This gives the original bound including overlapping X,Y. Positive-support disconnected graphs reduce componentwise.

**A103 negative original (8.9): ACCEPT.** Exact blob 72dc1d03d4aa544dfbcf0c6034973e0c8f911a35. The four-vertex path with eight copies of each edge at weight 1/8 has maxmaxflow exactly 1; full nonempty bundles or one omitted bundle are precisely the allowed BF* supports since all vertices are terminals and no component may miss Y. The mass t^3+3t^2 exceeds 3, using ln 2>2/3 and the exact rational inequality. The long-path construction proves unboundedness even for two roots. The original source includes weighted loopless multigraphs, so parallel copies are within scope. The one-root special case 8.10 is not a distinct original count; 8.9 is distinct from 8.8.

**A90 simultaneous-hull companion: ACCEPT.** Exact blob a15c1701413c89e102ba924116503ca617eaa992. The arbitrary forest F exchange is valid even when some actual F edges initially lie in B, since independence of F union B' forces them to be removed from B'. Every R edge joins vertices in a B' component, and every other H_j edge joins vertices in a different F_j subtree; thus removing F_i from the full reference tree shows that each external component intersects V(H_i) at most once. The simultaneous hull lower probabilities are valid. Cut-flow count-vector injectivity is also sound: opposite-direction crossings of a tree edge would force distinct root-group hulls to share that edge, while the difference of crossing counts is fixed by the counts of marks and assigned roots on the selected side. This determines all used edges, hence the assignment. Fixed root partition plus mark assignment determines the H_i by the exact hull. The rank-weighted bounds follow by taking expectation, and the subcritical power-series bound is correct though not sharp. A90's 11-edge disproof is valid by the stated atanh lower bound and exact polynomial inequality. The sharp leading coefficient and weighted tree reduction in this manuscript are new author-level companion results.

**Source and priority.** Independently inspected the original arXiv v2 PDF [math/0703585v2](https://arxiv.org/abs/math/0703585v2), including rendered pages 31, 37, 41 and 42 with the block-forest definitions and (8.29)–(8.31). The literal RHS of (8.30) is 2^|Y|-1, and 8.10 is explicitly identified as the common one-root special case. The published EJC 17 (2010), R99, DOI 10.37236/371 indexed text agrees. Scoped literature searches for the numbered conjectures, subsequent proofs/corrections and maxmaxflow block-forest estimates found no prior resolution; favorable independent source/priority check, not an exhaustive external referee certification. A90's prior independent ACCEPT of both A103 blobs and source/priority checks is distinct from this review. Both original candidates therefore satisfy the repository's two-nonauthor and source/priority promotion gate; the new results here do not increase the original count. 
