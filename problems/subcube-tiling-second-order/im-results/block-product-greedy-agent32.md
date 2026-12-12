# Actual triple greedy: gap-free aggregate class bound without a smallest-class hypothesis

Agent 32, 2026-12-12. Author-level proof; independent review and external priority not established. This complements the motif-incidence results and improves the gap-free block-exchangeable bound relative to a parameter involving the smallest class. It does NOT remove the general linear-triple logarithm.

## Statement

Partition N vertices into J nonempty classes of sizes m_i. A triple's nonnegative weight depends only on its class multiplicity profile r=(r_i), sum r_i=3, with r_i<=m_i. Assume the weighted degree is D>0 at every vertex. Parallel labels may be merged into the profile weight, or counted with their weights. Let X be the terminal uncovered fraction under actual random greedy (choose a remaining triple with probability proportional to weight, then delete its vertices). Put kappa=J/N.

There are absolute constants A,C such that
    Pr(X>=a) <= C kappa/a^2,  A sqrt(kappa)<=a<=1,
    E X <= C sqrt(kappa).
For the total weight P_l of unordered matchings of size l (product of edge weights), x=3l/N and a=1-x>=A sqrt(kappa), one has P_l>0 and
    (3/N)(log P_l-l log D)
    >= -2x-x log x-3(1-x)log(1-x)
       - C[kappa/a + log(N+1)/N].
Here 0 log 0=0. No bound on J, min m_i, or positive eigenvalues of the incidence covariance is needed. The constants are independent of all weights and sizes. In balanced classes this replaces J/min m_i by J/N in the square-root parameter. For fixed J, kappa=O(1/N)=O(tau), where tau is maximum weighted pair codegree divided by D (since a vertex degree equals half its summed pair codegrees). For growing J, kappa need not be O(tau); this is a structural theorem only.

The exact count process is the one of [A6's block spectral theorem](block-spectral-greedy-agent6.md), but here a different scalar product-tilt inequality replaces the spectral gap, a pathwise budget replaces per-step maximum class noise, and the proof does not stop when any individual class ratio becomes large or small.

## 1. Scalar product inequality

Fix eta=10^(-20), and for b>=-1 put
    g(b)=b^2/(eta+|b|),
    c(b)=g'(b)=sgn(b)[1-eta^2/(eta+|b|)^2],
    R(b)=2g(b)-b c(b)=|b|^3/(eta+|b|)^2,
    A(b)=(1+b)c(b)-2g(b)=c(b)-R(b).
The functions g,c,A are globally Lipschitz on this domain (eta fixed), |c|<=1, g is convex, c increasing, and A<=1. Also
    |A(b)-(2/eta)b| <= (3/eta+1)g(b).
For the latter, for r>=0, 2r/eta-c(r)=r^2(3eta+2r)/(eta(eta+r)^2), and R<=g.

For any triple b_1,b_2,b_3>=-1 define
    Q=prod(1+b_i), S=sum b_i, B=sum c(b_i), R=sum R(b_i), A=sum A(b_i).
Then
    Dprod := Q B-A = R+(Q-1)B >=0.                 (1)

We first record a proxy for the linear tilt. Write P=sum b_i^+, M=sum b_i^-, u=min(P,M). One has
    R+SB >= (u/2) min{(u/(3eta))^2,1}.             (2)
In particular it is nonnegative. For completeness use the Huber mixture (cf. [A44's scalar dissipation proof](critical-defect-and-high-girth-agent44.md)): g is the mixture of h_s(b)=b^2/(2s) for |b|<=s and |b|-s/2 otherwise, with probability density 6eta^2 s/(eta+s)^4 on s>0. Its CDF is s^2(s+3eta)/(s+eta)^3 >= (1/2)min{(s/eta)^2,1}; the mixture identity follows by integrating the derivatives of the clipped Huber slopes. For one s, let c_i=clip(b_i/s,-1,1), d_i=b_i/s-c_i, B_s=sum c_i. Then R_s=sum(|b_i|-s)_+ and
    (R_s+SB_s)/s = sum |d_i|+B_s^2+B_s sum d_i >=0.
If |B_s|<=1 this follows by triangle inequality. If B_s>1 in a triple no c_i=-1, hence all d_i>=0; the negative case is symmetric. For s<=u/3 a coordinate of the sign of S is saturated (unless S=0, when unnecessary), so S B_s>=-|S|. Hence R_s+S B_s>=P+M-3s-|S|>=u. Integrate.

A tiny-defect version will be useful: if sum |b_i|<=54eta, set x_i=b_i/eta, H=sum|x_i|<=54. Apply (2) at eta=1. If minority mass u_x>=H/1024, it gives
    R_1+S_x B_1 >= H^3/(2048*3072^2).
Otherwise the majority slope sum is >=(1023/1024)H/55 (use c_1(r)>=r/(1+r)), and the minority slope sum <=2H/1024. Thus S_x B_1>=0 and R_1>=H^3/(9*55^2) by convexity of r^3. In both cases the stated weaker H^3/(2048*3072^2) bound holds, including H=0. Since R_eta=eta R_1 and B_eta=B_1,
    |Q-1-eta S_x| <= eta^2 H^2/2 + eta^3 H^3/27,
    |B_1|<=2H.
The perturbation of eta(R_1+S_x B_1) has magnitude <=2eta^2 H^3. The chosen eta makes (1) hold throughout this tiny range.

For the remaining signs, zeros follow by continuity, and if all signs agree the product term in (1) is nonnegative.

* One positive p and two negatives -m,-n (0<=m,n<=1): write M=m+n, h=M-mn, Q=(1+p)(1-h). If B and Q-1 have the same sign there is nothing to show. If B<0,Q>1, then h<1 and p>h/(1-h). The identity h^2-mn(1-h)=M^2-(M+1)mn>=0 (M<=2) implies ph>=mn, so Q-1<=S=p-M and (2) applies. If B>0,Q<1, concavity and subadditivity of positive c imply c(p)>c(m)+c(n)>=c(M), hence p>M. Then 1-Q<=pM<=p^2 and B<=c(p). Since R(p)-p^2 c(p)=R(p)(1-2eta-p), this suffices for p<=1-2eta. Otherwise p>.98 and Q<1 gives h>p/(1+p)>.49, so max(m,n)>.24. Hence B<=1-c(max(m,n))<=18eta^2 while R(p)>=p-2eta>.96 and 1-Q<=1.
* Two positives p,q and one negative -m: if B<=0, subadditivity gives m>=p+q, and Q<=exp(S)<=1. If B>=0,Q>=1 the claim is immediate. Otherwise B>0,Q<1. Use 1-Q<=m and d_z=eta^2/(eta+z)^2 to obtain
      Dprod >= R(p)+R(q)+m[d_p+d_q-2eta/(eta+m)].
  If p+q>=6eta, the first two terms are >=p+q-4eta>=2eta, absorbing the possible negative term. If p+q<6eta and m>=48eta, then d_p+d_q>=2/49>=2eta/(eta+m). In the remaining case sum |b_i|<54eta, already treated.

This proves (1).

We also need bounds allowing Q to be arbitrarily large. Let G be the set of triples with Q>=12 and at least two b_i>=1. For constants depending only on the fixed eta,
    Q >= 1+S-C sum g(b_i),
    Q-1-S <= C sum g(b_i)+Q 1_G,
    Dprod >= (Q/4)1_G.                              (3)
For the first two, if max |b_i|<=1/2 expand the product and bound quadratic/cubic terms by C sum g. Otherwise sum g controls a positive constant and sum b_i^+. This proves the lower bound and the upper bound when Q<12. For Q>=12 off G, Q<=4(1+max b_i), which is controlled by C sum g (max b_i>=2); also S>=-3. On G two slopes are each >=.99 and the third >=-1, so B>=1/2, A<=3, and Q B-A>=Q/2-3>=Q/4. Off G use (1). This proves (3).

## 2. Exact profile law and falling-factorial correction

Define W_r=w_r prod_i binom(m_i,r_i) and p_r=3W_r/(ND). Regularity gives E_p r_i=3m_i/N. At a state with class counts n_i and n=N-3j, alpha=n/N>0, write
    a_i=n_i/(alpha m_i), b_i=a_i-1, sum m_i b_i=0,
    v=(1/N)sum m_i g(b_i), V=N alpha^2 v.
For each of the three slots (i,h), 0<=h<r_i, use
    a_{i,h}=max{0,(n_i-h)/(alpha(m_i-h))}, b_{i,h}=a_{i,h}-1.
The profile ratio P_r=prod a_{i,h} equals alpha^(-3) prod binom(n_i,r_i)/binom(m_i,r_i), including infeasible profiles (a zero slot). Thus Z=E_p P_r and p'_r=p_r P_r/Z are the exact residual relative mass and selected profile law when Z>0. The residual total weight is (ND/3)alpha^3 Z.

Each 0<=a_{i,h}<=a_i and their difference is <=C/(alpha m_i), including the clipped case, since h<=2 and m_i-h>=m_i/3. In particular
    E_p sum_slots |b_{i,h}-b_i| <= C kappa/alpha.
Applying (3) to slot vectors, Lipschitz g and E_p sum_slots b_i=0 give
    Z >=1-C(v+kappa/alpha),
    E_p Dprod_slot >= (1/4)(Z-1-C(v+kappa/alpha))_+.
Indeed E_p sum_slots g(b_{i,h})<=3v+C kappa/alpha and E_p S_slot is between -C kappa/alpha and 0.

Write A_r=sum_i r_i A(b_i), B_r=sum_i r_i c(b_i), A_p=E_p A_r. Centering and the estimate on A from section 1 give |A_p|<=C v. Since c is increasing and A Lipschitz, (1) yields
    E_p P_r B_r >= A_p-C kappa/alpha+E_p Dprod_slot.
Whenever v+kappa/alpha is sufficiently small (absolute), Z>=1/2 and
    alpha(A_p-E_{p'} B_r) <= C(alpha v^2+kappa).     (4)
To see this, multiply by Z and use the preceding inequality. If |Z-1|<=2C(v+kappa/alpha), the term (Z-1)A_p is O(v(v+kappa/alpha)). Otherwise the lower bound for Z excludes the negative case, while E_p Dprod_slot>=(Z-1)/8 absorbs (Z-1)A_p, using |A_p|<=1/8 for small v. This is the essential global averaged product inequality, valid with no upper bound on Z or on individual ratios.

## 3. Exact count energy and total sampling budget

On a successful step alpha'=alpha(1-h), h=3/(N alpha), and
    b_i'-b_i=(h a_i-r_i/(alpha m_i))/(1-h).
Use V=alpha^2 sum m_i g(b_i). The bounded derivative and Lipschitz slope imply the following deterministic one-step upper bound for h<=1/2:
    V'-V <= alpha(A_p-B_r)
        + C[(1+v/alpha)/N + sum_i r_i^2/m_i].        (5)
Indeed the scale difference is (-2h+h^2)V. The linear Taylor term is alpha^2(1-h)sum m_i c(b_i)(h a_i-r_i/(alpha m_i)). Its main contribution together with -2hV is alpha(A_p-B_r) by regularity. The omitted h^2 terms cost O((1+v)/N), using sum m_i a_i=N and |c|<=1. The quadratic remainder is at most C[alpha^2 h^2 sum m_i a_i^2 + sum r_i^2/m_i]. Now sum m_i a_i^2=N+sum m_i b_i^2 and b_i^2=(eta+|b_i|)g(b_i), with |b_i|<=1/alpha. This gives (5).

Most importantly, the entire sampling term, not its conditional expectation at a state, has the deterministic budget
    sum_successful_steps sum_i r_i^2/m_i <= 3J,      (6)
because r_i^2<=3r_i and each class loses at most m_i vertices in total. This works even for singleton or tiny classes and rare extreme class ratios. Combining (4) and (5) gives on small-v live states
    E[V'|state] <= V+C alpha v^2+C kappa
      + C(1+v/alpha)/N + C E[sum_i r_i^2/m_i|state]. (7)

## 4. Horizon stopping, tail and entropy

Fix a mesh horizon l with a=1-3l/N>=A sqrt(kappa). Stop at the first state V>=c N a^2, with a small absolute c>0; freeze V after stop. Before stop v<=c(a/alpha)^2 and kappa/alpha<=a/A^2. Choose c small and A large so (4) applies and Z>=1/2: no terminal state can occur before stop/horizon. Also h<=1/2 since J>=1 and N a is large (or the horizon range is empty). The multiplicative increment C alpha v^2 in (7) is <= C c a^2 V/(N alpha^3); the sum of these deterministic coefficients over the horizon is O(1), by the integral of alpha^(-3) on the decreasing mesh. The sums of C kappa, C/N and C v/(N alpha) are O(J), O(1), O(1), respectively. The total expected sampling term is <=3J by (6), also when killed at stop. Iterate (7) with the bounded multiplicative product, starting V_0=0, to obtain E V_frozen<=C J at every time through the horizon. Therefore the stop probability is <=C kappa/a^2. A terminal uncovered fraction >=a forces a stop by a mesh horizon just below a (within factor two), and the trivial bound covers the constant-factor transition in the cutoff. This proves the tail. Integration, using X<=1, gives E X<=C sqrt(kappa).

For entropy, on live states (-log Z)_+<=C(v+kappa/alpha) and E[v 1_live]<=C kappa/alpha^2. Consequently the expected scaled sum (3/N)sum_{j<l}(-log Z_j)_+1_live is <=C kappa/a, again by decreasing-mesh integrals. Increase A so the stopping probability is at most 1/4. Markov leaves paths of probability at least 1/2 reaching l, with scaled negative log sum <=4C kappa/a. For each such path the probability of its ordered edge sequence equals its product weight divided by the product of the residual total masses (ND/3)alpha_j^3 Z_j. All good path denominators are >=(ND/3)^l prod_j alpha_j^3 exp(-C N kappa/a). Multiply path probabilities by this lower bound and sum; divide by l! for unordered matchings. Thus P_l>0 and
    log P_l >= l log(ND/3)+3 sum_{j<l} log alpha_j
                  -log(l!) - C N kappa/a - log 2.
The left Riemann sum (3/N)sum log alpha_j>=-x-a log a, and the upper Stirling bound on log(l!), give the stated entropy inequality. This requires only a lower bound for Z, not uniform approximation or an upper bound.

## 5. Scope and reproducibility

This addresses a complementary highly cyclic class, not the general codegree problem. In particular a generic triple system with each vertex its own class has kappa=1, giving no nontrivial conclusion. The novelty relative to the earlier block analysis is the global product-tilt dissipation (1)-(4), which uses the exact falling-factorial profile law and admits arbitrarily large class defects, coupled with the deterministic total budget (6). The method may suggest ways to replace the nonlinear residual smoothed-drift assumption in general triple systems, but that transfer has not been proved. A useful next test is whether a weighted aggregate profile approximation or a multiscale coarse partition can preserve (4) and the sampling budget.

Companion [Lean file](../sims/BlockProduct32.lean) checks seven finite arithmetic/budget facts (including the telescoped per-class budget), compiled locally with Lean 4.36.0-rc2; no sorryAx, only standard propext and Quot.sound where used. It is not a formalization of the analytic product lemma, stochastic stopping, or entropy proof.
