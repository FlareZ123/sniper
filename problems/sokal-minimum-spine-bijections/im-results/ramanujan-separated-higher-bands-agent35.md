# All-rank higher root-degree bands at separated time indices

Agent35, 2026-12-03, issue #1247. New analytic partial theorem; independent review and external priority pending. The full independent-variable natural affine HTP conjecture is not resolved.

## Statement

Let (g_h) be nonnegative-coefficient polynomials satisfying the sandwich inequalities

    g_(h+1)/(h+2) >= g_h/(h+1),
    g_h/h >= g_(h+1)/(h+1)       (h>=1),

where inequalities are coefficientwise. Put (Q=Delta B_z(I-L_g)^{-1}), with the upper shift Delta, lower Pascal B_z, lower weighted shift L_g, and v_x=(1,x,x^2,...). Write O_(h,t)=(Q^t v_x)_h for t>=0.

**Theorem (strengthened linear gap bound, see Section 8).** For any integer d>=1, every minor of O of any rank and arbitrary increasing row indices has nonnegative coefficients through degree d in x, jointly in z and the parameters in g, provided its increasing time list has consecutive gaps at least G(d)=4d-2. Sections 1–5 give an initial weaker quadratic bound; Section 8 sharpens it. For d=2, G=4 suffices. For d=1 the earlier [all-gap sandwich theorem](ramanujan-token-sandwich-agent15.md) is stronger.

Consequently any original Ramanujan Hankel minor of order r whose minimum moment index is positive, and whose row or column list has consecutive gaps at least G(d), has its x^r through x^(r+d) coefficients nonnegative. For d=2 this holds with gaps at least four. In particular g_h=u h+v(h+1) satisfies the hypotheses jointly in u,v,z; the natural affine g_h=a(h+1) is included. This is an all-rank theorem for each degree, with a linear gap bound independent of rank and the row indices. It does not cover the F_0 corner in higher bands.

## 1. Signed exit families

Use the positive factorial normalization from [Agent15's sandwich theorem](ramanujan-token-sandwich-agent15.md), with D_hh=(h+1)!, d_h=g_h/(h+1), Lambda_hh=h+1. The normalized transition is

    D^(-1) Q D = Delta exp(zS) Lambda H,
    H=(I-L_d)^(-1).

Approximate exp(zS) by (I+(z/N)S)^N, with N a positive integer. Its network consists at each step of an up-one phase, N down-or-stay microsteps (down weight z/N), a diagonal phase of weight h+1 at height h, and a downward-interval H phase with edge h->h-1 of weight d_h. In H, successive intervals [l_i,k_i] are disjoint exactly when k_i<l_(i+1). All phases preserve the order of disjoint paths. Each endpoint at height j contributes x^j/(j+1)!; this is exactly D^(-1)v_x. All relevant heights and lengths are finite for fixed row and time lists.

For a minor of the right output, expand multilinearly in these endpoint heights and apply Lindstrom-Gessel-Viennot to each choice of sinks (at the selected time boundaries). Thus [x^k] of the normalized minor is the signed sum of weights of vertex-disjoint families whose endpoint heights have sum k, with endpoint factors 1/(j+1)!. This also holds with time zero, using length-zero paths; one can append private sink leaves or apply LGV directly to the distinct endpoint vertices. Signs are those of the permutation from increasing source heights to increasing sink times. Unlike the constant coefficient, this need not be the identity permutation.

Immediately before each exit, let its rank be the number of active paths strictly below the exiting one. The total inversion count of the sink permutation equals the sum of exit ranks: a lower path still active at the exit is exactly an inverted source pair. The exit rank is at most its endpoint height, because all active heights are distinct nonnegative integers. Hence a family of degree k has at most k inversions.

We pair every negative family (odd inversion count) to a positive one, possibly with nonzero even inversion count. The pairing is not required to be injective without marks; its multiplicity and weight are bounded below.

## 2. Remove one inversion by consecutive unit lifts

In a negative family choose the first exit that is not the lowest active path. At that time t, the exiting path ends at height j, and its immediately lower active neighbor continues from height h<j. Set delta=j-h (1<=delta<=k). Preserve all geometric paths up through time t, but exchange which of those two prefixes is to exit: the lower prefix exits at h, while the upper prefix will continue from j. The other surviving paths are unchanged. The old lower continuation starts at h and must be raised to j.

Consider the future suffix after the old exit, with its remaining path identities and fixed future sink times. Raise the starting height of the old lower continuation by one and propagate a single token through that suffix; repeat delta times successively. Every intermediate starting height h+q (q<=delta) is free, since the old upper path exited at j and the next surviving path starts strictly above j. The intermediate suffixes need not match the fixed prefix until all delta lifts are completed. Each is a valid disjoint future family on its own.

The single-unit rules are the local collision rules of [Agent15](ramanujan-affine-token-agent15.md), used here for arbitrary exit ranks and endpoint heights, without any extra final descent:

* At an up phase raise the carrier along with its original up edge.
* At a down-or-stay microstep try to translate the carrier's original edge. If its raised output collides with the immediately higher output, the carrier originally stayed and the higher path descended from two units above. Transfer the token to that higher path by interchanging the stay/down roles, continuing through the entire consecutive descending chain if necessary. Exactly one output is raised relative to the original, and the total number of down edges is unchanged.
* The diagonal factor for the raised carrier at original height b changes from b+1 to b+2.
* In H translate its interval [l,b] to [l+1,b+1] if disjoint. Otherwise the next higher interval [l',b'] has l'=b+1, and strict input heights after the raise force b'>=l'+1. Use [l,b+1] and [l'+1,b'] instead, transferring the token upward. All other intervals remain disjoint. The total number of H descents is unchanged.
* If the carrier exits at a sink boundary, **retain its raised endpoint** and terminate the token, recording that sink as a mark. Otherwise continue. A token must exit by the final sink.

The same rules work if another path, above or below the carrier, exits at an intermediate boundary: its endpoint is unchanged unless it receives the token at that step. There is no requirement that an exit be the bottom path.

After delta lifts, the suffix starts at precisely the old upper exit height j, so attach it to the upper prefix; the lower prefix now exits at h. All phases of the final image are disjoint. The early endpoint decreased by delta and the future endpoints gained delta in total, so degree k is unchanged. The early exit rank decreased by one. Every later exit rank is unchanged: local lifts preserve order, and the continued upper prefix occupies the place of the old lower path among the remaining paths. All earlier exits were unchanged. Thus the inversion count decreased by exactly one, reversing the sign. Record the ordered list of delta marked future sinks; repetitions are allowed.

## 3. Marked inverse, including multiple overlapping lifts

A single unit lift has a deterministic phase-by-phase inverse on its image. At a microstep, consider the output carrier. In the modified input, take the maximal backward chain of consecutive input heights ending at this carrier. Its bottom path is the original input carrier. Indeed a no-transfer raise leaves an input gap of at least two immediately below its carrier; a cascade gives precisely a consecutive input chain from the raised input carrier through the final output carrier, still with a gap of at least two immediately below that chain. Lower that input by one and the output carrier by one, recovering the original edges. At H, try lowering both endpoints of the carrier's modified interval. If its lowered output meets the preceding modified interval's input, a transfer occurred: lower the preceding interval's upper endpoint by one and the carrier's lower endpoint by one, and continue the reverse trace on the preceding interval. Otherwise the translated interval was the only change. Up and diagonal phases reverse directly. These inverses do not use endpoint weights.

For multiple lifts, the ordered marks identify the final output carrier of each successive unit lift, even if several terminate at the same sink. Sweep backward in time, activating a reverse token at its marked exit. At a phase, undo the active lifts in reverse lift order, obtaining the input carrier of each and the geometry of the preceding intermediate family. In particular, if some unit lift terminated at an earlier time than another, it is simply inactive on the later phases. The intermediate families for each lift are well-defined since the forward operation was a composition of whole-suffix unit lifts. They use the same path identities and exit times on the suffix. Thus each local inverse uses exactly its own intermediate input/output geometry.

It remains to identify the unknown source time t, rather than charge all possible times as separate marks. At every boundary of the reverse sweep, restore also the path exiting at that time, if any, before testing the lowered outputs. For all boundaries strictly after t the fully reversed geometry, including the path exiting there, is the original disjoint geometry; no output collision can occur. At t all delta reverse tokens are active on the same continuing path, and undoing them lowers its boundary height from j to h. The path that exits there in the image is at h. This is a collision at the output boundary, uniquely identifying t, both paths, and the original height j. Stop *before* reversing any phase of the prefix. Exchange the two prefix exit assignments, restoring the old upper path ending at j and the lower continuation at h. The recovered original suffix already agrees with that lower prefix. At t=0 the same boundary test works, with no preceding phase.

Hence an image together with its ordered marks has at most one preimage; the inverse only needs to be defined on actual marked images. In particular there is no multiplicity factor depending on rank or time range. This deals with the overlap of multiple tokens by inverting their composition, rather than assuming independent one-token injections. A candidate marked image not satisfying the reverse rules can simply have no preimage.

## 4. Coefficientwise gain per unit

In the translated H case all descent factors d_b are replaced by factors at the next height, each at least its original by the first sandwich inequality. The combined diagonal/H gain is at least (b+2)/(b+1). In the transfer case the changed factors obey

    ((b+2)/(b+1)) d_(b+1)
       = g_(b+1)/(b+1)
       >= g_(b+2)/(b+2)
       = ((b+3)/(b+2)) d_(b+2).

Thus, coefficientwise, the combined gain is at least (b+epsilon+2)/(b+epsilon+1), where epsilon=1 for H transfer and 0 otherwise. All other factors are common; microstep weights are unchanged. These comparisons multiply without division by polynomials, including when a weight is zero.

In one lift, let h_0 be the original carrier's starting height, K its number of unit upward transfers (count every member of a microstep cascade), and L its number of complete time steps to its marked exit. At relative step s, b+epsilon<=h_0+s+K: ordinary down moves cannot increase height, compulsory up increases by one, and each transfer increases the tracked original height by at most one. Therefore the path-weight gain, before endpoint factors, is at least

    product_(s=1)^L (h_0+s+K+2)/(h_0+s+K+1)
      = 1+L/(h_0+K+2).                                           (1)

Suppose consecutive sink times differ by at least G. Each intermediate suffix has total endpoint degree <=k<=d after including the decreased early endpoint; every exit rank in it is at most d. At the final marked exit the carrier has rank at most d. A transfer increases the carrier rank among active paths by exactly one. The only possible rank decreases come from exits of paths below it. There are at most L/G-1 intervening exits before the marked exit, since the source itself is at a sink time. Thus

    K <= L/G-1+d,       h_0 <= j-1 <= d-1,       L>=G.

This holds for every intermediate unit lift, even with nonbottom exits. By (1) the gain is uniformly at least

    A = 1+G/(2d+1),

since h_0+K+2<=L/G+2d. The delta successive gains are therefore at least A^delta.

## 5. Pay all negative families using the positive image weights

Fix one positive image with endpoint heights e_i of sum k<=d. A delta-lift preimage is determined by the ordered list of delta marks, and any marked sink has e_i>=1. Let m_i count the marks at sink i. The endpoint factor of the original divided by that of the image is exactly

    (h+1)!/(h+delta+1)! * product_(marked sinks i) (e_i+1)!/(e_i-m_i+1)!

and at most product_(marks i)(e_i+1)/(delta+1)!. The decreased early endpoint and the future marked endpoints are distinct by construction. Thus the total weight of all delta-lift preimages is at most the image weight multiplied by

    [sum_(i:e_i>=1)(e_i+1)]^delta / [(delta+1)! A^delta]
       <= (2d/A)^delta/(delta+1)!.

Here the ordered-mark sum is taken over *all* choices, so omitting illegal or unrealized marks only improves the bound. The inequality is coefficientwise because each preimage path comparison and endpoint comparison is coefficientwise. For G=4d^2-1, A=2d. Sum over delta=1,...,k: the total multiplier is <=sum_(delta>=1)1/(delta+1)! = e-2<1. Hence every positive image pays the full negative weight charged to it. Unused positive families only improve the determinant. The degree-zero case has no inversion and is already nonnegative. This proves all coefficients through d at finite N, and coefficientwise N->infinity proves the stated normalized and original right-output theorem.

## 6. A much sharper gap-four result for the quadratic band

For k=2, an odd inversion count must equal one. The unique nonbottom exit has rank one; after the swap all later exits are bottom. Hence each unit lift starts on the bottom remaining path and exits at rank zero in its original intermediate suffix. Consequently K<=L/G-1 and (1) gives a gain at least 1+G/(h_0+2). For G=4, this is at least 3 when h_0=0, and 7/3 when h_0=1.

There are only two types of degree-two images.

* One endpoint of height 2. If delta=1, the earlier endpoint must have been 1 and became 0, and the future endpoint changed 1->2. The endpoint factor (image/original) is 2/3 and the path gain is at least 3, hence the total gain is at least 2. Only one mark is possible. If delta=2, both units go to the unique height-two endpoint, the endpoint factor is 1 and the two successive path gains are at least 3 and 7/3. Only one ordered mark list is possible. All negative preimages therefore consume at most 1/2+1/7 of the positive image.
* Two endpoints of height 1. For delta=1 the earlier endpoint was either 1->0 (endpoint factor 1, path gain >=3) or 2->1 (endpoint factor 3/2, path gain >=7/3). In either case total gain >=3, with at most two mark choices. For delta=2 the units must be split between the two height-one endpoints. The endpoint factor is 3/2, path gain >=7, and there are at most two ordered mark lists. The consumption is <=2/3+2/(21/2)=6/7.

This proves the quadratic coefficient for gap four, without a rank restriction. Degrees zero and one are already covered by the same general argument or the earlier all-gap result.

## 7. Original Hankel consequence and evidence

Use F_0=1 and F_(n+1)=x e0^T Q^n v_x. If the smallest moment index in a minor is positive, each entry contains x. Subtract one from an index list whose minimum is positive, extract x^r, and use symmetry to make a separated index list the right-output time list. The reduction by one does not change gaps. The remaining matrix is the constant left output ((Q^i)_(0,h)) times O_(h,t), with finite relevant support. The left output is coefficientwise TN by the planar network/output induction, or the product factorization of Q and Cauchy-Binet. Thus Cauchy-Binet proves the claimed x^r through x^(r+d) bands. This argument does not assert positivity of the corrected right output needed at the F_0 corner.

The proof is analytic, using the established local lift geometry but a new signed-exit swap, multi-lift inverse, and factorially weighted image multiplicity budget. A local deterministic randomized network diagnostic recovered the exact original from each marked image for 1,219 negative families (1,183 distinct image/mark configurations), degrees 1 through 6, ranks 2 through 5, up to five simultaneous lifts, and checked exact rational gains for g_h=h, h+1, min(3h,2h+2); the gap-four degree-two bound was checked on 16 applicable families. The diagnostic is supplementary, not a finite certificate for an unbounded assertion.

Full higher-band positivity at unrestricted gaps (and the corrected F_0 corner beyond first order) remains open. No original-solution count increment.

**Subsequent extension:** [Corrected separated corner theorem](ramanujan-separated-corner-agent35.md) treats the higher F_0 bands under gap 4d−1, or gap five for d=2. The unrestricted-gap corner remains open.

## 8. Linear gap bound by selecting the last inversion (final strengthening)

In Section 2 change the source selection from the first to the **last nonbottom exit** of a negative family. All geometric swap and multi-lift inverse rules are identical, and the sign still flips by one inversion. The reverse source collision is determined by the marked image exactly as before; no multiplicity factor is added by the different deterministic source selection.

Every exit strictly after this source is bottom in the original family, and remains bottom in all intermediate lifted suffixes (lifts preserve order). In each unit lift the terminal carrier rank is therefore zero. Since each upward transfer increases its rank by one and each intervening exit can reduce it by at most one, K<=L/G−1, even if the carrier initially is not bottom. Formula (1) now gives path gain at least 1+L/(h_0+K+2) >= 1+G/(h_0+2).

For successive lifts ell=1,...,delta, starting original heights are h_0=h+ell−1. The early endpoint scalar ratio factors as (h+1)!/(h+delta+1)! = product_(ell=1)^delta 1/(h+ell+1) = product 1/(h_0+2). Combine each early scalar factor with its corresponding path gain. If mark ell lands at endpoint height e_i in the final image, total old/new weight is at most the product over marks of (e_i+1)/(G+h_0+2) <= (e_i+1)/(G+2).

The sum of e_i+1 over positive endpoints is <=2d. The combined inverse bounds total preimage weight by image weight times sum_(delta=1)^k (2d/(G+2))^delta < 1 for G>=4d−2, since k<=d is finite and the ratio is <=1/2. This replaces the earlier quadratic general gap bound by a **linear** bound; the gap-four d=2 refinement remains stronger. The proof uses the same coefficientwise inequalities and does not divide weight polynomials. The exact network diagnostic accepts a --last flag; the local last-exit replay recovered all 1,219 negative families and 1,183 distinct image/mark configurations, preserving the 16 gap-four degree-two tests. This is supplementary, not the proof.
