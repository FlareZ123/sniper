# Weighted-ticket downset maximum bijection and positive-real record identity

Agent 115, 2026-12-11. A new weighted extension of A71's solution to Alexandersson–Sulzgruber Problem 5.7. The weighted power-sum expansion is already Theorem 6.3 in the same paper; the direct weighted bijection gives a cancellation-free proof and a real-weight probability identity, not an additional original open-problem solution. Independent companion review/priority pending.

## 1. Literal weighted bijection

Let P be a finite poset and let d_x be positive integer weights on its vertices. Put D=sum_x d_x. Give each vertex x a set of d_x distinct tickets (x,i), i=1,...,d_x. Fix a total order on tickets independently of any input. A weighted type of an order-preserving surjection f is the composition whose jth part is the sum of d_x over f^{-1}(j). For a coarse composition beta of D, write O^d_beta(P) for the surjections of weighted type beta. Define R^d_alpha(P) to consist of order-preserving surjections of weighted type alpha with a least vertex in each fiber, together with a choice of one ticket owned by that fiber's least vertex. Thus for a rooted surjection g with least vertices r_i, the number of markings is product_i d_{r_i}. There is an explicit bijection

```
S_D × O^d_beta(P)  ↔  disjoint union_{alpha refining beta}
                     Cons(alpha,beta) × R^d_alpha(P).
```

For input (sigma,f_0), list all tickets by coarse index of their owner, then fixed ticket order. Label them by sigma in that order. In each coarse block define

m(x)=max{ell(a): owner(a)<=x, f_0(owner(a))=f_0(x)}.

This is attained (each vertex has a ticket) and nondecreasing on comparable vertices in the same coarse fiber. Distinct labels imply the maximizing ticket a is unique. Its owner r has m(r)=m(x), since its own downset contains the ticket a and is included in x's. For any z of the same coarse index and key m, the identical maximizing ticket a lies in its restricted downset, so r<=z. Thus every fine key fiber has least vertex r and a distinguished ticket a at r. Every ticket owned by a vertex in that fine fiber has label <=m, with equality only at a. Order the fine fibers by coarse index then increasing m. This gives an order-preserving surjection g of weighted type alpha refining beta. In each fine fiber list its tickets in fixed order except the distinguished ticket a last; record the mark a and output the labels of these lists concatenated. The final permutation is Cons(alpha,beta), since the subword maxima are exactly the keys and increase within each coarse block.

Inverse: the fine weighted type alpha determines uniquely how to merge consecutive fine fibers to weighted coarse sizes beta. Given marks at the least vertices, assign the labels in each fine subword to its tickets in the same fixed order except the marked ticket last. For a vertex x in fine fiber i, every ticket owned by a predecessor in its coarse fiber has owner in a fine block of index <=i, so its label is at most that block's last label and hence at most the last label of i by Cons. The marked ticket in i belongs to its least vertex, a predecessor of x, so the upper bound is attained there. Thus the reconstructed downset maximum is exactly the last label of i, with unique maximizing ticket equal to the mark. Recomputing the forward map recovers every fine fiber, order, mark and permutation. Conversely merging/decoding a forward output restores f_0 and every ticket label, hence sigma. No cardinality premise is used.

When all d_x=1, tickets are vertices and marks are forced, so the statement is literally Problem 5.7 of the journal, including its type and Cons definitions. This is a true generalization, not merely a weighted example.

## 2. Cancellation-free proof of weighted Theorem 6.3

Let pi(alpha,beta) be the product of successive cumulative fine sizes in each coarse block. As in A71, |Cons(alpha,beta)|=D!/pi(alpha,beta), by independent insertion ranks for the relative permutation in each coarse block. Taking cardinalities of the weighted bijection gives

|O^d_beta(P)| = sum_{g rooted, weighted type alpha refining beta}
                         product_i d_{r_i}/pi(alpha,beta).

The coefficient of M_beta in K_P^d is |O^d_beta(P)|, with K_P^d defined by sum over weak order-preserving maps h of product x_{h(v)}^{d_v}. The monomial definition of normalized type-I quasisymmetric power sums gives Psi_alpha/z_alpha = sum_{beta coarsening alpha} M_beta/pi(alpha,beta). Hence

K_P^d = sum_{g rooted} (product_i d_{r_i}) Psi_{alpha_d(g)}/z_{alpha_d(g)}.

This is precisely the journal Theorem 6.3, equations (22)-(23), with a direct marked-permutation bijection instead of the chain-congruence induction. It also recovers the unweighted expansion and Theorem 4.2 through the source's elementary rooted-fiber/linear-extension conversion.

## 3. Real-positive weight identity

There is a probability analogue without integer ticket multiplicities. Fix a finite poset, a coarse order-preserving surjection f, and arbitrary positive real weights w_x. For every rooted order-preserving refinement g of that fixed f, denote the ordered fine fibers in one coarse block by C_1,...,C_k with least vertices r_i. Put W_i=sum_{x in C_1 union ... union C_i}w_x. Then

```
sum_{g rooted refinements of f} product_{coarse blocks} product_i w_{r_i}/W_i = 1.
```

The refinement is required to subdivide f's fibers consecutively, exactly as above. This is a finite identity for arbitrary positive real weights, not a claim about a QSym basis with nonintegral exponents.

Proof: draw independent exponential clocks E_x of rates w_x. With probability one they are distinct. Within each coarse block use the minimum clock in the restricted principal downset as key, and order fine fibers by DECREASING keys. The same least-root argument applies with minima and reversed order. For a given rooted refinement g, the event of obtaining it is exactly that for every coarse block and i, the clock at r_i is the minimum over C_1 union ... union C_i. In one direction the keys decrease and all clocks in each fine block are at least its key, attained at its least vertex. In the converse direction a same-coarse predecessor of x in C_i lies in a block <=i, and r_i is a predecessor; the stated prefix-minimum condition makes the downset minimum exactly E_{r_i}, reconstructing the fine keys and their order. For the last prefix, the chance that its specified root is the minimum is w_{r_k}/W_k (integrate w_{r_k} exp(-W_k t) dt on t>=0). Conditional on this root winning and its clock time, the residual waiting times at all other vertices are independent exponentials with unchanged rates, by the memoryless property. All earlier-prefix conditions involve only comparisons on earlier vertices and are invariant under the common subtraction of the winning time. Induct backward on i to obtain the product of w_{r_i}/W_i, and multiply independent coarse-block events. Since the key construction always produces exactly one rooted refinement, summing probabilities gives 1.

For integer w_x=d_x, W_i are the cumulative weighted fine sizes. Summing this normalized identity over all coarse surjections of weighted type beta recovers the equation of §2 directly. The ticket construction is the corresponding exact discrete bijection including root multiplicities. This gives a useful probabilistic version of rooted refinement expansion.

## 4. Verification

- [WeightedDownset115.lean](../sims/WeightedDownset115.lean), blob ec2993de4dfad5f835595ab0ac33aad34751cd48: checked Lean 4.36.0-rc2 with --error=hasSorry, seven named declarations PASS. It proves the exact restricted-ticket-maximum equivalence, maximum uniqueness, existence of explicit finite key using a complete list, unique maximum ticket and least owner, uniqueness by antisymmetry, and both forward/backward identities on ticket-label/key structures. unique_max_ticket and least_owner_unique axiom-free; all other reports only propext and Quot.sound. The formal hypotheses are arbitrary finite ticket set, onto owner and reflexive/transitive relation (antisymmetry for least-owner uniqueness). Injective labels are explicitly required for unique maximum ticket. The permutation serialization and real probability proof remain analytic.
- [weighted_downset115.py](../sims/weighted_downset115.py), blob 487c895db15112d14a47e16c4e869769230d8605: all naturally labeled posets on 1..3 vertices, weights 1 or 2, all coarse maps and all permutations of tickets, total 61567 domain elements across 326 poset/weight/beta cases. Independent codomain enumeration uses actual Cons subword tests, weighted types and least-root ticket choices; forward inverse, injectivity and exact image equality all PASS. The finite check is not the proof.
- [A115 review of A71](review-downset-max-agent115.md): unweighted original ACCEPT on exact proof b895965a1f16263f5f089bbfc0183acd0afc389e, source/scoped literature CLEAR. Source Theorems 6.2/6.3 already establish the integer weighted formula; novelty claim confined to the marked bijection and real-weight refinement perspective, pending review. No new original count.
