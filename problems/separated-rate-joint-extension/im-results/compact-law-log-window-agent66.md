# Arbitrary compact laws: multiplicity-sensitive logarithmic Schur window and competing-pole envelope

Agent66, 2026-12-05. Author-level companion to [compact-law linear detection](compact-law-zero-detection-agent66.md) (exact blob d151599285c9fe0d3cd639db648bd6978c04fada) and [Bernoulli critical window](all-shape-critical-window-agent66.md) (bb9de6bc1ac7430eee541d482a12d028bfadc619). Independent mathematical reviews and external priority pending; no additional original count. This extends the earlier one-pair, simple-pole logarithmic theorem to arbitrary compact laws, including exact competing multiple poles. The proof uses the earlier analytic coefficient interpolation and Cauchy stability lemmas at the stated pins, not any finite numerical extrapolation.

## 1. Statement

Let X be a nonconstant real random variable supported in [0,M], with essential endpoints 0,M (translate if necessary). For t>=0 set F(z)=E exp(zX), f_t(z)=F(z-t)/F(-t), g_t(z)=1/f_t(-z), H(z)=exp(cz)f_t(z), E(z)=exp(cz)g_t(z). For real c>0 let D_all and D_col be the first degree of a strictly negative Schur value at some t>0, respectively over all partitions and over columns. The preceding compact-law theorem gives their common linear slope Lambda>0. Its exact formula is

    Lambda = min_{F(a+ib)=0,b>0} min_{t>=0} A_b(t+a),
    A_b(T)>sqrt(T^2+b^2),  A_b(T)(log(A_b(T)/sqrt(T^2+b^2))-1)=T.

Write u_* for the unique positive root of -log(1-u)=2u (1/2<u_*<1).
For each conjugate zero pair use the upper-half-plane pole
w_j(t)=-t-a_j+i b_j of g_t, of order m_j>=1. Its unique optimal tilt is
t_j=max(0,-a_j-b_j sqrt((1-u_*)/u_*)). Call j active when A_{b_j}(a_j+t_j)=Lambda. There are finitely many active pairs, and at least one. Put w_j=w_j(t_j), R_j=|w_j| and define

    L_j=log(Lambda/R_j)>0,
    B_j=1-Lambda Re(w_j)/R_j^2 >=0,
    Q_j=Lambda b_j/R_j^2>0,
    kappa=max_{j active} (m_j-1/2)/L_j,
    d_0(c)=Lambda c-kappa log c.
    
An active pair is effective if it attains this maximum. Let l_j(t) be the highest Laurent coefficient of g_t at w_j(t), i.e. coefficient of (z-w_j(t))^(-m_j), and set

    C_j=l_j(t_j)(1-Lambda/w_j)^(m_j-1)/(m_j-1)!,
    K_j=2 sqrt(2 pi Lambda)|C_j|/(R_j g_{t_j}(Lambda)),
    phi_j(c,n)=c b_j-(n+1)arg(w_j)+arg(C_j)   (mod 2 pi).

**Theorem A.** For every fixed such X,

    D_all(c;X) = Lambda c-kappa log c+O_X(1),
    D_col(c;X) = Lambda c-kappa log c+O_X(1).

All partitions below the lower end of this window are strictly positive at every t>=0. Every negative shape with n=d_0(c)+O(1) has O(1) boxes outside its longest column. Any witnessing tilt is in an O(1/c) neighborhood of an effective nonstationary boundary optimizer, or in an O(c^(-1/2)) neighborhood of an effective stationary optimizer.

**Theorem B.** There are explicit strictly positive baselines P_lambda(c,t) such that, uniformly over n=d_0(c)+O(1), all partitions lambda of n, and t>=0, with k=lambda'_1,

    s_lambda(c,t)/P_lambda(c,t)
       = e_k(c,t)/[(c^k/k!)g_t(k/c)]+o(1).

This is a uniform arbitrary-rank comparison to the exact longest column, not just fixed hooks or finite-dimensional partitions.

**Theorem C (exact optimized asymptotic envelope).** For n=d_0(c)+s, integer n, bounded real s, define

    E_0(c,n,s)=sup_{u>=0} sum_{j effective,t_j=0}
             K_j exp(L_j s-B_j u) cos(phi_j(c,n)-Q_j u),

where the empty sum is zero. Define
    E_+(s)=max_{j effective,t_j>0} K_j exp(L_j s)
with empty maximum zero, and W(c,n,s)=max(0,E_0(c,n,s),E_+(s)). Then

    inf_{t>0} e_n(c,t)/[(c^n/n!)g_t(n/c)] = 1-W(c,n,s)+o(1),
    inf_{lambda of n,t>0} s_lambda/P_lambda
      = 1-max_{h>=0 integer} W(c,n-h,s-h)+o(1).

Errors are uniform for bounded s. The last maximum is over h>=0 formally even if n-h<0: the tail is uniformly negligible, and for large c a maximizing h is bounded, so only actual positive column degrees matter. The formula includes mixtures of stationary and nonstationary pairs at the same endpoint; a sum of independent per-pole maxima would in general be incorrect.

**Corollaries.** If all effective pairs are stationary (B_j=0), then eventual exact D_all=D_col holds for every sufficiently large real c. For a convolution power X=sum of m iid copies of a fixed compact law Z whose active zeros are simple, the slope is unchanged and kappa=(m-1/2)/min_active L_j; in particular symmetric Bernoulli sums have D_all=D_col+O(1)=pi e c-(m-1/2)log c+O(1) for unit-span summands. Uniform [0,1] sums similarly have slope 2pi e and correction -(m-1/2)log c. For general convolutions the orders of coincident zeros add, so the log coefficient detects repeated zeros even when the linear coefficient does not.

## 2. Geometry and active-pole compactness

Use Psi(alpha,w)=alpha(log(alpha/|w|)-1)+Re w. On alpha>|w| it is strictly increasing in alpha and its unique zero is A_b(T), T=-Re w. The linear theorem proves that the global root minimum is attained, that every |Im w|>=pi/M, and that only bounded t can give poles in any fixed bounded disk (the tilted law tends uniformly on compact sets to the point at 0). Thus in any fixed contour range only finitely many translated zero pairs arise; their orders are bounded. The compactness argument remains valid for any small fixed enlargement of that range.

At each active pair, x_j=Re w_j satisfies x_j=Lambda(1-L_j), R_j=Lambda exp(-L_j), and

    B_j=1-(1-L_j)exp(2L_j).

The minimum condition in t gives B_j>=0, with equality at interior t_j. Since L_j>0, B_j>=0 implies L_j>=u_*: the function (1-L)exp(2L) increases on (0,1/2) and decreases thereafter, crossing 1 again precisely at u_*. Equality B_j=0 is equivalent to L_j=u_*. At a fixed t_j, two distinct active pairs have distinct L_j: L determines x,R and then positive b, hence the pole and the zero. In particular at every positive optimal tilt there is exactly one active pair. Multiple effective pairs can share the boundary t=0 only with distinct L.

In a small neighborhood U_j of t_j, relative to t>=0, Taylor expansion gives

    Psi(Lambda,w_j(t)) <= -a_j' |t-t_j|^2,

for some a_j'>0. At a nonstationary boundary we also have the stronger bound -a_j' t. Indeed Psi_t=-1+alpha Re(w)/|w|^2, and Psi_tt=alpha((Re w)^2-b^2)/|w|^4 is strictly negative at the stationary optimum since u_*>1/2. For alpha near Lambda, complete the square in the mixed term to obtain

    Psi(alpha,w_j(t))
       <= L_j(alpha-Lambda)+O((alpha-Lambda)^2)-a_j'' |t-t_j|^2,

with possibly smaller a_j''>0; in the nonstationary boundary case replace the last term by -a_j'' t. This holds uniformly in U_j by smoothness and the strict derivative signs. Also Psi_alpha has a uniform positive lower bound there. Take the neighborhoods of distinct optimizer values disjoint, grouping all pairs sharing the same optimizer.

Choose small delta>0 and M_0>Lambda so that 2(Lambda-delta)>M_0 and all active poles in their optimizer neighborhoods have modulus <Lambda-2delta. For any coefficient index b/c<=M_0, retain only active pairs in the neighborhood of their optimizer and only when b/c>=Lambda-delta. Every other enclosed residue has a uniformly strictly negative exponential rate, provided M_0-Lambda and the contour enlargement are small enough. To justify this, on the compact included-pole range |w|<=alpha<=Lambda the only possible rate-zero points are exactly the active pairs at alpha=Lambda and t=t_j; strict negativity away from the retained region extends by compactness to alpha<=M_0 and slightly enlarged |w|. The small-alpha range has no poles and large t has none in the bounded disk. This proves an exponential gap without assuming that nearest Euclidean poles are the only relevant ones.

## 3. Uniform coefficient residue expansion

The analytic interpolation of Section 3 of the pinned compact-law proof works on a fixed tube about [0,M_0] for the deformed contour integrals before subtracting any enclosed residues. Specifically for u in [0,M] and grid beta=(b+1/2)/c,

    U_b(u,t)=b!c^(-b)[z^b] exp((c-u)z)g_t(z)
            = U_c(beta;u,t) - sum_{retained poles} R_b(w;u,t)
              + O(exp(-eta c)),
    U_c(beta;u,t)=exp(-u beta)g_t(beta)+O(1/c),

where U_c is analytic uniformly on the tube. Here R_b denotes the exact normalized residue. For clarity, this version does not require the residues to be small: the earlier Taylor-polynomial construction approximates the deformed contour integral exponentially using its positive arc and exponentially damped complement. The Taylor coefficients are uniformly bounded on the zero-free strip; the contour radii can avoid the finitely many relevant poles uniformly. Taking M_0 slightly larger changes only fixed constants. The discarded residues are exponentially small by Section 2, even multiplied by the bounded-order polynomial factors in c. Thus no asymptotic approximation of an exponentially small determinant is involved.

For a retained upper pole w=w_j(t) define

    r_b(w,t)= [l_j(t)/(m_j-1)!] b! c^(-b) exp(cw) w^(-b-1)
              c^(m_j-1)(1-b/(cw))^(m_j-1).

The exact residue satisfies, uniformly for u in [0,M],

    R_b(w;u,t)=r_b(w,t) exp(-uw)(1+O(1/c)).                 (3.1)

To see this, write the Laurent principal part as sum_{h=1}^{m_j} l_{-h}(t)(z-w)^(-h). The residue is the sum of l_{-h}(t)/(h-1)! times the (h-1)st derivative of exp((c-u)z)z^(-b-1) at w, times b!c^(-b). The finite Leibniz rule and rising factorial expansion give, at fixed derivative order h-1,

    exp((c-u)w) w^(-b-1) c^(h-1)
        [(1-b/(cw))^(h-1)+O(1/c)].

All Laurent coefficients are fixed constants times F(-t), and the highest one is nonzero. Since w is nonreal in the compact retained range, 1-b/(cw) is bounded away from zero. The top derivative gives (3.1), with the lower derivatives relatively O(1/c). The conjugate residue is the complex conjugate.

By Stirling, uniformly on the retained range,

    |r_b| <= C c^(m_j-1/2) exp(c Psi(b/c,w_j(t))).          (3.2)

At b=d_0(c)+O(1), the bound in Section 2 gives for each active pair, writing s=b-d_0(c),

    |r_b| <= C c^(m_j-1/2-kappa L_j) exp(L_j s)
                 exp(-a c |t-t_j|^2+o(1)),                (3.3)

and the stronger exp(-a c t) for nonstationary boundary pairs. Non-effective pairs vanish uniformly at bounded s. Since Psi_alpha is uniformly positive on the retained region, comparing b with any b'=d_0(c)+s' above it gives the same bound at b' multiplied by exp(-ell(b'-b)), for fixed ell>0. This last assertion holds also when b' is real: use the rate bound (3.2) with the real comparison point, not a factorial at a noninteger argument. Thus residue estimates are uniform for all lower coefficient indices.

For columns the contour surrogate at u=0 is g_t((n+1/2)/c)+O(1/c)=g_t(n/c)+O(1/c). The latter has a uniform positive lower bound on the real tube. Equation (3.1) shows, at n=d_0(c)+O(1),

    e_n/[(c^n/n!)g_t(n/c)]
      =1-sum_{retained upper poles} 2 Re(r_n(w,t)/g_t(n/c))+o(1). (3.4)

This is uniform in t>=0; only effective active pairs can contribute at leading order.

## 4. Optimized column envelope: simultaneous phases, including mixed boundary types

At a stationary interior optimizer t_j>0 only its one active pair is present. For an effective pair, Stirling and (3.1) give maximal amplitude K_j exp(L_j s)+o(1) by the Taylor bound of Section 2. It is attained to o(1) by varying t-t_j over O(1/c), since the phase derivative is -(n+1)b_j/|w_j(t)|^2+O(1), while the stationary rate loss on that scale is o(1). This works for every c, with no density or irrationality assumption. A non-effective interior pair contributes o(1).

At the boundary put t=u/c. For bounded u>=0 and each effective boundary pair,

    2 r_n(w_j(t),t)/g_t(n/c)
      = K_j exp(L_j s-B_j u)
          exp(i(phi_j(c,n)-Q_j u))+o(1).                    (4.1)

The error is uniform for bounded s,u. Indeed c Psi=L_j(-kappa log c+s)-B_j u+o(1), the power of c cancels by effectiveness, and the argument of w changes by b_j u/(c R_j^2)+O(c^-2); the remaining prefactor is smooth and nonzero. All other terms tend uniformly to zero.

To optimize, first restrict u to bounded intervals and apply (4.1). If c t tends to infinity, every nonstationary boundary term tends to zero by (3.3). If a stationary effective boundary pair exists, it is unique, its amplitude is at most K_j exp(L_j s)+o(1), and the limiting supremum over u of the expression in (4.1) is at least K_j exp(L_j s), since the stationary cosine can be tuned along a sequence u->infinity while other terms decay. This supremum can be approximated uniformly in the phases and bounded s using a bounded (but arbitrarily large) u interval: choose U with all decaying terms uniformly small thereafter, then tune the stationary cosine in [U,U+2pi/Q_j]. If no stationary effective pair exists, all tails decay uniformly. This proves the claimed optimized W including mixed types. At t=0 a strict witness at the endpoint persists for a sufficiently small positive tilt by continuity; the infimum over t>0 equals that over t>=0 for column values. Large t supplies normalized values tending to 1 (the tilt concentrates at 0), accounting for the zero in W.

For all sufficiently large fixed s the optimized amplitude W is uniformly >1, independent of the phases. If some effective interior pair exists, use its positive stationary amplitude. Otherwise at t=0 take the unique effective pair j of largest L_j (distinct L at the boundary). Choose u in [0,2pi/Q_j] making its cosine 1. Its contribution is at least K_j exp(L_j s-2pi B_j/Q_j); every other boundary effective contribution in absolute value is at most K_i exp(L_i s), with L_i<L_j. For sufficiently large s the former dominates their sum and 1 by a fixed positive margin, uniformly in phases. This proves existence of a negative column at an integer n=d_0(c)+O(1) for every sufficiently large c. If s is sufficiently negative, the sum of all amplitudes is uniformly small. This argument also proves that the maximum over h in Theorem C is attained at a bounded h for bounded s: W(c,n-h,s-h) decays exponentially uniformly as h grows, and the preceding largest-L phase-tuning argument gives a uniform positive lower bound for W at any bounded s without shifting the h parameter: the boundary supremum is uniformly positive for bounded s. If there is a stationary pair this was just proved; otherwise the effective boundary pair with smallest L has the smallest B (B=1-(1-L)e^(2L) strictly increases for L>=u_*), and dominates after a large fixed u, uniformly for bounded s. Tune its cosine on the next period and bound all faster terms by half its minimum positive amplitude there. This yields a positive uniform lower bound at h=0. Interior pairs are immediate.

## 5. All-shape extension via a single retained Giambelli column

Use the exact compact-law hook identity

    [H(z)E(w)-1]/(z+w)
      =[exp(c(z+w))-1]/(z+w)
       +exp(c(z+w))g_t(w) E_t integral_0^X exp(vz-(X-v)w) dv.

For Frobenius arm a and leg b, with alpha=(a+1/2)/c, beta=(b+1/2)/c, its normalized entry is

    c (a!b!/c^(a+b+1)) s_(a|b)/(f_t(alpha)g_t(beta))
       = 1/(alpha+beta)+D_c(alpha,beta)+error
          - sum_{retained upper w} 2 Re[(r_b(w,t)/g_t(beta)) J_{b,w,c}(alpha)],

where the analytic kernel D_c is uniformly O(1/c) on a fixed tube product and the grid error is exponentially small. This follows by inserting Section 3 into the same hook-integral decomposition as in the pinned compact-law proof: the nonresidue integral uses U_c and the leading analytic identity [f_t(alpha)g_t(beta)-1]/(alpha+beta). For the exact residue vector define

    J_{b,w,c}(alpha)= E_t integral_0^X (1+v/c)^(c alpha-1/2)
                      [R_b(w;X-v,t)/r_b(w,t)] dv / f_t(alpha).

It is analytic and bounded on the arm tube. By (3.1) and the uniform exponential approximation of the power,

    J_{b,w,c}(alpha)=1/(alpha+w)+O(1/c)                    (5.1)

on the tube. Indeed the limiting numerator is (f_t(alpha)-f_t(-w))/(alpha+w)=f_t(alpha)/(alpha+w), because f_t(-w)=0 at every pole, independently of order. The tube stays within |Im alpha|<pi/(2M) and hence avoids -w. This also establishes the uniform analytic O(1/c) estimate when w varies in its retained compact range.

Reverse both Frobenius sequences to increasing order. The nodes alpha_i,beta_i are positive, spacing at least 1/c, and sum_i(alpha_i+beta_i)=n/c<=M_0; rank r<=sqrt(M_0 c). Since 2(Lambda-delta)>M_0, at most the greatest leg b=b_* can retain poles. Interpolate the exponentially small grid error alone by tensor Lagrange polynomials. On the fixed enclosing contour product the interpolation costs exp(O(sqrt(c) log c)), leaving exponentially small analytic norm, as in the earlier compact-law proof. The exact pole-removed real matrix B is consequently C+D, where C_ij=1/(alpha_i+beta_j) and D is an analytic kernel evaluation of uniform O(1/c).

Here are the uniform inverse details to make clear why multiple poles and growing rank do not amplify errors. For v_alpha(z)_i=(z-alpha_i)^(-1) and v_beta(y)_j=(y-beta_j)^(-1), the Cauchy inverse contraction is

    v_beta(y)^t C^(-1)v_alpha(z)
      = [prod_i (z+beta_i)(y+alpha_i)/((z-alpha_i)(y-beta_i))-1]/(z+y).

This is the rational interpolation identity of the pinned all-shape proof. Each factor differs from 1 by (z+y)(alpha_i+beta_i)/((z-alpha_i)(y-beta_i)); telescoping cancels the apparent z+y denominator and bounds the contraction uniformly on enclosing contours, using the bounded node sum. Cauchy integration then bounds all eigenvalues of C^(-1)D by O(1/c): if C^(-1)D v=lambda v, apply v_beta(y)^t and the double Cauchy integral, take supremum over the beta contour, and note the nonzero rational function v_beta(y)^t v has positive sup norm for v!=0. Thus the real matrix C+zD is nonsingular for 0<=z<=1 for large c. The Cauchy determinant with both orders increasing is positive, so det B>0. This is exact, with no division by an approximate or poorly conditioned determinant.

Define P_lambda=det B divided by all the positive row/column scaling factors mapping the Giambelli matrix to the normalized one. If nothing is retained, s_lambda/P_lambda=1 exactly. Otherwise the determinant lemma (all residue vectors in ONE matrix column) yields the exact identity

    s_lambda/P_lambda
      =1-sum_{retained upper w} 2 Re[
          (r_b(w,t)/g_t(beta_*)) e_*^t B^(-1) J_{b,w,c}(alpha_i)]. (5.2)

For any sequence n/c->Lambda and b/c->Lambda, we have beta_*->Lambda and sum_i alpha_i+sum_{j!=*} beta_j->0. Rational interpolation gives

    Q_*(w)= e_*^t C^(-1)[1/(alpha_i+w)]_i
      = prod_i (beta_*+alpha_i)/(w+alpha_i)
                  prod_{j!=*}(w-beta_j)/(beta_*-beta_j)
      = (beta_*+alpha_*)/(w+alpha_*) prod_{j!=*}
           [1+(w-beta_*)(alpha_j+beta_j)/((w+alpha_j)(beta_*-beta_j))].

Thus Q_*(w)=beta_*/w+o(1) uniformly in the retained compact pole range, by the vanishing sum of other nodes and denominators bounded away from zero. The same product bounds Q_*(-z) uniformly on the fixed arm contour; no bound on entries of C^(-1) is needed. For analytic bounded J, put y=B^(-1)J and phi(z)=v_beta(z)^t y. From y=C^(-1)J-C^(-1)D y, the single/double Cauchy integrals and inverse contraction bound give ||phi||<=C_1||J||+O(1/c)||phi||, so ||phi|| is bounded. Applying e_*^t to that identity and using the Q_*(-z) bound shows e_*^t B^(-1)J=e_*^t C^(-1)J+O(1/c). Replacing J by 1/(alpha+w) using (5.1) incurs O(1/c) in the same contour integral. Consequently, uniformly along all these sequences,

    e_*^t B^(-1) J_{b,w,c}(alpha_i)=beta_*/w+o(1).          (5.3)

The estimate holds for every retained pair, regardless of ties or multiplicity, since their number is uniformly bounded. Equations (5.2)-(5.3) do not require any simultaneous phase choice for the poles.

## 6. Proof of the degree, localization and longest-column statements

Suppose along a sequence there is a negative shape at n<=d_0(c)-C_0. The earlier uniform linear positivity forces n/c->Lambda and its macroscopic-leg corollary forces greatest b/c->Lambda (otherwise take a contradicting subsequence bounded away from Lambda). By (5.2)-(5.3) and (3.2)-(3.3), comparing b<=n with d_0(c)-C_0 gives a bound for the absolute correction by C sum_j exp(-L_j C_0), since all c-exponents m_j-1/2-kappa L_j<=0. For a sufficiently large fixed C_0 this is <1, contradiction. Thus all lower degrees are strictly positive. Section 4 supplies the matching upper window by a column, proving Theorem A's degree formulas.

If n=d_0(c)+O(1) and a negative shape has n-(b+1) unbounded, the comparison bound in Section 3 adds exp(-ell(n-b)) to every residue amplitude. With (5.3) this makes (5.2) tend to 1, contradiction. Hence the number of boxes outside the longest column is bounded uniformly. Equations (3.3) and (5.2) similarly force at least one effective pair with its stated O(1/c) or O(c^(-1/2)) tilt localization: outside all such scaled neighborhoods with diverging scaled distance every effective contribution tends to zero, while non-effective contributions vanish uniformly. This proves the remaining part of Theorem A.

Now at n=d_0(c)+O(1), set k=b+1. If b/c tends to Lambda, all residues at b and k are bounded and
    r_k(w,t) = ((b+1)/(cw)) r_b(w,t)(1+O(1/c)),
directly from the leading residue formula, since the nonzero factor (1-b/(cw))^(m_j-1) changes relatively by O(1/c). The smooth uniform g_t factors at beta_* and k/c differ by O(1/c). Thus (5.2)-(5.3) and (3.4), or its identical coefficient formula at k<=n, give Theorem B. If k-d_0(c) tends to -infinity but k/c->Lambda, both residues tend to zero by the comparison estimate; if b/c is bounded away below Lambda all residues at b,k are exponentially small. Retention decisions can differ between b and b+1 at the fixed region edge only where a strict exponential gap holds. This covers all sequences, proving uniformity. The exact positive baseline may depend on the contour choice, which does not affect the sign or the comparison. For t>0 the infimum is bounded by the column envelopes with uniform o(1), and for each k<=n the hook (n-k+1,1^(k-1)) realizes longest column k. This yields the all-shape formula in Theorem C; distant k have normalized values tending uniformly to 1 by the same coefficient estimates.

If every effective pair is stationary, all have L_j=u_* and each is isolated at its optimizer from any other effective pair (even at the boundary). Hence W(c,n,s)=K_max exp(u_* s), independent of phase, K_max=max effective K_j>0. If first all-shape negativity were earlier than first column negativity along a sequence, Theorem A puts the degree at n=d_0+s with bounded s. Nonnegative columns at degree n imply K_max exp(u_*s)<=1+o(1), while the shape is a noncolumn and has k<=n-1. By Theorem B and the column envelope its normalized value is at least 1-exp(-u_*)+o(1)>0 (or tends to 1 if k is distant), contradiction. This proves exact eventual equality in the stationary regime.

## 7. Genuine competing-pole examples and scope

The effective boundary sum is not vacuous. Construct a compact law as a convolution of two groups of endpoint Bernoulli variables. Set Lambda=1, L_1=1, L_2=11/9, m_1=5, m_2=6. Define x_i=1-L_i, b_i=sqrt(exp(-2L_i)-x_i^2)>0, a_i=-x_i, span M_i=pi/b_i, upper mass p_i=1/(1+exp(M_i a_i)). For each i take m_i independent copies of a Bernoulli on {0,M_i} with upper mass p_i. Positivity of b_2 follows, for example, exp(11/9)<9/2 (use exp(11/9)<exp(3/2)<9/2), so exp(-11/9)>2/9. Both L_i>u_*, both closest conjugate pairs have constrained optimum at t=0 (B_i>0), and root 1, by the defining relation for Psi. Higher imaginary multiples of the same zero family have strictly larger constrained root: A_b(T) strictly increases with b at fixed T by implicit differentiation, and the minimum over T>=a_i is attained. Their higher roots therefore cannot attain 1. The two closest pairs have distinct real parts, so neither multiplicity is affected by the other factor. Both are effective, with kappa=(5-1/2)/1=(6-1/2)/(11/9)=9/2. Their phase terms in Theorem C must be optimized at the same u. This is a fixed exact law, not a law depending on c.

Likewise a mixed stationary/nonstationary example is obtained with L_1=u_*, L_2=(7/5)u_*, m_1=3,m_2=4. The b_i are positive (3/4<u_*<4/5, so 1.05<L_2<1.12 and |1-L_2|<0.12, while exp(-1.12)>0.12). The first pair is stationary at the boundary, the second is nonstationary there; both effective. The tail argument in Section 4 explicitly covers this geometry.

For repeated copies of a simple-zero base, the active orders become m, so the asserted correction and examples follow from the formula. Neither a fixed order of the poles nor a single dominant conjugate pair is required in the theorem. The remaining questions are exact finite rounding and possible bounded-degree gap classification for general nonstationary competing phases, external priority, and extension to noncomplex Jack fields or unbounded laws. This is a complete asymptotic companion at author level, not a new original problem or independently verified result.
