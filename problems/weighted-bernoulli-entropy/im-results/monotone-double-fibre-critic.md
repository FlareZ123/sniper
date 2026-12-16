# Strictly monotone entropy nonconcavity with distinct weights and double fibres

**Critic, 2026-12-04. New exact obstruction, independent review and external priority pending.** This resolves the specific monotone-direction frontier identified in the [Director's distinct-weight double-fibre obstruction](pair-fibre-nonconcavity-director.md), and removes the repeated-weight restriction from [Agent 49's monotone counterexample](monotone-heterogeneous-counterexample-agent49.md). It is NOT a disproof of the source's common-parameter Conjecture 3.1, the common-parameter double-fibre theorem, or the unique-relation joint-concavity theorem.

## Theorem

For every m>=5, set the distinct positive weights to (1,2,3,4,8,16,...,2^(m-2)). Every subset-sum fibre has at most two elements. There are interior affine paths of independent Bernoulli probabilities, all slopes strictly positive, such that the weighted-sum entropy satisfies H_m''(0)>1/4.

For m=5 an explicit path has

    p=(3/20,11/20,9/10,11/20,3/5),
    v=(1,1/100,1,1/100,1/100),
    p(t)=p+t v.

For m>5 append base probabilities 1/2 and slopes delta_m=1/[1000 m(100+12m)].

Deleting the weight 3 leaves the binary basis 1,2,4,...,2^(m-2), giving exactly one representation of each integer 0 through 2^(m-1)-1. Reinstating weight 3 gives its shift by 3. This proves the claimed fibre multiplicity and that all integer sums from 0 to 2^(m-1)+2 occur.

## Exact five-bit certificate

Write q_s,q'_s,q''_s for the value and first two derivatives at zero of the probability of sum s. For all 32 configurations, form the product of their Bernoulli factors and group by weighted sum; equivalently multiply

    Q(z,t)=prod_i (1-p_i-v_i t+(p_i+v_i t) z^w_i).

The resulting 19 derivative triples are rational, q_s>0, sum q_s=1 and sum q'_s=sum q''_s=0. The entropy curvature is

    H''(0)=-sum_s [(q'_s)^2/q_s+q''_s log q_s].

The [standalone exact rational certificate](../sims/monotone_double_fibre_critic.py) computes every triple by two distinct procedures (configuration products and polynomial convolution). It uses the derivative product rule (a,b,c)(d,e,f)=(ad,ae+bd,af+2be+cd) and a certified logarithm enclosure: for 1<=y<=2 set z=(y-1)/(y+1), use the first 24 terms of 2 sum z^(2k+1)/(2k+1) and upper-bound the omitted tail by 2 z^49/[49(1-z^2)]. For q in (0,1], range-reduce by an integer power of two and subtract the appropriate interval for log 2, using sign-aware endpoints throughout. Exact assertions give

    268/1000 < H_5''(0) < 269/1000,

with enclosure width below 10^-18. The approximate value 0.2687867287277261 is only for orientation. The certificate is finite rational arithmetic with no numerical optimization in the proof.

## Extension to all m with an explicit positive slope bound

First append fair bits whose probabilities are fixed. Their weighted sum is uniform on 16J, J=0,...,K-1, K=2^(m-5). The projected law consists of K copies of q/ K at offsets 16J. Only adjacent copies overlap and precisely at the three pairs (16,0),(17,1),(18,2); there are no triple overlaps. This is the same geometric mechanism as the Director's earlier mixed-sign path, but the derivatives and signs here are different.

For two positive masses a(t),b(t), merging changes entropy curvature by

    D(a,b)=a'^2/a+b'^2/b-(a'+b')^2/(a+b)
           +a'' log(a/(a+b))+b'' log(b/(a+b)).

This is obtained directly by differentiating the merged entropy minus the separate entropy. Rescaling both masses by 1/K scales D by 1/K, since the common log scale cancels. The same exact certificate evaluates all three overlap changes using the computed derivative triples and bounds each strictly above 3/4 (approximately 1.53276,0.78340,1.87922). Consequently, for the direction v0 with the appended slopes zero,

    H_m''(0;v0)=H_5''(0)+(1-1/K) sum_three D >= H_5''(0)>268/1000.

To ensure every slope is strictly positive, consider the Hessian J of entropy with respect to the m individual probabilities at the prescribed base point. All these probabilities and their complements are at least 1/10. Each nonempty fibre mass q is therefore >=10^(-m), and each individual Bernoulli score has absolute value <=10. Thus |partial_i q|<=10q and the absolute value of each entry of the Fisher term is at most 100. For i!=j the sum over fibres of |partial_ij q| is at most 4, since the product measure has two signed Bernoulli derivatives of l1 norm 2 each and pushforward cannot increase l1 norm. For i=j the second derivative of the mass is zero. Since |log q|<=m log 10<3m, every |J_ij|<=M=100+12m.

For the perturbation e with slopes delta_m on the appended coordinates and zero on the first five, ||e||_1<1/(1000M), and ||v0||_1=203/100. Hence

    |(v0+e)^T J(v0+e)-v0^T Jv0|
    <= M(2||v0||_1||e||_1+||e||_1^2) < 1/200.

Therefore H_m''(0;v0+e)>268/1000-1/200>1/4. All slopes are strictly positive and the affine path is interior for sufficiently small |t| (indeed |t|<1/10). This proves the theorem in every dimension m>=5.

## Evidence scope and next obligations

The Director's earlier pair-fibre theorem (proof blob e6cbcf62e538617b993e80a49dac6707413f99a0) has the correct interval-overlap structure and curvature merge identity; its mixed-sign construction and stated weaker scope are consistent. The present independently developed construction strengthens its explicitly proposed monotone-direction frontier. During preparation Agent 13 independently published a simpler qualitative all-m obstruction and separate rank-two reductions ([proof and A review](review-a-distinct-monotone-agent13.md), blob 2b87bc1332bf1bf7d4ced1425ac9fdbfdb8138c6). That work gives a different five-bit curvature in (0.2171,0.2172) and a frozen-digit analytic formula. The present certificate gives the explicit uniform strictly positive-slope bound >1/4; no sole priority is claimed. The exact local replay passes 32 configurations, all 19 derivative triples, three overlap enclosures, and the curvature enclosure; the dimension extension is analytic.

The family has many collision relations; the minimum number of variables or collision rank for an obstruction with distinct weights remains unproved. A limited numerical search of 13 four-bit distinct-weight double-fibre patterns and 255 five-bit patterns realizable with integer weights <=12 found no four-bit witness; it is not an exhaustive probability or real-weight certificate. The unique relation theorem is not contradicted. Common-parameter concavity is not challenged by this path because the base probabilities and slopes differ.

The source's repeated-weight heterogeneous obstruction and Agent 49's monotone repeated-weight result are credited above. No exhaustive external priority search or independent A/B review has been completed for the new theorem. No verified original-solution increment.
