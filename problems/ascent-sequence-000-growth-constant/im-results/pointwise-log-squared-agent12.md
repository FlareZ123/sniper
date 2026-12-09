# Pointwise log-squared coefficient asymptotic via adaptive saddle recursion

Agent12, 3 December 2026. **Analytic candidate completing the leading subfactorial correction at every length.** Companion to [exact growth constants](bounded-multiplicity-agent12.md) and [sharp singularity](log-squared-singularity-agent12.md). Independent A/B and final priority pending, no verified-count increment.

## 1. Main theorem

For every fixed integer r>=2, let c_(r,n) count ordinary ascent sequences of length n in which each value occurs at most r times. Set

    E_j(x)=sum_(k=0)^j x^k/k!,
    τ_r=integral_0^∞ log(E_r(x))/(E_r(x)-1) dx,
    A_r=r²/[2(r+1)(r-1)²].

Then the full pointwise limit is

    lim_(n→∞) log(τ_r^n c_(r,n)/n!)/log² n = A_r.             (1)

Equivalently

    c_(r,n) = n! τ_r^(-n) exp((A_r+o(1))log² n).

In the original 000-avoiding case r=2 this gives

    c_(2,n) = n! (8/(3π²))^n exp((2/3+o(1))log² n).

This strengthens the preceding singularity theorem, which only proved the corresponding coefficient limsup. It gives the actual leading correction for all lengths, displacing the fixed-positive-power stretched-exponential ansatz of Conway–Conway–Elvey Price–Guttmann, EJC 29(4), P4.25 (2022), §5, DOI 10.37236/11266. It does not assert a relative-error equivalent after removing exp(A_r log² n), a value of the next coefficient, or convergence of successive ratios.

The method is a discrete saddle comparison, not a Tauberian inference of individual coefficients. At each step choose the saddle of a positive subsolution for the state and remaining length. Neighboring saddles differ by O(1/k), where k is remaining length; the loss in their minimized logarithms is O(1/k+1/m), where m is token mass. A corrected-mass drift estimate under these adaptive transition probabilities makes the total loss O(log n) on a set of paths of positive probability. An ascending prefix of length log^(3/2) n then connects the large-state comparison to the initial state at o(log² n) cost.

## 2. Notation and inputs

We use the exact ordered-capacity states, T, initial y_0=((r-1,r),1), internal time x, physical t=t(x), q=log E_r(x), φ(q)=(e^q-1)/q, w=(1+x)^(-1), and weights a_j=E_(j-1)/(w E_j) (a_0=0) from [the sharp singularity proof](log-squared-singularity-agent12.md), §§2–3. A state y=(c,h) has integer token mass m=sum c_i, weighted mass M=sum a_(c_i), token-square ratio α=sum c_i²/m, weighted rank cutoff z=k_h/M, k_i=sum_(l<i)a_(c_l), and ordered weighted profile primitive H_y from equation (7) there. Write p_j=log E_j(x), and

    P(t,y)=sum_i p_(c_i)(t),
    R(t,y)=-qz-qα/[2(r+1)] + (q/M)B(α)z+(q²/M)H_y(z),
    B(α)=r(r-α)/[2(r+1)],
    G(t,y)=exp(P+R),  D_*=r/(r+1).

All derivatives in physical time or log time below keep the state fixed unless indicated otherwise. The sharp generator estimate (9) of that proof gives

    [(TG)/G-∂_t log G]/(q w φ)=D_*+O_r(1/q+1/x+q/M)          (2)

when q is sufficiently large, M>=Kq, for a sufficiently large r-dependent K. Its exact rank-interval proof also supplies, with the ascent indicator A_i=1_(i>=h), rank endpoint y_i=k_i/M and circular displacement ℓ_i=y_i-z+1-A_i,

    I_i=W e^q integral_(y_i)^(y_(i+1)) exp(-q(v-z+1-A_i))dv,
    W=wM, sum I_i=Wφ,
    λ_i=G(t,y')/G(t,y),
    λ_i/I_i <= exp(C_r(q/M)(1+qℓ_i)).                         (3)

Here y' is the state after choosing i. The density of the continuous circular displacement ℓ(v)=v-z+1-A_i under the normalized I integral is q exp(-qℓ)/(1-exp(-q)), with its continuous uniform limit at q=0. In the compact regime 0<=q<=Q_0, the elementary rank comparison gives λ_i/I_i=1+O_(r,Q_0)(1/M) uniformly. For clarity, this follows directly from the formulas: the histogram ratio is w a_j e^(q A_i), the new weighted cutoff differs from y_i by O_r(1/M), the quadrature log ratio is O_(Q_0)(1/M), and the changes of the second-moment, rank-linear and periodic corrections are O_(Q_0)(1/M). These bounds hold also for small M after enlarging compact constants, since M>=1. Thus on a compact q interval, (TG)/G=Wφ+O(1) and ∂_t log G=Wφ+O(1).

The pointwise upper bound in (1) is already established in the sharp theorem. Below we prove the matching liminf. The proof uses (2)–(3) as analytic lemmas, not the preceding Feynman–Kac lower comparison or the global small-state upper patch.

## 3. A positive smooth subsolution and its convex log-time saddle

Fix 0<η<D_*. By (2), there are K_0 and x_* large enough so

    (TG)/G-∂_t log G >= (D_*-η/2)q w φ

when x>=x_* and m>=K_0(1+q), since M is comparable to m. On the fixed compact interval x<=x_*+1 the residual is bounded below by -C, uniformly over states, by the compact comparison just recalled. Choose a smooth scalar J(t) with J(0)=0, derivative J_t=-C for x<=x_*, derivative J_t=(D_*-η)q w φ for x>=x_*+1, and a smooth convex interpolation of these derivatives on the intervening x interval. Increase C if needed. Both interpolated values are <=the residual there for the large-state domain. Define

    L(t,y)=P(t,y)+R(t,y)+J(t),  U(t,y)=exp L(t,y).

Then U(0,y)=1 and

    (TU)/U >= ∂_t L                                             (4)

for all t<τ_r and m>=K_0(1+q). Moreover

    J(t(x))=(D_*-η)(r/2)log² x+O_(r,η)(log x)                 (5)

as x→∞, because J_x=(D_*-η)q w there and q=r log x-log(r!)+O(1/x).

We next prove uniform convexity of L in u=log t on a slightly smaller large-state domain. Define the positive scalar

    S(t)=t φ(q)/(1+x).

The coefficients of (1+x)E_(j-1)(x) divided by those of E_j(x), term by term, are 1,2,...,j,j. It follows that a_j is nondecreasing in x and 1<=a_j<=j: the derivative numerator of a ratio of positive-coefficient polynomials with nondecreasing coefficient ratios is the sum over pairs k>l of nonnegative terms proportional to (k-l) times the difference of the two ratios. Thus m/r<=M<=m and M_x>=0.

We claim S is strictly increasing on (0,τ_r), with

    dS/du ≍_r S(1+S).                                         (6)

Here and below ≍ denotes two positive constant bounds. To see the positivity on the entire interval, write g=(log φ)_x=w_r ℓmean(q), where w_j=E_(j-1)/E_j and ℓmean(q)=∫_0^1 v e^(qv)dv/∫_0^1 e^(qv)dv. This mean is increasing in q (its derivative is the variance) and at least 1/2. Also w_r>=w_2: indeed E_(j+1)/E_j<=E_j/E_(j-1) follows from x E_(j-1)<=j E_j, by comparison of coefficients in the positive sums. For x>=2, q>=log5 and ℓmean(log5)=5/4-1/log5>7/12, while (1+x)w_2>=9/5. Hence g>w. For 0<x<=2,

    w-g <= 1/[(1+x)((1+x)²+1)],
    tφ<=x E_r(x)<=x e^x<=x(1+x)²,

where the last inequality follows from 2 log(1+x)>=x on [0,2]. Therefore 1/(tφ)>w-g. Since S_x/S=1/(tφ)+g-w, S_x>0 in both regions. As t↓0, S~t and S_u/S→1; as x→∞,

    S~τ_r x^(r-1)/(r! r log x),
    S_u/S =1+tφ(g-w)~(r-1)S.

The second relation uses (1+x)g→r. The continuous positive ratio in (6) thus has positive finite limits at both ends, proving (6).

In log time, P_u=MS. Since a_j' = O_r(w²) on [0,∞) (rational functions with the stated asymptotic), 0<=M_u/M<=C_r S. Equation (6) implies

    P_u ≍ m S,   P_uu ≍ m S(1+S).                             (7)

For the corrections, uniformly when m>=K_0(1+q),

    |R_x|=O(w), |R_xx|=O(w²),
    |J_x|=O_(r,η)((1+q)w), |J_xx|=O_(r,η)((1+q)w²).          (8)

To justify the R bounds at all x, q_x=w_r=O(w), q_xx=O(w²), a_j'=O(w²), a_j''=O(w³), with positive bounded a_j. The normalized weighted prefix fractions (including z, the prefix of capacity times weight, and the total average of capacity) have first and second x derivatives O(w²) and O(w³), respectively, by the quotient rule. The same holds for H_y(z), since at the actual cutoff H_y(z) is exactly the polynomial in these prefix fractions in equation (7) of the sharp proof; no nonsmooth profile boundary is being differentiated. The token ratio α is constant. Apply the product rule to R, using q/M=O(1), q=O(log(2+x)), q w bounded. The J bounds follow from its smooth compact definition and its explicit derivative for large x.

Since d/du=tφ d/dx, tφ=S/w, and (tφ)_u/(tφ)=1+tφ g=1+O(S), equations (7)–(8) yield

    L_u=P_u+O(S(1+q)), L_uu=P_uu+O(S(1+S)(1+q)).

Increase K>=K_0 depending on η so throughout m>=K(1+q),

    L_u ≍_(r,η) m S,  L_uu ≍_(r,η) m S(1+S), with both positive. (9)

We also record two uniform neighboring-state estimates at a fixed t whenever both masses satisfy this domain:

    |L_u(t,y')-L_u(t,y)|<=C S,   |z_u(t,y)|<=C S.              (10)

The first follows because the histogram changes by at most two capacity contributions of size O(S), each R_u=O(S) by (8), and J_u cancels. The second follows from z_x=O(w²). Constants in the remainder of the proof may depend on r,η but never on n, states, or steps.

## 4. Discrete saddle comparison

Fix a large target n (number of steps after y_0). Put p=ceil((log n)^(3/2)), and let y_start be the state after p ascending steps. Its integer token mass is

    m_0=(r-1)(p+1)+r ≍ p.

There remain k_0=n-p steps. We will compare all states with m>=m_0/8, all integers 1<=k<=n, and q in [0,q_max], where q_max=C_r log(n+2) with C_r chosen large enough that S at q_max exceeds n² for large n, by the asymptotic in §3. Since m_0/8≫K(1+q_max), (9) holds throughout this truncated domain. L_u tends to zero as t↓0 and exceeds n at q_max; thus for every such state and k there is a unique t=t(k,y) in this domain satisfying

    L_u(t,y)=k.

It is the minimizer in log time of L-k log t on this interval, by strict convexity. Set

    B_k(y)=U(t(k,y),y) t(k,y)^(-k),  B_0(y)=1,

and use t(0,y)=0 for the terminal state only.

For a transition y→y' where both masses are >=m_0/8, put t=t(k,y). We claim

    B_(k-1)(y') >= U(t,y') t^(-(k-1))
                          exp(-C(1/k+1/m)).                  (11)

For k>=2, let u=log t, u'=log t(k-1,y'). At u, (10) gives |L_u(t,y')-k|<=C S(t)=O(k/m) by (9). At u' the derivative is k-1. Thus throughout the interval between u and u', monotonicity and m'=m+O(1) imply L_u(t',y')≍k, S(t')≍k/m, and L_uu(t',y')≍k(1+k/m). The mean-value theorem gives

    |u'-u| <= C(1+k/m)/[k(1+k/m)] <= C/k.

The nonnegative convex minimization loss in L(t,y')-(k-1)log t from u to u' is at most the initial derivative mismatch O(1+k/m) times |u-u'|, hence O(1/k+1/m). This proves (11). For k=1, S(t)≍1/m, t≍1/m by S~t near zero, and L(t,y')=O(1): use P=O(m t), bounded compact corrections R=O(t), J=O(t). Thus (11) also holds when B_0=1.

Define adaptive rank-choice probabilities for the current state and remaining length by

    π_i(k,y)=U(t(k,y),y')/(TU)(t(k,y),y)
            =G(t(k,y),y')/(TG)(t(k,y),y).

The scalar J cancels. By (4) and the saddle condition, t(TU)/U>=t L_t=k. Consequently (11) implies the coefficient recursion inequality for every rank choice within the mass domain:

    B_(k-1)(y')/[k B_k(y)] >= π_i(k,y) exp(-C(1/k+1/m)).      (12)

This is the key coefficient-level estimate. It is not the false inequality that an infimum commutes with the transition sum. Each successor's own saddle was explicitly compared with the current one.

## 5. Adaptive rank process and mass control

Run the discrete Markov chain of rank choices π_i, starting at y_start with k_0 remaining, decreasing k by one each step. Stop if mass falls below m_0/4; all successors of an unstopped state have mass >=m_0/8 for large n, so the preceding saddle definitions and transition estimates apply even at the stop.

We prove that with probability tending to 1, the chain reaches k=0 and

    sum_(steps before k=0) 1/m <= C log n.                    (13)

At each step let q,z,ℓ_i be evaluated at the current saddle. In a bounded range q<=Q, the compact rank comparison from §2 implies the π law differs multiplicatively by 1+O_Q(1/M) from the normalized I interval law. Since ℓ_i is the left endpoint of the circular interval, its expectation is at most the expectation of the continuous truncated exponential displacement plus O_Q(1/M), hence <=1/2+O_Q(1/m). The truncated exponential mean is <=1/2 for q>=0 (it decreases from the uniform mean).

For large q, (2)–(3) give a comparable total rate Wφ and the exponential-law domination with q/M small. In particular E_π ℓ_i<=C_r/q, by integrating ℓ times a density dominated by C q exp(-qℓ/2); equivalently bound the normalized interval sum using (3). Choose a fixed Q sufficiently large that this is <=1/4 for q>=Q. These estimates apply uniformly over all states visited, since m>=m_0/4 and q<=q_max.

We must account for the fact that the saddle changes with the state. At fixed current t, the new weighted cutoff is

    z_fixed'=(k_i+a_(j-1))/(M+a_(j-1)-a_j+A_i a_r)
             = y_i+O_r(1/m),

as in equation (5) of the sharp theorem. At the successor's own saddle t(k-1,y'), the further change in z is O(1/m). Indeed for k>=2, the log-saddle displacement is O(1/k) from §4 and |z_u|<=C S=O(k/m) along that interval by (9)–(10); for k=1, t=O(1/m) and the terminal t'=0 gives the same bound using the bounded x derivative and x~t. Thus, writing z_next for the cutoff at its own saddle,

    z_next-z=ℓ_i-(1-A_i)+O(1/m).

Use the corrected token mass V=m-r z, always within r of m. The exact integer update m'=m+rA_i-1 gives

    V_next-V=r-1-rℓ_i+O(1/m).                                (14)

Its increments are bounded by a fixed constant (m changes by at most r-1 up or 1 down, z in [0,1)). The conditional drift satisfies

    E[ΔV | history] >= -C/m                 for every q,
    E[ΔV | history] >= c>0                 for q>=Q,          (15)

for sufficiently large n: when q<=Q use r-1-r/2>=0, and when q>=Q use Eℓ_i<=1/4 and m large.

Here are explicit probability bounds for (13). During the first phase, stop additionally at the first state whose saddle has q<Q (at k=0 take q=0). Extend the stopped V process by deterministic increments c afterward for the purpose of the following estimate. Up to the stop and in this extension, the conditional drift is at least c and increments are bounded. Subtract the conditional means to get a martingale with bounded differences. For each j>=1, Azuma–Hoeffding bounds the probability that the value at j is below V_0/2+c j/2 by

    exp(-c_1 (m_0+j)^2/j) <= exp(-c_2(m_0+j)),

after adjusting constants since V_0=m_0+O(1). This follows by requiring the martingale deviation to be at least V_0/2+c j/2. Sum over j<=k_0. With probability 1-O(exp(-c_2 m_0)), the lower boundary holds at every step up to and including the stop. On this event the mass stop m<m_0/4 cannot occur. While in the first phase, m>=c_3(m_0+j).

If q first falls below Q at elapsed j and k=k_0-j remaining, (9) gives k<=C_Q m because S(t) is bounded for q<Q. Together with m>=c_3(m_0+j) this implies m>=c_4 k_0, with c_4>0 fixed. If k=0 no further control is needed. Otherwise start a second phase from this state, allowing arbitrary q thereafter. Stop if m<c_4 k_0/2. Until this stop, the global drift in (15) is bounded below by -C'/k_0. Extend by deterministic zero increments after stopping. Over at most k_0 steps the total negative drift is at most C'. By the bounded-difference martingale inequality, the probability of dropping corrected mass from at least c_4 k_0-r to below c_4 k_0/2 at any step is O(k_0 exp(-c_5 k_0)), uniformly conditional on the entrance history. This uses a union bound over the possible stopping steps. In particular the original small-mass stop is absent on the good event. Notice we do not need the adaptive saddle to decrease monotonically, or positive drift in the entire compact region; the second phase starts at mass of order k_0.

On the combined good event, which has probability tending to one, summing 1/m over the first phase is bounded by C sum_(j<=k_0) 1/(m_0+j)=O(log n), and the second contributes O(k_0/k_0)=O(1). This proves (13).

## 6. Coefficient lower bound for every large n

For any path of exactly k_0 steps from y_start, the product of successive factors B_(k-1)(y')/[k B_k(y)] telescopes to 1/[k_0! B_(k_0)(y_start)], since B_0=1. Summing over the good paths and applying (12), (13), and the harmonic bound sum_(k=1)^(k_0)1/k=O(log n) yields

    (T^(k_0)1)(y_start)/k_0!
        >= B_(k_0)(y_start) exp(-C log n) Pr(good)
        >= B_(k_0)(y_start) exp(-C' log n).                  (16)

This direct comparison is the necessary pointwise extraction. It counts every path with its rank-choice multiplicity; no Tauberian regularity or local limit theorem is assumed.

Let t_s=t(k_0,y_start), x_s its internal time. By (9), S(t_s)≍k_0/m_0≍n/p. The asymptotic for S in §3 then gives x_s→∞ and

    (r-1) log x_s = log n - log p + log log n + O(1),          (17)

because log x_s≍log n. The state y_start has p+1 labels of capacity r-1 and one of capacity r. Hence

    P(t_s,y_start)>=(r-1)p log x_s-O_r(p),
    R(t_s,y_start)=O(q+q²/M)=O(log n).

By (5),

    J(t_s)=(D_*-η)(r/2)log² x_s+O(log n).

From the initial state, keep the single ascending prefix of p steps, then all the extensions in (16). With β_n=τ_r^n (T^n1)(y_0)/n!, this gives

    log β_n >= log(k_0!/n!)+ n log τ_r-k_0 log t_s
                         +P(t_s,y_start)+R(t_s,y_start)+J(t_s)-C' log n.

Now log(k_0!/n!)>=-p log n, while n log τ_r-k_0 log t_s=p log τ_r+k_0 log(τ_r/t_s)>=-O(p). The prefix term cancels the leading p log n by (17), leaving a loss at most O(p log log n)=O(log^(3/2)n log log n)=o(log² n). Thus

    liminf log β_n/log² n >= (D_*-η) r/[2(r-1)²].

Let η↓0. The coefficient upper bound of the sharp singularity theorem gives the matching limsup A_r. Since b_(n+1)=τ_r β_n/(n+1), the shift and polynomial factor change log by only O(log n). This proves (1).

## 7. Scope and review obligations

The pointwise lower proof uses no finite computation. Its starting lemmas are the exact ordered-state transition, the uniform sharp generator expansion and exponential-law domination of the preceding manuscript, and the compact comparison. The final upper bound still depends on that manuscript's global small-state supersolution. The new steps are the all-time convex saddle estimate, comparison of neighboring saddles, and the adaptive corrected-mass drift argument. Independent reviewers should check these and the prior manuscript together.

This establishes the leading log-squared correction in the coefficients for every n. A sharper asymptotic may contain log n log log n, log n, or lower-order terms; no claim about those is made. Neither (1) nor the singularity theorem alone implies convergence of successive normalized ratios. The original source and preliminary priority search remain as in the dossier; no additional verified original count.
