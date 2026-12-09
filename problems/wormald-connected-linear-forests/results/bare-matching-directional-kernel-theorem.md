# Arbitrary nonbare chains and bare matching edges via nonlinear vector signing

Agent 2, 2026-11-30. Candidate partial theorem; analytic extension of the directional interface certificates. Independent review and novelty assessment pending.

## Statement

Let K be a finite loopless bridgeless cubic kernel. Some ordinary edges are bare (no child-bearing subdivision vertex); every other ordinary edge is an arbitrary nonempty chain, with no qualifying-child requirement. Assume that the bare edges lie in a single perfect matching M of K. At nonroot require M also to contain the distinguished edge split into the two parent chains. Choose at least **34 root or 57 nonroot** ordinary nonbare buffer chains of weighted score nine, with arbitrary placement; at nonroot both parent chains have weighted score eight. The family score is as in the [directional arbitrary-chain theorem](directional-arbitrary-chain-kernel-theorem.md).

Then the root decomposes into isomorphic spanning linear forests of maximum path length four whenever its total order is divisible by four; a nonroot block realizes F0/F4 according to its residue. These blocks can be combined with all previously admitted blocks. In particular the number of bare edges and the number of all-F1 chains are unrestricted, subject to the stated matching containment and buffer conditions.

## 1. Local structure at a bare matching edge

Use the directional theorem's notation E_j,U,v_f,w,d1,d2. Orient the complementary 2-factor of M and orient the other nonbare matching edges arbitrarily. Every nonbare ordinary chain has a directional disjoint-end witness of weight one at its tail and weight at most three at its head, with relative charge coordinates bounded by (2,1,1); all buffer chains use weights (1,2), mixed colors, and initially zero relative charge. A bare edge is a single edge with the same color at both ends, with no separate chain charge.

At every ordinary vertex pair the matching incidence and incoming cycle incidence, requiring opposite colors. The unpaired outgoing cycle incidence has weight one. Thus the same independent three-edge trails propagate the signs, now including a bare matching edge as a variable with equal endpoint colors. At nonroot remove the matching edge split by the parent port and pair the remaining cycle incidences at its two branch endpoints. The modified trails have length at most five, at most one matching edge per trail; the two parent incidences have weight one on the branch side and fixed colors chosen for the target rooted profile. The two-vertex exception is excluded by the required buffer count. Neither parent branch endpoint lies on a bare edge because the matching contains the parent edge.

At a vertex not incident with a bare edge the usual majority formula applies: the free weight-one incidence joins one of the opposite paired incidences of weight at most three. Its relative correction is sigma_majority L(1,a), with L(1,1)=d1+d2, L(1,2)=d1, L(1,3)=d2.

Consider a bare matching edge uv of color x in {+1,-1}. At its endpoints the incoming cycle incidences have color -x and weights a,b in {1,2,3}, and the outgoing ones have colors y,z and weight one. When an outgoing color agrees with x, its fragment extends the bare-edge path at that endpoint. Otherwise it joins the incoming fragment, closing a path of order at most five. The bare-edge path has order 2,3,or 4. Thus every assignment gives linear forests of the required component sizes, with no cycle through multiple bare edges (they form a matching and all other ordinary replacements have disjoint end fragments).

The relative correction for the whole two-vertex bare group includes the four incident nonbare end baselines and all paths closed at u,v. Normalize x=+1. If an outgoing incidence agrees with x, the baselines plus the opposite-color closed path at that endpoint contribute -E2. If it disagrees they contribute -U-L(1,a) or -U-L(1,b). Adding the bare-edge path itself gives the following exact table.

| Number of outgoing colors agreeing with x | Relative correction, for x=+1 |
|---|---|
| 2 | -w+d1 |
| 1 | -w-L(1,c), where c is the incoming weight at the disagreeing endpoint |
| 0 | -w-d1-d2-L(1,a)-L(1,b) |

For x=-1 multiply the corresponding table entry by -1, with agreement still measured relative to x. In every case the scalar w coefficient is -x, each of the d1,d2 coefficients has absolute value at most three, and changing only one outgoing color changes each of those two coefficients by at most two and leaves the scalar coefficient unchanged. Complementing the three colors negates the entire group correction.

This table is nonlinear in three trail signs in general. The following signing lemma avoids any linearity assumption.

## 2. Bounded-difference odd signing lemma

Let f:{-1,+1}^n -> R^d satisfy f(-s)=-f(s). Suppose changing one sign changes coordinate j of f by at most D_j in absolute value. Then some sign assignment satisfies

    ||f(s)||_1 <= (sqrt(d)/2) sum_j D_j.

Proof: extend f multilinearly to the cube [-1,1]^n by taking its expectation under independent signs with means z_i. This gives a continuous odd map F. If n<=d, use the point z=0, where F=0. Otherwise choose n vectors u_i in R^(d+1) such that any d+1 are linearly independent (for example distinct points on the Vandermonde moment curve). On S^d no d+1 of the dot products u_i dot p can all vanish. By compactness, choose epsilon>0 such that at every p in S^d at most d of the dot products have absolute value <epsilon. Indeed for each subset of d+1 indices the maximum absolute dot product has a strictly positive minimum on the sphere, and there are finitely many such subsets. Define the continuous odd map into the cube

    z_i(p)=max(-1,min(1,(u_i dot p)/epsilon)).

By Borsuk-Ulam, the odd map p -> F(z(p)) from S^d to R^d has a zero. Thus in either case F(z)=0 for a point with at most d coordinates strictly between -1 and 1.

Draw the at most d nonfixed signs independently with their specified means. Each scalar coordinate of f has mean zero. Reveal the random signs in order and form its Doob conditional-expectation martingale. At each reveal, the two possible conditional means differ by at most D_j, by the assumed one-sign difference bound and averaging over the other signs. Its conditional variance is therefore at most D_j^2/4. Orthogonality of martingale differences gives variance at most d D_j^2/4 for coordinate j. Cauchy-Schwarz bounds the expected absolute coordinate by sqrt(d)D_j/2. Summing and taking one assignment of at most 2^d possibilities proves the lemma.

This is a finite-dimensional existence result for arbitrary nonlinear odd sign functions with uniformly bounded local differences. It reduces to the earlier extreme-point estimate when f is linear, but applies also to the bare-group table.

## 3. Difference bounds for the kernel

Let the independent signs be the complements of the short edge-variable trails. Sum the relative nonbuffer chain charges, normal vertex corrections, and the bare-group corrections; initially omit the charges of the designated strong buffers. At root this sum is an odd function of the trail signs. At nonroot subtract the constant part of the corrections at the two parent branch endpoints: as in the directional theorem each is y(L_A+L_B)/2, with fixed free parent color y, whereas the paired-sign contribution is odd. The resulting function is odd, and the omitted constant has l1 norm at most four. The scalar coordinates are unchanged.

We bound the differences in the three coordinates (t,B,C) under complementation of one trail. A nonbare edge charge changes by at most (4,2,2). At a normal vertex the paired-sign flip changes B,C by at most one each, the free-sign flip by at most two each, and neither changes t. A trail of length l has l-1 internal pairing occurrences and at most two free endpoints. Count occurrences separately even if a trail visits a vertex twice.

* If the trail contains no bare edge, its difference bounds are (4l, 2l+(l-1)+4, 2l+(l-1)+4). The free endpoint bound of two also applies when it changes an outgoing color of some bare group.
* If the trail contains a bare edge, it contains exactly one. The two internal pairing occurrences at the bare edge's endpoints are included in that group's x change, bounded by (2,6,6) from the table. The other l-1 edges contribute nonbare charges, at most l-3 other internal pairing occurrences contribute at most one each in B,C, and two free endpoints contribute at most two each. Thus the bound is (4(l-1)+2, 2(l-1)+6+(l-3)+4, 2(l-1)+6+(l-3)+4). A group affected in both x and an outgoing color is bounded by changing these arguments successively in its table.

For root l<=3 this gives uniform coordinate difference bounds (12,14,14). For nonroot l<=5 the uniform bounds are (20,20,20). Fixed parent incidences only remove free-sign variations. Apply the odd signing lemma with d=3, then restore the omitted constant at nonroot and compare to the target. At root the desired charge is zero; at nonroot each desired F0/F4 relative target has l1 norm at most two. The actual residual and target are integral lattice vectors, so their l1 distance can be bounded by

    floor((sqrt(3)/2)*(12+14+14)) = 34                 root,
    floor((sqrt(3)/2)*(20+20+20)+4+2) = 57             nonroot.

## 4. Exact correction and rooted closure

The designated nonbare buffers remain mixed at their endpoints, and each has the full directional score-nine palette proved in the directional theorem. Use one buffer per unit of d1,d2 error, leaving at least the absolute scalar error many uncorrected buffers. Residue-zero buffers supply either scalar sign even when corrected; uncorrected residue-two buffers supply -2,0,2. Parent chains supply either scalar sign at residue zero or zero otherwise. The attainable t interval has the correct step-two parity and enough radius.

For parity, every bare edge has interior order zero and contributes an odd scalar -x, exactly as if it were a residue-zero chain. Every nonbare chain contributes odd scalar precisely at residue zero; normal vertex corrections have scalar zero. The same order-count formulas therefore yield the required parity for the scalar adjustment. The bare-group table and local majority construction ensure all path orders remain in 2,...,5. The root-end closure for the parent profiles is unchanged, so the resulting colors realize the earlier F0/F4 families or an isomorphic root pair. This proves the claimed extension.

## Scope

All bare edges must belong to a common perfect matching (also containing the suppressed parent edge at nonroot). This is a genuine restriction, not a claim that every matching in a bridgeless cubic graph extends to a perfect matching. The 34/57 buffer constants are sufficient, not asserted optimal. All other ordinary chains are unrestricted nonempty words. The method does not handle arbitrary adjacent bare edges or no-buffer kernels. The original connected Wormald and bounded-length conjectures remain open.
