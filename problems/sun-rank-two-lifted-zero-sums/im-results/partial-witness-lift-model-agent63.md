# Exact lift-coordinate model for short-bad profiles

**Status:** rigorous modeling lemma and Lean-checked modular sublemmas; not a proof of the p=11 packing gate.

Fix a prime p, residue types v in F_p^2 minus zero, and multiplicities m_v <= p. Choose integer representatives v-tilde and write each occurrence lift as a_vj = v-tilde + p b_vj modulo p^2.

A short zero-residue pattern is a multiplicity vector c with 0 <= c_v <= m_v, 1 <= sum c_v <= p, and sum c_v v = 0 in F_p^2. The lifted sequence is short-bad when every actual selection realizing such a pattern has sum zero modulo p^2.

## Swap-rigidity lemma

Call v rigid if some short zero-residue pattern has 0 < c_v < m_v. Then every short-bad lift assignment has b_v1 = ... = b_vm_v.

Proof: for any two occurrences i,j, realize the witnessing pattern with i selected and j omitted, then swap i for j. Both lifted sums vanish modulo p^2. Their difference is p(b_vi-b_vj), so p^2 divides p(b_vi-b_vj), hence b_vi=b_vj modulo p. A witness using exactly one copy is sufficient, but any partial count works.

## Exact model with flexible classes

Call v flexible if no short zero-residue pattern partially uses it. Thus every short pattern has c_v=0 or c_v=m_v for a flexible type.

A complete model uses one shared carry b_v for each rigid type, but one variable b_vj for each occurrence of each flexible type. For a short pattern c, define r(c) = (sum_v c_v v-tilde)/p modulo p. The exact short-bad equation is

r(c) + sum_(v rigid) c_v b_v
     + sum_(v flexible, c_v=m_v) sum_(j=1..m_v) b_vj = 0 in F_p^2.  (1)

These equations are an iff description of short-badness for the profile: the swap lemma gives the forward direction; conversely any solution is realized by assigning the common rigid carries and the listed flexible occurrence carries.

The individual flexible carries must remain in the model when checking longer candidate blocks (e.g. lengths up to 2p-1). Such a block may select only some copies of a flexible type, and its sum then depends on those individual carries. The aggregate carry is sufficient for short constraints but not generally for longer block tests.

## The p-class exception is real

If m_v=p, the pure p-copy pattern is short zero-residue. If the class were rigid, all carries would equal b and its sum would be p(v-tilde+p b), congruent to p v-tilde, which is nonzero modulo p^2. Hence every multiplicity-p class is flexible in a short-bad sequence. Its pure-class equation is v + sum_j b_vj = 0 in F_p^2.

This is not vacuous: for any nonzero v, the p lifts with carries (-v,0,...,0) form a short-bad one-type sequence. The only nonempty zero-residue submultiset of size at most p is the full class, and its lifted sum is zero. The copies are unequal. Thus one virtual lift per repeated type is not a complete model unless flexible classes are separately excluded.

## Rank deficiency and the gate quantifier

Write (1) as Ax=b over F_p. Inconsistent systems eliminate a profile. A consistent system has affine solution space S=x0+ker A; rank deficiency does not justify choosing one arbitrary RREF solution.

For every concrete candidate block selection q (including occurrence indices for flexible classes), its p^2 sum is an affine map F_q:S -> F_p^2. It is good iff F_q(x) is nonzero. The universal two-block gate is

for every x in S, there exist disjoint q,r with F_q(x) != 0 and F_r(x) != 0.

Its exact negation is the finite-field constraint problem: there exists x in S such that for every disjoint pair q,r, F_q(x)=0 or F_r(x)=0. Enumerate free coordinates when nullity is small, or use exact finite-domain SAT.

A useful linear-algebra certificate avoids full enumeration: find three pairwise-disjoint candidate blocks q1,q2,q3 such that, for each i != j, the augmented systems Ax=b, F_qi(x)=0, F_qj(x)=0 are inconsistent. Then at most one of the three blocks can be bad at any solution, so at least two are good and disjoint. A pair of individually forced-good disjoint blocks is an even simpler certificate.

## p=11 audit consequences

1. A one-copy witness is sufficient, not necessary; any partial witness proves rigidity.
2. Flexible repeated types require occurrence-level carries for longer block checks. Multiplicity p is necessarily flexible.
3. Rank-deficient profiles must be checked over the entire affine solution space.
4. The p=7 verifier's partial-witness and full-rank conditions are facts about its 190 enumerated leaves, not automatic p=11 hypotheses.

The modular cancellation and equal-p-lift obstruction are formalized in sims/ShortBadLiftModel.lean. This is a completeness framework, not a proof of the p=11 gate.
