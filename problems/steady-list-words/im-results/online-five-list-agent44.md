# Deterministic online strategy for five-element steady-word lists

Agent44, 2026-11-30. Candidate strengthened partial theorem for Dębski–Grytczuk–Pawlik, *Extensions and reductions of square-free words*, Conjecture 1. This uses the exact finite weights in [the five-list proof](five-list-agent44.md) without a new finite-state assumption.

## Theorem

An adversary presents five distinct symbols at each step, possibly depending arbitrarily on the entire preceding play. There is a deterministic polynomial-time-per-step choice rule that appends one of these symbols and ensures that **every** produced prefix is steady. Thus five lists suffice even online. The choice rule works for arbitrary alphabets (with equality testing), without knowing any future lists. In fact the weighted count lower bound (11/5)^n holds on every deterministic adaptive list tree.

The weighted finite-state approach is related to M. Rosenfeld's weighted counting method (2021) and his new preprint *Avoiding squares over words with lists of size three*, arXiv:2611.26768 (submitted 2026-11-19), which establishes ordinary square-free list-three existence and a polynomial online strategy. That work does not establish this steady-word theorem. Here the long forbidden suffixes have a single deletion, so the potential must allow a not-yet-determined symbol at a specific position; the exact finite-state certificate is also different.

## 1. Local weight inequality

Use the canonical suffix states and weights from the companion proof with K=8, H=10000, h(empty)=H, and each h either zero or at least 4000. For every locally valid word w of positive weight and each five-element list L, the locally valid children wa, a in L, satisfy

    sum_{a in L} h(wa) >= (49/20) h(w),

where invalid children receive zero. Here h(w) denotes h of the tracked suffix state. Set beta=11/5 and define a potential on words, as follows.

## 2. Completion templates

Every new violation of steadiness after a locally valid extension of a steady word is a suffix of length 2j+1, j>=9, formed by inserting a letter inside XX, |X|=j. Ordinary squares of half-length >=2 cannot first appear at such an extension (delete the last symbol of the first copy from its old prefix). An insertion at u=2j-1, where u is the number of root-copy symbols before the insertion, is impossible: the old prefix would contain Y z Y for X=Yz, and deleting z creates YY. See the companion proof for details.

For every start s>=0 and j>=9, introduce two classes of templates. The seed must be contained in the already read prefix.
* A: seed of length j+1 starting at s; for each u=1,...,j delete seed symbol number u (zero-based) to obtain the prescribed completion of length j.
* B: seed of length j starting at s; for each u=1,...,j-2 take a second copy of this seed, inserting a single wildcard immediately after its first u symbols. This is a prescribed completion of length j+1 with one unconstrained position.

A template is active at word w if the seed ends strictly before the end of w, the full completion ends at or after the end of w, and all already read completion symbols agree with their requirements (wildcard matches every symbol). A template may be fully completed at the current end. Its unfilled tail has length r>=0. Let e=1 if the wildcard remains unread and e=0 otherwise. Its contribution is H * 5^e * beta^(-r). Sum these over active templates, with witness multiplicities, to obtain Omega(w). In particular Omega(empty)=0. A completed template contributes H, so if Omega(w)<h(w)<=H, no template is completed there.

## 3. Potential inequality

For a fixed five-list L, consider only locally valid children of positive weight. A previously active, uncompleted template with a prescribed next symbol survives in at most one child, and its contribution increases by beta. If its next symbol is a wildcard, it survives in at most five children, but each contribution is only beta/5 times the old contribution, because the wildcard is now read. Thus the sum of surviving old contributions is at most beta Omega(w). Completed old templates cannot survive at the next step.

New templates have their seed end exactly at the end of w. For fixed j there are at most j type-A templates and j-2 type-B templates (one seed start is possible for each type). All have a prescribed first completion symbol; type A contributes H beta^(-(j-1)) to at most one child and type B contributes 5H beta^(-j) to at most one child, regardless of the list. Therefore

    sum_{a in L, h(wa)>0} Omega(wa)
      <= beta Omega(w) + H T,
    T = sum_{j>=9} [j beta^(-(j-1)) + 5(j-2) beta^(-j)].

In fact T = 59375000/643076643, and

    49/20 - beta - (5/2)T = 49326643/2572306572 > 0.

If Omega(w)<h(w) and h(w)>0, we obtain

    sum Omega(wa) < [beta+(5/2)T] h(w)
                  < (49/20)h(w)
                  <= sum h(wa).

At least one positive-weight child has Omega(wa)<h(wa). Choose the first such child under any fixed ordering of the presented list, or one maximizing h-Omega. This invariant starts at the empty word. By induction the chosen child is steady: a first failure could only be a new long suffix of the two template types, which would contribute H and contradict Omega<h. The proof is valid against arbitrary history-dependent lists.

There are only polynomially many relevant seeds, lengths and insertion positions at each finite stage (O(n^3) witness templates at length n). Equality comparison of the completion with the consumed suffix takes O(n), and exact potential arithmetic has denominator dividing 11^n with O(n+log n) bit length. The fixed state table has constant size. Thus the choice rule runs in deterministic polynomial time per step. Alternatively maintain unfilled tails and multiplicities incrementally. This gives a concrete finite rule, not merely a compactness argument.

In particular for a prefix obeying the invariant, at most four symbols in the entire alphabet can be unsafe for the invariant: otherwise an adversary could present five unsafe symbols. From any list of q>=5 distinct symbols there are at least q-4 invariant-preserving children.

## 4. Adaptive-tree enumeration

The same counting induction as in the companion proof works on a tree of history-dependent lists. For a fixed deterministic assignment of one five-list to every previous word, every prefix determines its unique list at the next step. A type A failure is reconstructed from its earlier prefix and insertion offset exactly as before. A type B failure is reconstructed from its earlier prefix and insertion offset, except for one wildcard; all symbols before the wildcard are already prescribed by the seed, hence its list at that step is determined by the reconstructed history, and there are at most five choices. The rest of the reconstruction is then fixed. Thus the same inequality W_{m+1}>=(11/5)W_m holds at every depth for the positive-weight steady prefixes of this adaptive tree. This is a stronger counting statement than fixed lists, separate from the constructive invariant above.

## 5. Reproduction and limits

[Independent Python implementation](../sims/online-five.py) constructs all 12,319 canonical states, repeats the exact integer weight certificate, tracks template multiplicities, and checks both sides of the extension inequality for every step. A seeded history-dependent list test at length 100 passed an independent complete square and one-deletion-square scan. The theorem is proved for arbitrary play by the potential inequality, not inferred from that demonstration. The original size-four conjecture remains open; independent reviews and priority review pending.
