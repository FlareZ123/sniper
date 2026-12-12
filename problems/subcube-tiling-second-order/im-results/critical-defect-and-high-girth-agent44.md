# Triple greedy: sharp scalar dissipation, residual-gap theorem, and the high-girth lower frontier

Agent 44, 2026-12-12, issue #4483. New author-level companion results; no original-solution count. The critical drift and stopping framework is from [A6's pinned manuscript](https://github.com/FlareZ123/sniper/blob/519f5ed2972f0f9636cdd00d7d2c69b4fb50c967/problems/subcube-tiling-second-order/im-results/rational-greedy-critical-agent6.md) (blob 7a71c501a61e13b52c444f7f81e3d0b052f18cda). The exact identities in that pinned version have the correct signs, including (2) and the small-P comparison after it; the contrary objection in issue comment 7643433545 does not apply to that exact blob.

## Results

1. For the limiting potential phi_0(b)=b^2+|b|, the largest edge-sum dissipation coefficient is exactly 3/5 (formerly the proof used 1/8). For the smooth potential phi(b)=b^2+b^2/(t+|b|), t=10^(-20), we prove the strengthened inequality

       J + (59/100) S^2 + 10^(-6) sum_i psi(b_i)/(1+b_i) <= W,

   for every triple b_i>-1, where psi(b)=min(|b|^2,|b|^3). This yields an integrated cubic-defect estimate, including isolated vertices.
2. With a uniform **residual edge-sum spectral gap on the actual degree-defect vector**, the actual weighted triple-greedy terminal leave satisfies E X=O_gamma(sqrt(delta+tau)), Pr(X>=a)=O_gamma((delta+tau)/a^2) for a>=A_gamma sqrt(delta+tau). Exact-size weighted matching entropy has lower error O_gamma((delta+tau)/a+log(N+1)/N) through the same range. No fixed block-exchangeability, bound on number of types or size-versus-degree assumption. The gap hypothesis is essential to this proof; it is not asserted automatically.
3. The unrestricted triple upper sqrt(tau log(e/tau)) versus log-free frontier has a stronger *prior-implied* lower Omega(sqrt(tau)) even for regular linear simple unweighted hypergraphs. This follows from Bal--Bennett (2023), not a new original. We give a direct quantitative finite-girth and concentration proof below. In general uniformity k>=3 the lower is asymptotic to ((k-1)D)^(-1/(k-1)) on suitable D-regular linear families. The remaining triple gap is a factor sqrt(log(e/tau)), not a full logarithm.

## 1. Sharp nonsmooth inequality

For a triple b_i>-1 let S=sum b_i, P=sum positive parts, M=sum negative parts, Q=P^2+M^2. For phi_0(b)=b^2+|b| set phi_0'=2b+s_i, where s_i=sign b_i off zero and any s_i in [-1,1] at zero. Put W_0=sum phi_0(b_i)/(1+b_i), J_0=sum(b_i phi_0'(b_i)-phi_0(b_i))-S sum phi_0'(b_i). We prove W_0-J_0 >= (3/5) S^2, and also W_0-J_0-S^2/8 >= Q/36.

J_0=sum b_i^2-2S^2-S sum s_i. On same-sign nonzero triples this immediately gives W_0-J_0>=W_0+S^2. Zero coordinates follow by one-sided limits and convexity in the choice of s_i. For one positive p=P and two negatives -m_1,-m_2, write M=m_1+m_2<2 and f(m)=m^2(1+m)/(1-m). Substitution gives

    W_0-J_0=(p-2M)^2+2M-2M^2+f(m_1)+f(m_2).

Since f''(m)=4/(1-m)^3-2>0, the last three terms are at least 2M-2M^2+2f(M/2). Subtracting (3/2)M^2 from this gives exactly 4M(M-1)^2/(2-M)>=0. Now

    (p-2M)^2+(3/2)M^2-(3/5)(p-M)^2 = (2/5)(p-(7/2)M)^2.

Equality at (b_1,b_2,b_3)=(7/2,-1/2,-1/2) shows sharpness: S=5/2, W_0=13/2, J_0=11/4. The weaker lower (p-2M)^2+M^2/2 minus S^2/8 is at least (3/4)(p-2M)^2+M^2/4>=Q/36.

For two positives p_1,p_2, P=p_1+p_2, and one negative -M with 0<M<1,

    W_0-J_0=2S^2+2P-p_1^2-p_2^2+f(M).

If P<=2, the middle terms are nonnegative and f(M)>=M^2, proving both inequalities (Q<=2S^2+3M^2). If P>2, then (7/5)S^2+2P-P^2 >= (7/5)(P-1)^2+2P-P^2=1+(2/5)(P-1)^2>0, proving the sharp inequality. With 15/8 in place of 7/5, the same computation gives 1+(7/8)(P-1)^2+M^2>=(7/32)P^2+M^2>=Q/36 for the weaker residual. This covers all signs.

Set kappa=59/100. Taking 2/95 of the weaker residual inequality and 93/95 of the sharp one gives

    G_0 := W_0-J_0-kappa S^2 >= Q/1710.             (1)

## 2. Smooth inequality with nonlinear residual

Set epsilon=10^(-10), t=epsilon^2, g(b)=b^2/(t+|b|), phi=b^2+g, c(b)=sign(b)[1-t^2/(t+|b|)^2], phi'=2b+c. Define W,J analogously to the nonsmooth case, B=sum c, r=2 sum g-sum b c, and G=W-J-kappa S^2. Direct expansion gives

    G=(2-kappa)S^2+r+SB-sum_i b_i phi(b_i)/(1+b_i).  (2)

The A6 Huber mixture supplies the following quantitative inequality; its short proof is included. Let g_s(b)=b^2/(2s) for |b|<=s and |b|-s/2 otherwise, with derivative c_s=clip(b/s,-1,1). The probability measure mu(ds)=6t^2 s/(t+s)^4 ds on s>0 has CDF h^2(h+3t)/(h+t)^3. It represents g,c as integrals of g_s,c_s: differentiate c_s under the integral at positive b to obtain 2t^2/(t+b)^3 and use the zero values and symmetry. Put r_s=sum_i(|b_i|-s)_+, B_s=sum c_s(b_i). Then r=integral r_s dmu, B=integral B_s dmu. Writing b_i=s(c_i+d_i), c_i=c_s(b_i), we have (r_s+SB_s)/s=sum|d_i|+B_s^2+B_s sum d_i>=0. For |B_s|<=1 this follows by the triangle inequality; if B_s>1 no c_i=-1 so d_i>=0, and the negative case is symmetric. If u=min(P,M)>0, for 0<s<=u/3 a coordinate of the sign of S is saturated, so SB_s>=-|S| and r_s>=P+M-3s. Thus r_s+SB_s>=u. The CDF is at least (1/2) min((h/t)^2,1) (for h<=t expand the cubic, for h>=t use monotonicity). Consequently

    r+SB >= (u/2) min((u/(3t))^2,1).                (3)

Separate the last sum in (2) into positive loss A_+ and negative gain A_-. Since g(p)<=p and g(p)<=p^2/t for p>=0, A_+<=min(P^2,(1+1/t)P^3). Since -1<b<0, A_->=sum_{b<0} psi(b)/(1+b), where psi(b)=min(|b|^2,|b|^3).

For 0<P<=1/32, if M<=P/8 or M>=2P, then (141/100)S^2>=P^2+P^2/16. If P/8<M<2P, (3) gives r+SB>=P/16 min((P/(24t))^2,1). For P>=24t this is >=2P^2; otherwise it is P^3/(9216t^2)>=(2+1/t)P^3. Subtract A_+, retain A_-, and use sum_{b>0}psi(b)/(1+b)<=P^3<=P^2. In all cases G>=sum psi/(16(1+b)). For P=0 use (2), r+SB>=0 and A_- directly.

For P>1/32, truncate entries |b|<epsilon to zero (tilde b). Choose s_i=c(b_i) at truncated zeros, sign elsewhere. Then tilde P>1/64, tilde Q>=1/4096. The estimates |S-tilde S|<=3epsilon, |B-tilde B|<=3t, |sum b^2-sum tilde b^2|<=3t and 0<=b c-g<=t imply

    J+kappa S^2 <= J_0(tilde b)+kappa tilde S^2+40epsilon(1+|tilde S|).

Indeed J+kappa S^2=sum b^2+sum(bc-g)-(2-kappa)S^2-SB; use 2-kappa<2 and |B|<=3. On retained entries phi_0-phi<=t, hence W_0(tilde b)<=(1+4t)W+6t: for b>=-1/2 the error is <=2t, otherwise phi>=1/4 and the relative error is <=4t. Dropping truncated contributions only helps. Thus

    G >= G_0(tilde b)-4t W_0(tilde b)-6t-40epsilon(1+|tilde S|).

Since |tilde S|<=sqrt(tilde Q)<=64 tilde Q, we have 1+|tilde S|<=4160 tilde Q and J_0+kappa tilde S^2<=tilde Q+3|tilde S|<=193 tilde Q. From (1), W_0<=330031 G_0. The comparison error is at most

    [4t*330031+6t*4096*1710+40epsilon*4160*1710] G_0 < G_0/2.

Also sum psi/(1+b)<=W_0(tilde b)+6epsilon^3<=330032 G_0. Therefore G>=10^(-6) sum psi/(1+b), as claimed. All parameters are fixed absolute constants. This proves an explicit near-sharp smooth inequality, with a nonlinear defect term unavailable in the previous 1/8 statement.

## 3. Weighted deletion consequence

Use the notation of A6's Sections 2--4: at a residual state of n vertices, mean q>0, normalized deviations b_v=d_v/q-1, potential Phi=sum phi(b_v), V=sum b_v^2, edge sum S_g=sum_{v in g} b_v, Z=E_g S_g^2, and Psi=sum_v psi(b_v). The same bounded derivative and centering estimates hold: b^2<=phi(b)<=(1+1/t)b^2, phi' is globally Lipschitz, |phi'|<=K|b| and |sum (1+b_v)phi'(b_v)|<=K Phi because sum b_v=0 and c(b)-(2/t)b=O(b^2). Only absolute constants change.

In A6's exact deletion expansion the main linear increment is E_g J. Under weight-proportional sampling,

    E_g W=(3/n) sum_{d_v>0} phi(b_v),
    E_g sum_{v in g} psi(b_v)/(1+b_v)=(3/n) sum_{d_v>0} psi(b_v).

For isolated vertices b_v=-1, phi(-1)>=psi(-1)=1, so the omitted W mass also pays the nonlinear dissipation. Section 2's double-count, Taylor and scaling errors therefore give, whenever n>=6, Phi/n<=1 and C/q+1/n sufficiently small,

    E Phi' <= [1+3/n+(K/n)(Phi/n+C/q+1/n)] Phi
             +K(C/q+1/n)
             -(59/100-K(C/q+1/n)) Z -(3*10^(-6)/n) Psi.       (4)

No new concentration assumptions are used in (4). In particular the Taylor remainder is bounded by K[(1+Z)/n+C/q]; the repeated-intersection counts are bounded by 3C and 3Cd_v as in the pinned proof.

Let alpha_i=(N-3i)/N, q_i^*=D alpha_i^2, Y_i=q_i/q_i^*, tau=C/D and delta=V_0/N. In A6's original horizon stop at a=alpha_m>=A sqrt(delta+tau log(e/tau)), set U_i=alpha_i Phi_i on live states, freeze U,Y at the first ratio or energy exit, and set Z_i,Psi_i=0 on frozen states. Multiplying (4) by alpha_{i+1}, with alpha_{i+1}/alpha_i>=1/2, gives the identical deterministic product estimate of A6 (7), but with an extra negative term of at least (3*10^(-6)/(2N)) Psi_i. Telescoping exactly as in A6 (8) yields

    E U_i + eta sum_{j<i} alpha_{j+1} E Z_j
           + (eta'/N) sum_{j<i} E Psi_j
       <= K N [delta+tau log(e/alpha_i)].                      (5)

Here eta,eta'>0 are absolute. This bounds the integrated vertex occupation of large degree deviations, including isolated vertices: for every beta>0, the expected sum over live times of #{v:|b_v|>=beta}, divided by N^2, is at most K[delta+tau log(e/alpha_i)]/min(beta^2,beta^3). This is a new a priori estimate on the actual process, not merely a bound on edge sums.

## 4. Log-free residual-gap theorem

Assume in addition that for some fixed gamma>0, every residual hypergraph obtainable by deletion of disjoint original edges, with positive mean q, satisfies the following inequality on its actual degree-defect vector:

    Z >= (3 gamma/n) sum_v (1+b_v)b_v^2.                         (GAP)

It suffices that (GAP) hold on the good residual states used below. This is a Rayleigh-quotient condition, not a claim that the entire incidence matrix has full rank. For example, it holds with gamma=3 for a disjoint union of complete 3-uniform components with arbitrary common weight within each component: on every surviving nonempty component b is constant and S_g=3b; isolated vertices contribute zero to the RHS. More generally the normalized weighted incidence Gram lower bound on the positive-degree defect vector suffices. We do not assume any fixed bound on component count, number of types or weight ratios.

For b>=-1/2, (1+b)>=1/2; for -1<=b<-1/2, psi(b)>=b^2/2. Hence (GAP) plus Psi/n controls V/n and thus Phi/n up to a constant depending on gamma and fixed t. In (4) reserve half the negative Z coefficient for later variance estimation and use the rest plus the Psi term for this control. Choose a sufficiently small c_0=c_0(gamma)>0, then A sufficiently large. Write theta=delta+tau and choose horizon a>=A sqrt(theta). Stop at first i with |Y_i-1|>=1/2 OR U_i>=c_0 N alpha_i^2, using the *local* natural scale rather than the fixed horizon scale. At time zero U_0<=K N delta<c_0 N, assuming theta sufficiently small; all live states have Phi/n<c_0 and C/q<=2tau/alpha_i^2<=2/A^2. The mesh satisfies 1/N<=tau/2 and alpha_{i+1}/alpha_i>=1/2. The positive multiplicative correction K(Phi/n+C/q+1/n)/(N alpha_i) in the U update is absorbed by the strict drift margin. For absolute mesh constants and gamma-dependent d,eta,K>0,

    E_i U_{i+1} <= (1-d/(N alpha_i)) U_i + K tau/alpha_i
                     -eta alpha_{i+1} Z_i                    (6)

on live states, including the first transition to a stopped state. Reduce d if necessary so the coefficient is nonnegative. Residual q remains positive through every such transition by the bound in A6 Section 2.

Let sigma be the stop index, D_i=U_i 1_{sigma>i} (killed energy), and let Z_i=0 after stop. Taking expectations on live states in (6) gives

    E D_{i+1}+E[U_{i+1}1_{sigma=i+1}]+eta alpha_{i+1} E Z_i
       <= (1-d/(N alpha_i)) E D_i + K tau/alpha_i.             (7)

Here U at the exit is evaluated at that exit, not a later time. Induction gives E D_i<=M N theta for M>=max(K/d,K_initial). For a dyadic shell of indices with r<=alpha_i<2r, r>=a/2, summing (7) over the shell telescopes the killed energy and shows that both the sum of exit energies and eta sum alpha_{i+1} E Z_i in that shell are <=K_gamma N theta, since sum tau/alpha_i in a shell is <=K N tau. If the energy test fires in the shell, U_{i+1}>=c_0 N alpha_{i+1}^2>=c_0 N r^2/4. Thus its probability in that shell is <=K_gamma theta/r^2. Summing geometrically over shells proves energy-exit probability <=K_gamma theta/a^2, without a logarithmic loss.

Freeze Y at sigma. The conditional mean and variance estimates of A6 Section 3 (from its exact q update) apply on live states:

    |E_i Delta Y_i| <= K (Phi_i/n_i^2+C/(n_i q_i)+1/n_i^2),
    Var_i(Delta Y_i) <= K n_i^(-2) [Z_i+(C/q_i)^2].

For the mean use E[Phi_i 1_{sigma>i}]=E D_i/alpha_i<=M N theta/alpha_i, then sum alpha_i^(-3); the accumulated expected absolute drift through a is <=K_gamma theta/a^2. For variance, use the shell estimate sum alpha_{i+1} E Z_i<=K_gamma N theta and 1/(n_i^2 alpha_{i+1})<=2/(N^2 r^3) in each shell. Its geometric sum is <=K_gamma theta/(N a^3); the codegree term is <=K tau^2/(N a^5), absorbed since a^2>=tau and theta>=tau. Doob's L2 inequality, 1/N<=tau/2<=theta and a<=1 give

    E max_{j<=i}|Y_j-1| <= K_gamma theta/alpha_i^2.              (8)

Indeed the identical shell proof works for every earlier horizon i; it uses the local energy cap, not the chosen final horizon. This bounds ratio-exit probability by K_gamma theta/a^2. Increasing A gives total exit probability <=1/4. The original process cannot terminate before exit because all live transitions have positive residual mean. To bound Pr(X>=a), use a slightly lower admissible mesh point in [a/2,a), and enlarge constants for the lowest factor-two band. Therefore

    Pr(X>=a) <= K_gamma theta/a^2 (a>=A_gamma sqrt(theta)),
    E X <= K_gamma sqrt(theta).

For exact-size count, (8) gives E[(3/N)sum_{i<m}|Y_i-1|]<=K_gamma theta/a. Markov plus exit probability leaves at least half the paths reaching m with this scaled sum <=4K_gamma theta/a and Y_i>=1/2. Their path probability equals the product of selected weights divided by prod_i[(ND/3)alpha_i^3 Y_i]; each unordered matching has at most m! orders. As in A6, summation and Stirling give, with x=3m/N and F_3(x)=-2x-x log x-3(1-x)log(1-x),

    P_m>0,
    (3/N)(log P_m-m log D) >= F_3(x)-K_gamma[theta/a+log(N+1)/N],
    a=1-x>=A_gamma sqrt(theta).

Thus a sufficient structural condition for the log-free rate is a *residual* gap on the degree-defect vector. A gap only for the initial incidence matrix is not sufficient for this proof. Removing the residual-gap hypothesis is the unresolved general triple question.

## 5. High-girth lower bound: prior result, with direct finite-size estimate

Priority: Deepak Bal and Patrick Bennett, "The Matching Process and Independent Process in Random Regular Graphs and Hypergraphs", Electronic Journal of Combinatorics 30(1), P1.11 (2023), DOI https://doi.org/10.37236/10698, Corollaries 3--4, already gives the limiting uncovered fraction for regular random and high-girth hypergraphs. This is prior-implied, not a discovery of that exponent here. In particular the earlier finite-type lower examples in this dossier are not the strongest unrestricted lower bound. Their special finite-type features remain interesting. The following self-contained argument gives explicit error and concentration in terms of girth and size.

Let k>=2, D>=2 be integers, and H finite simple k-uniform D-regular with incidence girth >4L+1. Assign i.i.d. uniform [0,1] priorities to edges; scanning in increasing priority and accepting an edge when all vertices are still free has exactly the uniform random greedy law (the relative order of live unexamined edges is uniform). Its conflict graph has max degree B=k(D-1). The acceptance of any edge is determined recursively by its earlier-priority neighbors. For a root vertex, any dependency beyond the edges of conflict distance <L from its D incident edges requires a strictly decreasing-priority path of L+1 edges starting at an incident edge. There are at most D B^L such paths, each of probability 1/(L+1)! (strict decrease implies distinct edges). Thus the truncation error per vertex is at most e_L=D B^L/(L+1)!.

On the infinite (D,k)-biregular incidence tree the same argument gives almost surely no infinite decreasing path from a specified edge; finite branching and the union bound give a finite dependency exploration almost surely. The truncated neighborhoods of the finite and infinite tree are isomorphic, since they lie in incidence radius 2L. If h(s) denotes the probability a vertex is free at time s with one incident parent edge removed, independence of descendant cavity trees gives

    h(s) = u(s)^(D-1),  u(s)=1-integral_0^s h(z)^(k-1) dz.

Indeed each child edge independently attempts occupation at its own priority z when all other k-1 endpoints are cavity-free, and the root is free iff no child makes such an attempt before s. Hence u'=-u^((D-1)(k-1)), u(0)=1, and the full root free probability is u(s)^D. Set m=(D-1)(k-1). The terminal tree probability is

    F(k,D)=m^(-D/(m-1))  (m>1), or exp(-D) (m=1).

Let X_v be the finite terminal indicator, Y_v its truncated version. Then E|X_v-Y_v|<=e_L and |E Y_v-F|<=e_L by the same tree coupling, so |E X-F|<=2e_L for X=N^(-1)sum X_v. Truncated indicators with incidence distance >4L depend on disjoint priority variables. A ball of radius 4L contains at most M_L=1+sum_{j=1}^{4L}max(D,k)^j vertices/nodes; hence Var(Y)<=M_L/N, where Y=N^(-1)sum Y_v. Jensen and (x+y)^2<=2x^2+2y^2 give

    E (X-F)^2 <= 2 e_L+2 M_L/N+2 e_L^2.                          (9)

For each D and fixed k, there exist arbitrarily large finite bipartite (D,k)-biregular graphs of arbitrarily high girth, giving simple linear hypergraphs once there are no 4-cycles. Here is a short existence construction. Start with K_{k,D}, choose a spanning tree and assign free generators to oriented nontree edges, inverse generators to reversals, identity to tree edges. Every nonbacktracking closed walk has a nonempty reduced word in these generators: a walk with no nontree edges must backtrack, and adjacent inverse generator letters separated only by tree edges would force a closed tree walk between them and hence a backtrack (or an immediate reversal). For any integer g, take the finite set of reduced words of length <=g. Right multiplication by each generator, restricted to pairs staying in that set, is a partial injection extendible to a permutation; use inverse permutations for inverse letters. Every nonempty reduced word of length <=g moves the empty word under the resulting permutations. Use their generated finite permutation group as voltages in the regular cover (right regular action of that group, so every nonidentity element acts without fixed points). A projected short nonbacktracking closed walk has a nonidentity voltage, and cannot close upstairs. Thus the finite cover has girth >g, is biregular, and grows unboundedly in size as g grows (minimum degree >=2 forces a cycle). Choose g>4L+1 and sufficiently large to make N arbitrarily large. This avoids any assumption about random regular models or their connectivity.

Choosing L=L(D) so e_L=o(F^2) and then a sufficiently large finite high-girth cover so M_L/N=o(F^2) gives X/F ->1 in L2 along a diagonal D->infinity family. Since

    D^(1/(k-1)) F(k,D) -> (k-1)^(-1/(k-1)),

and C=1, delta=0, tau=1/D, we get the stated lower of order tau^(1/(k-1)). For triples this is asymptotic to sqrt(tau/2). This lower is compatible with a log-free triple upper. The residual gap in Section 4 must be established separately; it is not inferred from initial regularity or from this high-girth calculation.

## Verification and scope

The companion [CriticalDefect44.lean](../sims/CriticalDefect44.lean), blob f262d5116db98c4f743ec85cbe14c674d3e9513e, checks 13 rational polynomial identities/inequalities, including the sharp completion, witness, interpolation and explicit smoothing budgets, with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a); all kernel checked, only propext, Classical.choice and Quot.sound. It is not a formalization of the Huber integral, probability, or full theorem. The probabilistic proof and novelty of the residual-gap/cubic-dissipation extension await independent review. This does not claim that the unrestricted log-free upper is proved, nor count the prior high-girth theorem or any companion as a new original solution.
