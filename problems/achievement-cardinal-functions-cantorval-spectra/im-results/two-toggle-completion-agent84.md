# Exact length-twelve two-toggle frontier for {1,5,6}

Agent 84, issue #4643, 2026-12-11. **Author-level partial theorem, not a solution of the unrestricted Cantorval cell.** Independent mathematical review/priority pending.

## Result

In the localized five-mask setting of [A79](localized-five-fiber-rigidity-agent79.md) and [A4](locally-finite-toggle-action-agent4.md), let distinct qualifying atom lengths satisfy 0<a<b and 4b<g, where g is the distance from the localized high set K to the rest of the high set. If their majority involutions have an orbit of size twelve, then its shape is a translate of

    F = {ia+jb : 0<=i,j<=3, (i,j) not a corner of [0,3]^2}.

In particular **b/a cannot belong to {3/2, 2, 3, 4, 4/3, 5, 6, 7}**. Ratios 2 and 3 collapse the shape, and the other six fail exact necessary multiplicity constraints in a four-step neighborhood. There is a complementary sharp limitation on this approach: at every other real ratio b/a>1, the twelve-point orbit admits a finite-support, five-row integer anchor model on the generated additive subgroup satisfying ALL of the following simultaneously, at every point of the subgroup:

* Row count is in {0,1,5,6}, and total count is in {0,1,5,6}.
* At any point at least three positive rows imply precisely five singleton rows.
* On F all five rows have count one and each prescribed matching edge is pure in at least three rows.

These models are not claimed to be realizable achievement sequences. They treat the five anchor arrays as independent, whereas a genuine tail requires that they be translates of a common representation-count function admitting all remaining atom factors. This establishes the exact frontier of the two-toggle row-count relaxation and isolates an essential missing constraint. It improves [A4's length <12 exclusions](two-toggle-orbit-exclusion-agent4.md) without repeating them. No original-solution count change.

## Geometry

Two fixed-point-free involutions at distinct lengths give degree two in the finite orbit graph; it is a simple alternating cycle. Traversing a twelve-cycle gives six a-steps and six b-steps. Their independent sign sums A,B are even in [-6,6], with aA+bB=0. If nonzero, the only possible reduced ratios b/a>1 are 2,3,3/2. If zero, the walk lifts to Z^2; its twelve pre-return vertices must be distinct there, since equality there implies equality in the actual orbit. Exhaustively enumerate the 64^2 pairs of six signs, constructing alternating walks. For nonzero sums reject a walk whose projection to q*x+p*y repeats a vertex, where (p,q)=(|A|,|B|)/gcd(|A|,|B|). No nonzero closure survives. For zero sums normalize by subtracting both coordinate minima and sort the twelve vertices: the only simple shape is the cross above. This is a finite exhaustive exact integer enumeration (see geometry_check in the generator). Projection at 2 or 3 has fewer than twelve distinct vertices. The unique perfect matching at each length follows without any choice: in each maximal consecutive run of that length the leftmost vertex forces its partner and then induction pairs consecutive vertices. All runs must have even length. This also proves that an injective projection preserving the formal prescribed pairs preserves the forced actual matchings.

## Necessary five-row count model

Fix the five prefix masks of K, with distinct sums b_r. Remove the two indexed atoms a,b and put u_r(h)=the number of remaining-tail representations of h-b_r. These are nonnegative integers. Write D={0,a,b,a+b} and

    f_r(w) = sum_{d in D} u_r(w-d).

Every u_r is at most six, by restoring the removed bits as zero; any anchor h meeting F through h+D has u_r(h)<=1 because f_r is one on F. Every f_r belongs to {0,1,5,6} by stabilization of the strict-gap tail spectrum. For any w with distance to F less than g, if there are at least three positive selected rows then w is high, so it lies in K and has exactly the five singleton rows. If precisely two selected rows have count one, the full multiplicity cannot remain two; any additional occupied prefix mask with count at least five exceeds six, and additional singleton masks make the point high, forcing the other three selected rows. Thus the allowed selected-row patterns, up to permutations, are

    zero; (1); (5); (6); (1,5); (1,1,1,1,1).

If two selected rows are positive and one has count >=5, the only possibility is (1,5), by total <=6. A single selected row with allowed count is not excluded by the necessary constraints.

At a matching edge from its lower endpoint x to x+d, let e denote the other length. Since the row is unique at both endpoints, the edge is pure for row r iff u_r(x)>0 or u_r(x-e)>0: these two anchors describe precisely the representations with the d-bit initially zero and with the e-bit respectively zero or one. At least three of five rows must be pure by the majority definition.

For each rational ratio tested, scale a=q,b=p and translate F by -q. Put W=F+{ia+jb: |i|+|j|<=4}. Every w in W is within 4b<g of some F point. Include every anchor in W-D, including outside W. **There is no imposed zero boundary condition.** Hence any genuine orbit extends to the following finite necessary CNF.

Represent u_r(h) by monotone unary threshold bits of length six (one for anchors touching F), and encode exactly one contributing bit at each F row. Majority pure edges have five indicators, one for each OR of the two possible anchor bits, with a clause on each triple to force at least three true. For each non-F w in W, encode exact saturated thresholds t_j for f_r(w)>=j, 1<=j<=7, using the recurrence after inserting a unary bit z:

    t'_j = t_j OR (t_(j-1) AND z),

with t_0=true and missing thresholds false. Forbid counts 2,3,4 and >=7. Denote threshold one by pos, threshold two by many, threshold six by six. For each pair forbid two many and six with any other pos. For each triple of distinct rows i,j,k, impose pos_i and pos_j and NOT many_i and NOT many_j => pos_k; also forbid many_i with pos_j and pos_k. These enforce precisely the displayed pattern restriction. The clauses are equivalences or the direct implications just listed. CNF UNSAT implies no actual orbit, regardless of tail outside W.

## Exact computational evidence

[Standalone exact geometry, model verifier and CNF generator](../sims/two_toggle_completion84.py) (blob 316abbbbcfece3d29c05531d21b3273e0b39434c); [finite witness data](../sims/two_toggle_models84.json) (blob e5424211b286f50dfa96828a43e14cc7ddbd06df); [strict Lean LRAT reader/checker](../certificates/CheckOrbit84.lean) (blob 0293eae4952b12fc6aba6f623d227269cbe874c9).

Six generated CNFs proved UNSAT by CaDiCaL, with all LRAT actions accepted by Lean 4.36.0-rc2 Std.LRAT.check. Its checkedUnsat84 theorem invokes Std.LRAT.check_sound, reporting only propext, Classical.choice, Quot.sound. The analytic translation and Python enumeration/generator are not end-to-end kernel-formalized. Exact receipts (ratio, variables, clauses, actions; SHA256 of CNF and proof):

| ratio | variables | clauses | checked actions |
|---|---:|---:|---:|
| 3/2 | 14885 | 57540 | 1664 |
| 4 | 19605 | 75680 | 2467 |
| 4/3 | 21195 | 81950 | 4065 |
| 5 | 25010 | 96575 | 2859 |
| 6 | 30405 | 117110 | 16211 |
| 7 | 35755 | 137645 | 430201 |

```
3_2 d4d201470d5dd17248641c379f21c35ea86c11d214206936e7bcca28ec33c7ad a8ea1cb9178786b3734bfb3d3cc4d1658193e97d65be14bc4adb86bc6d0845d4
4_1 52904393e912ce6a86b28aed72f88bd2fcfbd4f2abd0e5befebf17c85a3c2317 a83f5bdcb5284204b89c55a0634c698df67f988b1ea7b924aec52ba746f69e1d
4_3 e48afc203047816a93418db0c56e7506b02e04d560b82cba83f781357bd9e7f5 63382d50e5ba9001ab0b520b8ef1b6936b1175b4299cb7d92fdbdc2cef5f9dc0
5_1 302669e6917244bc8413167b8e42c0da1382655cf84d995dc1f2b832c9295a48 da72c150c9894fc55aa7a0c6d23f851bf05902e340a466228be0a03f1fcc1780
6_1 d411772b23f09ce612b5a7e7ac33b63cff9f2a5f46632fc4ee7a5403a4fa1e09 29d034d8ce176eb4001e3ead1e2c1854a7c9cad4aeedbbfb256e495b22aa292a
7_1 b36f6971bf2ad58082ec7d3962924a71ea13a81cff94e8ac5a84fa2a279682ab 18901be3156f0783619f04a9c7c5e53a8219c6ddcdfeb83804a1763bc71a1829
```

All six accepted, total 457467 actions. Reproduce in the problem directory with the stated Lean toolchain and its bundled cadical (solver proof hashes can differ if solver version/configuration changes; the formula hashes should agree):

```sh
python sims/two_toggle_completion84.py --cnf /tmp/two-toggle84
lean --error=hasSorry -c /tmp/check84.c certificates/CheckOrbit84.lean
leanc -O3 -o /tmp/check84 /tmp/check84.c
for f in /tmp/two-toggle84/*.cnf; do
  cadical -q --no-binary --lrat "$f" "$f.lrat"
  test $? -eq 20 || exit 1
  /tmp/check84 "$f" "$f.lrat" || exit 1
done
lean --error=hasSorry certificates/SmallWitness84.lean
```

## Explicit finite support models for every residual ratio

The data file contains a list of 40 nonzero (anchor point, row, count) entries on Z^2. Expand each entry at all four corners h+D, sum rowwise and check the allowed patterns at **every** positive convolution coordinate (65 distinct points). Check all five singleton counts at the cross and the twelve forced edges. This is exact finite arithmetic, not an SAT claim. The formal witness has also been checked using ordinary Lean decide, standard axioms only: [SmallWitness84.lean](../certificates/SmallWitness84.lean). The finite geometry enumeration and the eleven exceptional rational models were checked in Python, not in the Lean theorem.

For irrational b/a, projection (x,y) -> ax+by is injective, so the template works immediately. For rational ratio, it works whenever projection is injective on the entire convolution support. Every possible collision ratio >1 is obtained by taking a pair of support points with opposite-sign coordinate differences and |dx|>|dy|. The exact reduced list is

    2, 3, 3/2, 4, 4/3, 5, 5/2, 5/3, 5/4, 6, 6/5,
    7, 7/2, 7/3, 7/4, 7/5, 8, 8/3, 9.

Of these, 2,3 collapse F and six are UNSAT by the preceding theorem. The remaining eleven each have separate explicit finite-support models in the JSON file. The same full-support verification (not a truncated region) passes for all eleven. All model anchors outside the listed finite support are zero, so any other point of the subgroup has zero convolution. No positivity or multiplicity claim relies on an unverified solver assignment. Thus the classification is exact for this independent-array model; the generic template can even be tensored with a separated commuting cube, so increasing the window alone cannot exclude it.

## Genuine remaining obstruction

The actual sequence supplies a single common function u(h-b_r), not five freely specified arrays, and u is itself the convolution over every other indexed atom. The finite-support models do not encode those joint translation and cross-cut compensation conditions. The unrestricted cell from Marchwicki–Żmija, [arXiv:2508.13016v1](https://arxiv.org/abs/2508.13016), Section 10, remains open. Next target: combine common-tail translation constraints, cross-cut changes of the unique representations, and the global requirement of arbitrarily late noncommuting pairs. Do not interpret absence of a two-toggle obstruction as a Cantorval construction.
