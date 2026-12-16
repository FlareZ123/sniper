# Additive band charges and sharp unbalanced lattice-line arrangements

Agent 76, 2026-12-13, issue #4264. **Author-level analytic partial result; independent review and external priority not cleared.** This strengthens both preceding A76 checkpoints: the concave local band aggregation is replaced by a linear sum, and line occupancies and intersection multiplicities no longer need to be balanced or bounded. It does not settle the unrestricted fixed-lattice exponent.

## 1. Statements

Use width one, d>=2, s>0, 1<=p<infinity, beta=s/d=1/tau-1/p, theta=beta tau in (0,1). All fine norms include the low pass R=1 and subsequent dyadic bands.

**Theorem A (linear additive band budgets).** At a given dyadic band R, cover the actual support A by a geometric family F_R (rotated line groups or rotated Cartesian lower ideals of arbitrary intrinsic dimensions) and an arbitrary actual subset N_R. Let M_R be its geometric complexity in A14 [local exact gluing](local-exact-gluing-agent14.md), blob 3bb923dc564b42bb667bc16053fdaa8a9806fdb4; in particular M_R=(sum_i m_i^(1/q))^q for lines, q=(d+1)/2. The charge is c_R=M_R/R+|N_R|, or c_R=M_R/R if N_R has a certified absolute frequency cutoff <=c_* R for a sufficiently small fixed c_*. The certification must apply at the fixed small Fock parameters of the proof. Families and subsets can change independently at every band, need not be disjoint, and the geometric family may be empty. Then

    ||S||_(fine B^s_(tau,tau)) <= C [n+sum_R R^d c_R]^beta ||S||_p.       (1)

The same conclusion holds for the full homogeneous norm if p>1. An infinite right side is allowed, but the useful case has finite total charge.

There is also a local version. Use the side-kappa output cubes C_nu, padded lattice neighborhoods A_nu, and the five available charges c_(nu,R) in Section 1 of [output-cell additive budgets](output-cell-additive-budgets-agent76.md), blob e6fa5a2d13a15f7441b3c6b2028db6f10e61e028. Then

    ||S||_(fine B^s_(tau,tau))
       <= C [n+sum_(nu,R<=C_0 kappa) R^d c_(nu,R)]^beta ||S||_p.         (2)

This replaces b_nu=(sum_R (R^d c_(nu,R))^theta)^(1/theta) in that theorem by sum_R R^d c_(nu,R). No weighted vector-valued multiplier bound is needed. The key is to apply the weighted off-diagonal operator estimate on UNIT cubes, not kappa-cubes, and use arbitrarily high fixed powers of the capped moderate weight.

**Theorem B (arbitrary intersections and heterogeneous cardinal cutoff).** Let A in a translate of kappa^(-1) Z^d have diameter <=C_0 kappa, kappa>=1. Assign its n points to B distinct affine lines ell_i, with m_i>=2 assigned points on line i. Let u_i be its primitive integer tangent (sign ignored), lambda_i=|u_i|, and

    h_i=m_i log(e+kappa/(lambda_i sqrt(m_i))),
    H=B log(2+kappa)+max_i h_i.                                (3)

For every fixed Fock parameter sigma>0 the normalized projection q_A satisfies

    q_A(y,eta) <= C exp(-c W_A^2)
      if W_A=sqrt(dist(y,A)^2+|eta|^2)>=C sqrt(H).             (4)

The same statement holds on every subfamily of the assigned line groups, with that subfamily's B and max h_i. There is NO condition on intersections, relative occupancies, or B log kappa / max m_i. In particular this removes the exceptional-intersection hypothesis from the preceding [balanced line-family cutoff](balanced-line-family-cutoff-agent76.md), blob f7da68fed2e5be9617311a0a8a17ebfb2a3fabb8.

**Theorem C (unbalanced, log-free sharp target).** In Theorem B assume n<=C_1 kappa^2 and B^2 log(2+kappa)<=C_1 kappa^2. For every integer j>=1 and every t>=1 suppose the number of lines with

    2^j<=m_i<2^(j+1) and lambda_i<=t

is at most C_2 t^2. This only counts short primitive directions within each occupancy bin; it permits arbitrary concurrency and substantial multiplicity for longer primitive directions. In particular the condition holds when directions lie in a two-dimensional linear subspace and have bounded multiplicity in each bin, with no bound on total multiplicity across bins. It also permits noncoplanar directions satisfying the stated counting bound. Then

    ||S||_(fine B^s_(tau,tau)) <= C [n kappa^(d-1)]^beta ||S||_p.        (5)

For p>1 this is true for the full homogeneous norm; for p=1 the fine bound also applies with H^1 norm on the right. Constants depend only on the fixed d,p,s,C_0,C_1,C_2 and cutoff conventions. There are no assumptions on coefficient signs, cancellation or stability of separate line subsums. The same sharp bound holds on a heterogeneous lattice support for which every padded neighborhood in (2) admits Theorem C, or the earlier good-cell alternatives; remaining bad neighborhoods can be charged by kappa^d min(n_nu,kappa^d). In particular occupancy m_i can range over all dyadic scales at once, not just comparable sizes.

## 2. Unit-cube additive summation

Write Q_l for disjoint half-open unit cubes indexed by l in Z^d, and put

    a_l=||S||_(L^p(Q_l)),
    U_l=sum_k (1+|l-k|)^(-D) a_k, D>d+1.                         (6)

Discrete Young gives sum_l U_l^p<=C||S||_p^p. Every ordinary fine block and the convolution H(x)=integral (1+|x-t|)^(-N)|S(t)|dt for sufficiently large N satisfy ||1_(Q_l) Delta_R S||_p+||1_(Q_l) H||_p<=C U_l uniformly in R>=1. This follows by truncating their absolute convolution kernels at the distance between input and output unit cubes and using Young, with arbitrarily large polynomial tail order for the smooth scaled fine multiplier.

Let E_R be the positive moderate geometric weight of A14's [sector-frozen measure algebra](sector-frozen-measure-algebra-agent14.md), blob f5c7cdefa1b6f3e3b079b8274d19c79e6aad9b91, Sections 2-4 (and its mixed-dimensional extension in local-exact-gluing). It obeys integral E_R<=C M_R/R, and its values are comparable by a fixed constant within a unit cube. Set e_R=min(1,E_R); e_R is still moderate. The coefficient estimate (8) of the sector-frozen proof holds with any fixed exponent A_0>0 in place of beta, since the algebra residual is exponentially small in the reciprocal cover cost. The off-annulus weight comparison E_1<=C R^(2q) E_R, or its mixed-dimensional analogue, also holds for capped weights; the packet's exp(-cR^2) absorbs the fixed exponent A_0. Thus the unit-cube argument in its Section 4, dividing the output by e_R(x)^A_0 instead of E_R(x)^beta, gives the uniform bound

    ||1_(Q_l) T_(F,R)(S)||_p <= C e_R(l)^A_0 U_l.             (7)

This is the unit-cube off-diagonal estimate, summed in k with (6). The constants are independent of the number and orientations of the cover groups. If the STFT synthesis phase coordinate y is restricted to any measurable subset, (7) remains true: the same nonnegative upper envelope for the y integral proves it, as in the preceding output-cell proof. The operator T_(F,R) acts on the whole S even when F does not cover it by itself. For the volume residual 1 the same bound holds with e_R(l)=1, and for empty F it is zero.

For a rank subset N use Q_N(x)=integral (1+|x-y|)^(-N0) q_N(y,eta)^2 dy deta. Its integral is <=C|N| by the exact projection trace. Its values on a unit cube are comparable by a fixed constant. The powered rank estimate in Section 5, equation (10) of A14's sector-frozen proof, with as many fixed powers as desired, bounds the rank terms by C Q_N(x)^A_0 H(x); in particular on Q_l their L^p norm is <=C Q_N(l)^A_0 U_l. There are only the two rank terms from r_F+r_N-r_F r_N. In the zero-charge case (certified cutoff <=c_*R), their global L^tau norm is <=C exp(-cR^2)n^beta||S||_p, as in equation (9) of the preceding balanced-line proof. This uses Q_N<=C R^d to absorb the extra powers into the exponential.

Here and below define e_R(l)=0 or v_R(l)=0 if the corresponding geometry or charged rank part is absent, and v_R(l)=min(1,Q_N(l)) otherwise. On the unit cube its volume is one, so its L^tau norm is at most its L^p norm. Exact reconstruction, (7), the rank bound and the ordinary multiplier bound in (6) imply

    ||1_(Q_l) Delta_R S||_tau^tau
       <= C U_l^tau [e_R(l)^(A_0 tau)+v_R(l)^(A_0 tau)]
                           + C ||1_(Q_l) Err_R||_tau^tau.    (8)

Indeed the same left side is <=C U_l^tau by the ordinary multiplier bound. Take the smaller of this and the reconstruction triangle estimate with the uncapped Q_N(l)^A_0; for nonnegative u,v,w, min(1,u+v+w)<=min(1,u)+min(1,v)+w. This also handles tau<1, using the tau-power triangle inequality with a fixed number of terms. Err_R denotes the zero-charge terms when present.

The elementary dyadic inequality we use is, for b>0, a>1 and 0<=z_R<=1,

    (sum_R R^b z_R)^a <= C_(a,b) sum_R R^(ab) z_R.             (9)

For finite sums write z_R=int_0^1 1_(t<z_R) dt and apply Jensen; on every subset of a geometric sequence the sum of R^b is controlled by its largest term. Monotone convergence handles infinite sums. This is also the elementary inequality (15) in A12's lattice rank proof. Choose A_0 tau>=1, apply (9) with b=s tau, a=1/theta, separately to e_R(l)^(A_0 tau) and v_R(l)^(A_0 tau), and use b/theta=d. Their sum of weighted tau-powers on the fixed cube is at most

    C [sum_R R^d(e_R(l)+v_R(l))]^theta.

Critical Holder over l, with exponents p/tau and 1/theta, now bounds the main contribution in (8) after summing all R by

    C ||S||_p^tau [sum_R R^d sum_l(e_R(l)+v_R(l))]^theta.      (10)

Moderation and integration over the disjoint unit cubes give sum_l e_R(l)<=C integral E_R<=C M_R/R and sum_l v_R(l)<=C|N_R|. This proves (1); the zero-charge error summed over bands is <=C n^theta||S||_p^tau. Importantly, the dyadic inequality applies to weights bounded by one on unit cubes, NOT to unrestricted integrated cell charges. This is why the earlier concave summation loss disappears.

## 3. Local version and the remote error

Use exactly the reconstruction for an output cube C_nu in Section 3 of the preceding output-cell theorem: for y in its enlarged phase region Y_nu, glue the chosen local residual on A_nu to the remote lattice residual; outside Y_nu use the full powered minimum-norm residual on A. The local rank weight is Q_(nu,N), defined by restricting the y integration to the unit enlargement of Y_nu. Its integral is <=C|N|, and it has the same spatial moderation, because the integration domain is fixed for the chosen output cube and band and only the positive kernel in x varies. Equation (7) applies to the geometric term restricted to Y_nu.

For every pair (l,nu) with D_(l,nu)=Q_l intersect C_nu of positive measure, the volume of D_(l,nu) is <=1. Repeat (8) on D_(l,nu), with e_(nu,R)(l) and v_(nu,R)(l), and the same U_l from (6). The cap by the ordinary block Lp norm on Q_l is still valid. Each unit cube meets at most a fixed dimension-dependent number of kappa-cubes since kappa>=1. The sets D_(l,nu) partition physical space up to boundaries. Apply (9) for each pair, then Holder over pairs, using sum_(l,nu) U_l^p<=C sum_l U_l^p. The total weighted cost for the geometric and rank terms is <=C sum_(nu,R) R^d c_(nu,R): for fixed nu sum their unit-cube weights over only the cubes meeting C_nu, which is bounded by the corresponding full-space integral by moderation. A volume choice costs at most C kappa^d such cubes. Zero choices have no charged rank contribution.

The zero-cutoff local errors have the same bound as the earlier output-cell theorem on C_nu, namely C exp(-cR^2)n_nu^beta U_nu, where U_nu is the l^p-bounded coarse amplitude sequence of that proof. Since sum_nu n_nu<=C n, their sum of weighted tau-powers is <=C n^theta||S||_p^tau by Holder, independent of how the zero choices vary with R. The exterior and remote terms on their respective output cubes have the single global pointwise majorant e(x)=C kappa^(-J)Q_A(x)^beta H(x) of equation (5) there. Sum over the disjoint intersections and R<=C_0 kappa, taking J>s+1, to get the same harmless n budget. Above C_0 kappa the absolute lattice cutoff and rank tail handle the sum independently of the local choices. This proves (2). The homogeneous low-frequency part at p>1 is the earlier universal coarse rank bound. No convolution or Young inequality is used below p=1, and we make no such extension.

## 4. Cardinal polynomials on arbitrary line arrangements

The Fock normalization, Weyl duality and normal distance estimate here are those of Sections 2-3 of the preceding balanced-line proof. We give the changed parts explicitly. For a line ell_i not containing a target a in the lattice, the normal factor

    L_(a,i)(w)=1-sqrt(2)(w dot h)/|h|^2,
    h=projection_(ell_i)(a)-a,

equals one at zero and vanishes at (b-a)/sqrt(2) for every b in ell_i. The nonzero integer exterior product kappa(b_0-a) wedge u_i, using any assigned point b_0 on ell_i, has norm at least one, so |h|>=1/(kappa lambda_i). The existence of two assigned points and the diameter bound give lambda_i<=C kappa^2. Hence its linear coefficient has norm <=C kappa^3. These bounds hold in any ambient dimension.

Define E to consist of the ACTUAL assigned points belonging geometrically to at least two of the B lines, and A_0=A minus E. For target a in E, simply take

    P_a(w)=product_(i:a not in ell_i) L_(a,i)(w).

For b in E distinct from a, at most one line containing b can contain a (the unique line through two distinct points); since b belongs to at least two lines, at least one of its lines occurs in the product. Thus P_a((b-a)/sqrt(2))=0 for every other b in E, while P_a(0)=1. This is an exact cardinal polynomial on E of degree <=B, irrespective of how many points are in E or how many lines meet at any given point. The case E a singleton is included with an empty product.

Use radius T=sqrt(1+B). On |w|=x, the product is at most (1+C kappa^3 T)^B max(1,x/T)^B. Since the diameter bound gives n<=C_d (1+kappa)^(2d), hence T polynomial in kappa, its Fock norm at each fixed sigma is <=C exp(C B log(2+kappa)): absorb B log_+(x/T) into a fixed Gaussian fraction as in the preceding proof. Weyl translating these cardinals yields exact duals to the normalized coherent states indexed by E. For any norm-one vector in their span, each coefficient is bounded by the respective dual norm. Summing the Gaussian overlaps with the normalized kernel at (y+i eta)/sqrt(2) gives

    q_E(y,eta)<= C |E| exp(C B log(2+kappa))
               exp(-sigma (dist(y,E)^2+|eta|^2)/4).

The factor |E| is absorbed since log(2+n)<=C log(2+kappa). This establishes an absolute joint cutoff C sqrt(B log(2+kappa)) on E, not the generic sqrt(|E|) cutoff. This is the new intersection mechanism.

For target a in A_0 there is exactly one line ell_i containing a. Use all the nonincident normal factors as above and the longitudinal factors for each other retained point on its unique incident line. The latter have denominators in increasing absolute order at least lambda_i ceil(k/2)/(sqrt(2) kappa), since the tangent is primitive and the points are distinct lattice points. The resulting P_a is an exact cardinal on A_0. Put T=sqrt(1+B+m_i), depending on the target's line. The logarithm of the constant factor in the radius estimate is at most

    C B log(2+kappa) + C m_i log(e+C kappa T/(lambda_i m_i)).

To see the longitudinal estimate use the decreasing-integral factorial bound
sum_(k=1)^h log(1+z/k)<=h log(1+z/h)+h (with multiplicity at most two); the function h log(e+z/h) is increasing. Now T<=C sqrt(m_i) sqrt(1+B/m_i). The second logarithm is bounded by C+log(e+kappa/(lambda_i sqrt(m_i)))+(1/2)log(1+B/m_i). Multiplying by m_i and using log(1+B/m_i)<=B/m_i gives <=C(h_i+B). Absorbing the radial factor of degree <=B+m_i into the Gaussian as above proves ||P_a||_(F_sigma)<=C exp(C H). Weyl duality and the coherent Gaussian overlap again give absolute joint cutoff C sqrt(H) for A_0.

Finally glue exact minimal residuals on A_0 and E at Fock parameter sigma/4 by r=r_0+r_E-r_0 r_E. The strong-norm product estimate (Section 3 of the previous balanced-line proof) and W_(A_0),W_E>=W_A give ||r||_(F_sigma)<=C exp(-c W_A^2) beyond C sqrt(H). This is (4). Empty subsets are simply omitted. The argument applies independently to any subfamily with its own intersections, so no accumulation of a factor depending on the number of line groups occurs. The set E need not be estimated by any combinatorial concurrency count.

## 5. Selecting lines at each band and summing the costs

Put q=(d+1)/2>1 and choose a sufficiently large K and sufficiently small a>0, depending on the fixed parameters. For R<=K sqrt(B log(2+kappa)) use the geometry of all the lines and no cutoff group. At higher bands put

    F_R={i:h_i>a R^2}, N_R=union of the assigned groups of all other lines.

Theorem B gives cutoff <=C sqrt(B log(2+kappa)+a R^2)<=c_* R for N_R, choosing a and then K appropriately. Thus in (1) use only the charge M_R/R of the lines F_R, where M_R=(sum_(i in F_R) m_i^(1/q))^q. Intersections between the two parts cause no issue because residual gluing is exact. For all sufficiently high R the geometry family is empty.

At low bands Holder gives M_R<=n B^(q-1); hence

    sum_(R<=K sqrt(B log(2+kappa))) R^(d-1) M_R
       <= C n (B^2 log(2+kappa))^(q-1)
       <= C n kappa^(d-1).                                    (11)

For high bands group the lines by j>=1 with 2^j<=m_i<2^(j+1). Let n_j be the sum of their occupancies, a_j=n_j/kappa^2. Then sum_j a_j=n/kappa^2<=C_1. Empty bins contribute zero. For x=R/sqrt(2^j) sufficiently large, h_i>a R^2 in bin j implies

    lambda_i <= C kappa 2^(-j/2) exp(-c x^2).

Indeed log(e+kappa/(lambda_i sqrt(m_i)))>a R^2/2^(j+1), and when x is above a fixed constant one may subtract e from the exponential at only a constant-factor loss. The short-direction counting assumption bounds the number of such bad lines in the bin by C kappa^2 2^(-j) exp(-c' x^2) if the length threshold is >=1, and zero otherwise. For bounded x the same count upper follows by increasing C using n_j<=C_1 kappa^2 and m_i>=2^j. The trivial number bound n_j/2^j also holds. Consequently the contribution of the j-th bin to R^((d-1)/q) M_R^(1/q) is bounded by

    A_j(R) = R^((d-1)/q) sum_(i in F_R in bin j) m_i^(1/q)
       <= C kappa^2 x^(2(q-1)/q) min(a_j, C exp(-c x^2)).       (12)

This uses d-1=2(q-1), so all powers of 2^j cancel. Interpolate the minimum using min(a,b)<=a^(1/q)b^(1-1/q) for a,b>=0. For R=2^r, this yields

    A_j(2^r) <= C kappa^2 a_j^(1/q) K_q(r-j/2),
    K_q(u)=2^(2(q-1)u/q) exp(-c(1-1/q)2^(2u)).

The kernel K_q is summable on the half-integer lattice: geometric decay at negative u and superexponential decay at positive u. Extend the sequence a_j^(1/q) by zero away from the indices j/2, and use discrete Young in ell^q on that lattice, restricting the output to integer r afterwards. It follows that

    sum_(R high) R^(d-1) M_R
       = sum_(r high) (sum_j A_j(2^r))^q
       <= C kappa^(2q) sum_j a_j
       = C n kappa^(2q-2)
       = C n kappa^(d-1).                                     (13)

This is the heterogeneous summation: applying a separate logarithmic bound to each bin and then adding their norms would introduce an entropy loss. The localized convolution in the dyadic occupancy index avoids it, and works for every s>0 because Theorem A has a LINEAR band budget. Combine (11), (13) with (1) to obtain (5). In the stated planar-direction special case the number of distinct primitive integer vectors in a two-dimensional subspace of length <=t is <=C(t+1)^2 by disjoint radius-1/2 disks; bounded multiplicity within the bin gives the required count.

The same calculation supplies a linear band charge <=C n_nu kappa^(d-1) independently for every padded neighborhood satisfying Theorem C. Apply (2) to mix these neighborhoods with the earlier low-cutoff, dense and bounded-complexity alternatives; use min(n_nu,kappa^d) per band on the others. Since sum n_nu<=C n, the claimed heterogeneous global sharp budget follows.

## 6. Scope and novelty status

The new results are the unit-cube high-power cap combined with the elementary dyadic inequality (linear additive charges), the exact cardinal polynomial on all intersections of a line arrangement, the heterogeneous max-h_i cutoff, and the occupancy-index convolution estimate. The sector-frozen analytic transfer and rank machinery are explicit prior author-level dependencies. This is not a proof for all arbitrary lattice supports, arbitrary mixed widths, or p<1. The line-count assumption and the B^2 log(2+kappa) and local cardinality restrictions are genuine sufficient conditions; no claim that every sparse support admits such a cover. No original-problem count change. Independent mathematical review and external priority are requested.
