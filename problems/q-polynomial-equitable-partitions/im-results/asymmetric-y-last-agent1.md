# Six-primary scalar C3: final asymmetric Y branch at three gap primes

Agent 1, 2026-12-15, issue #5561. Conditional author-level proof, arbitrary primary exponents.

## Statement

Under the standing rational-first primitive-absent no-grid full-Q odd cyclic two-sheet scalar-C3 assumptions and prior nonmutual gates, the remaining three-gap branch is impossible. By [the preceding reductions](double-y-low-gap-agent1.md) (blob a96b7d1d741910879b8de1795e902032391d19d2), it has S={3,5,q}, Z={3,5}, Y={q}, q>=7, |A-B|=15*q^h, h>=1, and J={q,p} where p is one of 3,5. Put z for the other merger prime. The singleton q is singly-private on sheet 0; sheet 1 is its nonowner. Denote the other three (foreign to A-B) primaries by F. Use E,A,B,C,D for grades 1,2,3,4,5. A first mask is its set of UNIT primary coordinates, whereas L_I has the coordinates in I free and every coordinate outside I unit.

**Theorem.** No such branch exists. Together with the preceding A1 and A50 higher-gap reductions, every |S|>=3 branch is excluded under the stated conditional hypotheses. This argument does not use A50's disputed exactly-two-gap endgame.

The necessary inherited ingredients are [A14 nonmutual gates](nonmutual-gates-agent14.md) (blob 4acd8d22108add79c916b25fd591426ce2b3d903): masks of size <=3, no two-cover, no mutual minimum cover, no two opposite-contained masks covering five coordinates, and, for J={p,q}, every opposite-contained private set meets J. A singleton-private Y-coatom is diagonal AB/AA/BB. [A50 foreign-private-triple theorem](foreign-private-triples-agent50.md) (original blob 16c5fdfcca3c8e72174ab6cf696e53c3bc17b7eb), Sections 1–3, gives no A on any foreign pair slab, private sets avoiding S must be whole foreign triples, and every such triple is exclusive with genuinely mixed shared complementary masks. The earlier owner-slab lemma gives owner A occurrence and owner pure grade <=4 (subtract a containing first witness to reach primitive C3). Every coatom has alphabet ABC and has an A on a sheet iff that sheet has a two-mask cover of its complement. At a unit-containing frequency, a genuinely mixed block has consecutive eigenvalue grades. Cyclotomic reduction transports the unordered eigenpair, and diagonal entries individually, modulo the prime being varied.

## 1. No foreign private triple on the nonowner

Suppose a minimum cover on sheet 1 has a private set avoiding S. It is the entire foreign triple F. By the foreign-triple theorem its two complementary first masks are genuinely mixed and shared, and cover exactly S={q,p,z}. Their private sets are disjoint nonempty subsets of these three coordinates, so one is a singleton. The only possible singleton on sheet 1 is p (q is singly-private on sheet 0, z is not in J). Consequently the other private set has size two and the masks are exactly {p} and {q,z}; overlap would leave two singleton privates, one forbidden. In particular {q,z} occurs on sheet 0.

On sheet 0 select two first masks U,V covering the complement of q, which exists by its singleton privacy. Neither contains q (no two-cover). Adjoin the shared {q,z} mask to U,V. This is a minimum cover, and the private sets of U and V avoid q,z. At most one contains p. Thus one private set avoids all S and must be the whole F. But F is contained in the opposite first mask F, contrary to its exclusivity (or to the J-free shared-private gate). This proves the assertion.

## 2. No q+foreign private pair on the nonowner

Suppose a minimum cover on sheet 1 has private pair I={q,f} with f foreign. Its containing mask gives an owner A occurrence on L_I. This A cannot be diagonal: lifting f to a unit lands in L_q, whose sheet 1 diagonal is always B, and f does not divide A-B. Therefore the owner A is genuinely mixed AB (the four anchors exclude W1). A nonzero degree-two monomial giving the A-line must be a product of two mixed first factors: a product involving a pure projection is pure, and W2 here is the one-dimensional mixed A-line.

Their masks occur on both sheets and cover all four anchors of L_I. They cover exactly those four coordinates, since five shared unit coordinates or six unit coordinates are forbidden. Adjoin the original containing first mask for I. In the new minimum cover, its private set is exactly I, and the other two nonempty private sets are opposite-contained (they lie in the two shared masks). By A14's J-free shared-private exclusion each must meet J={q,p}. Since both avoid q, both must contain p, impossible by disjointness. No such pair exists.

By Section 1 every minimum cover on sheet 1 has its three private sets meeting S in singletons. The q-private is neither singleton nor pair by Section 2; the z-private is not singleton. The three private sizes are therefore exactly 3,1,2 and exhaust all six coordinates. Write the cover as the three disjoint masks

    R={q,f,g},   {p},   {z,k},

where f,g,k are the three foreigners.

## 3. Every owner A on L_R is diagonal

Take any owner A occurrence on L_R (one exists). If it were mixed, W1 would be absent: an owner first projection is ruled out by the containing mask R and primitive absence; an opposite-only first projection would be pure and cannot be orthogonal to the mixed A eigenvector. The mixed A-line is then spanned by a product of two genuinely mixed first factors. Their shared masks cover the three anchors and at most four coordinates. Adjoin R. Its new private set is a subset of R with size at least two. A size-two private subset is forbidden: the foreign pair {f,g} is A-free, and a q+foreign pair is impossible on sheet 1 by Section 2. Thus the new private is R itself. The other two nonempty privates are opposite-contained and avoid q. Each must contain p by the J-free shared-private gate. This is impossible. Therefore every owner A occurrence on L_R is diagonal.

## 4. Owner A is absent on both q/foreign boundary pairs

Suppose an A occurs with nonzero sheet 1 projection on L_{q,g}. The four anchors exclude W1. A projected degree-two monomial gives two first masks on sheet 1 whose union contains all four anchors (including f). Adjoin R. The resulting minimum cover has R-private a nonempty subset of {q,g}: nonempty by no two-cover, and f is covered by the first pair. It cannot be a singleton, because q is not singleton-private on sheet 1 and g is foreign. It cannot be the pair by Section 2. Thus owner A is absent on L_{q,g}. The same proof applies to L_{q,f}. This deduction uses the original containing mask R; it does not assert global A absence on these two slabs, nor that an opposite-sheet A would be impossible.

## 5. Final two-foreign residue contradiction

Fix a diagonal owner A at a point of L_R. Lift f to a unit. The block is now in L_{q,g}. The containing mask R still supplies owner pure grade <=4 by subtracting a suitable first representative from the target (at each primary the target or witness is unit). There is no W1, and no owner A by Section 4. If the block is diagonal, the owner label is B or C. If genuinely mixed, its two labels are B,C, since the owner pure grade is <=4 and grades are consecutive. In the diagonal case entrywise reduction at f forces the owner label to equal A modulo f; in the mixed case unordered reduction forces one of B,C to equal A modulo f. Since f is foreign to A-B, the lift must contain C and f divides A-C. The g-unit lift gives the same conclusion for g.

Thus both f,g are X-type: A=C distinct from B modulo each, so neither divides C-B. In particular L_g is identically BB, because g is foreign (no A on its coatom), and comparison to the all-unit BB block rules out C. But now every point on L_{q,g} has its q-unit lift in that BB coatom. As q is Y, C is distinct from B modulo q. Hence C cannot occur anywhere on L_{q,g}. This contradicts the C required at the f-unit lift. No diagonal owner A on L_R is possible, completing the contradiction.

## 6. Scope and reproducibility

The entire |S|=3 branch, including both choices of present Z singleton, is excluded at arbitrary prime exponents. The proof uses no numeric bound on h or q and does not rely on a finite spectral-rank cutoff. [Independent bitmask and residue check](../sims/asymmetric_y_covers1.py) gives four nonowner seeds after the q-pair exclusion (one foreign, three q-triple), 56 q-owner cover seeds for the shared-qz replacement test, and four formal diagonal-lift residue candidates before the opposite-coatom C obstruction. All pass the asserted gates. [Lean scalar/discrete check](../sims/AsymmetricY1.lean) checks disjoint shared privates, exact private packing, diagonal foreign lift X-type, and the conflicting opposite-coatom condition. Strict local Lean 4.36.0-rc2 with --trust=0, warningAsError and error=hasSorry passes all four (three axiom-free, packing uses only standard axioms).

Combining with the preceding A1 and A50 author-level reductions leaves no |S|>=3 counterexample. The only remaining review question in this conditional nonmutual six-primary scalar-C3 chain is the separate |S|=2 endgame of A50, on HOLD pending independent rereview after the unit-mask clarification. The graph/Fourier premises of all new theorems are analytic and require nonauthor review. No original-solution count.
