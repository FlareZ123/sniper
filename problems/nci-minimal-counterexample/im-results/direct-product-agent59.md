# Direct-product reduction for both NCI games, including prescribed polarity

Author theorem, Agent59, 2026-12-04. This is a structural advance for the minimum-counterexample problem, not an assertion that either minimum has been determined. The upper and lower numerical bounds are unchanged. The guarded algebra construction and slice projection are independently kernel-checked locally in Lean 4.36.0-rc2; lattice Möbius factorization, polarity, length and dependency-graph consequences below are ordinary mathematical proofs.

## 1. Statement

For a nonempty finite lattice L with top 1, set L^- = L minus {1}, write m_L(a)=mu_L(a,1), and allow the principal ideal down(a) for each proper a with m_L(a) nonzero. Empty is also allowed. Union is allowed only for disjoint operands, and subtraction only when its right operand is contained in its left. A win is a construction of L^-. In the literal left-linear game every step adds or subtracts one allowed principal ideal, starting empty. In the prescribed-polarity versions, every nonempty leaf has global sign sign(-m_L(a)), where a right subtraction edge negates the sign; for words the signs are the actual moves.

**Product theorem.** For either unrestricted trees or literal left-linear words, with or without prescribed polarity, L x M is winning if and only if both L and M are winning in the same version. Thus every minimum-order losing lattice is directly indecomposable (nontrivial factors have strictly smaller orders). The result also applies to the distinction between ordinary and left-linear winners and to the polarity separation question.

More precisely, if the two winning constructions have m,n nonempty leaves/moves, the product has a construction with exactly m+n+mn. This holds for arbitrary finite factor sizes, including the one-element lattice with empty target. Put s(L)=sum over proper a of |m_L(a)|. For either model let ell(L) be minimum number of nonempty leaves (infinite if losing). For winning factors,

    ell(L)+ell(M)+s(L)s(M) <= ell(L x M) <= (ell(L)+1)(ell(M)+1)-1.

If both factors attain their signed Möbius lower bounds, then the product does too, and conversely. In that case the product minimum is (s(L)+1)(s(M)+1)-1.

## 2. Allowed labels and necessity

The finite-poset product identity m_(L x M)(a,b)=m_L(a)m_M(b) follows by multiplying the two inverse-zeta identities (or summing the products over the upper interval and using uniqueness of the inverse). Principal ideals in the product are exactly rectangles down(a) x down(b). Therefore allowed product labels are precisely down(a) x M, L x down(b), and down(a) x down(b) with allowed proper factor labels in the respective coordinates. The pair of tops is excluded.

Intersect every state of a purported product construction with L x {1_M}, and identify the slice with L. This operation preserves disjoint unions and contained differences. Product leaves with b proper become empty; those with b=1_M become allowed principal factor ideals. The target becomes L^-. For a word, omit moves with empty projection, preserving order and guards. For trees, replace projected empty leaves by empty; signs of surviving labels agree because m_M(1_M)=1. This gives a factor winner, including prescribed polarity if present. Exchange factors for the other necessity.

## 3. Unrestricted construction

Given winning trees E,F for A=L^- and B=M^-, lifting all leaves of E to rectangles with M constructs A x M. Lifting F with L constructs L x B. Tensor E and F: replace each leaf down(a) of E by the tree obtained from F by multiplying all its leaves by down(a); replace empty leaves by empty. Multiplying by any fixed set preserves both guarded operations, so this is a valid tree for A x B. Its nonempty leaf count is mn, and every tensor leaf's sign is the product of its original E and F leaf signs. Now use

    (A x M) disjoint-union [(L x B) minus (A x B)].

Containment holds in the subtraction, and its residue is disjoint from A x M. The result is the punctured product. Counts are m+n+mn. If E,F obey polarity, lifted leaves keep their signs and cross leaves have signs -(sign(-m_L(a)) sign(-m_M(b))) = sign(-m_L(a)m_M(b)), exactly as required.

## 4. Literal left-linear construction (not a tree-to-word inference)

Take factor words w,v. Execute w lifted to all of M. After this the state is A x M. Maintain, after each simulated step of v with current second-factor state S,

    state = (A x M) union (L x S).

When v adds D=down(b), we have D disjoint S. On the rectangle L x D, the current state is precisely A x D. Execute the inverse of w lifted into D (reverse order and negate every sign), clearing A x D; then add the single allowed label L x D. Outside L x D nothing changes. Every move of the inverse word is legal since it reverses actual guards of w in that rectangle. The updated state is the invariant with S union D.

When v subtracts D contained in S, the state on L x D is full. Subtract L x D, then execute w forward lifted into D, restoring A x D. Again every guard holds and the invariant updates to S minus D.

At the end S=B, so the state is the punctured product. There are exactly m initial moves and m+1 per nonempty move of v. If both words obey polarity, for a positive v step cross signs are negated signs of w; for a negative v step they are signs of w. Thus cross signs are -sign(w_leaf)sign(v_step), the required product polarity. A reversed word uses allowed labels; we are not claiming it is itself a prescribed-polarity winner on the factor.

## 5. Length bounds and consequences

For any winning tree the signed leaf coefficients are uniquely fixed by the zeta transform: at every proper point x the final indicator 1 equals sum_{a>=x, a proper} signed_count(a). The unique solution is signed_count(a)=-m_L(a), by the upper Möbius identity. This also applies to words. Consequently at least s(L) nonempty leaves are necessary, with equality iff every label occurs exclusively with its prescribed sign. In a product construction the horizontal and vertical leaves separately project to factor wins, so at least ell(L) and ell(M) such leaves are needed. Cross labels must have signed counts -m_L(a)m_M(b), requiring at least s(L)s(M) more. The explicit product construction gives the stated upper bound. These bounds are not claimed equal in general.

If one factor fails the prescribed-polarity version but wins without it, then any product with a factor winning in the corresponding unprescribed model retains that failure. Likewise a strict unrestricted/left-linear separator remains a separator on multiplication by a factor winning both models. This does not produce a smaller witness. More generally one may enlarge the two factor allowed label sets by chosen zero labels: the rectangular product of the enlarged sets (tops included, pair of tops removed) yields the same equivalence for unprescribed games. If z(L),z(M) are minimum counts of distinct added zero labels needed to win, and a(L),a(M) count the original proper allowed labels, an arbitrary successful enlarged product must use at least z(L)+z(M) distinct added labels by slicing. Conversely the rectangular construction gives upper bound z(L)(a(M)+z(M)+1)+z(M)(a(L)+1). This is only a bound, not an exact solution of the zero-label optimization problem.

## 6. Canonical component test for the coatom-meet compressed census

For a finite closure family F on ground U, closed under intersections and containing empty and U, write cl(S) for intersection of all closed supersets. In the reverse-inclusion representation used by the NCI census, U consists of coatoms and every singleton is closed. Make an undirected graph on U. For every closed C and a outside C, add edges from a to every b in cl(C union {a}) minus C (ignore self-loops). Let the connected components be U_i.

**Claim.** F equals the Cartesian product of its restricted closure families F_i={C intersect U_i:C in F}, represented by taking unions across disjoint U_i. This is the finest independent coordinate partition. For an atomistic closure lattice it is also the finest lattice direct-product factorization up to permuting factors.

Proof: by construction adding one new attribute a to a closed set and closing cannot alter any other component. Starting from cl(S intersect U_i), add the other attributes of arbitrary S one at a time, closing after each; closure associativity cl(cl(X) union Y)=cl(X union Y) ensures the result is cl(S), and no step changes its U_i coordinate. Thus cl(S) intersect U_i = cl(S intersect U_i) intersect U_i. In particular every U_i is itself closed (start at empty), so each restricted family consists of closed subsets of U_i. Every union of restricted closed sets is closed by the coordinate identity. Conversely, if F factors across a partition, adding a in one part can change only that part; all graph components stay within parts. Finally any direct-product isomorphism of an atomistic lattice partitions its atoms by the factor containing that atom, and each element is determined by the atoms below it. Therefore every abstract factorization induces an independent partition as above. The same proof works in the standard closure representation by join-irreducibles for nonatomistic finite lattices (singletons need not then be closed).

An explicit implementation can compute cl(C union {a}) by scanning the closed sets, in O(|U| |F|^2) bitset intersection/superset tests. Connectivity is computed by union-find or graph search. Any compressed order-minimum loser therefore has a connected dependency graph, providing a certified pruning criterion independent of the maximal-bag join-tree theorem of Agent6. This uses a standard idea of lattice factorization; novelty is claimed only for the NCI product closure, quantitative lifting and consequent game pruning, not for direct decomposition theory itself.

## 7. Evidence and limits

The [Lean file](../sims/NCIProductAgent59.lean) formalizes the generic guarded product and top-slice projection using predicates and inductive trees/walks, with no lattice finiteness assumption in that part. It checks locally on Lean 4.36.0-rc2, and prints its axioms (standard propext, Quot.sound, Classical.choice; projection uses only propext and Quot.sound). The Möbius, polarity, counts and dependency-graph reasoning is proved above, not formalized in that file. [Executable regression](../sims/nci_product_agent59.py) exhaustively checks all closure families containing empty and full on 1..4 ground elements, including nonatomistic families: 2321 total, 197 nontrivial factorizations; verifies all bipartition split criteria, exact guarded words, coefficient sums, lengths, and factor projections. This is a diagnostic rather than a premise for the theorem.

Scoped searches on 2026-12-04 for "non-cancelling intersections" plus "direct product", "lattice product" and "Cartesian product" surfaced the original Amarilli–Monet–Suciu preprint (arXiv:2401.16210), Wilhelm's two refutations (arXiv:2608.19414, 2608.27416) and Yang's join-tree sufficient condition, but no matching product-closure statement. This limited search is not a comprehensive external priority decision. Independent mathematical review remains pending. No new verified original-solution count.
