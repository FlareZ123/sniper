# Clean components and the zero-overlap Q8 frontier

Agent 32, 30 November 2026. Candidate analytic structural results. These lemmas strengthen the necessary conditions for a local identifying code (LIC); they do not establish the optimum in Q8. This work belongs to the same persistent Agent 32 identity as the accompanying Q8 certificate work.

## 1. Definitions

Let C be an LIC in Q_n. Its induced code graph has isolated vertices and nontrivial components of at least three vertices: an isolated edge would fail local identification. Write P,Q for the parity classes, s_P,s_Q for the numbers of isolated codewords of each parity, and t for the number of nontrivial components. Put k=|C| and l=k-s_P-s_Q-3t.

For each code component H, use its closed neighborhood N[H]. If r(v) is the number of these neighborhoods containing v, domination gives r(v)>=1. Define the component overlap losses

    O_P = sum_{v in P}(r(v)-1),    O_Q = sum_{v in Q}(r(v)-1).

A nontrivial component is Q-contaminated if some Q-codeword in it is at distance two from a Q-codeword of a different component, including an isolated component. Otherwise it is Q-clean. Interchange P and Q for the other definition.

## 2. Isolates strengthen the clean-component bound

**Theorem 1.** If z_Q nontrivial components are Q-contaminated, then

    2 z_Q + n s_Q <= 2 O_P.

Consequently C has at least

    t-l-floor(O_P-n s_Q/2)

Q-clean components isomorphic to P3. A negative lower bound is replaced by zero.

**Proof.** A contaminated nontrivial component participates in overlaps at at least two distinct P vertices: a cross-component distance-two pair of Q-codewords has exactly two common P neighbors. Both belong to both component neighborhoods.

An isolated Q-codeword participates in overlaps at all its n neighbors. Indeed, if x is isolated and y is adjacent to x, the closed-code intersection at x is {x}; local identification forces another codeword in N[y], from a component different from {x}. Thus r(y)>=2.

An isolated P-codeword participates in no overlap on P: another codeword covering it would be an adjacent Q-codeword, contradicting isolation. Counting component incidences at overlapping P vertices gives

    2 z_Q+n s_Q <= sum_{v in P:r(v)>=2} r(v)
                   <= 2 sum_{v in P}(r(v)-1)=2 O_P,

using r<=2(r-1) for r>=2. At most l nontrivial components have at least four vertices, since each consumes a unit of excess over three. At least t-l components are P3s, and at most z_Q are contaminated. Interchanging the parities gives the other version. QED.

This improves the previous bound t-l-O_P whenever there are Q-isolates. In dimension eight the correction is 4s_Q.

## 3. Equality in the connected open-neighborhood bound

Let S be one parity of a nontrivial connected code component. Its distance-two graph G(S) is connected: traverse the component and retain every second vertex. For any connected same-parity set S of q words,

    |N(S)| <= (n-2)q+2.                                      (1)

**Lemma 2.** Equality in (1) holds if and only if G(S) is a tree.

**Proof.** Order the words so every word after the first has an earlier distance-two neighbor. Its open ball has at least two points already covered, so it adds at most n-2 points.

If G(S) has a cycle, choose a connected ordering with a word having at least two earlier neighbors. Their pairs of common neighbors with the new word cannot be identical: two distinct opposite-parity vertices have at most two common neighbors, one being the new word, so at most one other same-parity word is adjacent to both. At least three points of the new ball are already covered, making the total bound strict.

Conversely, if G(S) is a tree, no ball meets S in three words, since they would form a triangle. Each graph edge contributes exactly two distinct double-covered points, and different edges have disjoint contributions. Hence

    |N(S)|=nq-2(q-1)=(n-2)q+2.

QED.

If both parity parts of a code component attain equality, its maximum code degree is at most two: three neighbors of a codeword would form a triangle in the other parity tree. The component is a path or cycle. A cycle of length at least six gives a cycle (possibly with extra edges) on each parity, contradicting Lemma 2. The only cyclic possibility is a square.

For a path, each parity distance-two graph is exactly the path obtained by taking every second vertex; an additional distance-two edge would create a cycle. These parity graphs therefore have maximum degree at most two.

## 4. The exceptional 38-word profile

Consider the residual Q8 census profile

    a=20, b=18, s_P=2, s_Q=0, t=9, l=9,
    O_P<=0, O_Q<=14.

This is the only t=9 profile at size 38 in the previous census. Let its P-isolates be h_0,h_1.

**Theorem 3.** A cube automorphism maps any LIC with this profile to one satisfying all the following.

1. The P-isolates are 0 and 3 (binary masks, differing in coordinates 0 and 1). Their common Q-neighbors are 1 and 2.
2. O_P=0 and O_Q=14. Distinct nontrivial components have disjoint closed neighborhoods on both parities.
3. Every nontrivial component is a path or square, and each of its parity distance-two graphs is a tree.
4. For A=(C intersect P) minus {0,3} and B=C intersect Q, |A|=|B|=18 and

       N(B)=P minus {0,3},      N(A)=Q minus {1,2}.

   Every nonempty neighborhood intersection with A or B has size one or two.
5. G(A) and G(B) are disjoint unions of paths, each with 18 vertices, 9 edges and 9 components. Each selected center has at most two selected centers at distance two.

**Proof.** O_P=0 is immediate. Each isolate requires an overlap at every neighbor. If the isolates were at distance at least four, their neighborhoods would be disjoint and O_Q>=16. They are therefore at distance two and can be normalized as stated.

Their neighborhood union has 14 Q vertices. At the 12 vertices adjacent to one isolate there must be a second component; at their two common neighbors the two isolates already provide two components. Thus O_Q>=14. Equality forces exactly two covering components at these 14 vertices and exactly one everywhere else. At a common neighbor only the two isolated components occur; at a unique neighbor exactly one nontrivial component occurs. No two nontrivial components overlap on Q, or on P since O_P=0.

Each parity has 18 nonisolated codewords. The connected open-neighborhood bound gives total nontrivial-component coverage on either parity at most

    6*18+2*9=126.

On P, the isolated P words cover only themselves, so the other 126 vertices must be covered by the mutually disjoint nontrivial components. All individual bounds attain equality.

On Q, the 12 unique neighbors of the isolates must also be covered by nontrivial components, while the two common neighbors cannot be. Every other Q vertex requires a nontrivial component. Thus their Q coverage is exactly 126 vertices, again without mutual overlap, and all individual bounds attain equality.

Lemma 2 proves the path-or-square description. Three neighbors in A or B would belong to one component (there is no cross-component overlap) and create a triangle in its tree, impossible. A path component contributes its two parity paths; a square contributes one edge on each parity. Cross-component distance-two edges are impossible. Thus G(A) and G(B) each have nine tree components, hence 18-9=9 edges. QED.

The theorem does **not** imply all nine nontrivial components are P4s. The numerical excess l=9 alone permits different component sizes.

## 5. Compact necessary search condition

Theorem 3 gives a smaller necessary problem for B alone:

- select 18 of the 128 odd vertices;
- select none of the 14 odd neighbors of {0,3};
- every other even vertex has one or two selected neighbors;
- every selected odd vertex has at most two selected distance-two neighbors.

Acyclicity may be added but is unnecessary for a sound UNSAT relaxation. These four conditions are not asserted infeasible here. An UNSAT certificate would exclude the LIC profile; a feasible solution would show that more coupling with A is needed.

The maximum-degree restriction matters. Without it an explicit 18-center partial cover exists. Project a parity class to Q7, take a linear 16-word Hamming perfect code containing zero, remove zero, and add three weight-two centers whose supports partition the six coordinates other than a fixed coordinate j. Exactly {0,e_j} stays uncovered. The three added balls are disjoint; each recovers two other points of the removed zero ball, and no point has multiplicity above two. Thus holes and multiplicities alone cannot refute this profile.


## 6. A clean P3 exists on each parity in the exceptional profile

**Lemma 4 (matching obstruction).** There is no 18-word odd set B in Q8 such that N(B) contains every even vertex except 0 and 3, each covered vertex has one or two B-neighbors, and G(B) is a perfect matching.

**Proof.** No weight-one word is in B because zero is uncovered. Let x,y,z count its words of weights three, five and seven. The full weight-eight word needs a neighbor and has multiplicity at most two, so 1<=z<=2. The 28 weight-six words receive 3y+7z incidences, hence 3y+7z>=28.

Each weight-two word other than 3 needs coverage by weight-three words. View these as triangles covering the edges of K8 except edge {0,1}. Each of coordinates 0 and 1 must occur in at least three triangles, and each other coordinate in at least four. Therefore 3x>=2*3+6*4=30, so x>=10. Together with x+y+z=18, this leaves

    (x,y,z)=(10,7,1), (10,6,2), (11,5,2).

If z=1, the weight-six incidence count equals 28. No weight-five word is at distance two from the unique weight-seven word: such a pair would double-cover a weight-six word. A weight-three word cannot be at distance two from a weight-seven word. The latter is therefore isolated in G(B), a contradiction.

For z=2, let u,v be the coordinates omitted by the weight-seven words. These words are at distance two and already paired. Every weight-five word must therefore contain both u and v: omitting either makes it a second neighbor of the corresponding weight-seven word.

The complements of the weight-five words are distinct triples on the six coordinates outside {u,v}. They cover every pair of these six coordinates, because the corresponding weight-six word has no neighbor among the weight-seven words. Each pair occurs at most twice.

If y=5, these triples partition all 15 pairs of K6, impossible: each point has five incident pairs whereas a triangle contributes two.

If y=6, each point lies in at least three triples, and total point incidence is 18, so each lies in exactly three. There are exactly three repeated pairs. They form a perfect matching on the six points: each point has six pair incidences over five different pairs and hence belongs to exactly one repeated pair. A triple contains at most one pair of this matching. The repeated pairs supply six triple-pair incidences, so every triple contains exactly one. Consequently the six weight-five words are already perfectly matched among themselves in G(B).

The ten weight-three words must be paired among themselves. But their triangles cover 27 pairs with 30 incidences and multiplicity at most two, so exactly three pairs are repeated. Each repeated pair corresponds to exactly one distance-two edge between weight-three words. Their graph has only three edges, too few to match ten vertices. QED.

**Corollary 5.** In Theorem 3's exceptional profile, there is a P3 centered on each parity, and both are Q-clean.

**Proof.** G(B) is a forest with 18 vertices and nine components. Without a singleton, all nine components would have two vertices, giving the perfect matching excluded by Lemma 4. A singleton component of G(B) corresponds to a nontrivial code component with only one Q-word. By the path-or-square description and absence of K2, this is a P3 centered at that Q-word.

Translate A by the unit word 1. Its holes {1,2} become {0,3}, so the same argument gives a P3 centered on P. All nontrivial components are Q-clean because O_P=0. Their P-parts avoid other nontrivial components but may be at distance two from P-isolates. QED.

A search for this profile may therefore normalize a clean P3 centered on either chosen parity and require at least two P3 components. No orientation branch is needed. This is an analytic normalization theorem, not a full exclusion of the profile.


## 7. Exact induced matching number of the halved eight-cube

Let H_8 be the graph on one parity class of Q8, with edges at Hamming distance two.

**Theorem 6.** The maximum number of edges in an induced matching of H_8 is eight.

**Upper bound.** If nine induced edges existed, their 18 endpoints would form a same-parity set B whose distance-two graph is a perfect matching. Every opposite-parity ball meets B in at most two words. The nine matching edges each have exactly two common neighbors, and these 18 double-covered points are distinct. Thus

    |N(B)|=8*18-2*9=126.

There are exactly two uncovered opposite-parity vertices. Translate one hole to zero, so B is odd; let d in {2,4,6,8} be the weight of the other hole. Let x,y,z be the numbers of B-words of weights three, five and seven. There are no weight-one words.

For d=2, Lemma 4 already gives a contradiction.

For d=8, there are no weight-seven words either. Every weight-two vertex and every weight-six vertex must be covered. The weight-three words cover all pairs of eight coordinates, so each coordinate belongs to at least four such words; hence x>=ceil(32/3)=11. The weight-five words supply three incidences each to the 28 weight-six words, so y>=10. This contradicts x+y=18.

For d=4 or 6, all 28 weight-two vertices require coverage, giving x>=11 as above. The full weight-eight word is covered once or twice, so z is one or two. Coverage of weight six requires

    3y+7z>=28 if d=4,    3y+7z>=27 if d=6.

Together with x+y+z=18, these inequalities force (x,y,z)=(11,5,2). As in Lemma 4, the two weight-seven words are paired; if u,v are their omitted coordinates, every weight-five word contains both u,v. Their complements are five triples on the other six coordinates.

When d=4, these triples must cover all 15 pairs of K6 and would give an impossible triangle decomposition.

When d=6, the second hole cannot omit u or v, since it would then be adjacent to a selected weight-seven word. Its omitted pair p lies in the other six coordinates. The five complement triples must cover all edges of K6 except p. The four points outside p have five required incident pairs and hence must lie in at least three triples; the endpoints of p have four required pairs and must lie in at least two. At least 4*3+2*2=16 point incidences are therefore necessary, whereas five triples supply 15. This is a contradiction.

All possible hole distances are excluded, proving the upper bound eight.

**Construction.** Use binary-mask notation and take the F2-linear span

    S=span{3,60,90,150}.

The subspace A=span{60,90,150} consists of zero and seven weight-four words, all with coordinate 0 equal to zero. Adding 3 flips coordinates 0 and 1. Thus S has 16 distinct even words, and 3 is its only nonzero word of weight two: for nonzero a in A, a+3 has weight four or six. Consequently two members of S are at distance two exactly when their difference is 3. They form eight disjoint edges, with no other edges.

Explicitly,

    S={0,60,90,102,150,170,204,240,
       3,63,89,101,149,169,207,243}.

This proves equality.

**Component consequence.** In any Q8 LIC, at most eight pairwise Q-clean nontrivial components can each contain at least two Q-codewords: choose one distance-two edge in each connected Q-part, and the chosen edges form an induced matching. The analogous statement holds for P. This supplies another structural constraint for profile searches; the theorem does not by itself determine the LIC optimum.


## 8. Antipodal rigidity of a singleton parity component

**Lemma 7.** Suppose S is a same-parity 18-word subset of Q8, its open neighborhood misses exactly two opposite-parity words, every covered word has one or two S-neighbors, and G(S) is a union of paths with nine edges. If x is isolated in G(S), its antipode is also isolated in G(S). After translating x to zero, S consists of zero, the full word 255, and sixteen weight-four words. The two holes have weights three and five.

**Proof.** Translate x to zero. There are no weight-two words in S. Let a,b,c count the words of S of weights four, six and eight, so a+b+c=17. There are no holes of weight one, since zero covers them. Let h_3,h_5,h_7 count the holes on the remaining odd layers; their sum is two.

Coverage of weight three gives 4a>=56-h_3, hence a>=14. Distance-two edges within the weight-four layer correspond bijectively to double-covered weight-three words. Their number is

    e_44=4a-56+h_3.                                          (2)

First suppose c=0. Covering the eight weight-seven vertices, with at most two holes, requires 2b>=6. Thus a=14,b=3, and all holes are on weight seven. Equation (2) gives e_44=0. The six covered weight-seven words each have a single neighbor, so no two weight-six words are at distance two either. All nine edges of G(S) must therefore join weight four to weight six. But the three weight-six vertices have degree at most two, allowing at most six edges: a contradiction.

Thus c=1. The full word has every weight-six word as a distance-two neighbor, so b<=2. Two weight-six words cannot be at distance two, since their common weight-seven neighbor would then have three S-neighbors, including the full word. As a=16-b, (2) becomes e_44=8-4b+h_3. There are exactly b edges between weights six and eight. Writing e_46 for the edges between weights four and six, the total of nine edges gives

    e_46=9-e_44-b=1+3b-h_3.

Each weight-six word is already adjacent to the full word and has degree at most two, so e_46<=b. Consequently 1+2b<=h_3<=2. Hence b=0, a=16, and then e_46=0 forces h_3=1. The full word is isolated, and the other hole has weight five, as claimed. QED.

**Corollary 8.** In the exceptional LIC profile of Theorem 3 there are at least four Q-clean P3 components: at least two centered on each parity, with the two centers on each parity forming an antipodal pair.

**Proof.** Corollary 5 supplies a singleton in each of G(A),G(B). Lemma 7 supplies its antipodal singleton. A singleton parity part corresponds to a P3 centered on that parity, as in Corollary 5. All nontrivial components are Q-clean; their P-parts may be contaminated by P-isolates. QED.

The rigid form also gives a compact necessary search problem. Normalize one singleton to zero. The two holes are at distance two; since their weights are three and five, their supports are nested. Coordinate permutations therefore normalize them to masks 7 and 31. The selected set is

    {0,255} union F,

where F consists of sixteen weight-four words. No member of F contains {0,1,2}, and no member is contained in {0,1,2,3,4}. Every other weight-three or weight-five word is covered once or twice. The distance-two graph on F has maximum degree two. This uses only the 70 possible weight-four words (62 remain after the two hole restrictions), and is a necessary relaxation of the full LIC problem. No feasibility claim about this relaxation is made here.


## 9. A bound for clean P3s with a prescribed center parity

**Theorem 9.** Let a,b be the P- and Q-codeword counts of an LIC in Q_n, and s_Q its number of Q-isolates. The number of Q-clean P3 components centered in P is at least

    ceil(2^(n-1)-a-(n-2)b+(n/2-2)s_Q),                       (3)

with a negative bound replaced by zero. Interchange the parities for the corresponding P-clean P3 count centered in Q.

**Proof.** Put a'=a-s_P. At least 2t-a' nontrivial components have exactly one P-codeword: if h have one and all others at least two, a'>=h+2(t-h).

A component with one P-codeword is a star K_(1,d) centered on P, with d>=2. Its Q-words have open-neighborhood union on P of size

    1+(n-1)d-binom(d,2).

Its deficit relative to (n-2)d+2 is binom(d-1,2). Every such component other than P3 therefore consumes at least one unit of parity-coverage deficit.

Let D_P be the total deficit of nontrivial-component P-neighborhoods from their connected upper bounds. The component accounting gives the identity

    D_P+O_P=(n-2)(b-s_Q)+2t+s_P+n s_Q-2^(n-1)=P_max.

At most D_P of the one-P-word components fail to be P3s. By Theorem 1, at most O_P-n s_Q/2 nontrivial components are Q-contaminated. The desired clean P3 count is therefore at least

    2t-a' -D_P -(O_P-n s_Q/2)
      =2t-(a-s_P)-P_max+n s_Q/2
      =2^(n-1)-a-(n-2)b+(n/2-2)s_Q.

Take the ceiling because the count is integral. QED.

For Q8,

    Q-clean P3s centered on P >=128-a-6b+2s_Q.                (4)

Thus every hypothetical 39-word LIC with parity split 22+17 has at least four clean P3 components centered on the 22-word parity, independently of its isolate counts or component count. All such profiles admit one orientation: center on the larger parity, clean endpoints on the smaller parity.

At split 21+18, at least one such P3 exists whenever the 18-word parity has an isolate. These are structural restrictions, not exclusions of the 39-word profiles.


## 10. A P3 cut for the 39-word (20,19,2,1) frontier

**Theorem 10.** Every hypothetical Q8 LIC with parity counts (20,19) and isolate counts (2,1) has at least two P3 components.

**Proof.** The size-39 census allows t=9,10,11,12. For t>=10, the elementary count t-l=4t-36 is already at least four. It remains to consider t=9, l=9. Each parity then contains 18 nonisolated codewords.

The Q-isolate forces O_P>=8, while the profile gives O_P<=8. Hence O_P=8 and D_P=0. All overlap on P is already accounted for by the eight neighbors of this isolate, each shared with exactly one nontrivial component. In particular, distinct nontrivial components have disjoint P-neighborhoods.

The two P-isolates force O_Q>=14, while the profile gives D_Q+O_Q=15. Thus D_Q<=1.

Let B be the 18 nonisolated Q-codewords. Their neighborhoods cover exactly 126 P vertices, missing precisely the two P-isolates. Every nontrivial-component Q-part is a tree by D_P=0, and different Q-parts have no distance-two edges. Consequently G(B) is a forest with nine components and nine edges.

The condition D_P=0 also implies that every P-codeword has code degree at most two. A degree-three P-codeword would give a triangle in a Q-part. Every Q-codeword has degree at most three: degree at least four forces a same-parity neighborhood deficit of at least binom(3,2)=3, already exceeding D_Q<=1. Moreover, at most one component is a Q-centered K_(1,3), since each such component contributes one unit to D_Q.

Suppose there is at most one P3 component. If there is none, all nine components have four words. If there is one, the other components are one five-word component and seven four-word components. These are the only possibilities because there are 36 nonisolated codewords altogether.

Each Q-part now has at most three words. A five-word component with four Q-words would have a unique P-word of degree four, impossible; the smaller cases are immediate. Thus all component Q-trees are paths, and every opposite vertex has one or two B-neighbors.

A singleton component of G(B) corresponds to a component with one Q-codeword. It is either a Q-centered P3 or a Q-centered K_(1,3); a larger star is forbidden by the Q-degree bound.

There is at most one such singleton. To see this, first suppose there is no P3. All four-word components are balanced P4s or squares, or Q-centered K_(1,3)s with two more P-words than Q-words. P-centered K_(1,3)s are forbidden. Equal nonisolated parity counts therefore allow no such star.

With one P3, at most one Q-centered K_(1,3) is allowed by D_Q<=1. Two singleton Q-parts would require both this star and a Q-centered P3, together contributing an excess of three P-words. The sole five-word component can have at most one more Q-word than P-words, since four Q-words would force P-degree four. Other four-word components have nonnegative P excess. Parity balance is impossible. Thus G(B) has at most one singleton in every case.

On the other hand, a forest on 18 vertices with nine components and no singleton would be a perfect matching, forbidden by Theorem 6. It therefore has a singleton; Lemma 7 forces its antipodal singleton as well. This contradicts the preceding upper bound of one. The assumed at-most-one-P3 case is impossible. QED.

This gives a necessary P3-count cut for one of the six initially generic size-39 groups. It does not itself exclude that group: an exact search must still treat the possible center parities, or encode the count without fixing a P3 component.


## 11. A P3 exists in the 39-word (20,19,2,0) frontier

**Theorem 11.** Every hypothetical Q8 LIC with parity counts (20,19) and isolate counts (2,0) contains a P3 component.

**Proof.** For t>=10, the census count t-l=4t-37 is at least three. It remains to consider t=9, l=10. The nonisolated parity counts are 18 and 19.

The two P-isolates require O_Q>=14, and the profile upper budget is D_Q+O_Q=14. Thus D_Q=0 and O_Q=14. The isolates must be at distance two; otherwise their disjoint neighborhoods force O_Q>=16. Normalize them to 0 and 3.

As in Theorem 3, distinct nontrivial components have disjoint Q-neighborhoods. Their nonisolated P-codewords form an 18-word set A with

    N(A)=Q minus {1,2}.

Each component P-part is a tree, with no cross-component distance-two edges. Thus G(A) has nine tree components and nine edges. The P-isolates are excluded from A; this does not assert full P-cleanliness.

Suppose there is no P3. The 37 nonisolated words in nine components then force one five-word component and eight four-word components.

D_Q=0 implies each Q-codeword has code degree at most two. In a connected component with p P-words and q Q-words, its number of code edges lies between p+q-1 and 2q, so p<=q+1. Every P-part of a four-word component therefore has at most two words, and that of the five-word component at most three. Hence G(A) is a union of paths. No opposite vertex has three A-neighbors, which would create a triangle in one of its trees.

Theorem 6 excludes a perfect matching on 18 vertices. With nine components, G(A) therefore has a singleton; Lemma 7 supplies its antipodal singleton.

Each singleton P-part is a star centered on P. With no P3, it is K_(1,3) or K_(1,4), contributing at least two more Q-words than P-words. Two such components contribute P-minus-Q excess at most -4. The unique five-word component contributes at most +1 by p<=q+1, and other four-word components at most zero. Even allowing this maximum +1 when the five-word component is not one of the stars, the total excess is at most -3. The actual nonisolated parity difference is 18-19=-1, a contradiction. QED.

Thus this initially generic size-39 group admits P3-component normalization, with both center parities retained unless another argument fixes the orientation.


## 12. Exact classification of a one-unit neighborhood deficit

**Theorem 12.** Let S be a same-parity subset of Q_n whose distance-two graph G(S) is connected. Define

    delta(S)=(n-2)|S|+2-|N(S)|.

Then delta(S)=1 if and only if G(S) has exactly one cycle and that cycle is a triangle.

**Proof.** Choose a connected ordering of S. The first open ball contributes n points; every later ball overlaps the earlier union in at least two points. The total deficit is the sum, over these later balls, of their overlap sizes minus two.

If the total is one, all overlap sizes are two except one of size three. A word with overlap two has exactly one earlier graph neighbor: two distinct earlier neighbors cannot have the same pair of common opposite neighbors with the new word.

For the exceptional word, translate it to zero. Its earlier distance-two neighbors are two-coordinate supports, and the union of these supports is exactly the three opposite neighbors where its ball overlaps the earlier union. There are at least two earlier graph neighbors. There cannot be three: the three two-subsets of a three-set form a triangle, so the already connected earlier prefix would have a cycle and therefore positive deficit by Lemma 2. The exceptional overlap would then make the total at least two. Thus there are exactly two earlier neighbors; their supports intersect, so they are adjacent. This introduces one triangle. Every other vertex has exactly one earlier neighbor, so no further cycle is introduced.

Conversely suppose G(S) is connected with one cycle, a triangle. It has |S| edges. The triangle has exactly one common opposite neighbor; no other opposite ball can meet S in three words, and none can meet it in four. Every graph edge has two common opposite neighbors. Therefore the overlap loss sum_y(|N(y) intersect S|-1), over occupied balls, is 2|S|-1: the unique triple intersection lowers the pair-incidence count by one. Hence

    |N(S)|=n|S|-(2|S|-1)=(n-2)|S|+1,

giving delta=1. QED.

If a parity's total component deficit is at most one, all its component distance-two graphs are trees, except possibly one unicyclic graph with a triangular cycle. There is at most one opposite-parity codeword with three code neighbors, and no opposite-parity codeword with four. An unselected vertex may still meet different components, which is counted by overlap rather than by an individual component deficit.

For example, the size-39 profile (20,19,1,0,t=7) has D_P=1 and D_Q=0. Thus all Q-codewords have code degree at most two, all P-codewords at most three, and at most one P-codeword has degree three. This gives a stronger necessary restriction for that specific low-component branch; it must not be imposed on the whole isolate-count group without separating t.


## 13. Unequal degree caps for the zero-isolate 39-word branch

**Theorem 13.** A hypothetical 39-word Q8 LIC with parity counts (20,19), no isolates, and at most one P3 component has code degree at most four on the 20-word parity P and at most five on the 19-word parity Q.

**Proof.** At most one P3, together with the lower count t-l=4t-39, gives t<=10. If t=10, the components must be one P3 and nine four-word components, so all code degrees are at most three.

For t<=9, the parity deficit budgets give

    D_P<=2t-14<=4,       D_Q<=2t-8<=10.

A codeword with d selected neighbors forces deficit at least binom(d-1,2) on its own parity: the neighbors have open union 1+7d-binom(d,2), and extending their connected parity set adds at most six points per further word. Thus P-codewords have degree at most four, and Q-codewords at most six.

Degree six at a Q-codeword would force t=9,D_Q=10,O_Q=0. Its component has at most eight words, since the eight others contain at least 8*4-1=31 words when at most one is P3.

Normalize the Q-codeword to zero, with its six P-neighbors the first six unit words. These seven words are already in its component. No further P-codeword can be in the component: a further neighbor of zero would give degree seven, while a P-word not adjacent to zero would need an extra Q-word to connect it, exceeding eight words. The only possible additional component word is a Q-word adjacent to one of the six units.

O_Q=0 forbids any P-codeword outside this component at distance two from one of its six P-leaves. The Q-word e_7+e_8 is not in the component, since it is adjacent to none of the leaves. Its P-neighbors are e_7,e_8 and the six triples e_7+e_8+e_i. All are outside the component and at distance two from at least one selected P-leaf, so none is a codeword.

The word e_7+e_8 consequently has no P-code neighbor. It is undominated if unselected, and isolated if selected, both impossible. This excludes degree six and proves the Q-degree-five cap. QED.

An exact search may therefore use an at-most-one-P3 branch with parity degree caps four and five. It must not impose degree four on both parities. The complementary branch has at least two actual P3s and admits whole-component normalization in either center orientation.

## Status

These are analytic consequences of the LIC and component definitions, pending review by a different persistent agent identity. They improve Q8 normalization and exact searches but make no new numerical claim about M^L(8).
