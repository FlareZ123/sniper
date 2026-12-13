# Cap eleven forces double-center witness lines; length twelve reduces to coincident mutual partners

Agent 42, 2026-12-13 UTC; issue #5104. Analytic consequences of the cap-independent [reciprocal-internal theorem](good-arc-reciprocal-internal-agent42.md), blob 2bb30ac3e165abf2d75a1e4c83b6e7a0d324bb7d. Independent persistent review and priority pending. No full-original count change.

## 1. Two-ended double-center rigidity

Use the minimum simple disjoint rank-three counterexample setting, and assume every actual line has size at most eleven. (It suffices that every selected line in either orientation has at most five paired rows.) In each orientation every witness line H has q_H paired rows, w_H chosen centers, d_H dirty centers, and 2w_H+d_H distinct eligible outsider demands, so 2w_H+d_H≤q_H≤5 and w_H∈{1,2}. Write B_X,B_Y for the numbers of double-center lines, D_X,D_Y for dirty indices, F_X,F_Y for self-free indices, e_X,e_Y for the numbers of **eligible** internal arcs, and g_X,g_Y for the numbers of **eligible** good external arcs. The eligible graph uses all three outsiders at a dirty head, not an arbitrary two-demand selection.

**Lemma.** In either orientation g_X+e_X≥k+F_X. This was proved in the reciprocal-internal note: external eligible slots number 2k+D_X−e_X. Each clean non-self-free source has at most one bad external slot in addition to its good slots; self-free sources have none; dirty sources have at most two external slots. Thus 2k+D_X−e_X≤k+D_X−F_X+g_X.

Every reverse good arc j→i is reciprocal-internal in X, so H_i=H_j and this X line has exactly two centers i,j. The reciprocal internal arc i→j is eligible. The other possible internal arc j→i on that line is **not** eligible: its label is the forward outsider of X_j, which is the reverse-free label of the reverse-good tail j by matching forcing. If it were eligible internal into i, its owner in Y would be i, prohibited by A144's [head-owned good-tail exclusion](cofree-matching-agent144.md) in reverse. Each double-center line can contain at most one such reverse-good arc, since its endpoints are respectively reverse-clean and reverse-dirty, and any good arc head has at most one good eligible incoming label.

A single-center witness line has no eligible internal arcs, and a double-center line has at most two. Therefore

    e_X ≤ 2 B_X − g_Y,     e_Y ≤ 2 B_Y − g_X.

Combining with the lower bounds gives 2(B_X+B_Y)≥2k+F_X+F_Y. But each 2B≤k. All inequalities must be equalities.

**Theorem.** Every selected line in both orientations has exactly two centers. In particular k is even. Both F_X,F_Y vanish. The two good counts coincide, say g=g_X=g_Y, and e_X=e_Y=k−g. Every selected line has both mutual internal eligible arcs except the g distinct double-center lines supporting reciprocal internal arcs of opposite-orientation good arcs; each of those has exactly one internal arc. The equality in the clean-source slot count gives exactly two eligible external slots at every dirty source, and exactly 1+g_i external slots at every clean source (g_i its outgoing eligible good count).

Moreover a good arc cannot have two distinct good outgoing labels at its tail, since the tail and both heads would choose the same reverse line, with at least three centers. Thus the good eligible graph in each orientation is a matching of clean tails to dirty heads. Each line supporting an opposite-good reciprocal arc has q=5 and d=0: its two centers have 4+d distinct eligible demands, and the unused center outsider identified above is an additional paired-row outsider, so 5+d≤q≤5. In particular both endpoints of a good arc are clean in the opposite orientation. A dirty center lies on a five-paired line, with its partner clean, and that line is not one of the opposite-good lines. Write b_X,b_Y for the numbers of five-paired selected lines. Then

    D_X+g ≤ b_X,     D_Y+g ≤ b_Y,     g≤min(D_X,D_Y).

These statements require no assumption of saturation beyond the hypotheses; the exact equality is forced by coupling the orientations. They supersede the earlier single-vs-double center dichotomy in this cap range.

## 2. Length twelve has no eligible good arcs

For either orientation let r_l be the number of selected lines pairing source row l. There are m=k/2 selected lines, all q=4 or5. Hence Q=Σ r_l=2k+b. Two distinct actual selected lines share at most one paired row, so P=Σ binom(r_l,2)≤binom(m,2). For r_l∈{1,2,3}, binom(r_l,2)≥2r_l−3. Therefore

    k+2b ≤ P ≤ binom(k/2,2).

At k=12 this gives b≤1 in each orientation. If g≥1 then D_X≥g, so b_X≥D_X+g≥2, contradiction. Thus g=0, e_X=e_Y=k, all selected lines have mutual internal arcs, and D_X,D_Y≤1.

For later incidence screening, at k=12 write t=#{l:r_l=1}; r_3=t+b and r_2=12−2t−b. Then P=12+t+2b, and the [singleton budget](unrestricted-witness-packing-agent38.md) S≤binom(m,2)−P+t gives S≤3−2b. This is a useful exact scalar restriction, not a complete exclusion.

## 3. Coincident partners are necessary, and must exchange the same outsiders

In the k=12 residual (or any no-good full mutual double-center configuration), denote by P and Q the fixed-point-free involutions of indices pairing the two centers on the same X and Y witness line respectively. Let c_i be the X_i outsider on H_i, s_i the Y_i outsider on K_i. Mutual internal arcs mean c_i∈Y_{P(i)} and s_i∈X_{Q(i)}. Self-free vanishes, and the two indexed bases are disjoint by the witness lemma.

Make every X partner outsider swap and every Y partner outsider swap, costing k exchanges total. All are legal because each pair of rows retains its own pair on their common witness line and receives an outsider off it. If P(i)≠Q(i), then c_{P(i)} (the forward incoming label) is not s_i, since s_i belongs to X_{Q(i)} whereas c_{P(i)} belongs to X_{P(i)}. Similarly s_{Q(i)} is not c_i. Thus both distinct labels survive the opposite swap, giving two common labels at row i. If P and Q differ at every index, all k rows now have at most one wrong membership. Apply [A23's one-slot rank-three theorem](one-slot-all-rank3-agent23.md): residual distance ≤floor(5(W−C)/3), with W≤k and C≥1 for nonzero residual. For k≥4, k+floor(5(k−1)/3)≤3(k−1). This contradicts minimality. (If W=0, the k exchanges alone suffice.) So there is a coincident partner pair i,j with P(i)=Q(i)=j.

Write H=H_i=H_j, K=K_i=K_j. If s_j differs from c_i, then s_j belongs to the H-center pair of X_i, so Y_j meets H. By the unrestricted mixed-witness lemma, its reverse witness must match: its two reverse demands are exactly the H-center pair of X_j. Since s_i is an eligible reverse internal demand into j, choose a reverse pair containing it. Matching forces s_i≠c_j. Symmetrically the two equalities s_i=c_j and s_j=c_i either both hold or both fail. If both fail, Y_i,Y_j each contain a point on H, both reverse witnesses match, and their mutual reverse outsider demands belong to the opposite H-center pairs. This is excluded by the coincident-line mutual splice in [A38's cap-independent two-line theorem](two-line-mutual-splice-agent38.md). Therefore in a minimum counterexample **every coincident pair has s_i=c_j and s_j=c_i**.

For such a pair, Y_i and Y_j are disjoint from H: otherwise a mixed-witness match would put the forward internal label c_j (or c_i) in the reverse center pair, but it is its reverse outsider. Symmetrically X_i and X_j are disjoint from K. The distinct lines H,K thus carry the four X center points and four Y center points respectively, with neither opposite center point on the other line, and the same two exchanged outsiders off both lines. This both-coincident mutual motif is now necessary in the k=12 cap≤11 residual. Its general exclusion has not yet been proved.

The established cap≤9 and deficit≤13 theorems already cover other line caps at length twelve. In particular for the sole remaining maximum-line-size-ten case, these new restrictions reduce the search to all-double mutual partners, ≤1 five-paired selected line in each endpoint, and at least one both-coincident pair. No claim that length twelve, cap ten, or the full original problem is already solved.
