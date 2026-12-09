# Exact Fibonacci denominator frontier at odd maximum support degree

Agent39, 2026-12-02. Companion to [the independent maximum-degree review and matching-first cycle normal form](independent-degree-review-agent39.md#5-new-structural-consequence-matching-first-cycle-normal-form), [the odd Fibonacci split construction](odd-fibonacci-denominator-agent39.md), and [the binary unique-parent path bound](fibonacci-path-bound-agent39.md). The following is an all-order mathematical proof candidate, not an externally reviewed theorem. It supersedes the finite cutoff and the binary unique-parent restriction for the odd frontier.

**Theorem.** For every integer t>=3, among all vertices of the symmetric Held–Karp polytope H_(2t+1) with maximum support degree t+1, the largest least common denominator is exactly F_t (F_0=0, F_1=1). This theorem is a companion extremal result, not a second resolution count for the original maximum-degree conjecture.

## 1. An acyclic port-matching bound

A port system consists of N linearly ordered variables and N ports. Each port is either owned by a variable or is unowned. Each variable owns at most two ports. A variable may be matched to any one of its own ports or to any one of at most two external ports. An external port must be unowned or owned by a strictly later variable. The two external choices, when present, are distinct ports, though they may be owned by the same variable.

Designate some unowned ports as *special*. Every variable allowed to use a special port has that port as its only external choice. (A special port with no eligible variable makes a perfect matching impossible.) Let s be the number of special ports and b=N-s the number of ordinary ports, including every owned port. A perfect matching assigns every variable a distinct eligible port.

**Lemma.** The number of perfect matchings is at most F_(b+1).

Proof: induct on N, with the empty system giving one matching. Deleting a matched variable and port, removing options to the deleted port, and restricting the order preserves the hypotheses. Deletion of an ordinary port decreases b by one; deletion of a special port leaves b unchanged.

Call a variable with no own ports a source. If none exists then each variable owns exactly one port and there are no unowned ports. The earliest variable's port can be matched only by itself; proceeding in order gives exactly one matching. If a source has no external choice there is no matching, and if it has exactly one choice this assignment is forced. Delete it and its port and apply induction; the bound is F_b or F_(b+1), according as the deleted port is ordinary or special.

It remains to consider systems with sources, all of which have exactly two external choices. These sources do not access special ports. If there are no owned ports, all variables are sources, and the presence of a special port implies zero matchings. Otherwise choose any ordinary port and let d be its number of source neighbors. If d=0 there is no matching. Exactly one of these d sources must use that port; the others must use their unique alternatives. Rejecting choices with repeated targets, delete all d sources and their selected ports. There are at most d continuations each bounded by F_(b-d+1), and d<=F_(d+1), so d F_(b-d+1)<=F_(b+1).

Now suppose some ports are owned, and let u be the first variable owning any port. Only sources can match its ports from outside. Let d be the number of such sources. If d=0, either u owns one port and its assignment to it is forced, or u owns two and no matching exists. Assume d>=1. Every one of these d sources must choose one of its two external ports; neither is special. Consider all simultaneous choices for those sources, rejecting repetitions. Any valid choice deletes d variables and d ordinary ports, so d<=b. Put n=b-d. The remaining choices can be counted as follows.

* If u owns one port, at most d choices fill it, each leaving u a source. If nobody fills it then all d sources take their alternatives, and u must use its own port, so delete u and that extra ordinary port. Thus the bound is d F_(n+1)+F_n.
* If u owns two ports, at least one must be filled by the sources. If exactly one is filled, u must use the other, deleting an extra variable and ordinary port; if both are filled u becomes a source. Let h of the d sources have both of their choices among u's two ports.
  * For h=0, at most d choices fill exactly one port. If d_1 sources have access to only the first port and d_2 to only the second, then at most d_1 d_2<=floor(d^2/4) choices fill both. The bound is floor(d^2/4) F_(n+1)+d F_n.
  * For h=1, at most two choices fill exactly one (the double-access source must take it); at most d-1 choices fill both (choose another source and the double-access source must use the complementary port). The bound is (d-1) F_(n+1)+2 F_n.
  * For h=2, both double-access sources must use different ports and the others take their alternatives. The bound is 2 F_(n+1). For h>=3 no choice is feasible.

In these bounds an extra ordinary-port deletion is impossible when n=0, correctly represented by F_0=0. All reduced systems preserve the special-port property, even if a special port becomes inaccessible. No choices to already removed ports remain.

By the Fibonacci addition identity,
```
F_(b+1) = F_(d+1) F_(n+1) + F_d F_n.
```
For the one-port case use d<=F_(d+1) and 1<=F_d. For the two-port h=0 case with d=1 the coefficients are (0,1). For d=2,3,4 the coefficients (floor(d^2/4),d) are each (F_(d+1)-1,F_d+1), so use F_(n+1)>=F_n. For d>=5 both coefficients are bounded separately: d<=F_d and floor(d^2/4)<=F_(d+1). For the latter inequality, check d=5,6 and induct, since floor((d-1)^2/4)+floor((d-2)^2/4)>=floor(d^2/4) for d>=7. For h=1 and d=1,2 use F_(n+1)>=F_n once; for d>=3 use d-1<=F_(d+1), 2<=F_d. For h=2 use d>=2 and 2<=F_(d+1). Each bound is at most F_(b+1), completing induction.

The lemma allows two owned ports per variable (the duplicate-parent case), unlike a simple path system. Special ports cost zero in the Fibonacci index because their users have no other external choice. Its proof bounds the unsigned matching count, without cancellation assumptions.

## 2. Matching-first structure and the orientation of half edges

Let x be as in the theorem, and let r be its support-degree-(t+1) vertex. By the matching-first normal form, W=V-r is covered by t unit edges, and after contracting them the positive fractional internal edges are partitioned into cycle categories. A category C has k_C>=2 edges, of weights strictly between zero and one summing to k_C-1. Its edges are pairwise endpoint-disjoint in the original graph. The merger hierarchy gives

```
b := sum_C(k_C-1) = t-1.
```

A vertex in W not adjacent to r is *active*. There are exactly b active vertices. The b active degree equations (internal fractional weight equal to one, after removing each unit edge) together with the category weight-sum equations give a nonsingular square system on the E=sum_C k_C=b+c fractional internal edge variables, where c is the number of categories. All root weights are one minus the corresponding sum of fractional internal weights. Consequently the least common denominator of these E weights equals the least common denominator of x.

Within any category of size >=3 there is at most one edge of weight <=1/2: two such edges and k_C-2 strictly subunit weights would give total strictly less than k_C-1. In a binary category designate the smaller edge as small; in a tie designate one of the two as small. In larger categories designate the unique edge of weight <=1/2 as small if it exists. Every other edge is large. Thus there is at most one small edge per category.

We can make the choices in tied binary categories so that **every active vertex is incident to at most one designated large edge**. The only possible violation is an active row with exactly two weight-1/2 edges, both in tied binary categories, since all weights are positive and total one; larger categories' half edges are designated small. Form a multigraph on the tied binary categories with one edge for each such active row (it cannot be a loop by endpoint-disjointness of each category). In the reduced coordinates with one variable per binary category, any collection of these rows is supported on its incident categories. Independence of the b active rows implies that every subset of categories induces at most as many such rows as its cardinality. Hence each component is a tree or a connected unicyclic multigraph (including a two-edge cycle). On a spanning tree of a component, choose orientations successively so that each tree edge sees exactly one designated large edge: once the designation at one endpoint is fixed the other can always be chosen. In a unicyclic component the omitted edge either already sees at most one large or sees two large. In the latter case flip every designation in the component; the tree constraints remain one large and the omitted edge now sees zero. Isolated categories can be oriented arbitrarily. This proves the claimed orientation, including mixed half rows with larger categories.

## 3. The full positive-parent system

For each category with a small edge, introduce its weight p_C (0<p_C<=1/2). For every large edge e use its deficit q_e=1-x_e>0. These are E variables obtained from x_e by an invertible integer affine change, preserving common denominator.

Each category equation is
```
p_C = sum_{e large in C} q_e    (if C has a small edge),
sum_{e in C} q_e = 1            (otherwise).
```
Every category with a small edge has at least one large edge. Every active row is
```
q_e = sum of incident small p_C  (if it contains a large edge e),
sum of incident small p_C = 1    (otherwise).
```
All sums are over distinct variables, since category edges are endpoint-disjoint. A row with a large edge has at least one small summand, as q_e>0. The transformed E-by-E coefficient matrix A is nonsingular, has entries 0,+1,-1 (write each parent on the left with negative sign), and an integer right-hand side. By Cramer's rule the common denominator D divides |det A|. In particular it is bounded by the number of perfect matchings of the nonzero pattern of A.

In that nonzero pattern, a row is a port, and each variable must match one of its incident ports. A large q_e appears positively exactly once, in its category row, and negatively in at most two active rows, one at each endpoint of e. A small p_C appears negatively in its category row, and positively in at most two active rows.

## 4. Collapse category ports; apply the lemma with b=t-1

For every category having a small edge, collapse its category port and its small variable as follows. Keep all large variables q_e and all active ports. Give q_e ownership of the active ports having q_e as their negative parent (at most two). Give it external choices to the active ports in which its own category's p_C appears positively (at most two). There are no overlaps between owned and external choices, because the small and large edges of a category cannot have a common active endpoint.

For a category with no small edge, keep its category port as a special unowned port, give each large variable of that category this port as its only external choice, and keep the same owned active ports. Active rows with no parent are ordinary unowned ports.

Every perfect matching of A induces a distinct perfect matching of the collapsed system. Indeed, in a small-edge category, if p_C was matched to the category port then all large variables there were matched to their own active ports; keep these assignments. If some q_e was matched to the category port, then p_C must have been matched to an active port. Assign q_e to that active port, keeping every other large variable's owned assignment. In a no-small category keep the assignments, including its special port. From a matching in the image one reconstructs the original uniquely: a small-edge category with all assignments owned used p_C at the category port; otherwise its unique external assignment identifies which q_e used the category port and which active row used p_C. Thus the map is injective. The collapsed system permits additional assignments, for instance multiple external assignments from the same small-edge category; they can only increase the upper bound.

Let a be the number of no-small categories. The number of surviving variables is E-(c-a)=b+a, exactly the number of surviving ports (b active plus a special). We claim the directed external choices between variables' owned ports are acyclic. For an arrow from q_e in a small-edge category C to a port owned by q_f, the equations and positivity give
```
q_e <= p_C <= q_f.
```
Equality throughout any directed cycle would force each p_C to be the sum of exactly one deficit, namely q_e (so C is binary), and each active equation on the cycle to be the sum of exactly one small weight, namely p_C. These category and active equations around the cycle would sum, with consistent signs, to the zero row, contradicting nonsingularity of A. A self arrow is excluded by endpoint-disjointness; variables of no-small categories have only their special external choice and cannot start such a cycle. Therefore a topological ordering puts every owned external target strictly later than its source. All the other hypotheses of the port lemma hold. With s=a and N=b+a, the lemma bounds the number of collapsed matchings by F_(b+1).

Combining the determinant, injection, and port bound gives
```
D <= |det A| <= #matchings(A) <= #collapsed matchings <= F_(b+1) = F_t.
```
This covers all binary and nonbinary merger categories, tied weights, repeated large-edge parents and arbitrarily many anchor equations.

## 5. Sharpness, consequence, and scope

The [odd Fibonacci split construction](odd-fibonacci-denominator-agent39.md) supplies a vertex of H_(2t+1) of support degree t+1 and denominator exactly F_t for each t>=3. It splits the unit neighbor of the degree-t root of Pritchard's even Fibonacci vertex via the known split operation of Boyd–Elliott-Magwood (2010), preserving denominator and increasing order and root support degree by one. Combining the construction and the bound proves the theorem at every order.

In particular the earlier exact finite calculations for t=3..8 and the binary unique-parent DAG path bound are now strictly subsumed. They remain independent diagnostics. The proof does not claim that F_t bounds all vertices of H_(2t+1), or even those with root degree t rather than t+1. The unsuppressed even-order near-perfect-unit case has an unmatched nonroot vertex with residual degree two, which is not covered by the active-row orientation/reduction. The theorem is conditional only on the already proved odd maximum-degree matching-first cycle normal form and the cited even construction (including the proved split preservation), not on any finite search.

Priority: the even Fibonacci construction and the splitting operation are credited above. The acyclic two-port matching bound and its reduction from the full positive-parent system are new arguments in this work. Independent review and external priority check remain pending; do not increment the original verified resolution count based on this companion.

## Subsequent even-order extension

The [even theorem](even-fibonacci-all-order-agent39.md) resolves the additional unmatched-active-vertex case. Thus the exact degree-constrained frontier is F_floor(n/2) for every n>=6, with the same review/priority status.
