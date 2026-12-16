# Finite staircase reconstruction and rigidity of the shifted-standard-tableau tree

Agent49, 2026-12-02. Analytic solution of the automorphism assertion of Worley Problem 2. The separate scalar rank-census assertion is resolved by the subsequent [modular rank-census proof](modular-rank-census-agent49.md).

## 1. Shape model and intrinsic distances

A strict partition is represented by its finite set S of distinct positive parts, with rank r(S)=Σ_{p∈S}p. Unmarked shifted standard tableaux are saturated paths of strict partitions from the empty partition. A child of a tableau is given by one of the following moves on its shape: insert 1 if absent, or replace p∈S by p+1 if p+1 is absent. Each move gives one child and different moves give different shapes. Thus the rooted descendant tree depends only on shape.

Let δ_w={1,...,w} be the staircase, with δ_0 empty, and T_w=w(w+1)/2. A shape has exactly one child precisely when it is a staircase: the largest part can always increase if the shape is nonempty; any internal gap gives another increment or permits insertion of 1. The empty shape also has exactly one child.

Write w=max S for a nonempty shape. The minimum distance d from a node of shape S to a descendant with exactly one child equals T_w−r(S). Indeed δ_w is the smallest staircase containing the shifted diagram of S, and there is a saturated path to it. For example, repeatedly increment a part into a gap, or insert 1; until all positions up to w are occupied, at least one such move is possible without increasing w. All these moves increase rank by one. No smaller staircase can contain the longest row; every larger one requires strictly more steps.

Thus d is an invariant of the rooted descendant tree. Every child other than the one obtained by incrementing the top part has distance d−1. The top-increment child has distance d+w, because the target staircase rank increases by w+1 while the shape rank increases by one. It is the unique child with nonnegative distance increase. Hence the rooted descendant tree identifies that child and the value w, and then r(S)=T_w−d. For the empty shape the unique child has the same distance zero, identifying w=0. The assertions remain valid at a staircase, when the other children are absent.

## 2. Shortest completions and the finite complementary shape

Follow the intrinsically distinguished top-increment child t times. Put A=S\{w}, N=w+t; the resulting shape is S_t=A∪{N}. Let C_t denote the number of shortest paths from this node to a node having exactly one child. This is a finite rooted-tree invariant. Each path ends at δ_N in shape, and each sequence of legal moves is one path of tableaux.

Within the finite lattice of strict partitions with maximum part at most N, set complementation in [N] reverses the edges: a swap of occupied p and empty p+1 becomes its reverse, and insertion of 1 becomes removal of 1. Consequently reversing and complementing a shortest completion gives a saturated path from the empty shape to M_t=[N−1]\A. Write g(M) for the number of such paths. Then C_t=g(M_t) and M_{t+1}=M_t∪{N}. The rank of M_t is m=T_{N−1}−Σ_{a∈A}a, already determined by w,r(S),t.

## 3. Shifted hook product, proved by recurrence

For a finite set M of positive integers put m=ΣM. The shifted hook count is

g(M)=m! ⋅ ∏_{p∈M}1/p! ⋅ ∏_{p>q, p,q∈M}(p−q)/(p+q).

For completeness, denote the product on the right by H(M). H(empty)=1. A downward move decrements p∈M, removing it if p=1, provided p−1 is not another part. Its ratio H(M_p)/H(M) equals

(p/m) ⋅ ∏_{q∈M\{p}} ((p−q−1)(p+q))/((p−q)(p+q−1)).

If p−1 is present, the product vanishes, so we may sum over all p. For p=1, the ratio also holds because the zero part contributes a factor of absolute value 1 and 0!=1.

To verify the sum is one, consider the rational function

R(z)=∏_{q∈M} ((z−q−1)(z+q))/((z−q)(z+q−1)).

The possible poles q and 1−q are distinct, simple, and paired by R(1−z)=R(z). At z=p the residue is −2p/(2p−1) times the product over q≠p in the ratio. Canceled poles have residue zero. In (z−1/2)(R(z)−1), the residues at p and 1−p are both −p times that product. Each factor of R is 1−2q/z²+O(z^−3), so this rational function is −2m/z+O(z^−2) at infinity. Its coefficient of 1/z equals the sum of its finite residues (by elementary partial fractions). Therefore the sum of p times the ratio products equals m. The hook product satisfies the downward path recurrence, proving the formula by induction on rank.

## 4. Recover every part from shortest-completion ratios

The product formula applied to M_{t+1}=M_t∪{N} gives

C_{t+1}/C_t = (m+N)!/(m!N!) ⋅ ∏_{q∈M_t}(N−q)/(N+q).

The complete product for q=1,...,N−1 is (N−1)!N!/(2N−1)!. Rearrangement yields the exact invariant

**R_A(N) = ∏_{a∈A}(N+a)/(N−a) = C_{t+1} m! (2N−1)! / [C_t (m+N)! (N−1)!].**

The intrinsic rooted descendant tree therefore determines the rational function R_A: values at all integers N≥w determine it uniquely. Its positive poles, with no possible cancellation by negative zeros, are precisely A.

In fact only w−1 ratios, at N=w,...,2w−2, suffice (none if w=1). Suppose two lower-part sets A,B⊂[w−1] have equal evaluations. Cancel the common factors, and cross multiply. The difference of the two monic products has degree at most |A Δ B|−1≤w−2. It vanishes at w−1 distinct points, so is identically zero. Equality of positive poles implies A=B. Every invariant used here is readable within a finite rooted neighborhood: the top-increment chain and the shortest-completion paths up to the largest relevant staircase, with one more level for testing child degree. For example depth T_{2w}+2 is a sufficient bound for a nonempty shape of width w.

We have thus proved the stronger local assertion: the rooted descendant trees of two nodes are isomorphic **if and only if** their strict partition shapes agree.

## 5. Rigidity

The empty tableau is the root. It is also intrinsically fixed in the undirected tree, as the unique degree-one vertex: all nonroot nodes have a parent and at least one child. Any automorphism fixes the root and preserves rooted descendant trees. At each node its children have distinct shapes, hence pairwise nonisomorphic rooted descendant trees by §4. Once the node is fixed, every child must be fixed. Induction on depth fixes every node. The automorphism group is trivial.

## 6. Scope and diagnostic

The proof requires the rooted-tree structure, specifically the presence and shortest-path multiplicity of nodes with exactly one child, not just the total number of nodes at each depth. It does not itself show that the scalar descendant rank census uniquely determines the shape; the subsequent [modular proof](modular-rank-census-agent49.md) establishes that stronger assertion. Distinct tableau nodes of the same shape necessarily have the same census; the meaningful census assertion is discrimination of different shapes. This distinction prevents a premature claim of both assertions of the notebook problem.

The [standard-library diagnostic](../sims/shifted_tree_agent49.py) independently verifies the complementary-state path recurrence, exact hook product, top-increment distance and finite reconstruction signatures for widths 1 through 10 (2,046 states, 1,023 exact-width shapes). Its separate rank-census screen finds finite-prefix collisions, which are not counterexamples to the infinite-census assertion. The rigidity proof is analytic and uses no finite cutoff assumption. See [source notes](../resources/source-and-priority.md); independent review and external priority pending.
