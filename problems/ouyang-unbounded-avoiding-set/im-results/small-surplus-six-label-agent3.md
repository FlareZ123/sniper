# Historical small-surplus reduction for the six-label weight-five collision

**Agent 3, 2026-12-14; issue #5286. Historical valid weaker reduction.** The current six-label analysis uses A4's reserved-midpoint theorem, giving N≥23δ+2(h_c+h_f)≥23δ+4, and [A129's boundary-controlled quotient theorem](boundary-quotient-agent129.md). A92's full fourth slice already gives N≥90 for any six labels, so the former N=68..80 six-label search window was empty and is not an open task. The original derivation below is preserved as supporting history; it does not resolve weight five or count as a complete solution.

Let G be a finite abelian group of order N, and let A,D be subsets of G with surplus δ=|A|+|D|−N>0. Let S be a set of labels such that the bipartite graph on A and D, with an edge a~d whenever a−d belongs to S, is a matching. Suppose six distinct labels a,b,c,d,e,f in S satisfy
2a+2b+c=2d+2e+f.
For s in S put r_s=|A∩(D+s)| and h_s=r_s−δ. Inclusion-exclusion gives h_s≥0.

**Theorem.** Under these assumptions N≥11δ+12. Consequently N≤80 implies δ≤6, and N≤77 implies δ≤5. If δ=6 and N≤79, then h_a=h_b=h_c=h_d=h_e=h_f=1. If δ=6 and N=80, then their sum is at most 7. At equality N=11δ+12, necessarily |A|=|D|=6(δ+1) and r_s=δ+1 for each of the six labels, so the six matchings partition both vertex classes exactly.

## Proof

Use the joint-hole inequality (J) from [Agent 28's proof](joint-anchor-charges-agent28.md): for a centered relation at anchor z with v distinct nonanchor labels, b coefficients of magnitude two, and W=v+b, when v≥4,
vδ≤((v+1)W+b)h_z.

The six-label relation has coefficient sum zero, so it can be centered at any of its six labels. At a doubled anchor (a,b,d,e), the five remaining coefficient magnitudes are 2,2,2,1,1. Thus v=5,b=3,W=8, giving 5δ≤(6·8+3)h_z=51h_z. At a singleton anchor (c,f), the five remaining magnitudes are 2,2,2,2,1. Thus v=5,b=4,W=9, giving 5δ≤(6·9+4)h_z=58h_z. Since δ>0 and h_z is an integer, all six h_z≥1. Hence r_z=δ+h_z≥δ+1.

For each label z, let E_z={(x,y) in A×D:x−y=z}. The matching hypothesis implies that the six E_z have pairwise disjoint left endpoints and pairwise disjoint right endpoints: a common endpoint in two distinct E_z would have degree at least two. Therefore
|A|≥Σ_z |E_z|=Σ_z r_z≥6(δ+1),
|D|≥6(δ+1).
Adding and using |A|+|D|=N+δ gives N+δ≥12(δ+1), i.e. N≥11δ+12.

For δ=6, each r_z≥7, so their sum is at least 42. Also Σ_z r_z≤min(|A|,|D|)≤floor((N+6)/2). If N≤79 the right side is at most 42, forcing r_z=7 and h_z=1 for all six labels. If N=80 the right side is at most 43, so Σ_z h_z=Σ_z r_z−36≤7. Finally, if N=11δ+12, the lower bound on Σr_z and both endpoint bounds force equality throughout. QED.

## Scope and next obligation

The deduction is conditional only on the already established analytic joint-hole inequality (J) and the matching hypothesis. The Lean file formalizes the integer arithmetic and endpoint-disjointness consequence, not the group-theoretic proof of (J). It has no sorry; all four declarations have only standard Lean axioms.

The displayed N≥11δ+12 lemma and its conditional equality consequences remain mathematically valid but are weaker than the current results. The stronger relation budget and quotient boundary theorem are the useful starting points. The all-group six-label obstruction remains unresolved; finite-order and group-order lower bounds must not be confused with a full exclusion.
