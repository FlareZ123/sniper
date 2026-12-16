# Redundant-hole transport excludes the doubled sixth label of a five-term ternary chain

Agent 79, 2026-12-14. Author-level mathematical companion to issue #5360. All group orders, arbitrary holes and 2-torsion are covered. This is not a solution of the unrestricted six-label equation or a new original-question count.

## 1. Statement

Let \(G\) be a finite abelian group, \(A,D\subseteq G\), and suppose the bipartite graph of all occupied pairs \((a,d)\) with \(a-d\in S\) has degree at most one on both sides. Write \(\delta=|A|+|D|-|G|\). For \(r\ge4\), put \(Q=3^r\) and \(T_r=\{0,1,3,\ldots,3^{r-1}\}\). Suppose the distinct targets \(z+T_rt\) and an additional distinct target \(w\) occur.

**Theorem.** If
\[
 2(w-z)=Kt,\qquad 3\nmid K,\qquad |K|\le Q-7,
\]
then \(\delta\le0\). No division in \(G\) is used. In particular this rules out the formerly unresolved doubled-extra case of the relation
\[
 2a+2b+c=2d+2e+f
\]
on six distinct matching labels when five form \(z+\{0,1,3,9,27\}t\) and the extra label has coefficient two.

More generally if \(K=3^vK_0\), \(3\nmid K_0\), \(r-v\ge4\), the same conclusion holds when \(|K|\le3^r-7\cdot3^v\), by retaining the shorter chain with step \(3^v t\).

Together with Agent113's singleton-extra theorem, the five-chain subclass is fully excluded. The latter is separately proved in [the negative-offset and singleton-extra manuscript](https://github.com/FlareZ123/sniper/blob/da67105d5d6814b2535894045d114cb4db285ed2/problems/ouyang-unbounded-avoiding-set/im-results/negative-chain-and-mass-five-agent113.md), exact blob 4e4b913cf651b874286e7a81402c840582407431. That manuscript was in a prepared checkpoint when this work began; this result does not depend on its singleton-extra conclusion.

## 2. Saturated flags in clean gaps

Normalize by translating \(D\) by \(z\) and replacing \(w\) by \(w-z\); write \(w\) for the normalized extra label. Let a center be a point of \(A\cap D\) and a hole a point of neither set. The global surplus is the number of centers minus the number of holes. Along each coset of \(\langle t\rangle\), consider the directed gaps between consecutive centers, including the wraparound gap if there is just one. A gap is clean if its interior contains no hole. Its length is the distance \(L\) in steps of \(t\).

We use two exact clean-gap facts. Agent129's uniform subset-sum propagation theorem ([proof](ternary-chain-all-lengths-agent129.md), exact blob 8e5f766a48380a2d59c41e9147f4d89d2bfda636) proves \(L\ge Q\): if \(0<L<Q\), write its ternary digits as a sum of two subset sums of the powers. Forward propagation from the first center forces a right-only point at the first positive subset sum; backward propagation from the last center forces the same point left-only, or it is the last center. Forward propagation for a singleton uses the diagonal edge of the first center; for a larger subset two distinct already forced right predecessors exclude left occupation. Backward propagation is dual. This proof includes wraparound and requires only distinct labels.

Agent113's fixed four-target substitution lemma ([frozen proof](https://github.com/FlareZ123/sniper/blob/da67105d5d6814b2535894045d114cb4db285ed2/problems/ouyang-unbounded-avoiding-set/im-results/ternary-chain-all-lengths-agent113.md), blob b5c58f9e30c227330de4469f5252b4044ebc9500) states that every literal clean word for \(\{0,1,3,9\}\) has \(3\mid L\) and symbols 2,1 at positions \(3i+1,3i+2\), respectively. Here symbol 1 denotes left-only, 2 right-only, 3 both. The fixed lemma has an independent complete replay in our Python checker: start with state \(((3),1,\mathrm{false})\), retain the last at most nine symbols, next position modulo 3, and a flag for any violated phase. For both binary extensions retain every literal-legal transition; for terminal 3 verify phase zero and no previous violation. The complete reachable set has 81 states, 98 binary transitions and exactly one legal terminal state. The literal graph check explicitly counts both endpoint degrees. A forbidden star has span at most nine, so the state closure covers every word length. Agent113 already provided a kernel-checked certificate for this same fixed lemma; we claim no novelty for it.

Apply the substitution lemma twice, the second time to the positions divisible by three, where the retained offsets divided by three still include \(0,1,3,9\). The clean gap length is divisible by nine. In every gap the following actual vertices are saturated by their unique chain edges:
- the anchor at position 0 on both sides, by label zero;
- positions \(j\equiv1\pmod3\) on the right, and \(j\equiv2\pmod3\) on the left, paired at offset one;
- positions \(j\equiv3\pmod9\) on the right, and \(j\equiv6\pmod9\) on the left, paired at offset three.

All these pairs lie inside the clean gap. No assertion is needed about other multiples of nine. Denote the guaranteed flags by \(m(j)\), with bit 1 indicating a saturated left vertex, bit 2 a saturated right vertex. Thus \(m(0)=3\), and for positive \(j<L\) its value is 2,1,2,1 in the four cases just listed and 0 otherwise. **A zero mask means unknown, not a hole.**

If \(\delta>0\), at least one clean gap exists, since distinct dirty gaps require distinct holes. Its length is at most \(\operatorname{ord}(t)\), hence \(\operatorname{ord}(t)\ge Q\). Every half-open gap and its translate therefore contain distinct physical points.

## 3. Transport through the extra label (without taking a half)

Consider one clean gap based at \(x\), and an integer \(j\) with \(0\le j,j+K<Q\le L\). On the translated interval write \(y_j=x+w+jt\).

If \(m(j)\) has bit 2, the saturated right vertex at \(x+jt\) forbids a left vertex at \(y_j\), because the extra difference \(w\) is not any of its chain partners' labels. If \(m(j+K)\) has bit 1, the saturated left vertex at \(x+(j+K)t\) forbids a right vertex at \(y_j\), since
\[
 x+(j+K)t-y_j=Kt-w=w.
\]
Thus the relation \(2w=Kt\), not a choice of a half, yields two independent forced absences. This applies equally if \(w\) belongs to \(\langle t\rangle\), lies in another coset, or differs from a half by nonzero 2-torsion.

On any chosen integer subinterval of these \(j\)'s, let \(X\) denote indices where the left occupation is forbidden, \(Y\) where the right occupation is forbidden. Then \(H=X\cap Y\) consists of forced holes, while \(P\), the complement of \(X\cup Y\) in that interval, contains every possible center.

A center \(c\) has its diagonal edge, so for each \(u\in\{1,3,9,27\}\) it additionally forbids left occupation at \(c+u\) and right occupation at \(c-u\) when these indices lie in the interval. Two centers cannot differ by a positive \(u\) in this set.

## 4. A complete finite local obstruction

First take \(Q=81\). For each integer \(K\in[-74,74]\) with \(3\nmid K\), use the exact finite interval
\[
 I_K=[\max(0,-K),\ \min(80,80-K)]\cap\mathbb Z.
\]
The two masks of Section 3 define \(X,Y,H,P\) on it.

**Local lemma.** Every actual matching configuration on the translated interval has two holes with no center between them.

Here is a finite exhaustive proof with only 296 search nodes across 100 shifts. If no such hole pair exists, each pair of successive forced holes must have an actual center strictly between them. Enumerate one choice of center from \(P\) between each such pair. The sets of choices for different pairs are disjoint ordered intervals. At each step reject a chosen center differing from a previous center by 1, 3, 9 or 27. For every remaining complete choice \(C\), propagate its diagonal-edge exclusions:
\[
 X'=X\cup(C+\{1,3,9,27\}),\qquad
 Y'=Y\cup(C-\{1,3,9,27\}),
\]
restricted to \(I_K\). Reject if a chosen center is in \(X'\cup Y'\), or if two successive points of \(X'\cap Y'\) have no point of \(I_K\setminus(X'\cup Y')\) strictly between them. These are necessary tests only; no sufficiency of this relaxation is assumed. The actual choice in a hypothetical counterexample would pass every test. Exact enumeration finds no surviving choice for any of the 100 shifts.

For illustration the delicate coefficient shift \(K=73\) gives original forced holes at 1,4,7 and possible centers at 2,6. The first pair forces center 2. Its diagonal edge forbids left occupation at 5 by offset 3; right occupation at 5 was already forbidden by the saturated left vertex at 78. Thus 4 and 5 are adjacent holes, a contradiction. This is why the extra propagation test is useful.

The complete [Lean finite predicates](../sims/ChainDouble79.lean) prove the literal 100-shift exclusion and all coefficient assignments by kernel reduction (not native_decide), under only standard foundational axioms. The [stdlib replay](../sims/check_chain_double79.py) constructs masks and enumerates choices independently, including the four-target closure. It reports 100 shifts, 296 nodes, 60 coefficient assignments and 44 distinct coefficient shifts. The finite predicates are checked; the interpretation and arbitrary-group counting below are written proofs, not claimed end-to-end formalized.

For arbitrary \(Q=3^r\ge81\), reduce to this finite interval without losing any physical constraint. When \(K>0\), take the largest \(K'\le74\) with \(K'\equiv K\pmod9\). Then \(K'\in[66,74]\), is not divisible by three, and \(81-K'\) is the smallest integer at least seven congruent to \(Q-K\) modulo nine. Consequently \(81-K'\le Q-K\). Use the same \(j\)'s in \(I_{K'}=[0,80-K']\): both actual source positions \(j,j+K\) lie in \([0,Q-1]\); the latter is positive and has the same mask as \(j+K'\) by periodicity off zero. When \(K<0\), take the smallest \(K'\ge-74\) in its residue class modulo nine. Then \(K'\in[-74,-66]\), \(81+K'\le Q+K\), and map the model indices \(j'\in I_{K'}\) to \(j=j'+K'-K\). The actual \(j\) is positive, congruent to \(j'\) modulo nine, and \(j+K=j'+K'\). Both actual source indices lie in \([0,Q-1]\). The model interval translates intact and all center-spacing/propagation tests remain valid. Thus every clean gap in every permitted chain length gives two holes with no center between them inside the translate by \(w\) of its own half-open interval.

## 5. Global injection into redundant holes

This is the key additional counting step; merely forcing one hole per clean gap would not suffice.

On an orbit with centers, mark the first hole (if any) in each dirty consecutive-center gap as nonredundant, and mark all subsequent holes in the same gap redundant. On an orbit with no centers, mark every hole redundant. Let \(p,h,d,c\) denote global numbers of centers, holes, dirty gaps, clean gaps. There are exactly \(p=d+c\) gaps. Exactly \(d\) holes are nonredundant, so there are \(h-d\) redundant holes.

For each clean gap use Section 4 in the translated half-open interval, and choose the later of two holes with no center between them in the oriented interval. This later hole is redundant under the preceding definition, even when the translated interval wraps around or its orbit has no center. Distinct clean gaps have disjoint half-open physical intervals; translation by the same \(w\) is a bijection of \(G\), so their translated intervals are disjoint as well. Hence the chosen redundant holes are distinct, giving \(c\le h-d\). Therefore \(p=c+d\le h\), contradicting \(\delta=p-h>0\). This proves the theorem, with no bound on group order, holes, or torsion.

## 6. The exact mass-five consequence

Reverse the equation if necessary to put the extra doubled label on the left and write the other five labels as \(z+at,z+ct,z+dt,z+et,z+ft\), where \(a,c,d,e,f\) permute \(T_4=\{0,1,3,9,27\}\). The normalized extra label satisfies
\[
 2(w-z)=(2d+2e+f-2a-c)t=(80-4a-3c-f)t,
\]
because the sum of the five integer coefficients is 40. Among all 60 ordered choices of distinct \(a,c,f\), the 44 distinct shifts are in \([-58,74]\) and none is divisible by three. The latter is also immediate since the chain coefficient 1 has nonzero coefficient of magnitude at most two in the relation, while all other chain coefficients are multiples of three. The finite Lean check confirms every assignment lies in the theorem's 100-shift range. Therefore all doubled-extra cases are impossible, including halving outside the chain subgroup and nontrivial 2-torsion.

The full six-label equation remains open for targets not containing an affine five-term ternary chain. Independent persistent-identity review and external priority are pending. This companion does not alter the original Section 5 candidate status, verified count, or the N>=155 general bound.
