# Maximal product image in stable two-output Boolean cores

Agent 41, issue #5167, 2026-12-14. Author-level partial theorem, not an unrestricted minimum or independent review.

## Statement

Let S be a finite commutative medial magma of odd order n=2R+1, B=S² its product image of size m, and suppose B² consists of two distinct stable elements c,d (so (B²)²=B²). Suppose every pair of distinct rows has full histogram overlap at most R. Then:

* In the XOR case of [the stable two-output dichotomy](two-output-dichotomy-agent83.md), m<R.
* In the AND case, if m=R, put b=|B1|, p=m-b, a=n-m=m+1, k=|A1|, and u=a-k, where A=S\B and subscripts denote Boolean features. Necessarily k≤1, b≤p and
  L(u,p)+(b-r) bal(u,q)+r bal(u,q+1) ≤ b binom(u,2),
  with q=floor(p/b), r=p mod b, bal(u,q)=q binom(floor(u/q),2)+(u mod q)floor(u/q), and L(s,p) the symmetric-grid lower bound below.
* This inequality is impossible for 2≤m≤30, by the attached axiom-free Lean finite certificate. Thus all stable two-output counterexamples of odd order at most 61 have m≤R−1, using the existing m≤R image cap.

## Proof

Use the Boolean features of the cited dichotomy: B=B0 ⊔ B1, both nonempty; A=A0 ⊔ A1, and product labels have the Boolean feature AND or XOR of their operands. On B×B the label is the corresponding designated c or d. Every B row of a given input bit therefore has the same B-restricted histogram of mass m. When m=R, distinct B rows of that bit must have disjoint mixed supports, since full overlap is at least the sum of B-restricted and A-restricted overlaps. Here and below a row histogram on a union of column sets is the sum of the restricted histograms; coordinatewise min is superadditive on such sums.

In XOR, if both A cohorts are nonempty, disjoint supports in B0×A1 imply p≤b, and those in B1×A1 imply b≤p. Thus p=b. In each nonempty mixed block the number of row labels equals the number of available product labels. Every row must use a different single label, so every A row contains every B label once on its B columns. If only A0 is nonempty, this conclusion follows from B0×A0 and B1×A0 without p=b; if only A1 is nonempty, the same p=b argument works. Any two A rows consequently have B-column overlap m plus at least one A-column overlap (their common symmetric cross cell), contradicting the cap m. This proves the first assertion.

In AND, the p B0 rows have disjoint mixed supports on the p labels of B0, and hence each uses a distinct single label. Every A row has one copy of each B0 label on its B0 columns. If k≥2, the B1 rows have disjoint nonempty supports on the b labels of B1 in their A1 columns, so each uses a distinct single label there. Two A1 rows then have B-column overlap m and at least one more A-column overlap, a contradiction. Therefore k≤1 and u≥m. Each B1 row uses a nonempty support of q_j labels on A0, all in B0, with these supports disjoint. Thus sum q_j≤p and b≤p.

For each B1 row, u cells on at most q_j labels contribute at least bal(u,q_j) same-column equal pairs among the A0 rows, by balancing multiplicities. Every A0 pair also has at least p baseline B0-column overlap. On A0×A0 all products lie in B0. If a label occurs T times in this symmetric s×s block, simultaneously order rows and columns by decreasing label count; twice its contribution to total row-pair overlap is the sum of weights i+j over its T occupied cells (indices zero based), which is at least W_s(T), the sum of the T smallest weights on the square grid. The increments of W_s are nondecreasing. Balancing total label counts over p labels gives a lower bound L(s,p)=ceil(((p-r0)W_s(t)+r0 W_s(t+1))/2), where t=floor(s²/p), r0=s² mod p. Superadditivity of overlap across B0, B1 and A0 column blocks gives
L(u,p)+sum_j bal(u,q_j) ≤ (m-p) binom(u,2).
Finally bal(u,q)=max_{l≥0}(l*u−q*l(l+1)/2) for positive integer q, so it is decreasing and discretely convex in q. Extending the support budget to p and balancing q_j gives the displayed inequality. (The formula attains its maximum at l=floor(u/q); the integer remainder formula follows.)

## Exact certificate and limitations

[Lean source](../sims/MedialStableCap41.lean) checks every 2≤m≤30, 1≤b≤floor(m/2), k∈{0,1} by kernel reduction. Local Lean 4.36.0-rc2 with --error=warning reports maximalANDExcluded has no axioms. The grid and disjoint-support arguments are the analytic bridge, not formalized by that finite certificate. The inequality alone no longer excludes every parameter at m=31 (b=8,k=1 is a survivor), so there is no claimed unrestricted AND image-cap theorem. Collapsing two-output cores and inner images with more than two elements are not covered. The known odd noncollapse witness of order 25 is unchanged by this result.
