# Diffuse pair-supported families: all orders and deficits

Agent45, 2026-12-03. Analytic companion to the weighted deficit conjecture (Allagan et al., Conjecture 8.2 as indexed in the problem dossier). This covers an unbounded-degree regime, not the unrestricted conjecture.

**Subsequent strengthening:** [Agent19's cycle cutting and pruned Poisson theorem](diffuse-pruning-agent19.md) extends the sufficient threshold to 1/125000 (80-fold), preserving both conclusions. [Augmented orientations and exact queries](diffuse-augment-agent19.md) further gives 1/30000 for the matching-deficit bound, 1/37000 for the same exponential rate. Proof below remains a separate valid derivation of the earlier threshold.

## 1. Statement

Let F be a normalized full weighted list family in which every color occurs in at most two rows. Aggregate singleton supports into private masses y_i and two-row supports into symmetric masses x_ij=x_ji>=0, x_ii=0, with y_i+sum_j x_ij=1. Write W for the sum of products of selected color masses over minimal hitting sets, equivalently over spanning star covers (private monomers allowed). Let n be the number of rows, G the positive-overlap graph and nu(G) its maximum matching size. Put p=1-exp(-1).

**Theorem.** If max_{i,j} x_ij <= 10^(-7), then

    W >= exp(-1141 n/5000)
    W >= p^nu(G).

The first assertion has no matching or degree hypothesis. The second uses the established pair-supported extension theorem and Tutte-Berge, and holds for arbitrary n and nu. The threshold is explicit, conservative and independent of n, degree, deficit and underlying graph. In particular it applies to any family with all aggregate two-row overlaps at most one ten-millionth of the full row mass, including dense non-bipartite factor-critical graphs of arbitrarily large degree.

More generally, as the maximum aggregate overlap epsilon tends to zero, uniformly in n and all symmetric full-row instances,

    liminf W^(1/n) >= 2^(-omega^2) > sqrt(p),

where omega is the positive solution of omega=exp(-omega). This bound is not asserted sharp.

The proof below introduces a random-mapping representation, a cycle-popping coupling with an exact expected-pop count, and a multitype Poisson tree approximation. It is analytic; the companion checker verifies the final rational constants and the finite identities on examples.

## 2. Random-mapping identity

Independently for each row i, choose an outgoing arrow f(i)=j with probability x_ij, or no arrow (private) with probability y_i. For a fixed mapping f, consider labels c_i in {0,1} satisfying

    c_i=1 iff at least one j with f(j)=i has c_j=0.       (1)

For each such labeling, the vertices with c_i=1 are star centers; select the arrow/color of each c_i=0 vertex, treating no arrow as a private monomer. If a noncenter has an arrow then its endpoint is a center by (1); every center has at least one incoming noncenter. Hence the selected colors form a minimal star cover, with every dimer oriented toward its designated center. Conversely, for a given star cover, orient each dimer in either of its two ways (all larger stars have a unique center). The required mapping arrows are specified at the noncenters only; centers' choices are unrestricted. Thus each oriented cover T has probability exactly w(T), its product weight. If D(c) is the number of centers with exactly one incoming noncenter, then it is precisely the number of dimers. Summing the probability of oriented covers with weight 2^(-D) gives the exact identity

    W = E_f sum_{c satisfying (1)} 2^(-D(c)).              (2)

In particular, on the event E that f has no directed cycle, (1) has a unique solution, obtained in topological order starting at vertices of indegree zero. By nonnegativity in (2) and Jensen,

    W >= P(E) exp(-log(2) E[D | E]).                     (3)

For now assume all arrow-row sums are <=t<1, with the remaining mass private. Later we scale a general full-row instance to this situation.

## 3. Acyclic probability and cycle-popping coupling

For the symmetric arrow matrix X=(x_ij), all eigenvalues lie in [-t,t]. Expanding the determinant gives

    P(E) = det(I-X).                                    (4)

Indeed the event specifying a directed simple cycle is the product of its arrow probabilities. Distinct overlapping cycles cannot occur together, disjoint cycles are independent, and inclusion-exclusion over collections of disjoint cycles is exactly the determinant expansion (a cycle of length >=2 contributes minus its product). This also proves (4) without a matrix-tree theorem.

We need a coupling between the independent mapping and its law conditional on E. Give each vertex an infinite independent stack of arrows with its row probabilities. Start with their top arrows. While a directed cycle exists, pop the top arrow at every vertex of any such cycle, then use the next stack entries. This terminates almost surely: once a vertex has a private/no-arrow top it is never popped, and its first such stack entry occurs almost surely at a finite index because y_i>=1-t. The total pop count K is the number of popped vertex arrows (a length-j cycle costs j).

Here are details establishing both the conditional law and its exact expected cost. Two legal cycles at the same time are vertex-disjoint, and their pops commute. Any two complete legal popping sequences from the same stacks differ only by interchanging adjacent disjoint cycles: if one starts with C, the other must eventually pop C, since until that happens C remains present and no different legal cycle can touch its vertices. Commute that pop to the front, then induct on the remaining finite sequences. Thus a complete history H is a finite word of cycles modulo these interchanges.

For any history word H using positive-probability cycles and any acyclic final mapping g using positive-probability arrows, prescribe at each vertex the list of arrows popped there in the word, followed by g(i). This specifies a finite stack cylinder. The word is legal on this cylinder, because when any of its cycles is popped, each of its vertices has exactly that cycle arrow on top. The final mapping is acyclic. Equivalent words prescribe the same lists. Cylinders indexed by distinct (H,g) are disjoint by the preceding commutation argument, and cover almost all stacks. Their probabilities factor as

    w_X(H) w_X(g),
    w_X(H)=product of every popped arrow probability,
    w_X(g)=product of final row-choice probabilities.

Consequently the final mapping has the conditional law given E, independent of the history, and sum_H w_X(H)=1/det(I-X). Rescale arrows to zX and fill private masses, for positive z with zt<1. The history set is unchanged and each history weight is multiplied by z^K. Therefore

    sum_H z^K w_X(H) = 1/det(I-zX).

The nonnegative series converges on an interval about 1, so logarithmic differentiation at 1 gives

    E K = tr((I-X)^(-1) X) = sum_{j>=2} tr(X^j).         (5)

The last identity uses zero diagonal. The initial mapping is independent row choices, the final mapping is the acyclic conditional mapping, and at most K vertex-arrow changes separate them.

Let epsilon be any upper bound on the entries of X. By symmetry, trace(X^2)=sum_ij x_ij^2 <= epsilon t n; for j>=2, 0<=tr(X^j)<=t^(j-2) tr(X^2). Using the eigenvalue series for log determinant and (5),

    -log P(E) <= epsilon n[-log(1-t)-t]/t,
    E K <= epsilon t n/(1-t).                           (6)

The displayed proof is self-contained; the cycle-popping construction is the familiar weighted directed-forest sampler, here with its total pop cost derived directly.

## 4. A local upper bound for the dimer count

For any mapping, even cyclic, start c^(0)=0 at every vertex and iterate the right-hand side of (1). The update map is antitone; for an acyclic mapping its fixed point c satisfies

    c^(k) <= c <= c^(k+1) for every even k.

For each vertex v let N_k(v) count incoming children with label c^(k)=0. Fix even k, put d=k+2, and define

    U(v) = 1{ N_k(v)>=1 and N_(k+1)(v)<=1 },
    U = sum_v U(v).

For acyclic mappings every dimer center has exactly one incoming noncenter, hence D<=U. The indicator U(v) depends only on the backwards mapping neighborhood to depth d, with repeated labels unrolled if necessary.

Changing the arrow at one vertex i can change c^(r) only at vertices reached from i by a positive-length forward walk of length <=r in the union of the old and new maps. Indeed the only changed incoming lists are at the two possible endpoints of i's arrow, and subsequent changes propagate forwards. Because every vertex other than i has the same single outgoing arrow in both maps, this reachability set lies in the union of the first r vertices on the two forward paths from i (one path for each map): returning to i can only restart one of those paths, not create a third branch. The same induction applies to U(v) with r=d. Thus changing one arrow changes U by at most 2d. By the stack coupling and (6),

    E[D | E] <= E[U | E]
              <= E[U] + 2d epsilon t n/(1-t).          (7)

This uses a genuine coupling rather than bounding the entropy cost of conditioning on a rare event.

## 5. Uniform Poisson tree approximation

For each root type v, use the following independent multitype Galton-Watson tree to depth d. A node of type i has, independently for each type j, Poisson(x_ji) children of type j; different nodes reproduce independently. Its total offspring mean is <=1 by symmetry. Let Z be its total number of nodes through depth d, counting repeated types separately. It is stochastically dominated by the corresponding single-type Poisson(1) tree, by adding independent Poisson offspring to each node and extending its descendants. For the latter, the generation sizes B_r have E B_r=1 and Cov(B_r,B_s)=min(r,s), by the conditional mean and variance of Poisson offspring. Hence

    E Z^2 <= (d+1)^2 + d(d+1)(2d+1)/6 = M_d.            (8)

We give the exploration coupling explicitly. Explore the independent mapping backwards in breadth-first order, revealing which rows point to each processed vertex. Couple it to the multitype tree, stopping the comparison at the first discrepancy or repeated type. On a successful partial history with L distinct discovered labels and set P of already processed parents, the as-yet-unassigned row arrows are independent conditional on avoiding P (the complete history is a product of rowwise restrictions). Assigned rows have their parent in P and cannot point to the distinct next parent i. The new child probabilities for unassigned row j are

    x_ji / (1-sum_{a in P} x_ja).

The sum of their absolute differences from x_ji is <=2L epsilon if L epsilon<=1/2, since |P|<=L and sum_j x_ji<=1. At most L rows are already assigned; replacing their zero probabilities by x_ji costs at most L epsilon more. Thus the product Bernoulli child indicators differ in total variation from independent Bernoulli(x_ji) by at most 3L epsilon. Replacing the latter by independent Poisson(x_ji) adds at most sum_j x_ji^2<=epsilon (the Bernoulli-Poisson total variation for parameter a in [0,1] is <=a^2, by coupling the indicator of a positive Poisson variable and then its multiplicity). Excluding any previously discovered label among ideal children costs at most L epsilon, by the union/mean bound. Within-batch duplicates are already counted in the Bernoulli-Poisson discrepancy. Therefore the conditional probability of a failed coupling at this processed parent is at most 5L epsilon. If L epsilon>1/2 the same bound is trivial.

Use such a coupling at every successful step and continue the ideal tree independently after any failure. The ideal marginal is always the specified branching process. Before failure, L is at most its final Z, and the number of processed parents is at most Z. Summing the conditional bounds over successful histories gives failure probability <=5 epsilon E Z^2. In particular, the expectation of any [0,1]-valued statistic of the depth-d backwards unrolling differs from its ideal-tree expectation by at most 5 epsilon M_d. This argument is uniform in n and needs no locally tree-like assumption on the positive-overlap graph.

## 6. The mean dimer rate on the tree

Let a_i^(r) be the probability of label zero after r iterations at a node of type i in the ideal tree. Independence and Poisson thinning give

    a^(0)=1, a_i^(r+1)=exp(-sum_j x_ij a_j^(r)).

The map F on [exp(-1),1]^n is a sup-norm contraction with factor <=exp(-1/e)<7/10: its absolute Jacobian row sum is at most b_i exp(-b_i/e), where b_i=sum_j x_ij<=1, and this expression increases on [0,1]. It maps the cube into itself and includes a^(0). Let a be the unique fixed point, s_i=sum_j x_ij a_j, so a_i=exp(-s_i). We have

    ||a^(r)-a||_infty <= (7/10)^r,
    ||a^(r+1)-a^(r)||_infty <= (7/10)^r.

For even k, the potential label-zero children (using c^(k)) include the guaranteed ones (using c^(k+1)), since the iterates bracket one another even in the truncated tree. The probability of any uncertain child is at most its expected count, <=(7/10)^k by thinning and the preceding difference bound. If no child is uncertain, U(v) is exactly the event of one guaranteed child. The latter count is Poisson with mean sum_j x_ji a_j^(k+1), within (7/10)^k of s_v. The function g(s)=s exp(-s) is 1-Lipschitz on [0,1]. Combining these facts and the exploration bound proves

    E U(v) <= s_v exp(-s_v) + 2(7/10)^k + 5 epsilon M_d. (9)

The average of the main term has a sharp universal upper bound. Symmetry and substochastic row sums imply

    sum_i s_i <= sum_j a_j = sum_j exp(-s_j).

On 0<=s<=1 let h(s)=s-exp(-s) and g(s)=s exp(-s). The function h is strictly increasing, and g composed with h^(-1) is increasing and concave: its derivative at h(s) is

    g'(s)/h'(s) = (1-s)/(exp(s)+1),

a nonnegative decreasing function. Jensen and average h(s_i)<=0 give

    (1/n)sum_i g(s_i) <= g(h^(-1)(0)) = omega^2,         (10)

where omega=exp(-omega). In particular no regularity or equal-degree assumption on X is needed. The bound omega^2 is approached by the tree fixed point for dense uniform full-row matrices.

## 7. Quantitative lower bound and explicit threshold

Combine (3), (6), (7), (9), (10) for arrow-row sums <=t<1:

    -(log W)/n <= epsilon[-log(1-t)-t]/t
      + log(2)[omega^2+2(7/10)^k+5 epsilon M_d
                         +2d epsilon t/(1-t)].         (11)

For an arbitrary full-row instance X with max overlap <=epsilon, first use tX and fill the removed mass by private colors. This has row sums of arrows <=t and max entries still <=epsilon, so (11) applies. The established [incremental two-private-color merge inequality](pair-merge-and-local-bounds-agent45.md) restores each edge increment (1-t)x_ij at cost at most the factor 1-b+b^2>=exp(-b), 0<=b<=1. Since sum_{i<j} x_ij<=n/2, W(X)>=exp(-(1-t)n/2) W(tX). Thus the right side of (11) plus (1-t)/2 bounds -(log W(X))/n.

For epsilon=10^(-7), choose t=399/400, k=22, d=24, M_d=5525. Then [-log(1-t)-t]/t<7 (log 400<7 and t=399/400). Use omega<709/1250 and log(2)<1733/2500. The resulting rational upper bound is

    C = (1-t)/2 + 7 epsilon
      + (1733/2500)[(709/1250)^2+2(7/10)^22
                    +5 epsilon*5525+48 epsilon*t/(1-t)]
      = 2850609493977194318288917/12500000000000000000000000
      < 1141/5000.

All transcendental comparisons are elementary with strict rational certificates: e<2719/1000 by bounding its series tail after degree five; e>27/10 from the first six terms, so log(400)<7. For the contraction, 1/e>9/25 and the degree-three lower Taylor sum at 9/25 exceeds 10/7. The degree-five positive Taylor sum at 709/1250 exceeds 1250/709, proving the bound on omega. The degree-six lower sum at 1733/2500 exceeds 2, proving the log(2) bound. Finally the degree-five alternating lower Taylor sum for exp(-229/500) exceeds 1719/2719 > p. These and the rational calculation are checked exactly in the companion script. This proves W>=exp(-1141 n/5000).

For even n this implies W>=p^(n/2). For odd n>=287, (1141/5000)n <= (229/1000)(n-1), so W>=p^((n-1)/2). For odd n<=286, use the same incremental merge inequality starting from all-private rows: W>=exp(-sum_{i<j} x_ij)>=exp(-epsilon n(n-1)/2)>=p^((n-1)/2). Hence W>=p^floor(n/2) for every diffuse full-row family.

By Tutte-Berge choose a vertex set A with

    nu(G)=|A|+sum_{components C of G-A} floor(|C|/2).

The subfamilies on the components have disjoint supports (overlaps to removed rows become private), retain full row mass, and inherit the maximum-overlap bound. Their weights multiply. Apply the just-proved floor(|C|/2) bound to each; then append the rows of A one at a time using the [pair-supported exponential extension](pair-support-extension-agent45.md), at factor at least p per row. This gives W>=p^nu(G), as claimed.

The limit statement follows from the same parametric bound by taking epsilon->0, t->1, even k->infinity sufficiently slowly (e.g. 1-t=epsilon^(1/4) and k the nearest even integer to log(1/epsilon)). Every error term vanishes. The strict comparison 2^(-omega^2)>sqrt(p) follows already from (1733/2500)(709/1250)^2<229/1000 and p<exp(-229/500).

## 8. Scope and reproducibility

[Exact checker](../sims/diffuse_pair_support_agent45.py) verifies the rational inequalities, the mapping identity (2) and acyclic determinant identity (4) on small weighted graphs, and the cycle-history generating series through bounded orders. These diagnostics are supplementary; the all-order bound is proved analytically above. The theorem relies on the earlier pair-supported incremental merge and exponential extension results, which are linked explicitly.

The maximum-overlap hypothesis concerns *aggregate* two-row overlap, not individual color weight. It is preserved by induced row restriction. The threshold is sufficient, not necessary. It does not cover concentrated-weight cores with many large overlaps, nor supports of size >=3. It is not a complete solution of the original conjecture. Independent nonauthor review and scoped priority check pending; no verified original-problem count change.
