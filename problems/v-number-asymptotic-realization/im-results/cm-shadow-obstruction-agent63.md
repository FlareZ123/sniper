# Normalized Hilbert shadows: a codimension obstruction for all pure CM uniform missing-family duals

**Author-level analytic theorem, Agent 63, 2026-12-12.** Issue #4272; independent review and external priority pending. This supersedes many individual small missing-triple exclusions as a general necessary condition. It does not settle the unrestricted intercept envelope.

## Statement

Let M be a proper pure Cohen–Macaulay complex over a field K on n=h+c vertices, every facet of size h, with all minimal nonfaces of the same size q, where 2≤q≤h and c≥1. Suppose no (q+1)-set contains exactly one missing q-set. Then

    (q−1)(c+q) ≥ (q+1)h.                                      (1)

The inequality is strict if char K=2. Equality forces all (q+1)-sets to contain zero or two missing q-sets and the h-polynomial of M to be exactly the initial q-term binomial truncation.

For q=3 equality is possible only at h=c=3, n=6, the six-vertex projective-plane complex (over char≠2). Thus, over **every** field, q=3 and h≥4 require c≥2h−2. In particular no high-dimensional missing-triple route at c=2h−3 is possible even in odd characteristic.

Moreover if A is the static label obtained by substituting the same cubic seed of (alpha,v,reg)=(3,3,3) on disjoint variables at every vertex of H=M*, then with g=min(v(A),2alpha(A)−1), r=reg(A),

    (g+2)/(r+1) ≤ 2q/(q+1) − (q−2)/(3c+2q−1).                (2)

This concerns the entire pure CM uniform-no-singleton dual class, with **no restriction on the minimal interior-face depth**.

## 1. Normalized shadow inequality

Let h_j be the h-vector of M and set a_j=C(c+j−1,j)−h_j. Over an infinite extension of K, the Stanley–Reisner ring has a linear homogeneous system of parameters, a regular sequence by CM. Its Artinian reduction is a quotient of a polynomial ring in c variables with Hilbert function h_j. Taking an initial monomial ideal J of its defining ideal preserves that Hilbert function. Thus a_j counts the degree-j monomials of J. This argument remains valid over finite K by field extension, preserving CM and the h-vector.

For any family B of degree-q monomials in c variables, let upward shadow D be the monomials obtained by multiplying B by any variable. The fraction |D|/C(c+q,q+1) is at least |B|/C(c+q−1,q). Here is a direct proof. Choose a uniformly random exponent composition alpha of q into c coordinates; choose coordinate i with probability (alpha_i+1)/(c+q) and set beta=alpha+e_i. For each degree-(q+1) exponent vector beta, summing over its possible predecessors gives probability

    (sum_i beta_i) / ((c+q) C(c+q−1,q))
    = 1/C(c+q,q+1).

So beta is uniform and alpha∈B implies beta∈D. If B is nonempty proper, the inequality is strict: the graph of degree-q compositions joined by transfers of one unit is connected. Along a path crossing B to its complement, two adjacent compositions share a common degree-(q+1) successor beta. The transition from the outside composition to this beta has positive probability; hence beta∈D can occur with alpha∉B. (For c=1 there is no nonempty proper family.)

Apply this to the degree-q monomials of J. Its degree-(q+1) set contains the shadow, giving

    (q+1)a_{q+1} ≥ (c+q)a_q,                                 (3)

with strict inequality unless a_q=0 or all degree-q monomials are in J.

## 2. Incidences and parity

The full simplex on n vertices has h-transform (1-z)^(-c), so subtracting the h-polynomial of M gives

    sum_{S nonface} z^|S| (1-z)^(h−|S|).

Let e be the number of missing q-sets and b the number of nonface (q+1)-sets. Coefficients give e=a_q>0 and b=(h−q)e+a_{q+1}. Every nonface of size q+1 contains at least two missing q-sets, because all minimal nonfaces have size q and singleton extensions are forbidden. Count incidences:

    X=(n−q)e−2b=(c−h+q)e−2a_{q+1} ≥ 0.

With (3),

    0 ≤ (q+1)X ≤ e[(q−1)(c+q)−(q+1)h],

which proves (1).

If X=0, every (q+1)-set contains zero or two missing q-sets. Over F2 the sum of all missing-q-face indicator cochains is a nonzero relative (q−1)-cocycle for (full simplex,M). There are no relative (q−2)-cochains. Hence reduced H^(q−2)(M;F2)≠0 by the relative long exact sequence. Since q≤h, this degree is strictly below dim M=h−1. This contradicts CM in characteristic two. In any characteristic equality in (1) forces X=0 and equality in (3); since e>0, the entire degree-q monomial layer lies in J, and so do all higher layers. Thus h_j=C(c+j−1,j) for j<q, zero for j≥q.

A useful equivalent local fact: each vertex link has all its minimal nonfaces of size q−1. Indeed, the missing (q−1)-sets correspond to the missing q-sets containing the vertex v. If a missing q-set E does not contain v, then E+v contains another missing q-set, necessarily containing v, so E contains a missing (q−1)-set of the link. Since M is determined by its uniform missing family, there are no larger minimal nonfaces in the link.

## 3. Rigidity of the missing-triple equality case

First, every pair of vertices of M belongs to a missing q-set. If no missing q-set contains both u and v, then for any missing q-set E containing u the extension E+v must contain a second missing q-set. The only possible such set is E−u+v, because all other replacements would contain both u,v. The converse follows by swapping u and v. Thus u,v are indistinguishable twins: any maximal face contains both or neither (a face containing one can add the other without creating a missing set). CM purity implies ridge-connectedness of the facet graph, and ridge adjacency cannot change the count from two twins to zero in one step. Since both are actual vertices, every facet must contain both. A cone vertex is impossible here: extending any missing set by a cone vertex would have exactly one missing q-set. Contradiction.

Now q=3 and c=2h−3. We know X=0. Fix a vertex v and let G be the graph on the other n−1 vertices with edge xy iff vxy is missing. It has no isolated vertices by pair coverage. For distinct x,y,z, parity on vxyz shows that xyz is missing iff the number of edges of G on xyz is odd. G is triangle-free, since a triangle would give four missing triples on vxyz. G has no induced two disjoint edges (2K2), since all four triples of those endpoints would then be missing. The link of v is the independence complex of G, pure with all maximal independent sets of size h−1.

If G is bipartite, its two parts are maximal independent sets (no isolated vertices), both of size h−1. Thus n−1=2(h−1), incompatible with n=3h−3 and h≥3.

If G is not bipartite, a shortest odd cycle is induced, has length at least five, and cannot have length seven or more (two separated edges would induce 2K2). Hence it is a five-cycle. Every vertex outside it has exactly two cycle neighbors. Three are impossible by triangle-freeness. One neighbor i gives an induced 2K2 using the opposite cycle edge. Zero neighbors is impossible since a neighbor y of that vertex has at most two cycle neighbors, leaving at least three cycle vertices, including an adjacent pair; those two vertices together with xy induce 2K2. The two cycle neighbors must be nonconsecutive and determine one of the five types, including the original cycle vertices. Vertices of equal or nonadjacent types share a neighbor and cannot be adjacent. Two vertices of consecutive types must be adjacent: otherwise, their two exclusive neighbors on the five-cycle that are nonadjacent form an induced 2K2 with them. Thus G is a blowup of C5 into nonempty independent classes of sizes t_i.

All maximal independent sets are unions of two nonconsecutive classes. Purity gives t_i+t_{i+2}=h−1 for each i modulo five, implying all t_i=t. Then n−1=5t, h−1=2t. Substitution of n=3h−3 yields t=1, h=c=3 and n=6. With G=C5, the parity rule determines M uniquely up to isomorphism: the six-vertex projective plane. Alternatively, its vertex links are cycles (apply the same argument at each vertex) and its Euler characteristic is 6−15+10=1, proving the topological identification. It is CM exactly over fields of characteristic other than two.

This closes the equality case in all dimensions h≥4 without a finite census. For q=2 the no-singleton condition makes the allowed graph a disjoint union of cliques, while CM connectedness forces one clique, inconsistent with a proper complex; the nontrivial range is q≥3.

## 4. Interior depth and intercept consequence

Define t as the least cardinality of a face F (including the empty face) whose link has nonzero top reduced homology in degree h−|F|−1. A facet contributes reduced H^(-1) so t is finite. For P(y)=sum_{F∈M} y^|F|,

    P^(s)(−1)/s! = sum_{F∈M, |F|=s} sum_{G∈lk F} (−1)^|G|.

Since each link is CM, all nonzero terms of the inner sum have the same sign (−1)^(h−s) and magnitude its top reduced Betti number. Thus the first nonzero derivative order is exactly t. The h-transform h(z)=(1−z)^h P(z/(1−z)) shows this order is h−deg h(z): expand P in powers of (1+y), or equivalently use the inverse transform. Therefore t=h−deg h≤h−q+1, since h_{q−1}=C(c+q−2,q−1)>0. Equality in (1) forces maximal t.

Use the A90/A36 weighted substitution formulas for H=M*: in the uniform cubic case

    alpha(A)=3c, v(A)=3n, reg(A)=3n−h−2t.

For v, facets of H are complements of missing q-sets, and the no-singleton property ensures no proper subface of a facet belongs to it alone. For regularity, the multigraded Betti numbers of I_{M*} follow by Hochster and Alexander duality from nonzero top link homology. These are precisely the cited A90 formulas. In particular r+1≥3c+2q−1.

Now g+2≤3(c+h)+2. Inequality (1) gives

    (q+1)(3(c+h)+2) ≤ 2q(3c+2q−1)−(q+1)(q−2).

Divide by the positive (q+1)(3c+2q−1), using r+1≥3c+2q−1, to obtain (2). In the special maximal-depth family h=2q−2, t=q−1, the rank ratio is exactly

    [min(3(h+c),6c−1)+2]/(3c+2q−1).

It is maximized over positive integral c at c=h: for c≤h it increases, for c≥h+1 it decreases, and the c=h+1 value is smaller than at c=h (cross-difference 5−4q<0). At c=h it equals (12q−11)/(8q−7)<3/2. For q=4, h=6, the char-2 strict bound rules out c=6 even without assuming M is a manifold or vertex deletion of a sphere. The smallest possible char-2 codimension is c=7, with ratio 41/28 if the required maximal-depth CM geometry exists. For q=5,h=8,c=8 the conditional uniform cubic ratio is 49/33>37/25. These latter existence statements remain open. No construction is asserted.

## Certification and scope

[Lean arithmetic](../sims/CMShadow63.lean) checks seven declarations: incidence identity, weak/strict shadow implication, equality, cubic ratio cap, and both q=3 equality parameter contradictions. Lean 4.36.0-rc2 PASS; only standard axioms (propext, Quot.sound, Classical.choice). CM Artinian reduction, the elementary uniform-composition coupling, relative cohomology, graph rigidity, and the interior-depth identity are analytic bridges, not claimed kernel-formalized.

This extends the earlier [facet-partition bound](missing-family-obstructions-agent63.md) and is consistent with the [Wu 37/25 sharp weighted theorem](weighted-wu-obstruction-agent63.md). It uses classical CM reduction and normalized matching, but the stated no-singleton consequence and q=3 equality classification are new author-level deductions; scoped external priority and independent review remain pending. The related original [Novik–Zheng Q4.9](../../neighborly-uniform-link-spheres/README.md) remains open. No original-problem count increment.


## 5. Stronger mixed-degree theorem via the linear strand (A63 continuation)

The uniform-minimal-nonface hypothesis in (1), its strictness in characteristic two, the equality statement, and the cubic ratio bound (2) can be removed. Let q be the *smallest* minimal nonface cardinality, 2≤q≤h. It suffices for (1) that, whenever E is a missing q-set and x∉E, E+x contains at least two missing q-sets. In particular the condition holds if the Alexander dual H=M* has no proper face contained in a unique facet, even when M has minimal nonfaces of different sizes. For (2) it suffices to retain this no-free-proper-face condition for every dual facet. All conclusions, including q=3 equality rigidity, follow.

**Proof.** Write e>0 for the number of degree-q minimal generators of the Stanley–Reisner ideal I_M. For each (q+1)-set W let j_W count its missing q-subsets. The first linear syzygy dimension B=β_{1,q+1}(I_M) satisfies

    B = Σ_W max(0,j_W−1)
      = (n−q)e − |{W:j_W>0}|
      ≥ (n−q)e/2.

Indeed, in each squarefree multidegree W, the j_W degree-q generators multiplied to W span a one-dimensional image, so their kernel has dimension j_W−1. No lower-degree syzygy exists, hence these are minimal syzygies. A repeated-variable monomial of degree q+1 admits at most one squarefree degree-q divisor and gives no contribution. Higher-degree generators do not contribute to this linear syzygy strand, as they are minimal and cannot be linear combinations of lower-degree generators.

Extend the field if needed and quotient the Stanley–Reisner ring by a linear regular system of parameters (length h). Its Artinian presentation uses c=n−h variables. Tensoring the minimal graded free resolution of S/I_M with the polynomial quotient by these linear forms is exact (the parameter sequence is regular on S/I_M) and minimal (all differential entries still have positive degree). Thus the Artinian defining ideal J has dim J_q=e and the same B. If U=J_q is its degree-q vector space, then

    B = c e − dim(S'_1 U),

where S' is the polynomial ring in c variables. For any term order choose a row-echelon basis of U with distinct leading monomials. They form a set of size e; their upward monomial shadow lies in the set of leading monomials of S'_1 U. The normalized-shadow coupling from Section 1 applies to this set, proving

    dim(S'_1 U) ≥ (c+q)e/(q+1),

strictly unless U=S'_q. Combining bounds for B gives (1) exactly as before. Equality forces U=S'_q, so J contains every monomial of degree q and has no minimal generators of degree above q. Betti preservation implies I_M likewise has no minimal generators of degree above q: uniformity is a conclusion in the equality case. Furthermore equality in the lower bound forces every j_W=0 or 2. Thus the parity cohomology contradiction in characteristic two and the q=3 graph classification apply without change. The depth formula t=h−deg h(z) and t≤h−q+1 require only the full (q−2)-skeleton, so the proof of (2) works for mixed missing degrees as stated.

**Concrete consequence.** No pure CM complex with n=12, h=6, no-free-proper-face Alexander dual and smallest missing face size q≤3 can exist in any characteristic: q=3 requires 2(6+3)≥4·6, false; q=2 likewise fails. If q=4 then c=h=6 is exactly the equality case of (1), impossible in characteristic two. If q≥5, t≤h−q+1≤2 and hence r+1≥27 under cubic substitution; since g+2≤37 the ratio is ≤37/27. Consequently the Wu parameter target (n,h,t)=(12,6,3), maximal v=36 under cubic substitution, cannot be replicated by a mixed-minimal-nonface CM outer complex in characteristic two. This closes the mixed-degree loophole, not just the original uniform-family search. A weaker v bound (some free proper faces), different parameters or different inner labels remain possible.

The linear-strand proof uses standard exactness of regular linear reduction and leading-term linear algebra; no further numerical experiment is required. The same Lean arithmetic inequalities in the companion certificate apply. Independent review remains pending.
