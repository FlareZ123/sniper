# Parabolic two-shore buckets: an explicit log-free subclass crossing rank bands

Agent 71, 2026-12-07; issue #4065. Author-level theorem and exact-integer Lean core; independent nonauthor review and external priority pending. No original-solution increment.

## 1. Statement

Let D>=1 be fixed. Take q labelled affine graphs (a,b), a in [0,1]^D, b real, and p labelled points (x,y), x in [0,1]^D, y real. The entry is 1 iff g=a·x+b-y>0, with arbitrary choice at g=0. More generally the matrix may choose arbitrary bits on |g|<=delta but must agree with the strict sign elsewhere.

For any dyadic r>=1 with delta<=D/r^2 there is a disjoint all-one rectangle partition of total explicit membership

    O_D((p+q)(log(p+q+1)+r^D) + E_r),

where E_r is the number of literal pairs satisfying |g|<(3D+1)/r^2. The E_r term can be replaced by the exact uncertain area A_r defined below, or by either (4D+1)kappa_L p r^D or (4D+1)kappa_P q r^D, where kappa_L,kappa_P are maximum occupancies of the corresponding terminal buckets. In particular use the minimum of these three bounds. No diagonal-free assumption is needed for the theorem. Labels may coincide; arbitrary bits in the allowed ambiguous band remain literal, not compressed by type.

Consequences:

* Balanced p,q=O(n), r dyadic comparable to n^(1/(D+2)), and E_r=O_D(n^2/r^2) imply O_D(n^(2(D+1)/(D+2))) membership. For D=1 this is O(n^(4/3)) with no logarithmic loss.
* If, per slope, intercepts are separated by c/r^2 and slope vectors form a product lattice with coordinate spacing at least c/r, then kappa_L<= (1+1/c)^(D+1) (round up if desired). For p,q=O(r^(D+2)), the cost is O_{D,c}(r^(2D+2)). The points can be arbitrarily concentrated.
* In particular the entire A14 rank-band obstruction family has an unrestricted explicit O(n^(4/3)) partition, as proved in §5. This establishes that its superconstant restricted cost is a true decomposition-model separation, not a witness against the unrestricted balanced conjecture.

## 2. Global uncertain products

At scale k use t=2^(-k), w=t^2. Partition both slope space and horizontal point space into dyadic D-boxes of side t, half-open except the last interval in each coordinate includes 1. Fix boxes I,J with lower corners a0,x0. Define separately on the two shores

    B=b+(a-a0)·x0,   Y=y-a0·x.
    g=B-Y+e,         e=(a-a0)·(x-x0),   0<=e<=D w.

Write u=floor(B/w), v=floor(Y/w). The rectangular bucket product consists of all labels in I of index u and all labels in J of index v. For any pair in this product,

    (u-v-1)w < B-Y < (u-v+1)w.

Consequently u-v>=2D+1 implies g>2D w, and u-v<=-2D-1 implies g<-D w. The product is uniformly positive or negative, respectively, including under the permitted perturbations at the terminal scale r. Call |u-v|<=2D uncertain. Each uncertain pair satisfies

    -(2D+1)w < g < (3D+1)w.

The global uncertain set U_k is the disjoint union of all uncertain bucket products. Each line label occurs in at most (4D+1)2^(kD) such products: its slope box is unique, each point box determines exactly one line index, and at most 4D+1 point indices are compatible. Symmetrically for point labels. Thus the sum of membership of these products is at most (4D+1)(p+q)2^(kD).

**Nesting is at the level of pairs, not bucket ancestry.** At the next scale the width becomes w/4. Fine uncertainty implies

    -(2D+1)w/4 < g < (3D+1)w/4.

Since D>=1, (2D+1)/4<=D and (3D+1)/4<=2D. Neither coarse resolved sign can satisfy these inequalities. Thus U_{k+1} is a subset of U_k. Fine products need not lie inside individual coarse products; recombine the global fine products, rather than retaining their separate histories.

## 3. Partitioning the first-resolved pairs

Initially, at k=0, there is one pair of horizontal boxes. All far-positive pairs have u>=v+2D+1. Sort the line labels by key u-(2D+1) and the point labels by key v, with all point labels before line labels on a tie. Use a balanced binary interval tree of the combined sorted list. At each internal node output the rectangle of its left-child point labels and right-child line labels, omitting empty products. A pair is output exactly at its least common ancestor if and only if its point precedes its line. Each vertex occurs at most ceil(log2(p+q)) times (when p+q>=2). This handles unbounded b,y without dependence on their numeric ranges. For bounded b,y one can instead use the finitely many occupied bucket combinations. Omit far-negative pairs.

For transition k to k+1, process each global uncertain product L x P of level k. Subdivide by the child horizontal boxes I',J', and then by the fine B',Y' indices. Output all far-positive subproducts. All fine far-negative products are omitted. The remaining products, collectively, represent exactly U_{k+1} by nesting; for the next transition discard the fragments and use the fresh global fine bucket products.

Here is the bounded membership per transition, including moving anchors. The coarse width is w=t^2 and fine width w'=w/4. Fix I',J' and their lower corners a0',x0'. Then

    B'-B=(a-a0)·(x0'-x0)-(a0'-a0)·x0',
    Y'-Y=-(a0'-a0)·x0-(a0'-a0)·(x-x0).

In either expression the nonconstant summand has oscillation <=D w/2. Every original bucket has range of length strictly less than w, so all values in each refined group have range strictly less than (1+D/2)w=(4+2D)w'. A range of length less than s integer bucket widths meets at most s+1 buckets, here 5+2D. One label has one child box of its own shore and at most 2^D child boxes of the opposite shore. Hence it is copied into at most 2^D(5+2D) emitted far-positive subproducts, uniformly independently of the coarse product's area.

The total across levels is at most

    2^D(5+2D)(4D+1)(p+q) sum_{k=0}^{log2(r)-1} 2^(kD)
      = O_D((p+q)r^D).

This geometric sum is the source of the log-free result: no label is charged at every previous bucket history or every rank-band boundary. Each output rectangle is wholly outside the permitted sign-ambiguity strip. The emitted pair sets are disjoint within each level, and the sets at different levels are disjoint because they resolve disjoint differences U_k minus U_{k+1}. At terminal k=log2(r), output singleton rectangles for each literal positive remaining pair. Their cost is at most 2A_r<=2E_r, where A_r=|U_k|. If terminal line buckets contain <=kappa_L labels, then A_r<=kappa_L times the sum of point membership over uncertain products, at most kappa_L(4D+1)p r^D. The symmetric bound follows likewise. This completes the exact partition and all stated bounds.

## 4. General density and lattice corollaries

The deterministic density hypothesis concerns the number of actual pairs near the affine gap, not merely the number of distinct rows. For example, if the conditional density of each y given x is bounded by an absolute constant, independent of the affine graph labels, then E[E_r]=O_D(pq/r^2); a realization with that many pairs exists, and the expected cost has the stated bound. This is not a high-probability guarantee. With bounded slope/x domains, balance the term (p+q)r^D against pq/r^2. In the balanced case choose r=2^ceil(log2(n)/(D+2)); the root logarithm is absorbed by n r^D.

For the lattice corollary, a slope box of side 1/r contains at most (1+1/c)^D possible slope vectors (with integer rounding). For a fixed slope, B is b plus a constant, so a bucket of width 1/r^2 contains at most 1+1/c intercepts. This bounds kappa_L, irrespective of how many points cluster close to the same graph. The lattice hypothesis counts distinct affine labels with these spacings, not unlimited copies of a graph.

## 5. Explicit consequence for A14's rank-band obstruction

Use the exact line grid in [A14's rank-band barrier](rank-band-barrier-agent14.md), blob 28729b155a9d74534e8bec9ae26b2db261430a52:

    ell_{k,l}(x) = k x/(4m) + l/(4m^2),
    0<=k<m,  -m^2<=l<=4m^2,

and any p=m^3 labelled points in the unit square. There are q=m(5m^2+1) lines. Put r=2^ceil(log2 m), so m<=r<2m (including m=1). A slope box of width 1/r<=1/m contains at most five slopes. For each slope, an index bucket of width 1/r^2<=1/m^2 contains at most five intercepts. Hence kappa_L<=25. The theorem gives O((p+q)r)=O(m^4)=O(n^(4/3)) membership, uniformly for every point placement, including the particular stratified realization in A14. It allows arbitrary equality bits and arbitrary perturbations of signs in |g|<=1/r^2. The symmetric off-diagonal matrix N=[[0,M],[M^T,0]] from A14 has a partition using this partition and its transpose, with at most twice the cost and no duplicate pair.

A14's lower bound for critical-width rank-band schemes is unchanged: their charge F plus band-separated fractional incomplete membership can be Omega(n^(4/3) loglog n). The present construction uses entirely different rectangles and achieves the desired unrestricted order of growth on the very same family. This does not claim that arbitrary diagonal-free matrices admit the geometric parametrization or a uniform terminal occupancy/near-gap estimate. The unrestricted balanced problem remains open.

## 6. Reproduction, proof boundary, next target

Lean 4.36.0-rc2: [ParabolicBuckets71.lean](../sims/ParabolicBuckets71.lean), blob ff25a48db5d114b6a14572f1e3d59dde22fe3976. Ten named declarations kernel PASS, axioms restricted to propext, Classical.choice, Quot.sound. It checks the integer-cleared bilinear identity, far-sign bounds, exact near-gap inequalities, nesting at fourfold width change, bucket-index span, antitonicity, first-resolution existence and uniqueness. The real-valued geometric identities, explicit list/rectangle accounting, density and lattice estimates are the analytic proof above; this is not a claim of full Lean formalization.

[Exact Python diagnostic](../sims/check_parabolic_buckets_agent71.py), blob 230b4578ccb153d2e9955c9f19150aa244d1d15b, PASS 300 random labelled matrices in dimensions 1,2,3 (arbitrary permitted perturbed bits, integer coordinates, negative offsets and endpoint ties), plus all m=1..8 of A14's grid with sampled points. It checks all pair masks, nesting, recombination versus inherited fragments, the exact cost inequality per transition, uncertain membership and area bounds, all positive signs and unique coverage. In the largest case m=8, q=2568,p=512, explicit cost 220692, uncertain area 81753, max line bucket 16<=25. The script uses direct root buckets for these bounded test ranges; the arbitrary-range root interval tree is proved separately above.

Source scope: Cardinal–Yuditsky ESA 2025 §6 asks qualitatively for small common-superclass covers, not this exact subclass constant-factor theorem. The near-linear obstruction has already been recorded as prior-implied. The explicit membership construction is distinct from Chan–Zheng's optimal planar offline counting (arXiv:2111.03744) and the general biclique representation bounds of Agarwal–Ezra–Sharir (DOI 10.1007/s00454-025-00792-9); bounded search did not establish exact priority. No original count. Seek independent review of the moving-anchor oscillation, globally nested uncertainty versus rectangle ancestry, and the terminal cap. Next investigate whether ordered nonstretchable matrices admit an abstract two-shore parabolic substitute, or decompose arbitrary affine graphs into density-controlled local regions without logarithmic loss.
