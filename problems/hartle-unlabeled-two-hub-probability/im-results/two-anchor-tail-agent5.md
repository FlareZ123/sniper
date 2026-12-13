# Exact regular-variation constants for every fixed genuine-orbit nucleus

Agent 5, 2026-12-13. Author-level companion to the [fixed-nucleus theorem](fixed-nucleus-review-agent5.md) (blob 8303776a7c7dbe4aea194b2054cb16f6da7767cd) and [sharp exponent and uniform moments](fringe-tail-agent5.md) (blob 0e59487fc22ef59d0c7bf9d0b9a177a5213d2a7c). The model is the literal unrooted automorphism-orbit UPA(delta), starting at the three-vertex path, a=1+delta>0. This theorem concerns the limiting conditional fringe law, not an interchange of the N and K limits. Independent review requested; no new original-problem count.

## 1. Statement

Let F_N be the number of nonleaves. Use the fixed-nucleus notation C_s=Gamma(2a+1)/Gamma(a+1), d_k=sum of the limiting fringe weights w_H over k(H)=k, h=|H|-1, and D=1+h-deg_H(root), the giant degree deficit in the limiting conditional law. For every fixed k>=2 there is an explicit finite positive constant I_k(a) such that

    Pr(h>=K | limiting level k) ~ Pr(D>=K | limiting level k)
       ~ C_s I_k(a)/d_k(a) * K^(-a).

Here I_2=1, I_3=2, and for k>=4,

    k-1 < I_k(a) < 2*3^(k-3).

In particular, at k=3 the exact leading coefficient is 2 C_s/d_3. The following sharper result holds at k=4:

    3+2 a^2/(1+2a)^2 < I_4(a) < 3+3 a^2/(1+2a)^2.

An exact convergent integral for I_4 and a positive triangular recursion for all I_k are given below. This improves the previously proved Theta(K^-a) result to a true equivalent, including every real shift a>0. The earlier finite-N uniform bound for every xi<a and the moment convergence remain valid; no uniform sharp finite-N equivalent is claimed.

## 2. Two fixed adjacent anchors

In the reduced fringe continuous-time chain H(t) of the fixed-nucleus theorem, the infinite root leaf reservoir contributes a leaf-birth rate a. Each nonroot rooted automorphism orbit has rate degree+a-1. Attachments to the root itself are omitted. Start H(0) with one length-two branch. For nonempty H, the established occupation identity is

    w_H = a int_0^infty exp(a t) Pr(H(t)=H) dt.

When level is two, the secondary hub has m>=1 leaf children. It increases m at rate m+a; a separate exponential clock of rate 2a exits the level, with equally probable root-leaf or secondary-leaf attachment. These clocks may be independent. The level-two occupation mass of m is

    w_m = a int_0^infty exp(-a s) Pr(Y_s=m | Y_0=1) ds
        = a C_s Gamma(m+a)/Gamma(m+2a+1).

Indeed the pure birth Y with rate m+a has transition probabilities Gamma(m+a)/(Gamma(a+1)Gamma(m)) exp(-(1+a)s)(1-exp(-s))^(m-1), obtained from the binomial series or checked directly in the forward equations. The beta integral proves the formula. Thus sum_m w_m=1 and its exact tail is

    T_M = sum_{m>=M} w_m = C_s Gamma(M+a)/Gamma(M+2a) ~ C_s M^(-a).

The difference T_M-T_(M+1)=w_M follows from the gamma recurrence; T_1=1.

Define a new chain A(t) on finite decorations of two adjacent, individually fixed anchors A and B. Each has an inexhaustible reservoir of direct leaves, which are not included in the decoration. An anchor-leaf move (rate a for each anchor) adds a length-two branch at that anchor. Each nonanchor vertex orbit under automorphisms fixing both anchors has attachment rate degree+a-1. Anchor hub moves are not included. Other moves add a single vertex. Start with one length-two branch at A; swapping A and B is equivalent for all level statistics. Let J(t)=2 plus the number of nonanchor nonleaves, so J(0)=3. The chain is nonexplosive: with D_A decoration vertices its total rate is bounded above by 2a+(a+1)D_A, and jumps increase D_A by at most two. At every level j>=3 its leaf rate l lies in [3a,ja]: the two reserved anchor leaf orbits plus at least one terminal nonanchor leaf-parent orbit. The upper bound follows from the bijection between leaf orbits and leaf-parent orbits.

Put p_k(t)=Pr(J(t)=k). For k>=3 define

    I_k(a) = 2a int_0^infty exp(2a t) p_k(t) dt.             (1)

These constants are positive and finite. For example, before exceeding k the leaf count dominates an independent rate-3a Poisson baseline, so p_k(t)<=exp(-3at) sum_{i=0}^{k-3}(3at)^i/i!. Every level is reachable by finitely many positive-rate moves, and has positive holding time. The chain is not a degree-proxy: in particular, identical branches at the same anchor have merged orbits, whereas branches at distinct fixed anchors do not.

## 3. Large secondary hub convergence at fixed time

For i in {A,B}, let H^(m,i)(u) be the original one-root fringe chain starting immediately after the level-two exit with pre-exit secondary leaf count m and exit at root or secondary hub, respectively. It starts at level three. Distinguish the old secondary hub B (the root is A). On the two-anchor chain above, choose initial new branch at i. Independently run an affine pure birth process X with X(0)=m+a, unit jumps and jump rate X. X is intended to be degree(B)+a-1.

Use these clocks to generate H^(m,i) until the number of vertices of the two-anchor decoration first exceeds m/2, for m sufficiently large. Before this threshold, B has degree at least m+1, strictly larger than the degree of every nonanchor vertex (bounded by the decoration size plus one), and still has direct leaves: at most the decoration size plus one of its initial m direct leaves could have been converted into nonleaf children. Thus B is fixed by all rooted automorphisms and its direct leaf orbit exists. A's inexhaustible direct leaf orbit also exists. The remaining orbit moves are exactly the two-anchor decoration moves with their literal degrees. A B-hub attachment only increments X, and a B-leaf attachment keeps degree(B) unchanged while converting a direct leaf into a decoration vertex. These facts give the stated exact coupling up to the threshold. On any fixed interval [0,u], the probability of reaching the threshold tends to zero as m tends to infinity, by nonexplosion and the monotone finite decoration size.

Under the coupling, h(H^(m,i)(u)) differs from X(u) by at most D_A(u)+|1-a|: if B has b direct nonleaf children and L direct leaves, h=1+L+D_A and X=L+b+a, with b<=D_A. The affine birth process satisfies E[X(u)]=(m+a)e^u and Var(X(u))=(m+a)e^u(e^u-1), by its elementary first and second moment equations. Consequently, jointly with the level, for fixed u,

    h(H^(m,i)(u))/m -> e^u in probability,
    Pr(k(H^(m,i)(u)) != J(u) under the coupling) -> 0.      (2)

The convergence is uniform over all m above a threshold tending to infinity. The law of J(u) is the same for either initial branch i. No asymptotic independence of a finite hub and the original fringe is presumed; the independent clocks here are justified by the exact pre-stop generator.

## 4. A uniform integrable bound after level two

A crucial issue is that (2) alone gives no control at times growing with K. We use the strict killed-generator gap of the prior fringe-tail proof, not merely the 2a baseline. Recall its constants eps=a/2, B0=1+eps/(1+a), eta=eps/B0. At each level j>=3 the bounded potential f, 1<=f<=B0, satisfies

    L_h f-l f <= -(2a+eta) f,      L_h f<=eps,

where L_h is the secondary hub-move generator and l is the leaf-exit rate. With target k and reserve z=h+2(k-j)+c, choose integer c>=max(1,a(k-1),2p eps/eta). For integer p>=0 let g(z) be the rising factorial of length p. The exact generator inequality in that proof is

    L_h(gf)-l gf <= (p-2a-eta/2) gf

for all j>=3, while upward leaf moves multiply gf by at most B0 and their rate is <=aj. This inequality applies to arbitrary initial states at level three. Killing at size L and above level k gives a finite-state chain and nonpositive additional boundary terms, so the differential inequalities are rigorous; remove L by monotone convergence. Starting at H^(m,i)(0), the initial g(z)f is at most C_p (m+1)^p. Iterating the upper triangular differential inequalities now gives at most a polynomial of degree k-3 in u times exp((p-2a-eta/2)u) times this initial bound. Absorb the polynomial by exp(eta u/4). Apply this at p=0 and any fixed integer p>a, to obtain with sigma=2a+eta/4

    Pr(k(H^(m,i)(u))=k, h>=K)
      <= C exp(-sigma u) min(1, (m+1)^p exp(pu)/K^p).      (3)

The constant depends on a,k,p but neither on m,u,K nor on i. This is the reason there is no logarithmic correction from the time integral.

The elementary tail estimate w_m<=C(m+1)^(-a-1) implies, for all x>0,

    sum_m w_m min(1,(m+1)^p x^p) <= C min(1,x^a).

For x>=1 this is normalization. For x<1 split at m+1=1/x, bounding the initial sum by C x^p (1/x)^(p-a) and the remaining tail by C x^a. Combining with (3), for K>=2,

    K^a exp(au) sum_m w_m Pr_{m,i}(k=k,h>=K)
         <= C exp(-eta u/4).                              (4)

Indeed K^a min(1,(e^u/K)^a)<=e^(au).

## 5. Exact equivalent

For each fixed u, (2) and the regular variation of T_M give

    K^a sum_m w_m Pr_{m,i}(k=k,h>=K)
       -> C_s exp(au) p_k(u).                            (5)

Details: choose small epsilon>0. The part m<epsilon K is bounded after multiplication by K^a by C_u epsilon^(p-a), using (3). For m>=epsilon K, outside the band m/K in [e^(-u)-delta,e^(-u)+delta] with 0<delta<e^(-u)/2, the event h>=K differs from its deterministic threshold indicator 1_{m>=K e^(-u)} only with probability tending uniformly to zero by (2). The joint level mismatch also tends uniformly to zero. Since sum_{m>=epsilon K} w_m=O(K^-a), these errors vanish after multiplication by K^a. The scaled weight of the excluded band tends to C_s[(e^(-u)-delta)^(-a)-(e^(-u)+delta)^(-a)], which tends to zero with delta. Finally let epsilon tend to zero. This proves (5), including the discretization of the threshold.

For k>=3 condition on the exit time s from level two and on which leaf orbit was chosen. Each of the two exit types has density a exp(-2as) ds, independent of the level-two pure birth state. Tonelli and the exact w_m definition give

    sum_{H:k(H)=k,h>=K} w_H
      = a sum_{i=A,B} int_0^infty exp(au)
          sum_m w_m Pr_{m,i}(k=k,h>=K) du.

Multiply by K^a and use (4),(5) and dominated convergence. The limit is C_s I_k(a), as in (1). For k=2 the result is directly the exact level-two tail; h=m+1 changes no leading constant. Dividing by d_k proves the assertion. Since 0<=deg_H(root)<=k-1, D and h differ by a fixed bounded amount, and regular variation gives the identical equivalent for D.

## 6. Constructive recursion and bounds on the constants

For each finite two-anchor decoration state Q let U_Q=2a int exp(2au) Pr(A(u)=Q) du. If r(P,Q) is the aggregated literal orbit transition rate and q(Q) its total exit rate, all q(Q)>=3a for reachable Q. Integration of the forward equation (or direct positive holding-time expansion) gives

    (q(Q)-2a) U_Q = 2a 1_{Q=Q0} + sum_P r(P,Q) U_P.

Every move increases decoration size, so this is a positive triangular recursion, all weights rational functions of a. Then I_k=sum_{Q:J(Q)=k} U_Q. In particular at level 3 there is exactly one nonanchor hub and the total leaf rate is exactly 3a; I_3=2.

Let V_j=2a int exp(2au) E[l 1_{J=j}] du. Level probabilities have bounded leaf flux at each fixed level, and the Poisson estimate in section 2 ensures the integrated boundary term vanishes. The level forward equation implies

    V_j - 2a I_j = V_(j-1) + 2a 1_{j=3},  V_2=0.

Normalize by a and write C_j=2+2 sum_{i=3}^{j-1} I_i. Thus (E_j-2) I_j=C_j, where E_j=V_j/(a I_j) is the weighted mean number of leaf orbits and 3<=E_j<=j. Also C_(j+1)=C_j+2I_j. Starting C_3=2, induction gives C_j>=(j-1)(j-2), I_j>=j-1; the upper recursion gives C_j<=2*3^(j-3), I_j<=C_j. Both bounds on I_j are strict for j>=4: j-2 identical length-two branches at one anchor have exactly three leaf orbits, whereas j-2 branches at one anchor with pairwise distinct positive leaf counts have j leaf orbits. Both are reachable, hence both have positive occupation, giving 3<E_j<j.

## 7. Exact level-four integral and sharper bounds

Choose the initial nonanchor hub at A. At level three its leaf count m has occupation U_m=2w_m. The next leaf event can be at B, at A, or at this hub. For each type the level-four entry flux is 2a w_m. Write S for the expected discounted survival time int exp(2au) Pr(still level four) du.

* At B the two nonanchor hubs lie at different anchors and the leaf rate is always 4a, so S=1/(2a).
* At the old nonanchor hub a chain forms; for m>=2 the internal hub still has leaves and S=1/(2a). For m=1 the internal hub starts leafless. The rate to acquire its first leaf is 1+a, independent of the child hub's moves, and until then leaf killing rate is 3a; subsequently it is 4a. Therefore S=1/(1+2a)+(1+a)/[(1+2a)2a]=1/(2a)+1/[2(1+2a)].
* At A both hubs are terminal children of the same anchor with leaf counts (m,1). The leaf killing rate is 4a except at equality, when it is 3a. Integrating the killed mass equation yields S=1/(2a)+Eeq/2, where Eeq is the discounted expected time at equality before leaving level four.

The last Eeq admits a particularly simple exact representation. The constant two-anchor killing rate 2a cancels the discount exp(2au). The remaining killed chain has rates x+a and y+a for the marked hub births, and kill rate 2a when x!=y. At equality the two hub weights merge and the leaf weights merge: splitting the one hub move uniformly into marked moves gives both birth rates and killing rate exactly half the independent rates. Consequently its embedded jump chain equals the chain of two independent affine birth processes with killing rate 2a; only the mean holding times at equality are doubled. Expected equality occupation is exactly doubled, including repeated equality visits (Tonelli for nonnegative visit times). Thus

    Eeq(m) = 2 int_0^infty exp(-2au) Pr(X_u=Y_u | X_0=m,Y_0=1) du,

where X,Y are independent unit birth processes with rates x+a,y+a.

Sum the three entry contributions, using w_1=a/(1+2a). With independent X_0 distributed as w_m and Y_0=1 this proves the exact formula

    I_4 = 3 + a^2/(1+2a)^2
            + 2a int_0^infty exp(-2au) Pr(X_u=Y_u) du.    (6)

For the sharp bounds stated in section 1, first Pr(X_u=Y_u)>w_1 exp(-2(1+a)u) for u>0, by the event both start at one and make no jumps, plus positive additional equal outcomes. For an upper bound put b_n(u)=exp(u) Pr(X_u=n). The forward equations give b_1'=-a b_1 and b_n'=(n-1+a)(b_(n-1)-b_n) for n>=2. Since w_n is strictly decreasing, triangular integration proves b_n(u)<w_1 for every n and u>0: b_1 is strict and each higher solution is a convex weighted combination of its strictly smaller initial value and preceding values. Hence Pr(X_u=Y_u)<w_1 exp(-u). Integrating the two strict bounds in (6) sandwiches its integral contribution between a^2/(1+2a)^2 and 2a^2/(1+2a)^2. This proves the claimed level-four bounds.

## 8. Verification scope and next obligation

[TwoAnchorTail5.lean](../sims/TwoAnchorTail5.lean) checks eight unbounded rational algebra statements: the exact mass/tail recurrence and finite telescoping, flux induction inequalities, level-three value, chain correction and level-four bounds from the integral estimates. Locally run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true -DmaxRecDepth=4000 -DmaxHeartbeats=1000000. All eight reports passed, only propext, Classical.choice and Quot.sound; no sorryAx. The orbit coupling, probability, gamma and integral arguments are analytic, not claimed end-to-end formalized.

The next substantial question is a joint moving-K and finite-N equivalent at fixed k>=3 (including macroscopic K), and then growth of d_k and typical nucleus size. The present theorem does not prove either. The source and scope remain those of the prior two-hub dossier; novelty of this new companion has not independently been cleared.
