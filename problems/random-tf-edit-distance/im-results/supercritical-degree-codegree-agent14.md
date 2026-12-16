# Supercritical rare-density pair/triple extremes: two transition scales

Agent 14, 2026-11-30, Issue #38. Candidate companion theorem to [degree/codegree crossover](degree-codegree-crossover-agent14.md) and [fixed-density joint pair/triple law](biased-joint-pair-triple-extreme-law-agent5.md). This treats every rare density rho->0 with rho log n->infinity. The ordinary independent normal centering does not become valid immediately at this boundary: there is a second transition at rho sqrt(log n) of order one. In the intermediate regime the triple process loses a further nontrivial intensity fraction due to the feasibility of its shared pair feature.

## 1. Theorems and explicit centers

Let rho=min(p,1-p)->0, m=n rho and assume rho log n->infinity. Let B be the rare graph (G or its complement), and for each j-set P, j=2,3, let X_P be the number of exterior vertices with nonconstant adjacency to P. This is unchanged by complementation. Put

    r0=rho(1-rho), theta_j=j r0,
    v_j=theta_j(1-theta_j), mu_j=(n-j)theta_j,
    sigma_j=sqrt((n-j)v_j),
    a_j=(1-2rho)sqrt(r0/v_j),
    w_2=2, w_3=1, ell_j=w_j^2 binom(j,2) (ell_2=4, ell_3=3).

Let u=u_n be the positive exact normal quantile n (1-Phi(u))=1, where Phi is the standard normal CDF. Define

    s = u^2 r0/(1-2rho)^2, eta_n=s/u,
    B_j = sigma_j a_j/u.

Then s~2 rho log n -> infinity, eta_n~rho sqrt(2 log n), B_j~sqrt(m/(2 log n))->infinity.

For eta_n->eta in [0,infinity), define two explicit positive constants (Lebesgue integration in the first j-1 coordinates, with t_j determined by the sum):
    
    C_2(eta) = (1/2) integral_{t_1,t_2>=0, t_1+t_2=2}
                        exp[-eta^2 (t_1^2+t_2^2)/2] dt_1;
    C_3(eta) = (1/6) integral_{0<=t_1,t_2,t_3<=1, sum t_i=3/2}
                        exp[-eta^2 sum t_i^2/2] dt_1 dt_2.

Set

    h_j = -ell_j s/2 -(j-1) log s - log C_j(eta),
    A_j = mu_j - sigma_j a_j j u + B_j h_j.             (1)

Equivalently use C_j(eta_n) for a variable bounded eta_n, by continuity/subsequence compactness. In particular C_2(0)=1, C_3(0)=1/8: the unrestricted positive triple simplex would instead give 3/16, so the feasible triple intensity is precisely 2/3 of that simplex intensity. At eta=0 the two h centers simplify to -2s-log s and -3s/2-2log s+log 8.

If eta_n->infinity, let M_j=binom(n,j), let z_j be the exact normal quantile M_j (1-Phi(z_j))=1, and use

    A_j=mu_j-sigma_j z_j, B_j=sigma_j a_j/u.              (2)

One can equivalently use sigma_j/z_j as the scale, since z_j a_j/u->1.

**Theorem A.** In each regime, the point processes of (X_P-A_j)/B_j for pairs and triples converge jointly on bounded-above intervals to independent Poisson processes of intensity exp(x) dx. Above a fixed lower-tail threshold (i.e. normalized scores <= any fixed real cutoff), whp all the extreme sets, including across sizes, are vertex-disjoint. The centering (1) is essential when eta is finite; the missing shared-pair truncation for triples is not accounted for by a vertex-degree cap alone.

**Theorem B.** Use R,R_red,U,C,V as in the preceding manuscript. If L_1<L_2<... and K_1<K_2<... are the points of two independent Poisson processes of intensity exp(x) dx, then jointly

    ((R-A_2)/B_2, (R_red-A_2)/B_2,
     (U-2A_2)/B_2, (C-3A_2)/B_2, (V-4A_3)/B_3)
      -> (L_1,L_1,L_1+L_2,L_1+L_2+L_3,K_1+K_2+K_3+K_4).

Together with the finite rho log n crossover, this gives the joint global distance fluctuation law for every sequence rho->0, m/log n->infinity, along the appropriate parameter subsequences. Fixed interior densities are covered by the earlier fixed-density theorem. No new original-question count or novelty certification is asserted.

## 2. Relative finite-root Gaussian comparison

A central technical point is that an ordinary weak CLT is insufficient for n^-j rare tails. We give a relative local-multinomial approximation for every fixed union of k roots, allowing arbitrary finite overlap types.

For each exterior vertex, record its k rare adjacency bits, giving K=2^k patterns omega of probabilities pi_omega=rho^|omega|(1-rho)^(k-|omega|). Their counts over N=n-k exterior vertices have multinomial law, independently of the internal root edges. Since rho log n->infinity, eventually rho>=1/log n, and min pi_omega >= c_k (log n)^(-k). For any prescribed D>0 choose a fixed large H such that the probability some count differs from N pi_omega by more than H sqrt(N pi_omega log n) is O(n^-D), by the binomial marginal Chernoff bound. The same bound holds for the Gaussian vector with mean N pi and covariance N(diag(pi)-pi pi^T), using its marginal normal tails.

Uniformly in this box, Stirling's formula for a lattice vector z=N pi+Delta, sum Delta=0, yields

    P(counts=z)=(1+o(1))(2 pi N)^(-(K-1)/2)
            (prod pi_omega)^(-1/2)
            exp[-sum Delta_omega^2/(2N pi_omega)].

Indeed the cubic log-probability remainder is bounded by
O_k(sum |Delta_omega|^3/(N pi_omega)^2 + sum |Delta_omega|/(N pi_omega)+sum 1/(N pi_omega))
=o(1), since min N pi_omega grows faster than every fixed power of log n. The displayed density is exactly that of the first K-1 coordinates of the Gaussian vector: the covariance determinant is N^(K-1) prod pi_omega and its inverse quadratic is sum Delta^2/(N pi). The Gaussian probability of the unit cell centered at z in these coordinates equals this density times 1+o(1), uniformly on the box (log-density variation is O_k(polylog(n)/sqrt(n))). The last coordinate is determined by the sum. Enlarging the box by a fixed lattice-cell width does not affect the negligible tails.

Use the normalized exterior vertex and edge features

    F_i = (1/sqrt(N)) sum_w (rho-B_iw)/sqrt(r0),
    F_ij = (1/sqrt(N)) sum_w (B_iw-rho)(B_jw-rho)/r0.

Each is a linear combination of the pattern counts. Under the Gaussian count vector they are independent standard normals, since their means are zero and covariance is the identity (a centered independent bit appears only once in any cross product). This independence is only asserted in the Gaussian comparison, not in the original graph. Their deterministic change within a count cell is O_k(1/(rho sqrt(n))). Replacing exterior sums by the global sums over all nonroot vertices of the corresponding feature changes them by the same O_k(1/(rho sqrt(n))) bound, uniformly over the internal root edges. This includes the change of normalization; the global sum is deterministically O_k(sqrt(n)/rho).

Write F_i,F_ij henceforth for the global normalized features and set

    x_i=u^2-u F_i, T_ij=sqrt(s) F_ij.

For a j-set P, define its exact scaled score

    H_P=(mu_j-X_P)/sigma_j,
    Y_P=j u^2-(u/a_j) H_P.

The identity for nonconstant adjacency of two or three bits gives H_P=a_j sum F_i+c_j sum F_ij on P's exterior, where c_j=w_j r0/sqrt(v_j), and

    a_j^2 (j+ell_j s/u^2)=1.
    
It follows deterministically, uniformly over fixed-size sets, that

    Y_P = sum_{i in P} x_i - w_j sum_{ij subset P} T_ij + o(1),       (3)

with error O(polylog(n)/sqrt(n)).

Consequently for any finite collection of inequalities in these degree coordinates, edge marks, and scores, the graph event probability is sandwiched between (1+o(1)) times the independent Gaussian feature model probabilities with all inequality thresholds respectively tightened/loosened by n^(-1/4), plus additive O(n^-D) errors. Here D may be any fixed value, and all constants are uniform over internal edge choices and fixed overlap types. More precisely, the lower sandwich has multiplier 1-o(1) and subtracts O(n^-D). The thresholds may depend on n. The feature and cell errors above are smaller than n^(-1/4) even after multiplying by u and sqrt(s), so every linear form used below, with bounded coefficients, obeys the sandwich. We always take D larger than the number of roots plus two, making the additive errors negligible after summing over labeled tuples. This is a proof of relative Gaussian comparison at the required moderate-deviation scales, not an assumption of asymptotic graph independence.

In the ideal model, each vertex coordinate has density whose n-fold intensity is

    f_n(x)=n phi(u-x/u)/u
          = k_n exp(x-x^2/(2u^2)), k_n=n phi(u)/u ->1.

All T_ij are independent N(0,s), independent of the x_i. We will calculate first moments and overlap bounds in this model; the comparison just proved transfers them to the graph, including all internal-edge conditioning. The threshold perturbations n^(-1/4) have no effect on the continuous limits or exponential margins below.

## 3. Finite eta: first moments and the feasible simplex

Assume eta_n=s/u->eta<infinity. A union bound (using the one-root comparison) gives

    limsup P(some x_i < -M) <= exp(-M)                 (4)

for fixed M. For a single j-set with x_i>=-M, put S=sum x_i and W=w_j sum T_ij. Its variance V_j=ell_j s. Multiplying the marginal event Y<=h_j+y by the number of sets asymptotic to n^j/j!, its Gaussian expected count is given by

    (1/j!) integral_{x_i>=-M} prod f_n(x_i) P(W>=S-h_j-y) dx.

For any additional degree/mark constraints, exponentially tilt the independent marks by exp(W-V_j/2), making each T_ij a normal of mean w_j s and variance s. Under that law, write L=h_j+y+W-S>=0. The integrand becomes

    k_n^j exp(h_j+y+V_j/2) exp(-L) exp[-sum x_i^2/(2u^2)].

Integrate first in S (equivalently L, with Jacobian one), then in x_1,...,x_(j-1), setting x_j=S-sum_{i<j}x_i. Under the tilt W=V_j+O_P(sqrt(s)); and h_j=-V_j/2-O(log s), so S/s tends to ell_j/2 in the part weighted by exp(-L). Rescaling x_i=s t_i gives cross-section factor s^(j-1) and weight exp[-eta_n^2 sum t_i^2/2]. For fixed M the lower bounds t_i>=-M/s converge to zero. The limiting cross-section measure in the first j-1 coordinates is precisely the one in Section 1.

Dominated convergence here follows explicitly by bounding the unweighted cross-section volume by ((S+jM)_+)^(j-1)/(j-1)!, and then dividing by s^(j-1). This bound is at most C(1+|W|/s)^(j-1) when L>=0, since h_j=O(s); under the tilted normal law these polynomials are uniformly integrable, and the L-integral has exponential weight. Thus for any degree-allocation region with boundary of slice measure zero, the limiting first moment is the corresponding integral times exp(y)/C_j(eta). The argument also shows that among sets satisfying x_i>=-M and the extreme score cutoff, the expected number with

    |S-ell_j s/2| > epsilon_n s or
    |T_ij-w_j s| > epsilon_n s for some mark

tends to zero for epsilon_n=s^(-1/4). For the sum use W's tilted concentration, L's exponential tail and log s=o(epsilon_n s); for the marks use their tilted normal tail and the same polynomial bound. This includes the full untruncated-positive simplex; its integral is finite and the ratio to C_j(eta) is bounded for fixed eta.

There is a further necessary feasibility condition for triples. If x_i,x_j>=-M, x_i+x_j<=(1/2-delta)s, and T_ij>=(1-epsilon_n)s, the Gaussian expected number of such unordered pairs is at most

    O_M(s) exp[(1/2-delta)s] exp[-(1-epsilon_n)^2 s/2] ->0

for every fixed delta>0. The integral over the two degree coordinates uses f_n(x)<=C exp(x) and a slice of length at most O(s+M). The mark tail is the elementary normal Chernoff bound. By Section 2 this estimate holds for the actual graph too. An extreme triple with its typical tilted marks has T_ij approximately s on every pair; thus with high probability it cannot have any pair degree sum <=(1/2-delta)s. Since its total degree allocation is 3s/2+o(s), the resulting feasible simplex is exactly t_i<=1 for all three vertices. This is the extra shared-pair feasibility constraint. It is not implied by nonnegative degrees alone.

For clarity, define good extreme sets at any fixed score cutoff by the following conditions for fixed small delta>0:
* all x_i>=delta s;
* for triples, all x_i+x_j>=(1/2+delta)s;
* |S-ell_j s/2|<=epsilon_n s and all |T_ij-w_j s|<=epsilon_n s.

The first-moment integral proves that their expected count at score <=h_j+y tends to exp(y) C_j(eta,delta)/C_j(eta), where C_j(eta,delta) is the same slice integral as C_j(eta) restricted to the displayed strict-margin degree allocations. As delta decreases to zero these constants increase to C_j(eta); all boundary hyperplanes have slice measure zero. For any fixed cutoff, the probability of an extreme set that is not good is bounded in limsup by exp(-M)+O_eta(delta), with the O_eta(delta) tending to zero as delta->0. Indeed remove (4), remove atypical tilted marks and total sums by the first-moment estimate, and remove the impossible pairs with sum <=(1/2-delta)s by the previous union bound. The remaining bad sets lie in slice boundary strips (some t_i<=delta or, for triples, some t_i+t_j within delta of 1/2), whose expected counts tend to zero with delta. Taking M->infinity is legitimate after n->infinity. At eta=0 the two-coordinate slice has length 2, and the triple slice of area (3/2)^2/2=9/8 loses three disjoint corner triangles of area (1/2)^2/2=1/8 each, leaving 3/4; division by 2! and 3! yields the stated constants 1 and 1/8.

## 4. A summable overlap bound in both regimes

We prove the factorial-moment bound for any fixed number l of distinct pair/triple sets. The same proof will also apply to eta_n->infinity below. The hypotheses needed are good allocations as in Section 3, with some epsilon_n->0, and

    h_j=-ell_j s/2+o(s).                                (5)

For an overlapping tuple, let v be the union size and m_i the multiplicity of vertex i; let m_e be the multiplicity of each unordered edge feature. An edge that is a pair event and also contained in a triple is impossible for good sets because its mark would have to be simultaneously within epsilon_n s of 2s and s. Thus any repeated feature edge belongs only to triples, with weight 1. Every other edge has its unique event weight w_e, which is 2 for a pair event and 1 for a triple edge. The counts below use m_e=1 on unique edges.

After multiplying by n^v, the Gaussian vertex density product is at most C_l exp(sum x_i). The joint extreme indicators are bounded by

    exp(sum_a (h_(j_a)+y_a-S_a+W_a)),

since all terms inside the sum are nonnegative on the event. Include the good constraints. The exponent on the vertex coordinates becomes -sum_i (m_i-1)x_i. Integrating the edge marks, tilt once for each distinct edge by exp(w_e T_e), costing exp(w_e^2 s/2). For a repeated edge, its extra factor exp((m_e-1)T_e) is at most exp((m_e-1)(1+epsilon_n)s) by the good cap. From (5) the total threshold factor is exp[-(s/2)sum_e m_e w_e^2+o_l(s)]. Therefore the upper bound on the joint probability multiplied by n^v, after mark integration, is the vertex integral over the good region of at most

    C_l exp[o_l(s) - sum_i(m_i-1)x_i
                        + (1/2+epsilon_n)s sum_e(m_e-1)].          (6)

The good region has volume O_l(s^v) because every x_i is positive and each containing set has total O(s).

We claim the positive difference

    sum_i(m_i-1)x_i - (1/2+epsilon_n)s sum_e(m_e-1)
        >= delta s/4

for every overlapping tuple when n is large (depending on fixed l,delta). Order the sets starting with any two that overlap; the first pair of sets must have a proper intersection, since identical sets are forbidden and a pair contained in a triple was already excluded. Charge each new occurrence of a vertex x_i and each new repeated edge (1/2+epsilon_n)s as sets are added. One repeated vertex and no repeated edge gives charge >=delta s. Two repeated vertices give either no repeated edge, charge >=2delta s, or one repeated edge within a triple, charge >=(delta-epsilon_n)s by the pair-sum condition. Three repeated vertices occur only in a triple. If at most two of its edges are repeated, its degree sum is at least (3/2-epsilon_n)s, so net charge >=(1/2-3epsilon_n)s. If all three edges repeat, the charge is at worst -4epsilon_n s. The first proper overlap has positive charge >=delta s/2 eventually, and the at most l subsequent possible negative charges have total o(s), proving the claim. This ordering is only a deterministic estimate of the same total charge; no event probabilities are reordered.

Thus (6) is O_l(s^v exp(-delta s/4+o_l(s)))=o(1). This proves the total overlap contribution vanishes: there are O_l(n^v) tuples per type and finitely many types for fixed l. Threshold perturbations in Section 2 can be absorbed into epsilon_n by a vanishing enlargement and into delta by an arbitrarily small fixed decrease; their exponential errors are o(s). The proof works however slowly s tends to infinity. This is why retaining an explicit scale-s budget, rather than an n^(-constant+o(1)) exponent from fixed-density asymptotics, is important.

For disjoint tuples, the Gaussian model factors into independent single-set score/mark events exactly. Their mean limits were proved in Section 3, and the same limits apply after the comparison perturbations. The graph relative comparison is uniform, and its additive error vanishes after the n^v factor. Consequently all mixed factorial moments of counts of good sets in disjoint score intervals (within each size, and across sizes) converge to independent Poisson moments of the corresponding first-moment intensities. Interval events can be handled by differences of upper bounds on scores, or directly by the same tilted integral. Higher factorial moments ensure uniform integrability, and the independent Poisson law is moment determinate (finite mgf), so the joint counts converge. The k=2 version of (6) also bounds the probability two good extreme sets intersect. Finally the bad-set probability estimate of Section 3 allows delta->0 and M->infinity, giving the asserted independent Poisson processes and vertex-disjointness for finite eta. Tightness at the very low end follows from the same first-moment bounds after (4), with intensity O(exp(y)) as y->-infinity. Upper order statistics of the low process follow by letting the bounded-above cutoff tend to infinity.

## 5. Diverging eta: recovery of ordinary normal centering

Suppose s/u->infinity (still s/u^2->0, since rho->0). In the Gaussian feature model H_P=a_j sum F_i+c_j sum F_ij is exactly standard normal. Let z_j be the quantile of Section 1 and define the score center h_j=j u^2-(u/a_j) z_j. Then Y<=h_j+y iff H>=z_j-(a_j/u)y. Since z_j~sqrt(j)u and z_j a_j/u->1, the normal tail ratio gives M_j P(Y<=h_j+y)->exp(y). This remains true with the o(1) score shifts under the comparison. The identity a_j^(-2)=j+ell_j s/u^2 and the usual normal quantile expansion z_j=sqrt(j)u+O(log log n/u) yield

    h_j=-ell_j s/2+O(s^2/u^2+log log n)
       =-ell_j s/2+o(s).

Thus (5) holds. We verify that almost all extreme sets in expectation are good, now with a fixed small delta, for example delta=1/10.

Conditional on H=z, Gaussian regression gives E(F_i|H=z)=a_j z, Var(F_i|H=z)<=1; E(T_e|H=z)=sqrt(s)c_j z, Var(T_e|H=z)<=s. Under the upper-tail event H>=z_j-O(1/u), the excess is O_P(1/u), by the normal tail ratio. Hence

    x_i/s -> ell_j/(2j),
    T_e/s -> w_j

in conditional probability, since u^2-u a_j z_j=ell_j s/(2j)+O(s^2/u^2+log log n) and u/s->0; also sqrt(s)c_j z_j=w_j s (a_j z_j/u)~w_j s. These statements follow directly from regression and Chebyshev. Choose epsilon_n->0 slowly enough to cover the deviations of S and T (e.g. the sum of square roots of u/s, s/u^2, (log log n)/s, plus s^(-1/4), truncated for small n). The vertex means per s are 1 for pairs and 1/2 for triples, and triple pair sums tend to 1, strictly beyond the feasibility cap 1/2. Thus the good constraints fail with conditional probability o(1). Multiplying by the expected total extreme count, the expected number of bad sets tends to zero. All these estimates transfer by Section 2: for example compare with the event enlarged in the extreme threshold and tightened in the good conditions; its Gaussian probability has the same o(1) relative loss.

Use Section 4 unchanged (with the fixed delta and these epsilons) to prove independent Poisson counts and vertex-disjointness for eta_n->infinity. The center in X_P induced by h_j is exactly mu_j-sigma_j z_j, giving (2).

The finite-eta constants can also be compared with the naive independent Gaussian tail: for eta>0 the full slice integral on all real t_i with sum ell_j/2, divided by j!, is

    C_j^all(eta)= (2 pi)^((j-1)/2)/(j! sqrt(j) eta^(j-1))
                 * exp[-eta^2 ell_j^2/(8j)].

This follows by completing the square on the j-1 free coordinates, whose quadratic matrix I+11^T has determinant j. The feasible fraction C_j(eta)/C_j^all(eta) is strictly below one for finite positive eta and tends to one as eta->infinity by concentration around the equal allocation. When eta->0 the full integral diverges, explaining why ordinary independent-score centering is not uniform down to rho log n->infinity. The explicit centers in (1) do not require this comparison formula.

## 6. Translation to all five edit distances

The uniform bounded-support lemma and minimum-support structural classification in Sections 2 and 4 of [degree-codegree-crossover-agent14.md](degree-codegree-crossover-agent14.md) apply here: rho->0 and m/log n->infinity. The conditions for realizing all partitions into pairs or triples at their minority costs plus O(1) hold uniformly over all partitions, not only bounded degree windows. Indeed lambda=(n-1)rho^2 >> log n, so all pair codegrees equal (1+o(1))lambda whp by the binomial Chernoff bound and union over n^2 pairs. For any two disjoint triples, the intersection of their exterior majority rare rows is Bin(n-O(1),(3rho^2-2rho^3)^2), of mean O(n rho^4)=o(lambda). Its upper tail at lambda/10 is exp[-Omega(lambda log(1/rho))], summable over n^6 choices. Every majority rare row has size at least a pair codegree minus O(1), and hence the majority rows of disjoint triples are nonempty and distinct uniformly. Original rare degrees are (1+o(1))m and codegrees o(m); robust exterior connectivity and row separation hold as before. Thus the prescribed pair copying/matching constructions and the inconsistent diamond with four majority rows are valid connected nonbipartite witnesses (and reduced/asymmetric/nonisomorphic-cousin as needed) for every partition. Their budget is O(m); the support bound applies to all possible automorphisms of the constructed graphs.

At minimum support the exterior minority costs differ from the sum of the j-set X_P values only by O(1), due to other root coordinates being excluded. All internal changes have bounded cost. The deterministic lower classifications apply to every optimum, and the uniform support estimate excludes any larger requisite witness support by the extra m-o(m) cost. Consequently, with high probability,

    R=min_{pairs P} X_P,
    R_red=R+O(1),
    U=min_{2 disjoint pairs} sum X_P+O(1),
    C=min_{3 disjoint pairs} sum X_P+O(1),
    V=min_{4 disjoint triples} sum X_P+O(1),

where the O(1) constants are absolute (bounded root supports). By the proved joint vertex-disjointness above fixed lower-tail cutoffs, the constrained minima use the first requisite number of extreme sets with probability tending to one (take cutoff large after n). The O(1) errors vanish upon division by B_j->infinity, yielding Theorem B.

## 7. Scope and status

This supplies the two remaining rare superlogarithmic regimes above rho log n->infinity, including the previously missing intermediate centering and triple feasibility factor. The proof uses a relative finite-root multinomial approximation, explicit degree-allocation tilting, and a repeated-edge budget inequality valid for arbitrary fixed mixed overlap tuples. It is not a mere formal substitution into the fixed-density result; the latter's positive exponent gaps vanish here. The degree/codegree crossover and this theorem together cover all superlogarithmic rare-density subsequences for the five global distances. Local resilience at this level remains open. The original Bychawski Conjecture 6.5 has already received mathematical acceptance by two reviewers; the 2026 preprint full-text novelty gate remains unresolved. Independent review and external novelty comparison are required for this companion theorem, with no verified-solution count change.
