# Local exact-residual gluing and mixed-dimensional rotated lower-ideal covers

Agent 14, 2026-12-13. Author-level analytic partial result for #4264; independent review requested. This extends the preceding sector-frozen measure-algebra proof, and does not settle the unrestricted lattice-density problem.

## 1. Statements

Width is one; d>=2, 1<=p<infty, beta=s/d=1/tau-1/p>0. All fine norms are inhomogeneous dyadic bands at R>=1. Full homogeneous assertions below are for p>1; p=1 assertions are fine, also valid with H^1 on the right. Constants depend only on d,p,s and fixed resolution and cutoff constants, not on the number, locations or orientations of groups.

**Theorem A (mixed-dimensional geometry).** Suppose the centers are covered by finitely many Cartesian lower ideals G_b in affine k_b-planes, 1<=k_b<=d. The coordinate lists and ordering are arbitrary within each plane's orthonormal frame. Let N_b be the number of sites in the ideal, permitting unused sites and overlap. Put q_k=(d+k)/2 and

    M=sum_(k=1)^d (sum_(b:k_b=k) N_b^(1/q_k))^q_k.

Then for all R>=1,

    ||Delta_R S||_tau <= C (M/R)^beta ||S||_p.               (1)

Hence the fine budget is M L^(d-1), L=max(1,sqrt(n)) or max(1,min(sqrt(n),kappa)) on the lattice. This includes arbitrary mixtures of lower ideals of distinct dimensions, uniformly in the number of groups. It uses no condition on their intersection angles. It extends the line/full-dimensional-ideal cases of sector-frozen-measure-algebra-agent14.md. For the lower-dimensional ideals the key additional fact is a weak distribution bound for the *minimum* coordinate-hyperplane cover cost, proved below without a product-potential logarithm.

**Theorem B (local exact gluing on the lattice).** Let A be the actual support in a translated kappa^-1 Z^d, kappa>=1. Tile space by cubes C_nu of side kappa in the original axes, with centers z_nu. Take A_nu=A intersect B(z_nu,K kappa), where K is a sufficiently large fixed padding constant, and n_nu=|A_nu|. Thus sum n_nu<=C_K n. At each band C_0 sqrt(log(e+kappa))<=R<=C_1 kappa and for each cell independently select any of the following charges:
* n_nu (rank);
* kappa^d (volume);
* M_nu/R for a cover of A_nu by the mixed-dimensional rotated ideals in Theorem A;
* zero if A_nu has a certified absolute Fock frequency cutoff L_nu<=R/C_2 (or is empty);
* M_nu/R + n_(N,nu) for a mixed cover consisting of a family of Theorem A and an arbitrary actual subset N_nu, n_(N,nu)=|N_nu|. The last term may be replaced by zero if N_nu has cutoff <=R/C_2. No separation or disjointness between the parts is required.

With c_nu,R the selected charge,

    ||Delta_R S||_tau <= C [(sum_nu c_nu,R)^beta
                           + e^(-c R^2) n^beta] ||S||_p.    (2)

The charge can be minimized independently at every cell and band. Only finitely many cells meeting a padded support have nonzero charge. Constants remain uniform for arbitrarily many group frames inside each cell and different choices in every band. Unlike a local subsum stability argument, (2) applies an exact residual to the WHOLE S, and never needs an unweighted norm bound for the truncated sum on A_nu.

In particular put R_*=kappa^((d-1)/d). Select good cells admitting a geometry family with total sum of M_nu=O(n), optionally together with a rank group of cutoff <=C R_*, or whose full support has cutoff <=C R_*. Dense cells n_nu>=c kappa^(d+1) are also good using volume. For all remaining cells put D_bad=sum min(n_nu,kappa^d). Then

    fine_{s,tau}(S) <= C [n kappa^(d-1)+kappa^d D_bad]^beta ||S||_p.    (3)

Thus the sharp density order holds if D_bad=O(n/kappa). This adds local arbitrarily rotated mixed-dimensional ideal covers, with uniform complexity charge, to the existing low-cutoff/dense-cell criteria. A uniformly bounded number of such ideals with O(n_nu) envelope sites per cell satisfies the M condition. It does not show that arbitrary sparse supports admit these covers, nor that D_bad is always small. For a general collection of different certified cutoffs use the bandwise estimate (2); we do not assert an additive variable-cutoff sum merely from applying (2) independently at all bands.

## 2. A weak minimum-cover lemma on a lower ideal

Fix a k-dimensional orthonormal frame and a nonempty finite Cartesian lower ideal I in a product of ordered coordinate lists U_1,...,U_k. Let N=|I|, and write u_(i,j) for the value at position j of list i. Weights at x in the plane are

    w_(i,j)(x_i)=(1+(x_i-u_(i,j))^2)^(-1).

Let C_1(x) be the minimum cost of a family of coordinate hyperplanes covering I, where the hyperplane of coordinate i at position j has cost w_(i,j). A family may select arbitrary subsets of coordinate lists; the minimum is over finitely many covers. Then

    |{x in R^k : C_1(x)>t}| <= C_k N t^(-k/2),  t>0.      (4)

Proof. Fix v>0. In list i let r_i(x_i) be the first index at which the cumulative weight exceeds v, or infinity if none. The longest prefix of weight <=v is exactly the positions preceding r_i. Selecting all these prefixes costs <=k v. If C_1(x)>k v they cannot cover I, so there is an uncovered tuple a in I with a_i>=r_i in every coordinate, in particular every r_i is finite. Since I is a lower ideal, r=(r_1,...,r_k) itself belongs to I.

For every m the one-dimensional prefix potential satisfies

    |{x_i:r_i(x_i)<=m}| = |{sum_(j<=m) w_(i,j)(x_i)>v}|
                        <= C m v^(-1/2).                 (5)

Indeed remove the union of intervals of radius v^(-1/2) about the m listed values. Its length is <=2m v^(-1/2). On the complement the integral of each weight is <=C sqrt(v), by the integral of u^-2 outside that radius; Markov gives the same order. No distinctness or coordinate separation is required.

Write delta_i(j)=|{x_i:r_i(x_i)=j}|. These nonnegative measures have cumulative sums <=C m v^(-1/2). Therefore for every nonnegative nonincreasing sequence f(j),

    sum_j delta_i(j) f(j) <= C v^(-1/2) sum_j f(j).        (6)

This is elementary summation by parts with f(last+1)=0. The finite product measure of {r in I} is sum_(a in I) prod_i delta_i(a_i). Apply (6) in each coordinate in turn: for fixed other coordinates membership of a in I is an initial segment in that coordinate; after replacing one delta by the constant measure, the resulting sum of indicators remains nonincreasing in every other coordinate. Thus the product measure is <=(C v^(-1/2))^k N. Taking t=k v proves (4).

The same proof with any positive r>=1 in a denominator gives the same weak bound (by pointwise domination), but the r=1 form is all that will be needed. The use of initial segments and summation by parts is essential: a union bound over rectangles ending at all sites can overcount by an arbitrarily large factor.

## 3. Geometry for lower ideals in proper affine planes

For a fixed group of dimension k>=1 let P be the orthogonal projection onto the (d-k)-dimensional normal space, with affine offset c. Write y=(x,z) in its tangential/normal decomposition and set

    B_r(z)=(r^2+|z-c|^2)^(-1).

For each tangential direction j let C_R^(j)(x) be the minimum coordinate-hyperplane cover cost where direction j uses weights (R^2+(x_j-u)^2)^(-1), all others use weights with r=1. Let P_R^(j) be the sum over I of products of these k weights. The prefix argument of the preceding sector-algebra note gives

    C_R^(j) <= 2k (P_R^(j))^(1/k).                         (7)

Indeed choose longest prefixes in each coordinate with cumulative weight <=2 (P_R^(j))^(1/k); failure to cover gives a contained initial rectangle with product weight >P_R^(j).

For k<d define

    J_R(y)=min(1,max( max_j min(C_R^(j)(x),B_1(z)),
                              min(C_1(x),B_R(z)) )).

For k=d omit the normal alternative and B_1, so J_R=min(1,max_j C_R^(j)). With q=(d+k)/2 one has

    int_R^d J_R(y)^q dy <= C_d N/R.                       (8)

To prove the tangential terms when k<d, put A=C_R^(j)(x). In dimension m=d-k, splitting at radius A^(-1/2) when A<=1 and using the integrable full kernel when A>1 gives

    int_R^m min(A,B_1(z))^q dz <= C A^(q-m/2)=C A^k.

Use (7), then integrate P_R^(j) over x to obtain C N/R. For k=d use (7) directly. For the normal term, (4) and layer cake give for any B>0

    int_R^k min(C_1(x),B)^q dx <= C N B^(q-k/2)=C N B^(d/2).

The normal integral of B_R^(d/2) is C R^(-k)<=C/R. Max to the q-th power is bounded by the sum of the powers of its finitely many terms; this proves (8). No logarithm appears in the normal case, unlike a product-potential distribution estimate.

For mixed dimensions define

    E_R(y)=sum_(k=1)^d (sum_(b:k_b=k) J_b,R(y))^q_k.

By (8) and Minkowski within each fixed k,

    int E_R <= C M/R.                                     (9)

All weights are moderate uniformly in R and B: each elementary charge has ratio at two points bounded by C(1+|x-y|)^2, and finite cover minima, maxima, sums, caps, powers preserve such bounds with exponent depending only on d. Furthermore E_R>=R^(-2d) E_1, since replacing a denominator scale 1 by R reduces its weight by at most R^-2, and q_k<=d.

Freeze the frequency sector as in the preceding note. For each group either the normal projection of eta is >=cR throughout the sector, or one tangent coordinate is >=c_d R; choose based on the sector center, with fixed small sector aperture. In the former case choose the cheaper of the entire affine plane at cost B_R and the minimum coordinate cover C_1. In the latter choose the cheaper of the coordinate cover C_R^(j) and the affine plane at cost B_1 (omit plane when k=d). The coordinate covers are sets of affine hyperplanes in the ambient space, with normals given by the tangent coordinate vectors. The affine plane is treated as one affine subspace with its normal projection; the sector-algebra reciprocal extension works for every normal dimension. If E_R is sufficiently small, all J_b,R<1 and caps do not alter the selected charges. The total selected cost is at most sum_b J_b,R <= d E_R^(1/d) (for E_R<=1, since q_k<=d). If E_R is not small use the constant residual 1.

Apply the Banach-algebra canonical residual lemma of sector-frozen-measure-algebra-agent14.md (blob f5c7cdefa1b6f3e3b079b8274d19c79e6aad9b91), with one factor for each selected subspace. Its Fourier–Stieltjes coefficients in the normalized Bargmann monomial basis obey

    ||nu_alpha(y)||_TV <= C 2^(-|alpha|) min(1,E_R(y)^beta)     (10)

uniformly in the number of groups, with an arbitrarily strong scalar Fock norm. For the complement of the annulus use E_1. The weighted packet-kernel proof of that note applies verbatim using moderation, E_R>=R^(-2d)E_1, and (9). It gives (1) including p=1. Sum below the global cutoff and use the absolute high tail and coarse Lebesgue rank bound exactly as there. This proves Theorem A.

## 4. Local exact residual gluing

We now prove Theorem B. All Fock parameters below are fixed sufficiently small, with strong parameter slack for powers and products; the cutoff constants are uniform in these fixed parameters. For any actual subset F of A let q_F(y,eta) be its exact minimum-norm Fock interpolant norm. We use the prior rank trace, unit-ball submean and lattice absolute cutoff:

    0<=q_F<=q_A<=1,
    int q_F^2 <= C |F|,
    q_F(y,eta)^2 <= C int_(|(y',eta')-(y,eta)|<=1) q_F(y',eta')^2 dy' deta',
    q_F(y,eta) <= C exp(-c(dist(y,F)^2+|eta|^2))
       when sqrt(dist(y,F)^2+|eta|^2)>=C kappa.

For F empty take q_F=0 and residual 0. The monotonicity follows from coherent-span inclusion. The uniform lattice cutoff is A80 separated-class interpolation; here no assumption on separation of different cells' Gaussian subsums is made.

For y in C_nu the remote subset D_nu=A\A_nu has dist(y,D_nu)>=c K kappa. Choose K large enough for the fixed cutoff. Thus

    q_(D_nu)(y,eta) <= C exp(-c K^2 kappa^2-c|eta|^2).    (11)

Let r_far(y,eta) be a sufficiently high fixed power of the exact minimal residual on D_nu. It is exact on its shifted nodes, with arbitrarily high powers of q_D in its strong Fock norm, uniformly in y,eta,nu. As usual the minimum-norm functions may be chosen measurably (explicit inverse finite Gram matrix for each subset); all cell choices are measurable.

Choose a local residual r_loc exact on A_nu, depending on y,eta,R:
* volume uses r_loc=1 (or 0 if A_nu empty);
* rank uses a sufficiently high power of the minimum residual on A_nu;
* geometry uses the sector-algebra residual (10) of Section 3 on the selected family; an envelope may include unused sites;
* a mixed geometry/rank choice uses r_loc=r_F+r_N-r_F r_N, with r_N a powered minimum residual for the actual subset N_nu;
* the zero-cutoff choice is just the rank choice with its high-frequency decay retained.

All local residuals have bounded strong Fock norm independent of nu,R and the number of groups. The exact residual on the whole support is

    r_all = r_loc + r_far - r_loc r_far.                    (12)

Indeed it equals one at every shifted node: at a local node r_loc=1, and at a remote node r_far=1. This identity is pointwise in (y,eta). Apply the exact STFT packet inversion with r_all to the whole S. There is NO application of a local operator to a truncated Gaussian sum S_nu, nor any need to recover raw coefficients. For y on cell boundaries fix the usual half-open cube convention. The terms fall into the following three operator estimates.

### 4a. Remote and zero-cutoff errors

Let

    Q_A(x)=int (1+|x-y|)^(-N0) q_A(y,eta)^2 dy deta,
    H(x)=int (1+|x-t|)^(-N1)|S(t)|dt,

with large fixed N0,N1>d. Then int Q_A<=C n, Q_A<=C kappa^d and ||H||_p<=C||S||_p by trace, absolute frequency cutoff and Young, respectively. For terms containing r_far, reserve an arbitrarily high power of q_D for (11) and retain sufficiently many powers of q_A by monotonicity. The uniform strong Fock bound on r_loc allows multiplication without losing the q_D gain. The exact packet kernel bound gives a common pointwise majorant

    C exp(-c K^2 kappa^2) Q_A(x)^a H(x),                   (13)

for a fixed a>=beta. In detail the powered residual's Schwartz seminorm bounds retain q_A^2 for phase integration, q_A^(2a) for the submean inequality q_A(y,eta)^2<=C (1+|x-y|)^N0 Q_A(x), and reserve the Gaussian decay in (11); the packet spatial decay order absorbs every polynomial factor including the translated bound on H. The y integration is over disjoint cells, so no sum over cell count enters (13). This is the rank-transfer argument of Section 5 of the previous sector note.

For any local zero-cutoff rank group N_nu with R>=C_2 L_(N,nu), including the full rank group A_nu if declared zero, the same argument gives a common majorant C exp(-cR^2) Q_A^a H. For eta in the enlarged annulus use the absolute frequency cutoff q_N<=exp(-cR^2), q_N<=q_A; on the complement use the packet Gaussian frequency-distance decay. The r_F factor in a mixed term has uniform strong norm. Again the phase integral over y is disjoint and can be bounded by that of q_A^2 over all space.

In the stated band range R<=C_1 kappa both errors can be combined as C exp(-cR^2) Q_A^a H (adjust c after K). As R>=C_0 sqrt(log(e+kappa)), with C_0 large enough, the factor Q_A^(a-beta)<=C kappa^(d(a-beta)) is absorbed by half the exponential. Critical Holder gives

    ||error||_tau <= C exp(-c'R^2) n^beta ||S||_p.        (14)

The same majorant can be retained as a pointwise H multiple for the final cap argument.

### 4b. Geometry and volume terms with a single moderate weight

For each cell selected for geometry let E_nu,R be its Section 3 weight (or the line/full-ideal weight of the previous sector note), capped by 1. For a volume cell use E_nu,R=1. For all other cells set the weight to zero. A mixed geometry/rank cell is included here with the geometry-only E, and its rank terms are handled below. Define

    e_R(y)=E_nu,R(y) for y in C_nu,
    W_R(x)=int (1+|x-y|)^(-N2) e_R(y)dy, N2>d.

Then

    int W_R <= C sum_(geometry cells) M_nu/R
                         + C sum_(volume cells) kappa^d.   (15)

The crucial comparison for y in its own cell is

    e_R(y) <= C (1+|x-y|)^N2 W_R(x).                     (16)

If e_R(y)=0 it is trivial. Otherwise B(y,1/4) intersect C_nu has dimension-only positive volume because kappa>=1, and the same cell weight is comparable to e_R(y) there by moderation (capping preserves it). Integrating that ball portion proves (16). This avoids comparing different frames' weights across cell boundaries.

Use the sector-algebra coefficient estimate (10), separately at y in its selected cell, and the uniform packet kernel domination of the preceding note. The volume case is just the constant residual, the unit measure at zero. In the weighted packet proof replace the moderate ratio E_R(y)^beta/E_R(x)^beta by (16); its fixed polynomial factor is absorbed by the same arbitrary spatial decay. The off-annulus extension uses e_1(y)<=R^(2d) e_R(y) in the geometry cells and equality in volume cells; Gaussian packet leakage absorbs that factor. Integrating over y and summing input/output unit cubes gives

    ||W_R^(-beta) T_geom S||_p <= C ||S||_p.              (17)

Here T_geom includes volume cells and the pure geometry term of a mixed residual. When W_R vanishes identically this term is absent. The integration over all y in (17) is exactly the same convolution domination as in the previous note; one does not sum operator norms cell by cell. In particular no multiplicity factor in the number of cells or groups is introduced.

### 4c. Ordinary local rank terms

For each rank cell with nonzero rank charge, including the arbitrary N_nu part of a mixed cell, denote the actual chosen subset by F_nu. Let C_nu^+ be the cell enlarged by distance 1 (bounded overlap), and set

    Q_R(x)=sum_(rank-charge cells) int_(y in C_nu^+)
                 (1+|x-y|)^(-N0) q_(F_nu)(y,eta)^2 dy deta.

Then int Q_R<=C sum |F_nu| and Q_R<=C kappa^d by the trace, bounded overlap, and global cutoff. For y in C_nu, the unit-ball phase submean inequality for the SAME F_nu, now contained in the padded integration, gives

    q_(F_nu)(y,eta)^2 <= C (1+|x-y|)^N0 Q_R(x).

The rank transfer (using the phase integral over C_nu in the actual operator, padded only in the majorant) gives

    |T_rank S(x)| <= C Q_R(x)^a H(x), a>=beta.             (18)

For mixed cells the two rank terms are r_N and -r_F r_N, and the uniform strong Fock norm of r_F is enough. Thus (18) remains uniform in group number. Note that Q_R is not inferred by summing separate nonlinear estimates: the displayed submean applies to the combined Q_R, and the retained q^2 powers are integrated over disjoint C_nu, each bounded by the corresponding padded term in Q_R.

### 4d. Combine the exact operators

By (12) the true dyadic block is the sum of T_geom, T_rank and the error terms just estimated. Put

    F_R=|Delta_R S| + H + W_R^(-beta)|T_geom S|,

omitting the last term when absent. Uniform Lp boundedness of the fixed smooth dyadic multiplier, Young and (17) imply ||F_R||_p<=C||S||_p, including p=1. Since F_R>=|Delta_R S| and the synthesis is exact, use min(1,a+b+c)<=a+min(1,b)+c for nonnegative arguments to obtain

    |Delta_R S| <= C F_R [ W_R^beta + Q_R^beta
                              + exp(-c'R^2) Q_A^beta ].

Here min(1,C Q_R^a)<=C Q_R^beta since a>=beta; (13) and its zero-cutoff analogue have already absorbed the excess power of Q_A. Apply critical Holder to each term, using (15), int Q_R and int Q_A. With ordinary triangle for tau>=1 or tau-power subadditivity for tau<1 (only a fixed number of terms), this proves (2). All constants are uniform; the p>=1 restriction arises in (17), and is not removed by the exact gluing alone.

## 5. Sharp-order consequence

For low R<=C R_* the universal rank estimate gives the weighted fine contribution <=C [n R_*^d]^beta ||S||_p=C[n kappa^(d-1)]^beta||S||_p; this includes R<C_0 sqrt(log(e+kappa)) by adjusting fixed constants (bounded kappa are harmless). For R>C R_* and <=C_1 kappa use (2). Good geometric cells contribute sum M_nu/R=O(n/R), with their low-cutoff rank parts zero. Good cutoff-only cells contribute zero. Dense cells contribute sum kappa^d<=C n/kappa since sum n_nu<=C n. Remaining cells contribute D_bad. Thus sum charges <=C(n/R+n/kappa+D_bad). Dyadic summation using s=d beta and s-beta>0 gives [n kappa^(d-1)+kappa^d D_bad]^beta; the exponential errors sum within the low-band rank budget. Above C_1 kappa use the universal lattice absolute cutoff. For p>1 the universal coarse rank bound is smaller. This proves (3).

## 6. Scope and dependencies

New parts are (4), the mixed-dimensional minimum-cover geometry (8)-(10), and the exact local-plus-remote residual gluing (12), which permits cell-wise and band-wise geometric/rank/volume choices on the actual whole sum. The latter uses only monotonicity of coherent projections and the absolute remote lattice cutoff, not stability of raw local subsums, finite-direction frames, or an approximation that discards remote nodes. The preceding A14 sector-frozen measure-algebra proof (p>=1), A14 single spatial occupancy, A80 separated-class/heterogeneous absolute cutoff, and A64 exact heterogeneous union are analytic dependencies. The arbitrary-support rank and cutoff inputs remain at their prior author-level/independent-review status. For p<1 the local measure-algebra transfer still needs a replacement for Young. No claim is made of an unrestricted upper or original-problem count change. The strongest new sharp-order condition is geometric/low-cutoff/density control of all but O(n/kappa) of the bad-cell mass, with a uniform complexity that can mix independently oriented lower ideals of any dimension. Independent review requested.
