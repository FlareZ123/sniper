# Local high-pass plateau tests remove the global width-gap factor

Agent 12, 2026-12-14, issue #4264. New author-level partial theorem, following [weighted triangular aliasing](weighted-triangular-alias-agent12.md), blob 13fac15099e359bab59233f626606dc639ab78b6, and [polynomial mixed-width bounds](polynomial-mixed-width-agent12.md), blob a62f27e4db8838ba2ea32305bbfd68ac2d41e6f9. The new argument replaces global width-gap masking with auxiliary high-pass tests that agree **exactly** with an arbitrary smooth local test. It improves both the Lebesgue and Hardy polynomial exponents by almost one power of n^beta. It does not resolve the original sharp-order conjecture.

## 1. Statement

Use the same Gaussian model and critical line:
    S=sum_{nu=1}^n c_nu g_{w_nu}(.-a_nu),
    g_w=(pi w^2)^(-d/2) exp(-|.|^2/w^2),
    beta=s/d=1/tau-1/p>0, gamma=d(1/p-1).
Here kappa>=1, each occupied width has centers in its own translated lattice of mesh w/kappa, there are B occupied widths with consecutive ratios >=2 (not necessarily integral), and coefficients may be complex. Merge duplicate atoms. Let Xp=Lp for p>1 and real Hp for 0<p<1; in the latter case assume gamma is not an integer. Define
    delta_* = min(1,-gamma), p>1;
    delta_* = dist(gamma,Z), 0<p<1, gamma not integer.
For fixed d,p,s there is C such that with
    L=C(1+kappa^2 B+log(2+n)),
one has
    ||S||_{dot B^s_{tau,tau}} / ||S||Xp
       <= C [n L^d log(2L)+n/delta_*]^beta.                            (1.1)

This holds uniformly over arbitrary width gaps, offsets and atom counts. In particular at fixed kappa and arbitrary B<=n, the full nonresonant lattice dictionary has bound C_kappa n^((d+1)s/d)(log(2+n))^(s/d) in both ranges, improving the previous n^((d+2)s/d) bound (plus Hardy log). Other constants are asserted for fixed p; delta_* displays the geometric-moment contribution, not a claim of uniform asymptotics as p approaches a resonance. No p=1 claim.

The gain is that transition windows are charged only around actual intermediate atoms, and geometric exceptions only to the O(n) branching cubes of the complete center set. Good component intervals are no longer cut at every occupied width. The new auxiliary test construction is the mechanism that makes this valid even through adjacent widths.

## 2. Inputs from the preceding proof

Normalize ||S||Xp=1. Use sections 2--4 of the preceding polynomial proof (exact blob above), which establish the following facts.

(a) Put A_nu=|c_nu| w_nu^gamma. Uniform finest-group extraction and one-width reciprocal torus coefficient inversion give A_nu<=exp(C kappa^2 B).

(b) There is a compact atom replacement u_nu supported on B(a_nu,C_s sqrt(L) w_nu), with E_nu=c_nu g_{w_nu}(.-a_nu)-u_nu. Choose an integer J>=0 with J+1>gamma. The moments through J are preserved and
    ||E_nu||Xp+||E_nu||_B <= C A_nu exp(-cL).
Write U=sum u_nu. The sum of any fixed positive powers of these error norms is exponentially small for L as in the statement with a sufficiently large constant. Consequently ||U||Xp<=C, the error S-U has negligible Besov norm, and U has finite homogeneous Besov norm. In the Hardy case the moment conditions of S pass exactly to U.

(c) The main compact filter psi_L is supported on B(0,C_f L) and has uniformly bounded Schwartz seminorms of every fixed order. It is the Gaussian-smoothed fixed annular multiplier with compact truncation and differentiation of order 2M>s. Its scale-t family psi_{L,t}(x)=t^(-d)psi_L(x/t), t dyadic, gives a uniform equivalent homogeneous Besov norm, including tau<1 by bandlimited Peetre transfer. For every atom the total contribution of the bands h=w/t>=sqrt L is exponentially small after summing all atoms, using the explicit Gaussian completion-of-square estimate. The same holds for the compact replacements by (b) and the forward filter inequality. Thus if
    U_t=sum_{w_nu<=sqrt L t}u_nu,
the full filter on U may be replaced by that on U_t at all dyadic levels, with exponentially small error in the critical norm. All assertions in (a)--(c) are pinned to the preceding proof; the width-gap and broad-tail mask parts of that proof are NOT needed here.

(d) Weak phase-space counting: let W be dyadic-scale witnesses of measure comparable to t^d and bounded overlap at each fixed t. If b_W<=C t^(d/p) inf_W G with G in Lp, then the family has weak ell^p bound C||G||p, and any N entries have ell^tau norm <=C N^beta||G||p. Indeed for b_W>lambda one has t^(-d)<=C lambda^(-p)G(x)^p on W; sum over dyadic t using the geometric reciprocal-volume sum and integrate. The same estimate holds if the family has weak ell^p bound from any other source. In particular normalized full filter outputs t^(d/p)|psi_{L,t}*U|, with sup on any t-cube, give such witnesses via the grand maximal of U (the ordinary Hardy-Littlewood maximal for p>1). No convolution on arbitrary Lp with p<1 is assumed.

We use these inputs with L chosen large enough for the new fixed test family below, still with the same dependence on kappa,B,n.

## 3. Exact local plateau extension with a Fourier gap

Here is the key additional construction. Fix any required finite number of Schwartz seminorms and an integer K>s. There is a sufficiently large fixed integer N_0 such that, for every smooth local function phi on the fixed cube [-2,2]^d with C^{N_0} norm <=1 and every L>=1, there exists a Schwartz test Psi_{phi,L} satisfying:

* Psi_{phi,L}=phi on [-1,1]^d, exactly;
* its support is in B(0,C_0 L) and the required fixed Schwartz seminorms are uniformly bounded, independently of phi and L;
* its moments through total degree K-1 vanish;
* its Fourier symbol has the form
      (i xi_1)^K [hat H_{phi,L} * G_L(xi) + e_{phi,L}(xi)],           (3.1)
  where G_L=(L/pi)^(d/2) exp(-L|.|^2), hat H vanishes on one fixed ball |xi|<=c_0>0, all required Schwartz seminorms of H are uniformly bounded, and those of e are <=C exp(-cL).

Construction. First define a local K-fold antiderivative in the first coordinate, for y in [-2,2]^d:
    P_phi(y)=integral_{0}^{y_1} (y_1-v)^(K-1)/(K-1)!
                          phi(v,y_2,...,y_d) dv.
The integral is oriented when y_1<0. Then partial_1^K P_phi=phi, with uniform fixed C^N estimates from those of phi. Let f=P_phi exp(|y|^2/(4L)) on this cube, and let chi be a smooth cutoff supported inside the cube, equal to 1 on [-1,1]^d. Its derivatives are fixed. Choose a smooth lowpass P with symbol theta(xi/c_0) equal to 1 for |xi|<=c_0 and supported in |xi|<=2c_0, with c_0 a sufficiently small fixed positive number. Its convolution kernel has sup norm O(c_0^d). On bounded functions supported in the cube the operator chi P has sup norm <1/2 if c_0 is small. Therefore
    u=(I-chi P)^(-1)(chi f)
is well-defined by the uniformly convergent Neumann series in sup norm, is supported in the cube, and is smooth with uniform fixed derivative bounds: the exact equation u=chi(f+Pu) and the smooth kernel bound give every required derivative directly from ||u||infty and those of f. Set H=u-Pu. It is Schwartz with the required uniform seminorms, its Fourier transform vanishes for |xi|<=c_0, and H=f exactly on the plateau where chi=1.

Finally with a fixed cutoff chi_1 equal to 1 near the unit cube and at least on the unit ball, define
    Psi_{phi,L}(y)=partial_1^K [H(y) exp(-|y|^2/(4L))
                                      chi_1(y/(D_0 L))],
where D_0 is a sufficiently large fixed constant. On the local plateau the factors cancel exactly to P_phi, so the derivative is phi. The support, uniform seminorms, and moment cancellation follow directly. Fourier transformation gives (3.1); the omitted physical tail of H exp(-|y|^2/(4L)) starts at |y|>=c D_0 L, so its fixed Schwartz seminorms and those of its Fourier transform are <=C exp(-cL). All required finite seminorm bounds use only a sufficiently large finite N_0 for phi. In particular a genuine compactly supported, fixed-test-class function is obtained; no exact compact Fourier support is claimed, and no impossible simultaneous compact supports are invoked.

## 4. Broad sampled-error estimate

For the auxiliary tests (3.1), uniformly over phi in the stated class, there is the pointwise estimate for an original atom with h=w/t>=sqrt L:
    t^(d/p) |Psi_{phi,L,t}*(c g_w(.-a))(x)|
      <= C A L^C exp(-cL) h^(-d-K-gamma)
                                (1+|x-a|/w)^(-N),                  (4.1)
where A=|c|w^gamma, and N is any prescribed fixed large exponent (choose N_0 in section 3 accordingly).

To verify it, multiply the symbol (3.1) by exp(-h^2|z|^2/4). Under the convolution with G_L complete the square
    L|z-v|^2+(h^2/4)|z|^2
       =Q_h|z-mu v|^2+D_h|v|^2,
    Q_h=L+h^2/4, mu=L/Q_h, D_h=Lh^2/(4Q_h).
The inverse Fourier transform of (i z_1)^K exp(-Q_h|z-mu v|^2) is bounded by
    C Q_h^(-d/2)(mu|v|+Q_h^(-1/2))^K
                            exp(-c|y|^2/Q_h)
after absorbing the Hermite polynomial factors. Integrate against L^(d/2)|hat H(v)| exp(-D_h|v|^2). Since |v|>=c_0, D_h>=cL and Q_h is comparable to h^2, this costs
    C L^(d/2+K) exp(-c'L) h^(-d-K) exp(-c|y|^2/h^2).
Use mu<=4L/h^2<=4L/h and the uniform weighted integrability of hat H. For the e term change variable z'=hz, using its exponentially small Schwartz derivatives and the Gaussian; its inverse transform is bounded by C_N exp(-cL) h^(-d-K)(1+|y|/h)^(-N). The scale normalization |c| t^gamma=A h^(-gamma) proves (4.1).

Suppose at each dyadic t we take an arbitrary t-separated set of sample points. Summing the q-th power of the spatial weight in (4.1) over that set costs <=C h^d, for h>=1 and Nq>d, by Euclidean packing. In particular for q=p the resulting ell^p norm is
    C A L^C exp(-cL) h^(-K),
since d/p-d-gamma=0. This is summable in p-th powers over all dyadic levels h>=sqrt L; for p>=1 use the triangle inequality over atoms, for p<1 p-subadditivity. The exponential mass estimate and choice of L show that the entire family of sample errors from all original broad atoms is exponentially small in strong ell^p. The bound is uniform over the possible tests at each sample point because (4.1) is a common positive envelope.

For the compact replacements, their broad subset differs from the original broad subset by E_nu. Let G_* be the grand maximal of U (or ordinary maximal for p>1), plus the sum of those of all E_nu. It has ||G_*||p<=C by section 2(b) and the exponential error choice, even for p<1. Every auxiliary test has uniformly bounded fixed Schwartz seminorms, so at any sample center x its convolution with any subset of the E_nu, normalized by t^(d/p), is at most
    C t^(d/p) inf_{B(x,t)} G_*.
Thus broad replacement errors need not be strongly summable over all samples: their contribution is a weak ell^p witness family on t-separated centers. This distinction avoids relying on a false strong sample estimate for arbitrary grand maximal functions.

## 5. Geometry: local transition and branching exceptions

At each dyadic t call an atom broad if w>sqrt L t, as already discarded in the main filter. Fix c_1>0 sufficiently small depending on C_s, so every atom with w<=c_1 t/sqrt L has compact replacement radius <=t/100. Call these atoms narrow, and the remaining non-broad atoms intermediate. Each atom is intermediate on at most O(log(2L)) dyadic levels, since
    c_1 t/sqrt L < w <= sqrt L t
requires w/sqrt L <= t < sqrt L w/c_1.
At each such level every intermediate main-filter output is supported in a ball of radius C_2 L t, as are all non-broad outputs in general. Mark t-cubes within a sufficiently large fixed multiple of L t of each intermediate center. The total number of these marked cubes, over all levels, is <=C n L^d log(2L). The enlargement will also pay for nearby bad narrow components.

Form a graph on the narrow atoms at scale t, joining centers at distance <=t/32. A component C is good if
    diameter(C)<=t/8,
    dist(C, all non-broad centers outside C)>C_3 L t.               (5.1)
Choose C_3 large enough compared with all support constants of the main and auxiliary tests and the compact replacements. For each good component choose a fixed representative a_C, one of its centers. Its compact sum U_C is supported in B(a_C,t/4). Main-filter outputs of good components are disjoint from all other non-broad outputs, because those outputs have radii <=C_2 L t. Also every auxiliary test centered at a_C at scale t sees only U_C among the non-broad compact atoms. Notice that (5.1) includes intermediate centers, not just narrow ones.

We bound the total number of cubes possibly occupied by the remaining bad narrow outputs. For any center a of a bad narrow component, either:
* its component has diameter>t/8, in which case a connecting path of steps <=t/32 gives a pair with endpoint a and distance between t/16 and 3t/32;
* its component has small diameter but fails external separation because of an intermediate center, in which case a is within C L t of that center, already paid by the enlarged intermediate marks;
* its component has small diameter but another narrow component is too close, in which case a and an external center form a pair at distance >t/32 and <=C L t.

In the first case use that for every a some vertex lies farther than t/16 if the diameter exceeds t/8; in the last case the pair's lower bound holds because otherwise they would be joined. Thus outside the intermediate marks each bad output cube can be charged to a pair with distance between c t and C L t, one endpoint within C L t of the cube.

Use the 3^d adjacent nested dyadic grids from the preceding proof: side 2^k, coordinate shifts (-1)^k theta with theta in {0,1/3,2/3}^d. Nesting follows since 3theta is integral; at a scale a sufficiently large fixed multiple of the pair distance, choose shifts with no boundary between the pair in each coordinate. Their smallest common ancestor in the chosen grid is a branching cube of side ell with c' t<=ell<=C' L t. For the fixed complete set of all distinct atom centers (including those not yet narrow), there are at most n-1 branching cubes per grid: compress unary chains in the finite merge forest; each branching consumes at least two children. Repeated centers do not affect the count. The charged output cube is within C L t of the branching cube. For each such branching cube the eligible dyadic levels satisfy ell/(C' L)<=t<=ell/c', hence there are O(log(2L)) levels. At each level at most
    C(ell/t+L)^d <= C' L^d
t-cubes lie in its indicated neighborhood. This proves that the union of ALL bad-component and intermediate main-filter supports can be covered by at most
    N_bad=C n L^d log(2L)                                             (5.2)
t-cubes counted over all dyadic levels. No factor B or dependence on spatial diameter or width gaps is present.

On the union of these bad supports the good outputs vanish, so the bad main-filter sum is bounded in critical norm by the full U filter restricted to the covering cubes and the discarded broad contribution. Apply weak phase-space counting (section 2(d)) to the full filter on those cubes, obtaining cost C N_bad^beta plus negligible error. Only the good components remain.

## 6. Good intervals, exact moments, and weak counting

Narrow activation is monotone as t increases, as are graph edges. The nonempty component sets form a laminar merge forest with at most 2n-1 distinct sets (one leaf per atom, every genuine merge has at least two children; simultaneous activations can be included as leaves). Each set occurs on a single interval of dyadic levels. On that interval the diameter condition in (5.1) becomes easier as t grows. The non-broad set only grows, so the minimum external distance to that fixed component cannot increase, while C_3 L t increases. Thus its good levels are a single interval, possibly empty. In particular there are O(n), not O(nB), good component intervals. This remains true when intermediate widths become narrow or new widths enter the non-broad set.

At every good pair (C,t) use the local functional
    b_{C,t}=sup_{||phi||_{C^{N_0}([-2,2]^d)}<=1}
           |t^gamma integral U_C(y) phi((y-a_C)/t) dy|,
where the supremum is over smooth functions. It is finite for the compact smooth U_C. By the exact local plateau construction, after reflecting the test if needed, this pairing equals the normalized convolution of the auxiliary test with U_C at a_C. All other non-broad compact atoms have zero pairing by (5.1) and the support of the auxiliary test. Subtract the broad compact atoms from the full U pairing. Sections 3--4 therefore give
    b_{C,t} <= C t^(d/p) inf_{B(a_C,t)} G_* + e_{C,t},               (6.1)
where the broad original atom envelope e has strong ell^p norm exponentially small over all good pairs. Indeed the a_C at every fixed t are t-separated by (5.1), so the arbitrary separated sample bound of section 4 applies, including the supremum over local tests. The witness balls have bounded overlap. Thus the whole b family has weak ell^p norm <=C by the weak counting lemma and Chebyshev for e. This is the new local estimate through adjacent widths. It is not a bound for a raw group or a broad tail norm.

Fix a good component interval I with first dyadic scale t_0, component C, and representative a_C fixed throughout. Its exact full moments are
    M_{C,alpha}=integral U_C(y)(y-a_C)^alpha dy, |alpha|<=J.
At t in I, phi(v)=v^alpha has bounded fixed C^{N_0} norm, and U_C stays supported in the plateau. Thus
    h_{C,t,alpha}=t^(gamma-|alpha|) M_{C,alpha}
has absolute value <=C b_{C,t}. The entire moment family has weak ell^p bound <=C. On each I and alpha it is geometric with nonzero exponent of magnitude >=delta_*. Keep at most ceil(1/delta_*) entries from the larger-amplitude end; if the sequence increases towards an infinite endpoint, it must vanish by weak boundedness. Successive equal-size blocks are dominated by the first block times 2^(-j). There are <=C n/delta_* retained entries, and the weak counting lemma gives
    (sum_{I,t,alpha}|h_{C,t,alpha}|^tau)^(1/tau)
                                <= C (n/delta_*)^beta.               (6.2)
This handles arbitrarily long intervals without artificial scale-count loss.

For the full good-component main-filter output at t in I, write z=(x-a_C)/t. Taylor expand psi_L(z-(y-a_C)/t) in y about a_C through degree J. The polynomial terms in its t^gamma-normalized pairing are bounded, for any fixed N, by
    C_N (1+|z|)^(-N) sum_{|alpha|<=J}|h_{C,t,alpha}|
using uniform Schwartz derivatives. For the remainder use the earliest scale t_0: on the fixed cube of v=(y-a_C)/t_0, the Taylor remainder and its derivatives up to N_0 have bound
    C_N (t_0/t)^(J+1) (1+|z|)^(-N).
For derivative orders at most J use Taylor's theorem on the derivative, and for higher orders use the chain rule, since t_0/t<=1. Uniform decay at z follows because the argument is displaced by only a fixed amount on that cube. The support of U_C lies in B(a_C,t_0/4), so testing this remainder at t_0 by the definition of b_{C,t_0} yields
    t^(d/p)|psi_{L,t}*U_C(x)|
      <= C_N(1+|x-a_C|/t)^(-N)
          [sum_{|alpha|<=J}|h_{C,t,alpha}|
                    + b_{C,t_0}(t_0/t)^(J+1-gamma)].                (6.3)
There is no raw mass estimate in this Taylor step: the exact auxiliary plateau tests control the normalized local functional at t_0, including arbitrary signs and cancellations within the cluster.

Choose N with N tau>d. Integration of the tau power of the spatial factor against t^(-d) dx gives a fixed constant. Since there are O(n) initial pairs, their b_{C,t_0} have ell^tau norm <=C n^beta by (6.1) and weak counting. Sum the geometric remainder over t in I using J+1>gamma. With (6.2), the entire good-component cost is <=C(n/delta_*)^beta. The good main-filter supports are disjoint at each t, so their tau powers add even for tau>1. This is why the full spatial integration in (6.3) does not introduce another width-count or overlap factor.

Combine the bad count (5.2), good moment cost, the negligible broad contribution, the uniform main-filter norm equivalence, and S-U. This proves (1.1).

## 7. Scope and checks

The proof removes the global width-gap recovery and the O(nB) good-interval count of the preceding polynomial argument. The exact local plateau extension is a finite-seminorm, quantitative simultaneous time/frequency-gap construction; it does not assert an exact compact Fourier support. The Gaussian smoothing and derivative preserve the exact plateau while giving the necessary exponentially small broad response and exact moment cancellation. All p<1 estimates use weak counting, a grand maximal bound, or quasi-triangle inequalities, not unrestricted Lp Young convolution.

[LocalGapTests12.lean](../sims/LocalGapTests12.lean) checks six discrete facts: interval convexity from monotone conditions, integer dyadic-window cardinality (including negative scale indices), branching-level window budget, the shifted-grid nesting identity, the combined exceptional count, and the critical broad sampled-error exponent. Strict local Lean 4.36.0-rc2 passes, with only the reported standard axioms (or none). The analytic local extension and Fourier estimates are not kernel-formalized.

The sharp conjectural n^beta fixed-kappa bound remains unresolved. The remaining global L^d log L factor comes from paying for the exponentially large raw-coefficient scale by compactifying every atom and filter uniformly. The present result suggests a route through localized tests with compensated amplitude envelopes instead of this worst-case global compactification. External priority and independent mathematical review remain pending. No new original-problem count.
