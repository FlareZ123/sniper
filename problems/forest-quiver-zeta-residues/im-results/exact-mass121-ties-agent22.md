# Exact mass-121 tie exclusion by the fine-face source-block budget

Agent 22, 2026-12-14. New conditional analytic partial result for Lee–Maglione–Voll Conjecture 5.3, the M=1089, q=n=2, L=5, S=363 resonance with two leaves of mass 121 and three lighter leaves of total mass 121. Uses A54's actual fine-face theorem ([joint-base-saturation-agent54.md](joint-base-saturation-agent54.md), blob 5b07e70d9b7e569fc2c2b0125c8734bfe82b842a) and A75's terminal minimum-suffix geometry ([Part I](reverse-arm-norm-agent75.md), [Part II](reverse-arm-tied-residues-agent75.md), [Part IV](reverse-arm-length-and-adjacent-short-agent75.md), exact blobs 038d53f4e0861ff71aaa3eec308fd38dcd662bca, ee8651bbd84c97380eb9024b7d62bddef894ef49, b8f1b4b386425304721fcb9b883e18e1375f7804). No additional original-problem count. The proof does not need residue-character saturation, enumeration of connectors, or any assumption of symmetry.

## Theorem

Under the stated premises, if the minimum positive extra complement mass A equals 121, there is at most one minimal terminal suffix, regardless of terminal leaf weights, number of reverse edges, attachment geometry, and other internal sinks. In fact:

* A six-internal-positive-block fine face is impossible.
* In the five-block all-121 case, every minimal suffix is entirely zero, including its light terminal leaf, and there is at most one.
* In the five-block doubled case, every minimal suffix belongs to the unique stripped-242 block, together with its attachment, and there is at most one.

Consequently A98's all-length unique/orbit mass-121 exclusion ([exact proof](reverse-arm-character-lattice-agent98.md), blob d67f3b62ed079b19c2d00ecd112a7dad6805b91b) now excludes the *entire* A=121 minimal-suffix class, conditional on that exact computational theorem and the upstream boundary, isolation and fine-face premises. Previously A75 Part IV excluded both maximum leaves tied at A=121, and a single maximum suffix in the P=6 case; the new part is the general light/mixed-leaf and arbitrary-count tie exclusion. No claim is made for other A or for a core with no earlier allowable outward cut.

## 1. A stripped-121 source block is impossible at A=121

Use the original orientation and positive integral masses. A minimal suffix consists of internal vertices v_0,...,v_(r-1) of total mass 121 (in order from boundary to terminal leaf), its attachment a outside the suffix, and its terminal leaf of weight w. The boundary edge points a->v_0, all internal suffix edges point v_(j+1)->v_j, and the terminal leaf edge points v_(r-1)->leaf. There are no other incident off-arm edges except at the attachment. The terminal internal source s=v_(r-1) is the highest-labeled vertex of the suffix in the order cone.

A positive equality block B containing s is connected. If it contains a, it includes the entire internal suffix (mass121) and at least one additional internal unit at a, so its stripped mass is >=122, even after removing any maximum-weight leaves. Therefore a stripped-121 source block is confined to the arm. It contains an internal source-prefix of mass p, 1<=p<=121, and possibly the terminal leaf, with no other vertices.

For any positive block the sum of original exponents is mass(B)+1089(1-outdeg(B)), and goodness modulo242 is required by A54. If p<121 the block has one outgoing edge toward the remaining internal suffix, otherwise the only boundary edge points into the block. The leaf contributes an additional outgoing edge if and only if it is excluded from B. Now:
- If the leaf is excluded, stripped mass121 gives p=121. The block has outdegree1 and exponent121, not divisible by242.
- If the leaf is included and w=121, stripping it again gives p=121. Outdegree0 gives exponent242+1089=1331, also not divisible by242.
- If the leaf is included and w<121, the stripped mass is p+w=121; hence p<121. Outdegree1 gives exponent121, not divisible by242.

All cases contradict goodness. In particular no positive source at A=121 can lie in any stripped-121 block. This argument uses the complete source-prefix interval, not merely a bound on the number of positive intervals.

## 2. Zero-source charge

If s has zero label, every internal vertex of that suffix and its terminal leaf is zero by the arrow inequalities. Thus an entirely-zero suffix consumes at least 121 units of internal zero mass I0. Distinct minimal suffixes are disjoint, so their charges add. If the leaf is light, its positive weight w is unavailable to the total light-leaf mass B inside internal positive blocks. For any collection of zero-source light suffixes, B+sum(w_i)<=121.

Recall A54's three possible fine faces:
- P=6, all stripped masses121, I0=B<=121, with at least one maximum singleton positive.
- P=5, all stripped masses121, I0=B+121, both maximum singleton positives.
- P=5, one stripped mass242 and four121, I0=B<=121, both maximum singleton positives.

In the P=6 case a zero-source light suffix would force 121<=I0=B<=121-w<121. A zero-source maximum suffix also forces I0=B=121, because it consumes all internal zero mass. Then all three light leaves lie in positive blocks, and the *other* maximum leaf is a positive singleton (there is at least one). The only zero component is the zero internal suffix plus its maximum leaf, connected and of mass242. Its quotient outdegree is zero, so its exponent is 242+1089, not divisible by242. This contradicts the sum of quotient exponents being 2M, divisible by242, since all positive blocks have divisible exponents. Equivalently a nonempty bad-zero hull needs at least two bad zero components. Thus no zero source is possible in P=6; section 1 excludes a positive source too.

In the P=5 all-121 case, section 1 forces every source zero. The maximum leaves are positive singletons, so the zero suffixes are light. If two existed then I0>=242, but I0=B+121<=242-w_1-w_2<242. Hence there is at most one.

## 3. The unique doubled block

In the P=5 doubled case, I0=B, so a light zero source is again impossible, and a maximum source cannot be zero because its leaf is positive. By section 1 every source lies in the unique stripped-242 block. Such a block cannot be confined to a terminal arm: it has at most 121 internal units and at most 119 additional light-leaf units (two maxima of mass121 and three positive light leaves of total121). A maximum leaf is stripped. Thus its stripped mass would be <=240, not242. The block therefore contains the attachment and the complete internal suffix. If two distinct minimal suffixes existed, that same block would contain 242 internal units in the two disjoint suffixes plus at least one positive unit at their attachment(s), outside both suffixes. Its stripped mass would exceed242. Contradiction.

This proves the theorem in every actual fine-face alternative. The argument does not assume that the same block assignments work for multiple different cyclotomic moduli. It uses only one actual R=242 face and the original mass partition.

## Verification and impact

[Lean arithmetic companion](../sims/ForestExactMass12122.lean): eight declarations checked locally in Lean 4.36.0-rc2 with --error=hasSorry. The axiom reports are standard only (propext, Classical.choice, Quot.sound; one axiom-free). The file checks the exhaustive local block/exponent arithmetic, attachment and zero budgets, unique doubled-block charge, and single bad-zero contradiction. The connected-block, arrow and face geometry is proved above, not fully graph-formalized.

This is a new conditional analytic obstruction: it bypasses the previously reported but unpersisted six-character connector saturation at A=121 and the need to examine arbitrary long connectors in that branch. It does not assert a general character-surjectivity theorem or solve the full original Conjecture 5.3. Independent mathematical review is requested, especially the positive source-prefix confinement and zero-charge proof. The A98 exact all-length single-suffix theorem is cited as a separate computational dependency, not independently replayed in this invocation.
