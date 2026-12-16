# Uniform approach to resonance: sharp co-centered joint n and delta order, and unrestricted upper

Agent 71, 8 December 2026. Author-level analytic result for Nielsen P5.3.1(b), issue #4265. The proof isolates the unique slowly decaying normalized Laurent mode instead of treating the entire tail by its smallest exponent. Independent review and external priority are pending; no additional original-problem count.

## 1. Statements

Fix d>=2, real N>1, s>0, and a nonnegative integer K such that beta_*=2N+K<d. Vary beta=d/p in a sufficiently small fixed neighborhood of beta_* with beta!=beta_*, and put

    delta=|beta-beta_*|,  1/tau=1/p+s/d.

All constants below can be chosen independently of n and delta in that neighborhood, and independently of the widths, centers, coefficients and their collisions. The source norm is the homogeneous Littlewood--Paley quasi-norm with fixed annular Schwartz cutoff phi. Write B=dot B^s_(tau,tau).

**Theorem A (unrestricted joint upper).** For every sum F in L_p of at most n arbitrary rational atoms (w_i^2+|x-b_i|^2)^(-N),

    ||F||_B <= C [n^[s(1+1/d)]+(n/delta)^(s/d)] ||F||_p.   (1)

The first term is the improved off-resonance upper of [compressed-variable-gap-degree-agent71.md](compressed-variable-gap-degree-agent71.md), and the second is the sharp parameter blow-up term, now additive rather than multiplied by the high local degree. A46's [separated variable-width theorem](separated-variable-widths-agent46.md) already gives a matching lower c(n/delta)^(s/d) in its admissible atom-count range on both sides. A46's radial lower gives c n^s for sufficiently large n. Thus the delta exponent is optimal; the unrestricted sharp n exponent remains open.

**Theorem B (sharp unrestricted co-centered joint order).** Suppose K=2m is even. For all real N>1, among sums with all centers equal, the supremum of the critical quotient for at most n atoms satisfies

    sup ||F||_B/||F||_p ~ n^s+(n/delta)^(s/d)                (2)

with constants independent of n,delta, widths and coefficients. This holds for n>=m+1 on the side beta<beta_*, and n>=m+2 on the side beta>beta_*. For smaller n on either side there are no nonzero L_p sums, by the width Vandermonde argument below. No width separation or width-ratio restriction is imposed. In particular the sharp all-real co-centered theorem is now quantitative jointly in n and distance to every even resonance.

At beta=beta_* the Director's existing co-centered witness gives infinite quotient at n>=m+2. At odd K no co-centered resonance occurs, and the previous all-real co-centered n^s bound is uniform near beta_* (there is a fixed gap to even exponents).

## 2. A geometric-mode lemma

Let p,q vary in compact subsets of (0,infinity) with 0<q<p, and suppose 1/q-1/p=Delta>0 is fixed. For a finite or one-sided infinite interval I of integers and a nonnegative geometric sequence a_k=A 2^(lambda k) on it with |lambda|=delta in (0,delta_0], assume its ell^p norm is finite. Then

    ||a||_(ell^q(I)) <= C delta^(-Delta) ||a||_(ell^p(I)).   (3)

Indeed reverse a finite interval if necessary and factor out its maximal endpoint value. The sums have ratio r=2^-delta. For length L the ratio of norms is
[(1-r^(qL))/(1-r^q)]^(1/q) / [(1-r^(pL))/(1-r^p)]^(1/p).
Since 1-r^(qL)<=1-r^(pL)<=1 and 1/q>1/p, the ratio of the two numerator factors is at most 1. The denominator factors give at most C delta^(-Delta), uniformly in p,q on the indicated compact ranges. The same computation for L=infinity applies to a decaying sequence; a nonzero increasing sequence on an unbounded interval in its increasing direction cannot be in ell^p. The assertion includes the zero sequence.

For a family of at most C n disjointly indexed intervals, applying (3) and Holder across the interval labels yields

    (sum_I ||a||_(ell^q(I))^q)^(1/q)
       <= C (n/delta)^Delta (sum_I ||a||_(ell^p(I))^p)^(1/p). (4)

This is the correct joint compression of the slow geometric mode. A direct endpoint sum would cost delta^-1/q, wasting the actual ell^p mass of the mode.

## 3. Uniform full-dictionary upper

Use the adaptive Whitney partition, augmented Kruskal components, good intervals and variable-degree inverse estimates of Sections 2--5 of [compressed-variable-gap-degree-agent71.md](compressed-variable-gap-degree-agent71.md). We recall the relevant objects and the uniformity needed here. Set rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2), rho=min rho_i. The maximal dyadic Whitney cubes Q satisfy ell_Q~rho(x_Q), with a small fixed upper ratio. Assign Q to the scale R=2^k<=rho(x_Q)<2R and the component C of a minimizing atom in the threshold graph with active widths <=A R and edges between centers at distance <=A R, A>=32 fixed. A good C has diameter and maximum width <=R/64. Each component has one consecutive good interval [a_0,b_0] of integer scales, with b_0 possibly infinity for the root. Fix its representative center b_C. All internal atom parameters satisfy (w_i^2+|b_i-b_C|^2)^(1/2)<=R/16, while outside parameters have that quantity >A R. There are O(n) bad Q, O(n) good intervals, O(1) good Q per layer, and 3Q in the annulus R/2<=|x-b_C|<=4R. These facts are independent of beta.

For good Q at least five layers from finite endpoints put h=min(k-a_0,b_0-k), omitting the infinite endpoint. The exact exterior and interior expansions around b_C, their two-loop continuation, and mixed-weight null-coordinate inverse give

    M_Q=1+J_0+ceil(C n/(h+1)),
    ||partial^alpha(chi_Q F)||_p <= C_j (M_Q/ell_Q)^|alpha| v_Q,
    v_Q=u_Q+C exp(-n)[2^(-epsilon(k-a_0))
                       +2^(-epsilon(b_0-k))]||F||_p,      (5)

for |alpha|<=j, u_Q=||F||_(Lp(3Q)), and the term from an infinite endpoint omitted. For bad and endpoint-layer cubes take M_Q=n and v_Q=u_Q. Here J_0 can be fixed larger than K+2, so the high multipole remainder decay epsilon is bounded below uniformly for beta near beta_*. The analytic continuation estimate exp(Cn) and polynomial truncation do not depend on a lower bound for delta. Their constants can be chosen uniformly for p in a compact subinterval of (1,infinity); so can the local interior polynomial Bernstein, Cauchy and Holder constants. We justify the only possible p-uniformity concern in the appendix. Consequently sum_Q v_Q^p<=C||F||_p^p uniformly.

Set H=ceil(C_1 n)+5 for a sufficiently large fixed C_1, independent of delta. On the central family (all bad and endpoint cubes and h<=H), the same degree budget sum M_Q^d<=C n^(d+1) holds. Critical Holder gives its contribution to the ell^tau norm of M_Q^s v_Q at most C n^[s(1+1/d)]||F||_p. It remains to estimate the deep good layers h>H without choosing H proportional to n/delta.

For each good interval the exact allowed radial powers of the sum about b_C are

    Lambda=Z_(>=0) union {-2N-j:j>=0}.

Write the convergent expansion on the real annulus as F(b_C+r omega)=sum_(l in Lambda) c_l(omega) r^l. The endpoint coefficient estimates from Section 3 of the compressed-gap proof hold with exp(Cn) loss, uniformly in beta near beta_*:

    sup_omega |c_l(omega)| R_e^(l+beta) <= C exp(Cn)||F||_p.

Use e=a for l+beta<0 and e=b for l+beta>0, with positive normalized exponents zero when the upper endpoint is infinite (by the tail L_p condition, or taking R_e to infinity). Isolate the unique resonant power l_*=-beta_* and put lambda=beta-beta_*, |lambda|=delta. For every other l in Lambda, |l+beta|>=c>0 uniformly when the neighborhood is small enough. Therefore on R/2<=r<=4R in a deep good layer,

    r^beta |F(b_C+r omega)-c_(l_*)(omega) r^(-beta_*)|
       <= C exp(Cn)[2^(-c(k-a_0))+2^(-c(b_0-k))]||F||_p.   (6)

Indeed sum the two strings of noncritical powers geometrically from their respective finite endpoints, using the fixed exponent gap and h>H. In the root infinite interval a nonintegrable slow mode is absent. The constant c in (6) does not approach zero as delta tends to zero.

To pay for the actual mass of the slow mode, use the full annuli

    A_(C,k)={x:R<=|x-b_C|<2R}

at deep good layers. These have uniformly bounded overlap over all components and scales. For x in such an annulus the near atoms have rho_i(x) comparable to R, and the far atoms have rho_i(x)>=rho_i(b_C)-2R>(A-2)R by Lipschitz continuity. Thus rho(x)~R and a point can meet only O(1) dyadic indices. At any fixed index distinct good representatives belong to distinct threshold components, have widths <=R/64 and center separation >A R; their annuli are disjoint.

Define the slow-mode shell mass

    m_(C,k)=||c_(l_*)((x-b_C)/|x-b_C|)
                    |x-b_C|^(-beta_*)||_(Lp(A_(C,k))).

By polar coordinates it equals
[ integral_1^2 t^(p lambda) dt/t ]^(1/p) ||c_(l_*)||_(Lp(S^(d-1))) 2^(lambda k).
Thus on every deep good interval it is exactly geometric with exponent lambda. The error in (6), integrated on the full annulus, has ell^p and ell^tau norms over all deep layers bounded by C||F||_p, by the uniform exponential decay, O(n) intervals, and H=C_1 n large enough. Bounded overlap and the L_p triangle inequality then yield

    (sum_(C,k deep) m_(C,k)^p)^(1/p) <= C||F||_p.          (7)

For u_Q on 3Q in the enlarged annulus R/2<=r<=4R, the slow-mode L_p norm is at most C m_(C,k), uniformly in lambda (the ratio of the two fixed-range radial integrals stays bounded). Equation (6) bounds the fast error there. In (5) the extra approximation error is also summably small, and on h>H the degree M_Q is uniformly bounded. Each layer has O(1) Q. Applying (4) with q=tau and Delta=s/d to the O(n) deep intervals and using (7), we obtain

    ||(M_Q^s v_Q)_(deep)||_(ell^tau)
         <= C (n/delta)^(s/d)||F||_p.

Combine with the central contribution and the variable-effective-scale Besov synthesis of Section 6 of the compressed-gap proof. The synthesis constants are uniform for p,tau on their compact ranges: all relevant geometric series have exponents bounded away from zero (s, j-s, d-d/p) and in the tau<1 case one can choose fixed Schwartz decay orders using the positive lower bound for tau. This proves (1).

In particular an estimate of all gap terms by exp(Cn) 2^(-delta h) would have inflated the effective degree count; isolating the fixed angular mode avoids that loss. The argument does not assume any angular cancellation in c_(l_*), and does not rely on overlap of whole cluster balls of arbitrarily many scales.

## 4. Uniform co-centered integer weighted mass

We now refine the weighted one-dimensional integer lemma from Section 2 of [sharp-centered-all-real-agent71.md](sharp-centered-all-real-agent71.md). Let integer M>=1 and f_M(r)=sum_i a_i(r^2+w_i^2)^(-M). Use the norm

    norm_(p,b)(f_M)^p=integral_0^infty |r^b f_M(r)|^p dr/r,

with b varying close to b_*=2M+2m>0 and delta=|b-b_*|>0. Let u_k be its shell masses on [2^k,2^(k+1)), S_k=sum_i min(w_i/2^k,2^k/w_i), and U_k=sum_j 2^(-eta |j-k|) u_j with eta=min(1/p,1-1/p)>0. Then for 0<q<p in compact ranges with Delta=1/q-1/p fixed,

    ||u||_(ell^q) <= C (n/delta)^Delta norm_(p,b)(f_M).    (8)

To see this, recall sum_k S_k<=4n. At inactive indices S_k<1/4, the weighted Blaschke Cauchy bound gives exact Laurent coefficient observations

    |c_l| 2^(k(l+b)) <= C U_k,   l in {0,2,...} union {-2M,-2M-2,...}.

Here the constants are uniform in b,p on the stated compact ranges. There are O(n) active indices and O(n) maximal inactive intervals, with the near/far width sets fixed in each. Finite endpoints of different inactive intervals are distinct. Within an inactive interval at distance at least two layers from finite endpoints, isolate the single exponent l_*=-b_*. All other normalized exponents are at fixed distance from zero. Summing from the appropriate endpoints gives, for r in its k-th shell,

    |r^b f_M(r)-c_(l_*) r^(b-b_*)|
       <= C [2^(-c(k-a_0)) U_(a_0)
                +2^(-c(b_0-k)) U_(b_0)].

At an infinite lower endpoint all widths are far and the slow/negative modes are absent; at an infinite upper endpoint the positive normalized powers vanish by weighted integrability. This is the same exact Laurent argument as in the integer manuscript, with the slow exponent removed. The fast errors have ell^p shell mass bounded by C||U||_(ell^p), since each finite endpoint occurs at most twice in the sum and the geometric decay is uniform. Their ell^q mass is bounded by C n^Delta||U||_(ell^p) by Holder on the O(n) endpoint labels. The active indices and the two boundary layers of the inactive intervals also have that ell^q bound, directly from u or U. On the remaining layers the slow mass is exactly geometric with exponent b-b_*, as in (7) but with dr/r, and its total ell^p mass is bounded by C norm_(p,b)(f_M) using the actual f_M mass and the fast error. Apply (4) to these O(n) intervals to get (8). No coefficient estimate of the slow mode by a single endpoint is used. Convolution with the exponentially decaying U-kernel also gives the same ell^q bound for U, including q<1 by q-power subadditivity.

For the integer co-centered radial function in R^d take b=beta and q=tau. The local weighted Blaschke analytic observation in Section 3 of [sharp-centered-integer-agent71.md](sharp-centered-integer-agent71.md) is independent of delta. It gives local degree D_k~1+S_k and derivative control by the mass sequence U_k. Hence its variable-scale synthesis, critical Holder and sum S_k^d<= (4n)^d yield

    ||F||_B <= C [||U||_(ell^tau)+||(S_k^s U_k)||_(ell^tau)]
             <= C [(n/delta)^(s/d)+n^s]||F||_p.            (9)

## 5. All-real co-centered uniform transfer

For noninteger N=M+a, M=floor N, 0<a<1, use the fractional transfer of Sections 3--5 of [sharp-centered-all-real-agent71.md](sharp-centered-all-real-agent71.md). At an even resonance beta_* =2N+2m we have beta>2a throughout the fixed small neighborhood. The weighted right fractional integral maps f_N to f_M with b=beta-2a close to 2M+2m, preserving the distance delta and the positive lower bound on b:

    norm_(p,b)(f_M) <= C norm_(p,beta)(f_N).

The integral kernel in log radius has uniformly bounded L_1 norm because beta-2a is bounded below. The local reverse fractional derivative contour estimate is uniform there and gives holomorphic local observation bounded by C R_k^-beta exp(C S_k) V_k, with V a convolution of u^M with exponentially decaying weights of uniform rates. Thus (8) gives ||V||_(ell^q)<=C (n/delta)^Delta norm_(p,beta)(f_N), and its ell^p norm is bounded by C norm_(p,beta)(f_N). On inactive k, u_k^N<=C V_k; on the O(n) active k, Holder on the actual mass gives the smaller n^Delta bound. Therefore u^N has the same (8) bound.

The degree D_k~1+S_k derivative estimate and the synthesis of Sections 5 and 7 of the all-real co-centered manuscript apply with a mass sequence made from V_k and a fixed-neighbor sum of u_k^N, preserving the above ell^p and ell^tau bounds. Critical Holder on the S_k^s part gives n^s, while the constant-degree part gives (n/delta)^(s/d). This proves the upper in (2) for every real N>1. No Kelvin inversion is needed near the even resonance because beta>2a; all other constants are fixed. Near an odd full resonance the even exponent distance is bounded below, and the original co-centered proof is uniform.

## 6. Matching co-centered lower and minimal counts

We adapt the Director's [dyadic co-centered resonance construction](../../gaussian-lattice-bernstein/im-results/centered-scale-resonance-director.md), Sections 2--6, retaining constants uniform near beta_*.

First suppose beta>beta_*. Let L=2^R with integer R=ceil(1/delta), and take the Director's compensated sum H_L of m+2 atoms at widths 1,2,...,2^m,L, with exact cancellation of the first m+1 squared-width moments. Write alpha=2N. Its coefficients obey the displayed moment estimates of that proof. On bounded radii its norm is bounded uniformly; for 1<=r<=L, the leading near exponent beta_*=alpha+2m contributes at most C integral_1^L r^(p delta)dr/r<=C R because L^delta is bounded. The lower-order near terms each have weighted L_p mass bounded uniformly, using their coefficients O(L^(2(j-m))) and exponents alpha+2j; the remainder is uniformly integrable. The far atom has size <=C L^-beta_* for r<=CL, giving mass O(L^(p delta))=O(1). For r>=CL exact moment cancellation gives the envelope C L^2 r^(-beta_*-2), with uniformly bounded weighted L_p integral since delta<1 and L^delta bounded. These are precisely the Director's Lebesgue estimates with the additional factor r^(p delta) retained. Thus

    ||H_L||_p <= C delta^(-1/p).

The normalized annular Fourier profile in the Director's Section 4 gives a uniform nonzero lower on a fixed compact set E for dyadic T<=t<=epsilon L, after scaling by the critical t^(2m) factor. At the nearby beta, the critical Besov block instead uses t^(beta-alpha)=t^(2m+delta), so the lower is multiplied by t^delta, bounded below uniformly on this range. The compact set has fixed positive measure and tau is bounded above and below. Hence each of these Theta(delta^-1) blocks contributes a fixed lower bound, giving ||H_L||_B>=c delta^-1/tau.

For beta<beta_* use the *uncompensated* near cluster with m+1 widths a_i=4^i, coefficients w_i of prod_(j=0)^(m-1)(z-4^j)=sum_i w_i z^i. Its moments through m-1 vanish and the m-th is nonzero. Its real tail is bounded by C r^-beta_* for r>=1; bounded near zero. Therefore its L_p norm is <=C delta^-1/p. The same annular expansion, now without a far atom or lower-order terms, gives a fixed nonzero limiting normalized profile t^(2m) on E as t goes to infinity. The actual nearby Besov factor adds t^-delta, which stays bounded below on T<=t<=2^floor(1/delta). Thus the same delta^-1/tau lower holds. Membership in B for both constructions follows also from the already proved upper (9) and fractional extension.

In either case let H denote the resulting nonzero base profile with l atoms, l=m+2 above or l=m+1 below. To obtain the n factor, take q_0=floor(n/l)>=1 critically normalized dyadic dilates D_a H(x)=a^-beta H(x/a). They are all co-centered and each preserves L_p and B norms. Choose their dyadic scales arbitrarily far apart. For any fixed q_0, p,delta, approximate H in L_p by truncation to an annulus bounded away from zero and infinity; the chosen dilates of the truncated profile have disjoint supports. Taking the truncation error sufficiently small before choosing the scales gives an L_p upper C q_0^(1/p)||H||_p for the sum, with absolute C independent of q_0. For the Besov lower choose the finite block range of the preceding construction for each dilate. By critical scaling,

    t^-s ||phi_t*D_a H||_tau
       =(t/a)^-s ||phi_(t/a)*H||_tau.

The base B norm is finite, so its dyadic block sequence tends to zero at either end. With sufficiently separated dyadic scales the selected block ranges are disjoint, and the contributions of all other dilates at each selected block are as small as desired. This holds for the finitely many selected blocks and any q_0. The ordinary triangle inequality for tau>=1, or the reverse tau-power inequality for tau<1, preserves a fixed fraction of the base lower at each selected block. Since tau stays in a compact positive range, the fraction can be uniform. The resulting Besov lower is c q_0^(1/tau) delta^-1/tau. Dividing by the L_p upper gives c (n/delta)^(s/d).

Finally A46's [radial Chebyshev lower construction](real-rational-finiteness-radial-lower-agent46.md), Sections 7--8, yields c n^s uniformly near beta_* for all sufficiently large n. The fixed tail weight exponent 2(N+J) can be chosen larger than d and all nearby d/tau; the oscillatory single-block lower is uniform because it follows from a fixed L2 lower and L_infinity upper on a fixed compact shell, and tau stays in a compact positive range. The L_p upper of its envelope is uniform for nearby p; the width-difference approximation is taken sufficiently close for each n,p. Taking the larger of the two lower bounds proves the sum lower up to a factor 2. For the finitely bounded admissible smaller n, (n/delta)^(s/d) already dominates n^s up to a fixed constant.

The minimal counts follow by exact radial expansion: a nonzero sum with n distinct squared widths has first nonzero width moment of order j<=n-1 by Vandermonde, so the first real tail exponent is 2N+2j. On the lower side beta_* -delta, L_p requires j>=m; on the upper side beta_*+delta it requires j>=m+1. The constructed clusters attain these counts. This proves (2) in its full admissible range.

## Appendix: uniform local polynomial Bernstein constants

For p in a fixed compact subinterval of (1,infinity), the interior polynomial inverse inequality used in the earlier proofs can be seen with constants uniform in p as follows. On fixed nested intervals reduce the larger one to [-1,1] and let T(theta)=P(cos theta), a trigonometric polynomial of degree D. The smaller interval corresponds to angles bounded away from 0,pi (and their reflected endpoints). A smooth Fourier cutoff equal to 1 on [-D,D] gives a reproducing convolution kernel for T with derivative L_1 norm O(D+1) and arbitrary off-diagonal decay O((D+1)^(2-L)) at a fixed positive angular distance; these bounds follow by periodizing the scaled Schwartz transform, or summation by parts. When estimating T' on the inner angles, split its convolution into angles away from the endpoints and angles near them. The first contribution is bounded by C(D+1)||P||_p by Young and sin theta comparable to 1. For the second, the angular distance is bounded below, and ||T||_1<=2 pi||P||_infinity. Markov's inequality and a short interval of length c/(D+1)^2 about a maximum give ||P||_infinity<=C(D+1)^(2/p)||P||_p (for complex P, Markov follows by applying the real inequality to a suitable rotated real part at each evaluation of the derivative). The constant is uniform on the compact p range. Choosing L large absorbs the endpoint contribution into C(D+1)||P||_p. Since P'(cos theta)=-T'(theta)/sin theta, the desired uniform interior inequality follows. Iteration on fixed nested intervals yields every fixed derivative order, and coordinate fibers give the multivariate version. The real-to-complex polynomial observation constants in the null proof are likewise uniform: the averaging-point factor is (C(D+1))^(1/p), bounded by a fixed exponential in D throughout the compact range.

## 7. Evidence and limits

The main new idea is the actual L_p normalization of the isolated near-critical mode, yielding the geometric sequence bound (3), and bounded overlap of the full good annuli. It makes the resonance loss additive and uniform rather than hiding it inside degree estimates. The co-centered lower uses the Director's already established compensated cluster and A46's radial lower, combined with separated dyadic dilations; it is not a new original counterexample count. The analytic proof is supplied at author level, not end-to-end Lean-formalized. Source: Morten Nielsen, https://arxiv.org/abs/2612.06542v1, P5.3.1(b). Independent nonauthor review and comprehensive external priority remain open. No new original-problem count.
