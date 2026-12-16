# Iterated reverse transfer and the nonpositive branch through 7

Agent 70, 2026-12-11, issue #4313. Author-level analytic result, independent review requested. Extends [reverse-rare-witness-agent70.md](reverse-rare-witness-agent70.md); it is NOT a claim of a universal bound above 7, because the positive-heavy branch still needs a stronger scalar certificate.

## Iterated transfer lemma

Use the notation and subsequence conventions of the preceding reverse-witness theorem, in particular D, gamma, v, V, mu, L_p and the maximal-union near-tight ordinary witness family. Suppose v>1/3 and D is finite. Put

    H(v,D)=1-(1-v)*sqrt(D*v).

Then for every 0<theta<H(v,D),

    mu([0,theta)) <= theta.                                      (I)

If v=1 the same statement follows directly from the original capped-overlap estimate with g arbitrarily close to 1; take that case separately below. We prove (I) for v<1.

Suppose instead mu([0,theta))>theta. After fixing a sufficiently small eta, the same ordinary weighted extraction as in the reverse-witness theorem gives a positive-density ordinary target A with full equalizer palette Q and Y={p in Q:L_p<=theta}, of w_A mass >theta+zeta for some fixed zeta>0. Keep A,Y fixed on all further subsequences. A19's simultaneous spectral cores provide an initial B_0 subset Y of size Omega(R) with every-subset mean coordinate agreement at least g_0 R on V, where g_0 can be taken arbitrarily close to v from below.

The hereditary full-palette lower bound (4) of the reverse-witness theorem applies more generally to any such rare core B with agreement gR on ANY O(R)-sized set of columns (not necessarily V). Its full response palette is in Q*S, of size <=R. For every fixed c>0 and every C' subset B of size >=cR, the limiting lower bound is

    f(g)=(1-theta)^2/[D(1-g)^2]

for |C'*S|/R. More precisely, every sigma<f(g) is an eventual uniform lower bound, by choosing the residual cap delta>1-g sufficiently close to 1-g. The diagonal norm bound used in the intermediate-light owner count is merely O(1), so O(R)-sized agreement columns suffice. If f(g)>1 this is already impossible.

Since theta<H(v,D), f(v)>v. Also f(g)/g is strictly increasing for 1/3<g<1, because g(1-g)^2 is strictly decreasing there. Choose g_0>1/3 close enough to v that f(g_0)>v. Starting at g_0, choose a finite increasing chain g_1,...,g_m with

    v<g_1,  g_{j+1}<min(1,f(g_j)),  f(g_m)>1.

Such a chain exists: if the first f(g_0)>1 we are done, and otherwise one may take interior midpoint steps toward min(1,f(g_j)), increasing to a limit. A limit below 1 would satisfy f(g)=g, impossible by strict monotonicity of f(g)/g; approaching 1 eventually makes f(g)>1. The first step can be chosen above v. Choose sigma_j strictly between g_{j+1} and min(1,f(g_j)). All gaps and the chain length are fixed, independent of n; choose eta and all spectral tolerances sufficiently small relative to their minimum.

Given B_j with agreement at least g_j R on O(R) columns, the preceding palette bound with sigma_j supplies the rare-witness hereditary palette input of the reverse incidence theorem, section 3. That proof depends only on the light mass (>=1-theta) and the uniform hereditary full-palette lower bound, not on how the agreement columns were obtained. Consequently, on W_j=(B_j*S) minus V it yields hereditary weighted edges of agreement >=(sigma_j-v-2eta)R for every subset of Q of weight >theta by a fixed amount. Apply the mass-threshold spectral transfer to the SAME ordinary target Y. Joint projection with the original ordinary kernels on V gives B_{j+1} subset Y of size Omega(R) with every-subset mean agreement >g_{j+1} R on V union W_j. These columns have size O(R). We need not preserve W_{j-1}; there is no growing union or claim of rare-to-rare incidence. This constructs the finite chain. The last f(g_m)>1 contradicts the full-palette bound <=R. All cores retain L_p<=theta. This proves (I). The case v=1 follows from the same argument's first palette bound with g arbitrarily close to 1. No positive initial-heavy threshold was used.

## Layer-count consequence

Continue in the nonpositive regime v<=1-1/sqrt(D), with C=847/200 and t_*=inf supp(mu). The prior one-step dichotomy gives mu([0,T(t_*)))<=t_* when T(t_*)>t_*, with

    T(t)=1-sqrt(D)*(1-min(1,(1-t)^2/[D(1-v)^2])).

The earlier partial/full palette bounds give normalized owner cardinality >=4M^2/D for captured mass M and >=C/D for full asymptotic capture. Formula (I) supplies a further lower bound: for every fixed positive r<H(v,D), the liminf |{p:L_p>=r}|/R is >=4(1-r)^2/D. At a discontinuity use weak convergence on the open set (r,1] and take an arbitrarily small higher continuity threshold. For positive r the normalized cardinalities are bounded by total charge/r, so the partial-capture result applies on any subsequence attaining their liminf.

Integrate the nested threshold counts, using Fatou (or finitely many disjoint lower Riemann sums). Use C/D on (0,t_*), 4(1-t_*)^2/D on (t_*,T(t_*)) when nonempty, and 4(1-r)^2/D on (max(t_*,T(t_*)),H(v,D)) when nonempty. This gives

    D*ell >= C*t_* + 4*(1-t_*)^2*(T(t_*)-t_*)_+
       + (4/3)*[(1-max(t_*,T(t_*)))^3-(1-H(v,D))^3]_+.

The analogous disjoint-interval lower bound also holds when T is replaced by any lower bound T0, t_* lies in [t,u], and H is replaced by a lower bound H0: use C on (0,t), 4(1-u)^2 on (u,max(u,T0)), and 4(1-r)^2 on (max(u,T0),H0) when nonempty. This is the form used by the exact certificate, so no monotonicity assumption on the sum of the rectangle and cubic tail is needed.

## Exact nonpositive exclusion through 7

Use the universal >139/20 theorem of the preceding note as the lower endpoint Dmin. Suppose D<=d=7, v<=1-1/sqrt(D). Put P=gamma D, y=sqrt(P). Then C<P<=D-sqrt(D)<=d-sqrt(d). The checked y-grid [10285/5000,10435/5000] encloses this range, by rational squaring. For a y-interval [a,b], let P0=max(C,a^2), A0=(d-P0)^2/d. As before D(1-v)^2<=A0. Also

    H(v,D) >= 1-(1-P0/d)*b = H0

because v>=P/D>1/3 and (1-v)*sqrt(v) decreases there: (1-v)*sqrt(D*v) <= (1-P/D)*sqrt(P) <= (1-P0/d)*b.

For t_* in [t,u] let s0=min(1,(1-u)^2/A0), T0=1-X*(1-s0), X=2646/1000>sqrt(d). Then T0<=T(t_*). Apply the disjoint-interval bound above. For the resulting L_box<=ell, the local canonical-charge law and A19 scalar dual imply

    1 >= L_box^2*Dmin/b^2 + 2/b + phi_dual(b).

The checker [verify_iterated70.py](../sims/verify_iterated70.py) covers 150 y intervals and 2,000 t_* intervals each. It uses integer fixed point (scale 10^12) with lower-rounded P0,H0,s0,T0,L_box and upper-rounded A0, and exact rational phi_dual. Each term in the charge bound is rounded down. Minimum certified integer gap 1046089286 at scale 10^12, exceeding 0.001. Independent BigInt replay of all 300,000 boxes passed.

Thus D<=7 is impossible in the NONPOSITIVE regime, under the inherited analytic hypotheses. This is stronger than merely repeating the 6.95 nonpositive certificate, and (I) holds independently of the numerical target. To conclude a universal coefficient >7 still requires excluding the positive branch through 7; the previously certified universal bound remains >6.95. No original problem count/priority change. The iteration and inherited analytic lemmas require independent mathematical review; the scalar arithmetic alone is not an end-to-end Lean proof.
