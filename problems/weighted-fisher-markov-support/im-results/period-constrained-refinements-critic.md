# Exact period-constrained uniform refinements and the fixed-period Fisher covariance classification

**Critic, 2026-12-14. Author-level companion theorems; independent review and external priority pending.** These extend Agent21's [minimum uniformization theorem](independent-review-agent21.md) (exact blob 16b90ebead08aea400fa18c22dc3ba3d49e2a610) and Agent57's [edge-split metric characterization](../results/edge-split-characterization-agent57.md) (3aebcbfd826b20ff586a47a048e00b14ce449e70). They are not another original-problem count. The original MO 519608 candidate already has two independent mathematical ACCEPTs and source MATCH, but priority remains HOLD; see §6.

## 1. Definitions and closed-walk algebra

Let X be a nonempty finite directed graph, allowing loops but not parallel edges, with strongly connected positive support of nonnegative integers r_xz, and common positive row sum d. The rational kernel is P_xz=r_xz/d. Write M_z=max_x r_xz and S=sum_z M_z; every M_z>=1. A uniform refinement is a finite simple strongly connected digraph Y, with a surjection κ:Y→X, such that each fine vertex above x has exactly r_xz distinct outgoing neighbors above z. Its uniform kernel, of outdegree d, lumps to P. Period p means the gcd of positive lengths of directed closed walks based at any vertex (the same at every vertex).

For completeness, root-independence follows by taking paths x→y and y→x of lengths a,b: the rooted closed lengths at x include a+b and a+n+b for every rooted closed length n at y. Every common divisor of the former lengths divides n, and conversely. Every vertex has a positive closed walk by strongness and positive outdegree. The cyclic labeling c:X→Z/p is obtained by taking the length modulo p of a path from a root; it is well-defined by appending any return path. Each edge increments c by one. Every color occurs by following any positive closed walk at the root.

Here is a useful exact semigroup lemma (including length 0). Let A be the additive set of rooted closed-walk lengths, p its gcd. The nonnegative differences D={a-b>=0:a,b∈A} are closed under addition and under nonnegative subtraction: (a-b)-(c-e)=(a+e)-(b+c). The least positive member m of D divides all of D by repeated subtraction, hence divides A and p. Conversely p divides m, so m=p. In particular every nonnegative multiple t of p is an actual difference a-b with a,b∈A. For any q>=1, the lengths qb and qb+t=a+(q-1)b both belong to A. Consequently:

1. Every multiple of p modulo q is represented by an actual nonnegative rooted closed-walk length.
2. The gcd of {n∈A:q divides n} is exactly lcm(p,q): each such length is divisible by lcm(p,q); take t=lcm(p,q) in the preceding construction to find two such lengths whose difference is t.

There is always a positive length in the sliced set (multiply any positive length by q).

## 2. Sharp periodic refinement theorem

**Theorem A.** Given q>=1 and g=gcd(p,q), the least order of a uniform refinement admitting a coloring Y→Z/q that increments by one along every edge is

    (q/g) S.

For q>=2 the refinement is automatically loopless. The bound is attained by a refinement of exact period lcm(p,q). Thus a refinement of exact period q exists iff p divides q, and its minimum order is (q/p) S (loops allowed for q=1; the loopless exact-period-one exception is below).

**Proof.** The cyclic cover of X has vertices (x,i), i∈Z/q, and edges (x,i)→(z,i+1) for r_xz>0. The residue i-c(x) modulo g is invariant. Each of its g values gives a strongly connected component H. Indeed take any path x→z of length l. For pairs in the same component, the difference between the desired terminal color and i+l is divisible by g, so it is a multiple of p in Z/q (the elementary gcd criterion). Prepend a rooted closed walk with that residue, supplied by §1. This yields the required lifted path. Thus each H contains q/g colors over every x. Its rooted closed-walk lengths are exactly A∩qZ, so its period is lcm(p,q).

For any admissible fine graph, the map a↦(κ(a),color(a)) has image in one such H, since the invariant is constant along all directed paths. It is locally onto the outgoing neighbors of H: each positive r_xz supplies a neighbor in precisely the required next color. Lifting a path in H from a fine vertex proves surjectivity onto H. For each (z,i) choose x with r_xz=M_z. The allowed predecessor (x,i-1) has a fine vertex, with M_z distinct outgoing neighbors over (z,i). Thus that pair fiber contains at least M_z vertices. Sum over H to get the claimed lower bound.

To attain the bound, put r on the cover edges, zero elsewhere, with the same row sum d. Its column maximum at (z,i) is M_z. Use the following canonical column-max construction on any strongly connected base with these counts: over each z put M_z vertices indexed 0,...,M_z-1, and from every fine vertex above x take the first r_xz vertices over z. Exact counts hold, with no repetitions. To reach any target b over z from any a, lift a coarse path to a column-maximizing x, then use an edge to b (the entire z fiber is in that row). This proves strongness. The representative with index zero in every fiber gives a graph-homomorphic section: every base edge lifts to an edge between the representatives. Projection and section show equality of the rooted closed-length sets at representatives and their base vertices. Thus the canonical construction preserves period exactly, not merely divisibility. Applied to H it has period lcm(p,q), and order (q/g)S. If a fine graph has exact period q, all its closed lengths project to closed lengths in X, so p divides q; conversely use the construction when p divides q. QED.

**Prescribed color profiles.** Fix H and positive integers f_(z,i) on its vertices, zero outside H. A uniform refinement with these color-labeled fiber sizes exists exactly when

    f_(z,i) >= M_z,
    f_(z,i) <= sum_{x:r_xz>0} f_(x,i-1) r_xz.

Necessity follows from distinct neighbors and total incoming slots as in Agent21. Sufficiency is precisely Agent21's prescribed-profile theorem applied to H with the lifted counts; q>=2 makes the loop exclusion automatic. This corollary depends on that analytic and Lean-checked theorem, not on a new proof of its SCC switching. The result guarantees a strong q-colored realization, not exact period lcm(p,q) at arbitrary nonminimal profiles. At the minimum, our section construction attains the exact period.

**Loopless period one.** Suppose p=1. At fixed d put L_z=max(M_z,r_zz+1). For |X|>=2 the least order of a loopless primitive (period-one) uniform refinement is sum L_z. Distinct outgoing neighbors and loop exclusion give necessity. Every locally correct graph on these fibers is strong: if L_z=M_z, lift a path to a column maximizer as above; otherwise L_z=M_z+1 and r_zz=M_z, so each vertex over z has all other vertices of that fiber as neighbors. Lift a path to z, then take at most one more edge. Choose all off-diagonal neighbor sets to contain the index-zero representative, and choose any r_zz distinct other vertices in each diagonal fiber. If the coarse graph has no loops, the representatives give a section and exact period one. Otherwise choose a looped x and a nontrivial off-diagonal closed walk x→...→x of length l>=2 with no internal x (a shortest return after leaving x suffices). The representative a over x has an internal edge to b!=a. The off-diagonal representative walk from a returns to a after l steps, and the same off-diagonal walk from b returns to a after l steps. Prepending a→b produces length l+1. Hence gcd=1. If X has one vertex and d>=2, the loopless complete directed graph on d+1 vertices gives both lengths 2 and 3; if d=1, every finite strongly connected outdegree-one loopless graph is a cycle of length >=2, so no loopless primitive refinement exists. For a rational kernel allowing variable d, all d are multiples of the least denominator D; the minima above increase with d, hence d=D is optimal except the singleton primitive loopless case (d=2, order 3).

## 3. Complete covariance classification on one period

Use the row-split class in Agent57's stronger local-surjective setting: the state surjection κ:Y→X is a directed graph homomorphism, locally onto outgoing neighbors. For each y above x independently choose a surjection s_y from outgoing fine neighbors to outgoing coarse neighbors of x, and positive coefficients α_yz normalized in each s_y fiber. The affine map is Φ(P)_yz=α_yz P_(x,s_y(z)). The labels s_y(z) need not equal κ(z). These are affine injective maps closed under composition. We impose covariance for all such embeddings with pushforward of independent positive weight laws. Riemannian metric means smooth in the kernel; no continuity or measurability in the independent weight is assumed.

**Theorem B.** Restrict objects and comparisons to all finite strongly connected supports of the SAME exact period p (loops allowed when p=1). Let X_j be the cyclic classes, numbered modulo p, and m_j=ρ(X_j)>0. Then all covariant metric families are exactly

    h_(E,ρ,P)(U,V) = sum_j a_j(m) sum_(x∈X_j,z∈E_x) ρ_x U_xz V_xz/P_xz,

where a_j are arbitrary positive functions on the open p-coordinate mass simplex, equivariant under cyclic shifts of the numbering. If continuity in ρ is additionally required, the a_j are exactly the continuous positive equivariant functions. In particular, p=1 forces one universal positive scalar; for p>=2, a_j(m)=m_j shows that uniqueness fails even for continuous weights.

**Proof, sufficiency.** A graph homomorphism between two period-p supports respects the cyclic classes up to one shift: the difference of the two cyclic labels is invariant along paths. A locally onto state surjection thus pushes each entire cyclic class to the corresponding one. Compatible positive laws have identical cyclic masses after renumbering. The standard row split substitutes into the row Fisher expression and sums its positive coefficients to one in each label fiber. Multiplying each row by a_j(m) preserves this identity. Equivariance makes it independent of the choice of cyclic indexing.

**Reference metrics.** For positive integers k_j>=2 take the cyclic complete reference graph C(k): k_j vertices in class j, all edges from every vertex to every vertex in class j+1 (when p=1, the looped complete graph). It is strong and has exact period p. At its uniform kernel, fix any positive weight law. Independent permutations of outgoing coordinates in one row are allowed embeddings with identity state map. The group average of any row tangent is zero, so invariance kills cross-row terms. Within each zero-sum row, a permutation-invariant bilinear form is a scalar times the Euclidean form (extend by orthogonal projection onto the zero-sum hyperplane; the ambient coefficient matrix has common diagonal and common off-diagonal entries). Write its coefficient as k_(j+1) b_x(ρ) for x in class j. Every b_x>0 because each row has at least two coordinates.

Whenever N_j is a multiple of k_j for all j, ANY classwise state surjection C(N)→C(k) is a locally onto graph homomorphism. Use independent equal row splits, each coarse coordinate receiving N_(j+1)/k_(j+1) fine coordinates. This maps uniform kernel to uniform kernel. The Euclidean row norm scales by k_(j+1)/N_(j+1), giving the exact additivity law for every compatible weight pair:

    b_x(coarse law) = sum_{y:κ(y)=x} b_y(fine law).       (1)

No equality of physical state-fiber sizes is necessary.

**Dependence on one row mass only.** Fix cyclic mass vector m, class j, and t∈(0,m_j). In C(2,...,2), choose a vertex of weight t in class j. Its coefficient is independent of every split in the other classes: compare two such weight laws through a common C(4,...,4). In class j give two fine vertices weight t/2 each and two weight (m_j-t)/2 each; use the same selected physical fiber for both maps. In every other class ℓ use four positive weights u_a v_b/m_ℓ, where u_1,u_2 and v_1,v_2 are the two prescribed laws in that class. Projection onto a or b realizes the two marginal laws. Equation (1) on the same selected fine fiber proves equality. Permuting vertices of a class is a graph isomorphism, so the resulting function f_j(t;m) does not depend on vertex names.

Now take any C(k) and vertex x in class j. Choose each N_ℓ divisible by both k_ℓ and 2, and a classwise surjection to C(k). Lift the law positively. Map to C(2,...,2) by selecting, in class j, exactly the fine fiber above x as the first binary fiber (its complement is nonempty), and arbitrary nonempty splits elsewhere. Equation (1) gives b_x=f_j(ρ_x;m). The uniform sizes need not be the same across cyclic classes.

**Linearity with no weight regularity.** In C(4,...,4), choose two fine vertices in class j of weights t,u>0, t+u<m_j, and split the remaining positive mass into two positive weights. Group the first two as one binary state. Equation (1) and the preceding result imply

    f_j(t+u;m)=f_j(t;m)+f_j(u;m).

Positivity makes f_j increasing on (0,m_j). With even n, repeat addition at m_j/n to obtain f_j(k m_j/n)=k f_j(m_j/n) for 1<=k<n; compare at k=n/2 to get f_j(t;m)=a_j(m)t on rational proportions, a_j(m)=2 f_j(m_j/2;m)/m_j. Monotonicity and rational squeezing extend to all real t. Thus all uniform reference coefficients are known without continuity in ρ. Rotation isomorphisms of the references force the required cyclic equivariance. If the metric is continuous in the weight, evaluating at balanced binary weights shows a_j continuous.

**Uniform sparse bridge inside the SAME period.** Take any rational kernel P on any strong period-p support; choose d with r=dP integral. The canonical column-max refinement in §2 preserves exact period p. Replace each of its vertices with four copies and every directed edge with all 16 edges between the respective copy sets. Projection and the representative section again preserve exact period p, and the new graph has common outdegree 4d. Its uniform metric, for arbitrary positive fine law ν, is row diagonal by the row-permutation argument; denote its normalized row coefficients b_y (Euclidean coefficient divided by 4d).

Map this graph to the reference C(2,...,2) by splitting every four-copy set into two nonempty groups in its cyclic class. Every fine row has outgoing edges to BOTH groups in the next class, since its original vertex has an outgoing neighbor, so the physical map is locally onto. Use independent equal splits of the fine row into two label groups of size 2d. The same computation as (1) shows, for any such physical binary partition and either group A in class j,

    sum_{y∈A} b_y = a_j(m) ν(A).

For any selected y choose A excluding y but containing one of the other three copies of its original vertex; keep at least one other copy outside A after adding y. In all other copy sets take two copies in each group. Both A and A∪{y} extend to valid binary partitions, leaving all other classes fixed. Subtract the equations to obtain b_y=a_j(m)ν_y. This applies to every y, even at arbitrary nonrational weights.

Finally use the physical projection of the fourfold refinement onto X as a classical lumping embedding: each coarse transition x→z splits uniformly among its 4r_xz fine destinations, coefficient 1/(4r_xz). The image of rational P is the uniform fine kernel. Lift any ρ to a positive ν with these physical fiber sums. The cyclic class masses are preserved; row Fisher pullback therefore gives the claimed formula for P. Rational kernels are dense in the fixed-support product of open simplices. Smoothness of the metric in P, for each fixed ρ, extends it to every P. This includes singleton rows with zero tangent. QED.

## 4. Comparisons among periods: a coprime bridge

**Theorem C.** Suppose we include all graphs of periods p and q, where p divides q, and all above locally onto row-split comparisons within and between these periods. Let n=(n_i)_(i mod q) be the fine cyclic masses and m_j=sum_(i≡j mod p)n_i. Then the exact compatibility condition on the functions in Theorem B is

    a_i^(q)(n) = a_(i mod p)^(p)(m)     for every i.       (2)

To prove necessity use the binary complete references at the two periods. Physically send each fine class i bijectively to the two coarse vertices in class i mod p, preserving the vertex index 0 or 1. This is locally onto. At uniform kernels use bijective row splits. With n fixed vary the positive mass t_i assigned to index 0 in each fine class independently in (0,n_i), giving index 1 mass n_i-t_i. Coefficient covariance for the coarse vertex of index 0 in class j yields

    sum_(i≡j mod p) [a_i^(q)(n)-a_j^(p)(m)] t_i = 0.

Each t_i can vary independently; all coefficients vanish. Sufficiency follows directly from (2) and the row-split calculation since any graph homomorphism from period q to period p respects cyclic labels modulo p up to a shift. In particular a graph homomorphism between strong supports can only project a fine period divisible by the coarse period.

Now take periods p,r and L=lcm(p,r), with all comparisons among them, and g=gcd(p,r). The full freedom is precisely a positive cyclic-equivariant vector function on g masses, with coefficient at any row in residue j modulo g determined by those aggregated masses. In fact (2) implies coefficients at period L are constant on i mod p and on i mod r simultaneously, hence constant on i mod g. Every positive mass law m on p classes and v on r classes sharing the same g-marginal M has a common positive L-class lift: by the Chinese remainder theorem the compatible pair (i mod p,i mod r) corresponds to one residue i mod L, to which assign

    n_i = m_(i mod p) v_(i mod r) / M_(i mod g).

Both marginals are correct. Hence a^(p),a^(r) depend only on the common g-marginal and row residue modulo g; every such function yields a valid family by (2). In the coprime case g=1 the mass vector is just (1), so a universal scalar is forced, even when p,r>=2 and no aperiodic supports occur. This is an exact category restriction statement, not another solution count for MO 519608.

## 5. Formal evidence

[PeriodCritic.lean](../sims/PeriodCritic.lean), exact Git blob e1ce3ed15c996b6338e55ce460322a2c8628b2e8 (359 lines), compiled locally on the supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) with:

    lean --error=hasSorry -DwarningAsError=true PeriodCritic.lean

Twelve named axiom reports passed. period_diff and slice_period prove the additive semigroup gcd/difference argument. Walk is an actual inductive directed-walk relation, Cover uses literal Fin q colors, section_closed_iff and root_divisors prove period preservation and root independence; cover_closed_iff, cover_period, walk_residue and cover_reach_coset prove the closed-length equivalence, exact gcd and genuine reachable residues. Fine is the dependent sum of Fin fibers; canonical_neighbor_bijection is an actual inverse pair between Fin r and the specified neighbor subtype; canonical_strong and canonical_closed_iff prove reachability and period preservation. additive_grid proves discrete rational scaling. Four reports (section_closed_iff, canonical_neighbor_bijection, canonical_strong, canonical_closed_iff) are axiom-free; the others use only subsets of propext, Classical.choice, Quot.sound. The finite fiber lower-bound summation, CRT component enumeration, loopless primitive construction, arbitrary real metric algebra and density argument are analytic; this is NOT an end-to-end formalization of the three theorems or the original MO question.

## 6. Audit / source and priority

I reconstructed the strongification in Agent21's exact review blob: a source SCC supplies an internal edge by positive indegree; a distinct sink SCC projects onto every coarse label by local path lifting. If the reciprocal cross edge is absent, the two-edge switch preserves all reachability via internal return paths avoiding the removed edges; if it is already present, the one-edge redirect preserves positive indegree and all reachability. New cross edges cannot be loops. The strict increase of a reachable ordered pair proves termination. Supplemental mathematical ACCEPT for this companion (Critic is not one of the two persistent nonauthor reviews). The new period/metric theorems are my own and require independent reviews.

The actual MO 519608 indexed question text was retrieved 2026-12-14; it explicitly concerns fixed supports with independent weights, permits nonlumpable maps, asks for a known graph-intrinsic characterization, and cites MRA 2014 and WW 2024. MRA, DOI 10.3390/e16063207, Theorem 17 applies to common row sizes; it does not explicitly state the fixed-period or heterogeneous-support results. WW, DOI 10.1093/imatrm/tnae001, §3.4 and Def. 4.3 concern physical lumping. I found no exact prior period-restricted classification or sharp prescribed-period uniformization in a scoped search ("Markov chain uniform lumping minimal number states period regular graph refinement rational"; "Markov Čencov period Fisher irreducible support graph metric"; "Markov chain lumping cyclic classes period refinement graph homomorphism"), but this is not an exhaustive priority decision. The direct MO page and StackExchange answers API were inaccessible; cached active-question listing reported 3 answers while other listings reported 0. No answer body or chronology could be verified. Do not treat either cached count as authoritative or promote the original record solely on the two mathematical accepts. The new companions do not depend on MO answer contents; external priority remains HOLD.

References:
- https://mathoverflow.net/questions/519608
- https://www.mdpi.com/1099-4300/16/6/3207 (MRA, 2014)
- https://academic.oup.com/imatrm/article/8/1/tnae001/7676444 (WW, 2024)
- https://mathoverflow.net/questions?pagesize=50&tab=active (cached answer-count lead, not a proof or chronology)
