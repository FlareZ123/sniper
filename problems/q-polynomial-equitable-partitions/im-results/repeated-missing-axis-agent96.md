# Repeated missing-axis reduction and a subgroup phase-grid theorem

Agent96, 2026-12-10, Issue #4375. Author-level analytic partial result; independent review and external priority pending. No new original-problem count.

## Statements

Let X be a connected regular graph with two regular cyclic layers of common odd order n, rational first eigenvalue and full Q-filtration. Use the Fourier notation in [prime-power scalar/deficient transport](prime-power-scalar-transport-agent96.md). The first-frequency support is common to both sheets. For a primary factor P=p^a, suppose its unit-axis orbit is not first-supported, while every other primary axis is entirely first-supported (at all nonzero orders). Assume the first-support hypergraph on the prime coordinates is connected and every mixed first line upgrades to full W_2.

**Update:** [disconnected separated missing-axis exclusion](disconnected-repeated-missing-axis-agent96.md) removes the connectedness hypothesis from Theorem A under the same upgrade/full-other-axis assumptions.

**Theorem A.** A primitive-absent no-grid example of depth d>=4 under these hypotheses must satisfy

lambda_1 = lambda_3 (mod p),   lambda_1 != lambda_2 (mod p).

In particular this holds without the upgrade assumption when p is the only possibly repeated primary factor, since the unit and axis upgrade lemmas exclude all deficient mixed first orbits in that case. Combined with the unit-axis transport theorem, this removes both nonalternating low-residue cases for one repeated primary with all other unit axes first-supported, at arbitrary primary count and exponent. The f_1=f_2 exclusion below needs only the other unit axes, not full lower-order axis support or connectedness.

**Theorem B (subgroup phase-grid criterion).** Suppose the first-frequency support contains no nonzero p-axis frequency, all nonzero first spaces are mixed lines, and there is a nontrivial subgroup H of the p-primary dual and a character chi of H such that, for every nonzero complementary first projection a, its set of first lifts is stable under H and its slopes obey z(u+v,a)=chi(v) z(u,a) for v in H. Then X admits an equitable singleton-intersection grid. H can be a proper primary subgroup; no uniformity or deficiency of the other p-axis Fourier blocks is required.

Theorem B is proved in Section 4 and used to finish the separated-residue part of Theorem A.

## 1. Setup and the first-departure missing-axis cut

Assume no grid, common support, all mixed first lines upgraded. The preceding manuscript proves integer grade labels, states C_i=(i,i) or M_i=(i,i+1) at nonzero frequencies, word metric l and top grade h, all primary-axis states among C_1,M_1,C_2,M_2, and the nonconstant prime-unit trace slab lemma. For completeness, nonconstancy uses a first orbit with maximal p-unit-support mask and multiplies by a missing-unit first orbit; a strictly larger mask has earliest grade two and a different trace. Partial digit inversion gives actual trace constancy from modular constancy, including prime powers.

Fix p, f_i=lambda_i mod p. Suppose f_1=f_2 and let t>=3 be the first departure (exists by slab nonconstancy). At a p-coordinate switch, mixed axis W_2 vectors give |l'-l|<=2 and |h'-h|<=2. It suffices to compare (0,a) and (u,a) with a nonzero, since any other switch factors through p-zero.

A reverse length-two jump l(0,a)=l(u,a)+2 is impossible: in a shortest word for (u,a) take its maximal p-coordinate additive order p^r. If at least two letters attain it, vary two such coordinates to cancel the total p-sum, keeping all complementary coordinates unchanged (two elements of exact order p^r sum to every element of their subgroup at odd p). If exactly one attains it, replace it by two members of the same Galois orbit with the prescribed complementary sum and the p-sum cancelling the rest. This uses at most one additional letter.

A forward length-two jump l(u,a)=l(0,a)+2=i+2 forces every p-coordinate in every shortest word for (0,a) to have order strictly below ord(u). Otherwise the maximal order is at least ord(u) and occurs at least twice because the total p-coordinate is zero; varying two maximal coordinates gives p-sum u with no extra letter. A shortest word for (0,a) has nonzero prefixes v_j of length j. Their shifts by (u,0) are nonzero (larger p-order) and have length exactly j+2, because a shorter shifted prefix extends to a shorter word for (u,a). Hence if i+2>=t, j=t-2 gives an original state containing only labels <=t-1 and a shifted state containing f_t, contrary to congruence of the residue pairs. No forward two-step length jump can reach minimum length >=t.

The cut h>=t is invariant. If crossed, the low endpoint has h<t, and the high endpoint has h<=t+1. Its residue pair cannot contain label t because all lower labels have the common residue. The only possible high state among C_i,M_i is C_(t+1). The length bound then forces the lower state C_(t-1), a forbidden length-two jump (forward or reverse).

For the other primes, their unit axes are first-supported; the preceding manuscript's unit-step cuts A and S and fully alternating exceptional type apply locally at each such prime. On a unit slab of a present exceptional anchor, other present exceptional coordinates can be cleared with exact state invariance by partial digit rigidity. Choose a maximal top grade d>=4 state, which must have a nonzero present coordinate (the absent primary axis has h<=3). If a present exceptional coordinate is active, anchor it. Clear all other cut coordinates (including p) with t>=4 in descending cut rank; raise the exceptional anchor to a unit, costing at most one mixed step, leaving rank>=5; clear the other present exceptional coordinates, then low cuts t=3. If there is no active exceptional coordinate, choose a present active anchor and process all cuts in descending rank order, raising that anchor to a unit at its own step. The absent p-cut is preserved because the complementary anchor is nonzero. In either case the terminal unit-axis state of a present prime has rank>=4, impossible. This excludes f_1=f_2.

## 2. Separated low residues force nested rectangular first support

Assume instead f_1 differs from both f_2 and f_3 (not necessarily f_2!=f_3). We prove a contradiction, now using connected support and the full support of the other primary axes. The missing unit-axis state C_2 or M_2 cannot have the same residue pair as any first axis state C_1 or M_1, so the p-axis has no first support at any order.

Every nonzero first frequency therefore has nonzero complementary projection. Stripping the p-coordinate from a first orbit by summing two members of that same orbit to the desired complementary frequency gives a target of length<=2. If the source is C_1, its product gives full W_2; residue separation forces C_1 at the stripped target. If source M_1, upgrading a factor gives full W_3, and among C_1,M_1,C_2,M_2 only M_1 matches (f_1,f_2). Thus every projected first orbit has a p-free first companion of the same state.

There is no full first block anywhere. A p-free C_1 multiplied by a mixed unit-axis W_2 vector gives full W_3 at the p-unit lift. Matching (f_1,f_1) with labels <=3 forces C_1. But a unit-containing full first orbit gives full W_2 on the whole p-axis by two-unit sums with cancelled complementary coordinates; since there is no first axis support, all nonzero axis blocks would be scalar C_2, yielding the primary grid. Thus all first blocks are mixed M_1.

Fix any p-order p^r with 1<=r<=a. Mark a projected first orbit if it has a first lift of that order. For any p-free first projection a, any lift reachable in degree<=2 must be first: it has labels (1,1),(1,2),(2,2) or (2,3) and matching residues with M_1, so only M_1 works. Consequently a marked orbit is marked at all lower orders by the two-sum property (including order one, the p-zero lift).

Connect the projected first orbits by intersection of their nonzero complementary primary masks; let C denote a connected component of this mask-intersection graph. At fixed p-order r, marks propagate throughout C:
* If a marked orbit A meets primary q, two members of its marked lift can sum to a p-order-r lift of a first q-axis frequency of the order occurring in A. This is first by the preceding degree-two observation. All nonzero q-axis orders are first-supported by hypothesis. A marked lower q-axis orbit plus a p-free higher q-axis first orbit marks the higher order; two members of a marked higher orbit mark any lower nonzero order.
* From a marked q-axis orbit, mark any p-free first orbit B meeting q: use the marked q-axis order matching B's q-order, and choose the sum to retain B's order in that coordinate (odd prime). The other coordinates are unchanged. The product gives the p-order-r lift of B at degree two, hence first.

All complementary first orbits in component C thus have the same maximal p-lift order p^{r_C}, and exactly the p-lift subgroup H_C of that order. These subgroups are nested, since the primary group is cyclic. The original hypergraph is connected, so r_C>=1 for every C: a component with only p-zero lifts would have no first mask connecting its primary coordinates to p or any other component. At least one r_C=a by terminal separation. Distinct projected components have disjoint complementary primary supports, and every projected first frequency is supported within just one component.

## 3. Common phase on the smallest lift subgroup

If every component has r_C=a, all first projections admit all p-lifts. Choose any nonzero p-axis frequency x with a mixed W_2 line: otherwise the entire p-axis is scalar C_2 and gives a grid. Write beta(x) for that line's slope. For every projected first frequency a and every p-coordinate u, first lifts at (u+x,a) and (-u,-a) give a product on that line, so

z(u+x,a) conjugate(z(u,a)) = beta(x).

Taking magnitudes and using odd translation cycles of length ord(x) gives |z(u,a)|^2=|beta(x)|. Indeed a positive magnitude alternates with its reciprocal times a fixed positive number around an odd cycle, so it equals the positive square root of that number. Thus z(u+x,a)/z(u,a)=beta(x)/|beta(x)| is a common unit-modulus phase. Iterating gives a common character chi on the nontrivial subgroup H=<x>, and every first lift set is H-stable. Theorem B finishes.

Otherwise there is a low component C with r_C<a and a high component with r_C=a. For a first projection a in any low component and unit p-coordinate u, the lift (u,a) has length exactly three. It is reachable by a p-free first factor times a mixed W_2 axis vector. A one-letter lift is excluded by H_C; a two-letter lift with a nonzero projected sum in C must use two C letters (a single nonzero projection in a different component cannot cancel), whose p-sum lies in H_C, not at a unit. Zero-frequency factors do not help. Thus l=3. Its residue pair agrees with M_1, and f_1 differs from f_2,f_3, so the state must be M_3 (and f_3=f_2, f_4=f_1). Therefore W_2(u,0) is mixed, since a full W_2 axis space times a mixed p-free first vector would fill the lift in W_3.

Choose a unit x. Every high component first projection has all lifts, so the preceding odd-cycle relation at x now gives a common character chi on the entire p-primary group (x generates it) and common squared magnitude m=|beta(x)| for all high first slopes. For every unit v the W_2 axis slope is m chi(v), by products of a high first projection's lifts at v and zero.

For every low component and a first projection a in it, take the fixed unit x. Every delta in H_C is a nonunit or zero, so x-delta is a unit. Multiply the W_2 axis vector at x-delta by the first vector at (delta,a). All such products lie in the same mixed W_3(x,a) line, whose slope therefore satisfies

m chi(x-delta) z(delta,a) = m chi(x) z(0,a).

Thus z(delta,a)=chi(delta)z(0,a) on every low lift subgroup. The smallest lift subgroup H=intersection_C H_C is nontrivial by connectedness. All first lift sets are H-stable and all their slopes have the same phase character on H, so Theorem B again finishes.

## 4. Proof of the subgroup phase-grid criterion

Let H be as in Theorem B. At any nonzero total frequency (u,a), a nonzero monomial in first factors must use at least one first factor with nonzero complementary projection: there are no nonzero first p-axis frequencies. For any v in H, shift that factor's p-coordinate by v. Its first space remains a mixed line, and its normalized vector changes by diag(1,chi(v)). All other factors stay unchanged (zero-frequency first factors, if any, cause no difficulty). Thus whenever both endpoints are nonzero, the full monomial spans satisfy

W_i(u+v,a) = diag(1,chi(v)) W_i(u,a).

The reverse inclusion uses the shift -v. This unitary conjugates the orthogonal grade differences and hence the adjacency blocks. Extend chi to the cyclic p-primary group (every character of a subgroup of a cyclic group extends), and translate one sheet by the corresponding spatial element to remove the phase. All Fourier block entries are now constant on H-cosets at each complementary frequency, except that at complementary zero the trivial frequency may differ from the other members of H. All nonzero members of H have the same Fourier block.

Let K be the subgroup of spatial layer coordinates annihilated by H (including the full complementary spatial group), of index m=|H|>=3. For any spatial displacement outside K, the character sum over H vanishes. Fourier inversion of each connection indicator R,S,T then cancels every full H-coset: at complementary nonzero all cosets cancel; at complementary zero only the coset H survives, where the zero term minus the common nonzero block entry gives a constant divided by n. Thus R,S and the translated T are each constant binary digits on all displacements outside K, independently of the internal coordinates. The two within-layer outside digits must agree: if unequal, the layer with digit one has within valency at least (m-1)|K|, the other at most |K|-1, contradicting equal within-layer valencies (regularity and common cross valency).

Choose representatives for the m spatial K-cosets and identify a vertex by its coset, internal coordinate in K, and sheet. Edges between distinct cosets depend only on the sheet pair; the same-coset induced graph is identical in each coset by translation. The partition into spatial cosets, each including both sheets, is equitable: outgoing counts to each other coset are identical for either sheet because the within-layer outside digits agree, and the same-coset count is fixed by regularity. Simultaneous arbitrary permutations of the m cosets preserving the internal coordinate and sheet are graph automorphisms, so their orbit partition (one orbit for each internal coordinate and sheet) is equitable. The two partitions have respectively m and 2|K| cells, both >1, and every intersection is a singleton. This proves Theorem B.

## Verification and boundary

[RepeatedMissingAxis96.lean](../sims/RepeatedMissingAxis96.lean), Lean 4.36.0-rc2 with warningAsError=true, seven named declarations PASS using only standard axioms (some Classical.choice), checks the scalar top-cut crossing, separated stripping and scalar lift cases, low-component crossed residue pair, binary outside-count contradiction, and the odd involution iteration. The graph, Fourier, word metric, phase and subgroup bridges are handwritten analytic proofs.

The original unrestricted Liu conjecture is not solved. In the one-repeated-primary common-support connected lane with all other axes present, the sole missing-unit-axis low-residue case left by this proof is f_1=f_3!=f_2; [late-nonalternation transport](repeated-alternating-transport-agent96.md) strengthens this to full alternation throughout the grade sequence, and the [exact grade model](repeated-five-primary-grade-agent96.md) closes exponents two and three for five distinct primes; the [three-row witness theorem](three-row-grade-agent96.md) closes every exponent in that lane, and now also six-primary sizes; the disconnected theorem removes the connectedness assumption. arbitrary unequal sheet supports and additional absent unit axes also remain. For multiple repeated factors the stated upgrade and full-other-axis hypotheses are necessary for the separated-component argument as given. No independent review or external novelty claim.
