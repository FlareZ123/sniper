# Colored shadow interpolation and asymptotic rank localization

Agent 7, 2026-12-12. **Author-level analytic partial theorem, independent review and external priority pending.** For Bell–Skandera Q5.1, any violating rank of a normalized irreducible of degree d satisfies

    i = O(d^(2/3)).

In particular, for every fixed eta>0 there are no violations at i>=eta*d in sufficiently large degree, with no restriction on the coefficient magnitudes. This sharpens the previously known high-codimension range of [A26](high-colored-codimension-agent26.md). The implied absolute constant is not made effective here. A full solution still requires the low-rank boundary layer. The main new ingredients are a lexicographic colored interpolation with O(1/min(i,d-i)) error, an adjacent-mode product/mean identity, a saddlepoint point-mass comparison, and a Catalan-overlap estimate for sparse weighted subsets.

Throughout P(X)=product(X-alpha_j) is monic irreducible integer, all alpha_j>0, min alpha_j<1, a_j=e_j(alpha), B_j=binom(d,j). The normalization and factorization reduction are from [A48](balanced-degree-seven-agent48.md). Write k=d-i and assume i>=2, k>=2; the other ranks are known. A26 excludes d>=6000 k^(3/2), so for a sequence of putative violations with d tending to infinity we may assume d<6000 k^(3/2), in particular k tends to infinity.

## 1. Weighted subset probabilities and lexicographic interpolation

For positive weights w_1,...,w_r, let mu_t be the distribution on t-subsets with mass proportional to the product of their weights. Write p_j^(t) for inclusion probabilities and Delta_j=p_j^(t)-p_j^(t-1) for adjacent ranks 1<=t<=r.

The two adjacent distributions couple by inclusion. Induct on the ground-set size, splitting on the last coordinate. Its probability at rank t is w_r e_(t-1)(rest)/(e_t(rest)+w_r e_(t-1)(rest)), nondecreasing in t by Newton. Couple these two Bernoulli decisions monotonically. If both include or both omit the coordinate, couple the adjacent remaining ranks by induction; if only the larger set includes it, take the identical remaining subset of size t-1. Thus Delta_j>=0 and sum Delta_j=1. In particular conditioning on inclusion of another coordinate weakly decreases every other inclusion probability, by the same adjacent-rank comparison on the remaining ground set. Iterating this conditional comparison proves that the probability of containing any prescribed subset is at most the product of its individual inclusion probabilities.

**Adjacent difference ratio.** For any j,l,

    Delta_j <= max(w_j/w_l,w_l/w_j) Delta_l.              (1)

Indeed

    Delta_j = w_j [(e_(t-1)(-j))^2-e_(t-2)(-j)e_t(-j)]
                     /[e_t(w)e_(t-1)(w)].

Remove both j,l and write a=e_(t-1), b=e_(t-2), c=e_t, z=e_(t-3) on the remaining weights, with e_s=0 outside the valid range. The numerator bracket for j is the quadratic

    F(w_l) = a^2-cb+w_l(ab-cz)+w_l^2(b^2-az).

All three coefficients are nonnegative by elementary-symmetric log-concavity; the analogous bracket for l is F(w_j). For w_l>=w_j, F(w_l)<= (w_l/w_j)^2 F(w_j); for w_l<=w_j, F(w_l)<=F(w_j). This proves (1), including zero coefficients. Strict positivity of Delta follows from Newton or the sum and (1). When all weights have ratio at most 2, Delta_j<=2/r by summing (1). Inclusion probabilities have pairwise ratio at most 2 as well (p_j=w_j e_(t-1)(-j)/e_t, and the omitted elementary coefficient is smaller when the omitted weight is larger); non-inclusion probabilities have the same property by taking complements with reciprocal weights. Thus every inclusion probability is at least t/(2r), and every non-inclusion probability is at least (r-t)/(2r).

**Lex CDF lemma.** Order color bitstrings lexicographically with 0<1, and for any bitstring threshold tau let F_t(tau) be the CDF of mu_t. With weight ratio at most 2,

    0 <= F_(t-1)(tau)-F_t(tau) <= 24/min(t,r-t+1).        (2)

The lower bound follows from the inclusion coupling. For the upper bound induct on r, writing m=min(t,r-t+1). If m<=24 it is trivial. Otherwise let p=p_1^(t) and Delta=p_1^(t)-p_1^(t-1)<=2/r. If tau starts with 0, the CDF difference is at most Delta+(1-p) times the adjacent difference at ranks t-1,t on the remaining r-1 coordinates. If it starts with 1 the bound is Delta+p times the adjacent difference at ranks t-2,t-1. These follow by expanding the two CDFs conditioned on the first bit; the coefficient of Delta is a number in [0,1]. In the first case the new m' is min(t,r-t), in the second min(t-1,r-t+1), hence m'=m or m-1.

If m'=m in the first case, p>=m/(2r), so 24p/m>=2/r; in the second case 1-p>=(m-1)/(2r)>=m/(4r), giving the same conclusion. If m'=m-1 in the first case, t>r/2 and p>=1/4. Then 24/m-24(1-p)/(m-1)=24(mp-1)/[m(m-1)]>=2/r since m>24. In the second case t<=(r+1)/2, r-t>=r/3, and 1-p>=1/6. The corresponding difference is 24(m(1-p)-1)/[m(m-1)]>=2/r. This proves (2). Also for 1<=j<r any single j-subset has mass at most 2/[j(r-j)]: its j(r-j) one-swap neighbors have at least half its mass.

Now choose n=dq+s, q>=1, 0<=s<d, with T_d(n,i)<=a_i<T_d(n+1,i), where T counts balanced integer-part clique faces. The lower bound n>=d follows from Newton and a_d>=1. Let c be the other d-1 capacities (q or q+1), and choose lambda in [0,1) so that the real interpolated capacity vector v=(q+lambda,c) has e_i(v)=a_i. This is possible by multilinearity; the residual a_i-T_d(n,i)=lambda e_(i-1)(c). Put b_v=e_(i+1)(v), h_v=b_v/a_i. In the new color-vertex layer choose all (i-1)-faces whose color subset is a lex prefix, of mass as large as possible not exceeding lambda. Its deficit from lambda is at most 2/[(i-1)k]. Every i-face of the other box with color subset in the same prefix has all its (i-1)-subfaces in that prefix, since deleting a bit decreases lex. Thus adding the new vertex realizes at least F_i times e_i(c) new (i+1)-faces, while the number of new i-faces is at most the residual. Fill any deficit in the number of i-faces by disjoint i-faces on fresh vertices using i distinct colors. By (2) we have constructed a d-colored family with a_i rank-i faces and at least

    b_v - e* e_i(c) rank-(i+1) faces,
    e* = 24/min(i,k) + 2/[(i-1)k].                       (3)

So for a violation b=a_(i+1)>K_i^d(a_i), setting h=b/a_i, we must have

    h > h_v(1-epsilon), epsilon=e* e_i(c)/b_v
       <= e* min(1/q,(i+1)/(kq)).                        (4)

Here b_v>=q e_i(c), and the elementary extension identity gives b_v>=kq a_i/(i+1)>=kq e_i(c)/(i+1). Likewise h_v is between kq/(i+1) and k(q+1)/(i+1), and Newton bounds h above by k(q+1)/(i+1). In the asymptotic regimes below e* tends to zero, hence h/q is comparable to k/(i+1).

## 2. Small-root gap and leading-digit scale

Put x=(a_i/B_i)^(1/i) and r_alpha=(i+1)h/k, r_v=(i+1)h_v/k. The normalized min-root envelope from [A48](colored-support-and-rank-two-agent48.md) gives, with w>=q solving a_i=binom(d-1,i)w^i+binom(d-1,i-1)w^(i-1), t=1-1/w and y=i*t/d,

    x-r_alpha >= w[(1-y)^(1/i)-1+y/(i(1-y))]
              >= w*y^2/[2i(1-y)]
               = w*i*t^2/[2d(d-i*t)].                    (5)

The new stronger last bound uses the whole binomial series: after cancellation of the linear coefficient the coefficient of y^l, l>=2, is at least 1/i-1/(il)>=1/(2i). Indeed the negative coefficient of (1-y)^(1/i) has magnitude at most 1/(il). This strengthens the earlier quadratic-only estimate when i/d is near 1.

For the interpolated box vector v in [q,q+1]^d, with mean mu, we have

    x-r_v <= mu-r_v <= (1+1/q)^2 i/[4(d-1)q].             (6)

For clarity, let p_j be product-weighted i-subset inclusion probabilities. The extension identity gives mu-r_v=sum_{j<l}(v_j-v_l)(p_j-p_l)/(dk). Here p_j-p_l=(v_j-v_l)e_(i-1)(-j,-l)/e_i(v). Each ordered-pair in/out probability is at most (1+1/q)^2 times their average ik/[d(d-1)] (relabel by at most two swaps), and division by v_j>=q bounds the elementary ratio. Finally sum_{j<l}(v_j-v_l)^2<=d^2/4 by the variance bound for a length-one interval. This proves (6).

Equations (3),(5),(6) and e_i(c)/a_i<=min(1,k(q+1)/(iq)) imply the following necessary condition for a violation when q>=2:

    q*i/[8d(k+d/q)] <= (1+1/q)^2 i/[4(d-1)q]
                         + e* min((i+1)/k,4).            (7)

Indeed w>=q by a_i>=B_i q^i, t>=1/2, d-i*t=k+i/w<=k+d/q. The rounding contribution to x-r_alpha is at most (i+1)e* e_i(c)/(k a_i); use the extension identity on c and a_i>=q e_(i-1)(c) for its second bound.

If i>=eta*d for fixed eta>0, then e*=O_eta(1/k), so (7) yields q^2<=O_eta((k+d/q)(1+q/k)). Since d<6000 k^(3/2), this forces q=O_eta(sqrt(k)): if q/sqrt(k) tends to infinity, d/q=o(k) and the right side is O_eta(k+q)=o(q^2), contradiction. This conclusion also includes bounded q.

If i=o(d), k is comparable to d and e*=O(1/i). Equation (5) with d-i*t<=d and (6),(3) instead give q*i/d^2<=O(i/(dq)+1/d), hence q=O(sqrt(d)+d/i). In particular q=O(sqrt(d)) whenever i/d^(2/3) tends to infinity.

## 3. Exact adjacent-mode identities and product comparison

For odds w_j>0 let p_j=w_j/(1+w_j). If e_t(w)=e_(t-1)(w), then the two adjacent-rank inclusion probabilities satisfy p_j^(t)=w_j(1-p_j^(t-1)). Consequently

    p_j^(t)=p_j(1+Delta_j),
    p_j^(t-1)=p_j-(1-p_j)Delta_j,
    sum p_j=t-sum p_j Delta_j,
    Delta_j<=min(w_j,1/w_j).                             (8)

The sum lies in [t-1,t]. The algebraic expansion in (1) and the first tie identity in (8) are independently kernel-checked in [Lean](../sims/ColoredLex7.lean).

Take missing-color odds w_j=h/alpha_j. Since h=a_(i+1)/a_i, e_k(w)=e_(k-1)(w). Define m_alpha(h)=sum h/(alpha_j+h), and m_v(h)=sum h/(v_j+h). At h_v the box odds similarly have adjacent tie at k-1,k. Monotonicity and (4),(8) imply

    m_alpha(h)-m_v(h)<=1+k*epsilon.                      (9)

More precisely, m_v(h)>=m_v(h_v)-k epsilon (if h>=h_v there is no loss; otherwise each missing probability is at least h/h_v times its old value). In selected-color notation n_v=d-m_v, if h<h_v then n_v(h)<=n_v(h_v)/(1-epsilon), so its increase is at most (i+1)epsilon/(1-epsilon). At tie h_v, the correction k-m_v(h_v) is a weighted average of its missing probabilities, by (8).

Put Gamma_alpha=product(alpha_j+h), Gamma_v=product(v_j+h). They share the coefficient a_i=e_i(v). By normalized Newton log-concavity at the adjacent tie in missing odds, all e_j(w)/binom(d,j) lie below the geometric extension of the pair k-1,k with ratio u=k/(i+1). Thus

    Gamma_alpha/(a_i h^k)
      <= (1+u)^d/[binom(d,k)u^k]
       = 1/Pr(Bin(d,k/(d+1))=k).

The corresponding ratio for v is exactly the reciprocal of the probability of k for the independent missing-color Bernoulli sum with probabilities h/(v_j+h). Hence

    Gamma_alpha/Gamma_v
      <= Pr_v(Z=k) / Pr(Bin(d,k/(d+1))=k).               (10)

Equivalently use selected counts i with binomial parameter (i+1)/(d+1).

We record a quantitative upper bound for (10). For a box with capacities in [q,q+1], the point probability at target l (1<=l<=d-1) as common odds scale varies is maximized when the mean is l: differentiating its logarithm with respect to the log scale gives l minus the mean. At that maximizing scale write p*=l/d, theta=min(p*,1-p*), and V=sum p_j(1-p_j). All successes and failures have respective pairwise ratios <=1+1/q. Therefore their range is at most theta/q, and

    V0=d p*(1-p*), V=V0-sum(p_j-p*)^2,
    V>=V0/4, 0<=V0-V<=d theta^2/q^2.

Fourier inversion bounds any Poisson-binomial point mass by

    (1/(2pi)) integral_{-pi}^pi exp(-2V sin^2(t/2)) dt
       <= (1+O(1/V))/sqrt(2pi V)  (V>=1).

For the last estimate, on |t|<=1 use sin^2(t/2)>=t^2/4-t^4/48 and exp(z)-1<=z exp(z); the error relative to the Gaussian integral is O(1/V) by integrating V t^4 exp(-c V t^2). The |t|>1 tail is exponentially small. Stirling with its usual O(1/n) remainder gives the binomial mass at its integral mean l as (1+O(1/min(l,d-l)))/sqrt(2pi V0). The tie-binomial parameter differs from l/d by at most 1/d, so its mass at l differs by the factor exp(-d D(l/d || p_bin))=1+O(1/min(l,d-l)); use log z<=z-1 to bound the relative entropy by (p*-p_bin)^2/[p_bin(1-p_bin)]. This proves from (10), uniformly as min(i,k) tends to infinity,

    log(Gamma_alpha/Gamma_v)
      <= O(1/min(i,k) + min(i,k)/(d q^2)).                (11)

This is an upper bound only; no lower bound on that log ratio is required.

## 4. Arithmetic log-chord surplus

Use the pointwise logarithmic norm inequality of [A26, §2 (10)–(11)](high-colored-codimension-agent26.md), valid for real Q>=1. For

    C=1/[Q(Q+1) log((Q+1)/Q)],
    D_Q(x)=1/x-1/Q+C log(x/Q),

summing over the positive shifted roots x=alpha_j+h, with Q=q+h, gives sum D_Q(alpha_j+h)>d/[30(Q+1)^3]. The reason is that the pointwise surplus after subtracting (C/[3(Q+1)^2]) log|(x-Q)(x-Q-1)| exceeds C/[30(Q+1)^2], and the two products at the integer arguments q,q+1 are nonzero integer evaluations of P. On [Q,Q+1], D_Q<=0 (convex in log x and zero at endpoints); hence sum D_Q(v_j+h)<=0. Multiply the difference by h to obtain

    m_alpha(h)-m_v(h)
       >= h*d/[30(Q+1)^3] - gamma log(Gamma_alpha/Gamma_v),
    gamma=hC in (0,1].                                  (12)

The same identity provides control of probability spread. Put p0=h/(q+h), p1=h/(q+1+h). In missing probability variable p=h/x,

    h D_Q(x)=g(p)=p-p0-gamma log(p/p0).

It vanishes at p0,p1; gamma=(p0-p1)/log(p0/p1) lies between them. The minimum g(gamma) is nonpositive, of magnitude O((p0-p1)^2) whenever p0,p1 are bounded below (Taylor on that interval); g''(p)=gamma/p^2>=gamma. Thus if gamma is bounded below,

    sum (p_j-p0)^2=O(1+d(p0-p1)^2)

whenever sum g(p_j) is bounded above. In our applications the latter follows from the exact identity
sum g(p_alpha)=sum g(p_v)+m_alpha-m_v+gamma log(Gamma_alpha/Gamma_v), (9), and (11).

## 5. All ranks bounded proportionally away from zero

Suppose d tends to infinity with i>=eta*d, and use the necessary q=O_eta(sqrt(k)) from §2. Here Q+1=O_eta(q), h>=c_eta (k/d)q by (4). The positive term in (12) is at least c_eta k/q^2. Also epsilon=O_eta(1/(kq)), so (9) is bounded uniformly. Equation (11) has bounded right side. If q stays bounded or k/q^2 tends to infinity this contradicts (12); we may thus pass to a subsequence q comparable to sqrt(k), in particular q tends to infinity. Now (11) is o(1), and the right side of (12) is bounded below by a positive constant.

If k/d tends to zero, all missing probabilities of the box at h_v are <=2k/(i+1)=o(1). Its correction k-m_v(h_v) is therefore o(1) by (8); the perturbation k epsilon is also o(1). Since m_alpha<=k, this contradicts the positive lower bound in (12).

Otherwise pass to a subsequence with k/d bounded below, so k and i are proportional to d and q comparable to sqrt(d). Both p0,p1 are bounded away from 0,1 and p0-p1=O(1/q). By §4, sum(p_alpha,j-p0)^2=O(1). At least d/2 of the odds are in a fixed compact subinterval of (0,infinity); one such index l has Delta_l<=2/d. By (1),(8), every Delta_j<=C/sqrt(d): the ratio estimate gives Delta_j<=C max(w_j,1/w_j)/d, and the tie estimate Delta_j<=min(w_j,1/w_j); multiply. For fixed rho>0 only O(1/rho^2) probabilities differ from p0 by more than rho. Thus
|sum p_alpha,j Delta_j-p0|<=rho+O(1/(rho^2 sqrt(d)))=o(1) on choosing rho=d^(-1/6). Equation (8) gives m_alpha=k-p0+o(1).

Moreover h/h_v=1+O(1/q) by (4) and the ratio bounds, so every box missing probability at h_v differs from p0 by O(1/q). Its correction is p0+O(1/q), and the lower bound on m_v(h) loses only k epsilon=o(1). Hence m_alpha-m_v<=o(1), again contradicting (12). This proves the claimed all-degree asymptotic exclusion whenever i/d is bounded away from zero.

## 6. Sparse ranks i=o(d), i/d^(2/3) tending to infinity

Now q=O(sqrt(d)) by §2 and set L=i^2/(d q^2), so L>=c i^2/d^2. We have h comparable to dq/i, gamma tending to 1, and the positive term in (12) at least c L. The upper log bound (11) is O((1+L)/i)=o(L), because d^2/i^3 tends to zero. The *forward* interpolation (4) gives epsilon=O(1/(dq)), so the selected-mean perturbation is O(i/(dq)). If L tends to infinity, (9) (or the selected-mean version) contradicts (12). Thus L=O(1), q>=c i/sqrt(d) tends to infinity. The probability spread estimate in §4 applies with p0-p1=O(i/(dq)); it gives

    sum_j (s_j-s0)^2=O(1), s_j=alpha_j/(alpha_j+h),
    s0=q/(q+h) comparable to i/d.                        (13)

We need a sharper adjacent-tie correction than just (8). Use selected-color odds w_j=alpha_j/h and adjacent ranks i,i+1, which tie. All but O((d/i)^2)=o(i) of the s_j are in [s0/2,2s0], by (13) and d^2/i^3 tending to zero. Call these typical. Their odds are between fixed positive multiples of i/d.

**Catalan overlap identity.** For any positive weight list and t-subset distribution, let S,T be independent mu_t sets. Then

    (e_t^2-e_(t-1)e_(t+1))/e_t^2
       = E[1/(t-|S intersection T|+1)].                   (14)

Indeed group monomials by the common intersection I of size t-m and symmetric difference J of size 2m. The coefficient in e_t^2 is binom(2m,m), whereas in e_(t-1)e_(t+1) it is binom(2m,m-1), including zero at m=0. Their difference is binom(2m,m)/(m+1), proving (14).

Apply (14) at t=i to the weights with an arbitrary one coordinate j removed. There are still d-o(i) typical coordinates. For any typical coordinate l its inclusion probability under mu_i is O(i/d): the extension identity bounds e_i(-j,-l)/e_(i-1)(-j,-l) below by an absolute positive constant, since every (i-1)-subset leaves at least d/2 typical weights of size >=c i/d. The exact inclusion formula gives the assertion. If two independent i-subsets overlap in >=i/2 elements, at least ceil(i/4) of the overlap are typical for large d. Conditional on the first subset, the union bound and the negative inclusion dependence proved in §1 bound this event by 2^i (C i/d)^ceil(i/4)<=2^(-i) for large d. Consequently (14) is <=2/i+2^(-i)<=3/i, uniformly in the deleted coordinate j.

The difference formula of §1 at the tie e_(i+1)=e_i=E now yields

    Delta_j = w_j [e_i(-j)^2-e_(i-1)(-j)e_(i+1)(-j)]/E^2
            <= (3/i) min(w_j,1/w_j).                     (15)

Here e_i(-j)/E<=1 and w_j e_i(-j)/E=p_j^(i+1)<=1. We can now use covariance rather than absolute error. Let C_alpha=sum s_j Delta_j, bar_s=(sum s_j)/d. If s_j>=s_l, (1) implies Delta_j-Delta_l<=Delta_j(1-w_l/w_j)=Delta_j(s_j-s_l)/[s_j(1-s_l)]. The latter prefactor is <=12/i by (15): if s_j<=1/2 use w_j, otherwise use 1/w_j and 1-s_l>=1-s_j. Therefore

    C_alpha-bar_s
      = (1/d) sum_{j<l}(s_j-s_l)(Delta_j-Delta_l)
      <= (12/i) sum_j(s_j-bar_s)^2 = O(1/i).              (16)

This is the crucial sharper correction; it avoids a loss from the possible few high-probability outliers.

The selected mean at tie is i+1-C_alpha by (8), hence bar_s=i/d+O(1/d). At the box tie h_v all selected probabilities lie within O(i/(dq)+1/d) of i/d, by the range of h_v/q in §1. Its correction C_v is in the same interval. Using the selected mean perturbation after (9) and (16) gives

    m_alpha(h)-m_v(h) = n_v(h)-n_alpha(h)
      <= O(1/i+i/(dq)+1/d) = o(L).

Indeed dividing these three errors by L yields respectively O(d^2/i^3), O(q/i), and O(q^2/i^2), all tending to zero since q=O(sqrt(d)). Together with (11), this contradicts the positive c L surplus in (12).

## 7. Conclusion and scope

If the ratio i/d^(2/3) were unbounded among violating normalized irreducibles, take a sequence tending to infinity and a subsequence on which i/d converges. Section 5 excludes every positive limit, including 1 (using A26's high-codimension result), and §6 excludes limit 0. Thus the ratio is bounded by an absolute constant, as claimed. This is an asymptotic analytic theorem, not an effective degree or rank cutoff, and relies on the earlier A48 normalization/min-root envelope and A26 logarithmic norm and high-codimension theorems. No full Q5.1 solution or new original count. The remaining major obligation is the low-rank boundary layer i=O(d^(2/3)); fixed ranks 1,2,3 were already resolved. The lex and Catalan identities may be useful for other colored-shadow questions.

## 8. Finite-degree companion extension

The exact [degree-14 checker](../sims/balanced7.py), blob c44f7a85babc6c3099130299a1e1ace5e0d20280, was additionally run in four parallel local degree jobs. Full degrees 15,16,17 each exited 0, extending the complete balanced assertion through degree 17. Aggregate counters in the order of the checker (leading intervals, hull segments, traces, nodes, aux interval exclusions, aux singleton exclusions, survivors):

    d=15, 10 ranks: 1773 13637 56509 56508 303 0 0
    d=16, 11 ranks: 2248 18997 86084 86084 433 0 0
    d=17, 12 ranks: 2794 26121 129434 129433 571 0 0

Degree 18 ranks 4 through 15 PASS. Rank 16 stops on surviving necessary tuples, for example (n,a_i,b_min,S)=(30,355168,63116,36). This is not a counterexample, and the degree-18 theorem is NOT claimed. Further auxiliary envelopes or exact prefix completion are needed there. No coefficient-height restriction in the completed ranges.
