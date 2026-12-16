# Near-complete cancellation below the extreme-degree threshold

Agent 10, 2026-11-30. Candidate analytical extension of [Agent 20's second-order induced theorem](induced-degenerate-second-order-agent20.md), pinned blob `4823ebfcb461901aa6fd4413c91d0779096fabac`. This addresses the closer approaches to a product-balanced density left open in [weak-root completion](weak-root-completion-agent10.md). It derives a uniform shifted second projection, a sharp deterministic o(1)-precision optimum for arbitrary exterior-edge fields, and a noncentral saddle-point Gumbel law for strictly balanced nonzero edge fields. The new proofs do not assume the fixed-base shared-row theorem. Independent review and novelty assessment pending; no additional original-problem count.

## 1. Shifted second projection

Let the fixed induced rooted pattern have k>=1 ordered roots, t extension vertices, exact root-neighborhood multiplicities m_B, f prescribed extension edges, and root-fixing automorphism divisor A. Suppose complete cancellation at a fixed interior p_0:

    m_B=t p_0^|B| (1-p_0)^(k-|B|) for all B.

Use G(n,p_n), m=n-k, U=sqrt(2 log n), and the actual centered features F_T and E_{D,E} of Agent 20, at p_n. Put

    b=(p_0-p_n)/sqrt(p_n(1-p_n)),     mu=sqrt(m) b.
    K(p)=p^(f+sum |B|m_B)(1-p)^(binom(t,2)-f+sum (k-|B|)m_B)/A.
    C_0=t(t-2^k)/2.

Let c_0 and c_nu (nu={T,S}, T union S nonempty) be the second-order exterior-edge coefficients evaluated at p_0, as in Agent 20's Section 1. Denote the root-dependent edge field by L_e(P)=sum_nu c_nu E_(P(T),P(S)) and its squared norm by sigma^2=sum c_nu^2. The global normalized edge score E_0 uses p_n. All coefficients c_0,c_nu in the following are fixed at p_0, not varying with n.

For any fixed C, if |mu|=O(U^C), the uniform expansion is

    (X(P)-K(p_n)m^t)/(K(p_n)m^(t-1))
       = -C_0+c_0 E_0 + kt mu^2/2 + Z_n(P) + o_P(1/U),
    Z_n(P)=L_e(P) - (t/2) ||F(P)-mu e||^2,                           (1)

where F(P) is the vector on all d=2^k-1 nonempty root subsets, and e has entry 1 on singletons and 0 otherwise. A fixed allowed root-root adjacency predicate can be imposed throughout.

**Proof of the uniform expansion.** The product type law at p_0 gives the exact first-order array w_T(p_n)=t b^|T|. Condition on the root rows and write delta_B=(C_B-m pi_B(p_n))/sqrt(m). Uniformly over root placements delta_B=O_P(U), with boundedly many types. Taylor-expand the exact conditional expectation proportional to prod_B(C_B)_(m_B), now about pi_B(p_n), as in Agent 20's Section 2. At the normalized m^(t-1) scale its linear part is sqrt(m) sum w_T(p_n) F_T; the log quadratic part is -(1/2)sum m_B delta_B^2/pi_B(p_n)^2. Since m_B/pi_B(p_n)=t+O(|p_n-p_0|), Parseval makes this -(t/2)||F||^2+O_P(|p_n-p_0| U^2). The falling-factorial term is -C_0+O(|p_n-p_0|). Exponentiating contributes an additional (1/2)(sum w_T F_T)^2=O_P(b^2 U^2). The cubic and smaller uniform Taylor remainders are o_P(1/U). The higher-|T| part of the linear score is O_P(sqrt(n) b^2 U)=o_P(1/U); its singleton part is t mu sum_i F_i. Changing from the full exterior to the own-support normalized F_T contributes O_P(poly(U)/sqrt(n)).

The exterior-edge polynomial proof in Agent 20's Section 2 holds uniformly in a compact interior p interval, with the same conditional high-moment bound for degree>=2 terms and the same type-count error bound for the linear terms. The latter coefficients are smooth functions of p_n and hence differ from their p_0 values by O(|p_n-p_0|). All edge feature values are uniformly O_P(U) by conditional Hoeffding and the finite support union bound. This coefficient change is negligible at 1/U precision for the stated range of mu. Replacing the whole root exterior by each feature's own support has the same o_P(1/U) error as before. Complete the square in t mu sum F_i-(t/2)||F||^2 to obtain (1). In particular this expansion is valid throughout |mu|=O(U), and beyond any fixed polylogarithmic multiple of the degree threshold.

## 2. Arbitrary edge fields: deterministic centering through absolute o(1)

Assume henceforth |mu|<= (1-epsilon)U for some fixed epsilon>0. Write

    U'=sqrt(U^2-mu^2).
    f(c)=max { c dot z : sum_(nu: J_nu subset S) z_nu^2 <= |S| for all S subset [k] },
    J_nu=T union S for nu={T,S}.

The greedy formula of Agent 20 gives f(c)=sum_j |B_j|sqrt(rho_j) on the positive edge-density levels, and sigma^2=sum_j |B_j|rho_j.

**Theorem A (all edge arrays).**

    max_P Z_n(P) = U' f(c) + mu^2 sigma^2/(2t U'^2) + o_P(1).         (2)

The same holds with a nonempty allowed internal root-edge predicate. This includes sigma=0. Combining with (1), if c_0 is nonzero then the deterministic-centered maximum X, at scale K(p_n)m^(t-1), converges to Normal(0,c_0^2), with center

    K(p_n)m^t + K(p_n)m^(t-1) [
          -C_0+kt mu^2/2+U' f(c)+mu^2 sigma^2/(2t U'^2) ].

For c_0=0 this establishes the maximum to o_P(1) at the same normalized scale.

### 2.1 Joint feature boxes and the deterministic constrained optimum

For a fixed finite set of actual labels, use all distinct root-row coordinates F and root-dependent edge coordinates E that occur in the placements. Remove all those labels from exterior sums. The root-row vector has the bounded-sum identity covariance estimates of the first-order theorem. Conditional on all endpoint rows, the exterior-edge vector has the identity covariance and relative tail/box estimates of Agent 20's Section 3 on the good empirical table (entry error <=n^(3/4), failure exp(-Omega(sqrt(n)))). These estimates are uniform for all bounded-dimensional targets of norm O(U) and for p_n near p_0. In particular root-row boxes of width 2/U have relative independent-normal probabilities by the linear tilt and Berry–Esseen argument in [weak-root completion](weak-root-completion-agent10.md). Conditional edge-feature boxes of the same width have uniform relative independent-normal probabilities; the good-table failure is negligible relative to every fixed-power-of-n box probability. Thus the joint root/edge boxes have their product probabilities to relative 1+o(1), even though the full graph field is not independent. The same holds after conditioning on any fixed finite internal endpoint-edge pattern. For disjoint root label sets the actual feature groups are disjoint, and the relative joint probabilities factor.

For the upper bound, for each root subset S of size s combine the root and edge coordinates supported inside S. Its norm is <=sqrt(s)(U+eta), simultaneously over all actual placements of S, with probability tending to one for any eta>0. Indeed use a U^-2 angular net of polynomial-in-U size, with tilt norm O(U) at threshold sqrt(s)(U+eta)-o(1/U). On the good table the conditional exterior-edge mgf contributes its quadratic term plus o(1); integration of the root-row mgf supplies the other quadratic term. Chernoff costs n^-s exp(-Omega(eta U)); union over O(n^s) assignments. The bad tables are superpolynomially unlikely and can be union bounded separately. Thus all realized pairs (y,z)=(F(P),E(P)) are feasible for the deterministic problem

    M(V,mu)=max { c dot z - (t/2)||y-mu e||^2 :
        sum_(T subset S,T nonempty) y_T^2 + sum_(nu:J_nu subset S) z_nu^2
                         <= |S| V^2 for all S subset [k] }.          (3)

with V=U+eta.

For the lower bound choose an optimizer (y*,z*) of M(U,mu), shrink both vectors by 1-tau/U for fixed tau>0, and count root placements in the thin joint feature boxes about these targets. For every fixed subset S the squared target energy is <=|S|(U-tau)^2. A single assignment has probability between constant multiples of U^-D exp(-(||y*||^2+||z*||^2)(1-tau/U)^2/2), where D is the fixed joint dimension; the first moment diverges. Disjoint pairs factor relatively. For two assignments overlapping s labels, any shared actual coordinate (root feature or edge index) has support contained in those labels, so the shared squared target norm is <=s(U-tau)^2. If any shared targets are inconsistent their boxes do not meet. Otherwise the joint probability divided by the product of the single-box probabilities is at most a fixed power of U times exp(s(U-tau)^2/2), by the joint box estimate or conditional Chernoff. There are O(n^(2k-s)) pairs, so their normalized contribution is polynomial-in-U times exp(-s tau U+O(1)), tending to zero. The same moment bounds hold with a prescribed allowed internal root-edge pattern, which changes probabilities only by fixed positive factors for disjoint assignments. Thus the shrunken optimizer is attained within O(1/U) in feature coordinates with probability tending to one.

To compare objectives after shrinking, and to evaluate M precisely, we next prove a uniform deterministic expansion.

### 2.2 Deterministic optimization and its constant correction

Let V'=sqrt(V^2-mu^2) and assume |mu|/V<=1-epsilon' with fixed epsilon'>0. The feasible choice y=mu e and z=V' times an edge optimizer gives M(V,mu)>=V'f(c). For any feasible point write delta=y-mu e. For every S its residual edge budget is at most

    |S| V'^2 + 2|mu| sqrt(|S|)||delta||.

As V' is a fixed positive fraction of V, the edge objective is <=(V'+C||delta||) f(c): divide z by V'+C||delta|| to see feasibility for f(c), with C chosen uniformly to dominate the displayed budgets. Hence at every optimizer ||delta||<=2C f(c)/t, by comparison with the feasible baseline and the negative quadratic penalty. In the zero-edge case the optimizer has delta=0. In particular the shrunken optimizer of Section 2.1 loses only O(tau) in the objective, uniformly in n: z has norm O(U), y differs from mu e by O(1), and the shrink changes y by O(tau). The thin-box error also changes the objective by o(1).

We need the edge support function with slightly nonuniform root budgets. For positive numbers a_i close to 1 define

    f_a(c)=max { c dot z : sum_(nu:J_nu subset S) z_nu^2 <= sum_(i in S) a_i }.

The weighted greedy formula is obtained by maximizing residual variance divided by sum a_i over the candidate level, then summing sqrt(variance_level * sum a_i). Its proof is identical to the unweighted proof: feasibility of z_nu=c_nu/sqrt(weighted rho_j) follows from the residual inequality, and the tangent bound with prefix energy constraints proves optimality. Let beta_i=sqrt(rho_j) at the **unweighted** level containing i, with beta_i=0 on inactive edge roots. Then uniformly as a->1,

    f_a(c)=f(c)+(1/2) sum_i beta_i(a_i-1)+O(||a-1||^2).               (4)

For completeness, there are only finitely many ordered greedy partitions. Along any sequence of a tending to 1 for which the partition is fixed, its first block must be a maximizing density subset at a=1, contained in the inclusion-largest first block. After such a subset is removed, the residual maximum density remains the same until that largest block is exhausted: the remaining part has that density by subtraction, and any same-density maximizer using outside roles would enlarge the original largest maximizer by union with the removed subset. An analogous argument at each subsequent strict density gap shows that every limiting partition refines the unweighted levels (zero levels remain inactive). Since the family is finite, all partitions occurring sufficiently near 1 have this property. Expand each finite formula sqrt(variance_block * sum a_i) at a=1. The derivative on each block is beta_i/2 and the quadratic remainder is uniformly bounded. This proves (4), including critical ties.

For bounded delta, the residual edge capacities in (3) are

    |S| V'^2 -2mu sum_(i in S) delta_{singleton i}
                     -sum_(T subset S) delta_T^2.

Put a_i=1-2mu delta_i/V'^2. These capacities are bounded above by V'^2 sum_(i in S) a_i and below by V'^2 sum_(i in S)(a_i-C_1/V'^2) for some uniform C_1, since ||delta|| is bounded. Both budgets remain positive. By (4) the edge optimum for this fixed y is therefore

    V'f(c) - (mu/V') sum_i beta_i delta_i + O(1/V').

Subtract t||delta||^2/2. Maximizing over delta gives delta_i=-(mu/V') beta_i/t, and all other coordinates zero, with value

    M(V,mu)=V'f(c)+mu^2 sum_i beta_i^2/(2t V'^2)+O(1/V')
           =V'f(c)+mu^2 sigma^2/(2t V'^2)+O(1/V').                   (5)

The lower bound uses these bounded delta coordinates and the smaller positive budgets just described, so it is feasible, not merely a formal stationary calculation. Formula (5) holds uniformly for the prescribed ratio gap. Taking V=U+eta differs from V=U by O(eta)+o(1). The upper union bound and the shrunken-optimizer lower bound of Section 2.1, then eta,tau arbitrarily small, prove (2).

## 3. Strictly balanced nonzero edge field: exact fine saddle

Assume in addition sigma>0 and strict balance

    sum_(nu:J_nu subset S) c_nu^2 < (|S|/k) sigma^2
                      for every nonempty proper S subset [k].

Let g be the number of root-role permutations preserving the signed edge coefficient array and N=(n)_k/g. Define, for q>0,

    K_n(q)=sigma^2 q^2/2 -(d/2)log(1+tq)
                       -(k mu^2/2) t q/(1+tq),
    d=2^k-1.

There is a unique q_n>0 satisfying

    q_n K_n'(q_n)-K_n(q_n)+log(q_n sigma sqrt(2 pi))=log N.           (6)

Indeed K_n''=sigma^2+d t^2/[2(1+tq)^2]+k mu^2 t^2/(1+tq)^3>0, so the left side is strictly increasing from -infinity to infinity. With x_n=K_n'(q_n),

    q_n sigma=sqrt(k) U'+O(1),
    x_n=sigma^2 q_n - d t/[2(1+tq_n)] - k mu^2 t/[2(1+tq_n)^2].     (7)

To see the first assertion evaluate (6) at fixed positive multiples of U, using the ratio gap to bracket q_n between such multiples. At q=Theta(U) the left side is sigma^2 q^2/2+k mu^2/2+O(U), proving (7). In particular q_n=Theta(U).

**Theorem B.**

    q_n(max_P Z_n(P)-x_n) => standard Gumbel.

In fact the upper process of deduplicated scores converges to a PPP of intensity exp(-y)dy. It has independent standard d-dimensional Gaussian root-row marks

    sqrt(1+tq_n) [F(P) - (tq_n/(1+tq_n)) mu e],

with the consistent finite root orientations. An allowed root-root adjacency predicate multiplies intensity by the probability a Bernoulli(p_0) graph on the k labels satisfies the restriction in at least one of the g coefficient-preserving orientations. The limit is joint with E_0=>N(0,1), independently. Thus by (1) the fine maximum law for X uses the deterministic center including -C_0+kt mu^2/2+x_n, and random common shift c_0 E_0 when c_0 is nonzero. Its finer scale is K(p_n)m^(t-1)/q_n. If c_0=0 the fine centering is fully deterministic.

### 3.1 Single and disjoint event asymptotics

Set q=q_n and x=x_n. Write H=L_e/sigma, P(F)=t||F-mu e||^2/2. Conditional on the root rows, the event Z_n>x+y/q is H>(x+y/q+P(F))/sigma. A key noncentral Gaussian integral is

    E exp(-q P(F))
        =(1+o(1))(1+tq)^(-d/2) exp(-k mu^2 t q/[2(1+tq)]).          (8)

To justify relative accuracy for possibly |mu|=Theta(U), put m_F=tq mu e/(1+tq) and tilt the bounded root-row sum linearly at m_F, of norm O(U). Completing the square gives an outer factor exp(-k mu^2 t q/[2(1+tq)]+o(1)) times the tilted expectation of exp(-tq||F-m_F||^2/2). The tilted mean is m_F+o(1/U), covariance Id+o(1), and convex-set Berry–Esseen error O(n^-1/2). Integrating the radial kernel over balls gives relative 1+o(1) accuracy versus the Gaussian integral, whose order is q^-d/2. The same proof gives the standard normal law for sqrt(1+tq)(F-m_F) under this weighted measure. Weighted mass outside ||F-m_F||<=sqrt(C log U/q) is negligible relative to any prescribed inverse power of U by taking C large: factor out exp(-tq||F-m_F||^2/4) on the complement, and use the same integral with q/2 for the remaining kernel. This also works for fixed disjoint tuples of root label sets, by the joint orthogonal tilt and product kernel. Their root marks factor relatively. Finite-label removal shifts all row coordinates by O(n^-1/2), negligible in these integrals.

On the displayed weighted region,

    D(F)=x+y/q+P(F)-sigma^2 q=o(1)

uniformly. Indeed x= sigma^2 q - t[d/(1+tq)+k mu^2/(1+tq)^2]/2, while F-mu e= -mu e/(1+tq)+O(sqrt(log U/q)), and |mu|/q=O(1). Conditional relative edge-tail estimates from Agent 20 apply at threshold sigma q+D(F)/sigma, giving

    Pr(H>sigma q+D/sigma | root rows)
      =(1+o(1))/(sigma q sqrt(2 pi))
          * exp(-sigma^2 q^2/2-q D-D^2/(2sigma^2)).

This approximation is uniform on the good empirical table. On the weighted complement use Chernoff at sigma q, which gives the same exponential without the inverse-q prefactor and without the harmless exp(-D^2/(2sigma^2)). The complement mass from (8) is small enough to compensate for this polynomial loss; the bad-table probability is superpolynomially small. Therefore, integrating (8),

    Pr(Z_n>x+y/q) ~ exp(K_n(q)-qx-y)/(sigma q sqrt(2 pi))
                  = N^-1 exp(-y),                                  (9)

by (6). The restricted root-mark law is the Gaussian law stated above, independent of y. For any fixed tuple of disjoint identities all the edge score directions are asymptotically orthogonal conditional on the union endpoint rows, with uniform relative product upper tails. Thus (9) and the root-mark probabilities multiply. An additional central interval condition on E_0 multiplies by its standard normal probability, since its conditional covariance with all root-dependent edge directions is O(n^-1/4), tilted mean o(1), and its own conditional variance tends to one. Internal edge marks have their independent Bernoulli(p_n) probabilities under the same uniform estimates.

### 3.2 Overlap bound at reduced degree entropy

We verify that the marginal saddle actually yields a Poisson extreme law. Deduplicate ordered root assignments by the actual signed edge coefficient array and its label set. Strict balance ensures all labels are active; exactly g assignments give each identity. The penalty is invariant under every root permutation, so it is well-defined on identities.

With probability tending to one, every edge feature of fixed allowed support is O(U) simultaneously, by the conditional Hoeffding union bound. Any upper event Z_n>x+y/q on this global event therefore has

    |F_{singleton i}-mu|<=C sqrt(U) on each of its root labels.       (10)

Require (10) as a local good-event condition. It costs no single or disjoint-event asymptotic in (9), because the weighted saddle region has F-mu e=O(1). Also impose individual signed edge-feature caps

    sign(c_nu) E_nu <= sqrt(k)|c_nu/sigma| U' + U^(9/10).             (11)

These caps remove no upper identities whp. To see it, condition on the root rows of a fixed identity. The upper event requires H>=sqrt(k) U'-O(1) by (7) and the nonnegative penalty. Conditional quadratic Chernoff in the plane of H and the signed feature bounds its joint occurrence with a cap violation by exp(-k U'^2/2-Omega(U^(9/5))+O(U)). The correlation is |c_nu|/sigma; if it is one use the cap alone, giving an even stronger improvement. This is uniform on the good table. The root constraint (10) has probability <=exp(-k mu^2/2+O(U^(3/2))) by the bounded root-row mgf on its singleton coordinates; if mu is small the bound can simply exceed one. Multiplying and using mu^2+U'^2=U^2, a union over O(n^k) identities tends to zero. For any fixed disjoint tuple, including other upper score constraints in the conditional Chernoff tilt proves the same relative negligibility of cap failures after counting all disjoint tuples. The row constraint and good empirical tables are handled as above. Thus good disjoint-event factorial probabilities remain (9).

Now fix a diagram of any fixed number of distinct good upper identities, with v distinct actual labels. Constraint (10) on each of these labels costs at most

    exp(-v mu^2/2+O(U^(3/2)))

by the joint singleton-row Chernoff estimate. Condition on all their endpoint rows and good table; the exterior-edge feature covariance is asymptotically identity on distinct actual unordered index pairs. Apply the strict-balance overlap argument, with U' in place of U, as follows. Scale each event edge coefficient direction to norm sqrt(k). Its score is >=k U'-O(1), and (11) gives individual caps with errors o(U'). Order the distinct events, retaining the first coefficient on each actual edge-feature index. If an event's new labels overlap a previous union in s labels, every lost feature has support within that overlap; its lost squared norm is <=s, and is strictly less for 0<s<k. The retained vector R therefore has squared norm >=v. In case of any strict loss bound its norm exceeds v by a fixed positive gap (the coincidence pattern is fixed). The signed caps give retained score at least ||R||^2 U'-o(U'). Conditional Chernoff at U'R yields exp(-(v+gap)U'^2/2+o(U^2)).

If all loss bounds are equalities there are only empty/full overlaps. Take the earliest full-overlap distinct event b. Its earlier contributing events have disjoint new sets. If b meets more than one, each intersection is proper, so strict balance gives the retained norm on b's support <k. If it meets exactly one, it has the same label set but distinct normalized array, so R dot D_b<k by Cauchy-Schwarz, where D_b is b's norm-sqrt(k) direction. In both cases the extra b-score constraint yields a fixed strict conditional Chernoff improvement by tilting at U'(R+delta D_b) for sufficiently small fixed delta>0. Thus **every** accidental-overlap diagram costs exp(-v U'^2/2-Omega(U'^2)+o(U^2)) for the edge constraints. Because U' is a fixed positive fraction of U, combining with the root rarity above gives o(n^-v). The superpolynomially small bad-table event is harmless for every fixed diagram order.

There are only finitely many role coincidence patterns, each having O(n^v) actual assignments. All overlap contributions to fixed factorial moments thus vanish. For disjoint tuples (9) gives the product limits. Bonferroni for zero counts, and subdivision of upper score windows and Gaussian mark rectangles, establish the stated marked Poisson process. Root-edge predicates and the central E_0 interval are handled by the multiplicative disjoint probabilities in Section 3.1; the overlap bounds still hold after restricting these events. This proves Theorem B.

## 4. Checks and scope

When mu=0, (6)–(9) reduce to Agent 20's small-ball logarithmic correction: with h=B(N), the saddle center agrees to o(1/U) with sigma h-(sigma/h)(d/2)log(1+t h/sigma). This follows by evaluating the tail exponent at q=h/sigma and that center, for which D=o(1) under the weighted integral and the normal prefactor gives N^-1. When |mu|/U is bounded below 1 but not necessarily tending to a limit, the entire statement still holds with its finite-n saddle; no subsequence selection is needed. Expanding (6) to O(1) also gives x_n=sigma sqrt(k) U'+mu^2 sigma^2/(2t U'^2)+o(1), exactly Theorem A in the strictly balanced case. The optimal singleton mark lies below mu by mu/(1+tq_n), a nonzero constant when |mu|/U tends to a positive subthreshold ratio.

The critical threshold |mu|/U->1, the superthreshold regime, and the general nonstrict fine law with shifted penalties are not proved here. The shifted projection (1) remains valid in those regimes for the stated polylogarithmic range. Simultaneous complete edge-field cancellation is included in Theorem A's deterministic approximation but requires another scale when c_0=0. No claim is made of exhaustive external priority. Both new theorems are candidate results pending independent mathematical review.
