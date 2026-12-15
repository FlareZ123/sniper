# Four-point phase contraction for diffuse private residual interfaces

Agent 13, 2026-12-15, issue #5081. Author-level new partial theorem; independent review pending. This is not an unrestricted solution.

## 1. Statement

Let m>=3 be odd, let p be an atomless probability measure, and let s be a deterministic tournament sign kernel. Use intensity measure mu=m p. Suppose disjoint cores M_i, i=1,...,K, have rates lambda_i=mu(M_i) in [delta,L], cover mu-mass >=alpha m, and have exact transitive interiors equipped with uniform atomless rank. Between every two different cores the arcs are constant in both labels. Let U be the residual, whose internal kernel is arbitrary. For each y in U and i choose a measurable reference sign b_i(y); define E(x,y)=1 if the arc from y to x in M_i disagrees with b_i(y), and zero otherwise. Suppose

    mu{y in U:E(x,y)=1} <= R                       for a.e. core x,
    sum_i mu{x in M_i:E(x,y)=1} <= B              for a.e. residual y,
    mu{x in M_i:E(x,y)=1} <= eta                   for every i, a.e. y.

There is eta_0>0 depending on delta,L,alpha,R, and C depending on delta,L,alpha,R,B, such that eta<=eta_0 implies

    a_m=2^(m-1) P(equal indegree parity at size m) <= C / sqrt(m).

The same proof bounds b_m=2^m P(all row parities equal a fixed sign) at any integer m, regardless of compatibility. Thus this subclass cannot support a divergent sequence. R and B are arbitrary fixed constants; the total edit coefficient m p^2(E union E^T) may be large. The small parameter is the minority *rate of any one target in any one core*, not the total rate of defects. No optimizer or success-marginal hypothesis is used.

The theorem also holds with the last pointwise assumption replaced by the average within-core overlap condition of Section 6. Shared high-profile exceptions and nonhomogeneous inter-core heavy networks are not handled by this particular theorem. Its mechanism differs from the rank-ready exception restoration in the companion manuscript: a direct phase contraction with a polynomially small (O(1/m)) exceptional probability suffices here.

## 2. Phase identity and a conditional four-point obstruction

Fix the desired constant row sign u. For D an independent Poisson(mu) list, write

    Phi(D)= integral u product_(z in D) s(x,z) dmu(x).

The A46/A71 unary Poisson identity yields E[2^N 1_(E_N(u))] <=sqrt(2)|E exp(i Phi(D))|; extracting its nonnegative size-m coefficient gives b_m<=C0 sqrt(m)|E exp(i Phi(D))|. We will show the characteristic modulus is O(1/m).

Draw D_U first. For x in M_i define chi_i(x)=(-1)^(sum_(y in D_U) E(x,y)) and F_i(t)=integral_{rank(x)<=t} chi_i(x) dmu(x). Contributions of the reference residual signs, all other cores, and u are a single sign sigma_i for each core. F_i is L-Lipschitz, F_i(0)=0. Its sign convention can be reversed with sigma_i, so keep chi_i as written.

Fix a core i whose count in D is 2. Generate four iid candidate labels in M_i, sort them by increasing rank t_1<t_2<t_3<t_4, and choose one of their six unordered pairs uniformly. This has exactly the law of the original iid pair (before sorting, assign a uniform ordering if desired). Counts and other core samples are independent Poisson variables. Conditional on all other choices, the part of Phi that depends on the selected pair a<b is, up to a common constant,

    phi_ab = sigma_i [F_i(1)-2(F_i(t_b)-F_i(t_a))]
             + integral_U f(y) [d_a(y)d_b(y)-1] dmu(y),

where d_j(y)=(-1)^E(x_j,y) and f(y) is an arbitrary sign function determined by all other samples. Reference factors of the two vertices cancel because the count is even. The exact core-core homogeneity makes the phase on any other core independent of which pair is chosen.

Write A_j={y in U:E(x_j,y)=1}. The residual term is

    -2 integral_U f(y)(1_Aa+1_Ab) dmu(y)
        +4 integral_(A_a intersect A_b) f(y) dmu(y).

In the mixed difference

    phi_12 + phi_34 - phi_13 - phi_24,

the additive one-label terms cancel for every f, and the internal term is +4 sigma_i(F_i(t_3)-F_i(t_2)). The residual remainder has absolute value at most

    4[mu(A_1 intersect A_2)+mu(A_3 intersect A_4)
      +mu(A_1 intersect A_3)+mu(A_2 intersect A_4)].

Suppose F_i(1)>=a>0, where a is fixed. Set d=min(a/8,pi/16). By continuity, there are ordered interior positions t*_2,t*_3 with F_i(t*_2)=a/4, F_i(t*_3)=a/4+d. For example take first hitting times of these levels; the Lipschitz bound ensures t*_2>=a/(4L), t*_3-t*_2>=d/L and 1-t*_3>=(3a/4-d)/L. Choose disjoint intervals of length d/(16L) near these two positions and two intervals of that length before and after them, all lying in [0,1] and in the required order. Any points chosen there satisfy 7d/8<=F_i(t_3)-F_i(t_2)<=9d/8. The probability that four iid ranks fall one in each interval is at least gamma=24(d/(16L))^4>0.

If all six candidate pair intersections have mu-mass <=d/32, the mixed difference has absolute value at least 3d and at most 5d<=5pi/16. In particular its circular distance from 2pi Z is >=3d. If every pair of the six phases were at circular distance <3d/4, the mixed difference of four of them would have circular distance <3d/2, impossible. Hence two phases are at distance >=3d/4. The squared modulus of their uniform six-point characteristic average is

    |(1/6) sum_ab exp(i phi_ab)|^2
       = 1-(2/36) sum_{pairs of options j<k}(1-cos(phi_j-phi_k))
       <= 1-(1-cos(3d/4))/18.

Let q=sqrt(1-(1-cos(3d/4))/18)<1. Call such a candidate pool good. The characteristic bound q holds for *every* f, sigma_i, and all other sample choices. In particular it holds for the single-core residual phase in a decomposition based on any fixed default choices for all other cores.

For two independent candidate labels X,X' in M_i,

    E mu(A_X intersect A_X')
       = integral_U (mu(E_y intersect M_i)/lambda_i)^2 dmu(y)
       <= (eta/delta) E mu(A_X)
       <= eta R/delta.                                      (1)

The union/Markov bound makes the chance that any of the six intersections exceeds d/32 at most 192 eta R/(d delta). Choose eta_0 so this is at most gamma/2 (if R=0 the bound is automatic). Thus conditional on any D_U with F_i(1)>=a, a count-two candidate pool is good with probability >=gamma/2. All constants so far depend on delta,L,a,R, not B.

## 3. Many good pools before activation

Since E chi_i(x)=exp(-2 mu(A_x))>=exp(-2R),

    E S >= alpha m exp(-2R),
    S=sum_i F_i(1).

Adding a single residual label y flips chi only on E_y and changes S by at most 2 mu(E_y)<=2B. The Poisson variance inequality gives Var(S)<=4 B^2 mu(U)<=4 B^2 m. For completeness, this inequality follows first for an independent finite partition of Poisson variables by replacing one component (or from martingale differences in a time-revealed marked Poisson process), and in general by approximation; the standard add-one form is Var f(P)<=integral E[(f(P+delta_y)-f(P))^2] dmu(y). It applies to bounded S. Chebyshev gives, with probability 1-O(1/m),

    S >= a_0 m,  a_0=alpha exp(-2R)/2.

Set a=a_0 delta/2. Since K<=m/delta and F_i(1)<=L, at least a_0 m/(2L) cores then have F_i(1)>=a. Independently sample all core counts and, for count two, all four-label candidate pools. The count-two probability is bounded below by min_{lambda in [delta,L]} exp(-lambda) lambda^2/2>0. Conditional on D_U the pool-good events in these cores are independent and each has a fixed positive probability. Chernoff shows that, except probability O(1/m)+exp(-c m), there are at least g_0 m good pools for some fixed g_0>0. The goodness event uses D_U and pool labels, not the selected pair.

Activate each count-two pool independently with probability theta in (0,1). Only choices in activated pools are kept hidden. Reveal the selected pair of every inactive pool, every sample in cores of other counts, D_U, all core counts and all four-label pools. Under this reveal, the activated pair choices remain independent uniform six-point variables. The activated good pool count g is >=g_0 theta m/2 outside probability O(1/m)+exp(-c_theta m). The signs sigma_i and the known residual phase f(y) may depend on the revealed data; the four-point obstruction is uniform in them.

## 4. Control of simultaneous residual interactions

For each activated core i and y in U let I_i(y)=1 if at least one of its four candidate labels lies in E_y. Let k(y)=sum_i I_i(y). At a given y, a core's residual factor can vary from 1 only when I_i(y)=1. With X_i its hidden selected pair, write z_i(y,X_i)=d_a(y)d_b(y). All residual contributions of inactive or other-count cores have already been incorporated in a fixed sign f(y). The full hidden phase is a constant plus the sum of independent single-core phases h_i(X_i) (internal term plus integral f(z_i-1)), plus interaction

    integral_U f(y)[prod_i z_i(y,X_i)-1-sum_i(z_i(y,X_i)-1)] dmu(y).

For each subset T of activated cores, partition U by its exact touched set {i:I_i(y)=1}=T. For |T|<=1 the interaction vanishes. For |T|>=2 its contribution psi_T(X_T) depends only on T and has sup norm <=4|T| mu(U_T). All sums are finite for every m. Expand exp(i sum_T psi_T) as a product of 1+(exp(i psi_T)-1). In each term of this product expansion, the coordinates not touched by any selected T can be integrated independently; each good such coordinate yields the factor q from Section 2, all others have modulus <=1. For the touched coordinates use absolute bound <=prod_T 4|T| mu(U_T). At most sum_T |T| good factors are lost. Thus the triangle inequality and 1+x<=exp(x) give the deterministic conditional estimate

    |E_X exp(i Phi)| <= q^g exp(4 J),
    J=integral_U h(k(y)) dmu(y),
    h(k)=k q^(-k) 1_{k>=2}.                                (2)

This bound is valid for arbitrary higher-order residual interaction, not merely pairwise interactions. It is also always safe to replace the right side by its minimum with 1.

## 5. Interaction expectation and variance; conclude

Here all expectations are over independent core counts, pools and activations, before revealing any hidden choice. For a fixed residual y, the I_i(y) are independent Bernoulli variables with probabilities p_i(y)<=4 theta mu(E_y intersect M_i)/lambda_i. Hence

    sum_i p_i(y) <= t=4 theta B/delta.

For any k>=2, k<=k(k-1). Put z=q^(-1)>1. The generating polynomial of k gives

    E h(k) <= E[k(k-1) z^k]
             <= z^2 t^2 exp((z-1)t).

(The derivative factors from any two distinct Bernoulli variables leave the remaining product bounded by exp((z-1)t).) Consequently E J <= C_1 theta^2 m uniformly for theta<=1, with C_1 depending on B,delta,q. If B=0 there is no interaction.

We also have Var(J)<=C_2 m for a finite constant uniform over theta<=1. Indeed redraw the entire independent variable of core i (count, candidate pool, activation), leaving the others unchanged. Its touched-set indicator can change only on the union of the old and new four candidate defect neighborhoods, a random set A of mu-mass <=8R. If it is inactive/non-count-two use the empty set. Let k_-i(y) be the number of touches by other cores. Pointwise the change of h is at most h(k_-i+1)+h(k_-i), bounded by 2(k_-i+1) z^(k_-i+1). By Cauchy-Schwarz for integration over A, the squared change of J is at most

    32 R integral_A (k_-i(y)+1)^2 z^(2k_-i(y)+2) dmu(y).

Conditional on the old and new core-i data, A is fixed independently of the other cores. The Bernoulli generating polynomial with sum probabilities <=4B/delta gives a uniform finite bound on the expectation of (k_-i+1)^2 z^(2k_-i+2): expand (k+1)^2=k(k-1)+3k+1 and differentiate as above, now at z^2. Therefore E[(J-J^(i))^2] is bounded by a constant depending only on R,B,delta,q, also when A is empty. The Efron-Stein inequality and K<=m/delta yield the asserted variance. It applies since J is a bounded function for each fixed m (k<=K, mu(U)<=m), and the independent inputs are the core variables just described.

Write ell=-log q>0. Choose fixed theta>0 so 4 C_1 theta^2 <= ell g_0 theta/8. Chebyshev now gives

    P(4J > ell g_0 theta m/4) = O(1/m).

On the simultaneous event g>=g_0 theta m/2 and 4J<=ell g_0 theta m/4, (2) is at most exp(-ell g_0 theta m/4). On its complement use modulus 1. Taking expectation over the revealed data proves |E exp(i Phi)|<=C_3/m+exp(-c m), whence b_m<=C/sqrt(m), increasing C for the finitely many small m. No claim is made of exponential reliability: the two variance bounds were deliberately sufficient for central Poisson coefficient extraction.

## 6. Sharper overlap condition and exact limitations

The proof only used the pointwise eta assumption through (1). It therefore suffices that on a fixed positive fraction of core mass, after absorbing all other cores into the residual and retaining their homogeneous arcs, the quantity

    O_i=integral_U (mu(E_y intersect M_i)/lambda_i)^2 dmu(y)

is <=gamma d/384 for each retained i, with constants gamma,d chosen from its retained coverage and the original rate bounds. One can equivalently require sum_i O_i=o(m): discard cores above a fixed threshold and retain asymptotically all coverage. The per-row rate and total residual-target rate bounds persist when other exact inter-core homogeneous cores are absorbed into U (use zero new defects toward them). This is an L^2 interface condition, often weaker than a uniform per-target/per-core cutoff.

This treats a diffuse portion of A32's bounded-total-minority-rate residual regime, with exact homogeneous inter-core and transitive internal structure. Large one-sided private target profiles can violate O_i small even when each target's total minority rate is bounded; A32's weak-L1 estimate alone does not ensure the L^2 condition. Moreover the present constant-target proof does not give a rank-ready certificate for arbitrary unary marks after conditioning on a shared exceptional sample. The threshold B in the total target-rate assumption is fixed; no high-profile limit or circular cutoff selection is asserted. Extending to the large private-profile regime, high shared targets without an a priori compatible rank-ready network, and nonhomogeneous heavy networks remains necessary. The rare full-order branch is unchanged.

Dependencies: A46/A71 unary Poisson identity; A32 private-target minority budget. Four-point mixed phase comparison and the independent-pool interaction expansion above are the new steps. No original verified count change. Exact finite check of the mixed-difference algebra, interaction bound, and moment estimates accompanies this note; it does not certify the analytic Poisson/variance proof.

## 7. Extension to diffuse inter-core defects and nearly transitive interiors

The conclusion of Section 1 in fact holds for a more general natural-scale reference. Keep disjoint bounded-rate cores covering at least alpha m in intensity mass. The reference s0 has transitive internal core orders and homogeneous cross-core and core-to-residual arcs. Within the residual reference equals actual s. Let E denote actual-reference disagreements across distinct cores or core/residual, symmetric, and H those within cores. Require

    mu(E_x) <= R for core labels x,
    sum_i mu(E_y intersect M_i) <= B for every y (excluding own core),
    O_i = integral_{Omega outside M_i} (mu(E_y intersect M_i)/lambda_i)^2 dmu(y) <= omega,
    h_i = (1/lambda_i) integral_{M_i} mu(H_x) dmu(x) <= h_0.

These conditions refer only to actual deterministic support, not successful marginals. The constants omega,h_0 can be chosen sufficiently small depending on delta,L,alpha,R, independently of B. Then b_m<=C(delta,L,alpha,R,B)/sqrt(m) for the constant target. In particular it suffices to have sum_i O_i=o(m), sum_i h_i=o(m), discarding bad cores and reducing alpha by a fixed factor. For internal errors of discarded cores, absorb those cores into residual and retain their actual kernel there. The external overlap bounds of retained cores are unchanged; their reference toward a discarded core is still homogeneous. For residual targets in discarded cores, the retained-core defect degree bound is no larger than before. This extension covers approximate homogeneous cores with small per-core overlap rather than small total exterior error, and small average internal error.

Here is a full proof of the strengthened version; it avoids assuming independence of the marked integrals between cores.

### 7.1 Fixed-rank pool score

Use the full Poisson list D, sampling all counts and the six-option four-candidate representations of count-two cores as in Section 2; choose actual pairs independently now (we will hide some later). Let chi_i(x)=(-1)^(#(D outside M_i) intersect E_x). The omitted reference factors contribute a common sign when evaluating the phase at test x in M_i. For each fixed x, E chi_i(x)=exp(-2 mu(E_x))>=exp(-2R).

Choose ell_0=min(1/16,pi/(64L)). Fix four rank intervals of length ell_0, disjoint and ordered, with the second [1/4,1/4+ell_0], the third [1/4+2ell_0,1/4+3ell_0], the first before 1/4 and the fourth after 1/4+3ell_0. For a count-two pool with one point in each interval (probability gamma=24 ell_0^4 conditional on count two), let

    A_i=integral_{t_2<rank(x)<=t_3} chi_i(x) dmu(x).

Then |A_i|<=3L ell_0<=3pi/64 and E[A_i | own count and pool]>=delta ell_0 exp(-2R)=v_0, since the rank gap is >=ell_0 and all actual labels outside that core are independent of its own pool.

Let p_0=min_{lambda in [delta,L]} e^(-lambda) lambda^2/2>0,
    s_0=(alpha/L) p_0 gamma v_0/2,
    a=s_0 delta/4.
We may decrease a if necessary to <=v_0/4. The following pool test uses only own count and four labels: the rank intervals test above, all six exterior defect-neighborhood pair intersections have mass <=a/64, and each of the four labels has internal error degree <=a/64 in intensity. Markov and the union bound show that its probability, conditional on count two, is >=gamma/2 provided

    (384 omega+256 h_0)/a <= gamma/2.

Indeed each exterior overlap mean is O_i and each internal degree mean is h_i. Take omega,h_0 after defining a, independent of B. Call this test C_i, including the count-two requirement.

Put Z=sum_i 1_(C_i) A_i, defining a term as zero if its test fails. The expectation is >=K p_0 gamma v_0/2>=s_0 m. We have Var Z<=C_4 m: the actual residual is an independent Poisson variable, and adding one residual y changes Z by at most 2 sum_i mu(E_y intersect M_i)<=2B. Resampling the whole input of one core j (count, candidate pool, selected actual labels, or other-count iid labels) changes its own term by at most 2L; changes all others together in absolute value by at most 2B times the combined old/new count in that core. Counts have bounded second moments because lambda_j<=L. Apply the Poisson variance inequality in the residual and Efron-Stein in the independent core inputs. To justify the combined inequality, first condition on core inputs and apply Poisson Poincare; then apply Efron-Stein to the conditional expected Z, using Jensen to bound its squared changes by the original squared changes. There are K<=m/delta core inputs. Thus the claimed bound is uniform. Chebyshev gives Z>=s_0 m/2 except O(1/m). Since each term <=L, and terms with A_i<a contribute at most a K<=s_0 m/4, at least g_0 m cores pass C_i and have A_i>=a, for g_0=s_0/(4L).

### 7.2 Remove the future hidden samples and bound their interactions

Independently activate count-two cores with probability theta. By Chernoff, at least g_0 theta m/2 of the preceding good pools are activated except O(1/m)+exp(-c_theta m). Now reveal the counts, all candidate pools, activation, all residual labels, all other-count core lists and chosen pairs of inactive cores, but NOT the pairs of activated cores. Their independent uniform six-point laws persist. Let chi_i^0(x) use only the fixed revealed sample outside M_i. Define A_i^0 from chi_i^0 on the same interval. Both C_i and A_i^0 are functions of this reveal.

For each activated core i and test label y in the whole space, set I_i(y)=1 if y belongs to M_i OR at least one of the four candidate labels of i disagrees with s0 on the exterior arc to y. Let k(y)=sum_i I_i(y), and use

    J=integral h(k(y)) dmu(y),  h(k)=k q^(-k) 1_{k>=2},

where q<1 will be fixed below. If an activated core i's old true-pair mark chi_i differs from chi_i^0 at x in M_i, some other activated candidate pool touches x. In addition i itself touches x. Therefore, for every realization including the hidden true pairs,

    sum_{i active} |A_i-A_i^0|
       <=2 mu{y in active cores with k(y)>=2}
       <=2 J.

In particular at most 4J/a of the good active pools guaranteed by Section 7.1 can fail A_i^0>=a/2. This transfers the high-probability statement from the actual full D to the observable reveal; there is no adaptive conditioning on the hidden pairs. Thus the number g of revealed good pools satisfying C_i and A_i^0>=a/2 is >=g_0 theta m/2-4J/a on the high-probability full-sample event. The inequality for the observable variables then holds with at least that probability under their marginal law.

### 7.3 Four-point factor with internal errors

Conditional on this reveal, for each hidden choice X_i let z_i(y,X_i)=s(y,x_a)s(y,x_b) for the chosen pair. This equals 1 whenever I_i(y)=0: outside its core, reference factors square to 1. Put f(y)=u times the product of signs toward all fixed revealed actual labels. Then Phi=integral f(y) prod_i z_i(y,X_i) dmu(y). As in Section 4, decompose this into independent single-core phases h_i(X_i)=integral f(y)(z_i-1) dmu(y), plus interactions supported on exact touched sets of size at least 2.

On M_i the sign f is a constant times chi_i^0, because no actual sample of that core is fixed; hence the reference transitive internal mixed difference is +4 sigma_i A_i^0 (the subtraction of the common integral of f cancels). The actual internal phase of each pair differs from reference by <=2 mu(H_xa union H_xb)<=a/16, since both candidate error degrees <=a/64. Thus the four-term difference has additional error <=a/4. On the whole exterior of M_i, the additive residual cancellation of Section 2 holds with arbitrary f, and the four overlap bounds each <=a/64 give remainder <=a/4. Therefore in every revealed good pool the absolute mixed difference is >=2a-a/2>=a and <=12L ell_0+a/2<pi. At least two of the six phases have circular separation >=a/4. Fix

    q=sqrt(1-(1-cos(a/4))/18)<1.

The single-core phase factor has modulus <=q. This q is determined before activation and is the constant used in J above.

The expansion of Section 4 is valid on the whole space, including core interiors, because I_i includes its own core. It proves exactly |E_X exp(i Phi)|<=q^g exp(4J).

### 7.4 Interaction moments and closing

For fixed y the I_i are independent over core inputs and activation. At most one owner contributes the extra event that y belongs to that core; thus sum_i P(I_i(y))<=theta(1+4B/delta). When an entire core variable (and activation) is redrawn, the change in its touch indicator is supported on a set of mass <=2L+8R (old/new core and candidate exterior neighborhoods; the core term could actually be bounded by L). These two facts replace the corresponding bounds of Section 5 without any other change: E J<=C_5 theta^2 m, Var J<=C_6 m uniformly over theta<=1.

Let c_q=-log q. Choose j_0>0 sufficiently small that 4j_0/a<=g_0/4 and 4j_0<=c_q g_0/8. Choose theta so C_5 theta^2<=j_0 theta/2. Chebyshev gives J<=j_0 theta m except O(1/m). On that event and the good-pool event above, g>=g_0 theta m/4 and conditional characteristic modulus is <=exp(-c_q g_0 theta m/8). The bad event has probability O(1/m)+exp(-c_theta m). Extract the central Poisson coefficient as before to obtain b_m<=C/sqrt(m).

This proof uses actual-sign pair products directly, not a perturbation comparison of global parity probabilities. Thus it permits arbitrarily large fixed total exterior defect coefficient under the stated small within-core overlap conditions. It handles all diffuse interactions between retained cores, not only residual targets. Large one-sided heavy profiles and unbounded total target degree remain a separate obstruction. In particular the result is not yet a full light-complement extraction lemma compatible with arbitrary high-profile exceptions.
