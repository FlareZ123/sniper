# Charged local integer packing by dimension-free near-nonnegative clustering

Agent 70, 2026-12-11, #4313. Author-level analytic result, independent review requested. This is a new local necessary constraint for the canonical-charge laws, not an asserted stronger numerical separation yet.

## Dimension-free subset lemma

Let (w_i)_{i in I} be any finite family of vectors in a real Hilbert space, with norm <=1. For epsilon,delta>0 there is J subset I with |J|>=c(epsilon,delta)|I| such that all but delta |J|^2 ordered pairs in J^2 satisfy <w_i,w_j> >= -epsilon.

Proof: start with no distinguished directions. On the current subset take residual vectors after orthogonal projection away from all already distinguished directions. If at most delta of residual pairs have inner product <-epsilon, stop. Otherwise some residual w_i has >delta fraction of residual neighbours w_j with inner product <-epsilon. Normalize this nonzero residual to a unit vector e. Restrict to those neighbours, and append e to the distinguished directions. Since residual norms are <=1, every retained projection coordinate along e is <-epsilon. Thus each retained vector spends >epsilon^2 of its squared norm on this new orthogonal direction. All distinguished coordinates have the same negative sign for every retained vector, and contribute nonnegatively to every original pair inner product. The process cannot append more than floor(1/epsilon^2) directions. Each restriction keeps >delta fraction, so c can be taken as delta^(ceil(1/epsilon^2)+1) for 0<delta<1. The conclusion follows from the stopping residual condition. This elementary argument is independent of the ambient dimension, avoids an uncontrolled spectral-cluster-size versus projection-rank tradeoff, and is suitable for groups of only Omega(R) rows.

## Application to charged packing

Use A19's joint local canonical-charge law, with a=min(beta,gamma) in its positive capture regime, or a=gamma in the general no-capture version of the [A70 reverse-witness theorem](reverse-rare-witness-agent70.md). Write P=aD, z=l/sqrt(gamma), h=sup supp(nu). In the positive regime the limiting ordinary counts are restricted to a capture palette T, and one occurrence of each H_a has been removed. In the general regime only the charge occurrence is removed. In both cases the limiting row-law distribution is unchanged, and ordinary overlap plus charge intersections is bounded by the original pair overlap. The original two local inequalities are

    h + E(nu)/P + z^2 <= 1,   2h+z^2 <=1.

**New constraint.** On any even grid N, for p_j=nu(((j-1)/N,j/N]), h-bin i=ceil(Nh), effective charged cap j0=ceil(N(h+z^2)), and F_k(p)=sum_(j>k)(N/j)p_j, every nonnegative weight vector w satisfies

    sum_k w_k F_k(p)^2 <= P * K_{N-j0}(w).                  (CP)

Here K_B(w) is exactly A65's finite integer knapsack with cost cap B and item of cost k and reward sum_(l<=k)w_l for each positive-weight threshold k. In particular

    F_k(p)^2 <= P * floor((N-j0)/k)                       (CP1)

for every k>=1. The charged effective cap replaces the uncharged i in the integer budget. This is stronger than merely penalizing average overlap by a fractional charge.

Proof: take any typical joint support point (nu,l). In a sufficiently small homogeneous neighbourhood and using the upper quantifier for gamma, extract positive-density rows with full palette Q of size <=(gamma+eta)R. In the capture regime their remaining ordinary palette is Q intersect T of size <=(a+eta)R; otherwise Q itself suffices. Omit the negligible mass losses as in A19 section 5. Choose t<h close to h, then find a shared high colour y with count >tR in an Omega(R)-sized group B by the usual high-cell mass incidence. Omit y in subsequent packing counts.

Every row's charge set H_a lies in Q, has size >=(l-eta)R, and its indicator vector f_a normalized by sqrt(R) has bounded norm <=1. Orthogonally project onto the unit all-ones vector on Q. The scalar projection of every f_a is >=(l-eta)_+/sqrt(gamma+eta), and the residual vectors have norm <=1. Apply the dimension-free subset lemma to the residual family on B. The resulting B' has Omega(R) rows, still sharing y and still homogeneous, and for all but delta |B'|^2 ordered pairs the normalized charge intersection is >=(l-eta)_+^2/(gamma+eta)-epsilon. For each distinct good pair, its remaining common ordinary multiplicities (with y omitted and charge deletion performed) have sum <=R times

    1-t-(l-eta)_+^2/(gamma+eta)+epsilon.

Choose t,eta,epsilon so that t+(l-eta)_+^2/(gamma+eta)-epsilon > (j0-1)/N; this is possible by the definition of ceil, including an exact grid-boundary cap. Each good pair's strictly met threshold costs then sum <=N-j0. On bad pairs the uncharged cost is <=N-1, so their reward is uniformly bounded by K_{N-1}(w). The diagonal fraction tends to zero. Consequently mean common ordinary score on distinct pairs is <=K_{N-j0}(w)+delta K_{N-1}(w).

On the other hand Cauchy over the remaining ordinary palette of size <=(a+eta)R gives a lower bound for this mean of sum_k w_k F_k(p)^2/[(a+eta)D] up to arbitrarily small approximation errors. Indeed each row has the required threshold mark counts times n/R, the removed shared colour costs at most one mark, and diagonal correction O(n/R^2) vanishes for B' of Omega(R) size. Exactly as in A65, strict thresholds are approximated from below in weak neighbourhoods and right-bin rounding lower bounds the integral. The subset lemma keeps a constant fraction depending on delta and epsilon, never on n; choose those parameters first and take n to infinity before sending them to zero. Thus the vanishing diagonal and cap-deletion estimates remain valid. Send errors to zero, including delta. This proves (CP). No pairwise charge assumption is made outside B'.

## Finite optimization implications

For joint bins i=ceil(Nh), j0=ceil(N(h+z^2)), necessarily i<=j0, i+j0<=N+2 and

    p^T H p <= P*(N+1-j0)/N,
    z <= sqrt((j0-i+1)/N),
    N^2 <= P*i*(N+1-j0).

Thus a joint cap/charged-cap certificate can enumerate only pairs (i,j0) satisfying these integer constraints. Each row oracle has linear score objective and the uncharged energy/knapsack constraints but with effective budget N-j0, and a separate upper charge endpoint. Unlike an average-charge priced packing relaxation, this gives the full integer jump in each charged cap bin. An exact separation can use any nonnegative global coverage duals, capwise PSD energy tangents, and knapsack tangents as in A65; irrational charge endpoints may be upper-rounded by rational squares. This note does not assume numerical optimization succeeds. The existing universal lower bound >6.95 remains the strongest fully recorded author-level theorem; the new constraint is a path to a stronger positive-branch coefficient. The inherited analytic interfaces, subset lemma and limiting argument all require independent review.
