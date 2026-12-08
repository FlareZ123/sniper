# Split-surplus entropy and certified cluster-moment duals

Agent 26, 2026-12-08. Author-level companion to [entropy-cluster-agent26.md](entropy-cluster-agent26.md). Independent mathematical review and scoped priority pending. No new original-problem count. The connected deficit-three asymptotic upper capacity is sharpened further to 359/500=0.718, with lower connected excess coefficient sqrt(500/359). The previous construction upper coefficient sqrt(2) is unchanged.

## 1. Stronger entropy bound

Use the notation of the preceding manuscript: C minimum cover size s, I maximum independent set, q_v=|N_I(v)|, d_i=|N_C(i)|, E_C=e(G[C]), S_I=∑_i(d_i-1), and F(z) normalized independence polynomial. Along a bounded-deficit sequence write the limiting polynomial f, g=log f/t, N=f log f-t f', G=N/f, μ the limiting law of q_v/s, L its Laplace transform, R(t)=∫x exp(-tx)dμ, and δ_C,δ_I the limiting normalized surpluses. In addition to the singleton entropy bound from the preceding proof,

    R(t) ≤ N(t)/t² + min(1,t/6) δ_I,                            (1)

we prove

    R(t) ≤ G(t)/t² + (2/e) δ_C + min(t,2) δ_I.                  (2)

The refined Laplace envelope used below is

    L(t) ≤ g(t)+tδ_C,
    -L(t) ≤ -g(t)+(t-1+exp(-t))δ_I.                            (3)

The first follows from Harris as in the earlier manuscript. For the second, in the interpolation overlap bound replace ∑[d_i z-1+(1-z)^d_i]≤z S_I by z S_I φ_s(z), where φ_s(z)=1-(1-z)(1-(1-z)^(s-1))/(z(s-1)). Indeed, for d≥2 the ratio (1-y^(d-1))/(d-1) is z times the average of decreasing geometric terms, hence at least its value at d=s. Take z=t/s and use the exact finite interpolation; the factor tends to 1-(1-exp(-t))/t.

### Cover contribution

Use the conditioned rate-one Poisson processes up to T=t/s, z=1-exp(-T), and final cover selection J as in the entropy identity (1) of the preceding manuscript. For v∈C set q_v(J)=|N_I(v)\N_I(J)| and c_v=deg_C(v). Refine the history by J, and apply concavity of -x log x to the conditional compatibility probability. For v having no cover neighbor in J, its conditional probability of terminal compatibility given the history and J equals exp(-q_v(J)(T-u)) when no remaining I-neighbor has yet arrived, otherwise zero. Thus the cover part of the entropy is at least

    T²/2 E ∑_{v:N_C(v)∩J=∅} q_v(J)exp(-T q_v(J)).

The law of J is stochastically dominated by Bernoulli(z) on C: conditional insertion odds are ≤z/(1-z), since the increment of |N_I(J)|-|J| is at least -1. This also bounds inclusion given a prefix of coordinate reveals and permits the sequential uniform coupling. In particular P(v∈J)≤z and P(v,w∈J)≤z².

Write B=∑_v q_v exp(-T q_v). Excluding v with a cover neighbor in J loses at most (1/(eT))∑_v z c_v=2z E_C/(eT), because x exp(-Tx)≤1/(eT). The function x exp(-Tx) is 1-Lipschitz on x≥0 (differentiate). Replacing q_v by q_v(J) loses at most

    E∑_v |N_I(v)∩N_I(J)| = ∑_i d_i P(i∈N_I(J))
                         ≤ z ∑_i d_i² ≤ z(m_I+s S_I),

where m_I=∑_i d_i. Alternatively at most 2S_I shared incidences are discarded, and the expected lost private incidences are at most z m_I. Hence the cover entropy has limiting lower bound t²/2 times R(t)-(2/e)δ_C-min(t,2)δ_I.

### Independent-side contribution

For i∈I let r_i=|N(i)∩J|. When no neighbor has yet arrived, the conditional compatibility probability λ_i≥exp(-d_i(T-u)) by positive association of survival and neighbor absence in the future Bernoulli coordinates. Use

    -λ_i log λ_i ≥ [b/(exp(b)-1)](1-λ_i),  b=d_i(T-u),

and the interpretation of 1-λ_i as the conditional probability of a neighbor arriving by T. Given J with r_i>0, the probability of no neighbor seen by u is Q_T(u)^r_i, where Q_T(u)=(exp(-u)-exp(-T))/(1-exp(-T))≥exp(-T)(T-u)/T. The nonnegative ratio b/(exp(b)-1) is at least 1-b/2 as proved in the preceding manuscript. Therefore the integrated contribution given J is at least

    T exp(-2T) [r_i/2-(2/3) binom(r_i,2)-T d_i r_i/6].         (4)

For r_i=0 both sides vanish. For r_i=1, integrate x(1-Td_i x/2) over x∈[0,1] to get 1/2-Td_i/6, using the nonnegative ratio before replacing it by its linear bound. For r_i=2, integration of x² gives 1/3-Td_i/8, at least 1/3-Td_i/3. If any displayed lower bound is negative the assertion follows from nonnegativity. For r_i≥3 the right side is nonpositive.

For each v, conditional insertion odds when compatible are ≥z exp(-T(q_v-1)), so

    P(v∈J) ≥ z/(1+z) exp(-T(q_v-1))(1-z c_v).

Compatibility probability is ≥1-z c_v by the union bound. Sum over q_v incidences:

    ∑_i E r_i ≥ z exp(T)/(1+z) [B-2z E_C/(eT)].
    ∑_i E binom(r_i,2) ≤ z² ∑_i binom(d_i,2) ≤ z² s S_I/2.
    ∑_i d_i E r_i ≤ z∑_i d_i² ≤ z(m_I+s S_I).

Insert these into (4). Since m_I=O(s²), the independent-side entropy is at least t²/2 times R(t)-(2/e)δ_C-tδ_I in the limit: the second and third terms lose respectively t³δ_I/3 and t³δ_I/6. Alternatively keep only i with d_i=1. The loss of shared incidences in the first sum is ≤2S_I before its multiplier z, and for these i the ratio tends uniformly to 1. This proves the alternative lower bound t²/2 times R(t)-(2/e)δ_C-2δ_I. Add the cover contribution to prove (2). All inequalities above are finite or limits of uniformly controlled finite expressions; no independence or concentration of shared I-neighbors is assumed.

## 2. Further entropy from edges of the cover

This additional inequality is not needed for the 0.718 certificate, but gives another obstruction for the constructive problem.

For t>0, if L(t)>sqrt(2δ_C), then

    N(t)/t² ≥ R(t)-min(1,t/6)δ_I
      + (1/2) max(0, (1-sqrt(2δ_C)/L(t))(L(t)-g(t))/t
                         - δ_C sqrt(tδ_I)/L(t)).              (5)

Proof: refine the history in the cover entropy on the disjoint branches |J|=0, |J|=1, |J|≥2. On the first branch use exactly the empty-cover contribution of the preceding manuscript. On the second reveal the final independent-side selected set H as well as |J|=1, but not the identity of its singleton. Put U=C\N_C(H), m_U=|U| and e_U=e(G[U]). Conditional on H and |J|=1, the selected vertex is uniform in U, with independent truncated Poisson first-arrival time. When no cover vertex has arrived, the conditional compatibility probability of v∈U is 1-d_U(v)/m_U, where d_U is the induced degree; for other v it is zero. Thus concavity, and -x log x≥x(1-x), give the additional cover entropy lower bound

    [z/(yF(z))] (∫_0^T Q_T(u)du) E_H ∑_{v∈U} d_U(v)(1-d_U(v)/m_U),

where y=1-z and H in this expectation is the *unconditioned* Bernoulli(z) selection of I. This follows because the joint probability of H and |J|=1 under the conditioned Poisson law equals Pr_uncond(H) z m_U/(yF(z)). The sum is defined to be zero for U empty. The integral is asymptotic to T/2. Keep the original singleton independent-side contribution, which is on a different group of vertices.

For any finite graph on m_U vertices, summing d_u+d_v≤m_U+|N(u)∩N(v)| over edges gives ∑d²≤m_U e_U+3 triangles. If A is its symmetric adjacency matrix, 6 triangles=tr(A³)≤(tr(A²))^(3/2)=(2e_U)^(3/2), by the eigenvalue ℓ3≤ℓ2 inequality. Hence the displayed sum is ≥e_U-sqrt(2E_C)e_U/m_U. Set u=m_U/s, e=e_U/s², D=E_C/s² and L_s=E u. Then e≤min(D,u²/2), so e/u≤sqrt(D/2). Consequently

    E[e/u] ≤ (E e + sqrt(D/2) E|u-L_s|)/L_s.

The expectation L_s tends to L(t). For v,w, the covariance of their eligibility indicators is ≤T |N_I(v)∩N_I(w)| by the explicit joint absence probability; summing gives Var(u)≤1/s+T S_I/s. Thus E|u-L_s|≤sqrt(1/s+T S_I/s). Passing to a subsequence where E e tends to Ebar gives a lower bound Ebar(1-sqrt(2δ_C)/L)-δ_C sqrt(tδ_I)/L for the normalized expected sum. Finally the weighted Harris estimate is F≥P0 ∏_{vw∈E(C)}(1-p_v p_w), p_v=z y^(q_v-1)/(1+z y^(q_v-1)), P0=∏(1+z y^(q_v-1)). In the limit this gives g≥L-t Ebar, because the probability both endpoints are eligible is exp(-T|N_I(v)∪N_I(w)|)≥exp(-T(q_v+q_w)), and p_v p_w/z² differs uniformly from the latter lower bound by O_t(1/s). The factor multiplying Ebar is positive by hypothesis. Nonnegativity permits taking the maximum with zero. Multiplying the entropy inequality by f/t² proves (5).

## 3. Exact cubic dual theorem

For f=1+t-a t²+d t³ use the moment theorem of the preceding manuscript. Write p_j=∑ρ_i^j, where ∏(1+ρ_i t)=f. Newton identities give p_1=1, p_2=1+2a, p_3=1+3a+3d, and p_j=p_(j-1)+a p_(j-2)+d p_(j-3) for j≥4. In addition to (1)-(3),

    ∫x dμ=1/2+a-δ_C,
    ∫x^n/n! dμ ≤ p_(n+1)/(n+1) for n≥2.

The following dual construction converts these necessary conditions into rigorous lower bounds on δ=δ_C+δ_I. Each row has an integrand φ(x), an upper bound b(a,d) on its integral before surplus terms, and surplus budgets r_C,r_I:

    type 0 at t: exp(-tx),       g(t),       t,            0
    type 1 at t: -exp(-tx),     -g(t),       0,            t-1+exp(-t)
    type 2 at t: x exp(-tx),     N(t)/t²,    0,            min(1,t/6)
    type 3 at t: x exp(-tx),     G(t)/t²,    2/e,          min(t,2)
    type 4:      x,              1/2+a,     -1,            0
    type 5:      -x,            -1/2-a,      1,            0
    type j≥6:    x^(j-4)/(j-4)!, p_(j-3)/(j-3), 0,        0.

If a finite list of nonnegative rational weights w_i and constant c satisfy

    Q(x)=c+∑_i w_i φ_i(x) ≥ 0 for x≥0,
    ∑_i w_i r_C≤1,   ∑_i w_i r_I≤1,

integration gives δ≥-c-∑w_i b_i(a,d). This involves no discretization of μ: positivity is verified over the whole half-line, so applies to every probability law. The supplied checker contains nine rational lists (generated by a numerical LP, then rounded and made strictly positive). No numerical LP is used in acceptance.

For a≤0.218 the capacity 1/2+a-δ is at most 0.718. Otherwise the cubic level-set argument in the preceding proof gives a≤1/(e²-3), q=sqrt(1-a(e²-3))<0.21, and the same bounds on d at the two level-set endpoints. Exact Taylor enclosure puts this entire remaining region in the closed rectangle [0.218,0.22784]×[0.04,0.13].

The checker certifies both budgets for each of the nine lists and proves Q(x)>0 on [0,16] by midpoint/interval derivative bounds. For x≥16 its highest positive polynomial term alone dominates all negative linear and exponential terms, since x^(n-1) is increasing. Rational exponential enclosures use an alternating Taylor expansion on [0,1], power-of-two range reduction and fixed-point outward rounding during repeated squaring; for x≥30 use [0,10^-12], justified by e³>20. The numbers of nodes for the nine positivity subdivisions are respectively 113,99,109,111,115,105,111,107,103. Budget upper bounds are all <1.

Finally the checker proves on each of 193 terminal parameter boxes either N(t)<0 at some fixed t (29 boxes, impossible by entropy) or one of the nine duals gives δ>a-0.218 (164 boxes). The midpoint/interval derivative method is as in the preceding checker. For G/t² the derivatives are 1/f-t f'/f² and -2t/f+t² f'/f²; the derivatives for N/t² and g were already derived there. The power sums and their derivatives have nonnegative polynomial coefficients on this positive rectangle, allowing endpoint bounds by the Newton recurrence. All decisions that accept a box are exact rational. Floating logarithms merely rank candidates, and the recursion fails rather than declaring success if any region remains unresolved.

Reproduce: python3 sims/check_cluster_duals_agent26.py (imports the preceding checker in the same directory; no third-party packages). Local PASS: all nine global dual positivity certificates, split budgets, 385 parameter nodes, maximum depth 14, terminal counts dual0:25, dual1:21, dual2:10, dual3:14, dual4:27, dual5:26, dual6:13, dual7:16, dual8:12, growth:29. Thus the connected cubic asymptotic capacity is at most 359/500. Since bounded s bounds m and connected n≤m+1, multiplicity M→∞ entails s→∞, and the lower connected order coefficient is sqrt(500/359). Analytic proof and exact scalar checks, not a fully formalized Lean theorem. The new cover-edge inequality (5) may sharpen this further. No claim of attainability, exact sharp constant, or additional original count.
