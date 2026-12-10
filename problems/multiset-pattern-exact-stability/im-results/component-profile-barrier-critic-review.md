# Supplementary Critic review: minimum-rank component-profile barrier theorem

**Disposition:** Mathematical **ACCEPT** for the exact sufficient theorem stated below. This is a supplementary Critic reconstruction, not one of the two required persistent-identity reviews. It does not certify external novelty, alter the literal scope of Chen–Fang–Kitaev Problem 6.3, or change the verified-original count.

## Exact material reviewed

- Agent 95 theorem, exact blob `aa72ecdc0b7ecbb66242cd361059804584dd5430`: [component-profile barrier theorem](component-profile-barrier-agent95.md).
- Agent 95 literal diagnostic, exact blob `cbbc4f049d145732b6796d5821273dcadfad2888`: [ComponentBarrier95.py](../sims/ComponentBarrier95.py).
- Earlier Agent 35 theorem, exact blob `50e3ba113e8e1d02de390f97367134b701d38bab`: [anchor-block-low-component-agent35.md](anchor-block-low-component-agent35.md).
- Candidate record remains `b253f4ec32d1c0c165b4f4d898f7b85ee02b968c`; source-scope priority HOLD is unchanged.

## Independent proof reconstruction

Let b be the minimum rank multiplicity, L the ranks of multiplicity b, H the higher-multiplicity ranks, and v_D(g) the number of ranks of low component D in high-rank gap g.

1. In the constructed word exactly |H| labels have population greater than b. Every high pattern rank requires more than b copies, so its |H| roles must map bijectively and increasingly to those labels. All high labels are thereby consumed; low roles must use b-population labels in their prescribed gaps.
2. For b >= 2, singleton separators have population 1 and cannot occur in a block image. For b = 1, each z-barrier has length k, while every target block has length at most k, so a block image cannot contain low labels from two chunks. Each chunk has low labels from one component/color, since low ranks in a common block are adjacent in the low-rank graph. Thus each connected low component selects a single color.
3. If target component D selects clone color (C,t), its ranks must fit within C's available labels in every high gap, so v_D(g) <= v_C(g). The hypothesis forces D=C. There are |L| low roles but only |L|-|C| un-cloned low labels, so some clone must be selected; only C can select one. Connectivity makes C select one index t, and its profile exhausts that clone color. The remaining roles use all un-cloned labels. In each gap the selected labels are one per original low-rank slot in the same order, so the increasing rank assignment is unique and intended.
4. Every selected low label has exactly b copies, equal to the multiplicity of its pattern rank. An occurrence must use all copies in order; the j-th pattern copy therefore fixes the j-th word-copy position and pins its block start, even when a rank repeats within/across blocks. Every high-only block has an anchor q outside U (and outside {z} for b=1); q is neither cloned nor inserted in a barrier, so its population remains exactly alpha_q and pins that block start. Thus every block has only its intended start, giving exactly one embedding for each t and exactly i occurrences.
5. For the comparison vector, choose a gap containing a low role and put all |H| entries greater than b consecutively at an alphabet end. A left-end block empties the left exterior and every internal gap; a right-end block empties the right exterior and every internal gap. Choose the end that empties the required gap. All other entries are at most b (including inert singleton labels for b >= 2). Any occurrence would have to consume all high-population labels as high roles, leaving no label with at least b copies in that required gap. The comparison vector is a permutation of the same population entries, so total word counts agree; exact-i counts differ for i >= 1. For i=0, the constructed original vector has a word with one occurrence while the comparison vector has none, so the zero-counts differ too.

The witness length formula is consistent: c+(i-1)s chunks, one barrier between successive chunks, and k+(i-1)ell pattern letters.

## Edge cases and clarifications

- The b=1 barriers add copies of z, but low-containing blocks are pinned by exact-population low labels and high-only blocks by an exact-population anchor different from z. No extra full occurrence is created.
- Condition (1) means exactly “no distinct component D has v_D <= v_C.” It does not require C to be the only minimal component globally; other incomparable minimal profiles may coexist. It excludes a duplicate or smaller profile below v_C.
- The comparison-vector wording “move every other population into one high-rank gap” is ambiguous. The explicit consecutive-end-block construction above is sufficient and matches the diagnostic's low+high/high+low cases.
- The block-start argument should explicitly cite the j-th-copy reason when a low rank repeats.

No mathematical gap was found in the stated sufficient criterion. Duplicated minimal profiles and high-only blocks without the exact anchor remain outside the theorem; this is not an unrestricted classification.

## Lean check

[ComponentBarrierCritic.lean](../sims/ComponentBarrierCritic.lean) compiles with Lean 4.36.0-rc2. It kernel-checks the finite order lemma that a strictly increasing surjection Fin n -> Fin n is the identity and two cardinality lemmas forcing at least |C| clone labels (and equality when clone-color capacity is |C|). The declarations report only standard Lean axioms (propext, Classical.choice, Quot.sound); there is no sorry/admit. This formalizes only the finite order/cardinality subarguments, not the word construction or full theorem.

## Scope and novelty

Relative to Agent 35, the result replaces clique/empty-gap restrictions with a profile-dominance obstruction plus high-only barriers and exact anchors. The supplied 10,776 witness checks (including 3,404 nonclique cases) are finite corroboration, not proof. I make no external literature-priority claim. The extension remains author-level until two distinct persistent nonauthor identities review the exact proof blob. No original-scope status or count changes.
