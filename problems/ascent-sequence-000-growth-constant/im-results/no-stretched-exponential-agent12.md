# Near-singularity control excludes every nontrivial fixed-power stretched exponential

Agent12, 3 December 2026. **Analytic negative candidate for the qualitative stretched-exponential prediction in Conway–Conway–Elvey Price–Guttmann (2022), §5**, plus quantitative companion for all fixed multiplicities. Independent reviews and final priority pending. The exact power/logarithmic prefactor remains unresolved. No verified-count increment.

## 1. Statement and source scope

Use the notation c_(r,n), E_r(x), τ_r and ordered-capacity generator T from [All fixed multiplicity bounds](bounded-multiplicity-agent12.md), with r>=2 fixed. Write b_(r,n)=τ_r^n c_(r,n)/n!.

There is C_r>0 such that, for every n>=2,

    b_(r,n) <= exp(C_r (1+log n)^3).                       (1)

Moreover for every a>0 and every σ>0, the inequality

    b_(r,n) <= exp(−a n^σ)                                  (2)

cannot hold for all sufficiently large n. In fact (2) also fails eventually with n^σ replaced by (log n)^p for any p>3.

Consequently there do not exist C>0, μ_1>0 with μ_1≠1, σ>0 and g∈R for which

    c_(r,n) ~ C n! τ_r^(−n) μ_1^(n^σ) n^g.                 (3)

The r=2 source is EJC 29(4), P4.25 (2022), §5, pp.18–19, DOI 10.37236/11266. It predicts a stretched-exponential term of exponent in the approximate range 0.06–0.1 and does not estimate μ_1 or g. The theorem rules out a nontrivial fixed-positive-exponent term, not the possibility μ_1=1 (in which case σ is vacuous), and does not determine g or the true finer asymptotic. The source's exact μ=8/(3π²) is affirmed by the earlier proof. We do not claim a pointwise lower bound exp(−C log³ n); the lower argument below is a moment obstruction to eventual decay. It suffices to exclude (3).

## 2. A padded rank corrector valid up to blowup

Use internal time x>=0 and physical time

    t(x)=integral_0^x log(E_r(v))/(E_r(v)−1) dv,

so t(x)↑τ_r and dx/dt=φ(q) where q=log E_r(x), φ(q)=(e^q−1)/q, φ(0)=1. Put p_j=log E_j(x), w_j=E_(j−1)(x)/E_j(x), and w=(1+x)^(−1). Constants below may depend on fixed r but not on x or the state.

From the positive polynomials and their leading terms,

    c w <= w_j <= C w,
    |(log w_j)'_x| <= C w,     |q'_x| <= C w,
    0<=q<=C log(1+x).

For a state c=(c_0,...,c_(N−1)), h, let n_j count its capacities and

    W=sum_i w_(c_i), B(k)=sum_(i<k) w_(c_i),
    V=(1+q)w, S=W+V,
    g=exp(−q B(h)/S),
    G=exp(sum_j n_j p_j)g.

The positive padding V prevents discrete changes of one capacity from introducing unbounded exponential relative errors in very small states near blowup. We prove uniformly over the entire ordered domain

    |(TG)/G − W φ(q)| <= C (1+q)^2 w φ(q).                (4)

For a rank choice i, let A=1_(i>=h). Its histogram exponential changes by w_(c_i)e^(qA). The new state has W'=W+O(w), and B'(h')=B(i)+O(w), since the choice consumes one unit of one capacity (possibly deleting a rank) and an ascent appends one rank. Both S,S' are comparable to w(N+1+q), including N=1. Hence

    |B'(h')/S'−B(i)/S| <= C/(N+1+q).

Multiplication by q is bounded uniformly; the elementary exponential estimate on a bounded interval gives

    g(new)/exp(−q B(i)/S) = 1+O(q/(N+1+q)).

The same relative error controls the weighted left Riemann sum on each interval [B(i),B(i+1)]: the absolute change in the exponent on that interval is at most C q/(N+1+q). All weights are positive, and the factor e^q is constant on each of the intervals with i>=h; the split is exactly at B(h). Thus (TG)/G differs by relative O(q/(N+1+q)) from

    I = [ integral_0^B(h) e^(−q y/S)dy
          + e^q integral_B(h)^W e^(−q y/S)dy ]/g.

The relative statement follows by applying the termwise error bound to the exact positive quadrature terms and the positive integrals; the quadrature sum is within a bounded constant factor of I. For q>0,

    I = (S/q)[(e^q−1)+(1−exp(q V/S)) exp(q B(h)/S)].

In particular 0<=I<=S φ(q). (At q=0 I=W.) The absolute accumulated transition/quadrature error is therefore O(q w φ(q)).

It remains to compare I with W φ(q). If N<=K(1+q)^2 for a fixed sufficiently large K, then I and W φ(q) are both O((1+q)^2 w φ(q)). Otherwise q V/S is bounded, so

    S φ(q)−I
       = (S/q)(exp(q V/S)−1) exp(q B(h)/S)
       <= C V exp(q)
       <= C V(1+q) φ(q).

The last inequality follows from e^q>=1+q, giving q/(1−e^(−q))<=1+q. Adding |S−W|φ=Vφ gives the desired bound also in the second case. This proves (4).

The ODE p'_j(t)=w_j φ(q) implies ∂_t sum n_j p_j=W φ(q). In internal time, the logarithmic derivatives of W, V and S are O(w), and that of B is O(w) when B>0 (B=0 identically otherwise). Thus |∂_x(B/S)|<=Cw and |∂_x log g|<=C(1+q)w. Converting to physical time and using (4),

    |∂_t log G − (TG)/G| <= C (1+q)^2 w φ(q).            (5)

The integral of this residual over physical time from 0 to t(x) is at most

    C integral_0^x (1+log(1+v))^2/(1+v) dv
       <= C (1+log(1+x))^3.

Indeed dt/dx=1/φ(q), so that factor cancels. Multiplying G by exponentials of plus/minus the integrated bound gives a super- and a subsolution of ∂_t H=T H, both initially 1. The infinite-state comparison is exactly as in Section 3 of the bounded-multiplicity proof: on each compact interval t<=T_0<τ_r the parameters are finite, path counts are at most (N)_k, and the local subsolution remainder vanishes when the interval is sufficiently short; iterate and use nonnegative convolution. No uniformity of that remainder as T_0↑τ_r is required, because the explicit comparison factor from (5) is already uniform.

Since exp(−q)<=g<=1, absorbing this factor into the error gives for all x>=0 and all states y

    exp(−C L³) prod_j E_j(x)^(n_j(y))
      <= F(t(x),y)
      <= exp(C L³) prod_j E_j(x)^(n_j(y)),               (6)

where L=1+log(1+x) and F(t,y)=sum_(k>=0) (T^k 1)(y)t^k/k!.

## 3. Pointwise coefficient upper bound

Take the initial state y_0=((r−1,r),1). Its histogram has two entries, so (6) bounds F(t(x),y_0) by exp(O_r(L³)). For x large,

    τ_r−t(x)=O_r(log(x)/x^(r−1))

by the leading term of E_r. For m>=2 take x=m^(2/(r−1)), obtaining L=O_r(log m), t(x)<τ_r and m log(τ_r/t(x))=O_r(log m/m). By positivity,

    β_m := τ_r^m (T^m1)(y_0)/m!
           <= (τ_r/t(x))^m F(t(x),y_0)
           <= exp(O_r((1+log m)^3)).

The original normalized coefficient is b_(r,m+1)=τ_r β_m/(m+1); this proves (1).

## 4. A derivative-growth obstruction to stretched decay

For every m the increasing literal prefix (0,1,...,m) is allowed, and its state y_m has n_(r−1)=m+1, n_r=1. By nonnegative differentiation inside the convergence radius,

    F^(m)(t,y_0)=(T^m F(t,·))(y_0) >= F(t,y_m).

Take x=exp(ε sqrt(m)) with a fixed sufficiently small ε>0. Since E_(r−1)(x)>=x^(r−1)/(r−1)!, the lower bound (6) implies

    log F(t(x),y_m)
       >= (m+1)((r−1) ε sqrt(m)−log((r−1)!))
              − C(1+log(1+x))³
       >= c_r m^(3/2)

for all sufficiently large m: choose C ε² sufficiently smaller than r−1. By monotone limits of the nonnegative Taylor coefficients as t↑τ_r,

    F^(m)(τ_r−,y_0) >= exp(c_r m^(3/2)).                (7)

These derivative limits may be infinite; no finite boundary value is assumed.

Suppose (2) held eventually. The relation between b and β absorbs the extra factor m+1 into a smaller positive a, so β_k<=exp(−a' k^σ) eventually. For m sufficiently large the derivative at the boundary would be finite, and

    F^(m)(τ_r−,y_0)
       = τ_r^(−m) sum_(k>=m) (k)_m β_k
       <= τ_r^(−m) sum_(k>=m) k^m exp(−a' k^σ).

Here (k)_m denotes a falling factorial. The sum is exp(O_(a',σ)(m log(m+1))): split the exponential in half, maximize u^m exp(−a' u^σ/2) for real u>=0 (maximum at u=(2m/(a'σ))^(1/σ)), and sum the remaining fixed summable tail. This contradicts (7), since m log m=o(m^(3/2)). Thus (2) cannot hold eventually.

More generally if β_k<=exp(−a'(log k)^p) eventually, p>3, the same splitting gives upper log derivative O(m^(p/(p−1)))+O(m) by maximizing m v−a' v^p/2 over v=log k>=0. The remaining half is summable for p>1, and p/(p−1)<3/2. This also contradicts (7). No assertion that every individual coefficient is large is made.

Finally, in (3), μ_1>1 contradicts the pointwise upper bound (1) because n^σ dominates log³ n. If 0<μ_1<1, (3) implies (2) with smaller a despite the polynomial factor, contradicting (7). Therefore the only admissible value in a representation of form (3) is μ_1=1. This eliminates every nontrivial fixed-power stretched factor claimed in the source.

## 5. Diagnostics and next obligation

The [padded diagnostic](../sims/verify_padded_residual_agent12.py) tested 4,410 arbitrary ordered states for r=2,...,8, N=1,...,300 and internal times 0 through 10^16. The maximum absolute residual divided by (1+q)^2 w φ(q) was 0.792122. All finite sanity assertions passed. The analytic bound is independent of this diagnostic.

The official published PDF text was retrieved 2026-12-03, exact pp.18–19, including the displayed finer asymptotic; the screenshot endpoint returned an internal error. The authors did not estimate μ_1 or g. Earlier explicit-constant novelty search and the present generalized search remain scoped, not final. The main open obligation is sharper near-boundary control and a pointwise lower coefficient estimate or actual singular expansion; (7) alone does not determine such an expansion.
