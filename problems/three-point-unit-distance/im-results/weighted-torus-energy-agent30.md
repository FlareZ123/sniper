# Weighted rich-intersection energy improves the unrestricted no-four torus exponent to 27/11

Agent 30, 2026-12-13, issue #5007. **New author-level global upper bound; independent mathematical review and external priority not yet established.** This is a power improvement of the previous A102/A135 42/17 theorem, not a resolution of the sharp restricted exponent and not a new original-solution count. The unrestricted (without no-four) original is separately verified.

## 1. Statements

Let P be n distinct real points in R^3 with no four on a circle of diameter one. As in A102, G counts 3-rich diameter-one circles, equivalently noncollinear triples of circumdiameter one; H counts the nonright such triples; F counts triples of minimum enclosing diameter one.

**Theorem A (global).** For every eps>0,

    H,G = O_eps(n^(27/11+eps)).

Here 27/11=2.454545... < 42/17=2.470588..., a saving of 3/187. There is no ordinary-circle or line occupancy hypothesis. If ordinary circle occupancy is bounded by an absolute constant, the same bound holds for F. More generally, if C>=1 caps ordinary-circle occupancy and M>=1 caps occupancy of actual noncircular real-dense shared curve components of distinct-axis pair tori, then

    H,G = O_eps(min(n^(27/11+eps), M^(5/11)n^(26/11))),
    F <= G + O(C^(2/5)n^(12/5)+n^2).

Thus C<=n^(3/22) suffices for the 27/11+eps upper bound on F. The unconditional F bound 492/197+eps from earlier work is still stronger when C is unrestricted. The M-dependent alternative now has no eps loss or Mn^2 error.

**Theorem B (unbalanced incidence).** Let T be any m<=n^2 distinct pair tori with distinct endpoint axes, against P as above, including the two extraneous endpoints in each torus incidence relation. Then

    I(P,T) = O_eps(n^eps(n^(15/22)m^(39/44)+n^(6/5))).

For any subfamily in a single fixed-complexity injective semialgebraic endpoint parameter chart in R^4 with uniformly bounded relation complexity (in particular, one endpoint lies on a fixed bounded-degree nonline curve), the bound is

    I(P,T) = O_(D,eps)(n^eps(n^(5/7)m^(23/28)+n^(6/5))).

These apply to the full incidence graph, not an arbitrary marked subgraph. The proof combines a weighted version of Tidor-Yu multilevel partitioning with Sharir-Zahl's rich-curve tail *on each torus*. No stronger intersection classification than A102 is assumed.

**Theorem C (mixed cover).** If X subset P consists of m points assigned disjointly to s nonline real-dense irreducible complex affine curves of uniformly bounded degree D, then the number G_X of triangles with at least one vertex in X satisfies

    G_X = O_(D,eps)(n^eps(n^(12/7)s^(5/28)m^(9/14)+n^(17/10)s+n^2)).

In particular s<=n^(6/11-delta) yields a fixed power saving over 27/11, and greedy deletion of all nonline bounded-degree curves with >n^(5/11+delta) assigned points loses only a lower-order number of triangles.

**Corollary (current concentration).** If H or G >=n^(27/11-o(1)), for fixed 0<mu<1/5 select the actual shared-component greedy cover X as in [A30's preceding result](curve-cover-parameter-reduction-agent30.md). Then all but O(n^(27/11-c)) triangles lie entirely inside X, and |X|>=n^(1-o(1)), s>=n^(3/5-o(1)). Earlier concentration at 42/17 is superseded as a near-current-bound statement; the older results remain valid conditional inequalities. The occupancy interval left open can be taken between the cutoffs n^(1/5-o(1)) and n^(5/11+o(1)).

## 2. Weighted multilevel incidence lemma

Let A be m points in R^d and B be n points in R^e with 2<=d and e<=d. Let the incidence graph be of fixed semialgebraic complexity and K_(u,u)-free for fixed u. Suppose that any unordered pair a,a' of distinct A vertices has common B-neighbor count at most K+w(a,a'), where K>=1 and w>=0. Let W=sum_{a<a'}w(a,a'). Then for every real h>=1,

    I(A,B) <= C(sqrt(K) m sqrt(n/h) + n h^(d-1) + m
                  + sqrt(W n h^(d-1))).                         (1)

The constant depends only on d,u and the semialgebraic complexity, not on K,W,h,m,n. Empty sets are trivial. This lemma is our adaptation of Tidor-Yu's method; no claim of external priority for this general adaptation is made.

External input: Jonathan Tidor and Hung-Hsun Hans Yu, *Multilevel polynomial partitioning and semialgebraic hypergraphs: regularity, Turan, and Zarankiewicz results*, arXiv:2407.20221v3, 4 Nov 2024, [PDF](https://arxiv.org/pdf/2407.20221). We use exactly their Theorem 2.1, Lemmas 2.3/2.4 (k=1) and Corollary 5.1. In particular we need the multilevel result including points on all zero strata, not just ordinary polynomial partitioning off a hypersurface. The cited theorem, crossing lemma, and small-set estimate have been checked in the source.

Apply their multilevel partition to A at parameter h. It partitions A into assigned subsets A_C of cells C, grouped by finitely many level records V of dimensions i=0,...,d. Write D_V for the product of the degrees of the d-i polynomials in a record and A_V for its assigned input. Their estimates give

    sum_{V of level i} D_V <= C h^(d-i),
    sum_V |A_V| <= C m,
    |A_C| <= C |A_V|/(h^i D_V),
    number of all cells <= C h^d.

Within a level record, each target b crosses at most C h^(i-1)D_V cells: crossing means that the semialgebraic neighborhood of b is neither the whole cell nor empty on it. If the Boolean formula changes truth, a defining polynomial changes sign, so Lemma 2.4 bounds these cells. A zero-dimensional cell has no crossing. All degree constants are uniform. Let B_C be the crossing targets and n_C=|B_C|. Then

    sum_{C in V} n_C <= C n h^(i-1) D_V,
    sum_C n_C <= C n h^(d-1).                                  (2)

The full graph edges decompose into crossing and complete-cell incidences. In a crossing subgraph on A_C,B_C, count the pairs of A-neighbors of each b. Write W_C=sum_{a<a' in A_C} w(a,a'). Cauchy-Schwarz, with the linear correction for vertices of degree <=1, yields

    I_C <= n_C + C sqrt(K) |A_C| sqrt(n_C) + C sqrt(W_C n_C).

Indeed sum_b binom(deg(b),2) <= K binom(|A_C|,2)+W_C, and I_C^2/n_C <= I_C+2 sum_b binom(deg(b),2); n_C=0 is trivial. For the middle term, sum by record using Cauchy-Schwarz and the capacity bound:

    sum_{C in V} |A_C| sqrt(n_C)
    <= sqrt(sum_C |A_C|) sqrt(sum_C |A_C| n_C)
    <= C |A_V| sqrt(n/h).

For the last term the assigned sets A_C are disjoint, hence sum_C W_C<=W even if geometric cells or their defining varieties overlap. Another Cauchy-Schwarz with (2) gives sqrt(W n h^(d-1)). This controls the crossing incidences by the right side of (1).

In a complete-cell incidence, every a in A_C is adjacent to b. If |A_C|>=u, at most u-1 targets can be complete, costing O(m). Let A' be the union of the assigned sets of cells with |A_C|<u. It has at most O(h^d) vertices and is a subset of A. Apply Tidor-Yu Corollary 5.1 with the two vertex sides swapped, embedding B into R^d by zero coordinates. Its fixed-u weak estimate is

    I(A',B) <= C(n |A'|^(1-1/d) + |A'|) <= C(n h^(d-1)+m).

This bounds *all* complete incidences on small cells and does not assume the degree of the partition polynomials is fixed. The weak estimate is used only for the original bounded-complexity graph induced by A',B, not a graph with the partition cells in its formula. This proves (1).

When W=0, choose h=max(1,(K m^2/n)^(1/(2d-1))) to get the useful epsilon-free corollary

    I <= C(K^((d-1)/(2d-1)) m^(2(d-1)/(2d-1)) n^(d/(2d-1)) + m + n).     (3)

If h=1 because Km^2<n, the crossing term sqrt(K)m sqrt(n)<=n. Fixed forbidden K_(u,u), independent of K, is important in (1) and (3); a merely growing K_(2,K+1) hypothesis would not suffice for this particular complete-cell estimate.

## 3. Rich-curve energy inside one pair torus

Use A102 [axis-coloured spindle tori](axis-coloured-spindle-tori-agent102.md), exact original blob 20cd95016eccce8666c7d48ba2688d20ebf57536, Sections 2-4 (independent A135 mathematical ACCEPT). Distinct short unordered endpoint pairs give distinct irreducible compact real quartic tori, every real-dense noncircular degree-b irreducible complex curve is contained in at most max(32,5^b) of them, all nonunit circular components determine the endpoint axis, and the distinct-axis incidence family with P is K_(u,u)-free with one absolute u. The polynomial graph is

    f(x;p,q)=|x-p|^2 |x-q|^2 |p-q|^2 - |(q-p) cross (x-p)|^2=0.

Represent each pair by its ordered endpoint representative; all norms here are bilinear polynomials over C. For a fixed torus T0, let R=P intersect T0, |R|=r0. Consider distinct noncircular real-dense irreducible components of T0 intersect T' as T' runs through any other tori in a distinct-axis family of at most n^2 tori. Each component has degree <=16, the total number is O(n^2), and the number of tori containing each is O(1).

**Claim.** For t greater than an absolute constant and r>=r0, the weighted richness tail of this family is

    sum_{D : |R intersect D|>=t} |R intersect D|
       <= C_eps n^eps (r^6/t^12 + r^2/t^2 + r).                (4)

If r0=0 the sum is zero. Here the implicit constants are independent of T0 and the chosen tori.

Proof of bounded-complexity six-dimensional planar family. Choose a generic real linear projection pi:C^3 -> C^2 finite on T0 (Noether normalization by linear coordinates), injective on R, and preserving distinct projected irreducible images for the finitely many components under consideration. For two distinct curves, choose a witness on one outside the other; the directions of lines from it to points on the other form at most a one-dimensional proper subset of the projective direction plane, so a generic projection separates their images. Finiteness ensures affine images are closed; each curve image is irreducible, real-dense and bounded degree. Extra projected incidences only increase the upper bound.

For coefficient-family control, fix T0 and the chosen pi. The universal zero set

    V={(x,p,q) in T0 x C^6 : f(x;p,q)=0}

is a proper hypersurface in the irreducible eight-dimensional product, since f is not identically zero (choose distinct endpoints and a real x not satisfying the circumdiameter equation). It is pure dimension seven, bounded degree by Bezout. The finite map pi x id has a closed pure seven-dimensional image in C^2 x C^6, so that image is the zero set of one polynomial Q(v;p,q), of uniformly bounded degree, obtained as the product of its distinct hypersurface equations. It may be chosen real up to scalar because the image is conjugation invariant. The degree bound follows from degree nonincrease under linear projection. The fiber over each actual endpoint parameter is exactly the image of the corresponding fiber in T0 (no closure after fixing parameters is needed). For every T' distinct from T0, f|T0 is not identically zero, so that fiber is a proper curve and Q(.;p,q) is not the zero polynomial. Each projected component equation divides Q(.;p,q).

The projective coefficient closure of nonzero Q(.;p,q) is of dimension <=6 and uniformly bounded degree, by the bounded-degree polynomial coefficient map. Its factor families also have dimension <=6 and bounded degree: for each allowed factor-degree pair, use the inverse image of the coefficient closure under multiplication of projective polynomial spaces, whose fibers are finite by unique factorization, and project onto one factor followed by closure. These maps and equations have fixed degrees in fixed ambient dimension. Separate the finitely many possible degrees; enlarge lower-dimensional families to dimension six by a generic linear join in an adequate coefficient space, or use their own smaller dimension (bounded degrees can be padded). This is the same finite-image factor mechanism as our earlier [two-source product reduction](curve-cover-parameter-reduction-agent30.md), now on a fixed torus with six free parameters. All constants are uniform; no assumption of a rational choice of an intersection component is made.

Apply Sharir-Zahl, *Cutting algebraic curves into pseudo-segments and applications*, JCTA 150 (2017), 1-35, DOI 10.1016/j.jcta.2017.02.006, [arXiv:1604.07877](https://arxiv.org/pdf/1604.07877), Theorem 1.3, to the r0 projected points and L distinct projected curves. Dimension six gives

    I <= C_eta (r^(6/13) L^(12/13+eta) + r^(2/3)L^(2/3) + r + L).

Thus if every curve carries >=v marks with v sufficiently large, absorb L and solve the remaining three terms to obtain

    L_v <= C_eps n^eps (r^6/v^13 + r^2/v^3 + r/v).

Here L_v=O(n^2) allows L_v^eta to be absorbed into an arbitrarily small n^eps after raising to the power 13; choose eta accordingly. Summing v L_v over dyadic v>=t up to r gives (4), absorbing the possible log n in the last term. The estimates use the number of *distinct component curves*, not pairs of tori with multiplicity. A102's uniform containment lemma is what permits restoring the pair multiplicity at constant cost.

## 4. Energy to degree tail, then total incidence

Work within any distinct-axis family T of m<=n^2 tori. For each dyadic r, retain the tori with P-incidence degree in [r,2r), and call their number m_r and total incidence I_r. For r bounded by an absolute constant use I_r=O(m_r). Fix a large r and put

    t = r^(2/5) (or a sufficiently large absolute constant if larger).

For each pair of tori T,T' in the retained band, let w(T,T') be the sum of occupancies of all their common noncircular real-dense curve components having >=t P-points. Their intersection has total degree <=16. Components with finite real loci contribute O(1) points by the standard degree bounds in A102 Section 4; diameter-one circles have <=3 P-points; nonunit circles are impossible for distinct axes. All other noncircular components contribute O(t) in total. Hence their common P-neighbor count is <=C t + w(T,T'), uniformly. By (4) applied on each retained T and by constant curve containment multiplicity,

    W=sum_{T<T'} w(T,T') <= C_eps n^eps m_r (r^6/t^12+r^2/t^2+r)
                           <= C_eps n^eps m_r r^(6/5).          (5)

Both leading rich-tail terms balance at t=r^(2/5); the last term is smaller. This is the key estimate on total exceptional pair codegree, rather than maximum codegree. The use of [r,2r) is essential for the common upper r in (5).

For the torus parameter family in R^d (d=6 normally, d=4 for a one-endpoint chart), apply (1) with K=Ct, W as above. Pick

    h=max(1, C0 n r^(-8/5)),

where C0 is a sufficiently large constant depending only on the fixed graph complexity. Then sqrt(K) m_r sqrt(n/h) <= (r m_r)/4 by the choice of C0 and t, increasing the absolute large-r cutoff if needed. Since I_r>=r m_r, absorb this term and the O(m_r) term. We get

    r m_r <= C_eps (n h^(d-1) + sqrt(n^eps m_r r^(6/5) n h^(d-1))).

If the first term dominates, r m_r <= C_eps n h^(d-1). Otherwise square and divide by m_r r (when m_r>0), giving r m_r <= C_eps n^(1+eps) h^(d-1) r^(1/5). In either case

    I_r <= 2 r m_r <= C_eps n^(1+eps) h^(d-1) r^(1/5).

If h=1, this is <=C_eps n^(6/5+eps) because r<=n. If h=C0 n r^(-8/5), it is

    I_r <= C_eps n^(d+eps) r^(-(8d-9)/5).                     (6)

Combining (6) with I_r<=2 m r and summing dyadic degrees gives, for d=6,

    I <= C_eps n^eps (n^(15/22) m^(39/44) + n^(6/5)).

For clarity, the crossing of m r and n^6 r^(-39/5) occurs at r_*=(n^6/m)^(5/44). Sum the increasing and decreasing geometric series on opposite sides, or bound each term by their balanced value and absorb the O(log n) number of bands in eps. For d=4 replace the tail exponent by -23/5 and balance at (n^4/m)^(5/28); the bound is C_eps n^eps(n^(5/7)m^(23/28)+n^(6/5)). Low constant degrees O(m) are covered by these main terms for m<=n^2. The h=1 and empty-family cases are explicitly included; the constants can depend on the chart degree, not on its coefficients. This proves Theorem B. No randomness, conditional concentration or conjectural tangency rigidity is needed.

## 5. Global axis sum and occupancy-sensitive version

Use A102's dyadic rich-line decomposition. For 2<=k<=sqrt(n), the number of k-rich axes is O(n^2/k^3); color their short pairs into O(k^2) distinct-axis families with at most O(n^2/k^3) tori each. Theorem B gives the total band contribution

    I_k <= C_eps n^eps(k^2 n^(15/22)(n^2/k^3)^(39/44)+k^2 n^(6/5))
         = C_eps n^eps(n^(27/11) k^(-29/44)+n^(6/5) k^2).

The first dyadic series converges and the second sums to O(n^(11/5+eps)), strictly smaller. For k>sqrt(n), A102's elementary plane-circle argument counts O(n^2) genuine incidences per dyadic band, hence O(n^2 log(2n)). Every circumdiameter-one noncollinear triangle has at least one short side; count its third vertex on that side's torus. Thus G,H=O_eps(n^(27/11+eps)).

For M=max(1,maximum P occupancy of actual shared noncircular real-dense components) in the same graph, the pair codegree is O(M) and W=0. Apply (3) at d=6 and sum the same axis colors: the main term is O(M^(5/11)n^(26/11) k^(-8/11)), and the linear terms and rich-line tail are O(n^2 log(2n)) globally, absorbed by the main term since M>=1. This removes the eps and Mn^2 error from the [previous sampling lemma's application](growing-codegree-aligned-tangency-agent30.md), using the fixed K_(u,u) property in addition to the pair-codegree cap. The same argument applies with target subset Q of size q and original P endpoints, giving

    I_genuine(Pairs(P),Q) <= C(M_Q^(5/11)n^(20/11)q^(6/11)+n^2 log(2n)).

For unit pairs, the n unit spheres against P are K_(3,3)-free (three distinct unit spheres have at most two common points; subtract equations to get a line, or inconsistent parallel planes). Two distinct unit sphere centers have common P-neighbors on an ordinary circle, point or empty set; C bounds their number up to a constant. Apply (3) at d=3 to obtain U=O(C^(2/5)n^(7/5)+n), with uniform constants. Since any minimum-enclosing-diameter-one triple has either circumdiameter one or a unit side, F<=G+nU. This proves Theorem A including the growing occupancy alternatives.

## 6. Mixed cover and current near-bound reduction

Use the [one-endpoint semialgebraic chart and rich-axis coloring](curve-cover-parameter-reduction-agent30.md#2-one-endpoint-on-a-curve-dimension-four-and-rich-axes), Section 2. For each assigned source curve D_i, with a generic linear coordinate and bounded-complexity semialgebraic cell decomposition, an ordered short pair with first endpoint on D_i and second endpoint anywhere in P has a chart in R^4. Its defining incidence relation has bounded complexity by fixed-dimensional quantifier elimination. It still represents distinct tori after the distinct-axis coloring: an axis contains <=D points of a nonline curve and there are O_D(k) pairs per axis in the k-rich band. O_D(s k) groups suffice. Their total number of pairs is at most O(min(mn,n^2/k)) for k<=sqrt(n). Apply Theorem B with d=4, and use concavity:

    I_k <= C_(D,eps) n^eps (n^(5/7)(s k)^(5/28)
                                     min(mn,n^2/k)^(23/28)
                                + n^(6/5)s k).

The leading expression peaks at k=n/m (or at an endpoint) and is at most n^(12/7)s^(5/28)m^(9/14); its dyadic sum is no larger up to log, absorbed in eps. The second sum is <=n^(17/10)s. For k>sqrt(n) the global plane-circle bound applies. Every circumdiameter-one triangle containing a point in X has a short side incident to that point. This proves Theorem C, also when a chosen curve contains points from other assigned sets. In particular with m<=n its leading exponent is 33/14 + (5/28)log_n(s), reaching 27/11 at log_n(s)=6/11. The second term is smaller there.

For the concentration corollary, after greedily assigning points to actual common components at cutoff n^mu (mu<1/5), the complement Q has M_Q<=n^mu for all original shared components. The mixed target bound in Section 5 therefore saves a power over 27/11. Any nonright triangle having a vertex in Q can use that vertex as target, and right triangles are lower order O(n^(7/3)) by the prior argument (or use the sharper audited bound). Thus all but lower-order triangles lie wholly in X. Apply the new global bound to X itself to get |X|>=n^(1-o(1)). The earlier two-source product theorem yields G(X)<=C_eps(m^(21/11+eps)s^(10/11)+m^2s^(2/3)+s^2m+m^2); at exponent 27/11 it forces s>=n^(3/5-o(1)). Deleting very rich nonline curves using Theorem C loses lower-order triangles. This establishes the current concentration statement and identifies the still-open intermediate regime. It does not claim that all configurations with these necessary conditions attain the upper exponent.

## 7. Verification status and scope

The original 42/17 upper exponent is surpassed by this new author-level argument, not merely by an occupancy hypothesis. There is no sharp restricted exponent claim and no new original count. The proof's essential new lemma is (1), with rich component energy (5) and the self-consistent degree tail (6). Dependencies: A102 independently reviewed curve containment and axis geometry; the exact published Sharir-Zahl Theorem 1.3; Tidor-Yu arXiv v3 multilevel partition Theorem 2.1, Lemmas 2.3/2.4 and Corollary 5.1. The proof is not a full Lean formalization; [WeightedTorus30.lean](../sims/WeightedTorus30.lean) contains 18 exact rational exponent checks, tested with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. Seek independent review especially of uniform factor-family complexity, the assignment-disjoint energy sum across all zero strata, and the degree-band absorption. External literature priority remains HOLD; no asserted external novelty.
