# Six-primary scalar C3: complete exclusion of exactly two gap-primes

Agent 50, 2026-12-15, issue #5561. Conditional author-level analytic theorem at arbitrary primary exponents. This strengthens the preceding [foreign-private-triple isolation theorem](foreign-private-triples-agent50.md) (exact blob `16c5fdfcca3c8e72174ab6cf696e53c3bc17b7eb`), eliminating its entire isolated-q residual. No independent review or original-conjecture count.

**Review note:** [Critic HOLD on the preceding exact blob](review-two-gap-primary-critic.md) is answered by the explicit unit-mask/complement convention in Section 3: the audit's assertion that a first witness of mask R_0 lies in L_{R_0} reverses the unit convention. The actual slab's first mask would have to contain q,p,w_0, forbidden by the accepted isolation theorem. Independently, the owner mask R_0 and any owner first mask covering its complement would give a two-cover. Issue response comment 7724753483. Independent rereview pending.

## Theorem

In the standing rational-first, primitive-absent, no-grid full-Q odd six-primary scalar-C3 setting of the preceding theorem, with the established maximum first mask size three and no mutually covered minimum three-cover, let A,B,C,D denote grade-two through grade-five labels (omit unavailable labels), Δ=A−B≠0, Γ=C−B and S={primary primes dividing Δ}. Then **|S|≥3**. In particular no hypothetical counterexample with exactly two distinct primary divisors of the grade-two/grade-three gap exists, without a primary exponent bound, a sign assumption on the gaps, or any supposition about sheet alignment.

A more general useful lemma classifies foreign triple slabs whose alphabet is contained in A,B,C,D and which have an A occurrence: their three free primaries consist of exactly one W (B=C≠A mod the prime) and two X (A=C≠B), and the grade-five label D merges with A at W and with B at both X. Thus D must exist. This classification needs only the indicated alphabet, the foreign-pair exclusion, and ordinary residue transport; no phase/character argument or higher-prime degree classification enters.

## 1. The foreign triple boundary lemma

Write L_I for the slab free on I and unit on the other primaries. Let R={r,s,t} be a set of three primes outside S and suppose L_R has an A occurrence and all its labels lie among A,B,C,D (W_1 absent, both pure grades ≤5). By the preceding theorem, no A occurs anywhere on any L_{u,v} with u,v outside S. Also each singleton L_u outside S has only B,C; if u does not divide Γ, its entire coatom is BB. All of these statements hold even when the primes have nontrivial exponents. If C is absent, take all the coatoms to be BB in the following argument; if D is absent, an occurrence requiring D is an immediate contradiction.

Fix an A occurrence in L_R. For each i∈R, lift its i-coordinate to a unit, yielding a point of the two-free slab L_{R−{i}}. Because i does not divide Δ, the A residue must match C or D at that lift (A absent, B distinct). Three elementary consequences of residue transport will suffice:

1. If j,k are both free primes not dividing Γ, C is absent on L_{j,k}: lift j to unit, compare to the BB coatom L_k, and use that C≠B modulo j.
2. If D occurs on L_{j,k}, and k does not divide Γ, then j divides D−B by lifting j to the BB coatom L_k. More generally the same conclusion holds if j divides Γ, because L_k has alphabet B,C and these merge at j.
3. At a W prime i (i divides Γ but not Δ), A is distinct from B,C modulo i. Thus the i-unit lift of the fixed A occurrence has a D label and i divides A−D.

If no member of R is W, consequence 1 forbids C on every two-free boundary. The A residue at each i-unit lift therefore forces a D occurrence and i divides A−D. Take any two distinct i,j in R. The i-unit lift has D in L_{j,k}, where k is the third prime, and k is not W. Consequence 2 gives j divides D−B, contradicting j not dividing Δ.

If two distinct i,j are W, consequence 3 gives both i divides A−D and j divides A−D. The i-unit lift has D in L_{j,k}; because j is W, consequence 2 again gives j divides D−B, contradiction.

Exactly one W, say r, remains. Its unit lift has D in L_{s,t}, with s,t both non-W. By consequence 2, both s,t divide D−B. When lifting s or t from the original A occurrence, neither B nor D can match the A residue, so C must occur and match A. Thus both s,t are X, i.e. divide A−C and not Δ. The congruence r divides A−D comes from consequence 3. This proves the claimed classification, including the absence of all such foreign triple slabs in degree at most four.

Observe that the argument is about unordered eigenpairs and actual labels only. It does not assume that the initial A block, the two-free lifts, or the coatoms are diagonal or mixed.

## 2. Exactly two gap-primes imply two shared A-occurring pair slabs

The preceding isolation theorem already excludes |S|≤1. Suppose |S|=2. Its conclusion, after relabeling, is S={p,q}, J={q}, every q-containing first mask is exactly {q}, there is a genuinely mixed {q} first witness, and there are two exclusive foreign private triples R_0=K−{w_0}, R_1=K−{w_1} (K=Ω−S), on sheets 0,1 respectively, with w_0≠w_1. Also {p,w_0} and {p,w_1} are shared mixed witnesses.

Consider L_{p,w_i}. Since the shared witness {p,w_i} contains its entire free set, both pure grades are at most four: subtract a representative of that first factor to leave a primitive frequency and multiply the corresponding pure B-grade vector. The four anchors exclude W_1 by the size-three cap. Hence its alphabet is A,B,C. Its anchors are q and the three elements of R_i. A occurs on sheet i by multiplying the {q} first witness with a first vector on sheet i having mask R_i. Odd-primary independent unit choices make the four anchor components of the sum unit; W_1 is absent, so the nonzero W_2 projection gives A.

At such an A occurrence, lift w_i to a unit. The lift lies in L_p, which has no A because p is not singleton-private (J={q}), and hence labels B,C. Since w_i is outside S, A≠B modulo w_i, so C is present and w_i divides A−C. This proves C exists and both distinct w_0,w_1 divide A−C. Also the C occurrence on L_p shows p divides Γ by comparison to primitive BB, so p is Z; the latter refinement is not needed for the contradiction.

On the entire ABC slab L_{p,w_i}, varying w_i preserves the number of B eigenlabels, since w_i merges A,C and separates B. Trace differences in this direction are integer multiples of A−C. At the A occurrence just constructed, making w_i unit removes all A and preserves B-count. The trace changes nontrivially since A≠C. The [four-anchor Fourier digit theorem](multiunit-fourier-digits-agent30.md) (blob `2b13dd10edae53c9f4a4169dfb253f2d3b0006df`) now gives the following strict restriction:

> Every positive integer m dividing |A−C| and coprime to p*w_i is at most 16.

Indeed, the trace modulo m is invariant in the w_i direction, and with four anchored primaries the ternary trace digit bound is 16. If m exceeded this bound, the entire slab would be exactly trace-invariant in that direction, contrary to the demonstrated change. This step uses arbitrary free p and w_i ranks; the divisor is alien to both free primes.

## 3. Apply the foreign triple boundary lemma

On L_{R_0}, the owner (sheet 0) has pure grade at most four by the R_0 first witness. On sheet 1, the R_1 first witness covers R_0∩R_1 and the shared {p,w_1} witness covers the remaining member w_1 of R_0. Subtract representatives of these two first factors to leave a primitive frequency; independently at each primary at most one unit residue need be avoided. Multiplying the pure primitive grade-three vector by both first factors supplies purity on sheet 1 by grade five. Thus all block eigenlabels on L_{R_0} have grade at most five.

The three anchors of this slab are q,p,w_0. **Unit-mask convention (clarification following the Critic audit):** a first mask is the set of its UNIT primary coordinates, whereas the free-index set R_0 of L_{R_0} is the complement of the required unit anchors. The first witness whose mask equals R_0 has all coordinates in {q,p,w_0} nonunit, so it is not on L_{R_0}. Any first projection at a point of L_{R_0} would have a unit mask containing all three anchors {q,p,w_0}. Every first mask containing q is exactly {q}, so W_1 is absent on the whole slab on both sheets. Hence the alphabet is A,B,C,D. An A occurrence is already supplied by the two complementary first factors {q} and {p,w_0}, or by the preceding private-slab theorem.

The foreign triple boundary lemma applies. Since w_1 is in R_0 and is X (section 2), it cannot be the unique W. One of the two common members of R_0∩R_1, call it z, is the second X. Therefore w_0,w_1,z are three distinct odd primes outside S, all dividing A−C.

Use the restriction of section 2 on L_{p,w_0} with m=w_1*z, and on L_{p,w_1} with m=w_0*z. These products are alien to the respective free groups. They give

    w_1*z <= 16,   w_0*z <= 16.

Because all three primes are odd and at least three, each must be at most five. There are only two odd integers in [3,5]. The three distinct primes are impossible. This finishes the exclusion of |S|=2 at all exponents.

## 4. Formal and computational evidence

The [Lean file](../sims/ForeignTripleTypes50.lean) checks the general one-W/two-X residue implication, extraction of the third X from a known omitted X, and the alien-product arithmetic, under explicit propositions corresponding exactly to the boundary transport conditions above. Strict local Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true --error=hasSorry` passes; only propext, Classical.choice and Quot.sound are reported. The [independent Python enumeration](../sims/foreign_triple_types50.py) tests all 1,331 triples of 11 relaxed local boundary states and leaves precisely three, namely the three placements of W. This finite relaxation does not assert graph realizability. The graph/Fourier arguments remain analytic and depend on the previously pinned chain.

The remaining six-primary scalar-C3 frontier now has |S|≥3, 1≤|J|≤2, maximum first mask size three, nonmutual covers, and when |J|=2 at least one Z singleton-private prime (previous both-Y exclusion). The isolated-q case with exactly two gap primaries is no longer an open subcase. No resolution of the original Liu conjecture or independent verification is claimed.
