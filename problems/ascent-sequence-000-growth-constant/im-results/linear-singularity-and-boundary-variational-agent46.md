# Exact linear-order singular correction by a finite-run boundary variational principle

Agent46, 2026-12-03, issue #2962. New analytic candidate; independent review and external priority pending. The theorem below resolves existence of the linear logarithmic term of the generating-function singularity, beyond the prior O(log x) error. It gives a convergent variational characterization, not a closed elementary value. The exact individual-coefficient log n term remains open. All estimates are for fixed r>=2.

## 1. Statement

Use E_j(x)=sum_(k=0)^j x^k/k!, q=log E_r(x), w=(1+x)^(-1), phi=(exp(q)-1)/q, t(x)=int_0^x log(E_r)/(E_r-1), tau=t(infinity). For the initial state y0=((r-1,r),1), let F(t,y0)=C'_r(t), where C_r(t)=sum_(n>=1)c_(r,n)t^n/n!. Set

    D_*=r/(r+1), C_*=r(2r+1)/(2(r+1)),
    J(x)=integral_0^x (D_* q(v)+C_*)/(1+v) dv,
    P_0(x,y)=sum_i log E_(c_i)(x).

There exists a finite constant ell_r such that

    log F(t(x),y0)=P_0(x,y0)+J(x)+ell_r q+o(q).                 (1)

The exact constant is characterized by the finite-run type optimizations in sections 4-6. Consequently, with X=log x,

    log F(t(x),y0) = r^2/(2(r+1)) X^2 + B_r^sing X + o(X),
    B_r^sing = 2r-1+C_*-D_* log(r!)+r ell_r.                   (2)

With L=log(1/(tau-t)) and A=r^2/[2(r+1)(r-1)^2], both F and C have actual linear coefficients:

    log F = A L^2+2 A L log L+B_F L+o(L),
    log C = A L^2+2 A L log L+(B_F-1)L+o(L),
    B_F = 2 A log(r r!/(r-1)^2)+B_r^sing/(r-1).              (3)

The prior logarithmic-error bound (Agent8) established only an O(L) remainder. The new proof separates an exact universal large-state residual constant from the initial small-mass boundary, treating the latter by a finite-dimensional entropy variational problem.

## 2. A second-order rank correction

Use the ordered states, token mass m=sum c_i, token second-moment ratio alpha=sum c_i^2/m, weights a_j=E_(j-1)/(w E_j), M=sum a_i, weighted cutoff z, cumulative weighted-rank coordinate y_i and circular displacement ell_i from Agent12's sharp residual proof. The first corrected histogram is G=exp(P_0+R), where

    R=-q z-q alpha/[2(r+1)]+(q/M)B(alpha)z+(q^2/M)H_y(z),
    B(alpha)=r(r-alpha)/(2(r+1)).

H_y is the first periodic primitive defined in that proof. The exact choice interval measure I_i has total W phi, W=wM, and normalized continuous circular law dnu_z=q exp(-q ell)/(1-exp(-q)) d ell on [0,1). The sharp log-ratio calculation gives
    log(lambda_i/I_i)= (q/M) D(v)+O(q^2/M^2+q/(Mx)),
    D(v)=f_y(v)+q[H_y(v)-H_y(z)]-r(1-A_i)v+B(alpha)ell,
where lambda_i=G(y')/G(y), f_y is the first-order profile function, |D(v)|<=C(1+q ell). Here and below constants depend only on r once the fixed large-state threshold is chosen. We retain, rather than bound, the constant-order terms of the expansion. Periodic integration by parts gives mean(f_y)=D_*+O(1/x). Hence
    [(TG)/G-W phi]/(w phi)
       =D_*q-r q E_nu[v 1_{v<z}]+B(alpha) q E_nu ell
           +O(q^2/m+q/x).
We have
    q E_nu ell=1-q/(exp(q)-1),
    q E_nu[v 1_{v<z}]
       =[exp(-q(1-z))-(1+qz)exp(-q)]/(1-exp(-q)).
Also, holding the state fixed and differentiating R in x,
    R_x/w=-r[z+alpha/(2(r+1))]+O(q^2/m+q/x),
using a_r=r+O(1/x), z_x=O(w^2), normalized primitive derivatives O(w^2), and M_x/M=O(w^2). The alpha terms therefore cancel with B(alpha) exactly at constant order. Define a continuous periodic function, on 0<=z<=1,
    g_q(z)=r z-r [exp(-q(1-z))-exp(-q)]/(1-exp(-q)),
    bar g_q=integral_0^1 g_q(z) dz
           =r/2-r[1/q-1/(exp(q)-1)].
The difference from the exact nonascent expectation above is O(q exp(-q)); g_q(0)=g_q(1)=0. It follows that
    [(TG)/G-partial_t log G]/(w phi)
       =D_*q+r^2/[2(r+1)]+g_q(z)
           +O(q^2/m+q/x+q exp(-q)).                         (4)

The cutoff-dependent term cannot simply be replaced by its mean pointwise. To remove it, set
    H2_q(z)=integral_0^z (bar g_q-g_q(v)) dv,
    K_q(y)=[q H2_q(z)+g_q(z)]/M,
    G2=G exp(K_q).
H2 is periodic Lipschitz with bounded norm, and g_q is periodic Lipschitz with constant O(q). The extra g_q term is important: for the exponential interval law,
    q E[H2(v)-H2(z)]=bar g_q-E[g_q(v)]
exactly, so adding E[g_q(v)-g_q(z)] leaves bar g_q-g_q(z).

For completeness, the actual discrete successor differs from this continuous-rank calculation by O(q/M^2) in the correction difference: z'=y_i+O(1/M), v-y_i=O(1/M), M'=M+O(1), and the numerator is O(q) with Lipschitz constant O(q). The continuous difference is bounded by C(1+q ell)/M (periodicity is used across the wrap). Expanding exp(Delta K) and comparing lambda_i/I_i by the preceding exponential domination, the expected quadratic and cross errors are O(q/M^2), multiplied by W phi. Consequently
    [(TG2)/G2-(TG)/G]/(w phi)=bar g_q-g_q(z)+O(q/m).
At fixed state |partial_q g_q|+|partial_q H2_q|=O(1/q) uniformly for q>=1, by bounding d exp(-qd) for d in [0,1]. Thus (K_q)_x/w=O(1/M) using the preceding weight derivatives and q w bounded. Combining with (4) proves the refined residual
    [(TG2)/G2-partial_t log G2]/(w phi)
       =D_*q+C_*+O(1/q+q^2/m+q/x)                           (5)
uniformly for large q, m>=K_0 q with sufficiently large fixed K_0. The coefficient C_* is universal. This is a new exact constant-order generator correction; it is not inferred from numerical extrapolation.

## 3. Uniform large-state singular approximation

We show that for fixed sufficiently large K_0 and all m>=4K_0 q,
    log F(t(x),y)=P_0(x,y)+J(x)-q[z+alpha/(2(r+1))]
                      +O(log q+q^2/m),                     (6)
with a constant independent of x,y. We also need the uniform global upper bound
    log F(t(x),y)<=P_0(x,y)+J(x)+Cq.                         (7)
These follow from the reciprocal-potential method of Agent8, sharpened using (5); details of the transfer follow.

Take Q=min(q,m/K_0) inside the correction R and K only (not the histogram). Put a=a(m/(K_0 q)), equal to 1 up to 1/2 and r from 3/4 onward, linear between, P=m-a z_tok+r, D=C_0 q^2/(P+K_0 q), where z_tok is the token cutoff. The globally positive upper weight is G2^+=histogram exp(R^0+K^0+D). For large states m>=1.5 K_0 q, a=r, Q=q also at successors for large q. The exact reciprocal subtraction has
    Delta D=-s_eff Delta P, s_eff=C_0 q^2/[(P+K_0q)(P'+K_0q)],
    Delta P=r-1-r ell+O(1/m+1/x).
The G2 tilted jump law has the same exponential tail domination as G (the added K is bounded and its jump difference is O((1+q ell)/M)). For fixed bounded s, E exp(sr ell)-1=O(s/q). Taking K_0 sufficiently large followed by C_0 sufficiently large gives a rate decrease at least c m w phi min(C_0 q^2/m^2,1), dominating the O(q^2/m) error in (5), with constants chosen as in Agent8's proof. More explicitly when s<=1 the lower bound is c C_0 w phi q^2/m; when s>1 use q/m<=1/(1.5 K_0), so the error is a sufficiently small fraction of m w phi. The time derivative of D is nonnegative here.

For small states m<=1.5K_0 q, the clipped K^0 has magnitude O(Q/M)=O(1/K_0) and hence only bounded rate multiplier. Define g_Q continuously at Q=0 (its limit is zero). The clipped rank estimate remains C w a_j exp(q) exp(-(q-Q)(1-A_i)-Q ell_i/2), up to a fixed factor. Summing its rank intervals yields C M/(1+Q)<=C K_0; long displacements ell_i>=d have extra exp(-Qd/4). The suppression proof is the same explicit case division: for m<=K_0q/2, a=1, every ascent has Delta P>=r-2+r/(m+r-1)>0 except for O(1/q) at the interpolation boundary. On bounded m this is a fixed positive minimum; on large m short displacements have Delta P>=1/2, while long ascents cannot be enhanced by more than 2 for large q. Nonascents have exp(-q/2) suppression. For K_0q/2<m<=1.5K_0q, Q>=q/2, long displacements are exponentially small despite bounded reciprocal enhancement, short ascents and short a=r nonascents have Delta P>=1/2, and a<r nonascents have exp(-q/4). Choose the bounded-m threshold large, then C_0 large, then q large. The entire small-state rate is at most an arbitrarily small fixed multiple of w exp(q); the derivatives of the clipped corrections and D are O(w), so the residual is below D_*q+C_*+O(1/q+q/x) in units w phi. Thus positive semigroup comparison, beginning at a fixed large q_*, yields the global upper
    log F <= log G2^++J+O(log q).
Indeed integral (1/q+q/x)w dx=O(log q), and the compact comparison at q_* bounds the initial multiplier uniformly. This gives (7) for all states; for large m the reciprocal D and the nonleading parts of R,K have size O(q^2/m), giving the upper half of (6).

For the lower half in large states use G2^-=G2 exp(-D) only on m>=1.5 K_0 q (a=r there). Its reciprocal multiplier is exp(s_eff Delta P). By Jensen's inequality, E exp(-s r ell)>=exp(-s r E ell), and the mean displacement is O(1/q). Thus its rate increases by at least c m w phi min(C_0 q^2/m^2,1) for large q, and -D has nonpositive time derivative. This absorbs the lower residual error in (5), so
    [(TG2^-)/G2^- -partial_t log G2^-]/(w phi)
       >= D_*q+C_*-C(1/q+q/x)
in this region. The jump chain tilted by G2^- still has uniformly exponentially small probability of a fixed long displacement, because D changes by a bounded amount per jump there. Starting at m>=4K_0 q_start and following decreasing physical time to q_*, keep the fixed mass barrier 2K_0 q_start. Three jumps of sufficiently short circular displacement imply at most one nonascent by telescoping the token cutoff; then mass increases by at least 2r-3>=1. A bad block decreases mass by at most 3. The conditional probability of a bad block is uniformly small on q>=q_*; extend with constant q_* if needed to complete the final block. Exponential bounded-increment stopping (as in the sharp lower proof) gives probability >=1/2 of never falling below the barrier. All its states are in the large-state region, even though q decreases. On compact t intervals the chain is nonexplosive, and the localized nonnegative F/G2^- martingale yields the lower Feynman-Kac expectation by Fatou. The compact-time lower comparison at q_* has a uniform positive factor. Integrating the residual along these good paths gives log F>=log G2^-+J-O(log q). This proves (6).

In (6) one may replace z by z_tok with error O(q/x), already absorbed. At the initial fixed state the previous Agent8 O(log x) theorem together with (7) gives
    |log F(t(x),y0)-P_0(x,y0)-J(x)|<=Cq.                    (8)
We now resolve existence of its normalized linear limit despite the small mass.

## 4. Weighted finite-run arrays

Let a prefix of k steps from y0 have length n=k+1, L nonascents and b=L+1 maximal increasing runs. Its terminal token mass is
    m=2r-1+(r-1)k-r L.
Its terminal factorial weight is
    W(prefix)=product_(active labels i) 1/c_i!,
with exhausted labels understood to contribute 1/0!=1. Use the exact run-column representation of finite-run-crossover-agent46.md. There are n-b+1 columns representing labels 0,...,n-b, each column a subset S of row indices of size <=r; an additional highest unused label contributes the factor 1/r!. Each column has weight w_S=1/(r-|S|)!. The true block row balances are b_j row incidences in block 1's row and b_j+1 for later rows, where b_j denotes the length of block j; more precisely total incidences of row j equal b_j+1_{j>=2}. Appending one empty column to each block j>=2 makes the array balanced. This is an injective map changing the product weight by (1/r!)^(b-1). Therefore the weighted true count W_(n,b) is bounded by
    W_(n,b) <= (r!)^(b-1) [z^n] H_b^w(z),                   (9)
dropping the extra top factor <=1.

The weighted balanced OGF has the same backward derivation as the unweighted one. If the future row variables already obtained are y_1,...,y_l, let
    P_j^(l)=sum_(S subset of [l], |S|<=j) product_(i in S)y_i/(j-|S|)!,
    P_j^(0)=1/j!, P_0=1.
In the next block a column containing its own row has future-subset polynomial P_(r-1), an absent column has P_r. Summation over the interleavings with a fixed incoming row count gives y_(l+1)=z P_r/(1-z P_(r-1)) and multiplies H by (1-z P_(r-1))^(-1). Update
    P_j^(l+1)=P_j^(l)+y_(l+1) P_(j-1)^(l) (j>=1),
    H_b^w=product_(l=0)^(b-1) (1-z P_(r-1)^(l))^(-1).
All coefficients are nonnegative.

Write
    beta_inf=r!/(r-1).
For every 0<t_0<beta_inf there is M_0 such that uniformly b>=M_0,
    H_b^w(t_0/b)<=C_(t_0,r), and hence
    W_(n,b)<=(r!)^b C_(t_0,r)(b/t_0)^n.                   (10)
Proof: for z=t_0/b the recurrence is the Euler discretization of dP_j/ds=P_r P_(j-1) with initial P_j=1/j!. Internal coordinate x with dx/ds=P_r gives P_j=(1+x)^j/j!, and the blowup time is integral_0^infty dx/P_r(x)=beta_inf. Uniform Euler convergence on [0,t_0] holds by the standard compact Lipschitz estimate (local error O(z^2), discrete Gronwall). In particular all P_j remain bounded and denominators >1/2, so log H is O(bz)=O(1). This proves (10). For each fixed b the finite rational recurrence is analytic in some positive disk; thus W_(n,b)<=C_b R_b^n for finite R_b. Only these upper estimates are needed.

## 5. Exact entropy types with a prescribed last-row cutoff

Fix b>=1 (number of increasing runs), and a block index h in 1,...,b that contains the last occurrence in row b. Split block h at that occurrence into a before-part and an after-part; all earlier blocks are before and later blocks after. In every part of block j a column is a subset S of {j,...,b} with |S|<=r; after-parts exclude b. For a limiting type write p_(j,s,S)>=0 for the fraction of all columns of that subset in that part, with total 1. Only one part is used in each j other than h. Write p_(j,s)=sum_S p_(j,s,S). The balanced type polytope is defined by the exact linear equations
    sum_(j,s,S containing i) p_(j,s,S) = sum_s p_(i,s)  for i=1,...,b.
Call it P_(b,h). It is compact and rational. In particular sum |S|p=1, so mean remaining capacity equals r-1. Set
    z(p)=sum_(before parts,S)(r-|S|)p/(r-1),
    alpha(p)=sum_(all parts,S)(r-|S|)^2 p/(r-1),
    E(p)=sum_(parts) [p_(j,s) log p_(j,s)-sum_S p_(j,s,S) log p_(j,s,S)]
                  -sum_(parts,S) p_(j,s,S) log((r-|S|)!),
where 0 log 0=0. The first two functions give limiting token cutoff and token-square ratio respectively; the extra highest unused label is negligible. E(p) is the exponential entropy of permutations of the columns within parts, including the factorial weights.

For fixed b, true run arrays have the displayed balances up to O_b(1/n). There are only polynomially many integer type vectors as n grows. The number of ordered arrays of each type times its factorial weight is bounded above by exp(n E(p_n)+O_b(log n)) by the exact multinomial counts (the last-row marker constraint can be ignored in the upper bound). Every limiting type lies in the displayed polytope. Conversely every rational p in that polytope is realizable in exponential scale, with the specified cutoff and true run boundaries. Here is a bounded repair that also works for h<b-1, where simply appending adjacent-row pairs would put a row-b occurrence on the wrong side of the cutoff.

Multiply rational p by a common denominator and take integer multiples for all part counts, obtaining balanced arrays with arbitrary permutations in every part. Add a fixed true run-array gadget: row 1 is 0,1,...,b-1, and the remaining b-1 singleton rows are b-2,b-3,...,0. These labels give b increasing runs, each column size <=2<=r, all gadget columns in block 1, every row nonempty and every nonascent boundary witnessed by the gadget. Insert its block-1 columns before the arbitrary columns of block 1. To guarantee a last row-b occurrence at the desired split, if h<b add the column {h,b} at the end of the before-part of block h and an empty column in block b. This balanced addition adds one block-h column and one incidence of row h, one block-b empty column and one incidence of row b. If h=b, add the single column {b} at the split instead, also balanced. All gadget row-b occurrences precede this marker and after-parts have no row b. The combined array has true row balances (the gadget provides the +1's), all runs nonempty, and all boundary witnesses remain valid under the preserved order of gadget columns. It is therefore a literal word by the exact run-column criterion. The repair costs O_b(1) columns and incidences, and adds a bounded weight factor. Permutations within parts remain injective because their segment sizes and the insertion positions are fixed. Stirling gives the lower rate E(p). Rational points are dense in the rational polytope, and E,z,alpha are continuous, so this also establishes the limiting variational lower for every real type.

## 6. Boundary variational formula and proof of existence

For fixed s>0, let x0 solve q(x0)=q(x)-s, t0=t(x0), Delta=t(x)-t0. Set
    beta_s=beta_inf (1-exp(-(r-1)s/r)).
From the exact physical tail tau-t(x)~r r! log x/[(r-1)x^(r-1)] and x~(r! exp q)^(1/r),
    Delta x0^(r-1)/q -> beta_s, x0^r~r! exp(q-s),
    [J(x0)-J(x)]/q -> -s/(r+1).                            (11)

Let
    L_q=[log F(t(x),y0)-P_0(x,y0)-J(x)]/q.
For K sufficiently large define the explicit variational number
    V_s(K)=sup { kappa[1+log(beta_s/kappa)+E(p)]
                       -(b-1)-z(p)-alpha(p)/(2(r+1))-s/(r+1):
                  b>=1 integer, 1<=h<=b, p in P_(b,h),
                  kappa>=K/(r-1)}.                          (12)
For each fixed s,K it is a finite-dimensional optimization over a finite effective range of b and kappa (bounds proved below). For fixed p the maximum in kappa is attained at max(K/(r-1), beta_s exp E(p)), since the derivative is log(beta_s/kappa)+E(p). The exact constant is
    ell_r=lim_(K->infty) limsup_(s->infty) V_s(K)
         =lim_(K->infty) liminf_(s->infty) V_s(K).             (13)
In fact |ell_r-V_s(K)|<=C/K for all sufficiently large s depending on K. This formula requires no singularity fit.

Use the positive semigroup identity
    F(t(x),y0)=sum_(k>=0) Delta^k/k! sum_(prefix length k) F(t0,y).
It follows by binomial convolution of the exact series, all terms nonnegative. For every prefix with L=b-1 nonascents, m=2r-1+(r-1)k-rL. Uniformly for all its states,
    product E_(c_i)(x0) = x0^m W(prefix) exp(O((k+2)/x0)),
with lower error >=0, since r fixed and #active<=k+2. Dividing by the initial histogram at x, the prefactor x0^(2r-1)/exp(P_0(x,y0)) is bounded above and below by constants depending on s. The remaining factors are
    [Delta x0^(r-1)]^k/k! * x0^(-r L) * W(prefix)
         * exp(O((k+2)/x0)).
For fixed s, k/q->kappa>0 and fixed b, their log divided by q tends, on type p after summing permutations, to
    kappa[1+log(beta_s/kappa)+E(p)]-(b-1).
If m>=Kq, (6) at x0 adds -z(p)-alpha(p)/(2(r+1)) with uniform error O(1/K)+o(1); (11) gives the common scalar shift. Thus the finite-run type analysis implies that the log of the sum restricted to m>=Kq, divided by q and with the initial J,histogram removed, lies between V_s(K)-C/K and V_s(K)+C/K in liminf/limsup. The constraint m>=Kq corresponds precisely to kappa>=K/(r-1) at fixed b. Equality in the constraint can be approached from strictly larger kappa for the lower bound. We justify compactness of the sum before drawing the conclusion.

Fix s and choose beta_s<beta'<t_0<beta_inf. For q sufficiently large, Delta x0^(r-1) exp(C/x0)<=beta' q and x0^(-rL)<=(C_s exp(-q))^L. Using (7) for every state and (10) for b large, the sum over all k for a particular b is at most, apart from initial and common scalar factors,
    exp(Cq) C (r!)^b (C_s exp(-q))^(b-1) (b/t_0)
                 exp(beta' q b/t_0).
Because beta'/t_0<1, this decays exponentially in qb up to exp(C' q+O_s(b)+log b). Summing b>=B gives arbitrarily negative limiting log/q as B grows. For each of the remaining finitely many b, W_(k+1,b)<=C_b R_b^(k+1), and the factorial tail k>=R q is bounded by a Poisson exponential tail whose log/q tends to minus infinity as R grows. Thus at fixed s all sums can be restricted to fixed finite b and k/q in a compact interval at any prescribed exponential accuracy. In particular (12) is finite and only a finite effective b,kappa range can contribute, by applying the same bounds to the type lower construction. On these ranges the number of types and k values is polynomial in q, so maxima give the logarithmic sums. The lower construction may choose k freely with k/q approaching the desired kappa (integer multiples of a rational type denominator plus the bounded gadget), which is legitimate in this semigroup sum. This proves the claimed liminf/limsup for the large-mass contribution.

It remains to show that small masses can be discarded for sufficiently large s, even though the upper estimate (7) there has an O(q) error. Use a cruder bound independent of s. By the unweighted balanced array bound with unrestricted column sizes, whose OGF is (1-bz)^(-1), the number of length k+1 prefixes with b runs is at most b^(k+1). W(prefix)<=1. For q large depending on s, Delta x0^(r-1) exp(C/x0)<=(beta_inf+1)q and x0^(-rL)<=exp(-qL/2). On m<Kq, either k<=C_K q or L>=c_r k (take e.g. C_K large enough that (r-1)k-Kq>= (r-1)k/2). In the first range use k!>=(k/e)^k and the unweighted count. The logarithm divided by q is bounded above by a finite constant depending only on K,r:
    sup_(0<=kappa<=C_K,L>=0)
        {kappa log(e(beta_inf+1)(L+1)/kappa)-L/2}
plus a negligible term. This is finite since the log in L grows sublinearly, and kappa log kappa is bounded on the compact interval. There are O(q^2) terms in this range (L<=k). In the second range use the unrestricted total prefix bound (k+1)!; the normalized terms are at most (k+1)((beta_inf+1)q)^k exp(-c_r q k/2), summable with arbitrarily negative log/q for k>C_K q. The global upper correction (7) contributes at most Cq; initial fixed factor is exp(O_s(1)); and (11) subtracts s/(r+1) at log/q scale. We obtain a small-state limsup <=C_K'-s/(r+1), where C_K' is independent of s.

By (8) the full L_q is bounded below by a finite constant -C independently of q. Choose s sufficiently large for the small-state limsup to be <-C-1. Then all exponential-scale mass comes from the m>=Kq portion; its liminf and limsup are within C/K of the same V_s(K). In particular limsup L_q-liminf L_q<=2C/K for every sufficiently large K. Sending K to infinity proves the finite limit ell_r and the approximation (13). This establishes (1), including the exact initial boundary contribution as a convergent variational characterization. QED.

## 7. Physical singular expansion and what it says about individual coefficients

Since q=r log x-log(r!)+O(1/x),
    J(x)=D_*r/2 log^2 x+(C_*-D_*log(r!)) log x+O(1),
and the initial histogram logarithm is (2r-1)log x+O(1). This proves (2). The physical deficit obeys
    L=(r-1)log x-log log x-log(r r!/(r-1))+o(1),
so log x=[L+log L+log(r r!/(r-1)^2)+o(1)]/(r-1), giving the F expansion in (3). Since C(t)=integral_0^t F(v)dv, write u=log(1/(tau-v)); dv=exp(-u)du. The upper and lower F estimates with error bounded by epsilon u for large u give log C=A L^2+2A L log L+(B_F-1)L+o(L): for the upper bound the polynomial exponent including -u is eventually increasing, and the integration length contributes O(log L); for the lower integrate u in [L-1/L,L]. This proves the second expansion without assuming derivatives of the o(L) term.

Here is an exact consequence for the remaining coefficient question. Write b_n=tau^n c_(r,n)/n!, A as above, and let
    B_C'=B_F-1-2A log tau,
    B0=B_C'-1-2A log(2A)+2A.
The singular expansion and nonnegative coefficients imply
    B0 <= limsup_(n->infty) [log b_n-A log^2 n]/log n <= B0+1. (14)
For the lower inequality, if the limsup were B<B0, eventually b_n<=exp(A log^2 n+B' log n) for some B'<B0. The corresponding Abelian sum at t=tau(1-delta) has log
    A L_delta^2+2A L_delta log L_delta
       +[2A log(2A)+B'+1-2A] L_delta+o(L_delta),
    L_delta=log(1/delta).
To see this, compare the sum with the integral using s=log n and dn=exp(s)ds, and maximize A s^2+(B'+1)s-delta exp(s). Its large maximizer is s=L_delta+log L_delta+log(2A)+o(1); the integral has log equal to its maximum plus o(L_delta) (restrict s within 1/L_delta for the lower and bound the tails by eventual monotonicity and exponential decay; sum-integral error is subleading). Replacing delta by -log(1-delta)=delta(1+O(delta)) changes no displayed term. The strict smaller linear coefficient contradicts (3). For the upper inequality keep the n-th term and choose delta=2A log n/n; substituting L_delta=log n-log log n-log(2A) gives exactly B0+1. If Agent8's consecutive-ratio quantitative theorem is used, the upper endpoint improves to B0+1/2: in a window |k-n|<=c sqrt(n/log n), the log b_k differs from log b_n by O(1) using its O(sqrt(log n/n)) ratio error, and delta k also changes by o(1). Keeping this many terms improves the upper extraction by (1/2)log n+o(log n). This last refinement is conditional on that separate ratio theorem (not independently reviewed in this report).

Equation (14) is a bounded explicit interval, not a determination of the pointwise log n coefficient. Closing its gap requires a local coefficient estimate at the broad near-singularity saddle, or stronger all-n control. The present theorem proves existence of the singular linear logarithmic coefficient and resolves the small-mass boundary at that scale by (12)-(13). No original-count increment.
