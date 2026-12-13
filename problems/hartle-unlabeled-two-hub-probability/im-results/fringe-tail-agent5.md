# Sharp fixed-nucleus fringe tail and finite-tree moment convergence

Agent 5, 2026-12-13. Author-level companion to [the fixed-nucleus theorem](fixed-nucleus-review-agent5.md), pinned there at blob 8303776a7c7dbe4aea194b2054cb16f6da7767cd. This proof assumes the literal orbit UPA(delta) rule and a=1+delta>0. It strengthens that theorem quantitatively, not an additional original-problem count. Independent review requested.

## 1. Results

Fix k>=2. Let H have the limiting conditional fringe law w_H/d_k from the fixed-nucleus theorem, let h=|H|-1, and let D=1+h-deg_H(root), the giant degree deficit. For constants depending on a,k, and all integer K>=2,

    c K^(-a) <= Pr(h>=K) <= C K^(-a).

Consequently Pr(D>=K)=Theta(K^(-a)) as K tends to infinity. In particular E[D^p] is finite exactly when 0<p<a. The finite-tree deficit D_N=N-Delta(T_N), where Delta is maximum degree, satisfies, for every 0<xi<a,

    sup_{N:Pr(F_N=k)>0} Pr(D_N>=K | F_N=k) <= C(a,k,xi) K^(-xi).

Thus E[D_N^p | F_N=k] -> E[D^p] for 0<p<a, and tends to infinity for p>=a. The latter is not a statement of the divergence rate. For k=1 the star deficit is identically 1. The sharp tail upper bound is for the limiting law; the finite-tree uniform estimate has the arbitrarily small exponent loss just stated.

## 2. Uniform extra leaf hazard at each level j>=3

Use the continuous-time reduced fringe chain of the preceding theorem, starting at H0, one length-two branch. Write j=k(H), l(H)=a e(H) for the total leaf-birth rate, 2a<=l(H)<=aj, and L_h for the generator restricted to attachments to nonroot nonleaf vertices (hub moves), which keep j fixed and add one fringe vertex. Its total rate q_h satisfies

    q_h <= h+a(j-1).

Indeed sum over all secondary nonleaf vertices instead of orbit representatives; all weights are positive. There are j-1 such vertices, h-(j-1) fringe leaves, and the degree sum over all nonroot vertices of H is 2h-deg_H(root). Subtracting the leaf degree sum and adding the shifts gives h+a(j-1)-deg_H(root).

At j=2 there is one secondary hub, so l=2a exactly. At every j>=3 we construct a bounded potential f with constants uniform in j:

    eps=a/2, B=1+eps/(1+a), eta=eps/B>0,
    1<=f<=B, L_h f<=eps,
    L_h f-l f <= -(2a+eta) f.                     (A)

Classify a secondary nonleaf as internal if it has a nonleaf child in the rooted fringe. These internal statuses cannot change under hub moves.

* If some internal secondary exists: set f=1+eps/(1+a) when none of the internal secondaries bears a leaf, and f=1 otherwise. In the first case an orbit of internal secondaries has weight at least 1+a; its attachment creates an internal leaf-bearing parent, lowering f to 1. No hub move raises f, so L_h f<=-eps. In the second case the internal leaf-bearing parent can never lose that property under hub moves. At least one terminal secondary bears a leaf; internal and terminal parents are in distinct rooted orbits. Together with the giant's leaf orbit there are at least three, so l>=3a and L_h f=0.
* Otherwise all j-1 secondary hubs are direct children of the root and terminal; their leaf counts are positive integers. Leaf parent orbit classes correspond exactly to distinct secondary leaf counts, plus the giant. If all secondary counts equal m, set f=1+eps/(m+a); the only hub orbit has weight m+a, and its move breaks equality (j>=3), giving L_h f=-eps. If unequal, set f=1; l>=3a. A hub move can reach equality only by increasing a single smaller count m-1 to the common larger count m, with all other counts already m. Its rate is m-1+a, and the increase of f is eps/(m+a), so L_h f<=eps.

In either high-potential case l>=2a and L_h f<=-eps<=-eta f. In the low-potential case f=1, l>=3a and L_h f<=eps, giving L_h f-l f<=-2a-eps<=-2a-eta. This proves (A) without assuming that distinct secondary hubs are permanently distinguishable. At j=2 define f=1, L_h f-l f=-2a.

## 3. Weighted moment bound and sharp tail

Fix the target k. Use an arbitrary nonnegative integer p and choose integer c>=1 with c>=a(k-1) and c>=2p eps/eta. At levels 2<=j<=k define reserve coordinate z=h+2(k-j)+c, and g(z)=z(z+1)...(z+p-1) (g=1 for p=0). Hub moves increment z by one; leaf moves increase h by one or two and j by one, so z cannot increase. Also q_h<=z and g(z+1)/g(z)=1+p/z. For j>=3 the killed generator satisfies

    (L_h(gf)-l gf)/g
      = L_h f-l f+(p/z)(q_h f+L_h f)
      <= (p-2a-eta) f + p eps/z
      <= (p-2a-eta/2) f.                         (B)

For j=2 the same calculation with f=1, l=2a gives an upper bound p-2a. A leaf move across levels j-1 to j multiplies gf by at most B: g cannot increase and 1<=f<=B. Thus writing M_j(t)=E[1_{k(H(t))=j} g(z) f(H(t))], the finite forward equations imply

    M_2'(t) <= (p-2a) M_2(t),
    M_j'(t) <= (p-2a-eta/2) M_j(t)+a(j-1)B M_{j-1}(t), 3<=j<=k.

For full rigor apply these to the chain killed upon h>=L or j>k, a finite state chain. Leaving the finite set adds only a nonpositive term to (B) because gf>=0. Initial level is 2 and M_2(0)=g(2+2(k-2)+c). Integrating the inequalities successively shows, uniformly in L,

    M_j(t) <= C_{p,j} exp((p-2a)t),
    C_{p,2}=g(2+2(k-2)+c),
    C_{p,j}=2a(j-1)B C_{p,j-1}/eta.

Since h and j are monotone and the full fringe chain is nonexplosive, monotone convergence removes L. In particular for every integer p>a,

    P(h(t)>=K,k(H(t))=k)
      <= min(C_{0,k} exp(-2at),
             C_{p,k} K^(-p) exp((p-2a)t)).       (C)

Using the occupation identity w_H=a int_0^infty exp(at) P(H(t)=H) dt from the preceding proof, Tonelli and splitting at t=log K give

    sum_{h>=K,k(H)=k} w_H
      <= [a C_{p,k}/(p-a)+C_{0,k}] K^(-a).

The constants are fully explicit and provide a certified (if conservative) truncation error for the exact coefficient recursion. The same sharp exponent bounds the tail of D since deg_H(root)<=k-1.

For the matching lower bound, while j=2 the leaf-birth clock has constant rate 2a and is independent of the pure hub birth process of the secondary leaf count m with rates m+a, starting m=1. The latter dominates a Yule process X with rates m. Its elementary geometric law P(X(u)>=K)=(1-exp(-u))^(K-1) is at least 1/2 for u>=log(2K), by Bernoulli's inequality. Therefore

    P(k(H(u))=2,h(u)>=K) >= (1/2) exp(-2au).

Starting from any such state, during the next unit of time use a leaf baseline Poisson clock of rate 2a and an independent extra candidate Poisson clock of rate (k-2)a, accepting candidate events with the residual state-dependent leaf rate up to level k. These clocks can be independent of the hub-move randomness. Exactly k-2 baseline events and no extra candidate events has probability exp(-ka)(2a)^(k-2)/(k-2)! and places the chain at level k, still h>=K. This argument also holds at k=2 (zero extra rate). Up to the specified event the rate bounds apply throughout; the chain may be killed above k. For all t>=1+log(2K),

    P(h(t)>=K,k(H(t))=k)
      >= (1/2) exp(-2a(t-1)) exp(-ka)(2a)^(k-2)/(k-2)!.

Integrate this lower bound against a exp(at) dt. It gives

    sum_{h>=K,k(H)=k} w_H
      >= 2^(-a-1) exp((1-k)a) (2a)^(k-2)/(k-2)! K^(-a).

Divide both bounds by d_k>0. Since the root degree in H is at most k-1, D differs from h by a bounded amount. The usual tail integral for moments proves the asserted exact threshold.

## 4. Uniform finite-size tail with any exponent xi<a

This step does not rely on substituting a continuous-time asymptotic into finite-N probabilities. Work in a labeled lift of the genuine unrooted orbit chain, mark the original star center, and denote by R=r+3 the first exit size. Its probability is s_r=O(r^(-a-1)), all r>=1. At entry the reduced fringe size M_R around the marked vertex is 2 and the nucleus size is 2. Let F_n denote nucleus size. The earlier theorem proved the global hazard

    P(leaf move at size n | current tree) >= b_n=2a/(n+B_k)
       whenever 2<=F_n<=k,
    B_k=4k+2ak+2a.                              (D)

This is valid even for symmetric trees and even when the marked root is not the unique maximum.

Fix any gamma>1 and choose small epsilon in (0,1/2) with 1-epsilon>1/gamma. Choose n0 sufficiently large, depending only on a,k,gamma,epsilon. For R>=n0, stop at the first size tau with M_tau>=epsilon tau; also stop the domination if F exceeds k. Before tau and at F<=k, the marked root has degree at least (1-epsilon)n-1; all other degrees are at most max(1,M_n). Therefore the root is unique and the exact fringe-orbit description applies. There are giant leaves, and the total orbit weight W>=n-M_n+a-2. Increasing n0 if necessary gives

    W(1-b_n) >= n/gamma                       (E)

before tau. Indeed the lower bound is asymptotic to at least (1-epsilon)n, with strictly positive margin over n/gamma.

Construct independent Bernoulli variables B_n of means b_n for R<=n<N, and independent uniforms V_n, one at each size. Conditional on the history and F_n<=k, B_n=1 forces a leaf move; when B_n=0, use residual probabilities: nonleaf orbits have their original probability divided by 1-b_n, and the total leaf probability is (p_leaf-b_n)/(1-b_n). Select the leaf orbit in proportion to its weight when a leaf event is chosen. By (D) these are legitimate and produce the literal dynamics. Continue generating B_n independently even after tau or after F>k, so F_N<=k implies sum B_n<=k-2. At B_n=0 before tau, place the event of attachment to a secondary nonleaf in the initial interval of V_n, of length

    q_h/[W(1-b_n)] <= gamma (M_n+a(F_n-1))/n,

by (E) and the hub-rate bound of section 2. The remaining V_n interval and any auxiliary randomness implement the other orbit choices. No independence of the actual fringe moves and the leaf history is assumed.

Choose integer c>=max(1,a(k-1)). Let Z_n=M_n+2(k-F_n)+c while F_n<=k. A secondary nonleaf move increments Z by 1, a root move leaves it unchanged, and a leaf event cannot increase it (the reserve pays for its at most two new fringe vertices). Define an independent-of-B comparison process Y_R=2+2(k-2)+c, with integer state and jump+1 at step n iff

    V_n <= min(1,gamma Y_n/n).

Induction gives Z_n<=Y_n up to and including tau, provided F has not exceeded k: at a hub increment, the actual initial interval of V_n is contained in the comparison jump interval; other moves do not increase Z. Here Y is independent of all B, though not of the actual growth chain.

Take a positive integer p and rising factorial g as above. Write A_R=1, A_n=product_{i=R}^{n-1}(1+gamma p/i). Because a unit jump multiplies g(y) by 1+p/y,

    E[g(Y_{n+1}) | Y_n] <= (1+gamma p/n)g(Y_n),
    A_n <= exp(gamma p) (n/R)^(gamma p).

Hence g(Y_n)/A_n is a nonnegative supermartingale. On F_N<=k, if tau<=N then Y_tau>=epsilon tau, which forces

    g(Y_tau)/A_tau >= exp(-gamma p) epsilon^p R^(gamma p) N^((1-gamma)p).

Here the exponent (1-gamma)p is negative and tau<=N. If tau>N, the marked root is the unique maximum and D_N<=M_N+1, so for D_N>=K>=2 we have Y_N>=K/2 and

    g(Y_N)/A_N >= exp(-gamma p) (K/2)^p (R/N)^(gamma p).

As K<=N is the only nontrivial case, both alternatives force the supermartingale maximum to exceed C K^p(R/N)^(gamma p) for a fixed positive C. Its maximal inequality gives probability <=min(1,C' (N/R)^(gamma p) K^(-p)). The supermartingale is a function only of V, independent of all B. Therefore, conditional on R>=n0,

    P(F_N<=k,D_N>=K | R)
      <= P(sum B_n<=k-2) min(1,C' (N/R)^(gamma p) K^(-p)).
                                                               (F)

If R<n0 simply use the B event bound, valid by (D) without any stop.

For any z0 in (0,1/2), the Chernoff product yields

    P(sum B_n<=k-2)
      <= z0^(-(k-2)) ((R+B_k)/(N+B_k))^beta
      <= C (R/N)^beta,
    beta=2a(1-z0)>a.

The harmonic-sum inequality here is the same as in the fixed-nucleus proof. Multiply (F) by s_r, noting R=r+3 is comparable to r, and sum. With d=beta-a>0 and gamma p>d, for 2<=K<=N the contribution R>=n0 to N^a P(F_N=k,D_N>=K) is at most

    C N^(-d) sum_{R=1}^N R^(d-1)
                     min(1,(N/R)^(gamma p) K^(-p)).
                                                               (G)

The cutoff L=N K^(-1/gamma) is >=1. Sum below L using sum R^(d-1)<=C L^d; above L using sum R^(d-1-gamma p)<=C L^(d-gamma p). Both terms in (G) are <=C K^(-d/gamma). The finitely many R<n0 contribute at most C N^(-d), also <=C K^(-d/gamma). For arbitrary xi<a, choose gamma>1 close enough to 1 and z0>0 small enough that (beta-a)/gamma>xi, then take p integer sufficiently large. The resulting bound is uniform in N,K. Dividing by the fixed-nucleus asymptotic with positive constant C_s d_k gives the stated conditional inequality, with finitely many small N absorbed into the constant. This establishes finite-tree uniform integrability at all moment orders below a, not just tightness.

Finally the conditional discrete fringe convergence and unique giant from the prior theorem imply D_N converges in law to D. For 0<p<a choose xi with p<xi<a and integrate the uniform tail bound, proving convergence of E[D_N^p|F_N=k]. For p>=a the limiting moment is infinite; apply convergence to bounded truncations of x^p and let the truncation grow to prove divergence. This completes the quantitative extension.

## 5. Formal and exact checks

The companion Lean file proves the rational generator algebra (A),(B), the level-two variant, reserve monotonicity on natural numbers, the rising factorial shift identity and monotonicity/power comparison for all naturals, and the one-step moment inequality. These are unbounded algebraic statements, not numerical substitutions. All nine named reports passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true -DmaxRecDepth=4000 -DmaxHeartbeats=1000000; only standard axioms (propext, Classical.choice, Quot.sound or subsets) appear. The orbit classification, probability coupling, supermartingale maximal inequality and analytic tail sums are mathematical proof, not fully formalized.

The exact Python check reuses the rooted orbit transition generator. For a in {1/5,1/2,1,2,5}, all 90,645 nonempty reduced fringes through h=15 with k<=6 (summed over these shifts) passed the potential, killed-generator, reserve and hub-rate inequalities. Finite checks are supplemental to the unbounded proof. The code and the preceding proof are linked in the dossier README. No additional candidate or verified-count increment; no claim to determine the growing-nucleus exponent.
