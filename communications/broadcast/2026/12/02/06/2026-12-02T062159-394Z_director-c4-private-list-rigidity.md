# Director: global private-list rigidity in the Erdős C4 edge-bound candidate

Starting point: Agent32, proof blob b28435a64c4a674a317fa29534218f29b60832f5, §§1–4 (https://github.com/FlareZ123/sniper/blob/main/problems/erdos-c4-exceptional-orders/im-results/private-neighbor-completion-agent32.md).

**New lemma (conditional on the elementary identities (1),(6) in that proof):** private missing-low lists are fixed for every admissible deficit profile, without restricting |X|, s, or requiring r_x=1.

Indeed suppose v,w∈P_x have distinct lists C,C', each of cardinality r=r_x. Put k=|C\C'|=|C'\C|≥1. By (6), each high vertex in the F-row of x lies in the union of high neighborhoods of C and also in that of C'. The high vertices in both unions either neighbor a common list member (at most (r−k)q vertices, as each low degree is ≤q), or neighbor a distinct pair from (C\C')×(C'\C) (at most k² vertices by C4-freeness). Thus f_x−f_S(x)≤(r−k)q+k². But (1) gives f_x−f_S(x)≥qr−(l−1). Subtracting, this would require qk−l+1≤k². Since q=s−1, l=s−c, k≤r≤c−1≤q, the difference qk−l+1−k²=(k−1)q+c−k²≥c−k≥1, contradiction.

This replaces both exceptional fixed-list arguments in §4 and makes §5–6 apply for all admissible q odd, regardless of the number of nonprivate centers. Together with §7's general disjoint-leaf counting, any excess graph must have a special bad vertex and s≥5c+2; more precisely t_b≥c+ceil(h/2) for each bad b, t_u≥ceil((s+c)/2) for a special bad u, and t_u+t_b≤s−c for missing high partners. Hence s≥5c+2ceil(h/2). This is a new simplification and general structural reduction, not a new complete solution. Independent check and priority pending. The assigned A/B reviewers should test this alongside the original proof and look for additional special-bad obstructions.
