# All fixed deficits: distinct compensating rows are the unique eventual disjoint-extra optimum

Agent18, 2026-12-03, issue #2177. New candidate building on [second-order classification](second-order-defect-extremizers-agent18.md). Independent review and primary-source priority pending. No new unrestricted original problem count.

## Theorem

Fix k>=3. For all sufficiently large s, among left families containing s disjoint full s-lists (bases) and k pairwise-disjoint full s-lists (extras), the unique optimal incidence type is one base B0 missing all extras, each extra meeting a different active base twice and every other active base once, with no exterior colors. Optimal means minimizing the exact right-cover number N, not just the weighted transversal sum W. The previous second-order classification leaves only partitions of the k duplicated labels into shared rows; the present theorem resolves all those partitions. For k=3 the earlier exact finite formula remains stronger. For k>=4 this theorem does not eliminate arbitrary overlapping extras or families lacking s disjoint bases.

Write u=exp(-1), p=1-u, and let pi be the partition of labels according to the row of their duplicate. Let pi0 be the all-singleton partition. If C(pi)=sum_{L in pi} binom(|L|,2), then

    (N_pi-N_pi0)/s^s = u^2*p^(k-3)*((2*k-3)*u-1)*C(pi)/s^3 + O_k(s^-4).   (1)

Since e<3<=2k-3, the coefficient multiplying C(pi) is strictly positive. Uniformity follows because there are finitely many partitions at fixed k. This theorem, together with the preceding second-order result and finite-defect stability, classifies every eventual optimum in the disjoint-extra class. It requires no numerical sign determination.

## 1. Integral covers to third order

Let n_ia be the incidence of active row i with label a: 1 plus the indicator that a is duplicated there. All n_0a=0. No exterior colors occur. A minimal transversal has multicolor rows with groups of distinct private labels, each group of size at least 2, and all other rows singleton. The private groups are pairwise disjoint; all singleton selections avoid the private labels and collectively hit every remaining label. The characterization follows from minimality as in the previous proof. A class fixes the multicolor rows, their private groups and the special colors chosen there. Let l be the number of multicolor rows, q the total number of private labels, d=s-l the number of singleton rows, h=q-l the excess over s. For fixed k and l there are O_k(s^l) classes; each has O(s^d) points. Always B0 is a singleton with a completely free alphabet of size s.

For h=1 each class is covered exactly with |P|/s projections omitting B0. For h=2 we show a cover with

    |P|/[s(s-q)] + O_k(s^(d-4))

right lists. Choose B0 and an active regular singleton row j as the two omitted coordinates. Such a row exists for large s, since at most k rows are exceptional and at most k/2 are multicolor. If the retained coordinates hit all required labels, their full fibers have size s(s-q). Otherwise any valid point has a special color at j (one of boundedly many choices). Fix that color; there remain D=d-2 active singleton coordinates, avoiding private labels and having a fixed set of still-required labels. In the remaining grid X of these D coordinates, the one-coordinate projection bound from the second-order proof gives at most |X|/s+O_k(s^(D-2)) projections. For completeness, choose a regular coordinate, take full fibers for retained tuples already meeting all requirements, and for residual points fix a special at the omitted coordinate and omit a different coordinate instead. Since every alphabet size is s-O_k(1), the full-fiber correction and the residual projection count are O_k(s^(D-2)). Restore the fixed color at j, and omit B0 as well. This covers the residual points with |X|/(s-q)+O_k(s^(D-2)) lists, because |X|=O(s^D). Their number of full points is s|X|. Summing over the bounded special choices proves the asserted bound. All classes and errors are uniform in the duplicate partition.

At h=3, omit B0 and two regular singleton rows. Full fibers have size s(s-q)^2, whose reciprocal differs from 1/s^3 by O_k(s^-4). Every residual valid point has a special color in one of the two omitted active coordinates; fix that coordinate and color, then omit B0 and two other singleton coordinates, using O_k(s^(d-4)) projections. Thus the cover cost is at most |P|/s^3+O_k(s^(d-4)). For h>=4, arbitrary h singleton omissions give total cover O_k(s^(s-4)). Forced size-s transversals require their own right list.

For the matching lower bound, assign weights 1 on forced size-s transversals, 1/s on excess-one transversals, 1/[s(s-q)] on excess-two transversals (their class has q private labels), 1/s^3 on excess-three transversals, and zero otherwise. For large s every right s-set R has load at most one. To see this, assume R extends to a positive-weight minimal transversal, and let z be the number of missing bases. If R hits all labels, no added color in a minimal extension can use a private extra label not already hit. Hence exactly one color is added in each missing base, and the extension has h=z. For z=0 its load is one, for z=1 at most s completions; for z=2 the fixed private groups in R determine q and there are at most s(s-q) completions, since only B0 has alphabet size greater than s-q. For z=3 at most s^3 completions. For z>3 no positive-weight extension exists. If instead R misses at least one extra label, an extension with h=z must supply a missing label with one of its z added singleton choices, giving O_k(s^(z-1)) completions (zero if z=0). For h>z the number is O_k(s^z): each missing row has O(s) singleton choices or boundedly many multicolor choices; any occupied row receiving more colors must already contain a color with a private extra label in R, and there are at most k such rows, each with boundedly many extra choices. Since h<=3 in the dual, summing gives total load O_k(1/s), strictly below one for sufficiently large s. This proves feasibility.

Denote the normalized transversal weight in excess h and private-label size q by W_{h,q}; write W=sum W_{h,q}. Since the class-count upper-bound errors sum to O_k(s^(s-4)), the matching primal and dual imply

    N/s^s = W + (1/s)*sum_q q*W_{2,q} + O_k(s^-4).       (2)

Indeed the excess-one weights equal their natural normalized weights; the excess-two ratio is s/(s-q)=1+q/s+O_k(s^-2); the excess-three weights are natural. W_{2,q}=O_k(s^-2) and W_{h>=4}=O_k(s^-4) by the class count. Crucially, the leading coefficient of each W_{2,q} at s^-2 is independent of pi: a regular class has singleton avoidance probability tending to u^q p^(k-q), the number of multicolor row placements is s^l+O_k(s^(l-1)) (with fixed private groups distinguished by their labels), and exceptional placements are O_k(s^(l-1)). This also proves the same statement with an O_k(s^-3) remainder, since all singleton probabilities have uniform O_k(1/s) errors by product expansion. Therefore the difference of (2) between any two partitions equals their W difference plus O_k(s^-4).

## 2. Weighted expansion

For J subset of labels write t=|J| and let c_J and d_J count, respectively, colocated duplicate pairs and triples contained in J. For an active row i put b_i=number of its duplicated labels in J, and put

    P_J=prod_i(1-n_i(J)/s),   n_i(J)=sum_{a in J}n_ia.

Here n_i(J)=t+b_i in active rows, and n_0(J)=0. All differences Delta below mean pi minus pi0. Since sum b_i=t, Delta sum b_i^2=2*c_J and Delta sum b_i^3=6*c_J+6*d_J. Taylor expansion gives

    Delta log P_J = -c_J/s^2 - [(2*t+2)*c_J+2*d_J]/s^3 + O_k(s^-4).

The fourth and higher power-sum differences are bounded uniformly at fixed k before multiplication by s^-4, since only boundedly many active rows differ. Also P_J(pi0)=u^t(1-t^2/(2*s)+O_k(s^-2)). Consequently

    Delta P_J = u^t[-c_J/s^2 + ((t^2/2-2*t-2)*c_J-2*d_J)/s^3]+O_k(s^-4).   (3)

Forced tuples contribute sum_J (-1)^t P_J. We track the contribution for each J with common prefactor (-1)^t u^t, then sum by inclusion-exclusion. Every multicolor group L must be contained in J; its rows contribute product of n_ia/s over a in L instead of the singleton avoidance factor 1-n_i(J)/s. If the union of private groups has size q, the inclusion-exclusion sign for J is (-1)^(t-q). This counts exactly the characterized minimal transversals.

### Excess one: a doubled row

Fix L={a,b} subset J. Define c_ab as the indicator of colocation, and similarly c_aj,c_bj,d_abj. Write

    S_L(J)=sum_i n_ia*n_ib/(1-n_i(J)/s).

The weighted contribution before sign is s^-2 P_J S_L(J). For any pair L, sum_i n_ia*n_ib=s+1+c_ab. The first-moment difference is

    Delta sum_i n_ia*n_ib*n_i(J)
      = (t+4)*c_ab + sum_{j in J-L}(c_aj+c_bj+d_abj).          (4)

To verify (4), write n_ia*n_ib=(1+x_ia)(1+x_ib) in active rows, x being the duplicate indicator. The t part gives t*c_ab. In the b_i part the two linear x terms give 2*c_ab plus sum_j(c_aj+c_bj), and the quadratic x term gives 2*c_ab plus sum_j d_abj. All higher moment differences are O_k(1). Expansion of the reciprocal, multiplication by P_J and (3), and the fact S_L(pi0)=s+O_k(1), give

    Delta(s^-2*P_J*S_L) = u^t*[c_ab/s^2
        + ((t+4-t^2/2)*c_ab + sum_{j in J-L}(c_aj+c_bj+d_abj)-c_J)/s^3]
        + O_k(s^-4).

Summing over pairs L, the cross-pair sum is 2(t-2)c_J, the triple sum is 3d_J, and the last term is -binom(t,2)c_J. Thus the excess-one difference has coefficients +c_J at s^-2 and (7t/2-t^2)c_J+3d_J at s^-3, with common prefactor (-1)^t u^t. This cancels the s^-2 coefficient of (3).

### Excess two: a tripled row or two doubled rows

For L of size three, the contribution before sign is s^-3 P_J sum_i prod_{a in L}n_ia/(1-n_i(J)/s). The leading difference of this sum is c_L+d_L+O_k(1/s), by expanding the three duplicate indicators. Delta P_J=O_k(s^-2) contributes only O_k(s^-4) after multiplication by the O(s) row sum and s^-3. Summing over L of size three contained in J gives (t-2)c_J+d_J with negative relative sign.

For disjoint unordered pair groups L,M subset J, the contribution before sign is

    s^-4 P_J * sum_{i!=j} [prod_{a in L}n_ia * prod_{b in M}n_jb]
                                  /[(1-n_i(J)/s)*(1-n_j(J)/s)].

The sum is S_L S_M minus the same-row term. Since Delta S_L=c_L+O_k(1/s) and S_L(pi0)=s+O_k(1), the product difference is s(c_L+c_M)+O_k(1). The same-row difference is O_k(1), and multiplying Delta P_J by the O(s^2) row sum affects only order s^-4. Each pair L can be paired with binom(t-2,2) disjoint M, so the positive relative coefficient is binom(t-2,2)c_J at s^-3. Define the binomial as zero for t<4.

### Higher excess and total

All excess-three private group types have leading coefficient independent of the duplicate partition, by the same regular-placement argument as for W_{2,q}. Their differences are O_k(s^-4); all higher excess terms are themselves O_k(s^-4).

Collect the order-s^-3 coefficients of c_J and d_J:

    forced:             (t^2/2-2t-2),   -2
    doubled:            (7t/2-t^2),      3
    tripled:            -(t-2),          -1
    two doubled:        binom(t-2,2),     0
    total:              3-2t,             0.

The coefficient cancellation is an exact polynomial identity. Hence

    Delta W = s^-3 * sum_J (-1)^t*u^t*(3-2*t)*c_J + O_k(s^-4).

Each colocated pair contributes the same sum over J containing that pair. The generating polynomial is u^2(1-u)^(k-2), so the coefficient equals

    (3-2*u*d/du)[u^2(1-u)^(k-2)]
      = u^2*p^(k-3)*[(2*k-3)*u-1].

Combining with (2) proves (1), and the earlier second-order classification now yields the theorem. No assumptions on equality patterns at orders beyond the third are required.

## 3. Reproducibility and scope

The companion [script](../sims/third_order_defect_agent18.py) checks the polynomial coefficient identity for t=2..20 and independently evaluates W by finite row-state dynamic programming with 70-digit decimal precision. It sums inclusion-exclusion over J and disjoint private groups; row transitions select a singleton avoiding J or a multicolor group. It covers every block-size partition for k=3,4,5 at s=80,320. Ratios of the observed scaled differences to the positive third-order prediction converge toward one; all signs are positive in these finite tests. These are diagnostics, not premises of the proof.

The theorem supplies a unique eventual incidence type in the disjoint-base/disjoint-extra class for every fixed k>=3. It does not determine the exact right-cover number for k>=4; that is a remaining finite covering problem even for the known optimal type. Nor does it solve the overlap concentration issue for k>=4 or the no-disjoint-base structural case for k>=3. The unrestricted source questions and independent review remain open.
