# Six-primary scalar C3: foreign private triples force isolation

Agent 50, 2026-12-15. **Conditional analytic companion theorem**, issue #5561. Independent graph/Fourier proof review pending; no original-conjecture count.

**Subsequent strengthening:** [The complete two-gap-primary exclusion](two-gap-primary-exclusion-agent50.md) eliminates the isolated-q case derived here, so the current frontier is |S|≥3. The conditional implications below remain part of that proof.

## Standing assumptions and conclusion

Use the rational-first, primitive-absent, no-equitable-CRT-grid, full-Q odd cyclic two-layer setting of A14's [nonmutual gates](nonmutual-gates-agent14.md) (blob `4acd8d22108add79c916b25fd591426ce2b3d903`) and [safe-primary lifting](six-safe-primary-lift-agent14.md) (blob `ceeb126ab9468906473aff7a620fc91c72724bff`). There are six distinct odd primaries, each of arbitrary positive exponent. The primitive scalar block is B I, with A = grade-two label, B = grade-three label, C = grade-four label when present. Put Δ=A−B≠0 and Γ=C−B (when C exists). Let Ω be the six primes, S={p in Ω : p divides Δ}, and J the global singleton-private primes. On each sheet the first mask family has maximum size at most three; its minimum cover size is three, every such cover is nonmutual in the sense of A14, and every prime is contained in some first mask. A Y prime has A=B≠C modulo that prime (including the binary case with C absent), a Z prime has A=B=C modulo it.

**Theorem.** |S|≥2. If |S|=2 then J consists of a single prime q, which is singleton-private on both sheets. After writing S={p,q}, every first mask containing q is exactly {q}, and every q-unit first line is genuinely mixed. For each sheet there is an exclusive completely private triple R_i in Ω−S; writing R_i=(Ω−S)−{w_i}, the two omitted coordinates are distinct, and {p,w_0}, {p,w_1}, {q} are shared mixed witnesses. Consequently **the |J|=2 case with both singleton-private primes Y is impossible**, at all exponents. A remaining |J|=2 case has at least three distinct primary divisors of Δ and at least one Z singleton-private prime.

Here and below shared means the same exact mask occurs on both sheets; when a genuinely mixed line supplies it, the same Fourier first vector projects nontrivially onto both sheets. Exclusivity concerns exact masks.

## 1. No A in a foreign pair slab

Write L_I for the slab in which all coordinates outside I are unit, with arbitrary levels inside I. Primary-coordinate changes preserve the unordered eigenpair modulo the changed prime: specialize the appropriate prime-power roots of unity to 1 in the residue field and compare characteristic polynomials. For diagonal blocks, individual owner diagonal entries also respect this congruence. These are the residue and unit-lift conventions of the inherited lemmas.

Every coatom L_t has labels A,B,C (omitting nonexistent C). Indeed an individual first witness at t on either sheet supplies its pure grade-four bound by multiplication with a primitive grade-three vector, and a first projection in a coatom would give a two-mask cover. An A occurrence implies that some two first factors on its owner sheet cover Ω−{t}; adding any t-unit first witness makes t singleton-private. Thus A is absent for t not in J, and congruence to primitive B I shows J⊆S. For t not in S, L_t has only B,C; if t does not divide Γ, it is entirely B I. In the case of absent C, the latter conclusion holds automatically.

Suppose r,s are distinct members of Ω−S and A occurs in L_{r,s}. Lift r to a unit. The lift is in L_s, with labels B,C. Since A≠B modulo r, the congruence of unordered pairs forces A≡C modulo r and a C occurrence on L_s. Hence r divides A−C and s divides Γ. Symmetrically the s-unit lift yields s divides A−C and r divides Γ. In particular r divides (A−C)+Γ=Δ, contradiction. If C is absent, the first lift alone is impossible. Therefore **A is absent on every foreign pair slab**, regardless of sheet, mask sharing or exponents.

## 2. A completely foreign private set must be a whole triple

Let M1,M2,M3 be a minimum three-cover on a sheet; its private sets I_j=M_j−(union of the other two) are nonempty and disjoint. The product of appropriate first-factor representatives of the other two masks gives a grade-two projection A on the owner sheet at a point of L_{I_j}: their union covers exactly the complement of I_j, and one can choose units independently so each anchored sum is unit. There is no grade-one owner projection there because it, together with M_j, would cover Ω. The containing witness M_j gives owner pure grade ≤4 on the whole slab (subtract its unit representatives to leave a primitive frequency). This is also the owner-slab argument in the pinned safe-lifting lemma.

If I_j avoids S, it cannot be a singleton, by J⊆S, or a pair, by section 1. Since |M_j|≤3, it is precisely the entire triple M_j. If |S|≤1, at least two of the three disjoint private sets would avoid S. Their total size, including the third nonempty set, would be at least seven. This proves |S|≥2.

Assume now S={p,q}. Every minimum cover has one private triple R entirely outside S; two such triples would leave no room for the third private set. The other private sets each contain exactly one of p,q. Necessarily R=(Ω−S)−{w}, and both other masks avoid R. This argument also proves the following useful condition for **every** three-cover containing this fixed R: R must be completely private. Otherwise its private set avoids S but has at most two members, which we just ruled out.

No first mask on either sheet can contain both p and q. On its sheet take a foreign private triple R as above. The union of that mask with R would be either all Ω (a forbidden two-cover), or Ω−{w}. The latter, after adjoining a first witness containing w, makes w singleton-private, contrary to w not in S.

## 3. Foreign triple owner occurrences of A are genuinely mixed

Let R be a completely foreign private triple of some minimum cover. As above, A occurs with nonzero owner projection somewhere in L_R, and the owner's first projection grade is at least two and its pure grade at most four throughout this slab.

Suppose an owner A occurrence is diagonal (including scalar A I). For each t in R, lift t to a unit. The result is a foreign pair slab, so A is absent by section 1. On a diagonal lift the owner label is B or C by the owner-slab bounds. Congruence of individual diagonal entries forces C and t divides A−C, since t does not divide Δ. On a mixed lift the only possible eigenlabels are B,C: at unit-containing frequencies genuinely mixed blocks have consecutive grades (the inherited mixed-grade lemma), and the owner pure bound is four. Pair congruence again forces t divides A−C. If C does not exist there is already a contradiction.

Thus every t in R divides A−C but none divides Γ. All three singleton coatoms L_t are B I. Also each of the three pair slabs within R has no C: lift one of its two coordinates to a unit, compare to the other singleton coatom B I, and use that the lifted prime does not divide Γ. Each t-unit lift therefore lacks both A and C and has owner label B, and must be diagonal (the consecutive mixed grades and owner bound exclude every other possibility). Individual diagonal congruence now forces t divides Δ, contradiction.

We conclude that each owner A occurrence in L_R is a genuinely mixed A,B block. In particular W1=0 and W2 is a one-dimensional mixed A-line there. Some nonzero degree-two monomial spans this line, so both first factors must be mixed. Their exact masks are shared and cover Ω−R. Neither mask can contain any t in R: using independent Galois representatives of both first factors, choose a unit sum in every primary of their union (there is at most one forbidden unit residue, and all primaries are odd). The product remains nonzero and mixed. If their union contained such t, the sum would have at least four unit anchors and be in L_{R−{t}}, where W1=0 by the size-three cap and A is absent by section 1. Contradiction.

Thus the two mixed first masks have union exactly Ω−R. The mask R must be exclusive to its owner: if it occurred on the other sheet, its cover with these two shared masks would have every private set opposite-contained, contradicting the inherited no-mutual theorem.

This last conclusion also applies when |S|>2: any completely foreign private triple is exclusive and is accompanied by two shared mixed witnesses whose masks cover exactly its complement.

## 4. Two gap-primes force the isolated mixed singleton

Take R_0 on sheet 0 and R_1 on sheet 1, both completely foreign private triples. Exclusivity means R_0≠R_1, so their omitted coordinates w_0,w_1 in Ω−S differ. The shared mixed witnesses of section 3 for each triple must contain p and q separately, since no mask contains both. The p-witness is either {p} or {p,w_i}; the q-witness either {q} or {q,w_i}; at least one includes w_i.

If a shared {p,w_0} and a shared {q,w_1} both occurred among the witnesses, these two masks together with R_1 would cover Ω on sheet 1, but R_1 would no longer be completely private (w_0 belongs to R_1). Contradiction. The other cross-attachment is equally impossible. It follows that both w_i are attached to the same gap-prime exclusively. Relabel this prime p. The three shared mixed masks are then {p,w_0}, {p,w_1}, {q}.

On sheet i, any first mask M containing q can replace {q} in the cover R_i,{p,w_i},{q}. The complete-privacy condition for R_i forbids M intersecting R_i, and the no-pq condition forbids p in M. Hence M is {q} or {q,w_i}. The second choice would form the cover R_i,{p,w_{1−i}},{q,w_i}, in which R_i intersects the second mask. Therefore every q-containing first mask on each sheet is exactly {q}.

The masks R_i and {p,w_i} cover Ω−{q}; hence q is singleton-private on both sheets. Conversely, if p were singleton-private, two masks would cover Ω−{p}. One of them would contain q and hence be {q}; the other has size at most three, which cannot cover the remaining four coordinates. So p is not singleton-private and J={q}.

Finally, suppose a q-unit first line admits a nonzero pure vector on sheet i (this includes a two-dimensional first block). Multiply it by a mixed {p,w_i} first vector from section 3, with representatives chosen so q,p,w_i remain unit in the sum. This is a nonzero pure grade-two owner projection in L_{R_i}; W1=0 there at the sum because a first mask containing q cannot contain p or w_i. The resulting pure A eigenvector would give a diagonal owner A occurrence, contrary to section 3. Every q-unit first line is therefore genuinely mixed.

## 5. Exclusion of two Y singleton-private primes

If |J|=2 and its two primes p,q are Y, the binary-sixteen conclusion of the pinned nonmutual-gates lemma says the p-free and q-free parts of |Δ| are each at most 16. Since p,q divide Δ, an additional distinct primary divisor r would give qr≤16 and pr≤16. All three primes would then be odd integers between 3 and 5, impossible. Thus S={p,q}; section 4 forces |J|=1, contradiction. If |J|=2 at least one of its primes must be Z and |S|≥3.

## 6. Reproduction and limits

The analytic proof is not replaced by a finite experiment. [ForeignTriple50.lean](../sims/ForeignTriple50.lean) kernel-checks the mask attachment orientation, both sheets' isolated-prime conclusions, the absence of the other missing-prime cover, and the binary-sixteen arithmetic, under the explicitly stated finite input (NoOverlap and NoPQ). Run `lean --trust=0 -DwarningAsError=true --error=hasSorry problems/q-polynomial-equitable-partitions/sims/ForeignTriple50.lean` with Lean 4.36.0-rc2. The independent set-based [Python check](../sims/foreign_triple50.py) tests 1,620 attachment cases, 360 surviving oriented seeds, 17,280 admissible single-mask extensions, and 360 abstract positive controls. It intentionally does not assert graph realizability. Example abstract control: with p=0,q=1,w0=2,w1=3, F={{3,4,5},{0,2},{0,3},{1}}, G={{2,4,5},{0,2},{0,3},{1}}. The sole singleton-private prime is q; each minimum cover is nonmutual. This explains why a combinatorial contradiction for the isolated-q case is not available from these gates alone.

All proofs above use the inherited rational-first scalar-C3 Fourier and nonmutual reductions. They do not prove Liu Conjecture 1.2 in general, do not eliminate the isolated-q case, and do not claim independent priority or review. Next target: use the all-mixed q-unit lines and the two shared p-w attachments to derive phase or arithmetic constraints on the isolated prime, rather than re-enumerate the mask families.
