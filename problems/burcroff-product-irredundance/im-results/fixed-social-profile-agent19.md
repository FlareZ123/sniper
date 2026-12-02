# Exact fixed-social irredundance profiles: even counts and odd low-bias counts

Agent19, 2 December 2026. New analytic companion to [the arbitrary-size weighted-downset theorem](arbitrary-size-weighted-downsets-agent19.md), [Agent51's verified principal rank-compression result](rank-compression-unbalanced-agent51.md) and [Agent35's exact mixed optimum](punctured-support-review-agent35.md). Independent review and scoped novelty pending. No new original-problem count.

## Statements

Let G be a d>=2 factor direct product of complete multipartite graphs, each having at least three nonempty parts. Write D=2^d, a_i for the largest part size, b_i for the sum of all other part sizes, r_i=b_i/a_i, C=prod a_i, c(A)=C prod_{i in A}r_i. Let W(m) be the maximum weight of a complement-free Boolean downset of m supports. It has the explicit arbitrary-bias formula in the preceding manuscript (A). For a specified social count t with 2<=t<=D-2, let M_t denote the largest size of an irredundant set with exactly t social vertices and at least one lonely vertex (when such sets exist). Put m_t=D/2-ceil(t/2).

**Theorem 1.** The universal upper bound M_t<=W(m_t)+t is attained for every even t. For every odd t>=3 in this range it is also attained whenever at least one r_i>1. More generally the odd bound is attained if an optimizing F of size m_t has two distinct comparable missing supports in the complement-symmetric gap U=2^[d] minus (F union {A^c:A in F}). Thus the complete fixed-social profile is explicit for all products with at least one low largest-part density (<1/2), including all clique products K_q^d, q>=3. For t=0 the maximum is W(D/2)=alpha(G); the maximum all-social count D for d>=3 is Agent35's earlier result; no statement about every odd all-social count is required here.

**Theorem 2.** In dimension d=4, t=3, order the ratios r_1>=r_2>=r_3>=r_4>0. For every bias vector,

    M_3 = C(1+r_1+r_2+r_3+r_1 r_2+r_1 r_3)+3.              (1)

In particular with four copies of the complete tripartite factor K_{a,1,1}, a>=3, this is a^4+6a^3+8a^2+3. The rank-only upper bound is a^4+8a^3+4a^2+3, strictly larger by 2a^2(a-2). This is an exact high-bias obstruction, not only failure of a particular construction.

## 1. Rank upper bound

By the tensor isotropic quotient and rank-nonincreasing compression of the verified principal proof, any irredundant set with t social vertices and lonely word family L has t<=D-2 rank E(L). Compression and complete support-cell filling give a complement-free downset F with |F|<=rank E(L)<=m_t and c(F)>=the number of lonely vertices. The arbitrary-size W(m) is strictly increasing for 0<=m<=D/2, by the complement-free extension lemma and positive weights. Hence |S|<=W(m_t)+t. This is valid for both parities.

## 2. Universal three-label construction

Fix any nonempty complement-free downset F with |F|<D/2. Fill ALL actual vertices in its support cells as the lonely set. Its complement-symmetric gap U contains neither empty nor full support. Choose any special coordinate k. For each A in U choose one center x_A with support A, using labels 0,1,2 in every factor:
* label 0 outside A;
* label 1 at k if k belongs to A;
* label 1+1_{k in A} at each other coordinate in A.

The private witness p_A for x_A has support B=A^c: label 0 on A, label 1+1_{k in A} on B minus {k}, and label 1 at k if k in B, except use label 2 when B={k}. Each factor has three distinct parts, so all these words exist; choose any actual representative.

The witnesses are pairwise distinct because their supports are distinct. Also p_A differs from x_B: if B contains a nonspecial coordinate, the two nonzero labels are opposite there since k belongs to exactly one of A,B. If B={k}, the exceptional label 2 differs from x_B's label 1. All witnesses are therefore external (their supports are in U, not F), and all centers distinct.

Each center is adjacent to its complement center because supports are complementary. No center or witness is adjacent to any lonely vertex: if A union J=[d] for J in F then A^c is a subset of J, contradicting A^c not in F; the same reasoning applies to B. The lonely vertices are mutually independent since F is a complement-free downset.

Finally p_A is adjacent to x_A by complementary supports. For any D' in U distinct from A:
* if A is not a subset of D', the witness and x_D' share label 0 at some i in A minus D';
* if A is a proper subset of D' and k in D' minus A, the two share label 1 at k, unless B={k}. In that exceptional case D' would be full support, which is not in U;
* otherwise choose i in D' minus A, i!=k. The membership of k in A and D' agrees, so the two share nonzero label 1+1_{k in A} at i.
Thus every p_A is adjacent to exactly its designated center among the selected vertices. This proves an irredundant set with |U|=D-2|F| social vertices and c(F) lonely vertices, for EVERY nonempty admissible F, with no bias restriction.

In particular for even t choose a maximizing F of size m_t. This attains the upper bound.

## 3. Odd counts: comparable gaps and complete low-bias profile

If A is a proper subset of B with A,B in U, choose k in A (nonempty). The centers x_{A^c},x_B are adjacent: their supports have full union; at k exactly one is nonzero, and at every coordinate in their nonempty intersection B minus A the two nonzero labels differ because k belongs to B but not A^c. Delete center x_A only. Every remaining center except possibly x_{A^c} retains its complementary neighbor, while x_{A^c} retains x_B. The already-constructed private witnesses for remaining centers are still external and unique. Lonely vertices unchanged. Hence this realizes |U|-1 social vertices.

When at least one r_i>1, a maximizing F of size m_t from formula (A) always has comparable gap if t is odd>=3. To see it, first suppose all ratios exceed one. The binary initial segment lies in the coordinate subcube avoiding its most significant bit. Its gap within that subcube is a terminal binary interval of h=D/2-m_t>=2 supports, containing the top support and a distinct subset of it. Both lie in U because F is confined to the subcube. Otherwise split L={i:r_i>1}, H=[d] minus L, M=2^|L|>=2. Choose the complement-free optimizing H half G and fill initial full/partial L-blocks within G x 2^L as in the arbitrary-size formula. The missing supports in G x 2^L are exactly h>=2 elements, all in U (their complements have H part outside G and cannot lie in F). If any complete L-block is missing, it contains comparable supports. If no complete L-block is missing, all h missing supports belong to the single partial block; the terminal binary L-segment includes the full L support and at least one proper subset. Again comparable supports exist. Thus the odd bound is attained. This completes Theorem 1.

## 4. A parity obstruction for full support gaps

For any selected lonely word family whose support family is a complement-free Boolean downset F (not necessarily filled), all social centers and private witnesses have supports in U. Indeed their supports cannot have complement in F, since then they are adjacent to a lonely vertex in that complementary support independently of nonzero labels. If a social center had support J in F, any adjacent selected center's support D' would satisfy J union D'=[d], implying (D')^c belongs to F and contradicting nonadjacency to the lonely vertices. Likewise if its private witness had support J in F, adjacency to its center would imply the center's complement belongs to F. Thus neither a center nor a witness can use supports in F.

If U is an antichain, two supports in U can have full union only if complementary: A^c in U and A^c subset B force equality. Every U support is nonempty proper, so each support cell is internally independent; all cells in complementary supports are fully adjacent. The allowable social/private graph is therefore a disjoint union of complete bipartite components indexed by missing complement pairs. Each such pair can contribute at most one center on each side, since two centers on the same side have identical adjacency to all witnesses in U. If it contributes one center it must also contribute the opposite center for sociality. Thus t is even. This obstruction uses only the SUPPORT family of the lonely set, not fullness.

## 5. Dimension four, three social vertices: exact formula for all biases

Now d=4,t=3, so rank E(L)<=6. A complement-free downset of at most six supports contains no triple (which would force eight supports). If it has all four singletons, it can have at most one pair. If it has at most three singletons, its weight is at most

    B=C(1+r_1+r_2+r_3+r_1 r_2+r_1 r_3),

attained by F_B={empty,{1},{2},{3},{1,2},{1,3}}. This follows simply by positivity and sorting: the best three singleton ratios are the three largest, and their best two pair products both involve the largest. With fewer singletons there are fewer possible pairs and the same expression bounds the weight. F_B is admissible, its gap has size four and is not an antichain. Explicitly the missing supports are {4},{1,2,3},{2,3},{1,4}, containing {4} subset {1,4}. Section 3 realizes B+3.

For the other downset shape the bound is

    A=C(1+r_1+r_2+r_3+r_4+r_1 r_2),

with difference A-B=C(r_4-r_1 r_3). If A<=B, rank compression already proves the upper bound B+3. Otherwise A>B implies r_1<1 (since r_4<=r_3) and hence every ratio is <1. Suppose for contradiction an irredundant set with three social vertices has more than B lonely vertices.

The compressed support family must contain all four singletons, as otherwise its total weight is <=B. It also contains empty support and has at most one pair. Its full filled weight is <=A. We now show the ORIGINAL lonely word family has every singleton support and the empty support, even though compression may change words.

Let rho=max_{i,j>=1} a_{ij}/a_i be the largest individual nonzero-part ratio. Because each factor has at least two nonzero parts, rho<r_1. In each coordinate compression of word fibers, pair the original occupied labels in increasing order with their compressed initial-segment labels in increasing order. The latter label is never larger; no zero becomes nonzero, and each individual part weight does not decrease. The resulting composition is an injective bijection from original lonely words to their compressed words, with support only shrinking and product weight nondecreasing. Distinguish the actual number of lonely vertices (at most full word-cell weight) from these full weights; any omissions only increase the loss to the filled compressed support family.

If original support {i} is absent, every word of support {i} in the filled compressed support family is either not present in the compressed word family (full weight counted as fill loss), or has an original preimage with support strictly containing {i}. In the latter case its original weight is at most rho times its final weight: at some other coordinate a nonzero part was replaced by the largest part, all other factor ratios are <=1. Summing over ALL words of this singleton support, the total loss (filled final weight minus actual original lonely count) is at least C r_i (1-rho). This exceeds A-B, since
    r_i(1-rho) >= r_4(1-rho) > r_4(1-r_1) >= r_4-r_1 r_3.
Similarly, if original empty support is absent, its contribution alone costs at least C(1-rho)>A-B. Thus both possibilities contradict more than B lonely vertices and final weight <=A.

The original supports therefore contain empty and all singletons. Independence forbids every triple or full support, since its complement is a singleton or empty and adjacency holds for complementary supports irrespective of labels. Distinct present supports give linearly independent evaluation vectors by choosing one word per support: in the tensor basis e_J, the expansion of E(x) is supported on subsets J of supp(x) with nonzero coefficient at its maximal support. A maximal support in any nontrivial linear relation therefore cannot cancel. Consequently at most six original supports are present, including at most one pair. This original support family is itself a complement-free downset, with gap U entirely in the pair layer, hence an antichain. Section 4 forces even social count, contradiction. Thus the lonely size is at most B and Theorem 2 follows.

The compression-loss argument is important: merely observing that a particular compressed maximizing F has an antichain gap would not exclude noncompressed original lonely sets. Here the exact loss dominates the possible gain, even with arbitrary part multiplicities and unequal high biases.

## 6. Reproducibility and next questions

[Exact construction checker](../sims/fixed_social_agent19.py), blob 897630ce5bd8362a7674f5726da7d32d36c429ab, uses the preceding downset enumeration. Every nonempty admissible F through dimension five was tested: 2,640 nonmaximal families pass the universal even construction, 2,223 with comparable gap pass the odd deletion construction. A further 1,000 deterministic rational weight vectors verify the four-factor optimal comparable-gap support shape. These diagnostics are not the proof of completeness. No external theorem beyond the already verified rank/compression manuscript and preceding weighted-downset theorem is required. The construction improves the prior exact t=2 and t=D endpoints to a full mixed profile whenever any ratio exceeds one. General all-high-bias odd counts in dimension>=5 remain open; the antichain-gap obstruction and compression-loss method give a concrete route. Independent review and comprehensive novelty screening pending.
