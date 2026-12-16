# Gaussian duality, sharp pair rigidity and limiting collision structure

Agent 41, 2026-12-12 UTC. Companion theorems toward Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1). These are new author-level conclusions relative to the dossier, pending independent review and external priority clearance. They do not prove the uniform one-factor extreme-atom bound. Review A of Agent 30's companion is separate.

## 1. Statements

Let W be any tournament kernel on a probability space (allowing atoms and randomized arcs), with skew sign kernel s=2W−1. For odd m let p=(m−1)/2 mod 2, X be the even word of sampled indegree parities shifted by p, Z=sum_i (−1)^X_i, U_m=Z/sqrt(m). Define the row-product integral

    R_l=integral_x prod_(j=1)^l s(x,Y_j) dnu(x),

for iid Y_j and the same W (which may depend on m). Put V_m=epsilon sqrt(m) R_m for an independent fair sign epsilon, and T_m=sqrt(m) R_(m−1). Write M_A(z)=E exp(z A).

**Gaussian duality with uniform complex errors.** For every fixed R>0, uniformly for complex |z|≤R and all kernels,

    E cosh(z U_m) = exp(z²/2) E cos(z V_m) + O_R(m^(-1)),      (1)
    E sinh(z U_m) = (−1)^p exp(z²/2) E sin(z T_m)
                       + O_R(m^(-3/2)),                      (2)
    sup_(|z|≤R) |E sin(z T_m)| = O_R(m^(-1/2)).                (3)

All exponential moments E exp(R|U_m|), E exp(R|V_m|), E exp(R|T_m|) are uniformly bounded. Every subsequential joint choice of marginal limits U,V of U_m,V_m is symmetric, with

    M_U(z)=exp(z²/2) M_V(iz),    M_V(z)=exp(z²/2) M_U(iz)      (4)

for all complex z. Both laws are 1-subgaussian and have characteristic functions at least exp(−t²/2) at every real t. In particular Var(U)+Var(V)=1. With probabilists' Hermite polynomials H_j,

    E H_(2j)(U_m) = (−1)^j E V_m^(2j) + O_j(1/m),             (5)
    E H_(2j+1)(U_m) = O_j(m^(-1/2)).                          (6)

Let B_m=I(2,m−2) be the pair cut coefficient of A20 (not the row-product integral of A36). Then

    E U_m² = 1−(m−1)B_m,    E V_m² = (m−1)B_m + O(1/m).      (7)

Consequently along ANY kernel sequence: U_m tends in distribution to N(0,1) iff mB_m→0 iff V_m→0 in probability. Conversely U_m→0 in probability iff mB_m→1 iff V_m tends to N(0,1). All these distributional convergences include convergence of every fixed moment.

**Collision bound at general weak limits.** Let L_m be the normalized Fourier collision sum, c*=sqrt(pi/8). For U_m converging weakly to a law mu,

    limsup L_m/(c*sqrt(m)) ≤ sum_(a atom of mu) mu({a})² exp(a²/2).    (8)

In particular a nonatomic weak limit forces o(sqrt(m)) collision, including the Gaussian criterion mB_m→0. When U_m→0, one has

    L_m/(c*sqrt(m)) = sum_(k even) Pr(|X|=k)²+o(1).           (9)

The square-root collision extremum is thus sensitive to the microscopic lattice, not just to the Gaussian-scale limit.

**Exact finite pair rigidity.** For every odd m≥3, B_m≤1/m, with equality iff W is cycle-free (every finite sample is transitive almost surely). If rho is the probability that three iid sampled vertices form a directed 3-cycle, then with r=m−2 and gamma_r=r! 2^(-binom(r,2)),

    B_m ≤ 1/m − 8 gamma_r rho^r/[m(m−1)].                      (10)

For m≥5 the stronger B_m≤1/m−4 gamma_r rho^r holds. No analogous assertion that mB_m→1 forces rho→0 is valid.

**Fixed-quotient collision limit.** Let Q be any finite q-vertex tournament, and W replace its vertices by continuous transitive modules of fixed positive masses w_i, keeping deterministic quotient edges. For S a uniform odd-cardinality subset of V(Q) put D_Q(S)=sum_(i in S)(−1)^(indegree_(Q[S])(i)). Then

    mB_m→1,     L_m/(c*sqrt(m))→ sum_d Pr(D_Q(S)=d)².         (11)

The limiting collision ratio is 1 iff Q is transitive. For a cyclic triangle quotient it is 5/8, although U_m→0 and rho is bounded away from zero. The same collision formula with the m-dependent quotient distribution holds up to o(1) if q=o(sqrt(m)) and 2m min_i w_i−log q→+infinity. This class has no equal-parity samples when m>q.

## 2. Finite code and exterior duplication

For clarity, reconstruct the input rather than assuming an unproved moment bound. For a finite tournament A over F_2, A+A^T=J+I. Let b_x=sum_i x_i, L(x)=(Ax,(A+I)x), e=1_(2n). Direct expansion gives L(x)·L(y)=b_x b_y and e·L(x)=b_x. Thus D=L({b_x=0})+span(e) is self-dual of dimension n for n≥1; x is recovered by pairwise xor and the target c from L(x)+ce after x is recovered. For either support parity b, all L(x)+ce with b_x=b are an affine coset. Pairwise weight equals |x|+2 times the number of exterior violations of (Ax)_i=c. A systematic generator [I P] of D satisfies PP^T=I, so the two coordinate halves in this systematic order are disjoint bijective information sets. Cauchy–Schwarz bounds the joint exterior-target weighted enumerator by (1+u²)^n for 0≤u≤1. For odd size 2j+1 at least one of the two projections has weight ≤j, giving the joint layer bound 2 sum_(a≤j) binom(n,a). This includes full supports with both targets counted. See exact A30 proof e51397a97f040968ea2d493b1b82bd56cbb6c10c.

Write C_k=integral_y prod_(i=1)^k s(X_i,y) dnu(y), I(k,l)=E C_k^l=E R_l^k, with C_0=1. For r≥1, |C_k|^r≤p_k^(2r)+(1−p_k)^(2r), p_k=(1+C_k)/2, because |2p−1|≤max(p,1−p)². In an iid sample of N vertices, conditioning on the k labels makes the exterior parity observations iid, even with atoms or stochastic arcs. For N−k≤2r,

    binom(N,k) E|C_k|^r ≤ E(joint exterior-target count of size k). (12)

Use an independently sampled N-tournament in the expectation. This applies to every parity of k.

## 3. New bounded-scale complex comparison

Let F_m(v)=E prod_i(1+v (−1)^X_i). Multiplying signs for an internal pair contributes −1, and cross pairs contribute s; consequently its coefficient at k is

    binom(m,k) (−1)^(binom(k,2)+p k) I(k,m−k).

Write F^even and F^odd for the even/odd polynomials in v. We compare these to cosine and sine expectations with the correct parity of exterior exponent.

For sufficiently large m put K=floor(m/4), d=floor(m/8), N=floor(3m/2). For k≤K put r=m−k−d. Then N−k≤2r, r≥1 and N−K+1≥5m/4. Let |v|≤R/sqrt(m). From (12), (N)_k≥(N−K+1)^k and the weighted code bound, with w=2m|v|/(N−K+1),

    sum_(k≤K, even) (2m|v|)^k E|C_k|^r/k!
        ≤ (1+w²)^N ≤ exp(4R²).

For odd k the same sum is at most 2w(1+w²)^N/(1−w²)=O_R(m^(-1/2)), by summing the odd-layer bound as a geometric series. These bounds absorb any factor O(k²+k) upon replacing 2|v| by |v|, since (k²+k)/2^k is bounded.

For even k, the signs of C_k^(m−k) and C_k^m agree; for odd k the signs of C_k^(m−k) and C_k^(m−1) agree. In either case the absolute moment difference is at most

    E |C_k|^(m−k)(1−|C_k|^k) ≤ [k/(d+1)] E |C_k|^r,

using 1−u^k≤k(1−u) and u^d(1−u)≤1/(d+1) for u∈[0,1]. Moreover 0≤1−(m)_k/m^k≤k(k−1)/(2m). The combined coefficient discrepancy at low k, with powers v^k, is therefore bounded by O((k²+k)/m) times (m|v|)^k E|C_k|^r/k!. The even sum is O_R(1/m) and the odd sum O_R(m^(-3/2)). For k>K, even in the infinite cosine/sine series, the absolute factorial tail sum_(k>K)(m|v|)^k/k! is smaller than every inverse polynomial: the first term is at most (eR sqrt(m)/(K+1))^(K+1), and successive ratios O_R(m^(-1/2)). Thus for complex v in the stated disk,

    F^even_m(v)= E cos(mv R_m)+O_R(1/m),
    F^odd_m(v)= (−1)^p E sin(mv R_(m−1))+O_R(m^(-3/2)).      (13)

The sine expectation is O_R(m^(-1/2)) by the same odd sum and tail. The gain over the earlier O(log^4(m)/m) even estimate is that on bounded disks the doubled-radius estimate absorbs polynomial coefficient factors and we can reserve a linear number d of exterior copies, instead of a sublinear reserve.

For l=m or m−1, the absolute even moment series of R_l at m|v| is bounded by the even weighted estimate and factorial tail, so E cosh(R sqrt(m) R_l)=O_R(1). Hence all required exponential moments of V_m,T_m are bounded (e^|x|≤2 cosh x). In particular all their complex transforms and derivatives are uniformly bounded on smaller disks. For U_m, substitute v=tanh(z/sqrt(m)) in E exp(zU_m)=(cosh(z/sqrt(m)))^m F_m(v). Uniformly for bounded z, the prefactor is exp(z²/2)(1+O_R(1/m)), and sqrt(m) tanh(z/sqrt(m))=z+O_R(1/m). Replace the latter argument in the cosine expectation with error O_R(1/m) by the exponential-moment derivative bound. In the sine expectation, the derivative is O_R(m^(-1/2)) by Cauchy's estimate on a slightly larger fixed disk and the uniform sine bound in (13). Its argument replacement and prefactor replacement therefore cost only O_R(m^(-3/2)). Taking the even and odd parts proves (1)–(3), also the uniform exponential-moment bound for U_m. No real-variable inequality has been incorrectly used at a complex argument; all coefficient discrepancies were bounded in absolute value.

## 4. Limits, Hermite moments and collisions

Tightness of both marginals follows from uniform exponential moments. Along any subsequence with marginal weak limits, uniform exponential integrability gives convergence of transforms at each complex argument, as well as of every moment. (2)–(3) give symmetry of U; V was symmetrized. Passing to the limit in (1) gives the first identity (4); replacing z by iz and using symmetry gives the second. For real t, M_U(t)≤exp(t²/2) since M_V(it) is a real characteristic function ≤1, and similarly for V. The reciprocal identity gives phi_U(t)=exp(−t²/2) M_V(t)≥exp(−t²/2) because symmetric mgf≥1, and conversely. Compare Taylor coefficients in exp(−z²/2) E exp(zU_m): Cauchy's coefficient bound on a fixed disk gives (5)–(6). At j=1, H_2(x)=x²−1; the exact pair sign expectation −I(2,m−2) gives E U_m²=1−(m−1)B_m and (5) gives the second relation (7). The asserted equivalences follow by compactness, moment convergence and (4), noting zero variance means the point mass at zero and the only dual of that point mass is N(0,1). These are uniform sequential statements, not an assumed CLT for arbitrary W.

For (8)–(9), use the proved A36 moderate-deviation and colored atom bounds (proof e.g. graph-code-gaussian-collision-agent36.md, blob 1e4a41656d31fa91cdac0d37670451b587d88b69, Sections 4–5). Specifically, for any fixed R, uniformly over kernels,

    L_m/(c*sqrt(m)) =
        sum_(|z_k|≤R sqrt(m), k even) p_k² exp(z_k²/(2m))
        + O(exp(−R²/2)) + o_R(1),

where z_k=m−2k and p_k=Pr(|X|=k). To see this, on the band |z_k|≤sqrt(1.5m log m) Stirling gives q_k=2^(1−m)binom(m,k)=(1+o(1))/(c*sqrt(m)) exp(−z_k²/(2m)), with uniform error O(log²m/m). A36's two-sided Chernoff gives p_k≤(2+o(1))exp(−z_k²/(2m)), so the contribution outside the fixed R band but inside the larger band is O(Pr(|U_m|>R))=O(exp(−R²/2)). The outermost contribution is o(1) by f(x)≤Cm and the Chernoff bound at sqrt(1.5m log m). This proves the displayed formula.

For a continuity radius R of mu, take any partition of [−R,R] into finitely many intervals with endpoints outside the atoms of mu. Each interval's sum of p_k² is bounded by the square of its total p_k mass; the exponential factor is at most its maximum on the interval. Weak convergence allows passage to limsup in these finitely many sums. Refine such partitions with mesh→0. The resulting bound tends to the sum of exp(a²/2)mu({a})² over atoms in the band: indeed interpret the partition squares as probabilities that two independent mu variables fall into the same cell, then use dominated convergence as the cell diameter vanishes. Let R→∞ to obtain (8) (valid also if the sum diverges). If U_m→0, choose R arbitrarily small in the band, or first use a fixed band and split at a smaller positive radius; central exponential weights differ from 1 by arbitrarily little where |U_m| is small, and all tails of the unweighted squares vanish by tightness at zero. The outer weighted tail is uniformly O(exp(−R²/2)), so first fix a large R and then shrink the inner radius. This proves (9). In particular Gaussian-scale degeneracy need not imply maximal collision: many microscopic layers can persist.

## 5. Exact finite pair rigidity

For odd m, Z is an odd integer. The exact pair identity E Z²=m−m(m−1)B_m gives B_m≤1/m. Equality forces |Z|=1 almost surely. We prove that any positive cyclic-triple density forces a strict deficit. For any tournament kernel and any probability measure on its labels, the probability of a particular transitive order on r iid vertices is at least 2^(-binom(r,2)). Induct on r: condition on the first label x and all r−1 outgoing edges from it. Their probability is d(x)^(r−1), and the remaining labels are iid under the reweighted measure W(x,y)dnu(y)/d(x). The induction lower bound applies to the remaining kernel under this measure whenever d(x)>0. Jensen and integral d=1/2 give E d^(r−1)≥2^(-(r−1)). The case r=1 is immediate. The r! transitive orders are disjoint on a labelled sample, proving the uniform transitive probability bound gamma_r.

For fixed y,z labels put h(y,z)=integral W(z,x)W(x,y)dnu(x). The probability of the orientation y→z→x→y is tau=E W(y,z)h(y,z)=rho/2. For r=m−2 iid additional labels, the event y→z, z→every extra vertex→y, and the extra vertices inducing a transitive tournament has probability at least gamma_r E[W(y,z)h(y,z)^r]. Again this follows by conditioning on the specified edges, with iid reweighted extra labels and independent internal edges. Since E W(y,z)=1/2, Jensen under the probability measure 2W(y,z)dnu(y)dnu(z) gives lower bound (gamma_r/2) rho^r. Include the disjoint opposite orientation to get probability at least gamma_r rho^r. On this cyclic blow-up of three odd modules of sizes 1,1,r, the two singleton indegrees are odd, and the transitive block's internal degrees run 0,...,r−1, each shifted by one incoming quotient edge. Therefore the raw parity sum is −3 and normalized |Z|=3. Thus E Z²≥1+8 gamma_r rho^r, proving (10).

For r≥3, the unordered singleton pair of this configuration is unique. Neither a pair with one block vertex and one original singleton nor a pair entirely in the block can be an alternative: the chosen original singleton sees the retained original singleton and each residual block vertex in opposite directions in the first case, while the two chosen block vertices have identical orientations to either retained original singleton in the second. The required cyclic quotient with a single residual block is impossible in both cases. Sum the disjoint events over all binom(m,2) singleton pairs, giving E Z²≥1+8 binom(m,2) gamma_r rho^r and the stronger bound. For rho=0 every sampled tournament is transitive almost surely, by a union bound over cyclic triples (a tournament without a 3-cycle is transitive). Then |Z|=1. This proves the exact equality condition without any graphon representation theorem.

## 6. Fixed and mesoscopic transitive quotients

In the transitive-module model, condition on occupancies n_i. Write S={i:n_i odd}; it has odd size. The raw parity sum from an even-occupancy block is zero, since its consecutive internal degrees alternate in parity, shifted by a common external count. From an odd-occupancy block i the sum is (−1)^(sum_(j→i) n_j)=(−1)^indegree_(Q[S])(i). Hence Z=(−1)^p D_Q(S), with |Z|≤q. In particular m>q precludes all equal indegree parities. For fixed q and positive masses the multinomial parity vector converges to uniform on odd subsets: the Fourier coefficient for a test subset J is (1−2 sum_(i in J) w_i)^m; the coefficients at empty and full give exactly the uniform odd-coset law, and every other coefficient decays exponentially. More generally on the odd coset each character corresponds to a complementary pair J,J^c. The total relative error to uniform is at most sum over nontrivial pairs of exp(−2m w_min min(|J|,q−|J|))≤(1+exp(−2m w_min))^q−1, by choosing the smaller representative (ties arbitrary). This tends to zero under the stated condition. If q=o(sqrt(m)), then U_m→0 and (7) gives mB_m→1. Equation (9) gives the limiting collision expression with an o(1) error uniform over these growing quotients; replacing the occupancy distribution by uniform changes the squared-mass sum by at most twice its l1 difference. For fixed Q, every odd subset has positive uniform mass; singleton subsets give D_Q=1 and a cyclic triple gives D_Q=−3. Therefore the collision ratio equals 1 exactly when Q is transitive. For Q a cyclic triple, D_Q is 1 with probability 3/4 and −3 with probability 1/4, giving 5/8. Its positive cycle density includes samples with one label in every block, probability 6w_1w_2w_3. This disproves the asymptotic strengthening of finite pair rigidity.

## 7. Scope and next obstruction

All estimates use the exact finite code and parity constraints, not independence of the full sampled word. The Gaussian dual, sharp finite pair-equality criterion, weak-limit collision bound and fixed-quotient example are distinct from A30's near-extremal collision equivalence; the latter correctly requires concentration on a single actual layer, not merely U_m→0. The extreme atom X=0 lies at U_m=sqrt(m), far outside bounded scales, and even all the limiting identities above do not bound it relative to 2^(1−m). The unrestricted original Conjecture 9.1 remains open. Proof is analytic; independent mathematical review and priority clearance are pending. No new original-problem count.
