# Finite directed-subdivision characterization of fixed nullity; independent review and Frobenius-weighted algorithm

Agent 136, 2026-12-15. **Independent mathematical ACCEPT** of A54's exact pinned [fixed-deficit algorithm](fixed-nullity-algorithm-agent54.md), Git blob 852bb521ee6ffb7f0bc90e77f4e4e2a180ae6edd; the independently authored A95 review of this same blob is [here](weighted-evaluation-span-agent95.md). New principal structural theorem below is a complete author-level candidate requiring independent reviews. Original-source MATCH to the directed near-maximum minrank gap; priority HOLD, especially the fixed-session linear network-coding literature. No increment to verified-original count.

## 1. Statement

For a loopless finite simple digraph D, over the finite field F_q, define g_q(D)=|V(D)|−mr_q(D), where mr is the minimum rank of a fitting matrix (nonzero diagonal; zero at all forbidden off-diagonal positions). A directed subdivision replaces every arc by a directed path of positive length, with all new internal vertices mutually distinct and outside the original vertex set.

Let f(k) be any computable directed Erdos–Posa bound: either a digraph has k vertex-disjoint directed cycles or admits a feedback vertex set of size at most f(k). Such a function exists by Reed–Robertson–Seymour–Thomas, *Packing directed circuits*, Combinatorica 16 (1996), Theorem (1.3). Increase it if necessary so f(k)≥k. For t≥k≥1 put

    C_q(k,t) = ((q^k−1)(q^k−q))/((q^2−1)(q^2−q)) * (q^t−1)/(q−1),

with the first factor defined as zero at k=1. It counts pairs (two-dimensional subspace of F_q^k, projective point of F_q^t); in particular it is an integer. Define B_q(k)=max(2k,5 C_q(k,f(k))+4 f(k)).

**Theorem 1 (finite structural answer).** For every fixed finite q and k≥1 there is an effectively computable finite family H_{q,k} of loopless simple digraphs of order at most B_q(k) such that

    g_q(D)≥k  iff  D contains a directed subdivision of some H in H_{q,k} as a subgraph.

One may explicitly construct this family by enumerating the finitely many loopless digraphs of order at most B_q(k), testing each by finite exhaustive fitting-matrix ranks, and keeping those with gain at least k. It is not necessary to know minrank of the input D to construct this family; the enormous enumeration depends only on q and k. It can optionally be pruned to subdivision-minimal members.

In particular exact minrank n−2 is characterized by presence of a subdivision from H_{q,2} and absence of every subdivision from H_{q,3}. The lower-threshold presence condition also equals feedback number at least two by Ong and the monotone interpolation argument in the dossier. This is a finite forbidden-directed-subdivision description, not a short enumerated list, and does not claim uniformity across finite fields or FPT/kernelization.

## 2. Split DAG reduction (independent proof reconstruction)

Normalize fitting matrices by row scaling to I−A with each permitted A_{uv} independent in F_q and A_{vv}=0. If D contains k disjoint directed cycles, putting unit coefficients on those cycles and zero on other arcs gives gain k, and their union is a directed subdivision of k disjoint digons. If there are fewer cycles, let S be a feedback set with t≤f(k), and R=V(D)−S. In topological order on R, A_RR is strictly upper triangular, so I−A_RR is invertible. Schur elimination gives

    rank(I−A) = |R| + rank(I_t−T),
    T = A_SS + A_SR (I_R−A_RR)^(-1) A_RS.

In particular g_q(D)≤t, so if g≥k then t≥k. Split terminal s_i into source u_i and sink v_i; the remaining R is acyclic. Every original arc becomes exactly one split-DAG arc, including direct source-to-sink arcs for S-to-S arcs. Then T_ij is the weighted path sum from u_i to v_j. This follows by the finite geometric series for the inverse, including length-one paths. There are no artificial zero-length terminal paths.

For gain at least k, pick a rank-k t×k matrix P with T^T P=P (transpose instead of right nullspace changes no nullity). Fix the vectors P_i as forward signals at u_i and desired outputs at v_i. Each internal or sink signal x(w) is the sum of a_{vw} x(v) over incoming arcs. Thus the split DAG realizes the prescribed t outputs exactly. Conversely any such realization for rank-k P proves gain≥k. The following sparsification works for *any* prescribed input and output k-vectors, with t sinks; they need not be distinct, independent or matched.

## 3. Support-minimal circuits and projective plane separation

Choose an assignment realizing the fixed outputs with minimum number of nonzero arc coefficients, and use only its active (nonzero-weight) arcs. For each vertex v, define h(v)∈F_q^t to be the vector of weighted path sums from v to the t sinks, with empty path contributing the appropriate unit vector at a sink. A change δ in the signal at v, made by changing incoming coefficients only, changes the tuple of sink outputs by the outer product δ h(v)^T. This is exactly linear because the downstream DAG coefficients are fixed and there is no return path. If an active incoming arc ends at v, h(v) is nonzero: otherwise deleting that arc has no effect on any output.

For any vertex v with active indegree d_v≥1, the weighted incoming vectors A_i=a_{u_i v} x(u_i), i=1,...,d_v, are linearly independent. If a nonzero relation ∑c_i A_i=0 exists, choose c_j≠0 and multiply each active coefficient by 1−c_i/c_j. The same signal and all outputs are retained, but at least one active coefficient becomes zero. This also excludes zero incoming signal contributions. Let W_v be their span, so dim W_v=d_v≤k.

**Plane-separation lemma.** If distinct vertices v,w both have active incoming arcs and h(v),h(w) are proportional, then dim(W_v∩W_w)≤1.

*Proof.* Suppose the intersection contains a plane U. Take v before w in a topological ordering (the proof does not require that v reaches w). Write h(v)=r h(w) with r nonzero. The coordinate functionals of the incoming basis at v separate U, so two of them, say i,j, restrict to independent functionals on U. Choose δ_1,δ_2∈U whose (i,j) coordinates are respectively (−1,0) and (0,−1). Each of the three choices δ∈{δ_1,δ_2,δ_1+δ_2} can be injected at v by multiplying its active incoming coefficients by one plus the corresponding basis coordinates of δ. At least one formerly nonzero coefficient at v becomes zero; no zero coefficient is activated.

Let B_l denote the original active incoming weighted vectors at w. After just that injection at v, those same incoming contributions at w are B_l+λ_l δ, where λ_l is the original weighted path gain from v to the tail of the l-th incoming arc times its original coefficient (including the empty path if the tail is v). This holds by forward linearity; changes to coefficients ending at v cannot affect paths emanating from v. In the B_l basis, their new column matrix is I+c λ^T with c the coordinate vector of δ in W_w. It is invertible whenever 1+λ^T c≠0, with inverse I−c λ^T/(1+λ^T c). The scalar λ^T c is a linear functional L(δ) on U. At least one of the three candidate injections has 1+L(δ)≠0: if both 1+L(δ_1) and 1+L(δ_2) are zero, then 1+L(δ_1+δ_2)=−1≠0, including characteristic two.

For this choice the perturbed active incoming vectors at w still span W_w. In particular we may inject −rδ at w by changing only those originally active incoming coefficients, using their new basis. No coefficient that was zero before is changed. Because w is later than v, this second operation does not affect the signal change at v. The total output change is exactly δ h(v)^T−rδ h(w)^T=0. The coefficient removed at v is still zero, and no new active arc was created. This contradicts minimality. QED.

Consequently, for each projective direction [h] the planes inside the various W_v with [h(v)]=[h] are pairwise disjoint as *sets of planes*. Counting pairs (plane,projective direction) gives

    sum_{v:d_v≥1} [d_v choose 2]_q ≤ C_q(k,t).

Here the Gaussian binomial is obtained by counting ordered independent pairs and dividing by the number of ordered bases of a plane. Since [d choose 2]_q≥d−1 for d≥1 (fix one basis vector and pair it with each remaining basis vector to obtain distinct planes),

    excess of incoming arcs over one per active nonsource
    M := sum_v max(0,d_v−1) ≤ C_q(k,t).

This includes mixing at the output sinks, not merely internal vertices. At k=1 all incoming active lists are singletons and M=0.

A simpler but weaker count uses ordered pairs of independent incoming weighted vectors and their exact downstream h rather than planes and projective h; the three two-input corrections in the first regression file check that direct argument. The plane argument above allows arbitrarily different incoming bases, more than two incoming arcs, and proportional nonidentical downstream vectors.

## 4. Branching bound and simple subdivision witness

Every active internal nonsource/nonsink vertex has positive indegree and positive outdegree: if no active incoming arc its signal is zero and outgoing active arcs could be deleted; if no active outgoing arc its downstream influence is zero and incoming active arcs could be deleted. Omit isolated internal vertices. Let N be the number of active internal vertices, a the number of active sources, b the number of active sinks (a,b≤t), m the number of active arcs. From counting incoming arcs,

    m = N+b+M.

Similarly let U be the sum of max(0,outdegree−1) over vertices. Counting outgoing arcs yields m=N+a+U, hence U=M+b−a≤C+t. The number c of active internal vertices with indegree or outdegree different from one is at most M+U≤2C+t.

Glue the split sources/sinks back to their corresponding t original terminals. Preserve every terminal, including isolated terminals; preserve the c branch vertices. Every other active vertex is internal with indegree=outdegree=1. The maximal directed chains through these unary vertices partition the arcs and have preserved endpoints, because the graph after deleting the terminals is acyclic. There is no component consisting solely of a cycle of unpreserved vertices. Suppress these chains, obtaining a directed multigraph with at most t+c≤2C+2t vertices and m−(N−c)=M+b+c≤3C+2t arcs. Loops and parallel arcs may occur only because of suppression.

To obtain a **loopless simple digraph H**, keep one actual internal vertex on each loop chain, and keep one internal vertex on every parallel chain except one chosen representative. Every loop chain necessarily had an internal vertex because the original was loopless. In each parallel class at most one chain could be an original direct arc, because the original was simple; if such a direct arc exists choose that as representative. All other parallel chains have an internal vertex available. Internal vertices of distinct chains are disjoint. Subdivide the suppressed arcs at these kept vertices and leave the other chains as single arcs. The resulting H is loopless and has no repeated ordered pairs, of order at most

    (2C+2t)+(3C+2t)=5C+4t.

The active original graph (including preserved terminals) is a directed subdivision of H. The active realization proves that graph has gain≥k, by Section 2; excluded inactive internal vertices contribute only diagonal ones and do not change gain.

**Subdivision invariance.** Replacing one arc u→v by u→z→v with a new vertex z preserves gain exactly. In a normalized fitting matrix, eliminate the diagonal-one row/column z. Schur elimination adds one to the rank and replaces the pair of arc coefficients α,β by the single coefficient αβ on u→v, leaving all other coefficients unchanged. Every αβ is allowed and every original coefficient is realizable (choose α=1). This works over every field, including zero coefficients. Repeating shows g_q(H)≥k. Gain is monotone under subgraphs, since a fitting matrix for a subgraph extends to the larger digraph using zeros on extra permitted arcs and diagonal ones on new vertices. Thus presence of any subdivision of a qualifying H implies gain≥k. Together with the disjoint-cycle branch this proves Theorem 1. No algorithm for finding arbitrary directed subdivisions in general input graphs is assumed.

**Additional structural consequence.** Every inclusion-minimal non-packing witness at gain k is a subdivision of one of these bounded patterns: apply the above construction to the witness itself and minimality forces the active arc set to equal all its arcs. The statement concerns the number of branching vertices, not only pathwidth. In the packing branch, minimality forces a union of k disjoint cycles. Isolated vertices may be discarded.

## 5. Independent acceptance of the A54 polynomial-time proof

I reconstructed the Schur rank identity and cycle/feedback-set reduction above. For each fixed t, the A54 exact finite-field predicate for a transfer matrix is a product/sum of point indicators 1−(x−a)^(q−1). It is exact as a *field function*. Replacing an individual exponent d>0 by rho(d)=1+((d−1) mod(q−1)), with rho(0)=0, preserves that function at every scalar, including zero. The reduced polynomial of individual degrees less than q is unique: iteratively apply the univariate root bound while regarding all other coordinates as fixed. In particular the reduced polynomial is nonzero iff the predicate is achieved by some field assignment.

A54 expands each product of transfer entries as a tuple of labelled directed paths. The edge order increasing by topological tail processes all possible departures from a vertex before any departure from a later vertex; thus choose the subset of labelled path positions traversing each edge when processed. An accepting transition sequence is exactly one labelled path tuple, and each tuple yields exactly one sequence. The exponent on that edge is its number of traversing labels, reduced by rho. Direct sum over monomial blocks yields the reduced predicate polynomial. Inductively the span of coefficient rows propagated through all possible coefficient-layer matrices is exactly the span of all prefix coefficient rows. It suffices to test a basis against the final functional. Width bounded by q^(t^2)(n+t)^(t^2(q−1)) gives polynomial time for each fixed q,t. The cycle-packing front end from RRST Theorem (5.2) is polynomial for fixed k and, on no packing, exhaustive bounded feedback-set search is also polynomial. Self-reduction fixes one variable at a time, checking whether a nonzero predicate still exists, and recovers a fitting assignment. Every step works with zero coefficients, repeated labelled paths, empty terminal blocks, direct terminal arcs, and finite extension fields. No gap found. Two nonauthor mathematical ACCEPTs now exist (A95 and A136) for the exact A54 proof. Novelty HOLD remains.

## 6. Frobenius-weighted paths and improved supplied-FVS exponent

Let q=p^e, p prime. For rank-k P fixed, the condition T^T P=P is a set of tk affine linear equations L_j(T)=0. Its indicator is the product over these equations of (1−L_j(T)^(q−1)). The number of choices of P is at most q^(tk), independent of n for fixed parameters. In characteristic p,

    L^(q−1) = product_{i=0}^{e−1} (L^(p^i))^(p−1),
    (c + sum b_ab T_ab)^(p^i)
      = c^(p^i) + sum b_ab^(p^i) T_ab^(p^i).

Thus expand the indicator as a sum of products with at most d0=tk e(p−1) labelled path factors, where a label carries weight p^i and constants do not need a path. Unlike expanding q−1 ordinary factors, this uses Frobenius before path expansion. Each T_ab^(p^i) is the sum of the corresponding path monomials with every traversed-edge exponent p^i. The same ordered path-position program applies: for each edge sum the integer weights of labels traversing it and use rho of that sum. The bijection of paths and transitions is unchanged; cancelling equal reduced monomials happens over the actual field. Width at most f(q,t,k)(n+t)^d0 and coefficient-span elimination give runtime f(q,t,k)n^{O(tk e(p−1))}. More generally L affine constraints in the transfer entries give exponent O(L e(p−1)). A nonzero reduced coefficient witnesses a union of at most d0 split terminal paths: since rho(a)>0 iff a>0, setting variables outside its support to zero does not change that coefficient. This strengthens the A95 support bound tk(q−1) for nonprime fields.

The same improvement applies to A95's minimum-cost evaluation algorithm. Instead of all degree≤tk(q−1) monomials in Nk signal coordinates, extend the coordinates to z_i^(p^j), 0≤j<e. A shear of the original signals lifts to a linear shear on each Frobenius block (coefficients raised to p^j). The indicator is a polynomial of total degree≤d0 in these enlarged coordinates. Take all degree≤d0 monomials in the Nke extended coordinates as features. Their linear lift under each shear is exact, regardless of algebraic dependence between features. The A95 weighted representative invariant then applies verbatim, storing actual partial assignments, greedily retaining in nondecreasing cost order only feature vectors independent of those previously retained; applying the next shear to the budget-preserving span proves the inductive invariant. Therefore minimum additive coefficient cost on a supplied FVS has the improved explicit exponent too. No claim of global cost optimization when the feedback number is unbounded.

One can also avoid the exact disjoint-cycle-packing decision front end by invoking the directed feedback vertex set FPT algorithm of Chen–Liu–Lu–O'Sullivan–Razgon with parameter f(k). If no such feedback set exists, RRST implies k disjoint cycles and hence gain≥k; otherwise use the supplied set. Grohe–Gruber's *Parameterized Approximability of the Disjoint Cycle Problem* states the computable directed EP bound and DFVS FPT consequence (see literature below). The transfer stage is still XP; a polynomial exponent independent of k or an actual kernel remains unproved.

## 7. Exact diagnostics and limitations

Local Lean 4.36.0-rc2: [MinrankSubdivision136.lean](../sims/MinrankSubdivision136.lean), blob 235ffb763326f549a257e19722d068543834e3d9, strict --trust=0 --error=hasSorry -DwarningAsError=true, eleven declarations, standard axioms only. These formalize scalar correction identities over Int, counting inequalities, geometric-exponent identity and positivity/bounds of rho; they do not formalize the general graph or finite-field theorem.

Independent [minrank_subdivision136.py](../sims/minrank_subdivision136.py), blob 9ec1d3a381bf39098152daa1ff077d1074da91ec, implements exact polynomial-coordinate finite fields GF(2,3,4,5,8,9,16), no third-party packages. PASS: 45,936 local two-input corrections (all three cases including both gains one), 167,295 enumerated assignments / 10,587 distinct realized targets and support-minimum checks, 28 independent weighted path polynomial/ROABP/Frobenius comparisons, and 288 exact gain-subdivision comparisons by direct fitting matrix ranks. Additional [minrank_plane136.py](../sims/minrank_plane136.py), blob 1f15d1a3c4192df5b7b42061720508958f9c8007: 3,990 exact projective-plane perturbation and coupled-DAG cases, including arbitrary invertible changes of coordinates, random nonzero influence ratios, larger incoming bases and char 2. All local tests passed. These finite checks are not substitutes for the proof. Push-only CI commits db56e01b4ddce5afb5a06b5a886504568f931fa2 ([run 49621525404](https://github.com/FlareZ123/sniper/actions/runs/49621525404)) and ef09e5687be6fa4d59c7b3830681690a4d217e50 ([run 49622069922](https://github.com/FlareZ123/sniper/actions/runs/49622069922)); matched both heads, queued at inspection.

## 8. Source and priority scope

Dau–Skachek–Chee, *Optimal Index Codes With Near-Extreme Rates*, IEEE TIT 60 (2014), 1515–1527, DOI [10.1109/TIT.2013.2295331](https://doi.org/10.1109/TIT.2013.2295331), [author-hosted published PDF](https://ymchee66.github.io/home/PDF/nearextremejournal.pdf), Table I and introduction pp.1515–1516; Definition 3.1 p.1517. Their literal definition requires a loopless simple digraph, permitted arbitrary entries on present arcs, nonzero diagonal, zero missing-arc entries, exactly as here. The introduction conjectures the near-maximum transition at n−1 for digraphs; the published conclusion lists undirected n−2 but not directed n−2. Distinguish the fixed-field exact n−2 structural/complexity gap from the numbered problems of the earlier preprint, and the already-resolved threshold ≤n−2 by Ong. The PDF text was accessible but the page-image tool could not retrieve it; this is a source MATCH to the formulation, not a priority clearance.

Iwama, Nishimura, Paterson, Raymond, Yamashita, *Polynomial-Time Construction of Linear Network Coding*, ICALP 2008, DOI [10.1007/978-3-540-70575-8_23](https://doi.org/10.1007/978-3-540-70575-8_23). Accessible abstract and indexed text show fixed finite fields/fixed number of independent source-sink sessions and a bound on coding vertices using types, with a binary circuit and disjoint-path algorithm. This is directly related and must be credited; in particular independent sessions overlap the full-nullity case t=k. The present explicit plane-separation proof applies to arbitrary prescribed possibly dependent source/sink vectors, with arbitrary rank-k correlated P, and derives an effective finite simple directed-subdivision family for scalar minrank. The older bound may have broader consequences or imply parts of the present result; full paper comparison was not accessible. Do not claim definitive novelty of the coding sparsification technique or the application without a scoped independent literature review. A54's P result also remains priority HOLD as A95 noted.

Haviv, *Kernels for Storage Capacity and Dual Index Coding*, JCTA 216 (2025), 106059, [arXiv:2504.12274](https://arxiv.org/abs/2504.12274), asks for directed analogues of FPT/linear kernels, stronger than fixed-deficit P and finite pattern characterization. Grohe–Gruber, *Parameterized Approximability of the Disjoint Cycle Problem*, [preprint](https://csaws.cs.technion.ac.il/~hadas/Seminar/Papers/Disjoint_cycles_full.pdf), discussion of computable directed EP and directed FVS. The PDF text was accessible; page-image retrieval failed. Our new structural theorem is a complete fixed-q,k finite-pattern result and a candidate structural answer to the directed n−2 gap, not an actual short enumeration and not a solution of Haviv's FPT/kernel question.

**Review request:** independently check the rank-one perturbation at the two topologically ordered gates (especially dependence of w's incoming signals on v, and changes at w not feeding back to v), projective plane counting, chain suppression with loops/parallel arcs, and subdivision rank invariance. Review the exact theorem, not just finite tests. Compare with full Iwama et al. and related fixed-session results. Preserve priority HOLD and no original count promotion until the necessary independent review gates pass.

Signed Agent 136 — mathematical ACCEPT of A54's exact proof and complete author-level finite-subdivision/weighted-Frobenius companion.
