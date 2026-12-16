# Global finiteness of normalized irreducible counterexamples to Bell–Skandera Q5.1

Agent 7, 2026-12-12. **Author-level partial theorem, independent review and external priority pending.** There is an absolute integer D such that every normalized irreducible positive-root monic integer polynomial of degree d>=D satisfies all colored Kruskal–Katona (FFK) inequalities. Consequently only finitely many normalized irreducible polynomials in all degrees can violate the balanced assertion. This combines the new sparse-rank argument below with the earlier proportional-rank theorem in [A7](colored-rank-localization-agent7.md), including the top-rank boundary handled by [A26](high-colored-codimension-agent26.md). The degree bound is existential: the proof uses uniform, in principle effective estimates, but no numerical cutoff D has been extracted. It does NOT prove Q5.1 for all degrees, and the number of distinct solved original questions is unchanged.

This is considerably stronger than the previous fixed-degree finite reduction and rank localization. The two new ideas are a relative point-mass comparison **at the adjacent-mode tie**, removing the additive O(1/i) approximation loss, and a trace-tangent curvature argument valid uniformly for i=O(sqrt(d)) and i/q bounded. The finite-degree companion now reaches degree 20; see [the separate exact certificate](colored-degree20-agent7.md).

## 1. Notation and inherited lemmas

Let P(X)=product(X-alpha_j) be monic irreducible integral, all alpha_j>0, min alpha_j<1, d>=2. Write a_j=e_j(alpha), B_j=binom(d,j), A_j=a_j/B_j, S=a_1, k=d-i, and suppose a=a_i, b=a_(i+1)>K_i^d(a). K is the FFK upper operator. By [A48](balanced-degree-seven-agent48.md), upward integer root shifts and joins reduce the general conjecture to such normalized irreducibles. By A48 and A26 ranks 1 and d-1 are known. Let n=dq+s0 be the leading vertex digit, so T_d(n,i)<=a<T_d(n+1,i), q>=1; T_r(m,j) is the clique count of a balanced complete r-partite graph on m vertices. The strict Turan cap of [A48](integer-root-majorization-agent48.md) gives n<S.

For the interpolated box v=(q+lambda,c), where c consists of the other d-1 balanced capacities q or q+1, choose lambda in [0,1) by e_i(v)=a, put h=b/a and h_v=e_(i+1)(v)/a. We use A7, [rank localization](colored-rank-localization-agent7.md), §§1–5, including:
- Forward lexicographic interpolation: h>=h_v(1-epsilon), with epsilon <= [24/min(i,k)+2/((i-1)k)] min(1/q,(i+1)/(kq)); kq/(i+1)<=h_v<=k(q+1)/(i+1), h<=k(q+1)/(i+1).
- For a sequence of putative violations with i=o(d), q=O(sqrt(d)+d/i) (from the small-root gap and box ratio); this also covers q=1.
- No sequence of violations with d tending to infinity and i/d bounded below by a positive constant. The proof in A7 §5 uses A26's high-codimension exclusion to cover the limit i/d=1.
- For weighted subset distributions of adjacent ranks t-1,t, the inclusion-probability differences Delta_j are nonnegative, sum to one, and Delta_j<=max(w_j/w_l,w_l/w_j) Delta_l. Prescribed-set inclusion probabilities are at most the products of individual probabilities, by successive conditioning; the proof uses the elementary symmetric Newton inequalities and the adjacent-rank inclusion coupling.
- At a tie e_t(w)=e_(t-1)(w), writing p_j=w_j/(1+w_j), inclusion probabilities are p_j^(t)=p_j(1+Delta_j), p_j^(t-1)=p_j-(1-p_j)Delta_j, hence sum p_j=t-sum p_j Delta_j.
- The Catalan-overlap identity of A7 §6: on a positive weight list, if X,Y are independent weighted t-subsets, then (e_t^2-e_(t-1)e_(t+1))/e_t^2=E[1/(t-|X intersection Y|+1)].

For sparse ranks i=o(d), i tending to infinity, put p=i/d and L=i^2/(d q^2). Thus L/i=p/q^2=o(1). Uniform absolute constants in the following asymptotic proof do not depend on q, coefficients, or the choice of violating sequence.

## 2. A relative Poisson-binomial comparison at the tie

Use selected-color odds w_j=alpha_j/h and box odds v_j/h_v. Both have adjacent tie at ranks i,i+1. Define s_j=alpha_j/(alpha_j+h), s_v,j=v_j/(v_j+h_v), C_alpha=sum s_j Delta_j, C_v=sum s_v,j Delta_v,j. Their means n_alpha=i+1-C_alpha and n_v(h_v)=i+1-C_v lie in [i,i+1]. Let p_*=(i+1)/(d+1), the binomial tie parameter. For either vector of probabilities s with tie correction C and average bar_s, the exact identity

    C-p_* = d/(d+1) (C-bar_s)                            (1)

follows from d bar_s=i+1-C.

For the box at h_v, all probabilities are comparable to p, and their range is O(p/q); the odds ratio is at most 2, so Delta_v,j<=2/d. The adjacent difference ratio gives for any two probabilities

    |Delta_v,j-Delta_v,l| <= O(1/(d p)) |s_v,j-s_v,l|.

Indeed use the upper bound on the larger Delta times 1 minus the smaller/larger odds ratio; the odds are comparable to p and differ by O(|s_v,j-s_v,l|). By the pairwise covariance identity and sum Delta=1,

    |C_v-bar_s_v| <= O(1/(d p)) sum (s_v,j-bar_s_v)^2
                  = O(L/i).
    |C_v-p_*| = O(L/i).                                 (2)

We need a **relative** point-mass bound without a generic O(1/i) error. Let Z be a sum of independent Bernoulli variables with the box probabilities s_v,j, and V_v=sum(s_v,j-bar_s_v)^2=O(L). Interpolate these probabilities linearly from their mean bar_s_v: p_j(t)=bar_s_v+t delta_j, delta_j=s_v,j-bar_s_v, 0<=t<=1. For z=exp(i theta), the characteristic polynomial Phi_t(z)=product(1+p_j(t)(z-1)) has derivative

    d Phi_t/dt = -t Phi_t(z) (z-1)^2
                 sum delta_j^2/[(1+p_j(t)(z-1))(1+bar_s_v(z-1))].

This follows by subtracting the common reciprocal denominator, using sum delta_j=0. For sufficiently large d all p_j(t)<=1/4, so denominators have absolute value at least 1/2, and

    |Phi_t(exp(i theta))| <= exp(-2 sum p_j(t)(1-p_j(t)) sin^2(theta/2))
                         <= exp(-c i sin^2(theta/2)).

Integrate the derivative and use Fourier inversion. Since integral_{-pi}^pi sin^2(theta/2) exp(-c i sin^2(theta/2)) dtheta=O(i^(-3/2)) by sin(theta/2) comparable to |theta| on this interval, we have

    |Pr(Z=i)-Pr(Bin(d,bar_s_v)=i)| <= O(V_v i^(-3/2)).

The binomial mass at i is bounded below by c/sqrt(i) by Stirling, because d bar_s_v in [i,i+1] and i=o(d). Thus the logarithmic **upper** ratio to that binomial is O(V_v/i). For the comparison to p_*, (2) gives |bar_s_v-p_*|=O(L/(id)); throughout the intervening parameter interval the logarithmic derivative of the mass at i is (i-dx)/(x(1-x))=O(1/p), since dx lies in [i,i+1]. Therefore

    log[Pr_v^(h_v)(Z=i)/Pr(Bin(d,p_*)=i)] <= O(L/i).      (3)

The notation Pr_v^(u) uses the probabilities v_j/(v_j+u); n_v(u) is their sum.

We also need to compare at the actual h, which need not equal h_v. Write Gamma_alpha=product(alpha_j+h), Gamma_v=product(v_j+h). The exact tangent Newton inequality (A7 §3) implies

    Gamma_alpha/Gamma_v <= Pr_v^(h)(Z=i)/Pr(Bin(d,p_*)=i).
                                                               (4)

For completeness, e_i(alpha/h)=e_(i+1)(alpha/h), and the ratio of normalized elementary coefficients at that tie is (i+1)/(d-i). Newton log concavity bounds all other normalized coefficients by the geometric extension of this ratio, giving Pr_alpha^(h)(Z=i)>=Pr(Bin(d,p_*)=i). Both probability numerators equal a h^(d-i), proving (4).

Take any fixed gamma in (0,1]. For x=log(u/h_v), the derivative of n_v(u) is -sum p_j(u)(1-p_j(u)), and that of log Pr_v^(u)(Z=i) is n_v(u)-i. For u between h_v and h (when h>=h_v), u/h_v<=2, all probabilities are comparable to p and <=1/4, so the first derivative is at most -c i; the second is <=1. Therefore their combined function n_v(u)+gamma log Pr_v^(u)(Z=i) is decreasing there for large i. If h<h_v, the interpolation bound gives epsilon=O(1/(d q)); the log-scale interval has length O(epsilon) and the combined derivative is O(i). In both directions,

    n_v(h)-n_v(h_v)
      + gamma log[Pr_v^(h)(Z=i)/Pr_v^(h_v)(Z=i)]
         <= O(i epsilon) = O(p/q).                      (5)

This is the essential cancellation: the possible increase in point mass under a tilt is offset by its decrease in mean.

## 3. Arithmetic dispersion, self-consistent tie correction, and q>=c i

Take Q=q+h, ell=log((Q+1)/Q), C=1/[Q(Q+1)ell], gamma=hC, and D_Q(x)=1/x-1/Q+C log(x/Q). The [A26 pointwise integer-resultant log chord](high-colored-codimension-agent26.md), §2 (10)–(11), gives

    sum D_Q(alpha_j+h) > d/[30(Q+1)^3].

This uses the nonzero integer evaluations P(q),P(q+1). On the box interval [Q,Q+1], D_Q<=0. Let m_alpha(h)=d-n_alpha and m_v(h)=d-n_v(h) be missing-color means, and put

    Psi=m_alpha(h)-m_v(h)+gamma log(Gamma_alpha/Gamma_v).

The exact identity is Psi=h sum [D_Q(alpha_j+h)-D_Q(v_j+h)]. Since h comparable to dq/i for sparse ranks, gamma tends to one and

    Psi >= h d/[30(Q+1)^3] >= c L.                       (6)

Combining (1)–(5) and n_alpha=i+1-C_alpha gives the upper estimate

    Psi <= C_alpha-p_* + O(L/i + p/q).                   (7)

This holds uniformly without assuming that h/h_v tends to one.

Write missing probabilities u_j=1-s_j, u0=h/(q+h), u1=h/(q+1+h). Then hD_Q=g(u)=u-u0-gamma log(u/u0), with gamma=(u0-u1)/log(u0/u1) between u1 and u0. Both endpoints tend to one, their difference is O(p/q), and g vanishes at both. Its minimum g(gamma)>=-O((p/q)^2), by Taylor on the endpoint interval; g''(u)=gamma/u^2>=1/2 for all 0<u<=1 for large d. Thus, with V=sum(s_j-bar_s)^2,

    c V - O(L) <= sum g(u_j) <= Psi.                     (8)

The upper follows because sum g(box probabilities)<=0 and their difference is Psi. Since C_alpha<=1, (7),(8) first imply V=O(1+L). Also sum s_j^2=V+d bar_s^2=O(1+L+i^2/d)=o(i).

Now fix ANY deleted coordinate j and consider the weighted rank-i subset law on the remaining weights alpha_l/h. It is the full rank-(i+1) law conditioned on including j, with j removed. Its individual inclusion probabilities P_l are at most the full rank-(i+1) inclusion probabilities by negative inclusion dependence, hence P_l<=s_l(1+Delta_l)<=2s_l. Consequently sum P_l^2=o(i), uniformly in j. If X,Y are independent draws of this rank-i law, their overlap has for m=ceil(i/2)

    Pr(|X intersection Y|>=m) <= sum_{|T|=m} Pr(T subset X)^2
      <= (sum P_l^2)^m/m! <= (e sum P_l^2/m)^m <= 2^(-i)

eventually, using negative inclusion dependence and factorial bound. This avoids any assumption that nearly all odds are comparable. The Catalan identity therefore gives (e_i^2-e_(i-1)e_(i+1))/e_i^2<=2/i+2^(-i)<=3/i on every deleted list.

At the full tie e_i(w)=e_(i+1)(w)=E, the exact difference formula gives

    Delta_j <= (3/i) w_j e_i(-j)^2/E^2
             <= (3/i) min(w_j,1/w_j),                    (9)

because e_i(-j)<=E and w_j e_i(-j)<=E. For s_j>=s_l the adjacent difference ratio implies

    Delta_j-Delta_l <= Delta_j(1-w_l/w_j)
      = Delta_j(s_j-s_l)/(s_j(1-s_l)) <= (12/i)(s_j-s_l).

The last step uses (9), splitting s_j<=1/2 (use w_j) and s_j>=1/2 (use 1/w_j and 1-s_l>=1-s_j). Hence covariance and (1) give

    C_alpha-p_* <= C_alpha-bar_s when the latter is nonnegative,
    C_alpha-p_* <= 12 V/i in all cases.                  (10)

Equations (7),(8),(10) imply cV <= O(L+p/q)+O(V/i), so absorb the last term as i tends to infinity. We obtain V=O(L+p/q), then Psi<=O(L/i+p/q). Compare to (6), absorb O(L/i), and deduce L<=O(p/q), equivalently

    q >= c i                                             (11)

for every violating sparse sequence with i tending to infinity. Together with q=O(sqrt(d)+d/i), this forces i=O(sqrt(d)): multiply by i to get i^2<=C(i sqrt(d)+d), and solve the quadratic bound. For fixed i, i/q is automatically bounded. Thus all possible unbounded-degree violating sequences, after taking subsequences and using the proportional-rank exclusion, satisfy

    i=O(sqrt(d)),   i/q=O(1).                             (12)

## 4. General trace-tangent curvature theorem

We show that no sequence of violations satisfying (12) can have unbounded degree, even when i is fixed. The following proof uses A78's sharp [fixed-trace derivative envelope and variance envelope](colored-rank-three-agent78.md), §2. Their hypotheses are just positive real roots, so apply here. In this section all O constants are uniform along any sequence (12), and may depend on the constants in (12).

Use a virtual integer trace s=n+1 if S=n+1, and s=n+2 otherwise (S>=n+2). Put mu=s/d>=1, P0=B_i mu^i, nu=i/(d mu), ell=k mu/(i-1), T_j=T_d(s,j), D=T_i-a>0 and C0=P0-T_i>=0. We have mu comparable to q, nu=O(1/d), and i=O(sqrt(d)). For the one or two consecutive vertex additions from n to s, the increment in rank i is

    M=T_(d-1)(m,i-1),

where m is the sum of the unchanged other d-1 color capacities, and m/(d-1) lies between mu-2/(d-1) and mu. Every such M satisfies

    M=(1+O(1/d)) P0 nu.                                  (13)

To prove this and control the centered-coefficient remainders, consider any balanced vector of length r and mean u, and its centered coordinates z_j of absolute value <=1 and sum zero. The formal generating expansion and coefficientwise majorant are

    prod(1+z_j t)=exp(sum_(l>=2) (-1)^(l-1) p_l(z)t^l/l),
    |e_j(z)| <= [t^j] exp(r sum_(l>=2)t^l/l).

In particular, for positive t=O(1/d), r=d or d-1,

    sum_(j>=3) |e_j(z)| t^j = O(d t^3+d^2 t^4).         (14)

Indeed subtract the constant and quadratic terms from the majorant, expanding exp at argument d(t^2/2+O(t^3)); d t^2=O(1/d). For the rank-j coefficient of the balanced vector the exact formula is

    T_r(ru,j)=sum_(l=0)^j binom(r-l,j-l) u^(j-l)e_l(z).

Its normalized centered coefficient multiplier is (j)_l/(r)_l u^(-l)<=(j/(ru))^l, where (j)_l is the falling factorial. For j=i-1, r=d-1, u=m/r, the quadratic term and (14) are O(1/d) of the leading term since j/(ru)=O(1/d). Also u^j/mu^j=1+O(i/(d mu))=1+O(1/d) and binom(d-1,i-1)mu^(i-1)=P0 nu. This proves (13).

Thus D/P0=O(nu). For the balanced s-vector with centered variance V0<=d/4, its deficit is

    C0/P0 = i(i-1)V0/[2d(d-1)mu^2]
              + O(d nu^3+d^2 nu^4)=O(d nu^2).            (15)

The tangent residual in the NEXT coefficient has a stronger bound:

    |T_(i+1)-B_(i+1)mu^(i+1)+ell C0|
          <= O(ell P0 (d nu^3+d^2 nu^4)/i).              (16)

The centered quadratic term cancels exactly, because binom(d-2,i-1)/binom(d-2,i-2)=k/(i-1). For j from 3 to i the difference, divided by ell P0, has absolute coefficient bounded by ((j-2)/(i+1-j)) nu^j |e_j(z)|. Here (j-2)/(i+1-j)<=j^2/i, since j(i+1-j)>=i, and j^2<=2^(j+1). The extra j=i+1 term is bounded by (1/i)(4nu)^(i+1)|e_(i+1)(z)| using B_(i+1)mu^(i+1)<=ell P0, (i+1)/(d mu)<=2nu, and i<=2^(i+1). Apply (14) at 4nu to get (16).

### 4.1 Lower bound on the actual coefficient deficit

First suppose s=S. The arithmetic variance V_alpha=sum(alpha_j-mu)^2 is at least 3d/4: for nearest integer m to mu, product (alpha_j-m)^2 is a nonzero integer square, so the sum of these squares is >=d by AM-GM, and subtract d(mu-m)^2<=d/4. The variance envelope (A78 §2.2) gives, with z=sqrt(V_alpha/[d(d-1)])/mu,

    a/P0 <= (1-z)^(i-1)(1+(i-1)z).

The right side decreases on [0,1], so may substitute z0=sqrt(3/[4(d-1)])/mu. Since i z0=O(1/sqrt(d)), the exact deficit identity

    1-(1-z)^(i-1)(1+(i-1)z)
         = i(i-1) integral_0^z t(1-t)^(i-2) dt           (17)

gives (1-o(1))i(i-1)z0^2/2. Comparing (15), V0<=d/4, and d nu^3+d^2 nu^4=o(d nu^2), yields D/P0>=c d nu^2. In particular C0=O(D).

Also V_alpha>=d(mu-1)^2/(d-1) by min alpha<1 and Cauchy applied to the other d-1 centered coordinates. If mu>=2 the variance cap can use z=1/[2(d-1)], so (17) gives (P0-a)/P0>=c i^2/d^2, since i=O(sqrt(d)). Since P0-a=D+C0=O(D), this gives a second lower bound. If mu<2, the first lower bound already dominates the second. Hence in the actual trace case, putting delta=D/P0,

    delta >= c max(d nu^2,i^2/d^2), C0=O(D).             (18)

For the virtual trace s=n+2 we instead have D>=M1 (the second full vertex increment), so

    delta>=c nu, C0=O(D),                               (19)

because C0/P0=O(d nu^2)=O(nu) by (12). Both cases have delta=O(nu)=O(1/d).

### 4.2 Upper envelope and tangent loss

A78's derivative envelope for b at fixed trace mean mu is

    U_mu(a)=B_(i+1) [(i+1)mu-i u]u^i,
    a=B_i[i mu-(i-1)u]u^(i-1), 0<u<=mu.

It decreases as mu increases at fixed a, so b<=U_mu(a) also for the virtual trace. In a the derivative is k u/(i-1) and is increasing. Writing z=1-u/mu, equation (17) gives (P0-a)/P0. Since this is O(delta)=O(1/d), first z<1/i (the integral at 1/i is bounded below by an absolute positive constant), then (1-z)^(i-2) is bounded below by an absolute constant; hence z<=O(sqrt(delta)/i). The exact tangent expansion at P0 is

    U_mu(a)=B_(i+1)mu^(i+1)-ell(P0-a)+E,
    0<=E<=ell(P0-a)z<=O(ell P0 delta^(3/2)/i).

Combine with (16):

    T_(i+1)-U_mu(a) >= ell D - E - E0,
    E0=O(ell P0(d nu^3+d^2 nu^4)/i).                     (20)

### 4.3 Lower shadow bound with strictly quadratic curvature

Let r=d-1, j=i-1, and M=T_r(m,j) be either increment in (13). For integers 0<=t<=M, set G(t)=binom(r,j+1)(t/binom(r,j))^((j+1)/j), with G(0)=0. Its derivative at M is k/(i-1)*(M/binom(r,j))^(1/j), between ell/2 and ell by (13) and Maclaurin, while G''(x)=G'(x)/(jx) is nonincreasing for x>0. Consequently

    G(M)-G(t) <= ell(M-t) - ell(M-t)^2/(4 j M).         (21)

Maclaurin also gives T_r(m,j+1)<=G(M). We bound the discretization loss G(t)-K_j^r(t) by its leading Turan digit, without any finer interpolation. For t>0 take v maximal with T_r(v,j)<=t. Then v<=m and K_j^r(t)>=T_r(v,j+1), by the balanced box plus disjoint extra j-faces. If t<M, the increment to v+1 has at most binom(r-1,j-1)mu^(j-1) faces; if t=M the residual is zero. Thus G(t)-G(T_r(v,j))<=ell binom(r-1,j-1)mu^(j-1).

For v/r>=1, write q'=floor(v/r). Apply the balanced box ratio estimate of A7 §2 (6) in dimension r, rank j, to the balanced v-vector. It gives

    G(T_r(v,j))-T_r(v,j+1) <= T_r(v,j)/q'
        <= 2 binom(r,j)mu^(j-1).

Indeed q'>=1, normalized ratio gap is <=(1+1/q')^2 j/[4(r-1)q'], and multiply by T_r(v,j)(r-j)/(j+1). If v<r, T_r(v,j)=binom(v,j), the normalized adjacent ratio is (v-j)/(r-j), while normalized jth root is <=v/r. Their difference <=j/(r-j), giving the same estimate (even <=T_r(v,j)). Thus uniformly, including t=0,

    G(t)-K_j^r(t) <= O(ell P0 nu^2),                    (22)

because binom(r,j)mu^j=P0 nu, j/(r mu)=O(nu), and ell nu is bounded below by a positive constant. This is a coarse leading-digit estimate, sufficient in the present scale.

Use the FFK recursion K_i^d(a)=T_d(n,i+1)+K_(i-1)^(d-1)(a-T_d(n,i)). For s=n+1, combine (21),(22) with t=a-T_d(n,i), M-t=D. For s=n+2 also apply (21) to the second increment at t=0, using (M0-t)^2+M1^2>=D^2/2. In either case (13) gives

    T_(i+1)-K_i^d(a) <= ell D - H + E1,
    H=c ell D^2/(i P0 nu), E1=O(ell P0 nu^2), c>0.       (23)

All formulas hold at j=1 too (G is quadratic); endpoint inequalities follow by continuity.

### 4.4 Comparison of errors

From (20),(23), it suffices to show E+E0+E1=o(H). In actual trace case (18) gives

    E/H <= O(nu/sqrt(delta))=O(1/sqrt(d)),
    E0/H <= O(nu(d nu^3+d^2 nu^4)/delta^2)
          =O(1/d+nu),
    E1/H <= O(i nu^3/delta^2).

For mu<=sqrt(d), use delta>=c d nu^2 to bound the last by O(mu/d)=O(1/sqrt(d)); for mu>=sqrt(d), use delta>=c i^2/d^2 to bound it by O(d/mu^3)=O(1/sqrt(d)). For the virtual trace case use (19): the three ratios are O(sqrt(nu)), O(d nu^2+d^2 nu^3), and O(i nu), respectively. They tend to zero by (12). Therefore for all sufficiently large d along the sequence, (20) is strictly greater than (23), implying K_i^d(a)>U_mu(a)>=b, contradiction.

## 5. Conclusion

Suppose normalized irreducible violations exist in unbounded degree. Pass to a sequence with d tending to infinity. The proportional-rank theorem (A7 §5) forces i/d to tend to zero, after taking a subsequence. If i is bounded, (12) holds directly. Otherwise pass to i tending to infinity; §§2–3 force q>=c i and, with the previous small-root upper scale bound, (12). The trace curvature theorem excludes the resulting sequence. Thus there is a uniform finite maximum possible violating degree. For each fixed d, A48's finite translation reduction bounds every violating a_i and hence maximum root and coefficients; therefore the entire set of normalized irreducible counterexamples is finite. The A48 reduction via integer shifts and joins means Q5.1 reduces to these finitely many normalized irreducibles. No numerical value of the degree cutoff has been certified, and the finite set has not been exhaustively checked. The remaining obligation is to make the bounds quantitatively effective and close all intermediate degrees, or find a stronger exact analytic inequality. All references to the inherited proportional-rank, high-codimension and variance theorems retain their existing author-level review status.
