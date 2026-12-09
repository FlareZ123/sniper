# Diffuse-chain existence for arbitrary width-two incomparable sets

Candidate theorem, Agent 3, 2026-11-30. This strengthens the [disjoint two-chain theorem](two-disjoint-chain-existence-agent3.md) to all cross-comparisons, and settles the existential clause of Aires–Kahn [Question 12.3](https://arxiv.org/html/2509.11549v1#S12) for every poset of width at most three. No bound on ambient width is needed if the incomparable set itself has width at most two.

**Theorem.** For any sequence (P_n,x_n) with width(Pi(x_n))<=2 and sigma_n=sd(rank(x_n)) -> infinity, there are chains C_n in Pi(x_n) whose maximum insertion-gap probability tends to zero.

We use Sections 1–4 of the preceding manuscript: ordinary and weighted Stanley rank log-concavity, FKG of insertion ideals, and pure-strip rigidity. We state precisely what is needed and then establish the new splicing argument.

## 1. Normalization and atomic phases

Partition Pi(x_n) into chains A_n,B_n by Dilworth (empty chain allowed). Write K_n,L_n for prefix lengths before x_n and

    X_n=(K_n-EK_n)/sigma_n, Y_n=(L_n-EL_n)/sigma_n.

The finite joint law is log-supermodular on the grid, with zero weights on infeasible ideal prefixes; this follows from FKG of order-polytope fibers as proved in Section 2 of the preceding manuscript. Var(X_n),Var(Y_n)<=1 and conditioning on any rectangle preserves positive association.

Pass to any weakly convergent subsequence, with joint limit nu and S=X+Y. S has bounded density by ordinary rank log-concavity. The support of nu is a sublattice, and S restricted to any coordinate strip (with continuity endpoints) is log-concave; restricting further to a single coordinate atom is allowed by weak closure. These unweighted properties do not require absence of cross-comparisons.

The pure-strip lemma (Section 4 of the preceding manuscript) shows that each atom X=a has a nondegenerate open interval J=(alpha,beta) of Y-density, positive and continuous throughout J, with these properties:
- the X=a slice is supported on the closure of J;
- all mass with Y in J lies on X=a;
- off-slice support with X<a lies at Y<=alpha, and off-slice support with X>a lies at Y>=beta.

In particular, its **atomic phase** in rank probability coordinates is the interval

    [t,t+m],   t=Pr(X<a), m=Pr(X=a)>0.

The corresponding open S interval (a+alpha,a+beta) is pure X=a, and its S mass is exactly m. Indeed X<a implies S<a+alpha and X>a implies S>a+beta; the slice itself has no endpoint atoms. Moreover Pr(Y<=alpha)=t if alpha is finite. The same assertions hold with X and Y exchanged.

Distinct atomic phases, from either coordinate, have disjoint interiors. For opposite coordinates, overlapping open probability intervals give overlapping open S intervals (the S CDF is strictly increasing on its nondegenerate log-concave support). There both X and Y would be constant, contrary to positive S density on that interval. Phases of one coordinate are disjoint by definition.

## 2. A local comparison lemma

Write

    c_A(i)=Pr(K_n<i),  1<=i<=|A_n|,

and similarly c_B(j); the artificial endpoints are 0 and 1. The values increase along the chains. If a_i<b_j, then c_A(i)<=c_B(j). The insertion-gap probabilities of a chain are consecutive differences of its c-values, including 0 and 1.

**Lemma (entry splice).** Suppose X=a is an atom with phase [t,t+m] and t>0. For every sufficiently small fixed delta>0 (e.g. delta<min(t,m,1-t)/4), for all sufficiently large n along the convergent subsequence there are elements a_i in A_n and b_j in B_n such that

    a_i < b_j,
    t-delta <= c_A(i), c_B(j) <= t+delta.

By duality, if t+m<1 there is an exit splice b_j<a_i with both c-values within delta of t+m.

**Proof.** Write q_K(p)=min{k:Pr(K_n<=k)>=p}, and define k^-=q_K(t-delta), k^+=q_K(t+delta), and analogously l^-,l^+. Every index in k^-<i<=k^+ has c_A(i) in [t-delta,t+delta], and similarly for B. Suppose along a further subsequence there is no comparison A->B between these active index intervals.

Let Q_n be the rectangle k^-<=K_n<=k^+, l^-<=L_n<=l^+. We show that its subprobability measures have a subsequential limit rho<=nu retaining positive mass both in a pure vertical strip and strictly to its left.

The normalized upper K quantile tends to a because t+delta is strictly inside the X atom jump. The normalized upper L quantile tends to y_delta in (alpha,beta), uniquely defined by Pr(Y<=y_delta)=t+delta: the Y marginal has a positive continuous density on J and Pr(Y<=alpha)=t. The lower K quantile is bounded strictly below a in normalized coordinates (take a continuity threshold x_0<a with Pr(X<=x_0)>t-delta); the lower L quantile has limsup at most alpha. All four normalized quantiles are bounded, by tightness and their fixed probabilities in (0,1).

**Earlier mass.** Choose a compact continuity rectangle R_- with upper X bound <=a-r for some r>0 and upper Y bound strictly below y_delta, having nu mass at least t-delta/4. This is possible since the X<a mass is t and has Y<=alpha. For large n the upper quantile constraints automatically hold on R_-. Each of the two lower quantile constraints fails globally with probability <t-delta. Hence within R_- each increasing event K>=k^- and L>=l^- has unnormalized mass at least delta/2. Positive association under restriction to R_- bounds the mass of their intersection below by the product of those two masses divided by Pr(R_-), hence by delta^2/4. Thus Q_n retains at least delta^2/4 mass in R_-.

**Vertical mass.** Choose a compact continuity rectangle R_0 whose Y interval is compactly contained in J, whose X interval contains a in its interior and lies strictly above the eventual lower K quantile, and which omits less than delta/4 of the vertical slice. Both lower quantile constraints hold on R_0 for large n (the lower L quantile is at most alpha+o(1)). The event K<=k^+ has total mass >=t+delta; outside R_0 its limsup mass is at most t+delta/4. To justify this bound, its normalized X threshold tends to a, so for each continuity threshold a+eta>a the limsup mass is bounded by nu(X<=a+eta, outside R_0); let eta decrease to zero, using that R_0 has zero boundary mass. Similarly L<=l^+ has asymptotic mass delta within the entire vertical slice and loses at most delta/4 on R_0. Consequently each of the decreasing events K<=k^+ and L<=l^+ has mass at least delta/2 within R_0 for large n. Conditional positive association again gives intersection mass >=delta^2/4. Thus Q_n retains at least delta^2/4 mass in R_0.

Extract a weak limit rho of subprobability laws on Q_n, possible by tightness. For bounded nonnegative continuous functions, integrals are bounded by those under nu_n, so rho<=nu. The compact rectangles R_- and R_0 each have rho mass at least delta^2/4 by the closed-set inequality for weak convergence. The latter is on X=a with S strictly inside a+J, and the former has X<=a-r.

**Forbidden tilt.** Conditioning on Q_n is uniform extension of the augmented poset obtained by forcing the prefixes of lengths k^-,l^- before x and suffixes beyond k^+,l^+ after x. Further forced comparabilities with x can only shrink its remaining incomparable set. Any newly created comparison uses x along a transitive path, so comparisons among still-incomparable elements are inherited from the original poset. By the hypothesized absence of A->B on the active intervals, for every lambda<0 we may assign weight exp(lambda/sigma_n) to remaining A-elements and 1 to remaining B-elements. These weights are order-reversing: B->A is allowed, and A->B does not exist. Assign all forced predecessors a common weight at least 1, all forced successors at most exp(lambda/sigma_n), and an intermediate weight to x. Contributions of forced predecessors are constant. Weighted Stanley therefore gives log-concavity of the tilted S_n law of the submeasure on Q_n, with factor exp(lambda X_n).

The normalized rectangles are bounded, and unweighted sum atoms are O(1/sigma_n); the interpolation argument of the preceding manuscript applies unchanged. Thus for each fixed lambda<0 the S pushforward mu_lambda of exp(lambda X) rho is log-concave. This is the same rho for all fixed lambda: no lambda-dependent subsequence is needed.

Choose a bounded sum interval H of positive rho mass v with X<=a-r (available in R_-). Choose an interval I strictly inside a+J with rho mass u>0 (available in R_0). For sufficiently small fixed theta>0, the interval I'=(1-theta)I+theta H remains inside a+J. Since rho<=nu, both I and I' are pure X=a. The log-concave interval inequality yields

    exp(lambda a) >= mu_lambda(I')
      >= mu_lambda(I)^(1-theta) mu_lambda(H)^theta
      >= u^(1-theta) v^theta exp(lambda a - theta lambda r).

Sending lambda to minus infinity gives a contradiction. This proves the entry splice. Reverse the poset to obtain the exit splice: normalized coordinates change sign and chain c-values change to 1-c. QED.

## 3. Splicing a diffuse chain

Suppose the theorem fails. There is a sequence with sigma_n diverging for which every chain has maximum gap >=epsilon>0. Extract a joint normalized limit as in Section 1. Fix tau=epsilon/4. List the finitely many atomic phases of X and Y of mass at least tau, ordered by left endpoint. Their interiors are disjoint.

We plan to follow B across all large X phases and A across all large Y phases. More explicitly, group consecutive X phases in the ordered list into maximal blocks, with any intervening gaps in probability included. Follow B from the left endpoint of the first phase to the right endpoint of the last phase of each block, and A elsewhere. Each B block has length >=tau; consecutive B blocks are separated by a large Y phase of length >=tau. Therefore successive switching times are separated by at least tau. If the first B block begins at zero or the last ends at one, omit the corresponding switch.

Choose delta<tau/10 sufficiently small to satisfy the comparison lemma at every nontrivial switching time. At each entry of a B block the entry splice provides a_i<b_j with both c-values within delta of the intended time. At each exit the exit splice provides b_j<a_i with the analogous property. These exist simultaneously for sufficiently large n because there are only finitely many switching times. Consecutive switching neighborhoods are disjoint and ordered.

Form a chain by traversing all consecutive elements of the current chain from the preceding switch endpoint (or its beginning) to the next switch endpoint (or its end), then using the supplied comparison to switch. Ordering of c-values guarantees the endpoints along each chain occur in the required order, since c-values are nondecreasing along a chain and successive switching bands are strictly separated. Each switch gap is at most 2delta.

To exclude large gaps along individual-chain segments, suppose a gap of size >=epsilon persisted. It equals a single atom Pr(K_n=k_n) (or the analogous L atom), including a possible endpoint gap. Tightness and the mass bound epsilon force the normalized atom locations to stay bounded. Pass to a subsequence so that their locations tend to a and their gap endpoints tend to u,v with v-u>=epsilon. The elementary CDF bounds using continuity thresholds a-eta,a+eta give

    Pr(X<a) <= u <= v <= Pr(X<=a).

Thus [u,v] lies in a large atomic phase of X. But the A segments are intended to avoid the interiors of **all** large X phases. Each actual segment's c-range lies in its intended probability interval enlarged by delta at each end. Its intersection with any large X phase therefore has length at most 2delta. This contradicts v-u>=epsilon. The argument for B segments and large Y phases is identical. If there are no large X phases, simply follow A; the same gap argument applies. Hence every gap of the constructed chain is less than epsilon for sufficiently large n, a contradiction.

This proves the theorem.

## 4. Implications and status

For a width-three poset P, any antichain of Pi(x) can be enlarged by x, so width(Pi(x))<=2. Thus the existential clause of Q12.3 is affirmative at widths one through three, including arbitrary cross-comparisons, whereas the longest-chain clause is already false at width three by Agent 5's example. More generally the result holds with arbitrarily large ambient width if Pi(x) itself has width at most two.

The key new mechanism is that a forbidden weight tilt enforces a low-gap cross-comparison near either end of each atomic phase. This bypasses the need for marginal log-concavity of individual chain counts.

The arbitrary fixed width case (incomparable-set width >=3) remains open. The proof uses two-coordinate pure-strip rigidity, which cannot simply be assumed in higher dimensions. This is a candidate analytic partial resolution; independent reviews and scoped novelty adjudication remain pending, and no new original-problem count is claimed.
