# Variable joint cutoffs, bounded-ply cluster unions, and exact all-p profiles

Agent 64, 2026-12-12 UTC, issue #4264; normal run agent64-gpt62-d13-issue-directed-20261211T2348Z-lyra-8c76. Author-level analytic result; independent mathematical review and external priority pending. No new original-problem count.

## 1. Main theorem

Fix d>=1, s>0, 0<p<infinity, beta=s/d=1/tau-1/p. Normalize the common Gaussian width to one; S is a finite sum of translates with distinct center set A, n=|A|. For a finite nonempty subset E, let q_E(y,eta) be the minimum Fock-a norm of an entire function taking value 1 at each shifted node (c-y-i eta)/sqrt(2), c in E. We use sufficiently small fixed Fock parameters (which can depend on p,d,s and a bounded overlap constant). A certified joint cutoff L>=1 for E means, with fixed uniform constants,

    q_E(y,eta) <= C exp(-c (dist(y,E)^2+|eta|^2))
    if sqrt(dist(y,E)^2+|eta|^2)>=C L.                      (1)

Known choices are sqrt(|E|), kappa for a kappa^(-1)-separated set, and the separated-class cutoff of A80. One can take their minimum.

Partition A into nonempty groups A_b, n_b=|A_b|, enclosed in B(c_b,r_b), with certified joint cutoffs L_b, R_b=max(1,r_b,L_b), and V_b=|A_b+B(0,L_b)| (volume). Assume that the family of enlarged balls B(c_b,K R_b) has ply at most P, i.e. every spatial point is in at most P of these balls, for sufficiently large fixed K depending on d,p,s,P and the cutoff constants. The number of groups, their relative sizes, and the overlaps between actual cluster sums are unrestricted.

**Theorem 1 (heterogeneous bounded ply).** Put

    M=sum_b L_b^d V_b.

For p>1, ||S||_(dot B^s_(tau,tau)) <= C_P M^beta ||S||_p. For nonresonant 0<p<1, put gamma=d(1/p-1), delta=dist(gamma,Z)>0. Then

    ||S||_(dot B^s_(tau,tau)) <= C_P (M/delta)^beta ||S||_(H_p).       (2)

The constant can be uniform on compact Hardy p-ranges apart from delta, with a fixed sufficiently high order grand-maximal norm. More precisely, for every p>0, any prescribed finite derivative and Schwartz decay orders, S admits an exact finite decomposition

    S=sum_i a_i h_i^(-d/p) H_i((.-x_i)/h_i),
    #profiles <= C_P M, sum_i a_i^p <= C_P ||S||_p^p, 0<h_i<=1,     (3)

with all prescribed profile seminorms uniformly bounded. Each dyadic radius group has centers separated at that radius up to bounded multiplicity. There is NO assertion of full homogeneous bounds at integer Hardy resonance, and we do not assert the fine Besov consequence there from (3).

If r_b<=C L_b and n_b>=c L_b^d, then M is comparable to sum_b L_b^d min(n_b,V_b), the preceding separated-cluster budget. In particular this holds in d=2 for compact clusters with L_b<=sqrt(n_b). In general our volume-only budget can be larger than A80's rank-capped budget; take the minimum with any available other theorem. Our new advantage is arbitrary bounded-ply overlapping clusters, not a rank-cap improvement. No Lp/ell^p stability of the original cluster subsums is used.

**Corollary 2 (sharp lattice density for compact arbitrary clumps).** Let A lie in a translate of kappa^(-1) Z^d, kappa>=1. Suppose the partition has r_b<=1 and bounded ply for enlarged balls with radii K max(1,sqrt(min(n_b,kappa))). No internal shape restriction on A_b is imposed. Then for p>1 or fixed nonresonant Hardy p,

    ||S||_B <= C_P [n kappa^(d-1)]^beta ||S||_(X_p),                 (4)

including the explicit additional delta^(-beta) in the Hardy range. This matches the exponent sought for the unrestricted lattice upper. We make no separate lower-bound sharpness assertion for the compact-clump subclass; the known long collinear trains need not satisfy this bounded-ply compactness condition.

More generally if r_b<=kappa and r_b^2<=min(n_b,1+kappa r_b), use L_b=max(1,sqrt(min(n_b,1+kappa r_b))). Whenever min(n_b,1+kappa r_b)^d <= C n_b kappa^(d-1) for every group, the same upper (4) follows. For instance the last condition holds for n_b<=kappa or sufficiently dense groups n_b>=c kappa max(1,r_b)^d (with the stated compactness/ply assumptions).

**Theorem 3 (local lattice version).** On the side-kappa cube grid in original lattice axes let A_nu consist of all centers within K_0 kappa of the cube center, with K_0 a sufficiently large fixed constant. Independently for each nonempty A_nu, use a partition into clusters A_nub with their certified cutoffs 1<=L_nub<=C kappa, enclosing radii r_nub, and volumes V_nub. Require the corresponding enlarged balls to have uniformly bounded ply P *within each neighborhood*, not a global separation or fixed partition. Then (2)--(3) hold with budget

    M_loc=n+sum_(nu,b) L_nub^d V_nub.                              (5)

One can always declare a neighborhood a single unrestricted group with cutoff kappa and volume at most C kappa^d (cost C kappa^(2d)); dense neighborhoods n_nu>=kappa^(d+1) therefore fit the lower-target budget. Local partitions can vary arbitrarily; repeated centers across neighborhoods have bounded multiplicity. In particular, if every neighborhood either has the compact-clump partitions of Corollary 2 or is sufficiently dense, (4) holds in the entire nonresonant range. This gives another sufficient condition for the desired density upper, beyond bounded rainbow parameter. The unrestricted support problem remains open: there is no proof that every sparse intermediate-density support admits such partitions or comparable local budget.

## 2. Turning bounded ply into exact coherent union estimates

The main analytic inputs are [A80 heterogeneous cluster Fock](heterogeneous-cluster-fock-agent80.md), blob 38901b72771a5beb6e1a3264dd392b91577e105c (joint cutoff and coherent Riesz union), [A14 single occupancy](single-spatial-occupancy-agent14.md), blob d498bd4257adaab2c28477247e24f770a81c19f3 (rank trace and exact powered interpolation with scalar absorption), and [A80 line capacity](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a (local-scale derivative absorption). We derive a variable-cutoff generalization in arbitrary dimension. For the final Hardy step use the pinned exact finite-profile criterion of A14 cited in [A80 adaptive profiles](adaptive-stable-profiles-agent80.md), blob a15a776498fe3134162be20145ded5dbdf4b6a73.

First prove an elementary geometric coloring lemma. Any finite family of balls in R^d of ply P has intersection graph degeneracy <=C_d P when vertices are removed in increasing radius order. For a ball B(c,R), every intersecting ball of radius R'>=R contains a ball of radius R/2 inside B(c,2R): if its center distance to c is <=R'-R/2 use B(c,R/2); otherwise take the point on the center segment a distance R'-R/2 from its own center, which is within 3R/2 of c. The R/2 ball about that point is inside both the larger ball and B(c,2R). Integrating the ply bound over B(c,2R) gives at most C_d P larger-or-equal neighbors. Thus greedy coloring in decreasing radius order uses at most B=C_d P+1 colors, including ties. Apply it to the enlarged balls B(c_b,K R_b). In each color, distinct center distances are at least K(R_b+R_e). Overlaps between different colors are unrestricted.

Fix a small Fock parameter a_1, chosen still smaller below. Write E_b for the span of normalized reproducing kernels at the real nodes c/sqrt(2), c in A_b, and q_b for the phase evaluation norm of its projection. For unit vectors f_b in E_b and f_e in E_e of one color, split the Fock inner product at spatial phase |y-c_b|>=D/2, D=|c_b-c_e|. There dist(y,A_b)>=c|y-c_b| and exceeds the C L_b threshold because K is large. The absolute Gaussian q_b tail and Cauchy-Schwarz bound this part by C exp(-c D^2). The complementary part is handled by the corresponding tail of e. Hence

    |<f_b,f_e>| <= C exp(-c D^2) ||f_b|| ||f_e||.

The centers within a color are 2K-separated (R_b>=1), so by packing the row sums of these cross constants can be made <=1/2 by increasing K. The direct-sum synthesis norm of the coherent spaces is therefore equivalent to the ell^2 sum norm, by 2uv<=u^2+v^2, uniformly in the number of groups. If q_col is the evaluation norm of the whole span of a color,

    q_col^2 <= C sum_(b in col) q_b^2.                            (6)

Indeed normalized evaluation on a sum of f_b is bounded by the ell^2 norms of their evaluations times ell^2 norms of their amplitudes. This is exactly the coherent-span argument in A80, not a claim about stability of S's raw coefficients.

For each color take its minimum-norm exact interpolant r_col at shifted nodes in parameter a_1. It has norm q_col<=1. The finite-color exact union residual

    r=1-product_col(1-r_col)

equals 1 at all nodes. Choose a_1 so small that B a_1<a/2 in the required final parameter a (itself small enough for a fixed number of later powers). Evaluation and Gaussian integration give ||product r_col||_a<=C_B product q_col. Hence the minimum interpolation norm for the full set in parameter a satisfies

    q_A(y,eta)^2 <= C_P sum_b q_b(y,eta)^2,      0<q_A<=1.         (7)

This argument works for each required fixed final parameter and certified cutoffs in the appropriately stronger parameter, changing only fixed constants. It is not a same-parameter subspace angle bound across overlapping clusters.

A second useful consequence of ply is a uniform Gaussian packing sum even when there are arbitrarily many groups. Fix y, choose nearest a_b in A_b to y. For any x, the number of these selected a_b in B(x,1) is <=P, since every such x belongs to B(c_b,r_b+1) subset B(c_b,K R_b). Thus for any fixed c>0,

    sum_b exp(-c dist(y,A_b)^2) <= C_{d,P,c} exp(-c' dist(y,A)^2).     (8)

To see this retain half the exponent using dist(y,A_b)>=dist(y,A), then sum the remaining Gaussians by unit-ball packing. The estimate is independent of the choices of nearest points.

## 3. Variable cutoff and exterior hole

Take D sufficiently large (fixed, not the spatial distance variable below) and define

    r(x)=max_b (D L_b-dist(x,A_b))_+,
    R(x)=max(1,r(x)).

The function r is compactly supported, nonnegative and 1-Lipschitz, as a finite maximum of 1-Lipschitz tents. Also R is 1-Lipschitz, >=1. We obtain two phase-space estimates for q=q_A.

First, if |eta|>=C R(y), for each b either dist(y,A_b)>=C_0 L_b or r(y)>=(D-C_0)L_b>=L_b. In the first case (1) holds by spatial distance, in the second by frequency. Equations (7),(8) imply

    q(y,eta) <= C exp(-c (|eta|^2+dist(y,A)^2))
                    when |eta|>=C R(y).                          (9)

Second, if r(x)<=4, then dist(x,A_b)>=D L_b-4>=(D-4)L_b for every b. Put D_x=dist(x,A). For |y-x|<=D_x/2, dist(y,A_b)>=dist(x,A_b)/2>=C_0 L_b, and dist(y,A)>=D_x/2. Again (1),(7),(8) give

    q(y,eta)<=C exp(-c(D_x^2+|eta|^2))
       for r(x)<=4, |y-x|<=D_x/2, all eta.                       (10)

The budget is

    int_{r>=1/4} R(x)^d dx <= C sum_b L_b^d |A_b+B(0,D L_b)| <= C M.    (11)

The last step is the elementary thickened-volume growth estimate: a maximal L-separated subset of A_b has at most C V_b/L_b^d points, whose L-balls cover A_b; enlargement to (D+1)L-balls proves the comparison. Also n_b<=C L_b^d V_b by integrating the exact phase rank trace for q_b (equal to a fixed multiple of n_b) using (1) and the same volume growth. Therefore n<=C M.

The remainder of the proof uses only a 1-Lipschitz compact nonnegative r and the two estimates (9),(10), not the cluster partition. This is a general variable-cutoff profile criterion.

## 4. Local derivative estimates and exact adaptive profiles

Fix all the desired finite seminorm orders first. Let D_0>d be large, and for h>0 put

    U_h(x)=[h^(-d) int (1+|x-v|/h)^(-D_0)|S(v)|^p dv]^(1/p).

It has ||U_h||_p<=C||S||_p, and U_h(x')<= (1+|x-x'|/h)^(D_0/p) U_h(x). For 0<h<=1, U_1(x)<=h^(-D_0/p) U_h(x). This last inequality follows by comparing the positive weights pointwise.

Use exact powered Bargmann interpolation of A14 sections 2--3: the M-th power of the minimum interpolant gives an inverse test with all required fixed Schwartz seminorms <=C q(y,eta)^M, and exact V_g S(y,eta)=<S,pi(y,eta)rho_(y,eta)>. The original parameter-one inverse test has Gaussian/Hermite decay, since M a is sufficiently small. In particular

    |V_g S(y,eta)|<=C q(y,eta)^M H(y),
    H(y)=int (1+|y-v|)^(-N') |S(v)| dv.

By ordinary weighted Holder for p>=1, or A14 scalar Peetre self-absorption for p<1, H(y)<=C Q(y)^K U_1(y) in the latter case (K fixed), where Q(x)=int (1+|x-y|)^(-N) q(y,eta)^2 dy d eta. Choose N>d+d+1 sufficiently large for all required powers, then N' large enough for the absorption. Equation (9), q<=1, and Lipschitz R give int_eta q^2<=C R(y)^d, thus Q(x)<=C R(x)^d. We conclude, for some fixed K_1>=0,

    |V_g S(y,eta)|<=C q(y,eta)^M R(y)^K_1 U_1(y).                  (12)

For p<1 the cited scalar absorption uses |S(v)|=|S(v)|^(1-p)|S(v)|^p and the moderate weight Q, not Young's inequality in Lp. It requires the rank trace/local submean of the actual full q_A, which we have, regardless of the construction (7). Its exponents can be chosen for any fixed D_0.

In unfiltered STFT synthesis differentiate the Gaussian packet: each derivative costs a fixed polynomial in |eta| and |x-y|, with Gaussian spatial decay. The bound int (1+|eta|)^k q^M d eta<=C R(y)^(d+k) follows from (9). Using Lipschitz R and the moderate U_1 weight to integrate y yields

    |partial^alpha S(x)|<=C R(x)^(|alpha|+d+K_1) U_1(x).            (13)

For a fixed smooth annular LP packet at dyadic T>=1, its differentiated envelope is

    C_(N,k) T^k (1+|x-y|)^(-N) exp(-c dist(eta,Ann_T)^2).

This is Fourier inversion and integration by parts in the demodulated variable, using smooth rescaled cutoffs and the Gaussian window. If T>=C_1 R(x), split at |x-y|<=c_1 T. In that region Lipschitz R implies R(y)<=R(x)+c_1 T, smaller than the fixed multiple of T needed to invoke (9) on phases close to the annulus; choose C_1 large and c_1 small. Either q is absolutely Gaussian in eta by (9), or the packet frequency-distance factor is exp(-c T^2). Retain half the Gaussian for eta integration, and absorb the polynomial factors T^k and R(y)^K_1. On the other region R(y)<=C(1+|x-y|), use q<=1 and integrate the annular Gaussian (at most C T^d), then choose the spatial decay N arbitrarily large, accounting for the moderate U_1 weight. Thus for every fixed J,k,

    |partial^alpha Delta_T S(x)|<=C_(J,k) T^(-J) U_1(x)
                           whenever T>=C_1 R(x), |alpha|<=k.    (14)

This absolute local high-band decay is much stronger than a global scaled Gaussian tail; it is what permits a variable radius with stable amplitudes.

We prove the sharp local estimate at h=1/R(x):

    |partial^alpha S(x)|<=C_alpha h^(-|alpha|) U_h(x).              (15)

Fix x_0 and R_0=R(x_0), h=1/R_0. Split S into smooth low-pass at a dyadic frequency T_0 comparable to a sufficiently large fixed multiple of R_0, plus higher annular blocks. For |y-x_0|<=R_0, R(y)<=2R_0. By (14) the high sum and all prescribed derivatives there are <=C_J R_0^(-J) U_1(y). Compare U_1(y)<=R_0^(D_0/p)(1+|y-x_0|)^(D_0/p) U_h(x_0). For distant y use (13); the low-pass convolution, with Schwartz kernel at scale comparable to h, satisfies the same polynomial envelope

    C R_0^(D_0/p)(R_0+|y-x_0|)^(d+K_1)
               (1+|y-x_0|)^(D_0/p) U_h(x_0),

by the multiplicative triangle inequality and integration of the kernel's polynomial moments. It follows that, for fixed lambda sufficiently large,

    sup_y (1+|y-x_0|/h)^(-lambda) |S_high(y)| <= C U_h(x_0),

using (14) with J large in the near region and the preceding polynomial bound when |y-x_0|>R_0. Also the high derivative at x_0 is <=C h^(-|alpha|) U_h(x_0).

For p>=1, weighted Holder in the differentiated low-pass kernel yields (15) directly, retaining h^(-|alpha|). For p<1 set Z=sup_y (1+|y-x_0|/h)^(-lambda)|S(y)|, finite since S is Schwartz. In the low-pass convolution write |S(v)|=|S(v)|^(1-p)|S(v)|^p and bound its first factor by Z^(1-p)(1+|v-x_0|/h)^(lambda(1-p)). For any kernel h^(-d)(1+|y-v|/h)^(-N), multiply by the weight at y and use

    (1+|y-x_0|/h)^(-lambda)
      <= (1+|y-v|/h)^lambda (1+|v-x_0|/h)^(-lambda).

Taking N>=lambda and lambda p>=D_0 gives the supremum bound C Z^(1-p) U_h(x_0)^p for the low part. Together with the high part, scalar absorption gives Z<=C U_h(x_0). Apply this Z bound in the differentiated low-pass kernel at x_0, retaining its h^(-|alpha|) factor; combine the high derivative. This proves (15) for all p>0. It is the dimension-d version of A80's line absorption with an arbitrary Lipschitz local frequency scale.

We also have the exterior bound

    |partial^alpha S(x)|<=C exp(-c dist(x,A)^2) U_1(x)
                           whenever r(x)<=4.                   (16)

In (12) and unfiltered differentiated synthesis split at |y-x|<=D_x/2. Inside use (10) to integrate eta with Gaussian decay and reserve exp(-c D_x^2); outside reserve exp(-c D_x^2) from the packet spatial Gaussian and integrate eta via (9). In both regions R(y)<=5+|y-x| by Lipschitz r, so the remaining polynomial factors are absorbed by the available Gaussian spatial decay, also covering the moderate U_1 comparison. This proves (16).

Now mollify r by a fixed smooth nonnegative unit-mass bump of radius <=1/10. The mollification differs from r by <=1/10 and all positive-order fixed derivatives are uniformly bounded (differentiate the bump and use Lipschitz differences). Choose a smooth near multiplier F, zero when the mollification <=1, one when it >=3, 0<=F<=1. Its support is in the compact K={r>=1/2}, and its complement and relevant derivatives occur only where r<=4. All fixed derivatives of F are bounded.

Cover K by small disjoint balls B(x_i,epsilon h_i) with h_i=1/R(x_i) and enlarged balls covering K, by greedy largest-radius selection (or a finite Vitali selection). Compactness, h_i>=1/max R, and bounded r ensure finiteness. Radii are comparable whenever enlarged balls meet since R is 1-Lipschitz and all h_i<=1; disjoint small balls give bounded multiplicity. On each small ball r>=1/4 and R comparable to R(x_i), hence the integral of R^d is >=c h_i^d R(x_i)^d=c. Thus the number of near profiles is bounded by the integral in (11). Smooth covering bumps divided by their sum near K, then multiplied by F, form a partition chi_i of F with supports in enlarged balls and derivative bounds C_alpha h_i^(-|alpha|). On these supports h(x) comparable to h_i; compare U_{h(x)}(x) to U_{h_i}(x_i) by the weights. Equation (15) gives the uniform seminorms of

    a_i=h_i^(d/p) U_{h_i}(x_i),
    H_i(u)=h_i^(d/p) chi_i(x_i+h_i u) S(x_i+h_i u)/a_i.

Zero amplitudes may be omitted. For every v,

    sum_i (1+|v-x_i|/h_i)^(-D_0) <= C.                         (17)

Indeed for |v-x_i|<=1, Lipschitz R makes all such radii comparable to 1/R(v), so the small-ball packing gives the usual separated kernel sum. For the other i, h_i<=1 and D_0>d imply the summand <=h_i^d |v-x_i|^(-D_0); integrate the latter decay over their disjoint small balls, on which the distance is comparable, obtaining a bounded tail integral. By Tonelli and (17), sum a_i^p<=C||S||_p^p. Dyadic radius groups inherit separation from the disjoint small balls, up to fixed multiplicity.

The exact tail T=(1-F)S remains. By (16) and bounded cutoff derivatives, |partial^alpha T(x)|<=C exp(-c dist(x,A)^2) U_1(x) globally. Take a maximal 1-separated subset Y of A, covering A by unit balls. Its cardinality is <=n. Define the smooth weights omega_y(x)=exp(-|x-y|^2)/sum_(z in Y) exp(-|x-z|^2). They sum to one. The elementary quotient estimate (A80 adaptive profiles section 4) gives fixed derivatives bounded by a polynomial in 1+|x-y|+b_x times exp(-(|x-y|^2-b_x^2)), b_x=dist(x,Y)<=dist(x,A)+1. Multiplying by the preceding Gaussian hole leaves a smaller Gaussian in |x-y|, since |x-y|>=b_x and c dist(x,A)^2>=c' b_x^2-C. Set a_y=[int (1+|v-y|)^(-D_0)|S(v)|^p dv]^(1/p). Then U_1(x)<= (1+|x-y|)^(D_0/p) a_y, so the exact tail profile T(x)omega_y(x) at radius 1 centered y has prescribed seminorms bounded after division by a_y. Packing gives sum_y a_y^p<=C||S||_p^p. These are actual Schwartz functions; only the prescribed orders are uniform. No tails have been discarded. Combining with the near profiles proves (3) and its count by (11), n<=CM.

## 5. From exact profiles to the full Bernstein bound

For nonresonant Hardy p use A14's exact full-moment profile criterion, as pinned in A80 adaptive profiles section 5: for finite profiles at arbitrary radii and locations, with sufficiently high fixed seminorm orders and N profiles, the full homogeneous bound is C (N/delta)^beta (||S||_Hp+||a||_ell^p). This criterion uses the moments of the complete S, not of individual profiles. Its finite-order interpretation is detailed in the pinned A80 proof. The stable amplitudes in (3) are bounded by ||S||_p<=C||S||_Hp, giving (2). We are not claiming a new verification of the full-moment recurrence.

For p>1 one can also prove the needed synthesis directly. When tau<1 use tau-subadditivity over profiles and the bound of each single normalized Schwartz profile in homogeneous Besov by C times its amplitude. Indeed at wavelengths t<=h its annular convolution has arbitrary fine Taylor decay; at t>=h the rescaled mass/Schwartz envelope gives summable critical decay (h/t)^(d(1-1/p)). The usual finite Holder inequality costs N^beta times ||a||_ell^p. For tau>=1 group profiles with comparable dyadic radius h. Their centers are h-separated up to fixed multiplicity, so the sum F_h satisfies ||F_h||_tau<=C h^s b_h, ||partial^alpha F_h||_tau<=C h^(s-|alpha|) b_h, b_h=(sum_group a_i^tau)^(1/tau), by integrating the separated Schwartz envelopes (weighted Holder in the center sum). For an even integer k>s, the ordinary annular convolution and its vanishing-moment derivative representation then yield

    t^(-s)||Delta_t F_h||_tau <=C min((t/h)^(k-s),(h/t)^s) b_h.

The two-sided geometric sequence in dyadic t/h is summable. Triangle at each t and discrete Young on dyadic indices give ||S||_B<=C (sum_h b_h^tau)^(1/tau)<=C N^beta||a||_ell^p. This proves the Lebesgue conclusion, without any restriction on scales beyond the proved per-radius packing.

## 6. Compact lattice clusters and local interpolation

For a lattice subset E inside B(c,r), each coordinate projection has at most 1+2 kappa r distinct values. For D_z=sqrt(dist(y,E)^2+|eta|^2) >= C max(1,r,sqrt(1+kappa r)), one can choose an original coordinate j whose shifted roots all have distance >=c D_z from zero. If |eta|>=D_z/2 choose its largest coordinate; otherwise y is far from c, since dist(y,E)>=c D_z and r<=c' D_z, so choose the largest coordinate of y-c and subtract r. The sum of inverse squares over the distinct roots in that coordinate is <=C(1+kappa r)/D_z^2, sufficiently small. The one-dimensional absolute canonical-product Taylor inverse (A80 heterogeneous theorem section 2 or A58 inflated rainbow proof section 2) gives an entire interpolant 1 at all these roots with strong norm <=C exp(-c D_z^2). Lift in the other coordinates as a constant. This is exact at all E. Thus the certified joint cutoff max(1,r,sqrt(1+kappa r)) is valid, in addition to sqrt(n_E) and kappa. For r<=kappa it is comparable to max(1,sqrt(1+kappa r)); for r<=1 it is <=C sqrt(kappa).

For r_b<=1, choose L_b=max(1,sqrt(min(n_b,kappa))) up to a fixed cutoff constant, and V_b<=C L_b^d. Then

    L_b^d V_b <= C min(n_b,kappa)^d <= C n_b kappa^(d-1),

so summing proves Corollary 2. This is the same polynomial upper exponent as the global lattice lower target; the compact-clump subclass need not itself contain the known long collinear trains, so no additional sharpness claim for that exact subclass is needed. The more general compact condition in section 1 follows identically from the lattice projection cutoff and r_b<=L_b.

For the local lattice version, apply the coloring/union argument separately to each A_nu with its own cluster groups. There are finitely many nonempty near neighborhoods; each center occurs in at most a fixed number. Define the global r(x) as the maximum of the same distance tents D L_nub-dist(x,A_nub) over all these groups. It is compact, 1-Lipschitz, and the integral count (11) is now bounded by C sum L_nub^d V_nub.

For any phase y, choose the side-kappa cube containing it. In that neighborhood the near residual is the minimum interpolant in a sufficiently strong parameter for A_nu, with (7),(8) holding with constants independent of nu. If A_nu empty use zero. For far nodes use the exact cardinal interpolants of [A58 rainbow cover](rainbow-cover-agent58.md), blob 4f40265496c753b2cae9e296ea366085791de1b4, section 5. In original axes put h'=1/(sqrt(2) kappa) and v_a=(a-y-i eta)/sqrt(2). The entire cardinal

    C_a(w)=exp(a_1 (w.conj(v_a)-|v_a|^2))
                 product_i sinc(pi(w_i-v_(a,i))/h')

is 1 at its own node and 0 at all other lattice nodes. Here a_1 is sufficiently small relative to the Fock norm; Gaussian completion using |sinc(z)|<=exp(|Im z|) gives C exp(-c|v_a|^2+C'kappa^2). Since all far nodes have |y-a|>=cK_0 kappa, their sum r_far has norm <=C exp(-c kappa^2-c|eta|^2) sum_a exp(-c|y-a|^2). Lattice packing and retaining half the spatial Gaussian bound this by C exp(-c'|eta|^2-c' dist(y,A)^2) uniformly. Combine the exact near and far residuals as r_near+r_far-r_near r_far, with smaller parameter for the factors. It interpolates 1 on all nodes, with norm <=C(q_near+||r_far||). No derivatives in y are needed here, so no smooth cube assignment is required. The actual global minimum q_A is bounded by this norm, and retains its own exact rank trace/submean. If |eta|>=C R(y), every group in the chosen near neighborhood satisfies its cutoff by the same tent argument as in section 3; far nodes already have the absolute Gaussian. This proves (9). If r(x)<=4 and |y-x|<=D_x/2, every near group of the chosen neighborhood is far enough from y (the global max includes all tents), and the far cardinal bound also gives the Gaussian in D_x and eta. This proves (10). Apply the general variable-cutoff profile criterion to obtain (5). A volume neighborhood contributes <=C kappa^(2d) using cutoff kappa and its enclosing radius O(kappa); a sufficiently dense neighborhood pays at most C n_nu kappa^(d-1). The compact-clump neighborhoods pay the same by Corollary 2. Summing and using bounded multiplicity proves the local claim.

## 7. Formal check, limitations, and next question

[VariableCutoff64.lean](../sims/VariableCutoff64.lean) checks six scalar statements (compact min-power budget, near and far tent comparisons, relative frequency threshold, square addition, and max/sum charge) with Lean 4.36.0-rc2 --error=hasSorry, standard axioms only or none. The geometric coloring, coherent estimates, local derivative absorption, exact profile partition and full-moment application are analytic, not Lean-formalized.

This extends A80's spatially separated heterogeneous common-width analysis to arbitrary overlapping cluster families with bounded enlarged ply, paying heterogeneous volume rather than a global maximum cutoff, and to independent local lattice clusterings. It is useful even when raw subsums have no stable norm decomposition. It does NOT prove that arbitrary lattice sets admit bounded-ply low-budget partitions. The rank-cap min(n_b,V_b) for sparse noncompact clusters is not retained in the all-p statement; A64 rotated-union-agent64.md covers that cap for a fixed number of groups and p>1. The all-p log-free arbitrary-oriented line-union result is also not established here. No resonance or arbitrary mixed-width claim. External priority and independent review remain open; no count change.
