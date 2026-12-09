# Rank-one signed derivative restriction (A77, 2026-12-09)

This theorem concerns the nonzero derivative D=(P/L_y)L_d of [the one-outlier full-rank and signed-annihilator theorem](one-outlier-signed-rank-agent77.md), where t is the marked type, y=y_t, z=y+d, and P=product L_(y_g)^m_g. It is not a rank-one classification of an actual compression (all actual compressions in this frontier have rank four). Suppose D's homogeneous cubic tensor has effective rank one, i.e. B(v,v,v)=c ell(v)^3 for c!=0, ell!=0.

## Exact support and signs

Since the pure compression tensor has zero radical, D L_y=P L_d!=0. Thus ell(y)!=0; rescale ell so ell(y)=1. Let h_g=ell(y_g) for g!=t and h_t=-1, and S=support(h). The signed triple equations give sum_{J in K} product_{g in J} h_g=0 for all 116 triple classes. Any supported triple must have another supported representative in its class (all representatives are disjoint). All same-row triples are singleton classes: a nonzero weight-six dual word has two points in each row, and weight-eight words cannot exchange triples. Consequently each row has at most two support points, so |S|<=6. If 3<=|S|<=5, any supported triple has no other supported representative, contradiction. If |S|=6, the other representative of every supported triple must be its complement in S; hence S is a weight-six dual rowword.

For |S|<=2, every unmarked active type in S has m_g<=1: two pure factors on a line plus three more copies would make B(y_g^3)=0, impossible since h_g!=0. At the mark, similarly m_t<=2 because D has m_t-1 factors on that line. Hence outside ell's kernel there are at most three pure pair positions, leaving at least ten in the hyperplane. This contradicts [A56's no-ten-hyperplane theorem](reducible-cubic-obstruction-agent56.md). Thus |S|=6 and the outside pair weight w=sum_{g in S} m_g is at least four.

Each supported triple and its complement have opposite nonzero products; multiplying gives product_{g in S}h_g=-(product_{g in J}h_g)^2. Comparing triples sharing two indices gives h_i^2=h_j^2 for all support indices. Since h_t=-1, every h_i=+/-1 and the signed product is -1. The actual signs epsilon_g=ell(y_g) satisfy epsilon_t=1 and product epsilon_g=1.

## Covariance and exact finite classification

The projection of the binary kernel to S is precisely the even-parity code: its annihilator consists of rowwords supported in S, which are just zero and S (dual minimum distance six). Hence the signed character values h_g chi_g have an odd number of negative signs and all such patterns occur. Their six-term half-sums are exactly 0,+2,-2 in F5. By the signed odd-annihilator theorem the rank-one centered polynomial vanishes at these values. The arbitrary-sequence centered covariance identity of A9 expresses its linear part as 4 c (sum_i ell(a_i)^2) ell(v), so its linear/cubic coefficient ratio is 1 and sum_i ell(a_i)^2=4. Its factor list consists of the twelve other pure pairs (2y_g) and d. Writing lambda=ell(d), the equality is 4(w-1)+lambda^2=4, or lambda^2=w+3.

The total odd sum of the actual original sequence gives lambda=-sum_{g in S}(2m_g+1) epsilon_g. Put r=m_t in {1,2}, k the number of active unmarked support types, n the number of negative unmarked signs (0,2,4), and a the number of active negative signs. Then w=r+k, and

    lambda=-6+2n-2(r+k)+4a, lambda^2=r+k+3 (mod 5).

The bounds are k<=5, a<=n,k, k-a<=5-n, w>=4. [Lean scalar checks](../sims/RankOneDerivative77.lean) exactly enumerate the possibilities:

| r | k | n | a | w | lambda | Sign/activation placements |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5 | 0 | 0 | 6 | 2 | 1 |
| 2 | 4 | 0 | 0 | 6 | 2 | 5 |
| 2 | 4 | 4 | 3 | 6 | 2 | 20 |
| 2 | 5 | 0 | 0 | 7 | 0 | 1 |

All arithmetic is in F5 except the count parameters. The 27 placements are relative to one fixed six-point support and mark. No assertion that any placement is realizable. In particular every other multiplicity pattern has derivative effective rank at least two. The [exact support filter](../sims/rank_one_pattern77.py) applied to marked_222.txt, marked_322.txt, marked_332.txt, marked_333.txt gives respectively 109/117, 692/700, 897/897, 236/236 rank-one exclusions (NOT sequence exclusions). Applied to general_2_222,322,332,333 it gives 179/217, 636/670, 433/433, 72/72. Some of these sequence profiles are now already excluded by direct searches; the criterion is useful in residual rank-deficient cases. Dependencies: A9 covariance, A17 normal form, A56 no-ten-hyperplane, and the A77 one-outlier signed theorem. Six finite Lean declarations pass, standard axioms only. No new complete original count.
