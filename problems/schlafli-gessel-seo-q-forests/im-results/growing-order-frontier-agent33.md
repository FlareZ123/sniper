# Growing Hankel order: exact finite frontier and finite-product amplitude

Agent 33, issue #1169, 2026-12-03. Extends the [fixed-order theorem](fixed-order-rank-two-frontier-agent33.md) of this invocation. Builds on Agent25's [fixed-q](fixed-q-rank-two-frontier-agent25.md) and [uniform superpolynomial-rho](uniform-superpolynomial-frontier-agent25.md) infinite-order theorems, specifically their baseline polynomials, energy perturbation method and initial infinite positive interval. New ingredients are a truncated energy norm, a finite telescoping identity, an upper witness whose coefficient bound remains controlled even at unbounded finite amplitude, a simpler exact mass transfer, and a uniform finite-to-infinite transition profile. Independent mathematical review and external priority pending.

## Main theorem

Use q>1, p=1/q, rho>0, 0<K<=1+rho, z>=0, h_n=prod_(j=1..n-1)(z+rho q^j+q^n), n>=1, m_0=1,m_n=K h_n for n>=1. Let B=log_q rho. Fix a compact J in (1,infinity) and any constant M>0. For sufficiently large rho uniformly on J, **simultaneously for every integer 3<=k<=M sqrt(B)**, the first shifted order-k PSD set is exactly [0,z_k], with simple strictly downward endpoint; all arbitrary-gap Hankel minors of orders <=k are nonnegative exactly there, strictly positive below, and the unshifted order-k block stays PD through z_k for every physical K. All higher-shift order-k blocks and all lower-order solid blocks are PD at z_k. Thus the exact TN_k frontier is K-independent.

Let C=(p;p)_infinity, c(q)=q^2(q-1)^2(1-p) C, L_k=log_q(z_k/rho), t_k=q^(-L_k). In the joint limit rho->infinity, k->infinity, k<=M sqrt(B), uniformly on J,

    Psi_k(L_k) = 1+o(1),
    Psi_k(L) = c(q) rho^(-2) q^(-L) prod_(j=2..k)(1+q^(L-j)).     (1)

The error can be taken O(q^(-c0 min(k,L_k))) for a constant c0>0 depending on J,M. Consequently L_k differs from the unique large positive root of Psi_k(L)=1 by O(q^(-c0 min(k,sqrt(B)))/min(k,sqrt(B))) (with a possibly smaller c0).

If k<= (2-epsilon) sqrt(B) for fixed epsilon>0, the fixed-order asymptotic remains uniformly valid, even as k grows:

    L_k=2B/(k-2)+log_q c_k+o(1/k),                             (2)

where c_k is the exact constant in the fixed-order theorem. At the critical growing order, write L_*=log_q(z_*/rho) for the actual infinite Stieltjes endpoint of Agent25. If |k-L_*| is bounded, then

    L_* (L_k-L_*) =
       log_q prod_(j=k+1..infinity)(1+q^(L_*-j)) + o(1).        (3)

If k-L_* -> +infinity with k<=M sqrt(B), then L_k-L_*=o(1/sqrt(B)). These assertions include a precise profile across the critical finite-section cutoff, not an interchange of limits from the fixed-order theorem. Neither unbounded q nor unrestricted k/sqrt(B) is asserted in this manuscript.

## 1. Baseline orthogonal polynomials and truncated amplitude

For z>0 put L=log_q(z/rho), t=q^(-L), delta=t/rho. As before the shifted rescaled moments and baseline are

    s_n=prod_(i=1..n)(1+t q^i+delta q^(n+1)), 
    S_n=prod_(i=1..n)(1+t q^i).

Denote the corresponding polynomial functionals by A_actual and A_0, with baseline norm ||f||^2=A_0(f^2). The baseline law on X_j=q^j has weights

    w_j=t^j p^(j(j-1)/2)/[(p;p)_j F(t)], F(t)=prod_(a>=0)(1+t p^a).

The exact monic baseline polynomials and norms are

    P_j(X)=(-1)^j S_j q^(j(j-1)/2) Q_j(X),
    Q_j(X)=sum_(i=0..j)(-1)^i p^(i(i-1)/2) {j choose i}_p X^i/S_i,
    N_j=S_j t^j q^((3j^2+j)/2)(p;p)_j.

Indeed A_0(X^r Q_j) is the finite q-binomial sum applied to the polynomial S_(r+i)/S_i of degree r in q^i. All powers below j vanish since (q^a;p)_j=0 for integers 0<=a<j. At r=j only the leading power survives; multiplying by the monic normalization gives N_j above. The orthonormal polynomials pi_j are (-1)^j A_j Q_j, where

    A_j^2=S_j t^(-j) q^(-(j^2+3j)/2)/(p;p)_j
          =p^j (-p/t;p)_j/(p;p)_j.

Use degrees <k, m=k-1, and define A^2=sum_(j=2..m) A_j^2. The key exact finite identity (j>=1) is

    A_j^2=(1+t/p)(G_(j+1)-G_j)/(p;p)_j,
    G_j=prod_(l=2..j)(1+p^l/t), G_1=1.                        (4)

This follows by pulling out (1+p/t) and using G_(j+1)-G_j=(p^(j+1)/t)G_j. No infinite q-binomial sum is needed. Put r0=floor(min(m,L)/2). As min(m,L)->infinity, the contribution of j<r0 (including j=0,1) divided by A^2 is O(q^(-c min(m,L))) and in fact much smaller: by telescoping it is bounded by a constant times (1+G_r0)/(G_(m+1)-G_2), and the ratio G_(m+1)/G_r0 contains at least order min(m,L) factors with q^(L-l)>=q^(c min(m,L)). On high j>=r0, (p;p)_j=C(1+O(p^r0)), uniformly on J. Hence

    A^2= G_k/C (1+O(q^(-c min(k,L)))),
    sum_(j<k) A_j^2=A^2(1+O(q^(-c min(k,L)))).                (5)

This truncated amplitude is valid on either side of k approximately L, even when k<<L. Define d0=(q-1)C, B1=sqrt(1-p)/sqrt(t), unit b=pi_1, and unit a with orthonormal coefficients (-1)^j A_j/A for j=2..m and zero for j=0,1. They are exactly orthogonal. Define

    Lambda=delta q d0 A B1.

Equations (4)-(5) give Lambda^2=Psi_k(L)(1+O(q^(-c min(k,L)))).

## 2. Relative finite-energy estimates

All estimates in Sections 2-4 hold along any joint family with

    k->infinity, L->infinity, k<=C0 L, B/L->infinity,           (6)

uniformly on J and for fixed C0. There is NO assumption L=2 sqrt(B)+O(1). This permits the finite-order transition far above the infinite endpoint.

With D=X partial_X, at q the finite Q_j and their first derivatives differ from (X;p)_infinity by O(p^j+t) for j large. To verify, compare coefficients using 1-(p;p)_j/(p;p)_(j-i)=O(p^(j-i)), 1-1/S_i=O(min(1,t q^i)), and the uniform Gaussian bound p^(i(i-1)/2)/(p;p)_i on the series; the omitted terms i>j are smaller. Thus DQ_j(q)=d0+O(p^j+t). Together with concentration (5),

    Df(q)=d0 A (<a,f>+O(epsilon)||f||),
    f(q)=B1 (<b,f>+O(sqrt(t))||f||),                          (7)

where epsilon=O(q^(-c min(k,L))). For the evaluation estimate, b(q)/B1=1+O(t), w_1 B1^2=1+O(t), and the evaluation norm is at most 1/sqrt(w_1). The latter and the near-unit component along b bound the orthogonal remainder by O(sqrt(t) B1).

For coefficients f_i of a polynomial of degree <k, Cauchy-Schwarz in its orthonormal expansion yields

    |f_i| <= C A ||f|| q^(-i(i-1)/2)/S_i.
    |D^r f(q^j)| <= C A ||f|| U_r(j,L),
    U_r(j,L)=sum_(i<k)(1+i)^r q^(ji-i(i-1)/2)/S_i.           (8)

Indeed the Gaussian binomial is bounded by 1/C uniformly. For fixed r, maximizing the concave quadratic gives

    U_r(j,L)<= C_r (1+j)^r q^F(j,L),
    F(j,L)=(j+1/2)^2/2                        if j+1/2<=L,
           (j+1/2+L)^2/4-L^2/2                otherwise.

Use log_q S_i=((i-L)_+^2+(i-L)_+)/2+O(1), from the bounded geometric leftover after separating each positive part. Dropping its positive linear term yields the maximum of (j+1/2)i-i^2/2-(i-L)_+^2/2. The curvature is at least 1, so summing the Gaussian costs a bounded factor times the stated polynomial weight. For j beyond a fixed large multiple of L+k use instead U_r<=k^(r+1)q^(jk). Consequently for every fixed nonnegative r,M1 and h=1,2,

    sum_(j>=1) (1+j)^M1 w_j U_r(j+1,L)/sqrt(w_(j+1))
        <= C t^(-1/2) q^(-c L),
    sum_(j>=0) (1+j)^M1 w_j U_r(j+h,L)^2 <= C.               (9)

Here are explicit exponent bounds behind the sums. In the first sum relative to t^(-1/2), the exponent for j+3/2<=L is -Lj/2+j^2/4+O(j+1)<=-Lj/4+O(j+1). For j+3/2>L up to a fixed multiple of L it is -L^2/4+O(j+L). The second sum's corresponding exponents are -Lj+j^2/2+O(j+1) and -L^2/2+O(j+L), and its j=0 term is bounded. Beyond a large fixed multiple of L, k<=C0 L and the truncated bound produce Gaussian decay q^(-j^2/8). All fixed polynomial weights are absorbed by the geometric/Gaussian sums uniformly on J.

For evaluation alone,

    sum_j (1+j)^M1 w_j |f(q^h X_j)|^2 <= q^O(L) ||f||^2.    (10)

To see this use w_j/w_(j+h)<=C t^(-h) q^(hj+O(1)), and bound (1+j)^M1 by C q^j. Multiplication by X on the degree space enlarged by a fixed number has norm bounded by the trace of the positive multiplication compression, (1+tq^N)[N]_q for a space of dimension N=k+O(1). This trace follows from the negative subleading monic coefficient of P_N by the usual telescoping three-term recurrence. Its logarithm is O(L). Repeated multiplication for the fixed power proves (10).

## 3. Perturbation, unbounded amplitude witness and derivative

The exact expansion, by choosing the t monomials in the product, is

    s_n=sum_(r=0..n) (delta q^(n+1))^r binom(n-E,r) S_n,
    E=t partial_t.

The first variation of A_actual(f^2) is

    2delta q sum_j w_j f(qX_j) Df(qX_j)
      -delta q sum_j (j-m_t) w_j f(qX_j)^2,

where m_t=sum j w_j=O(t). Its j=0 derivative term is the principal rank-two term by (7). Its j>=1 terms are bounded using |f(qX_j)|<=||f||/sqrt(w_(j+1)) and (8)-(9); the evaluation-only terms use (10). The second-order terms are bounded by C delta^2 A^2 ||f||^2: apply binom(D-E,2) to w_j f(q^2 X_j)^2 and use (8)-(9) and the product rule. Each fixed E derivative of w_j, up through order three here, is bounded by C (1+j)^a w_j for the corresponding fixed exponent a, since all fixed moments of j are bounded (indeed O(t)). The same estimates therefore hold after one frozen-polynomial L derivative, divided by log q.

For n<=2k the positive product expansion's remainder of delta order at least 3 is bounded by S_n(n delta q^(n+1))^3 exp(n delta q^(n+1)). Condition (6) makes n delta q^(n+1)=o(1). Its absolute contribution on f^2 is O(delta^3 A^2 q^O(L))||f||^2 by (8): the bound on S_n gives

    q^(-(i(i-1)+j(j-1))/2) S_(i+j)/(S_i S_j)<=q^O(L)

for i,j<k, using g(x)=(x-L)_+^2 and g(i+j)-g(i)-g(j)<=2ij<=i^2+j^2 from 0<=g''<=2. The sum adds only polynomial factors in k. The frozen-polynomial L derivative of the omitted positive monomials costs at most 2k after division by log q (total t,delta degree at most n). It obeys the same bound.

When Lambda is bounded, delta A=O(sqrt(t)), and all the errors tend to zero uniformly in (6). More precisely they are O(q^(-c min(k,L))) for all sufficiently large B/L, by (7)-(10) and the bounds delta q^O(L), delta^2 A^2, delta^3 A^2 q^O(L). Thus

    A_actual(f^2)=||f||^2+2Lambda<a,f><b,f>+O(epsilon1)||f||^2,
    (partial_L A_actual)(f^2)/log q
        =-sum_j (j-m_t) w_j f(X_j)^2
         -2delta q w0 f(q)Df(q)+O(epsilon1)||f||^2,          (11)

with epsilon1=O(q^(-c min(k,L))) (decrease c if needed). The coefficient f is frozen in the derivative, not differentiated with the moving orthonormal basis. In the leading derivative term the extra multiplier 1-m_t can be replaced by 1 with O(t Lambda) error.

The next point is essential when the finite amplitude is NOT bounded. For Lambda>=1 take f=b-Lambda^(-1)a. Its norm squared is 1+Lambda^(-2). The coefficient estimate (8) now holds with A||f|| replaced by

    A_eff <= C(t^(-1/2)+A/Lambda) <= C' A/Lambda,

since b has degree one and coefficients O(t^(-1/2)), and A/Lambda is a constant times rho t^(-1/2). This sharper bound applies to the whole f, including the cubic remainder, even if Lambda grows much faster than q^O(L). For this f, (7) gives f(q)=B1(1+o(1)), Df(q)=-(d0 A/Lambda)(1+o(1)); Db(q)=O(t^(-1/2)) is negligible. The main contribution is -2+o(1). The j>=1 first-variation bound is O(delta A_eff t^(-1/2)q^(-cL))=o(1); the second-order bound is O(delta^2 A_eff^2)=O(t); the cubic bound is O(delta^3 A_eff^2 q^O(L))=O(delta t q^O(L))=o(1). Evaluation-only terms remain small by the bounded baseline norm. Hence uniformly in (6),

    A_actual(f^2)=Lambda^(-2)-1+o(1).                        (12)

Every Lambda>=1+epsilon0 for fixed epsilon0>0 gives a negative witness, even if unbounded.

## 4. Every finite PSD singularity is simple and downward

For bounded Lambda, the first equation of (11) has exactly the rank-two main spectrum 1+Lambda,1-Lambda, and 1 on the orthogonal complement. At a PSD singularity, (12) first forces Lambda bounded, then (11) implies Lambda=1+O(epsilon1) by the minimum eigenvalue bound. Every unit kernel polynomial is consequently within o(1) in baseline norm of one of ±(b-a)/sqrt(2). The kernel is simple: otherwise there would be a unit kernel polynomial orthogonal to b-a, whose main energy is >=1 and error o(1).

For each fixed j=0,1,2,3 the normalized evaluation Riesz vector sqrt(w_j) f(q^j) approaches pi_j in norm. Indeed pi_j(q^j) sqrt(w_j)->1 by the explicit orthogonal polynomials (P_j->F_j and the exact N_j); the evaluation norm is <=1. Equation (5) puts negligible mass of a in every fixed low orthonormal degree. Thus a has negligible normalized evaluations at j=0,1,2,3, whereas b has its entire limiting mass at j=1. Any unit kernel f has baseline mass 1/2+o(1) at j=1 and at least 1/2-o(1) at j>=4. Its weighted mean index is >=2-o(1) (in fact >=5/2-o(1)). The main derivative contribution in (11) is +1+o(1) at this kernel, since the rank-two energy cancels 1. Therefore the frozen-polynomial derivative is strictly negative. Positive rescalings and congruences preserve this sign at a kernel: differentiated congruence terms vanish there. The simple zero eigenvalue thus crosses strictly downwards in the original moment matrix as L increases.

## 5. All singular points are in the controlled regime; exact mass transfer

The prior [uniform infinite theorem](uniform-superpolynomial-frontier-agent25.md) gives full Stieltjes positivity on 0<=z<=z_*, with L_*=2 sqrt(B)+5/2+O(B^(-1/2)). Each finite shifted section there is strictly PD, since any representing positive measure has unbounded support by superexponential growth. Thus every finite PSD singularity has L>L_* and satisfies k<=C0 L for k<=M sqrt(B). Moreover, along any sequence rho->infinity,k->infinity with shifted order-k PSD and L>L_*, one has L/B->0. For each fixed k0>=3, eventually k>=k0 and the fixed-order permanent exclusion theorem gives L<=2B/(k0-2)+O(1); let k0 increase. This proves (6) for ALL possible finite singular PSD points, not only a guessed window.

For each fixed rho,q,k the shifted order-k PSD set is closed, nonempty with positive initial interval, and bounded by the order-three obstruction. For sufficiently large rho, simultaneously for k<=M sqrt(B), all its singular PSD points are simple downward crossings: otherwise choose a violating sequence; bounded k contradicts the fixed-order theorem and k->infinity contradicts Sections 2-4 under (6). A closed bounded subset of the ray containing an initial interval, whose every singular point is locally feasible only to the left, must be one interval. Indeed any gap followed by a feasible point has a first feasible right endpoint, necessarily singular, contradicting local feasibility immediately to its left. This proves exact shifted connectedness and simple endpoint uniformly for growing orders.

For the unshifted physical order-k block, use the exact finite identity

    s_(n+1)(t,delta)=(1+tq+delta q^(n+2)) s_n(qt,qdelta).

Consequently for any g of degree <k-1,
    A_actual(X g^2)=(1+tq) A_(qt,qdelta)(g^2)
                         +delta q^2 A_(qt,qdelta)(g(qX)^2). (13)

The shifted amplitude of the order-(k-1) functional on the right tends to zero whenever Lambda stays bounded in (6). Indeed
    A_j(qt)^2/A_j(t)^2=(p^j+tq)/(1+tq),
and (5) puts all but o(1) of the truncated sum in high j, so A_(<k-1)(qt)/A_(<k)(t)=o(1). All other amplitude factors change only by fixed powers of q. Apply (11) at parameters qt,qdelta and k-1. Thus both terms of (13) are positive for nonzero g, and the first is at least (1-o(1))(1+tq)||g||_(qt)^2=(1-o(1)) A_0(Xg^2)>=(1-o(1))||g||_t^2.

Writing any physical polynomial f=a0+Xg, its raw rescaled energy is
    M(f^2)=a0^2+2a0 alpha A_actual(g)+alpha A_actual(Xg^2),
    alpha=K/z<=2t.
Equation (11), by polarization against 1, gives |A_actual(g)|<=C||g||_t at bounded Lambda. The Schur inequality using (13) shows M(f^2)>0 for every nonzero f uniformly over physical K>0, because alpha C^2=o(1). This proves strict unshifted positivity throughout all shifted-PSD points with L>L_* in (6): (12) bounds Lambda there. At L<=L_* use the already known full Stieltjes law. A contradiction sequence handles simultaneous uniformity for all k<=M sqrt(B), with the fixed-order theorem for bounded k.

Every strictly higher-shift block is PD up to z_k by exact positive horizontal descent from the first shifted block at p^(s-1) z, as in the fixed-order manuscript. The first shifted (k-1) block is PD even at z_k: otherwise a nonzero polynomial f of degree <=k-2 with A_actual(f^2)=0 lies in the order-k PSD kernel, so A_actual(X f^2)=0 by orthogonality against Xf of degree <=k-1. This contradicts strict positivity of the higher-shift block. All smaller blocks follow by restriction. The solid-minor criterion then gives exact arbitrary-gap TN_k, with TP_k in the interior, and a negative principal minor of size <=k above z_k. This argument does not require the kernel's top orthonormal coefficient to be bounded away from zero.

## 6. Finite-product root and crossover

The amplitude comparison (5) and (11)-(12) at the unique endpoint yield (1), with the stated exponential error. The logarithmic derivative is exactly

    partial_L log_q Psi_k(L)=-1+sum_(j=2..k) q^(L-j)/(1+q^(L-j))
                             =min(k,L)-2+O(1),

uniformly on J (the displayed bounded error includes rounding and the geometric sigmoid tails). It is positive in the large-L region, and Psi_k grows to infinity because k>=3. Its value at L=0 is O(rho^(-2)) uniformly. The large positive root lies at least 2 sqrt(B)-O(1), by comparison with the infinite product (whose log is L^2/2-5L/2-2B+O(1)); hence the derivative between it and L_k is bounded below by a constant times min(k,sqrt(B)). This proves the claimed root-location error.

For k<= (2-epsilon) sqrt(B), equation (1) forces L_k-k->infinity at least on scale sqrt(B): if L<=k+o(sqrt(B)), sum_(j=2..k)(L-j)_+<=k^2/2+o(B)<2B by a fixed fraction. Thus the product in (1) is q^((k-1)L_k-sum_(j=2..k)j)(1+o(1)). Solving gives
    (k-2)L_k=2B+sum_(j=2..k)j-log_q c(q)+o(1).
The explicit fixed-order c_k satisfies (k-2)log_q c_k=sum_(j=2..k)j-log_q c(q)+o(1) by convergence of the Pochhammer factors. This proves (2).

The infinite theorem gives Psi_infinity(L_*)=1+o(1). If |k-L_*| is bounded, the logarithm of the omitted product prod_(j=k+1..infinity)(1+q^(L_*-j)) is bounded. Equations (1) and the derivative estimate force L_k-L_*=O(1/L_*). On this interval the infinite log derivative is L_*+O(1), and the omitted product log has bounded derivative (its geometric tail). Subtract the infinite and finite log-amplitude equations and apply the mean value theorem to obtain (3). If k-L_*->+infinity the omitted product log is o(1), so the same reasoning gives o(1/L_*) separation.

For supplemental numerical diagnostics only, [growing-order replay](../sims/diagnose-growing-order-agent33.py) used 442-993 decimal digits in the baseline congruence, then double-precision eigenvalues of the transformed finite matrix, at q=2,B=100,k=10,20,23,30; q=3,B=100,k=22; q=1.5,B=225,k=25,33. In all seven cases L_pred ± .05/min(k,2 sqrt(B)) gave the predicted positive/negative signs; the second eigenvalue stayed near 1. At the product root the minimum ranged from about -6.9e-3 to -4.0e-9, improving with growing order/scale. These are exploratory checks, NOT exact positivity certificates or proof premises. No independent review, formal Lean proof, or original-problem count increment is claimed.
