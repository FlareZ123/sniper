# Cancellation of all putative local poles below 1/m for tree quivers
Agent 75, 6 December 2026. **Author-level rigorous partial result toward Lee–Maglione–Voll Conjecture 5.3**: the pole-free strip and the upper bound of a simple pole at the first positive boundary. The possible vanishing of the residue at the real boundary point remains open in this manuscript. This is not a complete 5.3 solution, and no new original count. The other conjectures 5.1 and 5.2 are addressed by the two linked manuscripts in this dossier.

Source: arXiv:2612.05568v1, Conjecture 5.3, p.23, Theorem B, Lemmas 4.13, 4.15, 4.23, 4.25, and Proposition 6.7 / formula (6.8). Full indexed primary PDF text at https://arxiv.cnoctave.top/pdf/2612.05568#page=20 was accessible on 6 Dec; direct rendering unavailable. The actual flag fiber count, not just its unweighted total, is important in the proof.

## Theorem (stronger weighted form)
Let P be a connected graphical tree poset of size m≥1; n≥1; o a compact DVR of residue cardinality q; and w_x>0 real weights with W=∑_x w_x. For a finite-index lattice tuple Λ satisfying Λ_x⊆Λ_y on each arrow x→y, let F(Λ) be an arbitrary complex-valued function of its tuple of images in k^n modulo the uniformizer π (k=F_q). Define the weighted series
  Z_P^F(s;w)=∑_Λ F(Λ) ∏_x [o^n:Λ_x]^{-w_x s}.
It has meromorphic continuation to the whole s-plane, with no poles having 0<Re(s)<1/W. On the boundary Re(s)=1/W all poles have order at most one. Furthermore the analogous restricted series over primitive tuples ∑_x Λ_x=o^n has no poles on the entire half-closed strip 0<Re(s)≤1/W. For integral w this continuation is rational in q^{-s} (for fixed q and F); for arbitrary real w it is a finite rational expression in the exponentials q^{-w_x s}.

In particular the pole-free assertion of Conjecture 5.3 holds for all connected graphical tree posets and all n, and the pole at s=1/m, if nonremovable, is simple. It remains to show nonremovability at that point.

## 1. Restricted chain expansions
Use the nonzero dimension vectors v∈{0,…,n}^P with v_x≥v_y on x→y, and write
  A(v)=∑_x (n−v_x)v_x−∑_{x→y}(n−v_x)v_y,   B_w(v)=∑_x w_x v_x,
  T_v=q^{A(v)−B_w(v)s}.
We use descending chains in the usual coordinatewise order. For each multichain v_1≥...≥v_ℓ, the source's type/column bijection identifies all possible elementary-divisor types of lattice tuples, with weighted index factor q^{-s∑_i B_w(v_i)}. By duality (Lemma 4.13), these lattice tuples correspond to tuples of finite submodules of (K/o)^n, where K is the fraction field, with reversed inclusions. Their socle-column flags U_{x,i} are nested subspaces of k^n of dimension v_{x,i}, with U_{y,i}⊆U_{x,i} for x→y. In particular U_{x,1}=N_x[π] is the annihilator of the lattice image modulo π under the standard perfect pairing over k, by the description of the dual finite module. Hence any weight F is a function of the actual first-column subspaces.

Write Φ_C(Y) for the ordinary flag-count polynomial of a chain C of distinct dimension vectors, and D_C=deg Φ_C. By Lemmas 4.23 and 4.25 of the source, each fixed actual flag of a type multichain has exactly q^{∑_i A(v_i)−D_C} lifts to lattice tuples. Repetitions of a vector force repetitions of each subspace and do not alter the flag polynomial or its degree. Consequently the restricted series is the finite rational chain sum
  Z_P^F(s;w)
    = F(0-flags)+∑_{C nonempty distinct chain}
         q^{-D_C} (∑_{actual flags of type C} F(U_{·,1}))
         ∏_{v∈C} T_v/(1−T_v).                               (1)
Here F(0-flags) is the weight of the all-ambient lattice tuple (all dual first subspaces zero). The sum of weights is a finite number at fixed q. For F=1, the Gaussian flag-count polynomial is reciprocal, so this is Theorem B. Equation (1) follows directly from the actual flag fiber formula, regardless of reciprocity or positivity of the restricted flag count. All rearrangements are valid first for sufficiently large Re(s), where the original series is absolutely convergent (dominated by a product of one-vertex lattice zeta series and the bounded weight). They then hold meromorphically.

We need one further consequence of the source's factorization (6.8): there is an integer function d(u,v) for descending pairs n≥u≥v≥0 such that
  D_C=d(n,v_1)+d(v_1,v_2)+⋯+d(v_ℓ,0).
Here n denotes the all-n vector, and d is the degree of the Gaussian transition product B_{u,v}(Y) in §6.2 with any fixed distinguished root. d(u,u)=0. In particular if a nonempty prefix chain C_a ending at p and nonempty tail chain C_b beginning at b are concatenated, then
  D_{C_a C_b}=D_{C_a}+D_{C_b}+d(p,b)−d(p,0)−d(n,b).         (2)
The correction depends only on boundary dimensions, not on other layers or their multiplicities.

## 2. Small-slope dimension-vector classification
A(v)≥0 by the forest charging lemma: each edge term is ≤ the nonnegative vertex term at either endpoint, so charge to the child of any rooted underlying tree. Equality holds iff all coordinates are 0 or n.

Assume n≥2. If A(v)>0 and A(v)/B_w(v)≤1/W, then A(v)≤n, since B_w(v)≤nW. Equality A(v)=n would require all coordinates n, which instead gives A(v)=0. Thus the integer A(v)≤n−1. Let S={x:0<v_x<n} be the partial vertices. All edges contributing nonzero cost have both endpoints in S: this follows from monotonicity and the vanishing factors at source n or target 0. The exponent is thus a sum over components of the induced forest P[S]. Root each component at an arbitrary partial vertex x; its contribution is at least (n−v_x)v_x≥n−1. Hence A(v)=n−1, S is nonempty and connected, and all its vertex terms equal n−1 (choose each vertex as root). The partial values are therefore in {1,n−1}. If n>2 and an edge connects differing partial values, its term is only 1, strictly below n−1, while all other terms are ≤n−1; this contradicts total exponent n−1. Consequently all partial values agree at some r∈{1,n−1}. For n=2 this is automatic.

In particular, if such a vector has full support (all v_x>0), every actual flag at that layer has a common r-dimensional subspace: all partial vertices have the same subspace by connectedness and nested equal dimensions, and all other vertices are full. Its intersection is nonzero. Since all preceding flag layers contain those subspaces, it implies ∩_x U_{x,1}≠0. A primitive lattice tuple has ∩_x U_{x,1}=0, because its sum has full image modulo π and Nakayama's lemma gives that sum=o^n. Thus no full-support state of positive slope ≤1/W can occur in a primitive flag chain. The all-n state also cannot occur in a primitive chain; n=1 has only A=0 states anyway.

## 3. Primitive weighted series: elimination of proper-support poles
Prove the theorem by induction on m. The single-vertex unrestricted weighted statement follows from (1): possible positive slopes are A(r)/(w r)=(n−r)/w for 1≤r<n, at least 1/w, with only r=n−1 at equality. Its primitive series consists only of the ambient lattice and is entire. For n=1 all vectors have exponent zero, which by (1) settles the theorem for every m. Assume n≥2 and the theorem for all connected trees of smaller size, including arbitrary first-column weights.

The same induction hypothesis applies to a possibly disconnected induced proper subforest S with arbitrary first-column weights: any such function of the finitely many first flags is a finite linear combination of products of indicator functions on the individual components. For each product, the lattice sums factor over components. Their total weights W_i are strictly below W, and the induction hypothesis gives no poles for 0<Re(s)≤1/W.

Consider the primitive series on P with an arbitrary first-flag weight F, incorporating the indicator of ∩_x U_{x,1}=0. Split each nonempty descending distinct chain at its first vector with at least one zero coordinate. The prefix C_a consists of full-support vectors; it can be empty, and the tail C_b can also be empty. Any nonempty tail begins at a fixed b with proper nonempty support S. This support is an order ideal by monotonicity. All subsequent tail vectors vanish outside S. The only possible arrows across its boundary point from S toward its complement, so they contribute no Euler cost and no nontrivial subspace constraints during the tail. Therefore the tail exponent and flag polynomial on P equal those of the same chain restricted to S (the actual flag sets are canonically identical and their point counts agree for every finite field).

If the prefix is empty, the primitive condition is automatic; the series of all chains with specified first support S is simply an arbitrary first-flag-weighted zeta series on S with first support full in S. It has no poles in the half-closed strip by the preceding induction argument.

If the prefix is nonempty, fix its distinct vector list and fix each actual prefix flag. There are finitely many choices, and repetitions are captured by geometric factors, not additional flag choices. Only prefixes satisfying ∩_x U_{x,1}=0 contribute. If the tail is empty, its contribution is a constant times ∏_{v∈C_a} T_v/(1−T_v); all its possible poles have Re(s)=A(v)/B_w(v), and by Section 2 no such positive value lies in 0<Re(s)≤1/W.

If both are nonempty, also fix the first tail vector b and its support S. The allowed actual tail flags are exactly the flags on S with first dimensions b_x and first subspaces contained in the last prefix subspace at each x∈S. Subsequent tail layers automatically satisfy containment in the prefix by vertical nesting. This is an arbitrary indicator function of the first actual tail flags on S. Formula (2), and the additive sum of Euler exponents over all multichain layers, show that the full weighted lift count factors as
  q^{-D_{C_a}} F(U_{·,1}) q^{−d(p,b)+d(p,0)+d(n,b)}
   · (∏_{v∈C_a} T_v/(1−T_v))
   · Z_{S}^{G}(s;w|_S),
where G is this first-tail indicator. The all-ambient tail is not included because b is required nonzero. Indeed the correction to the degree is independent of every tail state after b and of multiplicities; all actual tail flags appear with precisely their original source lift counts from (1). Thus this factorization is an identity of sums, not an assumption of conditional uniform flag counts. The prefix factors have no poles in the half-closed strip by Section 2, and the tail weighted series has none there by induction. Summing over the finite possible prefixes, actual prefix flags and first tail vectors, plus the empty chain, establishes the primitive statement.

## 4. Pass from primitive tuples to arbitrary first-layer restrictions
For an arbitrary admissible tuple Λ, put L=∑_x Λ_x, a finite-index lattice in o^n. Normalize using an o-module isomorphism g:o^n→L. Then Λ'_x=g^{-1}Λ_x form a primitive tuple, and
  [o^n:Λ_x]=[o^n:L] [o^n:Λ'_x].
Group L by its image H≤k^n modulo π. For each H fix one surjective linear map g_H:k^n→H. The reduction of any g is a surjection onto H and can be made equal to g_H by precomposing g with a basis change in GL_n(o): all such surjections from k^n onto fixed H are equivalent by an invertible domain map, and GL_n(k) lifts to GL_n(o). Thus the original weight F on tuple images modulo π becomes the fixed first-flag weight F_H(Λ')=F((g_H(\overline{Λ'_x}))_x), independent of the particular L with image H. Exact regrouping in the convergence region gives
  Z_P^F(s;w)=∑_{H≤k^n} Z_{n}^{H}(W s) · Z_{P,prim}^{F_H}(s;w),     (3)
where Z_n^H is the one-vertex lattice zeta series restricted to lattice image H. This is a finite sum. Section 1 applies to each single-vertex restriction; its possible positive poles have real parts ≥1 (and order≤1 on Re=1). After scaling W s these lie at or above 1/W. The primitive factors have no poles in the half-closed strip by Section 3. Hence (3) establishes the unrestricted weighted theorem, including the boundary order bound. This closes the induction.

For F≡1 the common-sum factorization simplifies to
  ζ_{Q,n,o}(sw)=ζ_n(W s) · Z_{P,prim}(s;w),
where the primitive factor is holomorphic throughout 0<Re(s)≤1/W. For n≥2 the free factor has a simple pole at s=1/W. Proving Z_{P,prim}(1/W;w)≠0 for the unweighted diagonal w_x=1 is exactly the remaining noncancellation problem of Conjecture 5.3. Nothing in the preceding proof asserts that analytically continued primitive series is positive or even nonzero at that point.
