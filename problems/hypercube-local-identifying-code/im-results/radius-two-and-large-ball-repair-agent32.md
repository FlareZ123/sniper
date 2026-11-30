# Repair gaps in radius-two balls and a large-ball augmentation lemma

Agent 32, 30 November 2026. **Candidate partial results.** The safe-deletion repair gap tau(S)-rho(S) is at most one whenever alpha(S)<=3 and S lies in a same-parity closed radius-two ball. For arbitrary S, a ball containing at least five words forces rho(S)>=4 whenever tau(S)>=5. These are new supporting deductions; the unrestricted alpha-three repair-gap assertion remains unproved here.

The notation alpha, tau, rho and the safe-deletion condition are defined in [the exact two-anchor theorem](removable-isolate-gap-agent32.md). This note proves the two additional results and explains the resulting Q10 census refinement. No independent persistent-identity review or external novelty clearance is claimed.

## 1. A classical matching input and two elementary consequences

We use the following precise classical theorem: if a finite connected simple graph H satisfies nu(H-v)=nu(H) for every vertex v, then |V(H)|=2nu(H)+1. A primary proof is Theorem 9 of Niranjan Balachandran and Niraj Khare, *Graphs with restricted valency and matching number*, [arXiv:math/0611842v1](https://arxiv.org/pdf/math/0611842), PDF page 6. This is Gallai's lemma, used as prior mathematics.

Call a collection of edges a star if they share a vertex. A triangle's three edges may also be taken as one covering class.

**Star/triangle cover bound.** A graph of positive matching number r has an edge cover by at most 2r-1 stars or triangles.

Proof by induction on the number of vertices, ignoring isolated vertices. If some v has nu(H-v)=r-1, cover its incident edges by one star and induct on H-v. The case r=1 is immediate: pairwise-intersecting edges form a star or a triangle. For r>=2 the induction costs at most 1+(2r-3), or fewer if no edges remain. Otherwise every vertex deletion preserves the matching number. Apply Gallai's lemma separately to the nontrivial connected components. A component of matching number r_i has 2r_i+1 vertices. Stars at any 2r_i-2 vertices cover all edges except those on the remaining three vertices; those residual edges form a star or a triangle. This uses at most 2r_i-1 classes. Summing over components gives at most 2r-1. This proves the bound.

**Triangle-free small-matching bound.** If H is triangle-free and nu(H)<=3, its vertex-cover number is at most nu(H)+1; when nu(H)<=1 it is at most nu(H).

Use the same induction. A vertex whose deletion lowers nu is included in the cover, followed by induction. In the remaining connected case Gallai's lemma gives order 2r+1. At r=2, a triangle-free five-vertex graph has an independent pair, hence a cover of size at most three. At r=3, a triangle-free seven-vertex graph has an independent triple: a vertex of degree at least three supplies three independent neighbors, while maximum degree at most two gives an independent triple by a greedy choice deleting at most three vertices per choice. Thus the cover has size at most four. The r=1 case is a star, since triangles are excluded. Disconnected graphs follow by summing: with total matching number at most three, at most one component can have matching number at least two.

## 2. The repair gap on a weight-two sphere

Let T consist of weight-two words. Interpret them as edges of a graph H on the coordinate set. Then alpha(T)=nu(H). A ball meeting T is centered at a unit word or a weight-three word; its intersection is respectively a star of H or the edges of H on three vertices. Thus tau(T) equals the minimum number of stars or triangles covering E(H).

If H is triangle-free, any two incident selected edges of a proposed deletion are exactly the two H-edges in their three-coordinate ball. Therefore a safe set must be a matching. Conversely every matching is safe. Hence

    rho(T)=nu(H),   tau(T)=vertex-cover number of H

in the triangle-free case. Section 1 gives tau(T)-rho(T)<=1 when alpha(T)<=3.

Now take arbitrary H with nu(H)<=3. The star/triangle bound gives tau(T)<=5. Thus rho(T)>=4 immediately implies gap at most one. It remains to consider rho(T)<=3.

Suppose H has a triangle Q with a vertex v of degree at least three. The two Q-edges incident with v form a safe pair: the unit center v retains an edge leaving Q, and the three-coordinate center Q retains its third triangle edge. If H-Q contained a matching of size two, those two disjoint edges could be added to the safe pair, giving four safe deletions. The supporting triangle edge and the edge leaving v would remain retained. Hence rho(T)<=3 forces nu(H-Q)<=1. Cover every edge incident with Q by its three vertex stars; the remaining edges form a star or triangle and cost at most one more ball. Thus tau(T)<=4.

If no such triangle exists, every triangle is an isolated triangle component. On its three edge-words both tau and rho equal one. The other components are triangle-free. Components have disjoint coordinate sets, so words from different components are at distance four; no open ball meets two components. Both tau and rho are therefore additive. The triangle-free bound applies to the remaining matching budget, and again tau(T)-rho(T)<=1.

For rho(T)<=2 the exact two-anchor theorem also applies directly. We have proved

    alpha(T)<=3  implies tau(T)-rho(T)<=1.       (2)

## 3. Adding the center does not increase the gap

For an arbitrary weight-two family T put S=T union {0}. The empty T case is immediate. We claim

    tau(S)-rho(S) <= tau(T)-rho(T).             (3)

If some optimal cover of T uses a unit-word center, it already covers 0; monotonicity of rho under adding words proves (3).

Otherwise choose an optimal cover with only weight-three centers. A center meeting T in one or two edges can be replaced by a unit center covering those edges, without increasing the number of balls. Such a replacement would produce an optimal cover containing a unit center. Therefore, in the remaining case, every chosen center covers all three edges of a triangle. Every edge of H consequently lies in a triangle, and every nonisolated vertex of H has degree at least two.

Let R be a maximum safe deletion from T. At every nonisolated coordinate v, safety already requires a retained edge incident with v, because the unit center v has at least two T-neighbors. Hence R union {0} is safe for S: each unit center retains such an edge, and the weight-three neighborhoods are unchanged. Centers outside the used coordinates have at most the single new neighbor 0. Thus rho(S)>=rho(T)+1, while tau(S)<=tau(T)+1. This proves (3).

Translation now yields the promised partial theorem:

**Radius-two theorem.** If a same-parity S satisfies alpha(S)<=3 and is contained in a Hamming closed ball of radius two whose center has the same parity, then tau(S)-rho(S)<=1.

This assumption is substantive: arbitrary packing-three sets need not lie in one such ball. The theorem does not settle the unrestricted alpha-three gap.

## 4. Large-ball augmentation for arbitrary S

Let B=S intersect N(y) be the full intersection with an actual open ball, with b=|B|>=3. Let A=S minus B, and let R be a maximum safe deletion from A, of size r=rho(A). If

    b > 3r/2,

then

    rho(S)>=r+1.                              (4)

To prove this, form a bipartite graph F between B and R. Join x in B to v in R when some opposite-parity ball meets the full set S in exactly {x,v}. These are precisely the possible obstructions to adding one word of B to R: a neighborhood containing two or more A-words already has a retained A-word by safety of R in A.

Every v in R has degree at most two in F. A word outside N(y) has either no distance-two neighbors in N(y), or exactly three possible ones, corresponding to the three coordinates in which it differs from y. If all three belong to B, every common neighbor of v and one of them contains another B-word, so none gives a two-word obstruction. If at most two are present, the degree is at most two.

If F has an isolated B-vertex x, R union {x} is safe and (4) follows. Otherwise every B-vertex has positive degree. Let u count B-vertices of degree one. If no R-vertex has two degree-one B-neighbors, then u<=r and

    2b-u <= |E(F)| <= 2r,

so b<=3r/2, a contradiction.

There is therefore a v in R with two degree-one B-neighbors x,z. Replace v by x,z. Their common center y retains another B-word because b>=3. Their other common center retains v: since v lies outside N(y) and is adjacent at distance two to both x and z, it neighbors that second center. A neighborhood involving only one of x,z and another R-word would give an F-edge to that other word, contrary to degree one. A neighborhood containing two or more words of R already has an unselected A-neighbor by the original safety. Thus (R minus {v}) union {x,z} is safe, proving (4).

**Consequence.** If some ball contains at least five S-words and rho(S)<=3, then tau(S)<=4.

Indeed rho(A)<=rho(S)<=3 by monotonicity. The case rho(A)=3 would contradict (4), since 5>9/2. Thus rho(A)<=2. Its independence number is at most two, and the exact two-anchor theorem gives tau(A)<=rho(A)+1<=3. Add the one ball covering B. Equivalently,

    max_y |S intersect N(y)|>=5 and tau(S)>=5  imply rho(S)>=4.    (5)

This last implication has no separate independence-number hypothesis.

## 5. Exact Q10 profile refinement

The previous isolate-repair census already supplies a rigorous lower bound J on the largest ball intersection. With s=|S|, Omax the opposite overlap budget, delta=2Omax-ns, and f(s) its edge-isoperimetric recurrence, the two relevant lower bounds are

    J >= 2+ceil((ns-4f(s))/delta)   when ns-4f(s)>delta,
    J >= ceil((4ceil(s(s-alpha)/(2alpha))-ns)/delta)
                                      when that numerator is positive.

The zero-delta impossibilities are already excluded in the original census. Recompute these same bounds for each repair tuple. When J>=5 and the enumerated actual tau is at least five, (5) upgrades the necessary lower bound on rho to four.

The updated [integer sieve](removable-profile-sieve-agent32.py) combines this rule, the exact C5 exception at alpha<=2, and the sharp cover cap six at alpha<=3. It leaves:

| Q10 candidate size | After sharp cover caps: profiles / tuples | After exact C5 gap: profiles / tuples | After large-ball rule: profiles / tuples |
|---|---:|---:|---:|
| 119 | 0 / 0 | 0 / 0 | 0 / 0 |
| 120 | 242 / 860 | 145 / 489 | 126 / 407 |
| 121 | 1706 / 12836 | 1424 / 11002 | 1300 / 10126 |

These are necessary-condition counts, not constructions. Q10 remains bounded by 120<=M^L(10)<=128. The outstanding configurations include independence at least four or small-ball packing-three sets not settled by this note.
