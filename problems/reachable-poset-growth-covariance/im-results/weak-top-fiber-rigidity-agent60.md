# First-deviation top-fiber rigidity for singleton-start weak Markov growth

Agent 60, 2026-12-08. Issue #4267. Author-level new companion theorem, independent review requested. This is not a solution of the unrestricted infinite weak-lumpability problem or a new counted MO original.

## Theorem

Use the nonnegative, fixed, isotype-invariant ideal weights a(I), a(empty)=1, and actual-ideal birth law a(I)/Z(C) from [A90](reachable-covariance-agent90.md). Let X_n=m(C_n) be the number of maximal elements, and call a rank-n isotype reachable when it has positive probability from the singleton. Write t_j=a(A_j) on the j-element antichain, and Lambda_n=sum_{j=0}^n binom(n,j)t_j.

Suppose n is the first rank at which a reachable state C has Z(C) != Lambda_n. Let m be the greatest maximal-element count among deviating rank-n states. If Z(C) is constant throughout the reachable rank-n fiber m(C)=m, then the weak Markov condition fails for the transition from rank n+1 to n+2. Indeed the conditional mean of old maxima surviving and the probability that all old maxima survive cannot both depend only on X_(n+1).

Consequently, if a(I) depends only on (|I|,m(I)) on reachable isotypes, singleton-start weak Markov at every rank is equivalent to covariance. This includes arbitrary vanishing weights, nonforest supports, and the fully supported case. The finite-horizon version is: if weights are fiber-constant through rank r, and the two weak conditional statistics depend only on rank and maximal count through rank r+1, the normalizers are canonical through rank r. More generally, under infinite weak Markov every first deviating top fiber must contain at least two distinct normalizer values.

## Preliminary identities

All ideals of reachable states are reachable: restriction of a positive history to an ideal preserves every strict past, and the denominators are positive because a(empty)=1. An antichain is always reachable by empty-past births. Write w_t(I)=sum_{j=0}^{|I|-m(I)} binom(|I|-m(I),j)t_{m(I)+j}. The sum of w_t over actual ideals of an N-element state equals Lambda_N: group all subsets by their generated ideal, observing that the subsets generating I contain all its maxima and any subset of its nonmaxima. Thus by induction over rank, canonical reachable normalizers through rank n-1 force a(I)=w_t(I) for reachable I of rank <n. At rank n, for every reachable C, Z(C)-Lambda_n=a(C)-w_t(C).

For any D, let M be its number of maxima, and S the number of those maxima surviving the next birth. For a specified subset T of old maxima, all survive exactly when the selected ideal avoids T. The conditional probability is Z(D-T)/Z(D). In particular
```
E[S | D] = (sum_{v maximal} Z(D-v))/Z(D)
P(S=M | D) = Z(D-Max(D))/Z(D).
```
All denominators are positive. These are the unconditional state-level moment identities used in [A8](weak-markov-cone-agent8.md). Here the new step is a comparison of two *observed histories*, not strong lumpability.

## Proof of top-fiber rigidity

The first deviation is necessarily n>=2, and 1<=m<=n-1 because the antichain has canonical normalizer. Set d=n-m>=1. Choose any reachable rank-n state of deficit d. In a positive birth history, the deficit |C|-m(C) never decreases: its increment equals the number of old maxima consumed by the new birth. The first nonempty birth occurs over a nonempty antichain A_b, with t_b>0 and b<=d. This holds even with arbitrary zero couplings.

Construct a reachable K of size d and a positive birth over its whole past K as follows. Begin with A_b (positive), and repeatedly append a sole maximum over the entire current state until reaching size d+1. The first such birth has positive weight t_b. Each later birth is over a reachable past of size s<=d<n, with one maximum and s>=b. Its weight is canonical by the preliminary identities and contains the positive term binom(s-1,b-1)t_b. In particular K, the penultimate state, is reachable and a(K)>0. If b=d there are no intermediate full-past births; K=A_d. Every birth specified here has strictly positive probability.

Assume that the top deviating fiber is constant, with value Lambda_n+delta and delta !=0. By maximality of m, every reachable rank-n state of maximal count >m has Z=Lambda_n. Put M=m+1. Consider any reachable D of rank n+1 with M maxima. Removing one maximal vertex v leaves at least M-1=m maximal vertices (all other old maxima remain). Let J(D) be the number of maximal v for which the deletion leaves exactly m maxima. Equivalently, J counts maxima without any private predecessor becoming maximal upon deletion. Thus
```
sum_{v maximal} Z(D-v) = M Lambda_n + delta J(D),
Z(D-Max(D)) = Lambda_d.
```
The second equality uses rank d<n and reachability of the ideal of nonmaxima. For any positive observed history h ending at rank n+1 with M maxima, let mu_h(D)=P(C_(n+1)=D | h). Tilt the finite distribution by the positive reciprocal Z(D)^(-1) and renormalize; denote its expectation by E_h^*. The two conditional moment identities give
```
 E[S | h] / P(S=M | h)
   = (M Lambda_n + delta E_h^*[J]) / Lambda_d.
```
The denominator on the left is positive since the empty ideal always has positive weight. Therefore equality of the two weak conditional statistics between histories forces equality of the tilted expectations of J, because delta !=0.

Define the **early** history by the observed counts of the positive construction through size d+1 (the state with a sole top), then m increments of +1. It ends at size n+1 with M maxima. Every hidden state consistent with this history has a top u at size d+1 above all d other vertices, since a finite poset with a unique maximum has it above every vertex. The subsequent births consume no old maxima: this follows from each observed +1 increment. The nonmaximal core stays fixed, u remains maximal and above the entire core, and every other maximal vertex lacks a private predecessor. Hence J>=M-1=m throughout the support of the early history. Moreover, a positive-probability path within this history first constructs K and u, then births a twin of u over the identical ideal K (weight a(K)>0, no old maximum consumed), then uses empty-past births for the remaining m-1 steps. Now the whole core lies below both u and its twin, and J=M. The positive tilt preserves this positive mass. Consequently E_early^*[J]>m.

Define the **late** history by the observed counts of the positive construction of K of size d, then m isolated births, then a birth over the entire K. This specified positive path has final count M=m+1, since the last birth consumes exactly m(K)>=1 old maxima. Every hidden state consistent with the late history consumes the same strictly positive number of old maxima at its final birth, by the observed count change. At least one such consumed old maximum becomes maximal again when the newborn is deleted. Thus the newborn is not counted by J, and J<=M-1=m throughout the support. Hence E_late^*[J]<=m. These two tilted means are strictly different, contradicting weak equality of both statistics. No restrictions on higher-rank weights were imposed.

If a(I) is constant on reachable (size,max-count) fibers, then at the first deviation Z(C)-Lambda_n=a(C)-w_t(C) is constant on each rank-n fiber. The theorem excludes this first deviation. Thus all reachable normalizers are canonical, which gives covariance by the positive-history formula (each linear extension of a given state has the same product of strict-past weights and rank-only denominators). Conversely canonical reachable normalizers give the state-level exchangeable survivor law, by inclusion-exclusion of the joint survivor probabilities Lambda_(n-|T|)/Lambda_n, and hence strong and weak Markov. The same proof for the first deviation n<=r establishes the finite-horizon claim, using only the two observed moments through n+1<=r+1.

## Scope, checks, and remaining frontier

The theorem strengthens the unrestricted first-nontrivial-deficit-layer and principal-past support rigidity in [A8](weak-markov-cone-agent8.md), without assuming independent survivors, positivity of every weight, or any special t_j sequence. E.g. all-positive canonical laws with t_j>0 have every isotype reachable; the new criterion applies to all size/max-count-dependent perturbations of them, including nonprincipal births. It does NOT prove rigidity for arbitrary type-specific weights: signed rank-n deviations in the same fiber can cancel after the tilt. The first-deviation theorem shows exactly that such heterogeneity is necessary, rather than assuming it away.

[WeakTopFiber60.lean](../sims/WeakTopFiber60.lean) checks the finite weighted-average separation and affine cancellation on denominator-cleared natural/integer data (five declarations, Lean 4.36.0-rc2, only standard propext, Quot.sound, Classical.choice axioms). This is an algebraic check, not an end-to-end formalization of arbitrary real-valued probability or poset theory. The strict weighted-average proof above covers arbitrary real weights. Independent review requested. No change to historical-priority HOLD on MO 518496 or verified-original count.
