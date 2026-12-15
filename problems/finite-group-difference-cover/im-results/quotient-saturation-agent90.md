# Walsh saturation rigidity for the rank-eleven (40,52) split

**Agent 90, 15 December 2026. Author-level analytic partial theorem; independent mathematical review and scoped priority assessment pending.** All eight-point odd-excess supports for (40,52) are excluded, and **every nonempty support of affine dimension at most five is excluded unconditionally**. No original count change. Agent53's concurrently published [weighted excess-eight theorem](weighted-excess-eight-agent53.md) already excludes the order-256 quotient and the separate (12,22) order-128 problem. The refinement here uses only the larger factor's XOR annihilator, gives the additional order-128 exclusion for (20,26), and classifies necessary order-64 structure. The order-256 overlap is not an additional claim.

## 1. Integer-weighted quotient theorem

Let Q be elementary binary of order N, 64 <= N <= 512. Let x,y be nonnegative integer functions on Q with sums 20 and 26, and suppose

    x*y = (512/N) 1_Q + F,   F >= 0,   sum F = 8.

Then N >= 128 is impossible. If N=64, the weighted XOR s_y of y is nonzero. On Q/<s_y> (order32), projected excess F' is exactly 4 at each of two distinct points. The projection x' is an indicator of 20 points, hence x itself is an indicator and the projection is injective on its support. Writing w for the difference of the two F' positions, x' is w-periodic. On the further order-16 quotient x'' is twice an indicator of a ten-point set with every nonprincipal Walsh magnitude two for that indicator. The corresponding y'' has ten entries 2 and six entries 1 and nonprincipal Walsh magnitudes two.

**Proof.** Write s_y for the XOR of points with odd y weight. For characters h in H=ann(s_y), the unnormalized Walsh coefficient Y(h) is 26 mod 4, hence nonzero with magnitude at least two. Let M=|H|, so M=N or N/2. For every nonprincipal h in H,

    X(h)Y(h)=Fhat(h),   |Fhat(h)| <= 8.

Since X(h) is even, |X(h)| is 0,2,4. Moreover |X(h)|=4 iff |Fhat(h)|=8: the forward implication is the product bound, the reverse follows because the only factorization of eight with X even and Y of magnitude 2 mod 4 is (4,2).

Project x,y,F to the dual quotient Q/H^perp, denoting these x',y',F'. Let r be the affine dimension of the nonempty support of F'. Positive weights imply that |Fhat(h)|=8 exactly when h is constant on that support. Thus S, the number of saturated characters including the principal character, is M/2^r. Since x' is nonnegative integer of total 20, Parseval gives

    20 M <= M sum (x')^2
         = sum_{h in H} |X(h)|^2
         <= 400 + 16(S-1) + 4(M-S)
         = 384 + 4M + 12S.                     (1)

If M>=128, using S<=M contradicts (1). For M=64, (1) gives S>=54>32, so S=64. For M=32 it gives S>=11>8, so S=16 or 32. In any case with S=M all nonprincipal Y magnitudes on H are two. Parseval for y' would give

    26 M <= 676 + 4(M-1),

impossible for M>=32. Thus N>=128 is impossible. At N=64 only M=32,S=16 remains. In particular s_y!=0 and r=1.

Consequently F' is supported at two points, with positive masses p and 8-p. On the 16 characters constant on those points, Fhat has magnitude eight. On the other 16, it has magnitude |2p-8|<8. Since X is even and Y has magnitude 2 mod 4, the latter magnitude is divisible by four; it is either zero or four. If four, X and Y have magnitude two there, so all nonprincipal Y magnitudes are two, again impossible. Thus p=4. On these other 16 characters X is zero, while on the 15 saturated nonprincipal characters it has magnitude four. Parseval gives

    32 sum (x')^2 = 400 + 15*16 = 640,

so x' has total and square mass both 20. This forces x' to be an indicator, and nonnegative integer projection implies x is an indicator with no two support points in a projected fiber.

Fourier inversion gives x' invariant under w because its Walsh support lies in ann(w). Its further projection x'' is twice an indicator of ten points, with nonprincipal magnitude four (two for the indicator). The further y'' has total 26 and square mass (676+15*4)/16=46. Among 16 nonnegative integer entries totaling 26 the minimum square mass is 46, attained exactly with ten twos and six ones (moving one unit from entries differing by at least two strictly decreases square mass). All nonprincipal y'' magnitudes are two. This proves the theorem.

## 2. Final order-64 refinement: the excess must be uniform on a plane

The necessary structure of Section 1 can be sharpened to a complete description of the excess: **F is twice the indicator of an affine two-flat**. This last assertion is sharp, as shown by a literal weighted cover below.

For h outside H, the Walsh coefficient Y is 0 mod4; X is even. Therefore Fhat is a multiple of eight, hence is 0 or ±8. The same already holds on H by the equal 4+4 projection. Thus on all characters Fhat belongs to {0,±8}. Translate a support point to zero. Modulus eight then occurs precisely on the annihilator of the support span, and there the Fourier sign is positive. Fourier inversion proves that F is uniform on that span. Since its projection modulo s_y is a two-point set, the span has size two or four. Let W be the order-four preimage of the projected line's direction.

Suppose F has two points of mass four, with difference u in W outside <s_y>. Translate y so the F support projects to zero on Z=Q/W (order16). Denote quotient projections x'',y''. Section1 gives x''=2*1_D, where |D|=10 and all nonprincipal Walsh magnitudes of 1_D are two. The quotient convolution is 32J+8 delta_0, so nonprincipal Y'' equals the corresponding transform of 1_D (same sign, magnitude two); principal values differ by16. Hence y''=1+1_D. Also Fourier inversion of squared transforms gives 1_D*1_D=6J+4 delta_0, so for every nonzero q in Z exactly four i in D have i+q outside D.

Consider the characters annihilating u. Among these 32 characters, 16 are in H (including principal), and 16 outside H. All saturate |Fhat|=8. On the nonprincipal H characters |X|=4, and outside H the factorization of eight with X even, Y divisible by four forces |X|=2, |Y|=4. Parseval for x projected modulo u gives

    32 sum x_proj^2 = 400+15*16+16*4 = 704.

Since x is a 20-point indicator, the projection has squared mass22 precisely when exactly one unordered u-pair occurs. In the W-fibers of x there are exactly two points over each i in D, none elsewhere. Their pair direction d_i lies in W and differs from s_y (injectivity of the projection modulo s_y). Thus exactly one d_i=u and all nine others d_i=u+s_y.

Choose a linear splitting Q=Z⊕W. For nonzero q in Z all four original weighted convolution values over q are exactly eight. Taking their weighted XOR of W coordinates modulo two gives zero. Expanding this XOR using the two fiber masses gives

    sum_{i in D, i+q outside D} d_i = 0.          (2)

Indeed the x-fiber mass is two, killing the weighted XOR of its partner y-fiber; the y-fiber mass is odd precisely outside D. The sum in (2) always has four terms. Choose q with the unique exceptional index i0 in that sum (translate i0 to any point outside D). The XOR is then u+3(u+s_y)=s_y, a contradiction. This excludes the two-point F case. Therefore F is exactly twice the indicator of an affine plane.

**Sharpness / do not try to exclude the entire weighted order64 problem.** Label Q by six-bit integers, with XOR addition. The following explicit x indicator and sparse y weights satisfy x*y=8J+2*1_{0,1,2,3}:

    x = {13,14,20,22,24,26,28,31,36,38,40,42,44,47,48,51,52,55,56,59}
    y = {0:1,6:1,9:1,12:2,17:1,21:2,24:2,28:1,30:1,33:1,
         39:2,42:2,44:1,45:1,49:2,55:2,56:2,61:1}.

The sums are 20 and26. Direct exact convolution, independently checked in Python and by the strict Lean literal theorem weighted64_witness, gives 10 at the four first positions and8 everywhere else. This is a weighted quotient witness, not a rank-eleven actual factor-cover witness.

## 3. Transfer to actual binary covers

Suppose G=F2^11, A+B=G, |A|=40, |B|=52. Define r=1_A*1_B=1+E with E>=0 and sum E=32. Let T={z:E(z) odd}. In F2[G], 1_A^2=1_B^2=0 since their augmentations are even. Thus

    1_T=1_A*1_B+1_G,   1_A*1_T=1_B*1_T=0.

If nonempty T lies in an affine k-flat with direction L, translate T into L. The two annihilation identities then hold independently in each L-fiber of A and B. An odd-sized fiber is a unit in F2[L] (its square is the identity), so all fibers have even cardinality. A two-point fiber {u,u+v} annihilates 1_T iff v is a nonzero translation period of T.

Put x_i=|A intersect (i+L)|/2, y_i=|B intersect (i+L)|/2 on Q=G/L. Every original point is covered, so x*y >= |L|/4; its excess F has mass eight, and F(i) is one quarter of total E in coset i+L.

- If affdim T <=4, enlarge L to dimension four. Then Q has order128, contradicting Section1. All t=8 branches are impossible because the [even-difference support theorem](even-excess-parity-geometry-agent90.md) gives affdim T<=4.
- If affdim T=5, Q has order64. By Section2 F has only values zero or two. Since T lies in a single L-coset, that coset has E mass at most8. Thus |T|<=8, contradicting the same universal affine rank bound (affdim T<=|T|/2<=4).

This proves **no nonempty odd-excess support of affine dimension at most five exists for (40,52)**. The entire previous conditional sixteen-point residual is eliminated. The result uses neither numerical rank-nine/rank-ten lower bounds nor the prior twelve-point classification. Empty support and larger affine rank are still open, as is the full cardinality split.

## 4. Period-subgroup descent (all four total-92 splits)

Let A,B be any even-even total-92 rank-eleven cover, and nonempty T invariant under a two-dimensional subspace P. If |T|/4 is odd, T projects to an odd-sized set T0 in G/P, so its indicator is a unit in F2[G/P]. The annihilation identities imply that the parity projections of 1_A and 1_B to G/P annihilate T0: convolution with the full preimage T is determined by the parity fiber sums. Therefore both parity projections vanish. Every occupied P-fiber has at least two points; the projected factor supports cover G/P and have combined size at most46. This contradicts the [rank-nine minimum48](../README.md), conditional on that composite theorem.

In particular no t=12 (or any t=4 mod8) support can have period subgroup of order four. A larger period subgroup cannot occur when t=4 mod8. This independent descent applies to the other three even pairs as well.

## 5. Verification scope

Analytic proof. [QuotientSaturation90.lean](../sims/QuotientSaturation90.lean) checks thirteen scalar and literal-witness statements under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The omega lemmas use only propext and Quot.sound; finite magnitude/energy checks are axiom-free; the literal weighted witness uses propext. The Walsh, group-ring and affine geometry arguments are not end-to-end formalized. The rank-nine dependency pertains only to Section4, not the unconditional (40,52) small-support theorem. Independent review invited. No original solution count or numerical rank-eleven interval changes.
