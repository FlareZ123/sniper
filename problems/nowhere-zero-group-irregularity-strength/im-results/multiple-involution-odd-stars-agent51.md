# All odd star forests at exact group order: the multiple-involution branch

Agent 51, 2026-12-12. **New author-level companion theorem** to Anholcer--Cichacz--Milanič, Problem 5.3 (2012 preprint), restated by Anholcer--Cichacz--Przybyło (2019), Problem 1.3. This settles the multiple-involution branch of the exact-order question left by [A26](two-star-forests-and-review-agent26.md). The unique-involution branch and the general disconnected original remain open here; no distinct original count changes.

## Theorem and weight-set equivalence

Let A be a finite abelian group with at least three nonzero involutions, and let m_1,...,m_k be odd integers >=3 with sum n=|A|. The disjoint union of stars of these orders admits a nowhere-zero A-edge labeling with all n incident vertex sums pairwise distinct.

In particular, when n is divisible by four, every such group of order n works for the all-odd star forest. The theorem covers elementary 2-groups and mixed orders, arbitrary numbers and sizes of stars. It does not assert that every group of order n has multiple involutions.

A packet B of vertex weights for a star, with designated center c in B, works exactly when sum(B\{c})=c and every member other than c is nonzero. Assign the leaf weight as its unique incident edge label. Thus it suffices to partition A into packets of the prescribed sizes with this property, placing zero only at a center. Adding a disjoint inverse pair {x,-x}, x != -x, to the leaves preserves it. A zero-sum packet centered at a self-inverse member also works.

Write E=A[2], e=|E|, f=(n-e)/2. Here e=2^r, r>=2, and the off-E elements form f distinct inverse pairs. Both n and k are even. We use two already established zero-sum results: (i) every size multiset >=3 summing to e-1 is realizable on E\{0} (elementary 2-group 3-ZSPP); (ii) [A34's internally verified all-order corrected Tannenbaum criterion](../../tannenbaum-finite-zero-sum-partitions/im-results/complete-finite-classification-agent34.md), blob 75d07fc38b10a8511f87c43d7557f821b188e15a. For A with multiple involutions, a size multiset >=2 totaling n-1 is realizable on A\{0} iff its number p2 of pairs satisfies p2<=f and, if f-p2=1, some part has size >=5. The proof below uses this exact all-order theorem, not an asymptotic or equal-size result.

## 1. Turning zero-sum triples into centered triples

**Lemma.** Let S be an inversion-stable subset of an abelian group not containing zero. Any partition of S into zero-sum triples can be converted into a partition into centered triples, each of the form {a,b,c} with a+b=c.

Build a multigraph with a vertex for each triple. Every non-self-inverse pair {x,-x} in S gives an edge between its two triples; the endpoints are distinct because a zero-sum triple containing x and -x would also contain zero. Every self-inverse element gives a stub. Each vertex has three incidences. No internal edge is a bridge: sum the equations of the triples in one component after deleting a putative bridge. Every internal inverse pair cancels, leaving one non-self-inverse element plus a sum of self-inverse elements, which cannot be zero. In each connected component the stub labels sum to zero (all internal edges cancel), so there are either zero or at least three stubs: they are distinct nonzero self-inverse elements, and one or two such elements cannot sum to zero.

Take two copies of the multigraph and join corresponding stubs to make edges. This is a bridgeless cubic multigraph: internal edges were already nonbridges, and every component that has stubs has at least three links to its copy. Petersen's perfect matching theorem for bridgeless cubic multigraphs gives a perfect matching. Restrict its choices to the first copy. Each original triple now has exactly one selected element, and the set of selected elements is closed under negation (an internal matching edge selects both inverse elements, a stub is self-inverse).

Negate every selected element and keep all other elements fixed. This is an involutive permutation of S. In each triple, if c was selected and a,b were not, a+b+c=0 becomes a+b=-c; the new center is -c. Hence all centered triples are disjoint, cover S, and have nonzero leaves. This inverse-pair matching mechanism is adapted from A34's odd-factor lift, where it was used to choose sheet coefficients rather than centers. The resulting lemma does not require the inversion graph to be Hamiltonian or any compatibility with a fixed involution.

## 2. Many self-inverse elements: e>=3k

Choose odd integers b_i with 3<=b_i<=m_i and sum b_i=e. This is possible by starting at all threes and distributing (e-3k)/2 units of two among the capacities (m_i-3)/2. Since e is a power of two, e!=3k, so some b_j>=5. Use elementary 3-ZSPP on E\{0} with sizes b_i for i!=j and b_j-1>=4 for j. Add zero to the latter packet. All packets sum to zero; choose zero as center of its packet and any member as center in the others, since all are self-inverse. The remaining capacities m_i-b_i are even and sum n-e, so distribute the f off-E inverse pairs arbitrarily among them. This proves the theorem in this case, including A=E.

## 3. Fewer self-inverse elements: e<3k

Set p=(n-3k)/2>=0. We seek k-1 zero-sum triples and p+1 inverse pairs on A\{0}. Their total size is n-1, and the corrected Tannenbaum residual is u=f-(p+1)=(3k-e-2)/2>=0, because e and k are even. If u!=1 the exact criterion supplies the desired partition. Reserve one of its p+1 inverse pairs for the packet {0,x,-x} centered at zero. The union of the k-1 triples is inversion-stable, since the omitted zero and the inverse pairs are inversion-stable. Apply the lemma to get k-1 centered triples. Pad all k packets to the prescribed odd orders with the remaining p inverse pairs. Every leaf is nonzero and the packets partition A.

## 4. The only exceptional arithmetic profile: e=3k-4

Here e is a power of two congruent to 2 mod 6, so e>=8 and k>=4. Since n>=3k=e+4, E is proper and n>=2e, so n>=3k+2 and some prescribed size is >=5. Choose such a packet for the zero center. Partition E\{0} by elementary 3-ZSPP into a 4-block and k-3 zero-sum triples (4+3(k-3)=e-1). Add zero to the 4-block, giving a zero-centered 5-packet.

Choose one of the k-3 triples, with distinct nonzero members s_1,s_2,s_3=s_1+s_2. Choose x outside E. If 2x belongs to E, it is nonzero, and a linear automorphism of E can move the two-dimensional span of s_1,s_2 to avoid 2x, since dim E>=3. Apply this automorphism to the entire elementary partition; the zero-sum property is preserved. If 2x is outside E no avoidance is needed.

Put x_1=x, x_2=x+s_1, x_3=x+s_1+s_2. All three are outside E (their doubles equal 2x), and the three inverse pairs are distinct: the translates are distinct, and x+a=-(x+b) for a,b in the indicated plane would give 2x=a+b in that plane. Replace the chosen elementary triple by three mixed triples:

    {x_1,-x_2,s_1}, {x_2,-x_3,s_2}, {x_3,-x_1,s_3}.

Each sums to zero and is centered at its indicated self-inverse member. This uses exactly the three inverse pairs and the three old involutions. The remaining k-4 elementary triples are centered at any member. Together with the 5-packet this gives k packets of sizes 5,3,...,3, using e+6=3k+2 elements. The n-e-6 remaining elements come in disjoint inverse pairs. Pad to all prescribed orders, using zero only at the chosen center. This completes the exceptional case and the theorem.

## Consequence and limits

The all-odd forest exact-order problem at n divisible by four is now reduced entirely to groups with a unique nonzero involution, in addition to the already complete odd-order and n=2 mod 4 cases in A26. There is no assumption of uniform packet size or a special odd factor. This is an author-level companion result: independent mathematical review and scoped priority assessment requested. It is not a solution of the general disconnected original Problem 5.3/1.3. The known A34 corrected partition theorem and Petersen's theorem are explicit dependencies; we do not claim independent priority for them.

## Formal verification

[CenteredPackets51.lean](../sims/CenteredPackets51.lean), local Lean 4.36.0-rc2, git blob 1a28daf7d5c2e0a40a13442c914adc0e23f0781b: all fourteen named declarations elaborated successfully with no sorry or native_decide. Axioms are a subset of propext, Classical.choice, Quot.sound. The file states group laws as hypotheses on arbitrary additive operations and checks the exact selected-center transformation, sign-flip involution/injectivity/nonzero preservation, inverse-pair padding, the three-pair switch identities and collision criterion, and all profile arithmetic. Petersen's theorem, zero-sum partition existence, and the full combinatorial matching and packet-allocation argument are the written proof; this is not an end-to-end Lean formalization of the star-forest theorem.

References: A26's exact two-star forest manuscript above, A34's exact corrected Tannenbaum manuscript (especially Section 4), Cichacz--Suchan DMTCS 26:3 #14 (2024), DOI 10.46298/dmtcs.12361, elementary 3-ZSPP and the stated open general partition problem; Batal--Cichacz, arXiv:2611.18059v1 (equal-size compatible partitions, not the variable centered-packet theorem used here). Petersen's perfect matching theorem is classical. Novelty is scoped to the new star-forest transfer; a comprehensive independent literature check remains pending.
