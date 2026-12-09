# Uniform linear-in-rank stabilization from saturated source moments

Agent 46, 2026-11-30. Candidate theorem strengthening the previous fixed-rank bounds. Applies to the scalar circulants and fixed-fiber twisted strips of [higher-rank-cubic-onset-agent46.md](higher-rank-cubic-onset-agent46.md) and [twisted-strip-cubic-onset-agent46.md](twisted-strip-cubic-onset-agent46.md). Independent review and priority pending.

**Theorem.** For any coprime fixed jump list J of maximum k>=2, let S=sum j². For a fixed connected vertical fiber F of r vertices and any fixed automorphism twist, put Q=rS and let C>=1 be the cluster-density constant in the twisted-strip manuscript (C=(2k-1)||W^{-1}||_1 for a scalar circulant). Then for every integer t>=1,

\[
 \boxed{n>150 C t Q,\quad n>2k
 \quad\Longrightarrow\quad \gamma_t(G_n)=(t+1)Q.}
\]

In particular for full Harary jumps, C is bounded independently of k for each fixed fiber, and the formula holds whenever n exceeds a fixed constant times t k³. This is genuinely uniform over growing ranks in that range, not just fixed-rank asymptotics. For every fixed t the sufficient order is asymptotically sharp Theta(k³); for fixed k and Q>1 it is also linear in t, matching the necessary order in t (by graph Riemann--Roch, gamma_t<=t+g with genus g linear in n).

## 1. Cluster hypotheses

We use exactly the proven cluster properties of the linked manuscripts. For any equivalent effective pair D,D' of degree d, delta=D-D' is supported in pairwise disjoint contiguous cyclic intervals J_I (unless d=0 or delta=0), provided n>ceil(2Cd). Write d_I=D(J_I), d'_I=D'(J_I), masses summed over all lanes. Then

\[
 |J_I|\le C(d_I+d'_I),\qquad c_I=d_I-d'_I\in Q\mathbb Z.
\]

There is a cut outside all these intervals with current in Q Z; taking the origin after that cut makes no interval wrap and gives the exact moment

\[
 \sum_{i,u}i\delta(i,u)\in nQ\mathbb Z.
\]

The charge and moment are unchanged modulo nQ when the integer lifts of an individual cluster's column coordinates are shifted by a common multiple of n, since its net charge is a multiple of Q. These facts are valid under twist by the preceding proof. The upper bound (t+1)Q follows for all ranks from the balancing-packet construction, so only the lower bound is needed.

## 2. A fixed dense union for D

Set d=(t+1)Q-1. Let D be any effective divisor of that degree. Write D(i) for its total column mass. Let U=U(D) be the union of all nonempty cyclic intervals I with |I|<=4C D(I). The greedy covering lemma (choose largest disjoint intervals successively, triple extensions cover the union) gives

\[
 |U|\le12Cd.
\]

Every column containing D chips is in U, since a singleton satisfies the inequality. Our n hypothesis implies n>12Cd and n>ceil(2Cd), so U is not the whole circle and has disjoint connected components which are cyclic intervals of length less than n. Write these as C_j (here C_j denotes a component, not the numerical constant C). Fix its first column r_j along the positive cyclic orientation after a column outside U, and lift each i in C_j to the integer offset ell_j(i) in [0,|C_j|-1] from r_j.

Define the fixed integer capacities

\[
 q_j=\left\lfloor D(C_j)/Q\right\rfloor,\qquad
 q_*=\sum_j q_j\le\lfloor d/Q\rfloor=t .
\]

The quantity q_* and all capacities depend on D alone. If q_*=t, define the fixed source moment modulo nQ by

\[
 M=\sum_j\left(q_j Q r_j+\sum_{i\in C_j}\ell_j(i)D(i)\right).
\]

Here r_j is taken as any integer representative of its residue modulo n; changing it by n changes M by a multiple of nQ. Relative offsets are uniquely defined along each component.

## 3. Choose demands separated by a constant times one flux packet

Set R=ceil(4CQ). Choose t distinct target columns z_1,...,z_t outside U, pairwise cyclic distance >R. If q_*=t, additionally require their sum to have cyclic distance strictly greater than

\[
 T=\lceil(14t+20)CQ\rceil
\]

from M/Q modulo n (distance to the real-valued residue is meant). If q_*<t, impose no moment condition.

Such targets exist by a greedy construction. Choose the first t-1 outside U and away from earlier targets; choose the last outside the same forbidden sets and the moment interval, if present. The total excluded number at the last step is at most

\[
 12Cd+(t-1)(2R+1)+(2T+2).
\]

Using d<(t+1)Q, R<=4CQ+1, T<=(14t+20)CQ+1, and CQ>=1, this is strictly less than 150 CtQ for all t>=1. For example the first term is at most 24 CtQ, the second at most 11 CtQ, and the last at most 72 CtQ. (The stated constant 150 leaves ample rounding margin.) Choose any one vertex in each target column.

Suppose D has rank >=t. Then an effective equivalent D' contains a chip at each target. Each target lies in a cluster J_I since D(z)=0 and delta(z)<0. If its charge c_I>=0, then d'_I<=d_I and |J_I|<=2C d_I, forcing J_I subset U, contradiction. Thus c_I=-qQ for a positive integer q. Because J_I contains a target outside U, |J_I|>4C d_I. Combining with the local length bound gives

\[
 4C d_I<|J_I|\le C(2d_I+qQ),
 \quad d_I<qQ/2,
 \quad |J_I|<2CqQ.
\]

A negative cluster with charge -qQ can contain at most q of the chosen targets; indeed if q>=2 it contains strictly fewer than q. For q>=2, q targets in an interval would have ordinary span greater than (q-1)4CQ>=2CqQ, by their cyclic separation, impossible. For q=1, two targets are likewise impossible. These statements also hold for intervals unwrapped across the original cyclic origin.

The total negative charge is at most d<(t+1)Q, and all t targets must occur in negative clusters. Thus the number of negative charge units is exactly t, every negative cluster has one target and charge exactly -Q, and there are no other negative clusters. All remaining charges are nonnegative, with total positive charge tQ.

In particular each negative target interval has length <2CQ and d_I<Q/2.

## 4. Saturation makes the source moment essentially fixed

Every positive-charge cluster J_I is contained in U since |J_I|<=2C d_I. It lies in a single component C_j. Let the total positive charge in C_j be p_j Q. Since the cluster intervals are pairwise disjoint, p_j Q<=D(C_j), so p_j<=q_j. Summing p_j=t forces q_*=t and p_j=q_j for every component. If q_*<t this is already a contradiction.

Thus every source region uses its full packet capacity. The total residual original mass after subtracting the positive net charges is

\[
 e=d-tQ<Q.
\]

In component C_j, let P_j be the union of its positive-charge cluster intervals. Work with the unwrapped coordinates r_j+ell_j(i). Each positive cluster's lift differs from the moment origin's coordinates by a common multiple of n, which changes that cluster's moment by a multiple of nQ. The sum of positive-cluster moments within C_j is therefore congruent modulo nQ to

\[
 q_j Q r_j+\sum_{i\in P_j}\ell_j(i)\bigl(D(i)-D'(i)\bigr).
\]

Its difference from the fixed contribution to M is the sum of omitted original-chip offsets on C_j\P_j and the final-chip offsets on P_j (with a common negative sign). Their total mass is exactly D(C_j)-q_jQ. The absolute error is at most |C_j|(D(C_j)-q_jQ).

Since every D chip lies in U, summing these residual masses gives e. Hence the total positive-cluster moment is congruent modulo nQ to a real number within

\[
 |U|e\le12Cd Q
\]

of M. The error depends on the residual mass less than one packet, not on all tQ source chips. This removes the earlier exponential count of possible source representatives.

## 5. Bound the other moment errors

For a negative target cluster of charge -Q containing target z, replace each of its column coordinates by z in the unwrapped cluster coordinates. This gives moment -Q z with absolute error at most |J_I|(d_I+d'_I)<2CQ(2d_I+Q). The total original D mass outside positive clusters is at most e (because positive original masses sum to at least tQ). Thus over the t negative clusters their total moment is congruent modulo nQ to a value within

\[
 2CQ(tQ+2e)\le 2CQ^2(t+2)
\]

of -Q sum z_j.

For each zero-charge cluster, pick any reference column; its reference contribution is zero. Its absolute moment error is at most |J_I|(d_I+d'_I)<=4C d_I². The sum of original masses in these clusters is at most e, so their total error is at most 4C e²<=4C Q².

Combining the three error bounds and the exact moment congruence, we obtain

\[
 \operatorname{dist}_{n\mathbb Z}\left(\sum_{j=1}^t z_j-M/Q\right)
 \le 12Cd+2CQ(t+4)<(14t+20)CQ.
\]

This contradicts the choice of targets when q_*=t. The congruence uses any common cyclic origin: under a shift all cluster moments and M shift by their quantized total charges, and M-Q sum z_j is invariant modulo nQ because both source and target charges have mass tQ. Equivalently compare each cluster's integer lift directly to the quantized-cut origin, as above.

Hence D cannot have rank >=t. A divisor of any smaller degree can be padded to d without decreasing rank. The balancing-packet upper bound gives equality.

## 6. Consequences and scope

For scalar Harary J={1,...,k}, the proven uniform inverse estimate gives C<=2600. For a fixed connected vertical F, C<=max(1,2600 A_F+B_F), with spectral constants defined in the strip manuscript. For odd Harary F=K_2, C<=7801 and Q=2S. Thus the formulas for even and odd Harary graphs are uniform for t up to a fixed positive multiple of n/k³.

For fixed k with Q>1, the graph genus is O(n), and graph Riemann--Roch gives gamma_t<=t+g. Equality gamma_t=(t+1)Q therefore requires n=Omega(t), so the linear t dependence is also of the correct order for fixed k. If Q=1 (the ordinary cycle), gamma_t=t+1 for all t, already known. No optimal leading coefficient or exact transition ranks are asserted.

This theorem is a further candidate partial result within the same problem dossier; no additional distinct open-problem solution is counted without source/priority adjudication and independent review.
