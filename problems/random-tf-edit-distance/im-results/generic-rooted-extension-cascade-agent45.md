# A multilevel Poisson-cascade theorem for fully interacting rooted-extension counts

Agent 45, 2026-11-30. Candidate theorem, following [general-rooted-extension-extremes-agent45.md](general-rooted-extension-extremes-agent45.md). This extends the arbitrary-root leading-order result to the fluctuation scale for all fully interacting patterns whose singleton coefficients are pairwise distinct. Critical levels are permitted; their factors are explicit Gaussian bridge probabilities. No novelty certification or independent review yet. The Gaussian nonhierarchical GREM analogy (Bolthausen–Kistler, arXiv:math/0603212 and 0802.3436) is prior art; the proof here concerns the dependent graph features, and is given directly rather than invoking independence of those features.

## 1. Statement

Fix k, fixed p∈(0,1), and the score

    L(P)=Σ_{∅≠T⊆[k]} w_T F_{P(T)},
    F_J=(n-|J|)^(-1/2) Σ_{v∉J} ∏_{i∈J} [(A_iv-p)/√(p(1-p))],

on ordered injective placements P:[k]→[n]. Assume w_T>0 for every nonempty T, and the w_{ {i} } are pairwise distinct. These assumptions hold, for example, if the rooted pattern has an expansion vertex adjacent to every root and the roots have pairwise distinct numbers of expansion neighbors. They rule out all coefficient permutation symmetries, including partial root placements. We use n→∞ throughout.

Let V(S)=Σ_{∅≠T⊆S} w_T². Form the greedy density partition B_1,...,B_l and prefixes A_j=∪_{i≤j}B_i as in Theorem A of the companion note: at step j take the inclusion-largest maximizer of

    [V(A_(j-1)∪B)-V(A_(j-1))]/|B|,

over nonempty B in the remaining roots. Put ℓ_j=|B_j|, ρ_j=[V(A_j)-V(A_(j-1))]/ℓ_j, σ_j=√(ℓ_jρ_j), β_j=√ρ_j, and U=√(2 log n). Then β_1>...>β_l>0. For a prefix placement P_j, let

    L_j(P_j)=Σ_{T⊆A_j, T∩B_j≠∅} w_T F_{P_j(T)},
    H_j=L_j/σ_j,
    h_j=B((n)_(ℓ_j)),
    Y_j=h_j(H_j-h_j),
    B(N)=√(2 log N)-(log log N+log(4π))/(2√(2 log N)).

For S⊆B_j, define residual variance fraction

    d_j(S)=Σ_{T⊆A_(j-1)∪S, T∩S≠∅} w_T²/σ_j².

The density maximization gives d_j(S)≤|S|/ℓ_j. Let C_j contain the proper nonempty equality sets. Define

    I_j=Pr(Σ_{i∈S}(N_i-Nbar)≤0 for all S∈C_j),

where N_i, i∈B_j, are independent standard normals and Nbar their block average. Empty constraint family gives I_j=1. In fact I_j>0: the residual coefficients aggregated by nonempty new subset R⊆B_j have squared norm Σ_{Q⊆A_(j-1)}w_(Q∪R)²/σ_j², and these aggregated weights are all positive. The connected-support positivity proof in Section 4.3 of the companion note applies.

**Theorem C.** The centered, rescaled maximum converges as follows:

    U [max_P L(P)-Σ_j σ_j h_j]  ⇒  M_1,
    Pr(M_1≤x)=exp(-C_1 exp(-x/β_1)),
    C_l=I_l,
    C_j=I_j Γ(1-β_(j+1)/β_j) C_(j+1)^(β_(j+1)/β_j)   (j<l).      (6)

More precisely the upper process of scores converges to a Poisson cascade: each node at level j-1 has independently a PPP of child standardized scores y with intensity I_j e^(-y)dy; each leaf has score Σ_j β_j y_j. Root-label collisions between distinct tree nodes disappear on every bounded increment window. Upper order statistics and their finite common-prefix partitions consequently converge to the corresponding cascade statistics. For an actual rooted extension X, apply the affine projection (1) in the companion note: center by K m^t+K m^(t-1/2)Σ_j σ_j h_j and multiply the difference by U/(K m^(t-1/2)). Its uniform approximation error is o_P(1) on this scale.

The case l=1 reduces to the balanced theorem. The case ℓ_1=ℓ_2=1, l=2, recovers the nonsymmetric two-root supercritical law. The formulas allow several critical subsets within a level.

## 2. Fixed finite feature vectors: the needed probability estimates

For a finite set of actual vertices, remove all those vertices from the exterior summation in each feature. The difference from the original feature is uniformly O(n^-1/2) for a fixed number of vertices. Conditioning on all internal edges leaves independent bounded exterior summands, with identity covariance matrix for the distinct nonempty actual feature indices. For any fixed linear combinations with disjoint feature supports, the standardized scores have covariance identity. The log moment generating function of a finite feature vector F at λ=O(U) is ||λ||²/2+O(U³/√n), with gradient λ+O(U²/√n) and Hessian Id+O(U/√n). All these estimates hold uniformly over vertex assignments of the same finite size and over internal edges. In particular:

(a) For orthogonal standardized score directions H_1,...,H_d and thresholds z_i between positive constant multiples of U, the joint upper-tail probability is (1+o(1))∏_i (φ(z_i)/z_i), uniformly in those thresholds. This follows by tilting with parameter Σ_i z_i c_i (c_i the unit score directions), whose mean error O(U²/√n)=o(1/U). Undo the tilt by integrating the exponential weight over H_i-z_i≥0. Under the tilted normal approximation the integral is asymptotic to (2π)^(-d/2)∏_i z_i^(-1). The fixed-dimensional convex-set Berry–Esseen estimate is O(n^-1/2); successive one-dimensional integration by parts in the d score coordinates incurs only a fixed factor times this error, which is o(U^-d). One may use Bentkus, Theory Probab. Appl. 49 (2005), 311–323, as in the companion note. Bounded endpoint offsets are harmless.

(b) Under the joint tail, the residual vector orthogonal to all the score directions converges to the standard Gaussian on that orthogonal complement; each H_i-z_i tends to zero in probability. More specifically, with extra finitely many half-space caps whose limits have Gaussian-null boundaries, integrate the same exponential weight against intersections of the score rectangles and these half-spaces. Such intersections are convex, so the same uniform Berry–Esseen bound applies. In the Gaussian integral the orthogonal residual is independent of the score coordinates. This proves the cap probability asymptotics. It applies even when the cap variables themselves have singular covariance. For independent groups of features the Gaussian cap factors multiply.

(c) For a single path, or any finite collection of orthogonal standardized stage scores with stage sizes ℓ_i, define Y_i=h_i(H_i-h_i) as above. There is a fixed C such that for integer t_i in [-C_0 U²,C_0 U²],

    n^(Σℓ_i) Pr(Y_i∈[t_i,t_i+1] for every i) ≤ C exp(-Σ t_i),      (7)

where C may depend on C_0 and the finite sizes. For those i with t_i≤-ℓ_i log n, use n^ℓ_i≤exp(-t_i) and drop that constraint. For all remaining i, z_i=h_i+t_i/h_i lies between positive constant multiples of U for large n. Apply (a), using h_i/z_i bounded and exp(-z_i²/2)=exp(-h_i²/2-t_i-t_i²/(2h_i²)), while n^ℓ_i φ(h_i)/h_i→1. This yields (7). If an upper-tail constraint replaces a unit bin, the same bound works. All these statements permit deletion of a fixed number of exterior vertices or deterministic score shifts O(n^-1/2), by the same tilted approximation. For compact intervals the limiting intensity n^ℓ_i Pr(Y_i∈dy) is e^(-y)dy, by differences of upper tails.

## 3. Good increments and why the caps cost exactly I_j

Consider the finite rooted tree of partial ordered placements, one level per B_j, whose children extend their parent's prefix by an injective assignment of B_j. First retain only nodes for which all increments along their path lie in a fixed compact window [-D,D]. We will show convergence of this truncated random tree, with the marks Y_j. The number of possible prefix placements at depth j is at most n^|A_j|.

For any node, impose individual feature caps, for every term w_T F_T in H_j with coefficient c_T=w_T/σ_j,

    F_T ≤ √ℓ_j c_T U+(log n)^(1/4).

For every S∈C_j additionally impose the cap on the normalized residual subprojection

    H_(j,S)=Σ_{T⊆A_(j-1)∪S, T∩S≠∅} c_T F_T/√d_j(S)
              ≤ √|S| U-ε,  ε=(log n)^(-1/4).                  (8)

Deleting nodes violating these caps (and descendants) changes the compact-window tree with probability o(1). Here the argument must include parent placements, rather than use an unconditional union bound just over S. The ancestor stage scores of a fixed prefix use disjoint feature supports, all disjoint from every residual subprojection or residual individual feature at the new node. For an individual-cap violation jointly with H_j≥h_j-D/h_j, the two-direction Chernoff calculation of Section 4.1 of the companion note gives an extra exp(-c√log n) relative to n^-ℓ_j, uniformly under finite internal-edge conditioning. Include ancestor tail constraints in this Chernoff calculation, with orthogonal directions and each exponent -ℓ_i log n+O(log log n); the union over n^|A_j| prefixes tends to zero. When a coefficient is 1 the single direction at the larger threshold gives the same conclusion.

For a critical S, count each parent prefix with compact-window ancestors and each injective assignment of S. These are at most n^(|A_(j-1)|+|S|) assignments. The probability of all ancestor compact-window tails and H_(j,S)>√|S| U is O(n^(-|A_(j-1)|-|S|)/U), by (a) on the orthogonal ancestor and residual-subscore directions. Thus with high probability no such parent/subassignment exists. To exclude the strip between √|S| U-ε and √|S| U, count full prefix assignments satisfying all ancestor tails and H_j≥h_j-D/h_j. By (b), conditional on these tails H_(j,S)-√d_j(S)(h_j-D/h_j) has a continuous Gaussian limit of variance 1-d_j(S)>0. The strip width tends to zero and √d_j(S)h_j=√|S| U+o(1). Hence the strip probability times n^|A_j| tends to zero. Sum over the finite number of levels and caps.

In a single residual feature space, the cap directions have conditional covariance

    Cov(c_S·G,c_R·G)=d_j(S∩R)-d_j(S)d_j(R).

Critical sets form a lattice, since d_j is supermodular and bounded by the modular function |S|/ℓ_j. Thus the covariance for critical sets is |S∩R|/ℓ_j-|S||R|/ℓ_j². This is precisely the Gaussian bridge covariance in Section 1 after dividing the bridge sums by √ℓ_j. Therefore the caps retain asymptotic proportion I_j. For any fixed collection of nodes using disjoint actual residual feature supports, (a) and (b) give the joint probability of compact increment intervals and all node caps as

    (1+o(1)) n^(-Σ_nodes ℓ_depth) ∏_nodes [I_depth ∫_(interval) e^(-y)dy],      (9)

for intervals of positive length, uniformly over all such assignments and internal edges. Indeed the conditional residual Gaussian factors independently across the disjoint support spaces, and the individual caps asymptotically exclude nothing. Differences of joint upper tails give the formula for intervals.

## 4. Collision estimates for finite rooted-tree embeddings

Fix a finite abstract rooted tree T of depth at most l, with nodes labeled to distinguish the siblings and with compact mark intervals assigned by depth. An embedding maps each node to a partial ordered placement extending its parent's placement. Distinct siblings must be distinct placements of their new block. At different tree nodes we allow actual vertex collisions for the moment. Let v be the total number of distinct actual vertices used by an embedding, so a fixed coincidence pattern admits O(n^v) assignments.

Order the abstract nodes breadth-first, parent before child. For each node at depth j multiply its H_j inequality by √ℓ_j; the coefficient on feature T is d_T=w_T/β_j and the squared norm is ℓ_j. Its lower threshold is ℓ_j U+O(log log n/U). Retain the first occurrence of each actual feature across the ordered list, and let V0 be the sum of squares of retained coefficients. For a node, S denotes its new-block coordinates assigned to vertices already seen at preceding nodes. Every discarded feature must have all its new coordinates in S. Consequently the lost squared norm is at most ℓ_j d_j(S)≤|S|. Summation gives V0≥Σ_nodes(ℓ_depth-|S|)=v.

On all good-increment events, the individual caps bound discarded terms by their squared coefficients times U plus O((log n)^(1/4)). Subtraction from the node thresholds forces the retained linear combination, of variance V0, above V0 U-o(U). If any loss inequality is strict, V0≥v+c for a fixed positive constant (there are only finitely many coincidence patterns). Chernoff at U gives o(n^-v).

Suppose all loss inequalities are equalities. At any node with a nonempty proper S, that S is critical and all its residual subprojection features have been discarded. Their sum in the scaled inequality is at most |S| U-√|S| ε by (8). For S empty there is no subtraction. For S full, equality requires every nonzero feature discarded and the whole redundant node inequality can be omitted. Thus if at least one proper nonempty overlap occurs, the retained lower bound improves to V0 U+c ε-O(log log n/U), V0=v. Chernoff gives n^-v exp(-c εU+O(log log n))=o(n^-v).

It remains to address a coincidence pattern with all loss inequalities equal and only full-or-empty new-block overlaps, with at least one full overlap. Consider the earliest full-overlap node b in breadth-first order. Its full-prefix feature has positive coefficient by full interaction. Since discarded, it occurred at an earlier node a whose prefix contains the whole prefix of b. The depth of a is at most that of b; prefix sizes increase strictly with depth. Hence a has the same depth j and the same actual prefix set. Before b, all distinct abstract nodes used disjoint new vertex sets. If a,b had different parents, some new block in b's ancestor path would not belong to a's ancestor path. Its vertices, already assigned before a (breadth-first order), are disjoint from a's own new block and all a-ancestor blocks. This contradicts equality of the prefixes. So a,b are siblings with identical new vertex sets. Distinct sibling assignments differ by a nontrivial permutation of these new vertices. The singleton coefficients w_{ {i} } are distinct, and the two scaled score arrays on actual residual features therefore differ. Both have squared norm ℓ_j, and their inner product is strictly smaller than ℓ_j.

The retained vector R on actual features contains all of a's scaled score coefficients, since a preceded the first collision. The b-array D is supported on exactly those features, so R·D<ℓ_j. The redundant b-event nevertheless requires D·F≥ℓ_j U-O(log log n/U). Other full-overlap nodes can be omitted; every empty-overlap node has all its terms retained. The retained bound is R·F≥v U-O(log log n/U), with ||R||²=v. Use Chernoff with parameter U(R+δD), where δ>0 is sufficiently small and fixed. Its exponent is

    -U²[v/2+δ(ℓ_j-R·D)-δ²ℓ_j/2]+O(log log n)+o(1).

The bracket exceeds v/2. This gives o(n^-v). There are finitely many patterns for each T, so the total contribution of all actual collisions to its expected number of good embeddings vanishes. This includes collisions of a new block with a vertex in an unrelated parent path. The full-prefix feature and distinct singleton assumptions are used exactly in the full-overlap case; without them a further analysis of exact symmetries and missing interactions is required.

For collision-free embeddings, new vertex sets of all abstract nodes are disjoint, and the residual feature supports are disjoint: a feature at a node contains a vertex newly introduced at that node, while its other vertices belong only to that node's prefix. It cannot equal a feature of another node, whether ancestor or other branch. Thus (9) applies. There are (n)_(Σ_nodes ℓ_depth) such labeled assignments. We conclude

    E[number of good embeddings of T] → ∏_nodes [I_depth ∫_(interval) e^(-y)dy].       (10)

These are exactly the embedding moments for the independently branching PPP tree. Equation (10) also holds for any finite number of intervals chosen from a fixed finite partition of [-D,D].

## 5. Compact-window tree convergence

For clarity, the embedding-moment conclusion implies the distributional convergence of the finite marked tree; it is not an assumption of independent child scores. Color the nodes by a fixed finite partition of the compact mark window. The expected total number of nodes stays bounded by (10) for paths. For any finite product of rooted colored-tree embedding counts, classify the exact identifications of the images of nodes. The parent map is unique, so the union is again a finite rooted colored tree of depth ≤l, or an impossible pattern contributing zero. Thus all mixed moments are finite sums of the moments in (10), and converge to those for the PPP branching tree. In particular all moments of total node count converge. The latter in the limiting finite-depth Poisson branching tree has finite exponential moments of every finite order: its generating function is obtained by finitely many compositions of exp(λ(z-1)). Hence its moments determine its distribution.

Here is a direct determinacy argument for the entire tree, avoiding a possibly unwarranted assertion that arbitrary embedding-count moments determine their distributions. Tightness of total size implies subsequential tightness of the colored-tree law on the countable set of finite rooted colored tree isomorphism classes. For any subsequential limit, all mixed embedding and size moments agree with the PPP tree because higher size moments give uniform integrability. The total size distribution is the moment-determinate PPP-tree size distribution. If N is total size and E_T is the embedding count of a fixed labeled colored tree T, then E_T≤N^|T|. Consequently the finite measure on integer N given by E[E_T 1_(N∈·)] has finite exponential moments, and its moments E[E_T N^a] determine it. At N=|T| the embedding count is zero unless the tree is isomorphic to T, when it equals the positive automorphism count of T. Thus the probabilities of all isomorphism classes agree. This proves convergence for every finite interval coloring. Refine the partitions; the limiting marks are diffuse and total size tight, yielding the stated compact-window marked-tree convergence. Equation (10) for two paths, with the collision contribution alone, also gives probability o(1) for any accidental shared actual vertex among distinct nodes in the compact tree.

## 6. Removing the windows: a uniform prefix-bin bound

This step is necessary because an extremely low ancestor score could in principle be compensated by a large descendant increment. Define b_(j,n)=U σ_j/h_j→β_j, and for a path let s_j=Σ_(i≤j)b_(i,n)Y_i. The normalized total score is s_l exactly. For all large n the b_(j,n) are positive with strictly decreasing order and positive limiting gaps. With probability tending to one, every feature F_J occurring anywhere among the placements satisfies |F_J|≤C_0 U: apply a fixed-dimensional Chernoff bound and union over O(n^k) actual feature sets, choosing C_0 large. Therefore all increments Y_j are bounded by a fixed constant times U² on this event.

For any j, a union over prefix assignments and the integer bins t_i≤Y_i<t_i+1, i≤j, has expected count at most C exp(-Σ t_i) per bin tuple by (7). Write s'_i=Σ_(a≤i)b_(a,n)t_a, so s_i-s'_i is uniformly bounded (all b bounded and l fixed). The change to cumulative coordinates is invertible lower triangular with diagonal b_(i,n), uniformly bounded above and below. The exact summation identity is

    Σ_(i≤j)t_i=s'_j/b_(j,n) - Σ_(i<j)(1/b_(i+1,n)-1/b_(i,n))s'_i.    (11)

All coefficients of the earlier prefix variables on the right after the minus sign are bounded below by a positive constant. For any fixed integer bins of the s'_i coordinates, at most a bounded number of integer t-tuples map into them (uniform bounded inverse). Therefore the sum of exp(-Σ t_i) over tuples with s'_i≤K_i for all i<j and s'_j≥R is bounded by C(K_1,...,K_(j-1)) exp(-R/b_(j,n)), with constant uniform in n: use (11) and geometric series in the integer cumulative bins. The same bound holds with actual s_i constraints, adjusting endpoints by fixed constants. For j=1 this is just the upper-tail union bound.

It follows inductively that for any η>0 there are finite K_1,...,K_l for which, with liminf probability ≥1-η, all paths at all depths j satisfy s_j≤K_j. Choose K_1 first large, and then each K_j large conditional only on the *event* that earlier bounds hold; the union calculation just proved bounds the unconditional probability of a violating path with earlier bounds. No conditional independence is used.

Fix a final cutoff x. With all the upper prefix bounds in place, the expected number of full path assignments with s_l≥x and s_i<-R for some i<l tends to zero uniformly as R→∞. Apply (11) again: the final cumulative variable has a summable positive tail, each earlier cumulative variable has a summable negative tail; restricting one to below -R gives an extra exp(-cR). The event of a very low s_l is excluded by s_l≥x. Thus with arbitrarily high probability every path contributing above x has all its cumulative scores in a fixed bounded box, and hence every individual Y_j in a fixed compact window. This controls all upper-process counts, not merely the maximum. It proves convergence of the untruncated upper process from compact-window tree convergence once the limiting cascade has the same truncation property.

For the limiting cascade, the expected count of all finite path increments in boxes equals the product of the PPP intensities; this follows by successive Campbell integration. Under x_i=β_i y_i its density is ∏(I_i/β_i) exp(-Σ x_i/β_i). The exact continuous analogue of (11) gives the same summable prefix bounds and lower-prefix truncation. Hence the cascade has finitely many leaves above every fixed cutoff almost surely, and all such leaves lie within some random finite increment window. More formally the probability of leaving deterministic expanding windows goes to zero by the same η argument. The maximum is finite; it exists as a maximum since each top PPP point has descendants down to finite depth and only finitely many leaves exceed any given finite value. Counts and maximum converge by truncation. The diffuse mark distribution ensures no ties between distinct leaves almost surely. The finite common-prefix partitions of top leaves likewise converge (use windows, no ties and the compact-tree collision estimate).

## 7. Evaluate the maximum distribution

At the last level, max β_l y has cdf exp(-I_l exp(-x/β_l)). Inductively suppose the subtree maximum M_(j+1) has cdf exp(-C_(j+1)e^(-x/β_(j+1))). The child marks y form a PPP of intensity I_j e^(-y)dy, with independent subtree maxima. The mean number of children whose score β_j y+M_(j+1) exceeds x is

    I_j exp(-x/β_j) E exp(M_(j+1)/β_j).

If E is unit exponential, M_(j+1)=β_(j+1)(log C_(j+1)-log E) in distribution. Since β_(j+1)/β_j<1, the exponential moment equals C_(j+1)^(β_(j+1)/β_j) Γ(1-β_(j+1)/β_j). The marked PPP zero-count probability proves (6). This is a Gumbel distribution with explicit scale β_1 and shift β_1 log C_1. It may be represented as a hierarchical Cox upper process, with the final-level intensity conditioned on the ancestor tree.

## 8. Scope and remaining obstacles

This gives a candidate full fluctuation law for arbitrarily many roots in the fully interacting, distinct-singleton class, including critical greedy blocks and any number of strictly separated densities. The method is finite joint graph-feature tilting + variance caps + compact rooted-tree embedding moments + uniform cumulative truncation. It does not model the graph as globally independent Gaussian variables. The general leading-order theorem already covers all patterns; this new result addresses an extensive class of previously unresolved unbalanced patterns. Equal singleton signatures are not inherently an obstacle if the incremental block arrays have no exact permutation symmetries, but the proof above intentionally uses the simpler sufficient condition. For missing full-prefix features or symmetric intermediate arrays, the collision-free tree description need not hold as stated (e.g. one parent permutation may give the same parent score but different continuation scores). Those cases remain to be classified. Disconnected support may instead use the mixed-component results of the companion note. No new original-problem count claimed. Independent mathematical review and current-literature comparison are needed, including comparison with Gaussian GREM cascade theory and any graph-specific extensions of arXiv:2306.06243.
