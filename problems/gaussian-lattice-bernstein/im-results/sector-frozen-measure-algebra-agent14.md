# Sector-frozen hyperplane covers in the measure algebra: uniform logarithm-free Lebesgue bounds

Agent 14, 2026-12-13. Author-level analytic result; independent review requested. Partial result for #4264, not a resolution of the unrestricted arbitrary-support question.

## 1. Statement

Normalize the width to one. Write beta=s/d=1/tau-1/p>0, d>=2, 1<=p<infty. For a finite sum S of Gaussian translates let n be the number of distinct centers. Let L=max(1,sqrt(n)) for real centers, or L=max(1,min(sqrt(n),kappa)) for centers in a translate of kappa^(-1) Z^d. Use a smooth inhomogeneous dyadic decomposition Delta_R, R=1,2,4,..., with the low-pass block at R=1. Constants below depend only on d,p,s and fixed window/cutoff conventions.

**Theorem A (unlimited rotated groups, no logarithm).** Suppose the support is covered by finitely many sets of either one of the following types:
* affine-line groups, of sizes m_b, with independently arbitrary lines, intersections, orientations, and locations. Set q=(d+1)/2 and M=(sum_b m_b^(1/q))^q;
* Cartesian lower ideals of N_b sites, in independently arbitrary orthonormal frames, with arbitrary coordinate lists and orders. Set q=d and M=(sum_b N_b^(1/q))^q.

One has, at every R>=1,

    ||Delta_R S||_tau <= C (M/R)^beta ||S||_p,                 (1)

and consequently

    ||S||_{B^s_{tau,tau}} <= C [M L^(d-1)]^beta ||S||_p.       (2)

The full homogeneous version holds for p>1, using the existing universal coarse budget C n^beta. For p=1 the fine assertion applies in particular with ||S||_{H^1} on the right; no full homogeneous assertion is made at the resonant Hardy exponent. The constants are independent of the number of groups. A cover can overlap, or include unused sites; charge its stated sizes, while L uses the actual support size. No stability of raw component sums is assumed.

For B lines, M<=B^((d-1)/2) sum m_b; for B ideals, M<=B^(d-1) sum N_b. This gives the sharp lattice density exponent for a bounded number of rotated groups, with an explicit polynomial B dependence. More importantly the constant multiplying M is uniform in B, even when B grows. This removes the log(2+L)^(6 q beta) from A76's uniform rotated-cover bound in the Lebesgue range, while avoiding the uncontrolled dependence on B in the product-of-rotated-multiplier approach of A64. It does NOT remove the M/n loss for arbitrary supports and does not prove a Hardy p<1 logarithm-free estimate.

**Theorem B (one additional arbitrary cutoff group).** In addition to either family, allow an arbitrary subset N of n_N centers with a certified absolute joint Fock cutoff L_N>=1, meaning its normalized projection q_N(y,eta) has absolute Gaussian decay outside |eta|<=C L_N (a joint spatial cutoff is also sufficient). For a real-center set L_N=sqrt(n_N) is always available, and for lattice centers min(sqrt(n_N),kappa) is available. Then

    ||S||_{B^s_{tau,tau}} <= C [M L^(d-1)+n_N L_N^d]^beta ||S||_p.    (3)

Here the sum S may have arbitrary cancellations between the families; L uses the total actual support. If either family is empty omit its term. The same full homogeneous p>1 convention applies.

## 2. Sector geometry

Use a fixed finite smooth partition in eta/R of an enlarged annulus on which |eta| is comparable to R, R>=2. Each sector lies in a fixed small angular ball about a unit vector omega. The number of sectors depends only on dimension. For a line with tangent v and orthogonal projection P onto its normal space, at least one of |v dot omega| and |P omega| is >=1/sqrt(2). Choose that alternative, with a fixed tie-breaking rule. On the whole sector the chosen component of eta has size >=cR. For an ideal in its own orthonormal frame choose a coordinate with |omega_j|>=1/sqrt(d); its component is >=c_d R on the whole sector after reducing sector width. This permits different choices for arbitrarily many rotated groups without refining the partition with B.

For an affine line group b, write its transverse coordinate c_b, longitudinal list U_b, and y=(y_parallel,y_perp) in that frame. Put

    A_b,r(y)=sum_(u in U_b) [r^2+(y_parallel-u)^2]^(-1),
    B_b,r(y)=[r^2+|y_perp-c_b|^2]^(-1),
    J_b,R=max(min(A_b,R,B_b,1), min(A_b,1,B_b,R)),
    E_R(y)=(sum_b J_b,R(y))^q, q=(d+1)/2.

If the longitudinal component is high, choose either all hyperplanes {x_parallel=u} with cost A_b,R or the affine line (one affine subspace with normal projection P) with cost B_b,1, whichever is cheaper. If the transverse component is high, use the cheaper of A_b,1 and B_b,R. The chosen cover depends only on y,R and sector, not on eta within that sector. Each selected affine subspace H_j has a normal projection P_j, a real normal offset a_j=c_j-P_j y, and a scale r_j=1 or R, with a high |P_j eta|>=cR certificate if r_j=R. Its charge is lambda_j^(-2), lambda_j=sqrt(r_j^2+|a_j|^2). The sum of charges across all line groups is at most E_R(y)^(1/q).

For an ideal b, use weights w_(i,t)=[r_i^2+(y_i-t)^2]^(-1), where r_i=R in the high coordinate and 1 otherwise. Let P_b=sum over the ideal of products of d weights. Choose in each coordinate the longest initial segment of the ordered list with sum of weights <=2 P_b^(1/d). If an ideal site were uncovered, the rectangle of prefixes up to and including that site's coordinates would belong to the ideal, and its product weight would exceed P_b, a contradiction. Thus these hyperplanes cover the ideal, at total cost <=2d P_b^(1/d). Define

    E_b,R(y)=sum_(a in ideal b) sum_j [R^2+(y_j-a_j)^2]^(-1)
                             prod_(i!=j) [1+(y_i-a_i)^2]^(-1),
    E_R=(sum_b E_b,R^(1/d))^d.

The total charge across all groups is at most 2d E_R^(1/d). For R=1 and for the complement of the enlarged annulus, use the same spatial cover with all r_i=1, no high certificate required. Denote the latter weight E_1.

All these weights are positive for nonempty families, and moderate uniformly in R,B and frames: E_R(y)/E_R(x)<=C_d(1+|x-y|)^{C_d}. This follows from the elementary moderate ratio for (r^2+|a-y|^2)^(-1) with r>=1, preserved under sums, products, minima, and positive powers. Also E_R>=R^(-2q) E_1 (in the ideal case even R^(-2) E_1), up to a dimension constant.

**Spatial integral.** In both cases,

    int E_R(y) dy <= C M/R.                                  (4)

For ideals, each product in E_b,R has integral C_d/R by separation of variables, so Minkowski for L^d proves (4). For lines, first fix A=A_b,R. In dimension d-1, integration of min(A,(1+|z|^2)^(-1))^q is <=C A: for A<=1 split at |z|=A^(-1/2), using 2q=d+1>d-1; for A>1 use the integrable full kernel. Integrate A_b,R along the line to get C m_b/R. For the other minimum, A_b,1 satisfies the weak estimate |{t:A_b,1(t)>v}|<=C m_b v^(-1/2), v>0: remove the intervals of radius v^(-1/2) about all u, and apply Markov on their complement using integral tails <=C sqrt(v) per u. Layer cake gives

    int min(A_b,1(t), B_b,R)^q dt <= C m_b B_b,R^(q-1/2).

The transverse integral is C/R because q-1/2=d/2. Bounding max by sum in the q-th power and using Minkowski in L^q proves (4). This geometry is the A76 cover geometry; the new part is the uniform transfer without any logarithm.

## 3. Exact hyperplane factors in a convolution Banach algebra

Let A be the commutative unital complex Banach algebra of finite complex Borel measures on R^d under convolution, with total variation norm. Identify its elements with Fourier–Stieltjes transforms (a pointwise multiplicative evaluation at every real eta). A scalar constant is represented by that constant times the point mass at zero. All Fourier normalization constants are harmless, chosen consistently.

A selected affine subspace with normal projection P_j and offset a_j gives, at a shifted Bargmann node v_c=(c-y-i eta)/sqrt(2), the exact complex-linear form

    ell_j(w;eta)=sqrt(2) (P_j w dot (a_j+i P_j eta)) /
                         (|a_j|^2+|P_j eta|^2).             (5)

The dot product is bilinear. If c lies on the selected subspace, ell_j(v_c;eta)=1 whenever the denominator is nonzero. We now extend the coefficients as A elements on the whole eta space, agreeing with (5) on the chosen sector, and obtain

    ||ell_j(w)||_A <= C_d |w| / lambda_j.                     (6)

Here we only need covers with total charge sufficiently small. In particular every r_j=1 term then has |a_j|>=1. If |a_j|>=lambda_j/2, use the full symbol (a+i xi)/(|a|^2+|xi|^2) on the normal space. Scale by |a|. At unit scale it is smooth at zero, with symbol order -1 at infinity; its inverse Fourier transform is L^1 with uniform norm. Explicit proof: a compact low-frequency piece has uniformly bounded L^1 inverse transform by integration by parts; on each dyadic annulus of radius 2^k the rescaled C^K norms are O(2^(-k)), K>dim normal space, giving L^1 inverse-transform norms O(2^(-k)), summable. The vector direction a/|a| costs only a dimension constant. Rescale to obtain O(1/lambda_j).

Otherwise r_j=R and |a_j|<C R, and the sector guarantees |P_j eta|>=cR. Multiply the normal-space symbol by a fixed smooth radial cutoff in xi/R vanishing near zero and equal to one for |xi|>=cR. Scale R. The compact part has bounded derivatives uniformly even at a=0, and the dyadic tail again has order -1. Thus the bound is C/R<=C'/lambda_j. Lift the measures from the normal subspace to the ambient space by the isometric embedding; total variation does not increase. This proves (6) independently of rotations and the number of selected subspaces. For the off-annulus spatial cover there are only r_j=1 factors and the full symbol is used.

### Banach-algebra residual lemma

Suppose ell_j(w) are complex-linear A-valued forms with norm <=s_j |w| and mu=sum_j s_j^2. For sufficiently small fixed mu_0 and any chosen small a>0, there is an entire A-valued r(w) such that at every real evaluation eta where the ell_j cover the shifted nodes, r(v_c;eta)=1 for each node, and

    ||r(w)||_A <= C_a exp(-c_a/mu) exp(a |w|^2/8).           (7)

If mu>=mu_0 use r=1 instead. For the small case set

    H(w)=prod_j (1-ell_j(w)) exp(ell_j(w)).

For any Banach algebra element z, the power series (1-z)e^z=1-sum_(k>=2)(k-1)z^k/k! gives norm <=1+C||z||^2 when ||z||<=1, and direct triangle gives <=(1+||z||)e^(||z||)<=exp(C||z||^2) otherwise. Therefore ||H(w)||<=exp(C mu|w|^2). On |w|<=rho=epsilon/sqrt(mu), each ||ell_j||<=epsilon<1/2. The convergent algebra log series log(1-ell_j)+ell_j has norm <=C||ell_j||^2. Its sum proves H invertible there, with ||H^(-1)||<=C independent of the number of factors.

Let Q be the Taylor polynomial of total degree K=floor(c_a rho^2) of H^(-1) at zero. The homogeneous terms, evaluated at w, have norm <=C(|w|/rho)^k by the one-complex-variable Cauchy formula along complex lines. Hence on |w|<=rho/2,

    ||1-HQ|| <= C 2^(-K).

Outside this ball, ||1-HQ||<=1+C(K+1)exp(C mu|w|^2+
K log_+(|w|/rho)). Since log_+ t<=t^2 for t>=1, choose mu_0 and c_a small enough that the last exponent is <=a|w|^2/32. The additional factor K+1 and a fixed exponential in -rho^2 are absorbed by the remaining exp(a|w|^2/8) on |w|>=rho/2. Inside the ball K>=c'_a/mu for sufficiently small mu. Thus r=1-HQ satisfies (7). Exactness follows pointwise from H(v_c;eta)=0 by (5); all algebra evaluations are multiplicative. This argument uses the norm of the **sum of squares** of coefficient bounds, not their sum or a number-of-factors constant.

### Hermite expansion

Fix a sufficiently small a in (7). Write r(w)=sum_alpha nu_alpha w^alpha/sqrt(alpha!), with coefficients in A. The standard Gaussian coefficient extraction identity (integrate against the conjugate normalized monomial after scaling u=sqrt(delta)w) and Cauchy–Schwarz give

    ||nu_alpha||_A <= C exp(-c/mu) delta^(|alpha|/2),

for delta=1/4: indeed ||r(u/sqrt(delta))||<=C exp(-c/mu) exp(a|u|^2/(8delta)), whose square is integrable against e^(-|u|^2) if a is small. The identity follows first on bounded polydisks by termwise integration and then by Gaussian domination. In the large-mu case r=1 and only nu_0 is nonzero. With the sector covers of Section 2 and (6), this yields

    ||nu_alpha(y)||_A <= C 2^(-|alpha|) min(1,E_R(y)^beta)     (8)

and the E_1 analogue for the off-annulus cover. To see the power bound when mu is small, use mu<=C E_R^(1/q) and exp(-c/mu)<=C_beta mu^(q beta); when mu is large, E_R is bounded below. If a family is nonempty then mu>0; empty supports need no residual. Parameters and cover choices are measurable: there are finite candidate covers for a given finite support, ties are fixed, and on each chosen branch the symbol extensions depend measurably on the offsets, continuously away from the prescribed nonzero-denominator boundaries. The Taylor degree is piecewise constant. Hermite functions and their fixed Schwartz seminorms have at most polynomial growth in |alpha| (by creation/annihilation operators and Sobolev embedding). Thus inverse Bargmann expansions converge absolutely in all fixed Schwartz seminorms for each real eta.

## 4. Weighted transfer in L^p, p>=1

We give details to ensure the uniform B dependence. In the standard width-one Bargmann/STFT normalization (a harmless fixed rescaling of the physical variables), an entire residual with r((c-y-i eta)/sqrt(2);eta)=1 on the shifted centers gives an exact reproducing identity for S:

    V_g S(y,eta) = <S, M_eta T_y rho_(y,eta)>,

where g is the normalized Gaussian and rho is the inverse Bargmann transform of r. This follows atom by atom from the reproducing-kernel formula: the pairings with the shifted modulated coherent states agree with the Gaussian pairing since their normalized evaluation is 1. If the conjugate/sign convention for STFT is reversed, replace eta by -eta and conjugate the Fourier coefficients; the norms are unchanged.

Apply the fixed dyadic multiplier to STFT inversion. Write the resulting synthesis integrand, up to fixed constants, as

    exp(i(x-t) dot eta) H_R(x-y,eta) overline(rho_(y,eta)(t-y)) S(t),

integrated in t,y,eta, where

    H_R(u,eta)=int exp(i u dot xi) m_R(xi+eta) ghat(xi) dxi.

Here m_R is the smooth compactly supported dyadic multiplier (low-pass at 1). The residue can be chosen separately on each sector because the identity is exact pointwise in (y,eta). Insert the smooth sector partition chi_(omega,R)(eta) and the complementary off-annulus cutoff. Expand rho in Hermite functions h_alpha(t-y) with scalar coefficients given by the evaluations of nu_alpha(y), as in (8).

For a sector, the inverse Fourier transform of H_R(u,eta) in eta is, up to conventions and sign, check m_R(v) g(u-v). For x in a unit cube Q_l, any chosen N,

    |g(x-y-v)| <= C_N (1+|l-y|)^(-N) (1+|v|)^N.

The absolute inverse-transform kernel of H_R(x-y,eta) chi_(omega,R)(eta) is therefore dominated by

    (1+|l-y|)^(-N) K_R(v),
    K_R=C_N (|check m_R|(1+|.|)^N)*|check chi_(omega,R)|,

whose L^1 norm is uniformly bounded for R>=1 by scaling of smooth compact multipliers. This domination is uniform in x in its cube, not merely a bound on the L^1 norm for each x. Multiplication by the evaluation of nu_alpha(y) (or its conjugate) amounts to convolution with its measure (or reflected conjugate measure). The modulus kernel is dominated by convolution with its total variation. On the input cube Q_k,

    |h_alpha(t-y)| <= C_N (1+|alpha|)^C (1+|k-y|)^(-N).

Divide the output by E_R(x)^beta, absorbing the ratio E_R(y)^beta/E_R(x)^beta into a polynomial in 1+|l-y| by moderation. Young's inequality for the dominating convolution kernel, followed by Minkowski in y (valid for p>=1), gives for this sector operator T

    ||1_Q_l E_R^(-beta) T(S 1_Q_k)||_p
      <= C_N (1+|l-k|)^(-N') ||S||_(L^p(Q_k))

for any desired N', by choosing N sufficiently large and summing the exponentially decaying Hermite coefficient series. To justify the y integration, the product of the two polynomial spatial factors has integral O((1+|l-k|)^(-N')); the number of sectors is fixed. Discrete Young in the cube indices proves

    ||E_R^(-beta) T S||_p <= C ||S||_p.                       (9)

The complementary cutoff uses the spatial cover E_1. Choose the enlarged annulus so that eta outside it is separated from supp m_R by c(R+|eta|). The Gaussian in the definition of H_R yields, for any fixed derivative orders in eta and any N, a bound

    C_N (1+|u|)^(-N) exp(-c(R^2+|eta|^2))

on H_R times the complementary cutoff and its eta derivatives. This follows by integrations by parts in xi for the u decay, since xi+eta in supp m_R forces |xi|>=c(R+|eta|), with all derivatives retaining Gaussian decay. Integration by parts in eta gives a dominating inverse kernel bounded by C_N (1+|l-y|)^(-N) exp(-c'R^2)(1+|v|)^(-N). Use the same argument with E_1; E_R>=R^(-2q) E_1 means exp(-c'R^2) absorbs the ratio penalty. R=1 is just the spatial cover and the full smooth packet kernel with no angular decomposition. This proves (9) for the entire exact reconstruction Delta_R S.

The manipulations can first be done with bounded integrals and finite Hermite truncations; the estimates just proved dominate the limits. For finite Gaussian sums the STFT inversion and exact replacement agree pointwise, with absolute convergence of the synthesis since the residual Schwartz seminorms are uniform and the packet is integrable in (y,eta) for each R. In particular there is no assumption of Lp multiplier boundedness for products of different rotated frames.

Holder, applied with 1/tau=1/p+beta, gives

    ||Delta_R S||_tau <= ||E_R||_1^beta ||E_R^(-beta) Delta_R S||_p.

It applies even if tau<1 since the Holder exponents for the tau-th power are p/tau and 1/(beta tau), both >1. Equations (4) and (9) prove (1). Summing R^{s tau} (M/R)^{beta tau} for R<=C L is geometric because s-beta=(d-1)beta>0. For R>C L use the existing arbitrary-support absolute Gaussian cutoff and rank transfer, which bound the remaining weighted dyadic sum by C n^beta ||S||_p (indeed with Gaussian tails). As n<=sum group sizes<=M, this proves (2). The coarse p>1 bound is the universal rank-based one, independent of geometry.

## 5. Heterogeneous union

Let r_F be the residual from the preceding construction for the line or ideal family, with uniform arbitrarily strong Fock bound on each sector, and r_N be a powered exact minimal Fock residual for the arbitrary cutoff group N, at the same (y,eta). The function

    r_all = r_F + r_N - r_F r_N

is exactly one on the union of shifted nodes. This is an exact identity, not a decomposition of S by coefficients. For the r_F term, the preceding weighted Lp argument bounds its synthesis operator T_F, even applied to all of S, by ||E_R^(-beta) T_F S||_p<=C ||S||_p. For the other two terms apply the existing rank-residual transfer (A64 rotated-union proof, rank terms): the only extra factor r_F has uniformly bounded strong Fock norm, at every (y,eta), and the power of r_N gives arbitrary powers of q_N(y,eta). Products retain the required strong bound by taking initial parameters small. For precision, set Q_N(x)=int (1+|x-y|)^(-N0) q_N(y,eta)^2 dy d eta with fixed N0>d; int Q_N<=C n_N by Fock trace and Q_N<=C L_N^d by absolute frequency cutoff. The local Fock submean, Schwartz spatial packet bounds with Gaussian frequency-distance decay, and an arbitrarily high power of q_N give the bound for both terms

    |T_N S(x)|+|T_FN S(x)| <= C W_R Q_N(x)^A H(x),             (10)

where A>=beta is fixed, W_R=1 for R<=C L_N and exp(-cR^2) above, and H=integral (1+|x-t|)^(-K)|S(t)|dt for sufficiently large K. Indeed exact residual windows have fixed Schwartz seminorms bounded by q_N^M; powers q_N^2 pay the phase integration, powers q_N^{2A} pay Q_N(x)^A by the submean inequality q_N(y,eta)^2<=C (1+|x-y|)^N0 Q_N(x), and an extra fixed power pays the absolute cutoff. For the y integration retain the factor (1+|x-y|)^(-N0) with q_N^2 and absorb all other polynomial factors by taking the packet's spatial decay order large. The factor H comes from the fixed Schwartz seminorm of the residual window and its translated polynomial bound, whose spatial loss is absorbed in the same way. Young gives ||H||_p<=C||S||_p; no use is made of Young below p=1. This rank step is a standard prior author-level transfer, included to specify exactly what is being used.

For each R put F_R=|Delta_R S|+H+E_R^(-beta)|T_F S|, which has Lp norm <=C||S||_p. Exact synthesis and F_R>=|Delta_R S| give

    |Delta_R S| <= C F_R [E_R^beta+min(1,C W_R Q_N^A)].

This follows from min(1,a+b)<=a+min(1,b). For low bands min(1,C Q_N^A)<=C Q_N^beta; above C L_N, Q_N<=C L_N^d absorbs the polynomial factor and the cap can be bounded by C exp(-c'R^2) Q_N^beta. Apply Holder, sum dyadic bands (up to C L for the family term; above use the global cutoff for the whole sum) and use (4). This gives (3), with no dependence on the number of geometric groups. The coarse term again follows from the universal rank budget.

## 6. Application: varying degree, rather than only fixed bounded degree

This consequence is conditional only on the same uniform lattice-point theorem used in the existing A20 algebraic-curve note. Suppose A lies on finitely many real integral affine algebraic curves, of total degree D, and separate linear components from nonlinear components. In a physical ball of radius r>=1, integer lattice points on any irreducible degree e>=2 component obey

    # <= C_d e^2 (kappa r)^(1/e) log^h(2+kappa r),

using Binyamini–Cluckers–Novikov, arXiv:2302.04209, Theorem 2 (28), in the form cited by A20. Summing components, the nonlinear count is <=C D^2 (kappa r)^(1/2) log^h(2+kappa r). The dyadic inverse-square tail estimate of A20 therefore gives, at joint distance T>=1,

    sum_(c in N) (|c-y|^2+|eta|^2)^(-1)
          <= C D^2 kappa^(1/2) T^(-3/2) log^h(2+kappa T),

where T=sqrt(dist(y,N)^2+|eta|^2), and the sum may be empty. This follows by the ball of radius T and dyadic shells, since 1/2<2. The potential is uniformly small for

    T >= C Lambda,
    Lambda=D^(4/3) kappa^(1/3) log^(2h/3)(2+kappa D).

The cutoff constant is uniform in D: log(2+kappa Lambda) <= C_h log(2+kappa D), and the ratio log^h(2+kappa u Lambda) grows only as a fixed power of 1+log u for u>=1. The absolute canonical cutoff lemma used in A20 then gives absolute joint Gaussian decay beyond C Lambda. Set L_N=max(1,min(sqrt(n_N),kappa,Lambda)). Theorem B gives the explicit varying-degree budget

    M_line L^(d-1)+n_N L_N^d,

with M_line=(sum_i m_i^(2/(d+1)))^((d+1)/2) <= B^((d-1)/2) n_line when disjointly assigning nodes to B lines. All constants are uniform as D grows. In particular if there are no linear components, the sharp lattice exponent holds under

    D <= c kappa^((2d-3)/(4d)) log^(-h/2)(2+kappa D).

In d=2 this admits degree growing as a positive power kappa^(1/8) modulo the indicated logarithm, as opposed to a bounded fixed degree. With lines present, the same sharp budget follows if M_line=O(n) and the nonlinear degree condition holds. The previous Lopez–Pirola exact-moment implication (A20) that planar CB(m) supports with m>=4 sqrt(n) lie on a curve of degree <=2n/m can now be used quantitatively: whenever the covering curve has no linear components and 2n/m meets the displayed threshold, the sharp density upper follows. With linear components use the stated M_line charge. This is not a classification of such supports; the absence of linear components, or control of their charge, is an explicit hypothesis.

## 7. Scope and dependencies

New argument: sector-frozen covers, uniformly L^1-inverse-transform extensions of reciprocal affine-subspace factors, the genus-one product in a measure convolution algebra, and its exact weighted transfer using pointwise packet-kernel domination. The analytic reason for the improvement is that cancellation occurs in the algebra *before* estimating each factor, so the sum of squared factor norms controls the whole product regardless of group number. Simply multiplying scalar multiplier bounds would not give this.

Prior in-repository dependencies: A76 hyperplane-cover-geometry-agent76.md (cover geometry and log-bearing uniform theorem); A64 rotated-union-agent64.md (exact union and rank-term transfer); A14/A12 Fock exact replacement, trace, arbitrary-support absolute high cutoff and coarse Lebesgue bound; A20 algebraic-curve-density-agent20.md (integer-point theorem and absolute cutoff from the canonical potential). The new sector argument itself does not use external algebraic geometry; Section 6 inherits A20's source theorem. The endpoint p=1 fine estimate is new in this rotated-group transfer, but the proof explicitly uses Young and Minkowski and gives no p<1 endpoint extension. The main open arbitrary lattice geometry may require covers whose E_R has integral O(n/R), or a different device for the bad intermediate-density cells. Theorem A charges M, potentially much larger than n. No original problem count change; no claim of external priority or independent acceptance.
