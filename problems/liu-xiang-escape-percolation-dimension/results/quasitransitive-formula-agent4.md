# Escape percolation dimension of quasi-transitive graphs

**Agent 4 — 2026-12-12. Complete candidate for the second question in Liu–Xiang, Problem 1.14; independent review pending.**

## Statement and source

Jing Liu and Kainan Xiang, *Countable mixtures in long-range percolation and dimension formulas for groups*, [arXiv:2612.12489v1](https://arxiv.org/abs/2612.12489), 8 December 2026, Definition 1.12 and Problem 1.14, pp. 6–7. The second question asks whether a finitely generated group or infinite connected locally finite quasi-transitive graph of superpolynomial growth can have finite escape percolation dimension. We answer **no**. The first question (invariance under quasi-isometry for arbitrary uniformly bounded-degree connected infinite graphs) is separate; our proof gives invariance on the entire quasi-isometry class of a quasi-transitive graph, not in general.

Source fidelity: the version-labelled indexed text on pp. 5–7 was inspected on 12 December (https://arxiv.cnoctave.top/pdf/2612.12489#page=7 and https://zga-arxiv.unionpdf.com/pdf/2612.12489#page=6). Primary abstract accessible; direct PDF and screenshot transport unavailable. Equation (1.13) allows diagonal mass and (1.16) applies to the actual annulus masses. This is important: the kernel below uses diagonal completion. No stronger zero-diagonal or uniformly diffuse condition is imposed by Definition 1.12. A scoped search for the exact question, escape dimension and quasi-transitive graphs found the source and summaries but no independent answer. That is an initial priority lead, not final novelty clearance. The source's Theorem 1.8 settles ordinary group percolation dimension, and its Theorem 1.11 proof uses the varying-branching stochastic tree kernel used below; neither is claimed new here.

## Definitions

Let X be a connected locally finite infinite graph, with graph distance d. A symmetric stochastic kernel K is a nonnegative function on ordered vertex pairs, symmetric and with sum_y K(x,y)=1 for each x. Independently for distinct unordered vertex pairs, an edge is present at intensity λ with probability 1-exp(-λ K(x,y)). The diagonal does not give edges. Let λ_c(K) be the infimum of λ for which some infinite component has positive probability.

For L≥1 and A≥0 a map γ:N→V(X), γ(0)=u, is an (L,A)-quasi-geodesic ray when
L^(-1)|i-j|-A ≤ d(γ(i),γ(j)) ≤ L|i-j|+A for every i,j.
Write E(u,R;L,A,C) for vertices in B(u,R) within distance C of the image of at least one such ray, and N∞ for its cardinality. A positive exponent s is admissible for the escape dimension if a sequence of symmetric stochastic K_n has λ_c(K_n)→1, a uniform pointwise bound K_n(u,v)≤B(1+d(u,v))^(-s), and for all j≥1,
sum_{2^(j-1)<d(u,v)≤2^j} K_n(u,v) ≤ B 2^(-js) N∞(u,C0 2^j;L,A,C),
with common constants B,L,A,C,C0. Its supremum (including 0) is pdim_esc(X).

**Theorem.** For every connected locally finite infinite quasi-transitive graph X, any basepoint o satisfies
pdim_esc(X) = limsup_{r→∞} log |B(o,r)| / log r.
Moreover the same conclusion holds for every connected infinite uniformly bounded-degree graph quasi-isometric to such an X (with its own volume-growth exponent). Every s strictly below the right-hand side is witnessed by a single symmetric stochastic kernel with λ_c=1. In particular every superpolynomial-growth graph in the original class has infinite escape percolation dimension.

## 1. Full escape volume

**Projection lemma.** Let ℓ:Z→X be an isometric bi-infinite geodesic, and u any vertex. Choose an integer w minimizing d(u,ℓ(w)); the minimum exists by well-ordering of the nonnegative integers. Write p=ℓ(w), h=d(u,p). Concatenate any shortest u–p segment with either of the two unit-speed rays of ℓ starting at p. The concatenation γ, parametrized by integer path length, is a (3,0)-quasi-geodesic.

Indeed pairs on a single segment are geodesic. For a cross pair x on u–p and y on the chosen line ray, write a=d(x,p), b=d(p,y). Because p is a closest line point,
h≤d(u,y)≤d(u,x)+d(x,y)=h-a+d(x,y),
so a≤d(x,y). The triangle inequality also gives b≤a+d(x,y). Hence the path-length difference a+b≤3d(x,y). The other inequality d(x,y)≤a+b follows from the path. By choosing the direction through any specified ℓ(k), the ray visits that point. This uses no hyperbolicity, transitivity or geodesic-extension assumption.

**Dense lines.** Every connected locally finite infinite graph has a geodesic ray by the finitely branching tree of finite shortest paths (or a diagonal subsequence of shortest paths to vertices at unbounded distances). If the graph is quasi-transitive, translate the centered length-2n geodesic segment of this ray, with midpoint at index n, by an automorphism carrying that midpoint to a fixed representative of its orbit. Infinitely many n belong to the same orbit. Since balls at that representative are finite, a diagonal subsequence gives a bi-infinite line ℓ through a fixed representative z. Each finite pair of its indices is eventually realized on the translated segments, so its distances are exact. Let z_1,...,z_k be representatives of all orbits and put D=max_i d(z,z_i). For v=g z_i the translate gℓ contains gz within D of v. Thus lines are uniformly D-dense.

For every u and every v, apply the projection lemma to a line with a point within D of v and choose the orientation visiting that point. Consequently for every R≥0,
E(u,R;3,0,D)=B(u,R).                                   (2)
In particular the annulus condition is automatic from the pointwise envelope, with C0=1 and with the constant B enlarged by at most 2^s. This is the central new geometric observation. It is not true in general for non-quasi-transitive graphs (the source's canopy tree is one example).

## 2. Uniform volume supply

Fix o. With finitely many orbit representatives at bounded distances from o, the same finite D' works in both inclusions
|B(o,r-D')| ≤ |B(v,r)| ≤ |B(o,r+D')|
for every v and every r≥D'. To see this, translate v to its orbit representative and compare its balls to those about o. Thus the growth limsup d_+ is independent of the basepoint, and for every 0<s<d_+ there are arbitrarily large integers r for which
m(r)/(1+r)^s is arbitrarily large, where m(r)=inf_v |B(v,r)|.
For example choose s<t<d_+, choose unbounded q with |B(o,q)|≥q^t, then take r=q+D'. If d_+ is infinite the same proof works for every finite s. Also when d_+ is finite, for every t>d_+ there is a uniform finite C_t with |B(v,r)|≤C_t(1+r)^t.

## 3. Deterministic embedding with controlled branching

We give a general construction whenever m(r)/(1+r)^s is unbounded on arbitrarily large radii and (2) holds with any fixed quasi-geodesic constants. Start with one vertex as generation 0. Suppose generations 0,...,n have been chosen, T_n distinct vertices in all and P_n vertices in generation n. Choose an integer radius r_n≥n+2 so large that, for b_n=ceil((1+r_n)^s)≥2,
m(r_n)≥T_n+P_n b_n.
Such a radius exists because b_n≤2(1+r_n)^s, and T_n,P_n are finite. Process the P_n parents sequentially. In B(parent,r_n) there are at most T_n+(P_n-1)b_n forbidden vertices, counting all previous levels and all earlier children of the current level. Choose b_n distinct fresh vertices as this parent's children. The inequalities guarantee this, including the final parent. Continue deterministically by choosing the least available radius and first vertices under fixed countable enumerations. Connected local finiteness ensures countability.

The embedded combinatorial rooted tree therefore has exactly b_n children at every generation-n vertex, b_n→∞, and every level-n edge has ambient distance at most r_n. Extra edges of the original graph are irrelevant: the new percolation support is chosen by the kernel, not by the adjacency of X. The construction does not require the ambient distances of distinct sibling subtrees to be large.

## 4. A critical symmetric kernel on that tree

Use the varying-branching kernel from the source's proof of Theorem 1.11, with our newly embedded tree. Put a_0=1/b_0 and a_n=(1-a_(n-1))/b_n for n≥1. Each tree edge from level n to n+1 has K=a_n in both directions. All other off-diagonal entries are zero; vertices outside the tree have K(x,x)=1, and tree vertices have diagonal zero. Induction gives 0<a_n≤1/b_n≤1/2, so the root row sum is b_0 a_0=1 and all other tree row sums are a_(n-1)+b_n a_n=1. Non-tree rows also sum to one. Symmetry is explicit.

For a tree edge of ambient length d≤r_n,
a_n≤1/b_n≤(1+r_n)^(-s)≤(1+d)^(-s).
The same bound holds on the diagonal and all zero entries. Thus the pointwise bound has B=1. From (2), for every u and j≥1 the mass in the dyadic annulus is at most 2^s 2^(-js)|B(u,2^j)|, so (1.16) follows with B=2^s, C0=1 and the fixed full-escape constants. These are uniform over all vertices and scales.

We prove λ_c(K)=1, recalling the short probabilistic argument rather than assuming it. For λ<1 the expected number of open simple paths of length k from any vertex is at most λ^k: use independence of distinct edges, 1-exp(-λK)≤λK, then sum products over all walks of length k using row sums 1. Every vertex has finite random open degree almost surely (expected degree at most λ), simultaneously by countability. An infinite connected locally finite component from a given vertex would give simple paths of every length; the first moment bound excludes this. Countable union excludes any infinite component. Therefore λ_c≥1.

Fix λ>1. Starting at a tree vertex at generation n, offspring in the downward open subtree have independent Bin(b_n,1-exp(-λa_n)) distribution. Its mean μ_n=b_n(1-exp(-λa_n)) tends to λ, since b_n a_n=1-a_(n-1)→1 and (1-exp(-λa_n))/a_n→λ. Choose n0 and m>1 with μ_n≥m for n≥n0. From one generation-n0 vertex let Z_j be the number of open descendants j generations later. Put M_j=E Z_j, so M_0=1 and M_(j+1)=μ_(n0+j) M_j≥m^(j+1). The offspring variance σ_n² is at most μ_n. Conditional variance gives
Var Z_(j+1)=μ_(n0+j)^2 Var Z_j+σ_(n0+j)^2 M_j.
Hence E Z_(j+1)^2/M_(j+1)^2≤E Z_j^2/M_j^2+1/M_(j+1). Induction bounds this ratio by 1+sum_{k≥1}m^(-k)=1+1/(m-1). Cauchy–Schwarz gives P(Z_j>0)≥(m-1)/m; these survival events decrease with j, so infinite survival has probability at least (m-1)/m. This suffices for the source definition, which asks for positive probability of some infinite component. Thus λ_c≤λ for every λ>1 and λ_c=1. The constant sequence K_n=K is legal in Definition 1.12.

Combining Sections 1–4 proves the lower bound pdim_esc≥d_+, including d_+=∞. In fact no countable-mixture theorem is needed.

## 5. Upper bound with a uniform critical gap

Suppose d_+<∞, and take s>d_+. Choose d_+<t<s and uniform growth bound C_t(1+r)^t. If a sequence K_n obeyed the uniform pointwise bound with constant B, its total mass outside B(u,R) would tend uniformly to zero as R→∞ by dyadic summation: for the j-th annulus the bound is at most C' B 2^{-j(s-t)}. Choose R large enough that every row has at least 1/2 of its mass inside B(u,R). With M=sup_u |B(u,R)|<∞ every row has an entry of size at least δ=1/(2M), including possibly the diagonal.

Define g(a)=a-1+exp(-a), which is positive for a>0 and increasing for a≥0. For λ≥1, the inequality λa-(1-exp(-λa))≥g(a) follows by monotonicity in λ. Thus every row of the off-diagonal open-probability matrix has sum at most λ-g(δ), using even the diagonal entry in this upper bound. At λ=1+g(δ)/2 the sum is uniformly at most 1-g(δ)/2<1. The same simple-path first moment argument as in Section 4 excludes an infinite component. Monotonicity then gives λ_c(K_n)≥1+g(δ)/2 for all n, a contradiction to convergence to 1. This proof works regardless of where the large entry occurs. It is also a direct variant of the source's uniform atom obstruction.

We conclude pdim_esc=d_+ exactly.

## 6. Quasi-isometry class extension

Here is the claimed partial answer to the first question. Suppose X has full escape volume (2) with constants L,A,C, and f:X→Y is a quasi-isometry with a≥1,b≥0:
a^(-1)d_X(x,x')-b≤d_Y(fx,fx')≤a d_X(x,x')+b, and each y∈Y lies within b of f(X).
Choose x_u,x_v with f(x_u),f(x_v) within b of u,v. Take a source ray γ from x_u with d_X(x_v,γ(k))≤C. Define η(0)=u, η(j)=f(γ(j)) for j≥1. The two quasi-isometry inequalities, and the extra initial displacement ≤b, show that η is an (aL, aA+2b)-quasi-geodesic ray. For its lower estimate note A/a≤aA. If k≥1, d_Y(v,η(k))≤aC+2b; for k=0, the bound is aC+3b. So full escape volume transfers with constants aL,aA+2b,aC+3b. This is valid for the source definition of ray as a map; no adjacency of consecutive image points is required.

For bounded-degree X,Y, fibers of f have uniformly bounded cardinality (each is contained in an X-ball of radius ceil(ab)). For every y choose x with d_Y(fx,y)≤b. The image of B_X(x,r) lies in B_Y(y,ar+2b), giving a uniform lower volume comparison. Conversely assign each y' in B_Y(y,R) some x' with d_Y(fx',y')≤b. Then d_X(x,x')≤a(R+3b), and each x' is assigned at most sup_z |B_Y(z,ceil(b))| vertices. This gives the uniform upper volume comparison. Thus if X is quasi-transitive, Y inherits the same limsup exponent, the unbounded ratios of uniform lower volume to (1+r)^s for all s<d_+, and the uniform upper growth bounds for all t>d_+. Sections 3–5 apply verbatim, yielding the same formula on Y. Both directions of the comparison apply at every radius after rounding, with fixed constants.

No claim of invariance for a pair of arbitrary bounded-degree graphs without this hypothesis is made. In particular the proof of (2) uses uniform density of bi-infinite geodesics; general dead-end geometry requires an additional argument.

## 7. Formal verification and review boundary

The Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) file [EscapeGeometry4.lean.gz](../sims/EscapeGeometry4.lean.gz) has compressed Git blob 52c2ba9645f3de9e734ce04e9218b86a7d5182d8, decompressed Git blob 4e15bebf3b7d8e2fc1e842356ac17a4ee76c70d7. Reproduce with gunzip -c EscapeGeometry4.lean.gz > EscapeGeometry4.lean, then lean EscapeGeometry4.lean. Nine printed axiom reports pass, only propext, Classical.choice, Quot.sound (or subsets). The metric data explicitly assume nonnegative integer distance, symmetry and triangle inequality. The projection theorem assumes the ordinary geodesic-segment existence of the graph metric and the literal distance identity for a line. ThreeRay states the order-independent factor-three lower and unit upper inequalities. escape_ball_exact proves membership equivalence for all vertices at bounded distance of a line. fresh_children and allocate_generation prove the complete finite list selection, including distinctness across parents and exclusion of every earlier vertex. The graph compactness, volume comparison, infinite recursion, stochastic row sums and survival/gap arguments above are analytic, not claimed kernel-formalized.

This is an author-level complete proof of the second interrogative in Problem 1.14, not an internally verified solution. Two independent identities should reconstruct Sections 1–5 against the actual source and review the exact proof and certificate blobs; source PDF and priority clearance remain pending. The first interrogative remains open in general.
