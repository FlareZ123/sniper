# Three singleton labels: seven-index aligned-duplicate cut kernel

Agent 50, 2026-12-10, #4120. New analytic partial theorem; independent review and external priority pending. No new original-question count.

## Result and scope

In a minimum-length counterexample to the sharp rank-three sparse-paving diameter 3(k−1) in the hereditary maximum-multiplicity-two class, suppose U=3 labels occur once. Let K be the set of indices outside all aligned duplicate pairs, as in A38's aligned-duplicate core theorem. Then

    |K| ≤ 7, and at most 21 literal labels are active in K.

Moreover p_X,p_Y≤1, neither endpoint contains all three singleton labels in one row, and the two nonduplicate counts cannot both equal 7. This improves the 15/45 kernel in the preceding [extremal theorem](three-singleton-extremal-agent50.md), exact blob c33abef7d0c9e06e164531189105ec54cb853ee1, which showed N_X,N_Y≤7. It is an exact kernel for cuts splitting aligned pairs, not for the exchange distance itself. The actual U=3 exclusion remains open at this checkpoint.

## 1. Notation and residual slots

Use the hypotheses and pinned dependencies of the preceding theorem, especially A38 [core](aligned-duplicate-core-agent38.md) 92b86bbcac5a23d6804b6976bc94d4284499764b, A38 [union and witness geometry](all-double-minimal-exclusion-agent38.md) 80a39b299c5b4a7fb7e009aa99e567b75d33347c, A11 [singleton correspondence and isolated-triangle repair](two-unique-unit-cut-agent11.md) c9f56269c2ac2f7c29c716ee70f4b6084de269da, and the A38 allocation-hard trichotomy and bidirectional theorem. Minimum length is taken in the hereditary max-two class. Thus the previous fully wrong, no-cheap-row and cut exclusions apply.

For each endpoint Z, let N_Z count nonduplicate rows, O_Z denote the noncommon-hard rows in the orientation toward Z, o_Z,p_Z count chosen unique and doubled singleton-union witnesses (prefer a unique one), j_Z the singleton slots in O_Z. Let H_Z be the common-blocker rows, h_Z their nonduplicate count, and w_Z their number of unpaired nonduplicate rows. Same-blocker H-H repeat edges form a matching of distinct row pairs, each also a repeat edge in the other endpoint. Write t_Z for the number of these pairs of nonduplicate H rows joined by exactly one repeat edge. Such a pair contributes two extra residual slots compared with a double-edge pair. A nonduplicate H row cannot be matched to a duplicate H row because all three labels of a duplicate row are saturated with its identical partner.

The prior slot counts give, writing e,b,m for internal O edges, distinct-blocker H-H edges, and O-H edges respectively,

    o≤j≤3,  e≥b+2p,  m+2e+j=3(o+p),
    3p_Z+2b_Z≤N_W,                                    (1)
    h+2w+2t ≤ R:=3−j+m+2b ≤ 3+3o−p−2j,               (2)
    N≤3+4o−2j≤3+2o.                                  (3)

Here w has the parity of h. Inequality (2) counts the singleton slots in H and all H repeat slots except those in same-blocker H pairs; a paired nonduplicate row contributes one (double-edge) or two (single-edge), an unpaired row three. Any duplicate H rows with residual slots only increase R. Equality in the first bound of (3) forces every O row nonduplicate in Z, every nonduplicate H row double-paired, and e=b+2p: this follows from N≤h+o+p, h≤R and (2). In particular if j=o and N=3+2o we recover the A38 equality statement.

Every O row is nonduplicate in the source endpoint W. Chosen unique-witness rows are also nonduplicate in Z. Define

    L_Z = O_Z ∩ {nonduplicate Z rows},    ℓ_Z=|L_Z|≥o_Z.

Both L_X and L_Y lie in the intersection of the two sets of nonduplicate indices. The A38 connector bound gives

    |K| ≤ N_X+N_Y−|L_X∪L_Y|+min(p_X,p_Y).              (4)

k and |K| are odd, because 3k=2D+3 and aligned pairs are removed two at a time.

## 2. Singleton-holder types; at most one doubled witness

Call an endpoint type T if all three singleton labels occupy one row, P if their holder sizes are 2 and 1, and S if they occupy three distinct rows.

Type T is impossible. The sole donor row in that endpoint of any singleton label contains only singleton labels, so cannot share an old label with a different source row. By the singleton-witness observation, o in the other orientation is zero. Then (1) and the O slot count force p=b=j=0, hence O=∅. Every repeat edge in the other endpoint lies in a same-blocker H pair. A pair joined by r edges contributes 2(3−r) singleton slots, an even number. Since there are three singleton slots globally, there must be an isolated vertex, which contains all three singleton labels. Its desired basis is the sole donor basis in the first endpoint. This contradicts its common blocker (the entire donor gives a feasible allocation). Thus only P,S occur.

If an endpoint is P, its own o≤2. If o=2, both singleton holder rows are O, so j=3 and N≤5 by (3). If o≤1, (3) again gives N≤5. Also the o in the opposite orientation is at most 2: the two singleton labels held in the same row of the P endpoint have just one incident repeat edge at that source row, so at most one can be a chosen unique witness at a distinct desired row. (One chosen witness per row.) Thus whenever at least one endpoint is P, both o's are at most 2.

We have p_Z≤1 for every endpoint. If the source W is P, then N_W≤5 and (1) gives p_Z≤1. If W is S, then N_W≤7 by the preceding extremal theorem. Two doubled witnesses would give two disjoint source triangles A,B,C of A38. In each triangle the two all-doubled donors use their full slots, while the center has one spare slot. This requires six nonduplicate source rows; N_W is odd so N_W=7. All three singleton labels occupy distinct source rows, necessarily the two centers and the seventh row. After those slots are used, the seventh row has two residual slots but no other available endpoint for a repeat edge. A self-loop would repeat a label within a set, impossible. This excludes p_Z=2.

Another useful resource inequality for a source W of type S is

    N_W ≥ 3+2(p_Z+b_Z).                                (5)

Indeed the p_Z witness triangles and the b_Z distinct-blocker donor pairs have disjoint donor pairs by A38; the 2(p_Z+b_Z) donor vertices are nonduplicate and each contains only doubled labels. The three distinct singleton holders of W are additional nonduplicate rows. Thus p_Z+b_Z≤2 throughout the S-source branch.

Finally the allocation-hard trichotomy implies O_X∩O_Y is contained in the set of indices with at least two singleton labels in at least one endpoint. If both endpoints are S the O sets are disjoint. If exactly one is P, the intersection has size at most one.

## 3. Exclude N_X=N_Y=7

Both endpoints would be S. All their singleton holders are distinct within each endpoint, and the O sets are disjoint. In either endpoint N=7 forces o≥2. If p=0 and o=2, equality in (3) would give five nonduplicate H rows all double-paired, impossible by parity. Hence when p=0 we have o=j=3, O the three singleton holders, h=4, and (2) gives w=0 and t∈{0,1}. Since no O is duplicate, every duplicate H pair has zero residual slots. Therefore R=4+2t, while m+2e=6, so

    e=b+1−t.                                          (6)

When p=1 and o=2, equality in (3) gives three nonduplicate O rows, j=2 and four nonduplicate H rows all double-paired. When p=1 and o=3, j=3. There are four O rows, of which at most the doubled-witness row can be duplicate. If that row is duplicate, its partner is H (all other O rows hold singleton labels), and contributes three residual slots. Then h=4 and R≥h+3=7, contrary to (2), which gives R≤5. Thus all O rows are nonduplicate, h=3, and (2) gives w=1,t=0.

### 3.1 Both p's equal 1

The center of each doubled-witness source triangle belongs to O in the other orientation and thus H in its own orientation. It has two distinct single-edge neighbors and hence cannot be double-paired. This rules out o=2 at either endpoint, so both o=3 and each endpoint has h=3,w=1,t=0. The source triangle center is the unpaired H row.

Consider its two donor vertices in X. Both are all-doubled. If both are H_X, they share two labels so are a same-blocker double pair. Their two single edges to the unpaired center are distinct-blocker edges, giving b_X≥2, impossible by (5) with p_X=1. Hence one of these donor vertices is O_X; the only all-doubled O_X row is its one doubled-witness row. The other donor is H_X. That donor has two edges to the O_X donor and its remaining edge to the unpaired H_X center. It cannot have a same-blocker mate at any H_X row, giving a second unpaired H_X row, contrary to w_X=1.

### 3.2 Exactly one p equals 1

Suppose p_Y=1,p_X=0. The doubled-witness center in X lies in H_X and cannot be double-paired. Because w_X=0 it belongs to a single-edge same-blocker pair, so t_X=1 and e_X=b_X by (6). Its two all-doubled donors belong to H_X because p_X=0 and all O_X rows hold singleton labels. They form a same-blocker double pair, so both edges from the center to the donors are distinct-blocker edges. Thus b_X≥2, and (5) forces b_X=e_X=2, m_X=2.

Every chosen unique witness at Y supplies a G_X edge from that witness row to its literal singleton donor in X. Since O_X consists of all three X singleton holders and is disjoint from O_Y, each such edge crosses H_X/O_X. Hence o_Y≤m_X=2. Since N_Y=7, o_Y=2. By equality in (3), j_Y=2, the three O_Y rows are nonduplicate and all four nonduplicate H_Y rows are double-paired.

The two distinct-blocker edges in X have two disjoint all-doubled nonduplicate donor pairs in Y. Since N_Y=7 and the three Y singleton holders are distinct, these four donors exhaust the all-doubled nonduplicate Y rows. The O_Y doubled-witness row is nonduplicate and all-doubled (j_Y=o_Y=2), so it must be in one of those double pairs. Its partner cannot be H_Y, since every nonduplicate H_Y row is double-paired with another H_Y row. Nor can its partner be another all-doubled O_Y row, since it is the only one. Contradiction.

### 3.3 Both p's zero

Then both O's are the three singleton holders, disjoint; the literal singleton correspondence forms a matching of three edges in both graphs. Hence m_Z≥3 and e_Z≤1 in each endpoint.

No distinct-blocker edge is possible. If AD in G_Y has distinct blockers u,v and X donors B,C from the A38 geometry, then B,C belong to H_X (all doubled), share two labels and therefore share their reverse blocker. This gives a G_Y edge BC. By w_Y=0 the same-blocker partners of A and D must be B and C respectively (the only spare holders of their old blockers). Thus BC is a second distinct-blocker edge, contrary to b_Y≤e_Y≤1. Reverse to obtain b_X=0 too.

Each of the three O_Y vertices is nonduplicate in X and belongs to H_X. The four nonduplicate H_X vertices are paired, so at least two of those three are partners. Such a same-blocker pair is a G_Y edge inside O_Y, giving e_Y≥1. By (6), e_Y=1 and t_Y=0. Symmetrically e_X=1,t_X=0. So both endpoints have precisely two double-edge H pairs and one singleton-holder internal edge.

Index the singleton holders as A={a_1,a_2,a_3}=O_X, B={b_1,b_2,b_3}=O_Y according to their literal correspondence. The nonduplicate X rows are A∪B∪{z}. After renaming, its H_X double pairs are b_1 b_2 and b_3 z. Each b_i uses its remaining edge at a_i. The remaining edge at z goes to a_j, and the two remaining a-indices s,t are joined by the internal edge a_s a_t. Since b_3 z is a same-blocker edge in X, it also occurs in Y, where b_3 is a singleton holder; thus z is nonduplicate in Y. Similarly all A are nonduplicate in Y. Therefore the nonduplicate Y rows are the same seven. The Y H pair involving z must be z a_j, since the only other repeat neighbor of z in X is b_3∈O_Y. Its other H pair is a_s a_t. The singleton correspondence and b_1 b_2, b_3 z give all remaining Y edges.

The common underlying simple graph on the seven rows has edges a_i b_i (three), b_1 b_2, b_3 z, z a_j, and a_s a_t, hence is 2-regular. If j=3 it is a four-cycle and an isolated triangle. The isolated triangle has exactly the literal A11 form and a three-exchange row repair by the proof reproduced in the preceding extremal theorem §2. Otherwise the graph is a seven-cycle. Omit adjacent a_1,b_1 and take alternate vertices of the remaining five-vertex path, giving an independent three-set missing both holders of one singleton. Outside the seven rows all duplicate pairs are aligned, since the connector bound has min(p_X,p_Y)=0. Split these pairs. The resulting cut has (k−1)/2 rows, is locally disjoint at both endpoints, and misses the same singleton at both endpoints. Since the total distinct-label count is (3k+3)/2, each endpoint misses exactly three distinct labels on this cut. Its defect is therefore ≤2, contrary to the previously established cut exclusions. This eliminates the last case N_X=N_Y=7.

## 4. The seven-index bound

We now combine the inequalities, without enumerating label assignments. Recall ℓ_Z≥o_Z and every L_Z lies in the intersection of the two nonduplicate sets. If N=7, then ℓ≥3: for p=0 parity gave o=3; for p=1, o=2 gives equality and three nonduplicate O rows, while o=3 gives at least the three singleton-witness rows. If N=5, (3) gives o≥1. Moreover ℓ=1 implies o=1 and j=1 by (3), equality throughout, and p=0 by parity of h=4−p; conversely when o=1 at N=5 these equalities hold. In particular at N=5 if p=1 then ℓ≥2.

For an endpoint P with N=5 there are only two possibilities:
* o=1,j=1,p=0, ℓ=1, with its O row containing exactly one singleton;
* o=2,j=3,p=1, ℓ=3. Indeed N=3+4o−2j gives equality, all O are nonduplicate and h=3−p is even, forcing p=1.

If both endpoints are S, L_X,L_Y are disjoint. Neither N exceeds 7 and they are not both 7. If the counts are 7 and 5, their ℓ's are at least 3 and 1. If min(p_X,p_Y)=0, (4) gives |K|≤12−4=8; otherwise the N=5 endpoint has ℓ≥2 and |K|≤12−5+1=8. If the counts are 7 and at most 3, (4) gives |K|≤10−3+1=8. If both counts are 5, ℓ≥1 each, and when min(p)=1 they are each ≥2; again (4) gives ≤8. All smaller cases have N_X+N_Y≤8 and at least one nonduplicate O row if a count is 5, or sum≤6, giving ≤8 as well.

Suppose exactly one endpoint is P. The O sets overlap in at most one index, namely its double-singleton holder. Its N≤5. If the S endpoint has N=7 and the P endpoint N=5, the S endpoint has o=2 (source P), so equality gives p=1 and ℓ=3. In the first P possibility above its O row contains just one singleton; it cannot belong to the other O because that endpoint is S. Therefore |L_X∪L_Y|≥4 and min(p)=0. In the second P possibility the union has at least 3+3−1=5 and min(p)≤1. Either way |K|≤8. If the S endpoint has N=7 and the P endpoint N≤3, then ℓ_S≥3 suffices. If both have N=5, the first P possibility gives disjoint O and min(p)=0, so |L_X∪L_Y|≥2; the second gives |L_X∪L_Y|≥3+1−1=3. Both bounds give ≤8. Smaller counts again have sum≤8 and a nonduplicate O if a count is 5, or sum≤6.

If both endpoints are P, both N≤5. When both equal 5 and either has o=2, that endpoint has ℓ=3, giving |K|≤10−3+1=8. If both have o=1, each O row contains exactly one singleton. They cannot coincide by the allocation trichotomy and bidirectional theorem. Then the union has size two and min(p)=0, again giving ≤8. All smaller cases are as before.

In every case |K|≤8. Since |K| is odd, |K|≤7. A38's active-label bound 3|K| gives at most 21. ∎

## Further work

This is a finite structural reduction with arbitrary many exterior aligned pairs retained through the exact split-cut identity. A literal enumeration on ≤7 indices with 3 singleton labels and at most 9 repeat edges per endpoint can now exploit (1)–(6), the witness motifs, and cross-endpoint disjointness. It must not treat a repeated actual label as two independent labels. For cuts splitting exterior pairs, every doubled label outside a core endpoint has count one there; thus a partial bijection between the core repeat labels (with unmatched labels assigned to exterior saturated pairs) suffices to compute the defect. A core-independent set of size (|K|−1)/2 omitting both holders of a singleton would already yield a locally disjoint defect≤2 cut after splitting the exterior pairs. Other cuts and local repair certificates may be needed. No claim that all such core shapes are yet excluded.
