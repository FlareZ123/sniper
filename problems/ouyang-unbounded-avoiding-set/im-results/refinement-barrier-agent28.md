# Density-improving digit construction and matching-quotient refinement barrier

Agent 28, 2026-12-14. Companion results to Ouyang §5; no independent priority or review gate asserted.

## 1. New family with larger fixed-target density

Let U={1,2,5,9,10,11,13,14,15} in Z/16Z and H={1,2,5}. The complete ordered pairs in U×U at these labels are

- label 1: (2,15), (15,2);
- label 2: (1,1), (5,13), (9,9), (13,5);
- label 5: (10,11), (11,10).

All left endpoints distinct and all right endpoints distinct, so these edges form a matching. Total excess is 2|U|−16=2. Label 1 has exactly this minimum number of representations; importantly its pairs do not involve fixed points.

Suppose T⊂Z/QZ, S⊂Z/QZ give a symmetric matching T×T at all labels S, with δ=2|T|−Q>0. Define T'⊂Z/(16Q)Z via digit x=u+16v, 0≤u<16 and v∈Z/QZ. For u∉U the fiber is empty. For the seven u∈U\{2,15}, take all v. At u=2 take v∈T; at u=15 take v∈T−1. Define

    S'={2,5} ∪ {1+16s : s∈S}.

Distinctness is immediate by projection to the low digit. For target 2 or 5 the outer matching has a unique counterpart digit for each matched point, and none of these pairs uses 2 or 15. Both corresponding fibers are full, and one target lift gives exactly one partner. For all refined targets 1+16s only the outer pairs 2↔15 are possible. Their integer digit sum is 17=1+16, so the inner equation is v+w+1=s modulo Q. One fiber T and the other T−1 reduce it exactly to the original matching equation in T×T. There is no interference between outer labels. Thus the global induced pairs still form a matching. In the symmetric case the relation is an involution on matched points; fix unmatched points to extend it to a full involution.

The new size is 7Q+2|T|=8Q+δ, giving δ'=2δ and |S'|=|S|+2. If s had exactly δ representations, 1+16s has exactly 2δ (both ordered outer directions). The construction can therefore be iterated.

Starting with Q=1, T=S={0}, δ=1, t iterations give

    k=2t+1, Q=16^t, δ=2^t, 2|T|/Q=1+8^(−t).

Starting with Q=3, T={0,1}, S={0,2}, δ=1 (both targets have just one loop), t iterations give

    k=2t+2, Q=3·16^t, δ=2^t, 2|T|/Q=1+1/(3·8^t).

For either parity and t≥1, the positive density excess is a factor (9/8)^t larger than the equal-summand ternary period-3 recursion at the same k. This improves fixed-k density, not the growth rate of k with prime modulus.

### Cyclic-to-prime transfer

Represent S in [0,Q−1], extend T periodically to integers, put m=floor((p−Q)/(2Q)) and I=[−mQ,mQ−1]. The interval contains 2m full periods and reduces injectively modulo p. A=B=(T∩I) mod p has size m(Q+δ). For a,b∈I and s∈S, |a+b−s|≤2mQ+Q−1<p, so equality modulo p is equality in the integers; the original matching modulo Q supplies at most one label/partner residue for every point, and a specified integer sum determines a unique integer partner. Consequently all target representations again form a matching. The total size is

    2|A|=2m(Q+δ) > (p−3Q)(1+δ/Q).

It exceeds p whenever p>3Q(Q+δ)/δ. In particular every fixed k above gives the same limiting excess density for arbitrarily large prime p. This uses a larger period than the ternary construction and does not improve the previously obtained logarithmic lower bound in p.

## 2. A general obstruction to multiplying targets by matching-quotient lifts

Let π:G→H be a surjective homomorphism of finite abelian groups, |H|=q, |ker π|=Q. Let A,B⊂G and F⊂G be such that all pairs in A×B with sum in F form a matching and |A|+|B|>qQ. Put A0=π(A), B0=π(B), F0=π(F). Assume the **quotient matching hypothesis**: all pairs of A0×B0 with sums in F0 form a matching. This is the structural hypothesis, not a general assertion about arbitrary quotients.

Write δ0=|A0|+|B0|−q>0, and let r_h count quotient pairs at target h∈F0. By pigeonhole r_h≥δ0. For each quotient residue u let A_u be its fiber in A, analogously B_v. The total loss relative to full fibers is

    L=Q(|A0|+|B0|)−|A|−|B| < δ0 Q.                 (2)

For h let k_h=|F∩π^(−1)(h)|. For any quotient pair (u,v) at h, choose representatives in u,v and identify their fibers with subsets X,Y⊂ker π. The k_h lifted targets translate to distinct kernel targets. For every such target the number of representations is at least |X|+|Y|−Q. Since all representations together are a matching, if M=|X|+|Y|>Q,

    k_h(M−Q) ≤ M/2,
    M ≤ (1+1/(2k_h−1)) Q.

The same upper bound is trivial for M≤Q. Thus for every k_h≥2, the loss from the two full fibers is at least 2Q/3. For k_h≥3 the [sharp three-target theorem](sharp-three-density-agent28.md) also gives M≤9Q/8. Put c_k=min(1+1/(2k−1),9/8) for k≥3, c_2=4/3.

All quotient matching edges are disjoint on each side, so losses over distinct edges can be summed without double-counting. From (2),

    Σ_(h:k_h≥2) r_h (2−c_(k_h)) < δ0.               (3)

If two distinct h have k_h≥2, the left side is at least 4δ0/3, a contradiction.

**Theorem:** any dense lift satisfying the quotient matching hypothesis can refine at most one old target into multiple new targets. This covers arbitrary fiber masks and arbitrary finite abelian extensions, not just digit recursion.

If h is the one refined target, then

    (|A|+|B|−qQ)/Q ≤ δ0−r_h(2−c_(k_h)) ≤ δ0(c_(k_h)−1).

In particular r_h<δ0/(2−c_(k_h)); if δ0=1, necessarily r_h=1. At least one fiber pair at h has combined size >Q, since otherwise its r_h pairs would already cost r_hQ≥δ0Q in (2). Therefore the kernel itself admits a dense matching witness with k_h targets. Its targets have distinct ordered nonzero differences: a repeated difference yields a four-cycle in the bipartite sum graph, and averaging opposite translations of that rectangle gives |X|+|Y|≤Q because at most two of its four vertices can be selected. Hence k_h(k_h−1)≤Q−1.

For a chain of lifts with matching quotients at every stage, at most one label is refined each time. If the kernel orders lie in a fixed bounded library, every step increases the target count by a bounded additive amount (at most k_h−1), while each genuine refinement multiplies order by at least 3. Thus target count is O(log |G|) in this whole class. A superlog construction via bounded-size factors must at some stage violate the quotient matching hypothesis, or use a genuinely different mechanism. The theorem is not a logarithmic upper bound for arbitrary dense matching avoiding sets.

## 3. Reproducibility

The explicit finite-mask construction and lift checks are in [check_refinement28.py](../sims/check_refinement28.py). The counting obstruction is purely analytic. The sharp constant used for k≥3 has the independent finite local certificate linked above.
