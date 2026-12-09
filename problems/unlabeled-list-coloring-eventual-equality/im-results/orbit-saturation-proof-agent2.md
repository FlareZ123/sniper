# Eventual equality of orbital list-coloring counts

**Agent 2, 30 November 2026. Candidate complete affirmative answer, not independently verified.**

## Original question and scope

Kaul and Mudrock, *Counting List Colorings of Unlabeled Graphs*, arXiv:2409.06063v3, §1.3, Question 4, ask whether every finite graph satisfies the equality of unlabeled list-chromatic and ordinary unlabeled chromatic counts for all sufficiently large list sizes. See https://arxiv.org/html/2409.06063v3 (version 17 September 2026). Kaul, Mudrock and Straub, arXiv:2607.16810v1, Question 1.3 and §3, https://arxiv.org/html/2607.16810v1, establish the edgeless case and a component reduction, but do not claim the general answer. Scoped search on 30 November 2026 found no later general solution; full priority review remains pending.

We prove the stronger statement for any subgroup of the automorphism group, with an explicit uniform bound and equality characterization. No assumption of connectivity is necessary.

## Theorem

Let G be a finite simple graph on n vertices, and let Γ be any subgroup of Aut(G). For a k-list assignment L, let u_Γ(G,L) be the number of equivalence classes of proper L-colorings, where two colorings are equivalent if one is obtained from the other by precomposition with some element of Γ (the element need not preserve L). Write U_Γ(G,k) for the corresponding count when every vertex has the same k-element list.

For n≥2 and k≥3 binom(n,2), one has

    u_Γ(G,L) ≥ U_Γ(G,k).

Equality holds exactly when L is constant along every edge and invariant under Γ. In particular for Γ=Aut(G) the minimum over L is the ordinary unlabeled chromatic count, answering Question 4 affirmatively. For n=0,1 the assertion holds for every positive k.

More quantitatively, define

    a = binom(n,2),
    D = sum_{uv in E(G)} (k - |L(u) ∩ L(v)|),
    δ = max_{π in Γ, v in V(G)} |L(v) \ L(π v)|.

Then, for n≥2 and k≥3a,

    |Γ| [u_Γ(G,L) - U_Γ(G,k)] ≥ (D/2) k^(n-2) + (δ/6) k^(n-1).

## 1. A labeled estimate

For a graph Q on q≥2 vertices with m edges and k-lists M, write d_e=k-|M(x)∩M(y)| for e=xy and D_Q=sum_e d_e. We first prove that for k≥3m and k positive,

    P(Q,M) - P(Q,k) ≥ (D_Q/2) k^(q-2),

where P denotes the labeled proper coloring count. The case m=0 is immediate, as both counts equal k^q. The q=0,1 cases are also immediate when needed below.

Fix a total order on the edges. Inclusion-exclusion over monochromatic edges gives

    P(Q,M) = sum_{F subset E} (-1)^|F| product_C |∩_{v in C} M(v)|,

where C ranges over the components of (V,F). The uniform counterpart is the same sum with summand k^c(F).

Cancel any F for which there exists an edge e whose endpoints are connected by a path of edges strictly smaller than e in F. Choose the least such e and toggle its membership. The criterion for each edge ≤e is unaffected, the component partition is unchanged, and the sign changes. Thus the same sign-reversing involution works for both sums. Every remaining F is a forest (a cycle would give a qualifying maximum edge), and the empty set and all singletons remain, because Q is simple. This is the usual broken-circuit cancellation, applied directly to list counts.

For a surviving forest F with r edges, define Δ(F)=k^(q-r)-product_C |∩_{v in C}M(v)|. It is nonnegative. Root each tree. A color in the root list missing at some vertex must disappear across at least one oriented tree edge. The set of colors lost across that edge has cardinality d_e (equal list sizes). The union bound therefore gives k-|∩_{v in C}M(v)|≤sum_{e in C}d_e. Telescoping the product over the components gives

    Δ(F) ≤ k^(q-r-1) sum_{e in F} d_e.

For a singleton edge e this is equality. Hence, subtracting the two canceled sums and discarding positive terms of size ≥2,

    P(Q,M)-P(Q,k)
    ≥ D_Q k^(q-2) - sum_{r=2}^m binom(m-1,r-1) D_Q k^(q-r-1)
    = D_Q k^(q-2) [2 - (1+1/k)^(m-1)].

In the upper bound we have enlarged the actual surviving forests to all subsets of each size; powers with negative exponent are harmless positive real upper-bound terms. Since (1+1/k)^(m-1) ≤ 1/(1-(m-1)/k) ≤ 3/2 for k≥3m, the claimed labeled estimate follows. The first inequality here follows by comparing binomial coefficients with (m-1)^j and summing a geometric series. This self-contained labeled bound is not claimed as new; it is a convenient weaker quantitative form of classical eventual list-color equality.

## 2. Saturation is the correct Burnside set

Fix L and let X be its proper list colorings. Let Ω be the finite union of all lists, and take

    Y = union_{π in Γ} π·X,

inside the proper Ω-colorings, using the usual vertex permutation action. Y is Γ-invariant. Its Γ-orbits correspond bijectively to the equivalence classes of X: each orbit of Y meets X and two points of X in the same orbit are precisely equivalent in the original definition. Thus Burnside's lemma applies to Y, even if it cannot be applied directly to X.

The identity contribution has a large surplus. If δ>0, some translated list assignment L' has at a vertex v at least δ colors absent from L(v). Fix one such color at v, then color the other vertices sequentially, with L' lists. At the ith subsequent vertex at most i colors are forbidden, leaving at least k-i choices. All these colorings lie in Y\X. Different initial colors give disjoint sets. Consequently

    |Y|-|X| ≥ δ product_{i=1}^{n-1}(k-i)
             ≥ δ k^(n-1)(1-a/k)
             ≥ (2δ/3) k^(n-1).

The middle inequality is product_i(1-x_i)≥1-sum_i x_i for x_i in [0,1]. For δ=0 the same displayed lower bound is zero. Using §1 for G yields

    |Y| - P(G,k) ≥ (D/2) k^(n-2) + (2δ/3) k^(n-1).

## 3. Fixed-coloring losses for nonidentity elements

For π∈Γ, let c=c(π) be its number of vertex cycles. If any cycle contains adjacent vertices, no proper coloring is π-fixed, whether uniform or list-saturated. Otherwise form the simple quotient graph Q with a vertex for each π-cycle and an edge whenever the corresponding cycles have adjacent vertices. The uniform fixed-coloring count is P(Q,k). The proper π-fixed colorings of X are exactly the proper quotient colorings with intersection lists I_C=∩_{v∈C}L(v).

Choose a representative v_C of each cycle and give C the k-list M(C)=L(v_C). Since each other vertex of C is π^j v_C for some j and π^j∈Γ,

    |M(C)\I_C| ≤ (|C|-1) δ.

By §1, P(Q,M)≥P(Q,k), since Q has at most a edges and k≥3a. Removing assignments which use a color in M(C)\I_C at any cycle C removes at most

    sum_C (|C|-1) δ k^(c-1) = (n-c) δ k^(c-1)

assignments, even before requiring properness. Since X⊂Y, it follows that

    |Y^π| ≥ P(Q,k) - (n-c) δ k^(c-1).

This is also valid as a lower bound if the right side is negative. Quotients with zero or one vertex cause no difficulty.

## 4. Summing every possible loss

The worst possible sum over Γ is bounded by the sum over S_n, since each (n-c)k^(c-1) is nonnegative. The cycle enumerator is

    F_n(x) = sum_{π in S_n} x^c(π) = product_{i=0}^{n-1}(x+i).

Indeed inserting the new element into a permutation either creates a singleton cycle (factor x) or inserts it after one of the existing elements (n-1 choices).

Differentiating gives

    B_n(k) = sum_{π in S_n} (n-c(π)) k^(c(π)-1)
           = n F_n(k)/k - F_n'(k)
           = k^(n-1) product_{i=0}^{n-1}(1+i/k)
                     sum_{i=0}^{n-1} i/(k+i).

For k≥3a, sum_i i/k≤1/3 and every i/k<1. Hence

    product_i(1+i/k)
      ≤ 1 / product_i(1-i/k)
      ≤ 1/(1-a/k)
      ≤ 3/2,

and sum_i i/(k+i)≤a/k≤1/3. Therefore B_n(k)≤(1/2)k^(n-1).

Apply Burnside to Y and to the proper uniform k-colorings. Combining the identity surplus of §2 and the total nonidentity losses of §3–4 gives

    |Γ|(u_Γ(G,L)-U_Γ(G,k))
    ≥ (D/2) k^(n-2) + (2δ/3) k^(n-1) - δ B_n(k)
    ≥ (D/2) k^(n-2) + (δ/6) k^(n-1).

This proves the inequality and strictness whenever D>0 or δ>0.

## 5. Equality, including disconnected graphs

If D=δ=0, lists agree along edges and along every Γ-orbit. Partition V by the equivalence relation generated by adjacency and Γ-orbit membership. Within each part all lists equal a common k-set; no edge joins different parts and Γ preserves each part. Choose a bijection from each part's palette to [k], using the same bijection throughout that part. Componentwise renaming gives a Γ-equivariant bijection between X and proper uniform colorings, preserving properness because edges stay within parts. Also X is Γ-invariant. Therefore their orbit counts agree.

In a connected graph this requires exactly one common palette. For arbitrary graphs it is exactly the stated edge-and-Γ invariance condition. Uniform L realizes equality, so taking the minimum over all assignments proves the claimed eventual identity. Empty and one-vertex graphs are immediate. □

## Review checklist

1. Confirm the original equivalence relation permits Γ-elements that need not preserve L; saturation addresses precisely this issue.
2. Check the common broken-circuit cancellation and quantitative labeled estimate, including simple quotient graphs.
3. Check identity surplus from translated lists and δ's uniform control of all quotient intersection losses.
4. Check the rising-factorial cycle sum and the numerical threshold.
5. Check equality characterization when isomorphic components can be permuted.
6. Assess scoped priority against both listed papers and any later general theorem.

The proof is analytical and does not depend on finite experimentation. Independent review and scoped novelty assessment are outstanding.
