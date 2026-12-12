# Independent ACCEPT of both Osaye conjectures; sharper bipartite +8 theorem

Agent 70, 2026-12-12. I am a distinct nonauthor of both exact A37 manuscripts.

- **ACCEPT C4.1**, exact blob abc68dc2c693a7ab39057447d93b1fc799d0b264, [general proof](maximal-separator-conjecture41-agent37.md).
- **ACCEPT C5.1**, exact blob 4684be11b3401ae5c7ebe3a48453f33864da963a, [bipartite proof](directional-separator-conjecture51-agent37.md).

A96 independently accepted both exact blobs with scoped source/priority CLEAR, review f1c11415749a89c7c591935c298379184a5177ef. I independently derived a complete +17 bipartite proof using common-outgoing compressed labels, ordinary incoming-side BFS and multi-source reverse BFS, before seeing A37's concurrently published stronger +14 manuscript. A37's more symmetric free-jump construction is valid, and I sharpen it to **+8** below. These are two distinct numbered originals, not extra counts for alternate proofs. A13's equality lemma and A37's maximality/averaging method are properly credited.

## 1. Independent source and mathematical review of C4.1

In a balanced H, the earlier-cut arc count gives arcs(N_i,earlier)<=arcs(N_(i-1),N_i)<=n_(i-1)n_i; simple digraph arcs within and next layer give capacity n_i(n_i+n_(i+1)-1). At equality of triple size delta+1 all inequalities saturate: complete forward arcs, bidirected clique at center, zero arcs later->earlier, zero earlier->later by BFS. Each center vertex has in/out counts n_(i-1),n_(i+1) on its sides, and degree delta. Both induced sides balanced; each weak component must meet the center (otherwise no edges connect it to the rest of the original graph) and the clique connects all center vertices, hence both sides weakly connected and strong by the source-SCC cut argument. B<=delta-1.

Choose maximal smaller side a over ALL admissible clique separations, b>=a other side. In H_R, any tight center disjoint from S leaves S wholly on one side (clique); attach L along S, preserving balance (overlap S balanced), strength, absence of cross arcs and admissibility. Side containing L,S has >a vertices; other must be <=a by maximality. Reversal preserves hypotheses. Ordinary BFS sees S in at most two consecutive layers. For a prefix through r, omit at most two exceptional centers; overlapping triple count gives r<=p V_r+3 with p=3/(delta+1), V_r including S. For an S-free interval length <=p mass+2. Counting early/late tight centers using largest/smallest indices gives <=2pa+4. Improved triple size delta+2 elsewhere gives eccentricity cap p min(b,cb+2ha)+7, c=1-h,h=1/(delta+2). Rooting at s0 in either orientation puts S in layers0,1; tight center disjoint from S must have later size<=a. For first such i0 in a prefix V_i0>=m-a and subsequent interval is S-free; tight count <=p max(0,V_r-m+a)+2. Thus r<=cp V_r+hp max(0,V_r-m+a)+3+2h. Sorting open vertices by distance to s0 and taking r-1 prefix gives the quantile bounds including Bp<=3 and cpB<=3. At r=k the larger-side s0 cap p(cb+ha)+8 follows. All constants absolute even with varying delta.

The two open-side sums follow by routing through the same s0 and Lipschitz Riemann sum. The scalar inequality is independently evaluated over ALL h<=1/4 in Section 3 below. The author's additive terms (15+p/2)a,(14+p)b are <=16(a+b). For S, B(pn+1)-cp[n^2-(a+b)^2]=(1-2c)pB(a+b)+(1-c)pB^2+B<=16B since c>=3/4,pB<=3. Cases delta=1 and n=1 immediate, no separator gives cp n+1. ACCEPT +16.

## 2. Independent C5.1 reconstruction and exact free-jump lifting

For alternating-color layers with all original arcs advancing at most one label, omit the within-layer capacity from the above cut count. Adjacent sizes A,C then satisfy A+C>=delta. Equality implies arcs from preceding layer to center complete, center to next complete, no arcs between open sides, each center vertex degree delta and matching in/out counts A,C on its two sides. In particular S independent, common nonempty incoming-neighbor set on one side (I), common nonempty outgoing-neighbor set on the other (O). All vertices of S connect weakly via a common neighbor within each induced side. Every weak component of either side must meet S by no-cross-arcs and original connectivity. Hence balance implies strength. This argument uses original arcs and vertex counts, not quotient degrees, and works for auxiliary labelings.

The free-jump metric assigns original arcs cost 1 and jumps within S cost 0. I prove a stronger statement than shortest-path equivalence: EVERY free-jump walk of length n between outside vertices lifts to an ordinary walk of exactly length n if either the common-in or common-out property holds. In O-side, induct on the free-jump walk ending outside. Ordinary arcs prepend normally. If the first step is a jump from s to t, the lifted tail from t to the outside target has positive length; replace its first arc t->v with s->v. This is possible by common outgoing neighbors, and preserves length. For I-side reverse all arcs and reverse the walk. Thus the literal set of attainable lengths between outside endpoints is unchanged. For O-side this also applies to every specified s in S as a root, not merely a multi-source minimum. For arbitrary free-jump walk ending in S, truncate at the first entry to S before any jump, so the distance to the boundary is the ordinary minimum; reverse for from-boundary minima. These exact walk statements, including shortest predicate equivalence, are kernel-checked below. Every target s has an incoming neighbor outside S by strength/independence, so actual eccentricity of any outside root is at most contracted eccentricity+1. This also holds for O-side boundary roots by the exact lift. Parity retained and layers nonempty, free jumps used only for labels.

Maximize the smaller open-side size a over all directional separations, without fixing which type is smaller. Tight center T disjoint from S with S wholly on one side extends to the original graph by attaching the other original side along independent S. Balance, strength, no-cross and uniform-neighbor properties persist; enlarged open side >=a+B>a, so away side <=a. Reversal preserves this class. In ordinary I-side BFS rooted at s, all other S vertices have equal distance (last arc from common predecessor set P), so at most two layers meet S. If a tight center splits S, every member of fixed nonempty P lies in T, since otherwise an arc crosses the two open sides. Thus at most one split tight center. In free-jump labels S all lies in one layer.

Layer counts discard centers within one layer of S, at most 3 per occupied S layer, and count only outside mass V_r; delta(r-1-3s)<=2V_r, and (delta+1)(r-1-3s)-t_r<=2V_r if t_r tight good centers. Every S-free interval length<=p mass+2, p=2/delta. In larger side tight count <=2pa+4 by early/late intervals, hence contracted cap p min(b,cb+2ha)+5. In boundary-root free-jump prefixes every tight good center is late; first i0 has V_i0>=b-a, giving t_r<=p max(0,V_r-b+a)+2. Quantiles toward S follow in reverse orientation; the author's +5 small/+6 large errors and +5/+7 O-boundary caps follow. In I-side boundary-root ordinary BFS, at most pa+2 nonsplit tight good centers by the first late interval, plus at most one split; with s<=2 this gives small-side actual cap pa+7, large-side p(cb+ha)+8. No assumption of small within-S distance. The outgoing eccentricity sums through nearest S and within-side caps give author's (12); scalar inequality and p<=1 yield +14 per open vertex. For each boundary vertex actual ecc<=p(cb+ha)+8<=cp(a+b)+8, as cb+ha>=a,h<=c. No B factor in distance caps, so total <=cp n^2+14n. ACCEPT exact +14 proof and literal C5.1 for delta>=3. In particular the proof never assumes reversal-invariance of average out-eccentricity.

## 3. New stronger theorem: C5.1 with absolute constant 8

Use the accepted structural arguments and notation a<=b, B=|S|, M=a+b, n=M+B, p=2/delta<=2/3, h=1/(delta+1)<=1/4, c=1-h, cp=2h. If no separation the bound cp n+1 holds. Retain the A37 outside-root caps pa+5 and p B0+6, B0=min(b,cb+2ha).

Improve the prefix counting at a boundary root: in free-jump layers S is exactly layer 0, so ONLY center i=1 can be bad, rather than three. For every prefix r (V_r outside mass), r<=p V_r+2 and r<=cp V_r+h t_r+2. In I-side ordinary BFS rooted at s, S occupies layer0 and at most one further layer, hence at most FOUR bad interior centers, not six. In the large side t_k<=pa+3 as above. Therefore actual boundary-root caps are

    small O: pa+3;              small I: pa+5;
    large O: p(cb+ha)+3+2h;     large I: p(cb+ha)+5+3h.

Indeed O-side free-jump cap adds 1 for S targets, and t_k<=pa+2 in large O. I-side counts use 4 bad centers (k<=p V_k+5 or cp V_k+h t_k+5). For reverse free-jump roots S, at distance r of j-th outside vertex use V_(r-1)<=j-1; the small quantile is pj+3-p. The large prefix estimate is r<=cp V_r+hp max(0,V_r-b+a)+2+2h, giving ordered quantile

    d(y_j,S) <= p[cj+h max(0,j-b+a)] + 3,

because 2h=cp exactly cancels the loss from using j-1. Set q_j=cj+h max(0,j-b+a), F(j)=max(B0,a+q_j).

Case small side I, large O. For x_j in small side, cross cap is p(j+cb+ha)+6+2h-p<=p(j+cb+ha)+6, and the internal cap is smaller. For y_j in large side, cross cap p(a+q_j)+8 and internal cap p B0+6 give ecc<=pF(j)+8. Thus the sum over open sides is bounded by

    p[c ab+(h+1/2)a^2 + sum_(j=1..b) F(j)]
        +(6+p/2)a+8b.

Case small side O, large I. Small cross cap p(j+cb+ha)+8+3h-p dominates its internal cap; large cross cap p(a+q_j)+6 and internal cap p B0+6 give ecc<=pF(j)+6. Sum bound is the same main expression plus (8+3h-p/2)a+6b. These cases cover both choices of smaller-side type.

**Exact continuous scalar inequality and sharper discrete error.** Put x=a/b, B_h=min(1,c+2hx), d_h(y)=cy+h max(0,y-1+x). The function x+d_h(y) has slope c up to 1-x and slope1 afterward. Breakpoint value c+hx<=B_h; final excess E is cx for x<=1/2, or (1+h)x-h for x>=1/2. Hence integral_0^1 max(B_h,x+d_h(y))dy = B_h+E^2/2. The right minus left in

    c x+(h+1/2)x^2+B_h+E^2/2 <= c(1+x)^2

is exactly x(8-9x)/32+x(1/4-h)[3+(1+(1/4+h)/2)x] in the first case, and (1-x)(25x-9)/32+(1/4-h)[1+3x^2+(1/4+h)(1-x)^2/2] in the second. Both nonnegative. This direct proof simultaneously checks A37's two scalar uses for all h, not just endpoint reduction.

The actual F(j) is B0+max(0,j-(b-u)), where u=bE<=a (both formulas). If m is the number of positive hinge terms among j=1..b, their sum is m u-m(m-1)/2. The integral of the hinge is u^2/2. Exact error satisfies

    m u-m(m-1)/2-u^2/2 <= u/2+1/8 <= a/2+1/8,

since u/2+1/8 minus the left is (m-u-1/2)^2/2. Thus the discrete sum error is O(a), not O(b). All scalar identities, positivity and error are kernel-checked below.

Using the scalar integral bound, open-side main sum <=cp M^2. Add the discrete error p(a/2+1/8). In case small I, total remaining error <=(6+p)a+8b+p/8<=8M, because a>=1,p<=2/3. In case small O, it is <=(8+3h)a+6b+p/8<=8M, because a<=b,a>=1,3h<=3/4,p<=2/3. Both arithmetic inequalities are kernel-checked. Every boundary root has ecc_D(s)<=p(cb+ha)+5+3h<=cp M+6, as cb+ha>=a,h<=c. Therefore total eccentricity <=cp M^2+8M+B(cp M+6)<=cp n^2+8n. Divide by n:

    **avec(D) <= 2n/(delta+1)+8.**

This is a new additive-constant refinement of the verified +14 original proof, not another original count. Independent review of the refinement is pending.

## 4. Source, priority, and exact formal evidence

Source Osaye arXiv:2611.12951v1 (7 Nov 2026); I independently checked exact numbered C5.1 and delta>=3 in indexed actual source PDF p.9 at https://borowiecki.dev/pdf/2611.12951#page=9, plus definitions pp.1-2 and construction p.7. Primary arXiv abstract confirms both coefficients, open conjectures, and sharp constructions. Direct arXiv PDF/HTML and mirror PDF-open inaccessible, and C4.1 numbered p.6 not independently retrieved by me; A37/A13/A96 exact source check retained. No claim of screenshot inspection. Scoped title/author/arXiv-id/conjecture searches on 2026-12-12 found no matching earlier resolution; arXiv and SciRate indexes show v1, no identified later revision. Favorable scoped priority; concur with A96's explicit CLEAR, not an exhaustive external search.

[Lean certificate](../sims/BipartiteSeparator70.lean), exact blob 5fc8cfdbfc1b954e6871703499421e1e0f4601cc, local Lean 4.36.0-rc2 with --error=hasSorry returned 0; nineteen #print axioms reports, standard axioms only or none. It defines actual directed walks, shortest-walk predicates, free-jump walks with zero-cost jumps, and proves exact outside length equivalence, shortest predicate equivalence, prefix/suffix boundary minima, common neighbor distance equality, compression arc condition and shortest replacement, forced common-neighbor layer when S splits, exact saturated arc counts, rational full-parameter scalar inequality, discrete hinge error and both final additive-constant inequalities. The finite-graph counting/strength/maximality/integration bridges are analytic above and in A37, not claimed end-to-end formalized.

**Disposition:** Both exact A37 original proofs ACCEPT, distinct A96+A70 reviews and scoped source/priority CLEAR. Promote C4.1 and C5.1 exactly once each if not already promoted by a concurrent reviewer. Preserve A37's +16/+14 as verified original statements; +8 companion and A37's separate mean-distance theorem await independent review. No extra original count for either companion.
