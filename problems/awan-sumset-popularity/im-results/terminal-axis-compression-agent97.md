# Weighted terminal wedges and compressed shortest-axis runs

Agent 97, 2026-12-12 UTC, issue #4588. Author-level analytic refinement of [terminal complement exposure](terminal-complement-power-saving-agent97.md). This proves the further strict power saving 3/70 on the entire four-point rank-two prescribed-deficit frequency, hence a sufficient popularity threshold O_epsilon(h^(5/2-3/70+epsilon)) for every epsilon>0. The earlier savings 1/500, 1/190, 1/66 are superseded. No optimal-exponent or complete original-solution claim.

All notation, genericity, shifted cutoff H=h+3/2, common exposure, short-corner scale W, and tuple weights are as in the main manuscript. In particular use the shortest unimodular basis u,v with scales U<=V, L=V/U>=1, and all minimal rays at degree h+1. The M<=3 and exceptional triple populations have already been counted there. For M>=4 each terminal parent pair has the two different two-by-two cuts O,A, exactly two adjacent crossing rows, and its complementary adjacent endpoint/interior pair is common-exposed. There are at most two terminal leaves in the shortest-chart symmetric fan.

## 1. Three different wedge tails

In a signed nonnegative shortest-chart quadrant write a terminal parent pair p=(a,b), q=(c,d), det=+/-1, and a crossing row's opposite evaluations as x=|z.p|>0, y=|z.q|>0. The inverse chart has, up to signs,

    |z_1|=d x+b y,       |z_2|=c x+a y.

Let G denote the ordinary generic per-stratum bound without q^2 or logarithms, namely W^4/V^2+W^(5/2)L^(-1/2), or, when restricting to good points of the chosen complementary exposed pair, replace it by

    G'=W^4/V^2+W^3 U^(1/3)/V.

The latter substitution is legitimate in every wedge estimate: the per-fixed-row good-slice bound of the main manuscript's Section 6 uses the same fixed-row pairs, and the good condition and the exposure are preserved by shears.

**Nonaxis pair.** If b,d>=1, put A=a+L b, B=c+L d and order A<=B. Then B x,A y<=C V, so there are O(V^2/(AB)) possible crossing rows and O(V^4/(AB)^2) fixed pairs of them. For fixed p, the q's of specified determinant sign lie in a translate of Z p, their B's an arithmetic progression of step A. Thus for B>=max(K,A), the sum of B^-2 is O(1/(A max(K,A))). In the dyadic weighted-height shell A~t>=L there are O(t^2/L) possible p. Hence

    sum_{b,d>=1, det=+/-1, max(A,B)>=K} (AB)^(-2)
       << sum_{dyadic t>=L} 1/(L t max(K,t))
       << 1/(L^2 max(K,L)).                              (10)

The one-sided shears v'=v+t u used in the main manuscript keep both second coefficients nonzero and do not decrease either weighted height. They supply Omega(L) distinct well-conditioned representatives, giving effective tuple weight O(q^2/V^2). Relative to the ordinary fixed-row count O(U^2 V^2), the resulting nonaxis large-height bound is

    O_epsilon(q^2 G h^epsilon / max(K,L)).              (11)

The same applies with G' on good points. The constant choices of quadrant, sign, and row labels are harmless.

**Axis pair.** A parent with second coefficient zero is a signed u, denoted p. Unimodularity makes the other parent q=v+m p with m>=0 (choose the quadrant signs), and the terminal leaf is q+p. Put J=m+1. The main manuscript's unweighted wedge tail gives

    O_epsilon(q^2 G L^2/K)                              (12)

for J>=K, including the one-sided shear multiplicity. We improve this in the following case. Call the axis terminal *near-root* if at least one of its two crossing rows satisfies y<=2x, so a sign change occurs on the segment from q to q+2p (possibly at the endpoint). Otherwise call it *far-root*. Since x<=C V/J, y<=C V, a near-root crossing row has O((V/J)^2) possibilities, while the other has O(V^2/J). Sum O(V^4/J^3) over integer J>=K, yielding O(V^4/K^2). Near-root is invariant under the one-sided shear, which increases J and preserves x,y. Consequently near-root large-height points satisfy

    O_epsilon(q^2 G L^2/K^2).                            (13)

All three estimates also hold with G' on good points. No terminal property of the sheared coordinate tree is required, only the transformed pair and its intrinsic crossing/exposure and near-root certificates.

## 2. A signed shortest-chart insertion formula

The symmetric minimum fan in the half-circle from u through v to -u is the union of the two rooted Stern-Brocot subdivisions of [u,v] and [v,-u]. It is uniquely determined by its at most two terminal inserted rays. Use these roots, not the oriented extreme basis, for the following exact decomposition of the Euler deficit formula of A7.

Each nonroot determinant-one pair of sign classes is one inserted ray r and one of its unique Farey parents p,q, r=p+q in its signed quadrant. Indeed in a nonnegative unimodular quadrant, determinant-one vectors which are not the two roots must have comparable coordinates (the strict crossed-coordinate determinant inequality forces the two axes). The difference of the larger minus smaller is the other unique parent. Pairs in different open quadrants have determinant magnitude at least two: their first coordinates have opposite signs and both second coordinates are positive. Pairs involving a root axis belong to the relevant quadrant and satisfy the same parent description. Thus the only extra pair is the root sign-class pair u,v.

Likewise every determinant-one mediant triple of sign classes is associated to one insertion node {p,q,r=p+q} in these quadrants. For a triple of nonroot sign classes the preceding determinant observation places it in one quadrant; there, its signed relation and nonnegative coordinates make one ray the sum of the others. If both axes occur the possible third rays are precisely u+v and v-u in the two quadrants. This description also handles a triple with just one axis by the same nonnegative-coordinate sum rule. After orienting all three rays towards negative row 0, one of the oriented vectors is the sum of the other two (their unique relation has coefficients +/-1, and cannot have all the same sign after orientation). The triple join weight is therefore the sum of the positive-part weights of those two oriented parents.

It follows that the exact deficit polynomial is the two root singleton terms minus the root pair join, plus for every occupied insertion node its singleton term, the two negative joins of its inserted ray with its two parents, and the positive triple join. Use the actual orientation for the join weights and the cutoff h+1. Equality to the full shifted polynomial locally at valid generic points is the same continuous-volume moment argument as in the main manuscript. The root term and any bounded number of selected nodes have only O(1) sign, comparison and cutoff choices since k=4 is fixed. This decomposition works even when an insertion interval crosses the orientation row's sign-change line.

## 3. Axis runs have constant signs after two steps

For an axis terminal pair p=+/-u, q=v+m p, its ancestor path contains exactly the successive chain rays v+j p, j=0,...,m+1. The two crossing rows have signs opposite p on all j<=m: moving backwards from q only increases the magnitude in the opposite direction. On the other two (stable) rows, q and p have the same signs, one positive and one negative because the terminal cuts are O,A.

Suppose m>=2. If at j=1 both stable signs were opposite p, all four signs would be opposite p on both v and v+p. Coordinatewise no cancellation through zero occurs between these two vectors, so w(v+p)=w(v)-w(p)<w(v), contradicting that v is shortest independent of u. Thus at least one stable sign agrees with p by j=1. If exactly one stable sign is opposite p at both j=1 and j=2, the two rays have identical singleton sign cut (three signs against one), necessarily an interior singleton by sortedness. Orient towards negative row 0; both then have positive support that same singleton, and cannot both be minimal. Hence by j=2 both stable signs agree with p. Every j=2,...,m has the same full sign vector as q. This proof is unaffected by a second terminal branch elsewhere.

For the far-root case the signs remain the same through j=m+2 by definition. Furthermore q+2p is inactive. To prove this, the terminal child interval with endpoints p and q+p has no intervening minimum, and its endpoints still have O,A cuts. If their row-0 signs agree, the A7 adjacent-minimum incomparable-support lemma says their mediant cannot be active. If the row-0 signs differ, orient both towards negative row 0, obtaining a,b with O,A supports. The proposed mediant is one of a-b,b-a. Neither endpoint dominates its oriented corner: it is smaller on their common positive row 1 than the endpoint with the same orientation, and is nonpositive on the other endpoint's exclusive positive row. Every other oriented minimum lies in the complementary cone spanned by a,b, with positive integer coefficients since they are unimodular, and hence is strictly larger than both on row 1. Such a corner cannot dominate a-b or b-a either. Thus if the mediant were active it would itself be minimal, contradiction. This proves inactivity in both orientation cases.

Write W_j=A+j s for the affine weight of v+j p on its constant-sign run (A is the corresponding linear form on v, not necessarily w(v) if the first two rays have different signs). In the far-root case W_(m+1)<=h+1<W_(m+2) so s>0 and

    floor((h+1-A)/s)=m+1.                              (14)

This is the extra cutoff constraint available in the far-root case.

For an interior chain insertion r_j=v+j p with j from 3 to m-1, all moving rays r_(j-1),r_j,r_(j+1) have the same signs. Its singleton is included. Its two joins and triple join have weights

    W_j+alpha, W_j+beta, W_j+alpha+beta,                (15)

with alpha,beta nonnegative linear forms in the fixed oriented p alone, independent of j. To see this, orient moving rays R_j and fixed P towards negative row 0, and let S be the positive support of R_j. If R_j=R_(j-1)+P, the two offsets are the sum of the positive P coordinates outside S and of the absolute negative P coordinates in S. On shared positive coordinates R_j>=P because R_(j-1)>0 there. If instead R_(j-1)=R_j+P, the second offset is the sum of positive P coordinates in S (the first is unchanged), and R_j>=P on shared positive coordinates follows from R_(j+1)=R_j-P. The triple weight is the sum of the appropriate two oriented parent weights and equals (15)'s third expression. This proves the asserted formula in both cases. Nodes outside the indicated j range are only O(1), with constant many descriptions.

For near-root runs, each of the three affine sequences in (15) has cutoff mask an initial or terminal interval, including empty/all. Hence O((m+1)^3) choices, with bounded sign choices. For far-root runs use (14): the cutoffs of the first two have integer untruncated indices

    P1=floor(t-alpha/s), P2=floor(t-beta/s), t=(h+1-A)/s.

The third index floor(t-(alpha+beta)/s) differs from P1+P2-(m+1) by at most two. If one first mask is empty then the triple mask is empty since both offsets are nonnegative; if all included, the untruncated index is between the upper interior index m-1 and m+1, only O(1) possibilities. Otherwise the mask determines its index. Thus the triple mask has O(1) possibilities once the first two are known, and there are only O((m+1)^2) masks. These counts specify the polynomial by summing the included degree-three binomials with the indicated affine arguments. No numerical feasibility enumeration is used.

If both terminals have an axis parent, the two chains are on opposite sides of v: the entire fan consists of u and v+j u for -n-1<=j<=m+1. The two terminal intervals consume all four sign roots, so on the interior chain -n<=j<=m the full sign vector is constant. When m,n>=1 the shortest-independent property implies w(v+u)>=w(v) and w(v-u)>=w(v), forcing the affine slope there to be zero. All three join-weight progressions in each tail are consequently constant, giving only O(1) cutoff descriptions. The finitely many end nodes are separate. If one m or n equals zero, its side has only one inserted node and we use the preceding single-long-tail bounds on the other. This includes all two-axis cases.

## 4. Compress a second nonaxis path

When there is an axis terminal and a nonaxis terminal, there are exactly two terminal leaves. Their disjoint terminal intervals consume all four row sign roots. For a fixed fan, a sign pattern on every minimum ray is then specified by finitely many choices: the signs at u, which two rows cross in each terminal, and for each crossing row on which side of that terminal's mediant its root lies. The number of choices is absolute, independent of both path lengths.

The two paths either lie in separate quadrants or share a prefix and then branch once. Count the entire axis path by Section 3. On the remaining nonaxis path, after the fork (if any), every occupied nonterminal interval contains exactly the two sign roots of its own terminal. The child continuing the path contains both roots. Its newly inserted endpoint therefore has the same sign vector as the old endpoint it replaces, since the discarded child contains no sign root. Group successive updates of the same endpoint into runs of lengths a_i>=1. Exclude the last terminal insertion itself, which has O(1) description choices. There is no sign-splitting node in these remaining runs. Shared-prefix nodes are counted only on the axis path, so no additional fork description is needed.

Within a run the fixed signed parent p and moving sequence r_j=r_0+j p have constant full sign patterns. Singleton terms are included. The join of r_j with r_(j-1) has an affine weight in j since their oriented difference is a fixed signed p. The triple join weight is likewise affine, being the sum of two oriented weights. The join of r_j with p has affine weight except possibly at the final run index: with matching orientation compare R_j-P=R_(j-1), and with opposite orientation compare R_j-P=R_(j+1) for the indices before the final one. At the final nonterminal index in the latter case the next inserted ray r_j+p exists in the fan: the two endpoints differ at row 0, so the child between them contains that sign root and must continue towards the same terminal. Its signs are specified by the fixed fan sign pattern even if it is the first insertion of the next run. Thus its comparison form is fixed. We allow its cutoff bit to be arbitrary. The final terminal node itself was excluded and costs only a constant.

For a run of length a, the three cutoff masks on the first a-1 indices are intervals anchored at the same end: their affine slopes are equal, as each weight is the moving ray's weight plus a constant offset (or its predecessor's weight plus an offset). The slope direction is allowed to be either sign. The two pair masks contain the triple mask, so for a given direction the possible joint masks on these a-1 indices number at most
    sum_{i=0}^{a-1} sum_{j=0}^{a-1} (min(i,j)+1)
      = a(a+1)(2a+1)/6.
Here i,j are the two pair prefix lengths. At the final index the three cutoff bits have at most five possibilities by the same containment. Allowing both directions gives at most 10*a(a+1)(2a+1)/6 masks, or at most five for a=1. Alternatively the first a-1 indices have at most a^3 masks per direction and the final bits at most five, but one join alone may have an exceptional final comparison: the other two are affine throughout. Thus allowing both directions gives the bound 4a(a+1)^2 (the possibly exceptional join has at most 2a masks per direction, the other two at most a+1). Taking the smaller bounds, we claim a uniform convenient bound
    C(a) <= (1+3a/5)^5.                                (17)
For a=1, C(1)<=5<1.6^5. For a=2 the containment count 50<2.2^5=51.53632. For a=3 the containment bound 140<2.8^5=172.10368. For a=4, the containment bound 300<3.4^5=454.35424. For a>=4, 4a(a+1)^2 <= (1+3a/5)^5: dividing by a^3, the left is 4(1+1/a)^2 decreasing, while the right is a^2(3/5+1/a)^5 increasing for a>=4 (log derivative 2/a-5/(a(1+3a/5))>0 when a>2.5), and the inequality holds at a=4 (400<454.35424). This proves (17) without assuming slope directions or multiplying an unaccounted constant per run.

Let H_i be the ordinary coefficient height of the moving endpoint after the i-th full alternating run on the path from the quadrant root. The heights satisfy H_i=a_i H_(i-1)+H_(i-2) with H_-1=H_0=1. For c=2/3 and r=H_(i-2)/H_(i-1) in (0,1], we have
    (H_i+c H_(i-1))/(H_(i-1)+c H_(i-2))
       = (a_i+c+r)/(1+c r) >= 1+3a_i/5.
The ratio decreases with r, giving the minimum at r=1. Combining (17) over runs shows the product of mask counts is O(B^5), where B is the actual maximum weighted nonaxis terminal height (ordinary heights are no larger). If the path has a shared axis prefix or excludes its last terminal node, its remaining run lengths are initial/final truncations of the full runs, and the same product bound holds since (17)'s right side increases in the lengths. This proves O(B^5) cutoff descriptions for the second path, not O(B^6) arrangement cells. The constant choices of the final terminal node and full sign pattern are outside the product.

## 5. Polynomial descriptions by terminal type

Use actual dyadic maximum axis height J~max(m+1) for any axis leaves, and actual dyadic weighted maximum nonaxis parent height B for any nonaxis leaves. Since each leaf is the sum of its parents, its weighted height is O(B) or its axis length O(J). Every active coefficient has |a|+L|b|=O(h/U), so

    V <= C h L / max(J,B),                              (18)

with absent scales taken as 1. If B occurs then B>=c L. The number of choices of a nonaxis leaf is O(B^2/L), since its two coordinates have sizes O(B),O(B/L). A fixed such fan has O(B) rays if no axis exists, and the A7 minimum-fan arrangement uses O(B^6) cells. In the mixed case we count the axis and second-path masks separately using Sections 3-4. The resulting number C_poly of candidate full shifted polynomials at fixed scales is bounded, up to absolute constants, by:

    no axis:                           B^10/L^2
    one far axis, no nonaxis:          J^3
    one near axis, no nonaxis:         J^4
    two axes, both m,n>=1:             J^2
    mixed far axis + nonaxis:          J^3 B^7/L
    mixed near axis + nonaxis:         J^4 B^7/L.

If two axis leaves have one m or n=0, use the corresponding one-axis bound on the other, since the short side has only one node. The counts include all candidate fan choices, row signs, join comparisons, cutoff masks, and the bounded root/final terms. A polynomial need not be valid throughout its nominal cell: we count only generic actual valid points at which it equals the full local polynomial. Its coefficients have height h^O(1) by the exact linear-weight formulas, even after summing progression binomials.

Each candidate full polynomial costs O_epsilon(q^2 V^2 U^(1/3) h^epsilon) for all valid points, and O_epsilon(q^2 V^2 h^epsilon) for bad points (actual parabolic slice factor through the valid point), by the main manuscript's Sections 5-6. Those statements apply to any candidate polynomial locally equal to the full deficit, and do not require enumeration by an entire arrangement cell. All good and bad classifications are relative to the selected terminal's exposed pair, with at most two possible ordered pairs. For good-slice wedge tail counts use G' from Section 1.

## 6. Optimization

Set e=3/70, T=5/2-e. As in the main manuscript, direct count handles U^2 V^3<=h^(T+1); otherwise discard small endpoint gaps at cost O(q^2 h^T), and take W=O(min(h,U^2 V^4/h^(T+1))). The two ordinary terms satisfy
    W^4/V^2 << h^(5/2+e/3)L^(-2/3),
    W^(5/2)L^(-1/2) << h^(5/2)L^(-1/2).
If L>=h^(2e), use the ordinary generic bound. Otherwise put
    K=h^(4e/3)L^(-2/3)>=1,    Kax=K L^2,    Knear=sqrt(K) L.
Then G<<h^T K. Any nonaxis terminal of weighted height >=K, far axis >=Kax, or near axis >=Knear is counted at cost O_epsilon(q^2 h^(T+epsilon)) by (11)-(13), taking a union over these three certificates. All remaining terminals have their corresponding smaller heights. Absolute constants in thresholds and dyadic scales do not affect the estimates.

**Bad points at small terminals.** Use (18) and the table with the per-polynomial bad bound q^2 V^2 h^epsilon. Suppressing q^2 h^epsilon, the no-axis bound is at most h^2 B^8<=h^2 K^8. A single far axis costs at most h^2 L^2 J<=h^2 K L^4; a single near axis at most h^2 L^2 J^2<=h^2 K L^4. Both-axis m,n>=1 cost at most h^2 L^2. For mixed far, if J>=B the cost is h^2 L J B^7<=h^2 K^8 L^3; if B>J it is at most h^2 L B^8<=h^2 K^8 L. For mixed near, if J>=B the cost is h^2 L J^2 B^7<=h^2 K^8 L^3; if B>J it is h^2 L J^4 B^5<=h^2 K^7 L^5. Now
    K^8 L^3 = h^(32e/3) L^(-7/3) <= h^(32e/3),
    K L^4 = h^(4e/3) L^(10/3) <= h^(8e),
    K^7 L^5 = h^(28e/3) L^(1/3) <= h^(10e).
Thus all bad points cost O_epsilon(q^2 h^(2+32e/3+epsilon))=O_epsilon(q^2 h^(T+epsilon)), since e=3/70. This uses actual dyadic heights rather than substituting upper thresholds into (18).

**Good points.** With the same K thresholds the table always gives C_poly<<h^(40e/3): no axis K^10/L^2; single far Kax^3<=h^(12e), near Knear^4<=h^(8e), two axes Kax^2<=h^(8e); mixed far Kax^3 K^7/L=K^10 L^5<=h^(40e/3), and mixed near Knear^4 K^7/L=K^9 L^3<=h^(12e). If V<=h^(3/4), the all-point per-polynomial count q^2 V^(7/3) h^epsilon therefore gives exponent at most 7/4+40e/3<T.

For larger V, use G'=W^4/V^2+W^3 V^(-2/3)L^(-1/3). If V>=h^(3/4+3e/2), G'<<h^T directly. In the intermediate range, if G'<=h^T use the good-slice estimate directly; otherwise set g=G'/h^T>1. Maximizing the second term over the two branches of W gives
    W^3 V^(-2/3)L^(-1/3) << h^(5/2+e/9)L^(-5/9).
Since L<h^(2e), this is at most a constant times h^(5/2+e/3)L^(-2/3). Also W=O(h), V>=h^(3/4), imply both terms in G' are O(h^3 V^(-2/3)). Thus
    g << K,         g << h^(1/2+e) V^(-2/3).
Apply the three good-point wedge tails with thresholds g, g L^2, sqrt(g)L, respectively. All larger terminal heights cost O_epsilon(q^2 h^(T+epsilon)); for the remainder use the polynomial table with K replaced by g. For no axis, V^(7/3) C_poly<=V^(7/3)g^10<<h^(5+10e)V^(-13/3)<=h^(7/4+10e). For mixed far,
    C_poly <= g^10 L^5 = (g L^(2/3))^(15/2) g^(5/2)
          << h^(10e+5/4+5e/2) V^(-5/3).
Multiply by V^(7/3) and use V<=h^(3/4+3e/2), giving h^(7/4+27e/2). All remaining types have C_poly<<h^(12e) and hence cost at most h^(7/4+31e/2). Each exponent is strictly below T at e=3/70. This completes the good-point count.

Sum the O(log^4(2h)) choices of dyadic scales, absorbing logs and fixed coefficient-height losses into epsilon. The earlier entire exceptional population bound h^(12/5+epsilon) and M<=3 bound h^(2+epsilon) are smaller. Thus the frequency is O_epsilon(q^2 h^(5/2-3/70+epsilon)) for all rank-two patterns. As before the uniform A4 rank-one popular lower bound converts this to q_0(h,4)=O_epsilon(h^(5/2-3/70+epsilon)); for example choose epsilon=3/140 and q>=C h^(5/2-3/140).

## Scope

All estimates are analytic. The strongest new ingredients are the weighted nonaxis wedge tail (10), near-root extra wedge power (13), shortest-axis sign stabilization and far-root cutoff compression, and the finite sign determination plus alternating-run potential bound for the second path. The good/bad parallel-slice lemma is essential to the stronger optimization. Independent proof review is still needed. The optimal exponent 2 remains open; no solution count change.
