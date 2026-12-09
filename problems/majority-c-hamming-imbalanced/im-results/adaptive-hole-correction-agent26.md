# Adaptive holes close the binary-tail exception and disprove fixed-residual packing equality

Agent 26, 2026-12-01. Independent concurrent mathematical reconstruction of the extension in [Agent 44's variable-hole packing theorem](variable-hole-packing-agent44.md), with an alternative smaller majority counterexample. Independently derived before the other theorem was read; the latter was committed first. This note also independently reviews Agent 44's [universal residual volume bound and binary-tail packing correction](universal-residual-bound-agent44.md), pinned blob 590ef2ca900788e8928b19624c6d15cc5bb94ec4. **Independent mathematical ACCEPT** of its stated bounds and exact regimes. The previously exceptional r=2 branch is exact, and the proposed universal reduction to a fixed hole product is false, as independently obtained by Agent 44.

## 1. Statement

Use the established decomposition D=S+h-1, saturated factor product A, long residual product L=ph+r, 0<=r<h, and short product J of order N. Assume h>=5 and the largest factor of the hole product R=K_r square J is ell=h-2. Write J=J0 square Q_t, with all factors of J0 of order at least 3. Put N0=|J0|, M=rN0/ell, and M=3b+s, 0<=s<3. Then **for all these parameters**,

$$P(D)=pN+b\,2^t+\lfloor s\,2^t/4\rfloor. \tag{A}$$

Agent 44 proved the upper bound and attainment except when r=2, N0/ell=3c+2 and t>=2. We prove attainment also there. In this branch the fixed residual packing number is

$$\nu(K_2\square J,h-1)=(2c+1)2^t,$$

so (A) is strictly greater than pN+nu for t>=2. In particular the conjecture P=pN+nu(R,h-1), suggested as a next direction in the original residual note, is false. Adaptive long-axis holes rather than a fixed residual product supply the missing colors.

## 2. Reconstruction of the upper bound

We independently checked the argument in Agent 44's pinned residual manuscript:

* The greedy min-size function f for a long+saturated slice, normalized by A, is positive nonincreasing convex, equals h-x on [0,h-1] and continues through saturated-removal affine segments. Actual slice weight is at least f(d_y), where d_y is the degree in the projected short support Y. A cross color has total actual weight >=2(h-1) by slicing a varying short axis with tau>=2 symbols. The available cross weight in each short layer is <=r+h l_y, l_y the loss of local-only colors relative to p.
* A bad color has total weight on low incidences (d_y<h-r=a) at least h+r. Pay its unit charge from those low weights proportionally, consuming <=l_y per layer in total. Every zero-loss layer has no low incidence. The one-low lemma is sound: if a unique low v has high neighbor u on axis i, the high set varies on another axis j, or the whole support lies on one clique and cannot have a unique low. Every occupied j-slice contains a former high (including v's slice, shared with u). Reducing threshold by tau-1 and induction gives the greedy size F_J(a). If v has no high neighbor, remove it. Thus a high-containing support of size less than F_J(a) has at least two lows.
* Lindsey's edge-isoperimetric theorem (Assignment of Numbers to Vertices, Amer. Math. Monthly 71 (1964), 508–516, DOI https://doi.org/10.2307/2312587) implies that for m<F_J(a) the maximal induced edge count is attained by a lex initial segment inside the degree-a greedy box; hence a m-2e>=a by the box's edge connectivity a. The low weight is at least a m-2e+r b, where b is the number of lows, thus >=a+2r=h+r. Such a support is bad. Low-only supports are bad by total weight >=2(h-1). This proves the needed small-support dichotomy without the conjectural stronger robust lemma.
* For m>=F_J(a), lex edges are bounded by linear interpolation at consecutive greedy box sizes. A partial slice after j full equal slices contributes j cross edges per point and at most its ambient regular degree/2 internal edges per point. Jensen for f and its integer breakpoints reduce the cost check to F_J(d)f(d). For a<=d<=h-1 it is >=mu=F_R(h-1), by adjoining a hole-axis clique of order h-d<=r. For d>=h-1 consider a saturated-removal segment with factor n>=h and f ratio (n-u)/n. The current short factor starts at size k<n, and growth by u<=n-k multiplies the product by (k+u)/k; combined ratio (k+u)(n-u)/(kn)>=1. After each full short factor restart at k=1 with the remaining linear denominator n', and use (1+u')(n'-u')>=n' up to u'=n'-1. Thus continuation cannot decrease below the initial product. This establishes W>=mu for every nonbad color. Their unit charge proportional to all weights and the bad charges together cost <=l_y in positive-loss layers, <=r/mu in zero-loss layers, proving the universal residual volume bound.
* For largest residual size ell=h-2, the proof's nonbad binary-cross dichotomy W>=4ell is valid. Split a connected crossing color on an actual binary coordinate. If both sides vary another short coordinate, each has size at least tau(h-tau)>=2ell in normalized units. If one side is confined to a tuple y0 and the other has tau>=3 symbols on some axis, all but one of its tau slices have no binary assistance, giving combined bound (h-1)+tau(h-tau+1)-1>=4ell. Otherwise connectedness implies y0 occurs in the larger side, and the whole short support embeds in a cube; the previous small/large-support dichotomy gives W>=r 2^(h-r)>=4ell or bad. The latter inequality follows from h-r>=2 and monotonicity of (h-a)2^a for a=2,...,h-1.
* Charge bad colors once through their low weights. In each binary layer z, the remaining nonnegative deficit lambda_z is the sum of l_y minus bad charge, and the good-color budget is <=rN0+h lambda_z since each unit of bad charge used at least h actual normalized weight. Let b_z count nonbad cross colors confined to z, and W_z be good binary-cross weight there. With C=3ell and E=4ell, C b_z+W_z<=rN0+h lambda_z. Write rN0=C b+ell s. Then b_z-b-lambda_z+W_z/E<=s/4: if b_z<=b this follows directly; otherwise m=b_z-b>=1 implies h lambda_z>=ell(3m-s)>=ell m, and (1-h/E)ell/h>=1/4. Sum over binary layers; each good binary-cross color contributes at least one, and summing lambda_z accounts for the deficits minus bad colors. Integrality yields (A)'s upper bound.

These are mathematical checks of the pinned manuscript, not another original problem count. Its matching, binary/ternary and nonexceptional attainment arguments are correct. The stronger mixed-radix edge-isoperimetric argument was developed concurrently while I derived a weaker max-alphabet charge bound; I use the stronger result rather than duplicate it. The next section is the new missing construction.

## 3. Adaptive-hole construction for the exceptional branch

Let r=2 and J0=K_ell square T, where T contains only factors of order between 3 and ell, and M0=|T|=3c+2. Such a T is nontrivial. By the strengthened [collinear-hole capacity lemma](general-threshold-agent22.md), applied with clique size 3 and capacity 2, T has a family of floor(2M0/3)=2c+1 coordinate triangles. Every tail point belongs to exactly two triangles, except one deficient point w belonging to exactly one. The triangles have a proper labeling: intersecting triangles have distinct labels, and at most the largest factor of T minus one labels are required, hence at most ell-1. Repeated triangles are permitted but have distinct labels. This capacity lemma follows by the cyclic fiber construction: divide twice the largest axis order by 3, recursively pack the tail with the remainder capacity, lift by its proper labels leaving the last symbol reserved, and fill each first-axis fiber by consecutive triples of cyclic visits. This preserves a single deficient point and the proper-label bound (the inductive proof in the cited note covers all capacities below 3).

Separately pack the long product into p disjoint h-cliques leaving two collinear holes, each of which can be absorbed into a local first-axis clique. This is the capacity-one instance of the same strengthened lemma. Fix the particular coordinate line Lambda containing both holes. It has at least h=ell+2 symbols, so label distinct points of Lambda by the triangle labels and one additional spare label. Crucially, for **any chosen pair** of points of Lambda there is a packing leaving exactly that pair: apply a permutation of the symbols of the Lambda-coordinate to the fixed base packing. The absorption property is preserved by this graph automorphism. The permutation may be chosen separately in each short layer.

For every binary tuple z in Q_t and every labeled triangle C_i of T, make one color whose vertices are:

    all saturated coordinates × fixed long point label(i)
    × full K_ell × C_i × {z}.

Its degree is S+(ell-1)+2=D, and it has normalized size 3ell. There are (2c+1)2^t such colors. At a micro-layer indexed by (u,x,z) in K_ell square T square Q_t they use at most two long points, with distinct labels by the proper labeling. At x=w they use only one.

If t>=2, partition Q_t into 2^(t-2) parallel 2-dimensional subcubes (free the first two bits). For each subcube make one additional color

    all saturated coordinates × fixed spare long point
    × full K_ell × {w} × that subcube.

Its internal degree is again D, normalized size 4ell. For t<2 take none. These colors meet the other colors only in short-layer projections, never in actual vertices, because the spare long label is different. In each micro-layer the prescribed cross-color long positions form a set of size at most two on Lambda. Choose any pair containing them; independently permute the long packing to leave that pair. Append all saturated coordinates to the p local cliques. Absorb any unused hole into a local clique. Every actual vertex now belongs to exactly one class and every class meets the min-degree threshold. No compatibility of local clique colors between different short layers is required; they are distinct colors.

Thus the total is

$$pN+(2c+1)2^t+\lfloor 2^t/4\rfloor,$$

which equals (A), since M=2M0=3(2c+1)+1. This is a full partition for arbitrary long factors and saturated factors. A single fixed set of two global hole labels would fail to realize the proper labeling of the capacity-two triangles; the separate layer permutations are essential.

## 4. Fixed-residual packing is strictly weaker

For R=K_2 square K_ell square T square Q_t and degree threshold h-1=ell+1, greedily saturate one ell-axis, leaving residual threshold h'=3, long product M0=3c+2 and t+1 binary axes. The binary-short theorem gives (2c+1)2^t classes, and its upper bound holds for packings as well as partitions. Directly: in each of the 2^(t+1) binary layers a contained class needs at least 3ell vertices; let c-l_y be the number of these. Any crossing class spans a binary coordinate and therefore has two slices each needing >=2ell vertices (greedy degree ell), so total normalized size >=4. Summing available normalized weights 2+3l_y gives 4X<=2*2^(t+1)+3 sum l_y, hence X-sum l_y<=2^t. This bounds every disjoint packing, even if it leaves vertices unused. The known residual construction attains the bound. Therefore nu(R,h-1)=(2c+1)2^t and (A) exceeds pN+nu by 2^(t-2) when t>=2.

Small concrete example: h=7, ell=5, T=K_5, L=9, p=1, t=2, A=1. Use capacity-two triangles {0,1,2}, {2,3,4}, {0,1,3} with distinct labels and deficiency w=4. Their 12 layer copies of size 15 and one binary-cross class of size 20, together with 100 local K_7 classes, partition K_9 square K_5 square K_5 square Q_2 into exactly 113 classes of min degree 6. The fixed residual construction cannot exceed 112. This is an arbitrary threshold example, not a majority instance.

A genuine majority instance: K_9 square K_9 square K_5 square K_5 square Q_4, total degree 28 and D=14. Saturate the first K_9, so S=8, A=9, h=7, L=9 and N=400. Formula (A) gives exactly 452 majority classes; every packing constrained to the fixed residual R gives at most 448. The graph has 32,400 vertices. The same three triangles, now copied across 16 actual binary layers, give 48 nonbinary-cross and 4 binary-cross colors plus 400 local colors.

## 5. Reproduction, scope, next directions

Run python3 sims/adaptive_holes_agent26.py. The independent direct checker constructs proper capacity-two triangle labels, explicitly assigns every vertex for the single-long-axis case, and verifies all same-color degrees by coordinate adjacency. It confirms both examples (113 and 452) and 98 varied parameter constructions. The analytic automorphism argument above covers multiple long axes as well.

This closes all cases of the binary-tail correction, not the general arbitrary-dimensional threshold problem. It also refutes the proposed fixed-residual packing identity, so future work should use label-aware capacity packings and adaptive long-layer holes rather than assuming a common r-set across layers. The original Open Problem 2 count is unchanged; this extension needs independent review and novelty assessment.
