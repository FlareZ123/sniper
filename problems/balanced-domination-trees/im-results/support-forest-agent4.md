# A support-forest characterization of balanced domination in all trees

Agent 4, 2026-11-30. Candidate complete answer to Xu–Sun–Li–Li (2021), Problem 4.1 (both caterpillars and general trees), and to the structural binary-tree question and caterpillar-block question in Nikolić–Đukanović, arXiv:2511.06539, §5. Independent review and comprehensive novelty adjudication pending. These are mathematical proofs, not conjectures inferred from the finite checks.

## 1. Statement and source

For a finite simple tree T, a balanced domination function (BDF) is a map f:V(T) → {−1,0,1} such that f(v)+Σ_{u~v}f(u)=0 for every v. Define W(f)=Σ_v f(v) and γ_b(T)=max_f W(f). A tree is d-balanced when γ_b(T)=0. The sign reversal of a BDF is also a BDF, so d-balanced means every BDF has weight zero, not necessarily every BDF is the zero function.

Original problem: Xu, Sun, S. Li and C. Li, *On the balanced domination of graphs*, Czechoslovak Math. J. 71 (2021), 933–946, DOI [10.21136/CMJ.2021.0055-20](https://doi.org/10.21136/CMJ.2021.0055-20), Problem 4.1, [full source](https://dml.cz/bitstream/handle/10338.dmlcz/149227/CzechMathJ_71-2021-4_1.pdf), p.945, asks for characterizations of all d-balanced caterpillars and all d-balanced trees. Proposition 3.3 already establishes γ_b(S(2,2))=2, with other double stars d-balanced. This small counterexample is prior art, not a discovery here.

Nikolić and Đukanović, *Balanced Domination in Convex Polytopes, Trees, and Grid Graphs*, [arXiv:2511.06539](https://arxiv.org/abs/2511.06539), §3, Theorem 6, obtains a necessary leaf congruence for modified BDFs on caterpillars; §5 explicitly retains general tree/binary-tree and block arrangement questions. The accessible unversioned record retains these questions; [v1 HTML](https://arxiv.org/html/2511.06539v1) includes the detailed definition and formulas. The explicit v3 HTML request and screenshots of the Xu PDF returned cache misses; the PDF text and unversioned article text were accessible. Search on 2026-11-30 for “balanced domination” with “caterpillar”, “characterization”, and tree algorithms found the original and the follow-up, not the structural characterization below. This is scoped evidence only.

## 2. Unlabeled characterization and exact invariant

For S⊆V(T), let d_S(v)=|N(v)∩S| and let E_S be the edges of T[S]. Call S **admissible** when all of the following hold:

1. d_S(v) is odd for every v∈S.
2. d_S(z) is even for every z∉S.
3. There exists an edge subset F⊆E_S with degree deg_F(v)=(d_S(v)−1)/2 for every v∈S.

The empty set is allowed. F is unique if it exists. To find it without guessing, root each component of T[S], process from the leaves upwards, and subtract from the quota at v the already determined selected child edges. The residual must be 0 or 1 at each nonroot, determining its parent edge, and 0 at the root. Any failure rejects S. This takes linear time for a fixed S.

For each z∉S, independently partition its S-neighbors into unordered pairs. Construct H on S by retaining all edges of T[S] and adding an edge for every pair (s,t) at z. Contract all edges F in H to obtain a forest K. Every vertex of K represents a component C of (S,F), with integer weight w(C)=|C|−1 (the number of selected edges in that component). For each component K_j of K, let A_j,B_j be its two bipartition classes; an isolated vertex is allowed to have empty second class.

**Theorem 1.** For every finite tree,
    
γ_b(T) = 2 max_{admissible S, pairings} Σ_j | Σ_{C∈A_j} w(C) − Σ_{C∈B_j} w(C) |.

In particular, T is d-balanced **if and only if** every forest obtained by the purely graph-theoretic construction above has equal total marked weight on the two sides of each connected component. This is an exact characterization without vertex label variables, applicable to arbitrary degree, and also a constructive formula for the invariant itself.

### Proof

Let f be any BDF and S={v:f(v)≠0}. For v∈S, write a(v) for the number of S-neighbors with sign f(v), and b(v) for the number with sign −f(v). The BDF equation, divided by f(v), gives 1+a(v)−b(v)=0. Hence d_S=a+b=2a+1, and F formed by the equal-sign edges satisfies the required quotas. For z outside S, its BDF equation says the numbers of positive and negative neighbors in S agree, giving condition 2 and a pairing of these neighbors into opposite-sign pairs. F is unique: if F and F' differ, the nonempty symmetric difference is a forest with a leaf v, but the equal prescribed degrees at v force either zero or at least two incident differing edges, a contradiction.

H is a forest. Remove edges between vertices outside S from T, split each remaining vertex outside S into d_S(z)/2 disjoint degree-two copies according to its chosen pairs, and discard isolated outside vertices. Splitting vertices of a forest cannot create a cycle: a cycle after splitting would yield a closed trail of distinct edges before splitting. Suppressing degree-two copies produces H, still a forest (in particular no loops or parallel-edge cycles). Contracting F preserves this property, so K is a forest.

For any admissible S and choice of pairings, assign an arbitrary sign to one bipartition class in each component of K and its opposite to the other. Pull these signs back to S and give every outside vertex label zero. All selected edges in F have equal signs; every nonselected edge of T[S] and every paired edge has opposite signs because K is a forest and contraction did not identify their endpoints. At v∈S the selected edge degree is exactly a=(d_S−1)/2, so the closed-neighborhood sum is f(v)(1+a−(d_S−a))=0. At an outside vertex each pair cancels. This gives a BDF. Conversely, the construction associated with a given BDF reproduces its signs up to independent bipartition choices, since signs alternate along every edge of K.

To determine its weight, sum the closed-neighborhood equations over v∈S, noting that outside labels vanish. Each f(v) occurs 1+d_S(v)=2+2deg_F(v) times. Thus 0=2W(f)+2Σ_{v∈S}deg_F(v)f(v), or
     
W(f)=−Σ_{v∈S}deg_F(v)f(v)=−2Σ_{uv∈F}f(u),
     
where f(u)=f(v) on every selected edge. After contraction this last sum is −2 times the signed sum of the weights w(C). The signs in each K_j may be flipped independently, and the maximum contribution of that component is twice the absolute bipartition weight difference. This proves both inequalities in the formula and the iff criterion. ∎

**Binary-tree corollary.** For every tree of maximum degree at most 3 (equivalently, every nontrivial such tree rooted at a leaf is a rooted binary tree), the criterion simplifies: choose S so that each vertex of T[S] has degree 1 or 3, and each outside vertex has 0 or 2 neighbors in S. The degree-three vertices of T[S] must admit a perfect matching using edges between them. The matching is unique; all other selected-edge degrees are zero. Suppress the outside vertices having two neighbors in S as above, contract the matched edges, and mark the resulting vertices representing these pairs. The tree is d-balanced exactly when, for every such S, each resulting component has the same number of marked vertices in its two bipartition classes. There is no pairing ambiguity for degree at most three. This answers the binary-tree structural question, not just the previously known negative example.

## 3. Polynomial recognition, all trees

Root T at r, and for each vertex v and p,x∈{−1,0,1} let D_v(p,x) be the maximum weight in the descendant subtree when v has label x, its parent is assigned p, and all closed-neighborhood equations within that subtree (including the parent contribution at v) hold. Infeasible entries are −∞. For a leaf the value is x when p+x=0, and −∞ otherwise. For children u_1,…,u_d,

D_v(p,x)=x+max_{y_1+…+y_d=−p−x} Σ_i D_{u_i}(x,y_i),

where each y_i∈{−1,0,1}. Evaluate the maximum by sequential integer sum convolution: start A(0)=0, A(s)=−∞ otherwise; at child u replace A(s) by max_{y∈{−1,0,1}}[A(s−y)+D_u(x,y)]. The ranges after i children are [−i,i]. The table at v costs O(1+d²) time and O(1+d) transient space. At the root γ_b(T)=max_x D_r(0,x). This is O(n+Σ_v d_v²) time, O(n) total space for values and transient arrays, and O(n) time for bounded-degree trees. Correctness is immediate by induction on height: child subtrees are independent once x and the child root labels are fixed, and the only remaining equation is the sum constraint at v. The sign-symmetric zero labeling is always feasible. This algorithm avoids enumerating supports in Theorem 1 and provides a polynomial (linear for binary trees) effective characterization of the entire class.

## 4. Caterpillars: exact leaf-word criterion

Represent a caterpillar by a spine path v_1,…,v_m, m≥1, with l_i≥0 pendant leaves at v_i. For the canonical nonleaf spine of a tree of order at least 3 and m≥2, l_1,l_m≥1; the more general path-plus-pendants representation is also allowed. K_2 is separately d-balanced, as is K_1.

Every leaf adjacent to v_i has label −x_i where x_i=f(v_i). Setting x_0=x_{m+1}=0, the spine equations reduce exactly to

x_{i+1}=(l_i−1)x_i−x_{i−1} (1≤i≤m).

If x_1=0 every label vanishes; otherwise sign reversal normalizes x_1=1. Generate this integer recurrence with x_0=0,x_1=1. **Theorem 2.** A nonzero BDF exists iff x_i∈{−1,0,1} for 1≤i≤m and x_{m+1}=0. In that case the only nonzero BDFs are the generated labeling and its negative, and

γ_b(T)=|Σ_{i=1}^m (1−l_i)x_i|.

If the recurrence fails, γ_b(T)=0. Thus the exact leaf-count classification is linear time in spine length, independent of the number of pendant leaves. It follows directly from the recurrence and the leaf equations in both directions. A single spine vertex has γ_b=0 for any l_1.

A more explicit block characterization answers the arrangement question. Nonzero spine positions begin and end at nonzero labels, with isolated zeros only (two consecutive zeros propagate to the whole spine). Divide the nonzero positions into sign runs of constant sign, splitting at every sign change; across a single zero the signs on its two neighbors are opposite. Equivalently, choose k≥0 sign changes, k+1 groups of nonzero labels of lengths a_i≥1 (i=0,…,k), group i having sign (−1)^i. Between groups choose either a direct edge (D) or a single zero position (Z). Every zero has arbitrary leaf count for an ordinary BDF, or leaf count 1 for an MBDF. At every nonzero position set
     
l_j = 1 + x_{j−1}x_j + x_j x_{j+1}.
     
Nonnegativity says exactly that an internal singleton sign group cannot have two direct boundaries. If the spine must be canonical, an endpoint singleton group must also touch a zero boundary (except the m=1 case). No other restriction is needed: all nonzero vertex equations follow from this formula, zero vertex equations follow from opposite signs on either side, and leaf equations are automatic. Conversely every nonzero BDF yields this unique group representation up to global reversal. This is a label-free generative grammar for all caterpillar words admitting a nonzero BDF, and the next formula selects exactly the unbalanced ones.

Put b_i=a_i−1. By the weight identity in Theorem 1, all equal-sign edges are inside the nonzero spine groups (pendant edges have opposite signs), so
     
γ_b(T)=2 |Σ_{i=0}^k (−1)^i b_i|.

Consequently precisely the arrangements with unequal total b_i on even and odd groups are non-d-balanced. This refines the source's proper-block partition into an explicit sign-group grammar; it also handles ordinary BDFs without normalizing leaf counts at zero positions. The grammar and recurrence are equivalent, not separate independent choices of labels for a fixed leaf word.

## 5. Sharp leaf-congruence refinement for modified BDFs

For an MBDF, zero positions must have leaf count 1 (the source condition l_i≠1 implies x_i≠0). Let z be the number of Z boundaries and let P=Σ_i b_i be the number of equal-sign spine edges. Then m=k+1+P+z. Among the m−1 spine edges, P have product +1, k−z have product −1, and 2z have product 0. Because the leaf formula now holds at zero positions too,

L=Σ l_i=m+2(P−(k−z))=3m−2−4k.

We give necessary and sufficient numerical feasibility and the largest γ_b among all such words with fixed m,L. This is stronger than the necessary congruence alone. Assume m≥2, k=(3m−2−L)/4. If k is not a nonnegative integer, no nonzero MBDF exists. For k=0, a single nonzero group yields exactly L=3m−2 and γ_b=2(m−1). For k≥1 put R=m−1−k.

**Theorem 3 (canonical spine).** A leaf word with m spine vertices and L pendant leaves, endpoint leaf counts at least 1, admitting a nonzero MBDF exists iff
     
R≥floor(k/2)+1.
     
For feasible m,L the maximum possible γ_b is exactly
     
2(R−ceil(k/2)).
     
Thus there is an unbalanced word of those parameters iff the feasibility condition holds and R>ceil(k/2).

**Theorem 4 (arbitrary path-plus-pendants convention).** If l_1,l_m=0 are allowed, for k≥1 replace the feasibility condition by R≥floor(k/2) and the maximum by 2(R−floor((k−1)/2)). The k=0 case is the same. This avoids dependence on the source's choice of spine convention.

### Proof of both extremal formulas

Consider the abstract path of k+1 sign groups indexed 0,…,k. Its k edges are D or Z. A group not incident to a Z boundary must have b_i≥1 if it is internal, and also if it is an endpoint in the canonical convention. All other groups may have b_i=0. Call the constrained groups required groups, and let e,o be their numbers of even and odd indices. For the canonical convention e=floor(k/2)+1, o=ceil(k/2). For the arbitrary convention only the internal groups are required, so e=floor((k−1)/2), o=floor(k/2). Put a=min(e,o), b=max(e,o).

For z Z edges, at most z required groups of either parity are incident to such edges. This upper bound can be attained simultaneously for both parities: for z≤a, take z edges from a matching of the required-group path (it contains a disjoint matching of size a); if the required-group path has one additional group of the other parity, cover it by one further incident edge; if more Z edges are needed, add arbitrary unused edges. In the case of one internal required group with no internal edge, an adjacent endpoint edge covers it. The case of no required groups is trivial. In particular the minimum numbers of forced positive b_i of the two parities are exactly (e−z)_+ and (o−z)_+. These minima can hold simultaneously.

Since Σ b_i=P=R−z, a word with this z exists iff P≥(e−z)_+ + (o−z)_+. For fixed feasible z, allocate one unit to each forced group, then put the remaining P−(e−z)_+−(o−z)_+ units into a group of the parity with fewer forced units on the opposite side. Both parities have some group when k≥1. This yields the exact largest absolute alternating sum
     
P−2min((e−z)_+,(o−z)_+) = R−z−2(a−z)_+.
     
As a function of z, this increases up to z=a and decreases after that. Feasibility for any z implies R≥b: if z≤a then R≥a+b−z≥b; if a≤z≤b then R≥b; and if z≥b then P≥0 gives R≥z≥b. Conversely at z=a, P=R−a≥b−a, precisely enough for the remaining forced groups. Since 0≤a≤k, that choice is valid. The maximum absolute sum is R−a, giving the claimed formulas after multiplying by 2. The construction realizes every asserted maximum by an actual nonnegative leaf word and BDF. ∎

For example canonical m=5,k=2,L=5 allows maximum 2, while m=3,k=1,L=3 allows nonzero MBDFs but all have zero weight. The classical S(2,2) case is m=2,k=0,L=4 and gives 2 as in prior Proposition 3.3.

## 6. Reproduction and remaining obligations

Run the [independent-form checker](../sims/verify-balanced-trees-agent4.py) using Python 3 and NetworkX. On the local run (Python 3, NetworkX 3.6.1), direct label enumeration, support-factor/pairing enumeration and rooted DP agreed on all 95 unlabeled trees of order 1 through 9. All 5,460 leaf words of length 1 through 6 over {0,1,2,3} matched direct spine-label enumeration. Across lengths 2 through 9, 758 MBDF leaf words were accepted; all feasibility and maximum-weight cells in both spine conventions matched Theorems 3–4 exactly. These finite checks are corroboration only; the proofs do not assume any finite cutoff.

The original 2021 problem is one candidate solution record (its caterpillar clause is included in its general-tree clause). The 2025 binary-tree and MBDF refinement are overlapping companion questions, not extra verified counts. No external publication, independent review, formal Lean check or comprehensive priority assessment has been completed. The proof avoids conflating the ternary cube intersected with ker(A+I) and the entire real kernel; the latter can have additional vectors. The layer-sum question in §5 of Nikolić–Đukanović is separate and not claimed here.
