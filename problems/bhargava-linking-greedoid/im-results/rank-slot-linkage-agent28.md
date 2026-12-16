# Ordered marginal-slot linking representation of concave tree optima

Agent 28, 2026-12-03. Complete affirmative candidate for Grinberg–Petrov, EJC 28(3) (2021), P3.6, Question 29, equivalently arXiv:1909.01965v5 Question 6.5. Independent mathematical reviews and priority review pending. The theorem below treats a general explicit tree model; identification with the newly posed Grinberg–Liber Questions 6.1–6.2 (arXiv:2612.02365v1) requires their full definitions, not yet available.

## Theorem

Let T be a finite rooted tree with ground set X its marked leaves (remove branches containing no marked leaves). Write X_v for the leaves below v, n_v=|X_v|. At each vertex v let f_v be a real-valued function on {0,...,n_v} with nonincreasing discrete increments. For S⊆X define

    Φ(S)=Σ_v f_v(|S∩X_v|).

For every k, let F_k be all k-subsets attaining the maximum Φ among k-subsets. There is a finite directed acyclic graph, with ordered distinct sources s_1,...,s_n and distinct terminals indexed by X, such that S∈F_k iff there exist k pairwise vertex-disjoint directed paths from s_1,...,s_k onto S. Thus their union is a linking greedoid. The construction permits arbitrary signed increments and all ties.

Moreover the entire family is represented over every field K with at least 2^n elements (including any infinite field): there is an n×n matrix M with columns indexed by X such that S∈F_k iff det M[1:k,S]≠0. In particular M is invertible. For n≥2 any uniform bound valid for all such tree models must require at least n elements.

## Proof: subtree optima and ties

Subtract each constant f_v(0); this changes no maximizer. For each v, let F_v(k) be the optimum for its subtree alone at size k, and A_v(i)=F_v(i)−F_v(i−1) for 1≤i≤n_v. At a leaf A_v is simply its one increment.

Induct on subtree height. At internal v let B_v(1)≥...≥B_v(n_v) be the sorted multiset union of the children's marginal lists A_c. By induction those lists are nonincreasing. The largest k entries can be selected as prefixes of the individual lists: order equal values consistently with each child's rank. Every allocation of k leaves among children has objective at most f_v(k)+Σ_{i≤k} B_v(i), and a prefix allocation attaining this value exists. Therefore

    F_v(k)=f_v(k)+Σ_{i≤k}B_v(i),
    A_v(i)=B_v(i)+f_v(i)−f_v(i−1).

The list A_v is nonincreasing. For a particular allocation (k_c) and subset S, equality holds precisely when (i) every S∩X_c is a subtree maximizer at size k_c, and (ii) the multiset union of the child prefixes A_c(1),...,A_c(k_c) is exactly the first k entries of B_v. Indeed the sorted entries of any selected multiset are termwise at most the sorted top k; equality of sums forces equality at every rank. Condition (i) is forced because the sum of the nonnegative losses inside the children must vanish. This characterization holds also for k=0.

**Tie property.** If A_v(i)=A_v(j), i<j, then B_v(i)=B_v(j): each of the two summands defining A_v is nonincreasing, so equality of their sum forces equality of both. Consequently every slot subset whose A_v-values have the multiset of the first k A_v-values has B_v-values with the multiset of the first k B_v-values. This is the reason no genericity or tie-breaking of the original objective is required.

## Network and strong induction invariant

Create a rank-slot vertex (v,i) for each 1≤i≤n_v. At each internal v put the directed arc

    (v,i) → (c,j)    iff c is a child of v and B_v(i)=A_c(j).

For each marked leaf x add a separate terminal x with one incoming arc from (x,1). The root slots in natural rank order are the sources. The graph is acyclic; all arcs go down the tree or to a terminal.

Prove the stronger statement for every v: if I is any k-element subset of its slots whose multiset of A_v-values equals the top k of A_v, then there exists a linkage from I onto S⊆X_v, |S|=k, iff S attains F_v(k).

At a leaf the statement is immediate, as is k=0. At an internal node the tie property shows that the B_v-values of I equal the top-k multiset of the merged list. Any linkage first uses k distinct child slots. Their A-values therefore equal precisely that merged top-k multiset. If k>0, write t=B_v(k). Every occurrence strictly above t in the union is selected, none below t is selected, and only the number of occurrences equal to t is free. In each child the selected slots thus have the same A-value multiset as its prefix of the corresponding length k_c. By induction the downstream linkage is equivalent to subtree optimality there; the allocation characterization proves S optimal. For the converse, choose the first k_c slots of each child according to the given optimal S. Their A-value union equals the B-value multiset of I, so match I bijectively to those slots by equal values using the prescribed arcs. In each child apply induction to its selected prefix and S∩X_c. These subgraphs are disjoint, and the arcs between layers have distinct endpoints. Combining the paths gives the required linkage. This completes the induction. In particular I the first k root slots yields exactly F_k.

After contracting unary vertices (sum their f functions, preserving concavity) the tree has at most 2n−1 vertices for n≥1; the construction has O(n²) slots and O(n³) arcs. It is finite even without contraction. If n=0 the empty family of sources/terminals gives the required empty linkage.

## The original Bhargava question, including signed ultrametrics

Let E be the finite set of the original question, w:E→R arbitrary, and d on unordered distinct pairs satisfy d(x,z)≤max(d(x,y),d(y,z)) for distinct triples. Its perimeter is

    PER(S)=Σ_{x∈S}w(x)+Σ_{{x,y}⊆S}d(x,y).

For |E|≥2, recursively split each nonsingleton cluster C at D_C=max_{x≠y∈C}d(x,y). The relation x=y or d(x,y)<D_C is an equivalence relation by the ultrametric inequality; there are at least two classes. Nonsingleton child diameters are strictly smaller than their parent's. The resulting rooted cluster tree has singleton leaves. The distance between two different leaves equals the diameter of their least common ancestor.

Write r for the root and p(v) for the parent of nonroot vertex v. For every S of size k, telescope the contribution of every pair to obtain the exact identity

    PER(S)=D_r binom(k,2)
      + Σ_{v internal, v≠r}(D_v−D_{p(v)}) binom(|S∩X_v|,2)
      + Σ_{x∈S}w(x).

The first term is constant at fixed k. Every internal coefficient is negative, so its function of the selected count has nonincreasing increments (even when D_r or some distances are negative); leaf functions are linear weights. The theorem applies, and the empty or singleton ground set is immediate. Therefore every finite Bhargava greedoid in the exact original question has a linking representation. The construction does not rely on positivity of the original distances or weights. The same proof works in any totally ordered abelian group if all values and increments lie there.

## Field bound for the explicit concave-tree model

Put a distinct commuting indeterminate z_e on every arc of the constructed DAG. Let P_{i,x} be the sum of the products of the variables along every directed path from s_i to x. The determinant of the leading k rows in columns S is the signed sum over all vertex-disjoint path families from those sources onto S: expand the determinant, and cancel intersecting families by exchanging the tails of the lexicographically first intersecting pair at the earliest shared vertex in a fixed topological order (choose the pair by source indices among paths at that vertex). Earlier portions and the first intersection are unchanged by this involution, while the endpoint permutation changes by a transposition. It works over any characteristic.

Every disjoint family uses distinct arcs; its edge set determines the paths uniquely, including their starting vertices and terminal assignments. Thus the remaining distinct multilinear monomials have coefficients +1 or −1, and no feasible minor vanishes identically over any field. Every infeasible minor is identically zero. Take H to be the product of all feasible nonempty leading minors. This is a nonzero polynomial over K with degree in each individual z_e at most the number of nonempty feasible subsets, at most 2^n−1. For a field of size at least 2^n, a nonzero polynomial of degree in each variable less than |K| cannot vanish on every point: induct on the number of variables by choosing a nonzero coefficient polynomial, specializing the other variables to make that coefficient nonzero, and choosing a value outside the univariate root set. Infinite fields work by the same reasoning. Specialize at a point with H≠0. This preserves exactly the feasible leading minors, including the full determinant. If there are no variables or n=0 use the empty product and determinant convention.

For the universal lower bound take all f_v identically zero, making every subset feasible. If n≥2, normalize every nonzero first-row entry to one by rescaling its column. All two-column leading minors must be nonzero, so the normalized second-row entries must be pairwise distinct. This requires at least n field elements. The upper bound is not asserted sharp; the Bhargava-specific finite-field bound in Grinberg's Gaussian representation work is a separate prior result.

## Reproduction and status

The independent literal subset-versus-vertex-capacitated-flow checker [verify_linking_agent28.py](../sims/verify_linking_agent28.py) tested 360 randomly generated concave profiles, 40,880 exact subset/flow decisions, including signed and tie-heavy data, seed 20261203; all passed. It corroborates, but is not a premise of, the general proof. Source details and novelty limitations are in [source scope](../resources/source-scope.md). No independent reviewer has yet accepted this manuscript; no verified original-solution increment.
