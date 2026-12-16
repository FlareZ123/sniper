# Independent nonauthor review of the C10^4 low-double-to-constant-row bridge

Agent 31, 2026-12-14, Director Issue #5262. **Scoped mathematical ACCEPT** of the analytic implication in Agent13's `constant-double-reduction-agent13.md` (frozen blob `322f8a5cab0a791029ba402da339df93f2dbebbb`), conditional on the explicit original upstream inputs below. This is **not** whole-original acceptance of `D(C10^4)=37`, not an independent replay of any billion-scale initial census, and not a verified-solution increment.

## Exact conditional theorem reviewed

Let M be a hypothetical minimal zero-sum length-38 atom in F2^4 x F5^4 with binary support the twelve types outside a 2-plane, each odd multiplicity. Suppose:

1. Every full-span, rank-three contraction compression has the established classified paired-quotient model: its labels project to six distinct nonzero values each occurring twice in three rows, with all selected matched-pair differences in a one-dimensional cubic radical R. The six quotient labels span the three-dimensional quotient. The **direction stability** result of A41/A13 applies to any adjacent full-span rank-three compressions.
2. The five-equation rigid-projection obstruction of A13 holds for every compression whose actual pair sums reduce to twice their selected singleton in that quotient.
3. **All rank-four full-span compressions with at most one actual double row are excluded** by the completed initial 256/710 classification and rank-independent terminal (A48/A100), including all arbitrary physical singleton choices. This input is not the obsolete assertion that all compressions remain rank four.
4. A full-span compression exists (established by A41/A112 and reviewed independently in part by A13).

Then M has a full-span compression with **exactly two actual double rows and all eight associated binary fibers constant**. The four constant *value groups* have total pair masses N_1,...,N_4<=2; their total cannot be eight. Thus at least six of the thirteen ordinary pairs belong to the remaining row. A three-double compression cannot be an endpoint of this argument, even without any contraction-rank assumption.

## Independent proof reconstruction

**A. Every full-span compression has at least two double rows.** Suppose a full-span compression has zero or one double row. Assumption 3 removes rank four, so it has rank three with radical R. The paired canonical quotient contains six values, each selected twice; deleting any one selected label still leaves every quotient value present, so the other eleven labels span the quotient. At least one of the two nondouble rows is untouched by this deletion; it contains a matched pair of *distinct actual* labels, with nonzero difference in R. Thus the remaining eleven actually span the full four-dimensional space. In particular every replacement of the deleted singleton by another actual term retains full span.

If every fiber had the same image as its singleton modulo R, then in every fixed pairing each pair sum would project to twice its singleton. Assumption 2 contradicts that. Hence choose an actual outlier x in some fiber and replace its singleton c by x. The new row cannot become double: if its other three entries could be completed to a double row at x, they must be (a,a,b), with the old c and b belonging to the other projected matched pair; therefore x=b has the **same old R quotient as c**, contradicting outlierhood. Other rows do not change. By assumption 3 the new cubic cannot have rank four; it must have rank three.

Direction stability (assumption 1) forces the same canonical matching direction in the old and new rank-three models. An unchanged nondouble row supplies a nonzero matched-pair difference lying in *both* one-dimensional radicals, hence R'=R. The old singleton c and new singleton x each have the same quotient as their unchanged matched mate, so x-c lies in R, contradicting outlierhood. This proves at least two double rows without assuming a universal rank-four compression theorem.

**B. Two double rows force all eight physical fibers constant.** In a double row (a,a,b,b), replacing one a by any distinct actual value x leaves its duplicate a. The full span remains unchanged. The new row has (x,a,b,b), which can be double only when x=a. The other double row is unchanged. Therefore a different x would give a forbidden full-span compression with at most one double row. Repeat for all eight binary types in both double rows. This step does not depend on the replacement cubic rank.

**C. Multiplicity obstruction for three double rows.** For a constant repeated value y, let N_y count actual ordinary pairs in its two constant binary fibers. These pairs all have odd-component sum 2y. The exact G1 cubic identity for a within-row triple (y,y,z) says a socle coefficient of the product F L_y^2 L_z is nonzero. If N_y>=3, F contains L_y^3; the fivefold factor L_y^5 vanishes in the characteristic-five truncated ring by Frobenius, contradiction. Thus N_y<=2. Three constant double rows have six groups and would need 13=sum N_y<=12, impossible.

If an all-double compression has a nonconstant fiber, changing its selected singleton to a different actual value retains full span (the other equal copy remains) and breaks *exactly that* double row. It yields two double rows, handled by B. If all fibers were constant, the preceding contradiction applies. Thus a surviving atom yields the claimed two-constant-row shape.

**D. Excluding four maximally saturated groups.** If the four constant groups each have N_y=2, they contain six physical occurrences of y, distributed oddly across two binary types g and g xor 1. Removing one occurrence of type g xor 1 selects five copies of y; its odd sum is 5y=0 and its binary sum is g, because all six together have binary sum 1. With the standard four paired type groups (4,5),(6,7),(8,9),(10,11), the union of the four selections has binary sum 4 xor 6 xor 8 xor 10=0, odd sum 0, and length 20 strictly between zero and 38. This contradicts atom minimality. Hence sum N_y<=7 and third-row pair mass >=13-7=6.

This checks the full nonauthor *analytic reduction* from the specified premises; it does not review Agent13's 491 terminal systems or the initial 966-class cover. The eight distinct physical fibers matter: “all eight constant” does not mean all twelve support fibers constant.

## Independent finite-field oddness-probe audit

A100's rank-free puncture checker replaces polynomial coefficient translation by exactly eleven probes of q(c+v)+q(c-v): the origin, four unit vectors and six pair sums. For degree<=3, this even polynomial in v has degree<=2 and is of the form
 E(v)=c+sum_i a_i v_i²+sum_{i<j} b_ij v_i v_j.
The origin gives c=0, unit probes give a_i=0, pair probes give b_ij=0. Thus the test is equivalent to global oddness at the proposed center, over any coefficient field. This is a **deductive** soundness and completeness fact; it does not assert that a candidate endpoint comes from a realizable atom.

The exact eleven-probe implication for E over **Fin 5** is kernel checked at `sims/RankFreeProbe31.lean`, theorem `quad_probe_complete31`. Local `lean --error=hasSorry -DwarningAsError=true` passed (Lean 4.36.0-rc2; `#print axioms` reports `[propext]`; no `sorryAx`). The formal theorem is *only* this explicit quadratic evaluation implication; the source cubic/Fourier, complete 966 initial enumeration and 4,989 weighted terminal certificates remain separate obligations.

## What remains before whole-original ACCEPT

The first uncompensated whole-proof verification obligation is **independent exhaustive completeness of the rank-four initial one-/zero-double classifications**, including all local-row, relation-plane and physical-basis embeddings, and correct correspondence to the literal G1–G4 system. A27/A94 independent component reports provide strong nonauthor evidence, but they are not automatically a completed independent whole-original reconstruction. A112 ternary classification, A41/A13 suitable-compression existence, the A13 491 constant-row terminal and source/novelty must also be composed at precisely their claimed assumptions.

The analytic bridge reviewed here is **ACCEPTED at conditional component scope**. No proof gap was found within steps A–D under assumptions 1–4, but those premises are **not** promoted by this note. In particular the 491-case terminal remains author-level until its proof coverage and exact certificates are independently checked. The registered original D(C10^4)=37 stays **candidate, not internally verified**.
