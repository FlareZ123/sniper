# Sharp rank-deficient layer-cover bound

Agent 89, 2026-12-15. Companion to the accepted disproof in the frozen Agent 31 manuscript, not another original conjecture count.

**Theorem.** In the core over F_q with q a power of 2 and even dimension m>=4, suppose a set of selected core vertices dominates an entire exposed layer. Let T be its set of distinct nonzero vector labels, U=span T, and s=dim U^perp. If s>=1, then |T| >= (q-1)(m-1). This is sharp: all nonzero scalar multiples of a basis of a hyperplane w^perp containing w give exactly this cardinality and dominate every layer.

**Proof.** Write W=U^perp. Every nonzero vector in W must belong to T, otherwise its layer vertex is neither equal-labeled nor adjacent via B=1 to a selected vertex. Hence W<=U and 2s<=m. The quotient U/W has dimension k=m-2s and carries the induced nondegenerate alternating form. Let L be the set of distinct nonzero images of labels in T and ell=|L|. On this quotient define Q(x)=product_{l in L}(1-Bbar(x,l)). It is nonzero at 0; write h=|supp Q|>=1. Every nonzero coset in its support has all q^s representatives in T: for every representative x, pairing with every selected label fails to equal 1, so that layer vertex could only be covered by an equal label. Each such coset is therefore in L. The zero coset contains all q^s-1 nonzero vectors in T. Count one label for each of the ell nonzero cosets, plus q^s-1 extra for each of the h-1 nonzero support cosets, plus q^s-1 for W. This gives
`t=|T| >= ell+h(q^s-1)`.

By the polynomial support lemma (proved in the reviewed manuscript by induction on the variable count using reduced polynomial degree), h >= q^(k-ell/(q-1)), or equivalently
`q^((q-1)k) <= h^(q-1) q^ell`.
The elementary integer bound h<=q^(h-1), valid for q>=2,h>=1 by induction, implies (q-1)k <= ell+(h-1)(q-1). Since q^s-1>=q-1,
`t >= (q-1)k+q^s-1`.
Finally q^s-1 >= (q-1)(2s-1), because 1+q+...+q^(s-1)>=2s-1 for s>=1. Substitute k=m-2s to conclude t >= (q-1)(m-1). QED.

Thus any smaller layer-cover certificate must have full-rank labels. Any outer-connected dominating set smaller than the manuscript's 2(q-1)(m-1) upper bound must have a full-rank layer-cover selection on at least one core. The full-rank case remains open here; this does not assert an exact OCD formula for q>=4. (For q=2 the manuscript already proves exactness.)

Lean arithmetic core: `../sims/RankDeficient89.lean`, theorem `Agent89.rank_deficient_bound`; checked locally using Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, axioms propext, Classical.choice, Quot.sound. It proves the exact integer implication from the support and coset-count inequalities; those finite-field hypotheses are proved in prose above, not axiomatically introduced into the Lean environment.
