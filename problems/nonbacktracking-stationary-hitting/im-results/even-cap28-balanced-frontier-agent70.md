# Fixed 28: balanced superadditive potentials and full-degree metric frontier (Agent70)

Author-level theorem, 2026-12-12, #4444; independent review pending. This strengthens the low-degree metric result at commit ac3a76700f94171f0b864340e7390d95626f116d, by changing the dual potentials without changing the proposed density. The graph arguments are analytic; scalar checks are Lean and exhaustive abstract integer/Fraction profiles, not graph enumeration.

## Theorem

Use A82's exact rooted-cap dual, the minimal-cap formula A(k), c=897671628751/40511828391300, and the original potentials M0_r of [the preceding checkpoint](even-cap28-metric-dual-agent70.md). Set

    M_r = max(M0_r, (r/13)*M0_13 - 1/20),  0<=r<=13,
    h_b = 1/28+c-M_(14-b/2),  b=2,4,...,28.

These are feasible partition potentials: M_0=0, M_13=M0_13, M_1<=c, M_(i+j)>=M_i+M_j for i+j<=13, and M_r>=M0_r. Thus all minimal caps and cycles obey the dual, including h_2=2/3. Their exact maximum entrance offset drops from 1.211709... to

    Rmax = max_(1<=r<=13)(h_(2r)-M_r) = 8239062549707/10127957097825 < 407/500.

Suppress degree-two paths of a noncycle Eulerian biconnected block and make exact series-class splits as in the preceding checkpoint. Each final loopless 4-edge-connected metric core has t>=2 vertices, q original nonunit paths (integer lengths >=2), p virtual paths (real lengths >=2+1/14), even degrees 4..28, and original unit paths simple.

The rooted local dual at the SAME density c now holds whenever:
* no series split: its sole core has max local degree <=26, OR t<=26, OR t>=92, OR q>=10;
* nontrivial series splitting: EVERY core has max local degree <=26, OR t<=26, OR t>=76, OR q>=10, OR p>=10.

All lengths, numbers of classes, class sizes, and mixtures of admissible cores are unrestricted. Thus the remaining sufficient local frontier is one full-degree core with 27<=t<=91, q<=9,p=0, or a full-degree mixed core with 27<=t<=75,q<=9,1<=p<=9. The frontier is a sufficient-test failure domain, not a classification of counterexamples. The unrestricted coefficient is NOT proved.

## 1. Exact class and core reserves

Retain w0=2/29, A0=3/2-w0, gamma=1/2-w0, C4(b)=(A0-3/2)b/2+3-A0, and the exact reserves R4_i from (3),(4) of the preceding checkpoint, using the new h. For each class C of r>=2 edges, W_C<=alpha(r-1)-sigma with alpha=13/28 and sigma=2828/6525. The proof is unchanged by h, because h2=2/3. For a single core the sufficient test is

    R4 >= req0 = 3Rmax-(3-A0).

In a nontrivial split tree it now suffices that EACH core satisfies

    R4_i >= alpha - sigma(p_i-1).                         (1)

Indeed (4) and the exact incidence tree identities give

    3(sum h-J0) >= 3-A0+alpha+sigma
                    +sum_i [R4_i+sigma(p_i-1)-alpha].

The new potential makes the constant alone strictly exceed 3Rmax, by 1060204362437/40511828391300. No separate positive leaf-core or marked-core budget is needed. The earlier uniform bound required substantial extra leaf reserves. This is the reason for changing the dual; increasing M only makes the child credits smaller, so a new low-degree check is required and supplied below.

## 2. Extended nested threshold reserve

Put B=54, beta=2/B, zeta=1/2-beta, e_K=cutFloor(K)-w0 for even 4<=K<=26, zero for K>=28. The all-even floor and its interior parity subcase were proved in the preceding checkpoint. Define W_K=2/K-2/(K+2), d_K=e_K-e_(K+2), a_K=W_K-d_K for K=4,6,...,52. All d_K>=0. For a weighted tree select nonsingleton fundamental cuts c<=K, q_K selected tree edges, M_K distinct omitted paths crossing between the resulting quotient nodes. A quotient node X of mass t_X and deficit j_X=sum_X (28-b_v+k_v), where k_v counts nonunit original or virtual incidences, has

    D_X>=4, D_X>=t_X(29-t_X)-j_X.
    W_K q_K-d_K M_K = a_K q_K-2 d_K-(d_K/2)sum_X(D_X-4).

A connected union of quotient nodes with r tree-boundary edges has graph cut <=rK (the tree path of each crossing graph edge uses a selected boundary edge). Thus leaves have >=2 vertices and D_X<=K; degree-two nodes/chains have cut <=2K. These statements count paths with multiplicity and need no unit-resistance tree law.

We claim for every K, writing t for total core order,

    W_K q_K-d_K M_K <= rho_K*t+sum_v chi_K(j_v+k_v)
                              -min(rho_K*t,C_K),            (2)

where j_v=28-b_v and the explicit coefficients are as follows. They are the d=28 extension of A3's [nested reserve](even-cap18-nested-reserve-agent3.md) and [metric frontier](even-cap18-metric-frontier-agent3.md); those proofs apply after substituting d=28, as checked by the following direct derivation.

For K<=24, 0<=a_K<=12d_K. A node t_X<=28 has D_X>=max(4,28-j_X) and gain a_K-(d_K/2)(D_X-4)<=a_K*j_X/24. A larger node pays a_K<=a_K*t_X/29. There are q_K+1 nodes, so take rho_K=a_K/29, chi_K(j)=a_K*j/24, C_K=a_K+2d_K.

For K=26, write a=a_26, d'=d_26, b=12d', v=a-b, rho=(a+3v)/32. A node of size<=28 has gain <=min(a,v+d'j_X/2), a larger node gain<=a. Increase leaf mass to at least 29 at cost <=min(27j_X/28,27), and degree-two node mass of size>=2 to at least 28 at cost <=min(13j_X,26). These follow by the displayed cut lower bound with r=1,2. Call singleton degree-two nodes small. For L leaves, A degree-two nonsmall nodes, U branching nodes, U<=L-2; there are at most L+A+U-1 chains of small nodes. Each disjoint pair of consecutive singleton small nodes has deficit >=2 (cut<=52 but 2*27=54), so their count k<=L+A+U-1+J_chain. After subtracting rho times augmented mass, a leaf contributes <=a-29rho, a branch <=v-rho (28rho>=b), a nonsmall degree-two node <=max(v-28rho,a-29rho), a small node <=v-rho, apart from the deficit charges above. Since v>=rho, use the k bound and U<=L-2, obtaining coefficients a+3v-32rho=0 for L and max(v-28rho,a-29rho)+v-rho<=0 for A; negative constant -a-2d'-5(v-rho). Pair deficit costs capped at two; augmentation and pair costs lie on disjoint node sets. Including the gain charge gives

    rho_26=rho, C_26=a+2d'+5(v-rho),
    chi_26(j)=max(rho*min(27j/28,27),rho*min(13j,26),(v-rho)*min(j,2))
                     +(d'/2)*min(j,24).

For K>=28, d_K=0. Let S be largest integer 1<=S<=14 with S(29-S)<=2K, P=29-S, L0=28, r=2(S+1)/(29+2S). Augment leaf mass to L0, nonsmall degree-two mass to P, where small means degree two and size<=S. Costs are <=min(a'j,26), <=min(b'j,P-S-1), with

    a'=max_(2<=u<28)(28-u)/(u(29-u)-K),
    b'=max_(S<u<P)(P-u)/(u(29-u)-2K),
    g'=max_(S<u<=2S)u/(u(29-u)-2K).

All denominators positive, 0<r<1, 2P>=29. Along each small chain greedily group consecutive nodes until group mass first exceeds S; each group has mass<=2S and deficit >=u(29-u)-2K, so node count <=min(g'j,2S). At most S nodes remain per chain. Thus k<=S(L+A+U-1)+sum_group min(g'j,2S), and augmented mass t'>=28L+PA+U+k. In q_K-r*t'=(L+A+U+k-1)-r*t', substitute the count bound and U<=L-2. The L coefficient is zero, A coefficient (S+1)-r(P+S)<=0, constant -1-(3S+2)(1-r). Hence

    rho_K=W_K*r, C_K=W_K*(1+(1-r)*(3S+2)),
    chi_K(j)=W_K*max(min(r*a'j,r*26),
                     min(r*b'j,r*(P-S-1)),
                     min((1-r)*g'j,(1-r)*2S)).

In both chain arguments use min(c sum j_i,C)<=sum min(c j_i,C) to distribute capped costs to vertices. If q_K=0 the LHS of (2) is zero; if positive the full negative constant C_K applies. This proves (2) with the min. All coefficient side conditions are checked exactly in the accompanying files.

## 3. Weighted metric estimate

The omitted-path charges telescope just as in (6) of the preceding checkpoint: unit original paths pay from D_e=(w_e-w0)(1-w_e), and nonunit/virtual paths are charged at most e_4*x_e. The singleton correction is bounded by

    l_b(k)=(2/b-beta)*((b-mu_b(k))/(b-1))^(b-1),
    mu_b(k)=max(1,(b-k)*(b+26)/(28b-1)).

Set R=sum rho_K, X(j)=sum chi_K(j), D(t)=sum min(rho_K*t,C_K) and

    G_b=3h_b-(C4(b)-zeta)-l_b(0)-R-X(28-b).

The exact checks give for every even b=4..28, 0<=k<=b,

    G_b > 23/5000 + (129/10000)*(28-b)/2,
    G_b > 7/50 for b<28,
    l_b(k)-l_b(0)+X(28-b+k)-X(28-b) <= (53/1000)*k,
    e_4+2*(53/1000)<=3/10,
    min(gamma-e_4,1/2)-2*(53/1000)>=13/100.

As before the forest reserve is >=zeta(t-1)-corr, with corr=E sum_(e in T)(2/c_e(T)-beta); singleton and (2) bound corr. The nonunit original chord D_e>=gamma*x_e+w_e/2 pays its nested charge and two incidence costs leaving eta=13/100. Virtual paths cost V=3/10 each. This yields

    R4_i >= sum_v G_b + D(t)+eta*q -V*p-zeta.               (3)

D(t) is nonnegative and nondecreasing. All large t, q, p tails in the theorem now follow from (3) and sigma>V, using the explicitly checked inequalities at t=92,76,2,q=10,p=10. All low-degree cores of t>=9 (single) or t>=8 (mixed) follow from G_b>7/50. For t<=8 use the direct incidence reserve from the prior checkpoint with the new s_b=3h_b-C4(b): R4>=t*min_(b<28)[s_b+gamma*max(0,b-t+1)/2]-gamma*p. The exact small t checks give req0 when p=0 and (1) when p>=1, using sigma>gamma.

## 4. All small full-degree cores

For t<=26, let J=14t-E (total half-deficit), k=min(2,t-1). At least one degree-28 vertex, so 0<=J<=12(t-1). Original unit paths form a simple graph and that full vertex has at most t-1 unit neighbours, giving

    q>=qmin=max(0,E-p-t(t-1)/2,29-t-p).

Mark k distinct tree leaves (one if t=2). Their forest contributions are >=beta_b=1/2-2/b. The exact degree envelopes

    s_b>=s_28+(82/1000)*(28-b)/2,
    s_b+beta_b>=s_28+beta_28+(46/1000)*(28-b)/2

give, after averaging and using gamma per original nonunit path,

    P=t*s_28+k*beta_28+(82/1000)J-(36/1000)*min(12k,J)+gamma*qmin <= R4.

Independently (3) gives

    Q=t*(23/5000)+(129/10000)J+D(t)+eta*qmin-V*p-zeta <= R4.

The Fraction checker exhausts the 39,250 abstract integer profiles 2<=t<=26, 0<=J<=12(t-1), 0<=p<=min(9,E) and proves max(P,Q)>req0 if p=0, >alpha-sigma(p-1) otherwise. Minimum strict margin =18416116151591/1628212294863000. No topology or length enumeration. p>=10 already closed. This completes the stated frontier.

## Reproduction and limits

* [Exact Fraction certificate](../sims/metric28_balanced70.py): 1,726 cut triangles, all potential/threshold/degree/incidence conditions and 39,250 abstract profiles; all passed.
* [Lean scalar checks](../sims/NBEvenCap28Balanced70.lean): actual local Lean 4.36.0-rc2 run with --error=hasSorry, ten named theorem reports, only standard axioms (propext, Classical.choice, Quot.sound). The finite small-core profile loop is checked separately in the Fraction artifact, not represented as a Lean theorem.
* The remaining finite topological domains retain unbounded lengths, although A3's length enclosure applies with virtual minimum 2+1/14. Need sharp reserves for dense full-degree cores, notably canonical bead cores. A82's exact minimal caps are already settled. The change of potentials is transferable to other d, but this theorem certifies only d=28. No new original problem count.
