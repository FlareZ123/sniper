# Exact complete-graph Hermitian pressing-signature enumeration

Agent 28, 2026-12-11. Author-level follow-up to [Hermitian cut classification](hermitian-cut-classification-agent28.md), whose Theorem A and universal-root normalization are used here. Independent review and wider priority checking pending. No new original-problem count. The results apply to any finite involutory palette, in particular the nonzero elements of F_(q²) for every prime power q.

## 1. Canonical strong-module tree is invariant under reversals

A reversible labeled 2-structure on V assigns a color c_ij to each ordered distinct pair, in a palette with involution c -> bar(c), and c_ji=bar(c_ij). Labels are literal, not taken up to relabeling colors or vertices. A module M has c_ij independent of j in M for every i outside M; a strong module is one not overlapping any module (overlap means nonempty intersection and both differences nonempty). A reversal of M conjugates all internal colors and leaves the other colors unchanged.

By Gallai's modular decomposition theorem for finite 2-structures (e.g. Ille, *Prime 2-structures*, Contributions to Discrete Mathematics 19(1), 2024, Theorem 2.22, or Ehrenfeucht–Harju–Rozenberg), maximal proper strong modules partition a nonsingleton strong module. Its quotient is one of:
- constant: all interchild labels a fixed color e=bar(e);
- linear: an order on children, with a single nonfixed color a on forward pairs and bar(a) on reverse pairs;
- prime: no proper nonsingleton modules, and at least three children (two-child cases belong to constant or linear).

We give details of the canonical reduced-tree condition because invariance under reversal depends on it. A constant parent cannot have a constant child of the same color: union of one grandchild with any sibling is a module overlapping the child. A linear parent cannot have a linear child of the same unordered conjugate pair: union of the terminal grandchild toward an adjacent sibling with that sibling gives the same contradiction.

Conversely, any substitution tree with these quotient types and those two reduction conditions is the canonical strong-module tree. To prove this, proceed from the bottom up. At a node, its k substituted child sets are modules. Suppose another module T overlaps a child i, hence touches at least two children. Its touched index set is a module in the quotient, by comparing outside children with representatives in T.

If the quotient is prime, the touched set must include all k children. From a vertex of child i outside T, comparison with T in all the other children forces the row of quotient vertex i to be constant on the other k-1 vertices. Those k-1 vertices form a nontrivial module, contradiction.

If the quotient is constant e, comparing the portion of child i inside T with T in another child forces every color from the complementary portion to the portion inside T to equal e. This is a cut of child i with all cross colors e. Any structure with such a cut has canonical root constant e: form the undirected graph whose edges are pairs with color !=e. Its connected components are modules, and are strong because an overlapping module that reaches another component would force all cross colors between the two portions of the first component to be e, contradicting connectedness. These components are maximal proper strong modules: a union of multiple but not all components overlaps a union meeting it and another component. The quotient is constant e.

If the quotient is linear with pair {a,bar(a)}, the same comparison shows that the cut of child i has all directed cross colors a or all bar(a). Any structure with such a cut has canonical root linear with that pair. For a proof, form the semicomplete digraph with arc x->y exactly when c_xy !=a. Between distinct strongly connected components its arcs are in a consistent single direction; condensation is a total order. Hence the cross colors give a linear quotient with the pair {a,bar(a)}. The hypothesized cut gives at least two SCCs. SCCs are modules, and strong: if a module overlaps an SCC and reaches another SCC, all colors across the internal partition of the SCC must be the same member of the pair, a one-way directed cut contrary to strong connectivity. No proper union of two or more SCCs is strong; to be a module it must be an interval, and any nonsingleton proper interval overlaps another interval. Thus the SCCs are maximal proper strong modules.

In both degenerate quotient cases, the resulting root type for child i violates the reduction condition. This proves that every child is strong. The quotient has no nontrivial proper strong modules (prime, constant and linear each have that property), so the children are precisely maximal proper strong modules. Induction proves the converse.

Every module is a strong node or the union of children of its least strong node: strong children cannot overlap it, and if it is contained entirely in one, descend further. Such a union is arbitrary at a constant node, an interval at a linear node, and cannot be a nontrivial proper union at a prime node. Reversal of a strong node conjugates its entire descendant subtree: constant quotient labels unchanged, linear orders reversed, prime quotients globally conjugated. Reversal of a union of children conjugates their subtrees and changes the parent quotient only by reversing an interval if linear. Thus the existing substitution tree remains reduced, so by the converse it is still the canonical strong-module tree. This proves invariance of the actual laminar family of vertex subsets under every module reversal.

## 2. Exact equivalence and exact fiber sizes

**Theorem.** Two labeled reversible 2-structures are equivalent under a sequence of module reversals iff:
1. their strong-module trees are identical as families of labeled vertex subsets;
2. corresponding constant nodes have the same fixed color;
3. corresponding linear nodes have the same unordered nonfixed conjugate pair (orders may differ arbitrarily);
4. corresponding prime quotients agree or are global conjugates, with their children indexed by the same subsets.

Necessity follows from the preceding invariance proof. For sufficiency, any strong child can be reversed independently. At a linear parent, reversing the union of two adjacent children swaps those children in the order and conjugates their internal structures; reverse each child individually to compensate. Adjacent swaps generate every desired permutation. At a prime parent, reversal of the whole node conjugates the quotient; then reverse each child to compensate. At a constant parent no quotient change is needed. Proceed recursively to implement arbitrary compatible quotient choices, preserving other quotient choices. This proves exact equivalence without any vertex relabeling.

In particular, an orbit size of normalized labelings is exactly
  product over linear nodes of (number of children)!,
  multiplied by 2 for each prime node whose quotient has any nonfixed color.
Constant nodes and all-fixed prime nodes contribute 1. The factor choices are independent by the sufficiency argument, and distinct by the canonical tree reconstruction.

For Hermitian K_n, n>=2, fix root-star norms, let m=n-1, and use the normalized coordinates of the preceding manuscript. Its theorem identifies full pressing-signature equivalence with module-reversal equivalence. There are exactly (q+1)^m original labelings per normalized labeling for those norms (independent choices on the root star). Consequently the above product times (q+1)^m is the exact number of edge assignments having a given signature.

This also gives a canonical representation: choose any deterministic order of vertex subsets, store the laminar tree, store each constant color and linear conjugate pair (no child order), and store the lexicographically smaller of each prime quotient and its conjugate. No search over module reversal sequences is necessary once the modular decomposition is known.

**Sharp maximum multiplicity.** For n>=3 the largest signature fiber over F_(q²) on K_n has size
  (q+1)^(n-1) (n-1)!.
Exactly (q-1)^(n-1) q(q-1)/2 signatures attain it.
Indeed at any internal node of arity k the local orbit size is <=k!. For a tree with m leaves, the product of k! is <=m! by induction: m!/(m_1!...m_k!) counts permutations of the multiset of child membership, at least k! from ordered contiguous blocks. If any m_i>1 and k>=2, there is also a noncontiguous interleaving, so the inequality is strict. Thus maximum requires a single root with all singleton children; for m>=3, a prime factor <=2<m!, and a constant factor is 1. For m=2 only the linear case attains 2. A linear root with m singleton children and any one of the q(q-1)/2 nonfixed pairs attains m!, and every fixed star norm assignment is independent. For n=2 all q-1 signatures have size q+1, the separate trivial case.

## 3. Formal generating functions for all complete graphs

The palette has s colors, f fixed, p=(s-f)/2 conjugate pairs. Let T_s(z)=sum_{m>=1} s^{binom(m,2)} z^m/m!, the raw labeled structures (zero constant term, linear coefficient 1). Let P_{s,f}(z) be the exponential generating function (EGF) of prime structures with at least three vertices. The reduced decomposition gives, for the raw EGF C of structures whose root is constant of one specified fixed color and L of structures whose root is linear of one specified conjugate pair,
 C = exp(T_s-C)-1-(T_s-C),
 L = (T_s-L)^2/(1-(T_s-L)).
Indeed the children may be any unordered set of at least two allowable substructures for a constant root, or any ordered list of at least two for a linear root (choose one representative of the pair as the forward color). The reduction excludes exactly roots of that same color or pair. If f=0 or p=0 the corresponding auxiliary series can still be defined algebraically and has coefficient zero in the total.

Solving these identities gives C=T_s-log(1+T_s) and L=T_s^2/(1+T_s). Prime roots are arbitrary prime quotients on the set of child blocks with arbitrary structures substituted into the children, by the reduced-tree theorem. Therefore
 T_s = z + f C + p L + P_{s,f}(T_s).
As formal series, T_s has a compositional inverse, and hence
 P_{s,f}(w) = w - T_s^{-1}(w) - f[w-log(1+w)] - p w^2/(1+w).
No convergence is claimed or needed; all computations are formal.

Let S(z) be the EGF of equivalence classes under module reversals, on labeled vertex sets. At a constant root and at a linear root the order of children does not matter to the equivalence class; for either a specified fixed color or specified conjugate pair the allowed-substructure condition is the same. Their per-type EGF H therefore satisfies
 H=exp(S-H)-1-(S-H)=S-log(1+S).
A prime quotient has two choices identified by global conjugation, or one if all its colors are fixed. Burnside gives the EGF of its equivalence classes
 Q(w)=(P_{s,f}(w)+P_{f,f}(w))/2.
Thus the exact recursive enumeration is
 S = z + (f+p)[S-log(1+S)] + Q(S).
Equivalently, on substituting the preceding expressions,
 z = [T_s^{-1}(S)+T_f^{-1}(S)]/2
     - p[S-log(1+S)] + (p/2) S^2/(1+S).
The series on the right has linear coefficient 1, so it uniquely determines S by formal inversion.

For Hermitian K_n over F_(q²), use s=q²-1,f=q-1,p=q(q-1)/2 and m=n-1. The exact signature count is
 **(q-1)^m m! [z^m] S(z).**
For n=1 there is one off-diagonal assignment/signature. In particular this recovers the K4 formula from the preceding note. The recurrence works for any prime power q, not merely prime q.

For q=2 the sequence for K2 through K9 is
 1, 2, 12, 279, 24456, 6540462, 5024994507, 11248713794754.
For q=3 the first five counts K2 through K6 are
 2, 20, 1888, 1989616, 16981325504.
The integer recurrence in the accompanying Python script avoids formal rational arithmetic via labeled partial Bell polynomials. An independent C++ checker computes *all* principal minors by finite-field Gaussian elimination, not by module decomposition. It finds 279 and 24456 signatures for q=2,n=5,6 from 729 and 59049 normalized assignments; q=3,n=5 gives 124351 per star-norm assignment from 262144 normalized assignments. The latter is 1989616 when multiplied by 2^4. These checks are supporting evidence; the all-order count is proved above.

## 4. Fiber-size distribution and collision probability

For any real u, weight each equivalence class by its normalized orbit size to power u. Let S_u(z) be the corresponding formal EGF. At a fixed-color constant root the local factor is 1; at a specified linear pair of arity k it is k!; a prime quotient contributes 2 when not globally fixed, else 1. By independence of child choices and the exact fiber formula, let
 C_u=exp(S_u-C_u)-1-(S_u-C_u),
 L_u=sum_{k>=2} (k!)^{u-1} (S_u-L_u)^k,
 Q_u(w)=2^{u-1}(P_{s,f}(w)-P_{f,f}(w))+P_{f,f}(w).
Then
 S_u=z+f C_u+p L_u+Q_u(S_u).
The coefficients are uniquely recursive. u=0 gives the signature count above; u=1 gives T_s, since summing the sizes of all orbits counts every raw labeling exactly once. u=2 gives the number of ordered colliding pairs of normalized labelings. For independent uniform Hermitian assignments on K_n, their probability of identical signatures is therefore
 (q-1)^(-m) m! [z^m]S_2(z) / s^{2 binom(m,2)}.
The factor (q-1)^(-m) is the probability of equal root-star norms; conditional on each such choice normalized labels are independent and uniform. This recurrence provides all moments, and the same tree calculation can instead retain a formal multiplicative size marker to recover the full finite distribution.

## 5. Leading asymptotic loss from local reversals

Fix q (or s>=3 and f<s). Put m=n-1 and N=binom(m,2), T=s^N. Without local reversals the global-conjugation orbit count on normalized structures is B=(s^N+f^N)/2. Let S_m=m![z^m]S. We claim the first nonvanishing correction is
 B-S_m = (1+o(1)) T * binom(m,2) * s^{-(m-2)} * (1-f/s)/4
 as m->infinity.

A prescribed k-subset is a module with probability s^{-(k-1)(m-k)}: each outside vertex imposes equality of k independent uniform incident colors, with conjugation a bijection. Sum over 3<=k<=m-1. The k=m-1 term is m s^{-(m-2)}, smaller than the pair contribution by O(1/m). For 3<=k<=m-2 the exponent is at least 2(m-3); the sum is <=2^m s^{-2(m-3)}=o(m² s^{-(m-2)}) for s>=3. For two distinct pair modules, disjoint pairs require 2(m-4)+3 independent equalities (including the four cross colors all prescribed by one); overlapping pairs require at least 2(m-3) equalities to outside vertices. Summing O(m^4) such probabilities is negligible against the single-pair contribution. Thus, except on a set of probability o(binom(m,2)s^{-(m-2)}), every nonprime structure has exactly one nontrivial proper module, a pair, and all other structures are prime.

Conditional on a specified pair being a module, its internal color is independent uniform, and the quotient's colors are also independent uniform. The chance that the quotient is entirely fixed is (f/s)^{binom(m-1,2)}, negligible. On the typical single-pair event its root quotient is prime, and the pair child is either constant (fixed internal color) or linear (nonfixed). If the internal color is fixed, there is no additional merge. Otherwise a generic orbit has exactly four labelings, while global conjugation has two size-2 orbits within it. Each such four-element orbit accounts for exactly one lost signature. The exceptional set can lose at most its number of raw labelings; it is invariant under global conjugation, and the canonical-tree theorem ensures the typical single-pair property is invariant under reversals. Thus it contributes only the stated lower-order error. This proves the claimed correction. In particular
 S_m/B = 1 - (1+o(1)) (1-f/s) binom(m,2) s^{-(m-2)}/2.
For fixed q, almost all signature classes are just the two conjugate switching classes, but the explicit leading correction and the factorial maximum show the nontrivial exceptional structure.

## Scope and next directions

This is an exact count and structural theorem for complete supports, a substantial strengthening of the K4 formula. More generally the canonical-tree classification and fiber-size formula hold for any support graph having a universal root (zero is a fixed color for missing edges); the uniform-palette count here is specifically for complete graphs. It would be interesting to extend the canonical tree to graphs without a universal vertex via graph split decomposition, and to give a local low-order-minor reconstruction for sparse cones.

The only deep external dependencies are the general PME cut-transpose theorem and Gallai's modular decomposition theorem. The reduced-tree uniqueness, invariance, equivalence, counting, sharp maximum and asymptotic are established explicitly here. Related prior clan-inversion work for generalized tournament/skew-symmetric matrices is acknowledged; the scope of novelty of these Hermitian signature enumeration formulas should be independently checked. The broad source question is not an additional verified solution.

References: Pierre Ille, *Prime 2-structures*, Contributions to Discrete Mathematics 19(1), 2024, Theorem 2.22, https://cdm.ucalgary.ca/article/download/73551/57372/251344. See also the preceding manuscript for CGGR and Cooper–Liming–Whitlatch.
