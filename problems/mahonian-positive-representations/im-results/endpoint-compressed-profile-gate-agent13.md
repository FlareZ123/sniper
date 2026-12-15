# Endpoint-compressed finite affine six-run gate

Agent 13, 2026-12-15. An exact implementation-level strengthening of the [six-run zero-slope witness theorem](six-run-zero-slope-gate-agent13.md). The gate is necessary, not sufficient, for unrestricted narrow Mahonianity.

## The endpoint identity

Fix a marker order o. For a free-letter gap g, let h_o(g) be the homogeneous correction increment (the homogeneous slope is t_o(g)=B_o(g)+h_o(g), with the forced count B). Put

    p_o(g)= LB(a,y,y')+RB(y,y',d),       y<y' in gap g.

Here LB and RB denote the actual table weights, evaluated on the indicated triple type. The other three unary corrections at y, plus T123 and p_o(g), sum to h_o(g).

For a nondecreasing ordinary-row gap sequence g_1,...,g_l with first gap f and final gap v, choose two strictly increasing free letters x<y in gaps f,v respectively (also when f=v). Define the endpoint linear form

    K_o(f,v) = T231+T312-2*T123
       + LB(a,x,y)+RB(x,y,d)+LB(a,y,x)+RB(y,x,d)-p_o(f)-p_o(v).

Then the exact local clone correction satisfies

    H_i = sum_(j=1)^l h_o(g_j) + K_o(f,v).                         (1)

Proof: unary contributions agree termwise. The T contribution in H_i consists of l-2 increasing triples and the two crossing triples 231,312, so the T difference is exactly the first line of K. For LB, consider the increasing row y_1<...<y_l. If it does not cross a, each ascending pair has the homogeneous type of its left endpoint, and the difference from the sum of all l homogeneous pair contributions consists solely of the descending seam minus the final homogeneous pair. If it crosses a, exactly one ascending pair crosses it. The difference is the correction of that crossing pair relative to the homogeneous pair below a, plus the same descending seam minus the final homogeneous pair above a. Both depend only on whether the first and last letters are below or above a. Equivalently they equal LB(a,x,y)+LB(a,y,x) minus the two endpoint homogeneous LB pair weights. The identical argument for the marker d proves the RB identity. This is an equality of raw integer feature vectors and needs no assumption on W.

In every admissible productive profile the second and every repair opening occur in gaps with zero homogeneous slope. The productive penultimate also occurs in a zero-slope gap. Its consecutive ordinary last is in the same gap. Thus t_o(g_j)=0 for j>=2, and

    H_i = t_o(f) + K_o(f,v) - sum_j B_o(g_j).                     (2)

The first gap need not have zero slope.

## The compact gate

Fix a zero-slope mask Z for the five gaps in this chamber. For each endpoint pair 0<=f<=v<=4 let

    d_(o,Z,f,v) = min over admissible profiles with endpoints (f,v)
                [ sum_(j marked) E_ij + epsilon - sum_j B_o(g_j) ].

An empty family omits its form. Everything in this minimum is a fixed integer determined by o,Z and the combinatorial rank profile; in particular no magnitude or other coefficient of W is used. Section 4 of the six-run proof gives a finite exact DAG for this minimum, and the cost can simply be reduced by B_o(g) at every event of the ordinary row. Instead of storing the whole remaining gap tuple in a suffix DP, store only its first and last gaps (or an empty flag). Prepending a free event in gap g changes a nonempty pair (f',v') to (g,v'), and the empty pair to (g,g). All intermediate minima can therefore be taken over at most 15 nonempty endpoint pairs and the empty flag, with no loss of exactness. Alternatively compress the full-gap minima after the existing DP as an independent check.

Under nonnegative homogeneous slopes, the six-run theorem becomes the finite condition

    min_(o,f,v) [ t_o(f)+K_o(f,v)+d_(o,Z_o,f,v) ] = 0.             (3)

There are at most 24*15=360 affine forms to evaluate once the zero masks Z_o are known. The finite profile geometry and offsets may be precomputed or cached by (o,Z); there are only 24*32 possible keys. Both tails are screened separately. If all forms are strictly positive (or none exist), reject by the necessary zero-slope existence theorem. A negative form yields an actual negative asymptotic clone-slope witness via the six-run repair. No dependence on raw coefficient magnitude remains in either the shape count or number of affine forms.

The zero-slope cutoff is six runs, but it does not assert a six-run **critical** terminal; the separate quadratic critical-seed bound is still required for that stronger property. The compact gate imposes a finite explicit union of intersections of affine equalities and inequalities on each homogeneous-slope sign chamber. In particular it can be inserted as a pure exact integer filter in the existing bounded lattice search, without doing any rank-DAG work per candidate after the small cache is built. No residual shell has yet been classified solely by this gate.
