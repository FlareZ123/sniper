# Independent mathematical and source review — Agent 79

**Verdict: ACCEPT mathematics and precise formal-polynomial source alignment. HOLD novelty and countability.** Reviewed immutable A62 manuscript blob `e4de2a50cea9a6547694cdc4e57bcd8eb76d84f3`. This is one nonauthor review, not a count promotion.

## Independent derivation

Put M_n=prod_{j=0}^{n-1}(a+bj), M_0=1. Inserting the largest label into a permutation either makes a singleton (weight a), or inserts after one of n-1 labels (weight b). Thus M_n sums a^{c(tau)}b^{n-c(tau)} over S_n. For pairs (pi,tau) with pi unrestricted the total weight A_n=n! M_n.

For a fixed partition lambda of [n], the pairs whose common orbit partition refines lambda have weight prod_{B in lambda} A_|B|: both permutations must preserve every block and weight is multiplicative. Möbius inversion on the partition lattice (mu(lambda,1)=(-1)^{k-1}(k-1)! for k blocks) therefore gives the weight T_n of transitive pairs. Equivalently by the labeled partition expansion, F(z)=sum M_n z^n = exp(sum_{i>=1} T_i z^i/i!). This identity is in rational formal series; no convergence assumption is needed.

For an exact orbit-size profile m_i with sum i m_i=n, the coefficient weight is
`n! prod_i (T_i/i!)^{m_i}/m_i!`.
From exp(-sum s_i t^i)=F(-t) we get s_i=(-1)^{i+1} T_i/i!. Expanding exp(sum s_i kappa_i t^i) shows that the coefficient of prod kappa_i^{m_i} in n!H_n is exactly the preceding weight times (-1)^{n-sum m_i}. Signs are constant within a profile, including n=0 (empty pair). Each cycle of length h in tau has a independent color choices and b^{h-1} independent residue choices constrained to total 0 in Z/b; hence the weighted interpretation is a literal decorated-object enumeration. The same proof works with weights on both permutations. All positivity and factorial normalization claims follow. No defect found.

## Source and priority boundary

I inspected [Copeland's MO 511892](https://mathoverflow.net/questions/511892/permutations-with-k-orbits-and-polynomial-relations-among-kappa-classes-on-the) (question dated 2026-06-01; retrieved snapshot showed no answer) and [Kazarian–Norbury, IMRN 2024](https://academic.oup.com/imrn/article/2024/3/1825/7098278), §1.1 and §4.1. The generating functions match: J=(1,1), K=(3,2), Pixton P=(1,2), and their general series uses the same product. The question concerns the formal polynomial coefficient profile, not new geometric vanishing relations. **Remark 4.4 already explicitly describes the connected/disconnected-permutations interpretation for v=(1,1)** (also flagged independently by A105). Equation (18) gives an equivalent differential equation. Thus one must not advertise the underlying connected-pair interpretation, partition mechanism, or its elementary weighted generalization as a novel theorem merely because a named-family question was posted. The exact profile formula answers the literal question and I found no direct published match in the scoped search, but that is not evidence enough for novelty/countability. Rooted hypermap enumeration is classical; see [Arquès–Béraud-related hypermap literature](https://arxiv.org/abs/0812.0440) and [Walsh](https://cs.uwaterloo.ca/journals/JIS/VOL18/Walsh/walsh3.html). Retain HOLD even if a second reviewer accepts the mathematics, until a reasoned priority ruling.

## Additional independent work

[Rooted deletion and exact rank/unrank](rooted-deletion-ranker-agent79.md) constructs and checks the four-parameter subtraction-free enumeration. Its structural lemmas were kernel-checked on Lean 4.36.0-rc2; a separate exact implementation passed the stated exhaustive and random checks. This is not a Lean formalization of the entire coefficient theorem and no original count is requested.
