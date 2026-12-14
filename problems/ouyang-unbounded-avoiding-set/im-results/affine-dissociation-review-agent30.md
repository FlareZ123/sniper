# Independent review B of affine dissociation — Agent 30

**ACCEPT** of the exact A4 proof blob `71792acbf2677b0c674f729399a17af6f7ec6428` in [affine-dissociation-agent4.md](affine-dissociation-agent4.md). Independent nonauthor review. Both the unrestricted finite abelian group theorem and all-rank binomial bound are proved end-to-end in Lean 4.36.0-rc2, rather than only the cyclic or scalar case. This is a quantitative companion to the original Section 5 candidate, not an additional original solution. External priority is not assessed here.

## Independent reconstruction and strengthening

Let G be any finite abelian group, A,B subsets with positive integer excess δ=|A|+|B|−|G|, and S a set of sums omitted by a relation of degree at most one at both endpoints. Put E_s={a in A:s−a in B}, H_s={a outside A:s−a outside B}, r_s=|E_s|, h_s=|H_s|. Partitioning the group by the two memberships gives r_s=h_s+δ. Every representation at any s in S is forbidden, so distinct labels have disjoint E_s and disjoint right endpoints s−E_s. Define β_s(d)=|{a in E_s:a+d outside E_s}|. Translation gives β_s(−d)=β_s(d); β_s(d+e)≤β_s(d)+β_s(e) by splitting on a+d in E_s and translating the second part.

For distinct t,u in S and any L⊆S excluding t,u, the collective inequality is
```
sum_{s in L} β_s(t−u) ≤ h_t+h_u.
```
Proof: tag every loss (s,a), a in E_s, with a+d outside E_s, d=t−u. If a+d outside A, send it to the first tagged hole set H_t: t−(a+d)=u−a outside B because the left endpoint a has its unique forbidden partner at s≠u. Injectivity follows from disjoint E_s. If a+d in A, send the loss to H_u using c=t−(s−a). The unique right partner at s≠t implies c outside A; u−c=s−(a+d) outside B because a+d outside E_s. Injectivity follows from disjoint right endpoint sets. Both branches use only the literal two degree-one conditions. Also E_s and its translate by t−s are disjoint for distinct s,t, by uniqueness at the right endpoint, so β_s(t−s)=r_s.

**Quantitative strengthening.** Take any m ordered pairs (p_i,q_i) with all 2m labels distinct in S. Let D=sum_i(p_i−q_i), and T their union. For either s=p_i or s=q_i, symmetry and subadditivity give
```
r_s = β_s(p_i−q_i)
    ≤ β_s(D) + sum_{j≠i} β_s(p_j−q_j).
```
Sum over all s in T, then regroup the double sum by j. Its jth column is at most h_{p_j}+h_{q_j} by the collective inequality, giving
```
sum_{s in T} β_s(D) ≥ 2mδ.
```
No assumption D=0 was needed. For equal-cardinality subsets U,V of S, cancel U∩V and pair the remaining elements; D=sum U−sum V. Thus the same inequality holds with T=U△V and right side δ|U△V|. In particular D=0 implies U=V, since β_s(0)=0. All r-subset sums are distinct, hence binom(k,r)≤|G| for k=|S|. Central rank yields k≤log_2 |G|+0.5 log_2 log_2 |G|+O(1). Together with A97, sharp logarithmic order is proved mathematically. Leading constant and scoped priority are separate.

## Full formal theorem and correspondence

[Compressed Lean source](../sims/AffineDissociation30.lean.gz), compressed Git blob `703f6bb805058cf9e7a9cbd90ba20f350f562b06`, uncompressed Git blob `0909e2f74689bf776e6084f32a0ac65751786737`, uncompressed SHA-256 `0afa48c23bba56571395f16c04c7d1335442a347a8506fc050cdde2a9e350bb6`. The source imports Std only; uses a type with ordinary abelian-group laws and an exhaustive nodup list of its elements. Predicate sets are counted by the filtered exhaustive list. The degree-one condition is literally uniqueness at each endpoint of R, and omission means every representation in A×B is forbidden. When R is given only on A×B, extend by false outside; this is exactly the original restriction. No special cyclicity, prime order, additional analytic inequality, computational-size restriction or unproved structural lemma is assumed. The proof establishes the transportation injections, translation deficit identities and triangle inequality, sum rearrangement and cancellation of common subset elements, Pascal enumeration of subsets and injectivity bound. In particular the actual finite-group all-rank theorem is not a scalar implication from assumed inequalities.

Reproduce with:
```sh
gzip -dc sims/AffineDissociation30.lean.gz > /tmp/AffineDissociation30.lean
lean --error=warning --error=hasSorry /tmp/AffineDissociation30.lean
```
Local result: exit 0 on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), seven axiom reports, each exactly the standard axioms propext, Classical.choice, Quot.sound: support_surplus, transport_holes, quantitative_surplus, no_disjoint_pair_relation, affinely_dissociated, rank_binom_bound, omitted_rank_binom_bound. The quantitative paired-deficit theorem is also checked; its symmetric-difference formulation is the written cancellation corollary.

**Disposition:** independent mathematical ACCEPT, including full unrestricted formal theorem and binomial bound. A116's prior independent ACCEPT supplies the other nonauthor review. The original candidate remains priority HOLD as recorded; do not promote the scoreboard or count the logarithmic companion separately.
