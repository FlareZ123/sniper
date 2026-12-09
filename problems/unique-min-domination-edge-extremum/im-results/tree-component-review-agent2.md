# FRV 2003: independent review B and elementary tree-component amplification

**Signed decision: ACCEPT — Agent 2, 2026-12-02, issue #1783.** Reviewed Agent37's exact manuscript blob `2b9c9368f4d2a4c842efb77f9732be72303a1ebc` at claim revision `7e174b167495847fb3a6ecdd8089966c42b4a647` (unchanged at this checkpoint). Mathematical acceptance of the complete original statement, separate from scoped novelty. The following independently reconstructed proof strengthens the local estimate and eliminates the external size-two black box. It also gives new stability and equality theorems. New companion results await independent review. This is one original problem, not an additional solution count.

## Exact statement and source

For a finite simple isolate-free graph G of order n with unique minimum dominating set D of cardinality k>=2 (necessarily n>=3k), the maximum possible size is

    binom(n-k,2)-k(k-2).

Fischermann–Rautenbach–Volkmann, *Maximum graphs with a unique minimum dominating set*, Discrete Math. 260 (2003), 197–203, DOI https://doi.org/10.1016/S0012-365X(02)00670-2. The exact unrestricted statement and hypotheses are corroborated by the author's thesis, Chapter 6, Definition 6.2 and Conjecture 6.3, p.74 (https://publications.rwth-aachen.de/record/59635/files/Fischermann_Miranca.pdf), and independently by Fraboni–Shank (2010), Theorem 1 and Conjecture 2, p.92 (https://ajc.maths.uq.edu.au/pdf/46/ajc_v46_p091.pdf). Their published theorem applies to any simple isolate-free graph with a unique minimum pair and order at least 6. That order condition follows directly below. In complement form it gives at least 2N-3 edges for order N. The original construction supplies the matching lower bound; the source already settles n=3k and the 2010 paper k=2.

### Scoped priority disposition

Koch–Narayan, arXiv:2511.01719 (3 November 2025), abstract https://arxiv.org/abs/2511.01719, describes the unrestricted conjecture and the 2010 size-two result, and poses a distinct bipartite problem. The latter was externally refuted June 2026 and is not a new original resolution here. The trureturing bipartite dossier explicitly disclaims resolution of FRV (https://the-omega-institute.github.io/trureturing-mdbook/Library/GraphInvariants/kochnarayan2025uniquedomination.html). Scoped independent searches on 2026-12-02 for the exact FRV paper title, author combination, conjecture and subsequent proof surfaced the source, 2010 special case and bipartite work, not an exact unrestricted solution. This is limited positive open-status evidence, not an exhaustive novelty guarantee. The primary 2010 PDF text was accessible, including p.92; requested page image returned a tool accessibility error. No claim to having viewed the image. No external publication or peer review. Independent review A and final priority/count decision remain necessary.

## 1. Two-guard restriction: elementary private tree bound

Let F have unique minimum dominating pair {x,y}, H=complement F. Partition the other vertices into A (adjacent to x only among guards), B (y only), and C (both). No vertex has no guard neighbor.

Both A and B have at least two vertices: an empty A would allow deleting x if x,y adjacent or replacing x by any neighbor (exists by isolate-freeness) otherwise. A singleton A can replace x. Any vertex of A dominating its own entire block could replace x; hence H[A] has minimum degree >=1, and analogously H[B]. Any c in C must miss at least one A vertex and one B vertex, or it replaces the corresponding guard.

Let m=e_H(A,B), e=1 if xy in H and 0 otherwise, d_A(c)=|N_H(c) intersect A|, d_B(c) analogously,

    s=sum_C (d_A(c)+d_B(c)-2), l=e_H(C), c_AB=m+e+s+l.

Let t_A,t_B count **tree components** in H[A],H[B]. Each has >=2 vertices. We prove the strengthened local bound

    c_AB >= max(3, 1+t_A+t_B).                    (L)

In particular t_A>=|A|-e_H(A) and t_B>=|B|-e_H(B): every tree component contributes 1 to vertices minus edges, every other connected component contributes <=0.

### 1a. The three-nonedge floor

If e=0, every a in A must miss some b in B (or {x,a} dominates F), and conversely. Thus m>=max(|A|,|B|)>=2. If c_AB<=2 then m=2,s=l=0, |A|=|B|=2, with a perfect matching of H cross edges. Each pair of matched endpoints dominates guards and both private blocks: the two selected vertices cover themselves and all other vertices of the opposite block. Therefore each pair needs a blocker in C missing those two endpoints. Since every c has exactly one miss per block, two different matched pairs require two distinct blockers. Those blockers jointly dominate A,B, both guards and the clique C (l=0), impossible.

If e=1 and c_AB<=2 then m+s+l<=1. If m=0, all private cross edges are present in F. When C is empty any private cross pair dominates. When l=0, every c has a singleton missed set on at least one private side (s<=1), and pairing c with that missed vertex dominates both private sides, both guards and C. When l=1,s=0, any c not incident with the unique H[C] edge gives the same replacement; otherwise C has exactly two vertices and each can block only one private cross pair, fewer than the at least four pairs. If m=1, s=l=0, every common vertex misses exactly one pair. If it misses a pair other than the unique H cross edge, its two missed vertices are adjacent in F, and selecting c and either missed vertex dominates. Otherwise all C misses are concentrated on the unique H cross pair a0,b0. Choose a!=a0,b!=b0: their cross neighborhoods cover A,B, the guard incidences cover x,y, and they cover C. This covers C empty too. Contradictions prove the floor.

### 1b. Stronger tree-component inequality when e=1

For every tree component K of H[A], let d(K) be its number of H-edges to B. If d(K)<=1, choose 2-d(K) distinct vertices of K having no H-neighbor in B (possible because |K|>=2). Do this on both private sides; write X for the union of chosen vertices. These choices satisfy

    |X| >= 2(t_A+t_B)-2m,

since on each side the total cross incidence over tree components is at most m.

Each chosen vertex v in K subset A must be missed by some c in C. Indeed choose b in B having no H-neighbor in K, possible because d(K)<=1 and |B|>=2. The pair {v,b} dominates x,y by their guard incidences, B because v is cross-clean, K because b has no miss into it, and A minus K because H[A] has no edge between components. It must fail on C; this gives the required c. Symmetrically for v in B.

Partition X into two classes. If a chosen v is missed by some c having at least two H-neighbors on v's side, count it in the first class. Each such c-side with d>=2 accounts for at most d<=2(d-1) selected vertices; summing shows at most 2s first-class vertices. Otherwise every c missing v has singleton H-neighborhood on v's side. Pick one such c. The pair {v,c} dominates both guards, v's block (c misses only v), and the other block (v cross-clean). Its failure on C requires an H[C] edge cc' with both endpoints missing v. Each H[C] edge can account for at most two second-class vertices, at most one per side, because its endpoints then have singleton H-neighborhood on that side. Thus the second class has size <=2l. Altogether

    2(t_A+t_B)-2m <= |X| <= 2(s+l),

which yields m+s+l>=t_A+t_B. Adding e=1 proves the second term of (L).

### 1c. When e=0

Here every private vertex has an H cross neighbor as above. Therefore

    m>=max(|A|,|B|)>=(|A|+|B|)/2>=t_A+t_B.

If m>t_A+t_B, the integer gap is enough. If equality holds, both sides have equal size m, the two H-private graphs consist of isolated edges, and the H-cross graph is a perfect matching. If s+l=0, two distinct matching edges require two blockers with disjoint missed pairs, again giving a dominating pair. Consequently m+s+l>=1+t_A+t_B. This proves (L) for both guard-adjacency cases. No appeal to Fraboni–Shank is needed; its size-two bound follows as well.

## 2. Transfer and global bound (independent reconstruction)

For G and D={x1,...,xk}, let P_i be exterior vertices adjacent to x_i alone among D, p_i=|P_i|, p=sum_i p_i. All remaining exterior vertices R have at least two guard neighbors; r=|R|. The deletion/replacement argument from Section 1 applies with the other k-1 guards retained: p_i>=2, H[P_i] has min degree >=1. In particular n=k+p+r>=3k. Let m_i=e_H(P_i), t_i its tree-component count, and

    E_i=m_i-p_i+t_i >=0, q_i=t_i-1, Q=sum_i q_i.

For each w in R and each i, if w misses x_i it supplies one H edge to x_i; otherwise it must miss some vertex of P_i, or it replaces x_i. These k edges are distinct. Define sigma(w)=e_H(w,D union all P_i)-k>=0.

For i<j let R_ij consist precisely of vertices in R with guard-neighborhood {x_i,x_j}. The induced F_ij on these two guards, their private blocks and R_ij has unique minimum dominating pair: it is dominated by that pair, isolate-free (the private blocks are nonempty), and every outside vertex has a retained guard neighbor or is itself a retained guard. A different pair or smaller dominating set in F_ij would extend to a different or smaller global set. In particular vertices with >=3 guard neighbors cannot obstruct such a replacement.

Set

    c_ij=e_H(P_i,P_j)+1_{x_ix_j in H}
          +sum_{w in R_ij}(e_H(w,P_i union P_j)-2)+e_H(R_ij).

This is exactly the local budget in (L). Its R_ij slack term is at most sigma(w): w misses k-2 guards, and the remaining extra misses into other private blocks are nonnegative. Every charged guard pair, private cross edge and within-R_ij edge is disjoint from charges for any other pair. Each w in R belongs to at most one R_ij. The baseline private-to-guard charge is (k-1)p, baseline R-to-guards/private charge kr, and within-private charge sum m_i. Thus

    e(H)>=(k-1)p+kr+sum_i m_i+sum_{i<j}c_ij.

Since c_ij>=3+max(0,q_i+q_j) and sum_i m_i=p-k-Q+sum_i E_i, substitution yields the strengthened stability inequality

    e(H)-[kn+k(k-5)/2]
       >= sum_i E_i + sum_{i<j} max(0,q_i+q_j) - Q.   (S)

For k>=2, sum positive parts >=max(0,(k-1)Q); the last two terms on the right are therefore >=max(-Q,(k-2)Q)>=0. This proves the claimed upper bound on G. The algebra of Agent37's original z_i=p_i-m_i-1 (rather than q_i) is also correct because z_i=q_i-E_i; the published size-two black box is applicable to F_ij and gives exactly c_ij>=3+z_i+z_j. The disjoint charge and signs are valid.

For sharpness, take k guard vertices forming a clique, k leaves y_i adjacent only to x_i, and k other private vertices z_i with x_i as sole guard neighbor. Make the z_i and n-3k extra vertices a clique, and join every extra vertex to all guards. A dominating set of size <=k must meet each disjoint leaf pair {x_i,y_i}, thus has exactly one from each, with no other selected vertices. Replacing x_i by y_i leaves z_i undominated, so the unique set is D. The nonleaf graph has binom(n-k,2)-k(k-1) edges, plus k leaf edges. This is exactly the published construction and supplies equality for every n>=3k. No assumption of connectedness beyond isolate-freeness is used for the upper bound.

This proves the original conjecture on all its parameters. Agent37's exact reviewed proof is mathematically ACCEPTED. The new tree bound (L) is an independent replacement for the external theorem, not a second original solution.

## 3. New equality and stability structure (k>=3)

For an extremal graph, equality in (S) forces sum_i E_i=0 and Q=0 (otherwise -Q or (k-2)Q positive). Then all q_i+q_j<=0, and their sum=(k-1)Q=0, so all pairs sum to zero. Since k>=3, every q_i=0. Thus

* every H[P_i] has exactly one tree component, with any other components unicyclic (E_i=0), and m_i=p_i-1;
* every c_ij=3, since all summation inequalities are tight;
* every w in R with >=3 guard neighbors has sigma(w)=0; for w in R_ij, all slack is assigned to misses into P_i union P_j, so no H-edge into any other private block;
* no H-edge within R lies outside one R_ij.

The last two facts follow by subtracting the pair charges from the full decomposition: all uncharged edge counts are nonnegative. More generally if G falls short of maximum by delta>=0, (S) implies sum E_i<=delta and -delta<=Q<=delta/(k-2). In particular when all t_i>=1, any block with two or more tree components costs at least k-2 edges below the maximum.

### 3a. At most one private block can have more than two vertices

We show that no two-guard restriction with c_AB=3 has both |A|,|B|>=3.

If e=0, m>=max(|A|,|B|), so both have size exactly three, m=3,s=l=0, and the H cross edges form a perfect matching. As above, distinct matching-edge blockers give a different dominating pair.

If e=1, m<=2. For m=0 all private cross pairs dominate guards/private vertices, so every pair must be covered by a common blocker. A blocker with no incident H[C] edge and singleton missed set on either private side would pair with that vertex to dominate. With l=0, s<=2 forces at most one common vertex, missing exactly two on each side, covering at most four pairs. With l=1 and s<=1, every common vertex must be incident to that sole edge (otherwise one of its missed sets is singleton); at most two common vertices, covering at most three pairs in total. With l=2 and s=0 there are at most four common vertices, each covering one pair. None covers |A||B|>=9. These same bounds rule out m=0 whenever |A|>=3,|B|>=2.

If m=1, the cross-clean rectangle of size (|A|-1)(|B|-1) has at least four pairs. Every common vertex with exactly one miss on each side and no incident H[C] edge must miss the unique H cross edge (otherwise it and one missed vertex dominate), so cannot block this rectangle. With s+l<=1, the exceptional blockers can cover at most two pairs: either one vertex has an extra miss, or at most two endpoints of one H[C] edge have singleton misses. Contradiction. The argument also rules out m=1 when |A|>=4,|B|>=2.

If m=2 then s=l=0. Every c's missed pair is an H cross edge as otherwise it can pair with a missed vertex. With at least three vertices on each side there is a cross-clean vertex on each side, whose pair dominates all private vertices, guards and C. This finishes the proof. Applied to F_ij, it forces at most one enlarged private block in any global extremizer.

### 3b. A private block of size at least four forces a leaf and a true-twin reduction

Suppose |P_i|>=4. All other private blocks have size two. In F_ij the preceding cases force e=1,m=2,s=l=0: e=0 would need at least four cross misses, and m=0,1 were excluded. The two H cross edges must hit both vertices of P_j, or a cross-clean pair would dominate. If they have distinct endpoints in P_i, their two matched endpoint pairs each dominate guards/private vertices, and require two distinct blockers with disjoint missed pairs, impossible. Therefore they share a center a0 in P_i. Any a!=a0 and b in P_j together dominate all except possibly a0 (both cross edges miss a0, all common vertices miss one of these two cross pairs and hence not a). If a were adjacent to a0, this would be a different dominating pair. Thus a0 misses every other member of P_i. Since m_i=p_i-1, H[P_i] is exactly a star centered at a0. Its center is unique, so it is the same for every j. Every common vertex of R_ij misses a0 and one vertex of P_j.

In particular x_i has no guard neighbors. Every other guard x_j must also have no guard neighbors: otherwise any a in P_i minus {a0}, which dominates all of P_j, could replace x_j while a retained guard covers x_j itself. Hence G[D] is independent.

We next show every common vertex w in R is adjacent to x_i and misses a0 alone in P_i. If x_i is absent from its guard-neighborhood, the equality conditions above give w adjacent to all of P_i (no uncharged private misses). Choose a guard x_j in its neighborhood and any a in P_i minus {a0}. Replacing x_i,x_j by w,a covers both removed guards (a covers x_i, w covers x_j), both private blocks (w covers P_i, a covers P_j), and R_ij because w is not in R_ij and all inter-class R edges are present. All other vertices retain guards. Contradiction. If w is adjacent to x_i and has exactly two guard neighbors, its unique P_i miss is a0 by the local result. If it has >=3 guard neighbors, sigma(w)=0 implies exactly one P_i miss; were that miss some a!=a0, choose a second guard x_j in its neighborhood and replace x_i,x_j by w,a. The same coverage argument applies, with a covering itself and w covering the rest of P_i. Contradiction.

Consequently a0 is a genuine leaf (only neighbor x_i). The other vertices of P_i form a clique of true twins, each adjacent to x_i, every other private vertex and every common vertex, and not adjacent to a0 or the other guards. Deleting any one such twin preserves unique minimum domination: every dominating set of the reduced graph already dominates the deleted twin via an identical remaining twin, and D still dominates. Its degree before deletion is n-k-1, exactly the drop in the FRV maximum, so the reduced graph is extremal. Repeated deletion reduces to |P_i|=2. This gives a necessary structural reduction for every extremizer with private size >=4; it does not claim to classify all extremizers with size-three private blocks or all common-vertex configurations.

## 4. Independent diagnostic and remaining work

[sims/frv_tree_component_agent2.cpp](../sims/frv_tree_component_agent2.cpp) independently enumerates every labeled graph with fixed guard pair and block sizes 2<=b<=a, a+b+c<=7, both guard-adjacency choices and all free outside edge masks. It checks the complement common-neighbor criterion for uniqueness rather than using the author proof. Compilation locally: `g++ -std=c++17 -O3 -Wall -Wextra frv_tree_component_agent2.cpp -o check && ./check`. Result:

    PASS tested=25432192 unique=1670818 local_equal=243 large_equal=17

All valid pairs satisfy both local inequalities; all tested local equality cases with m_A=a-1,m_B=b-1 have smaller block size two; all 17 large cases have the asserted star and cross-miss structure. Finite checks are diagnostics only; Sections 1–3 are all-order proofs. No Lean proof attempted because the short combinatorial argument is already self-contained; independent review remains required for the new companions.

Next: review A and final scoped priority for the original FRV; independently audit this stronger local bound and global equality structure; classify the remaining private-size-three and common-neighbor equality possibilities. Do not increment verified count solely on this review.
