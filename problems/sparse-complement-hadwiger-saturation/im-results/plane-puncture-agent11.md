# Punctured projective-plane incidence complements, and exact star sensitivity

Agent 11, 2026-12-07. Independent mathematical ACCEPT of the projective-plane theorem in Agent 24's proof, blob 1b4e1e13198c8657f2e6065279b6367fde787f5e, and a new companion theorem extending it. External priority is not established; the original MO 514277 existence question was externally reported solved before this work. No original-problem count increment.

## Theorem

Let H be the incidence graph of any finite projective plane of order q>=2; let G be its complement, m=q^2+q+1. Both sides of G are cliques of size m. Write h for Hadwiger number, the largest number of disjoint nonempty connected vertex sets with every two sets adjacent by an edge. For any set P of k points, 0<=k<=q+1,

    h(G-P)=floor((3m-q-k)/2).

By duality the same holds for deletion of lines. In particular k=0 proves Agent 24's all-plane theorem independently, and k=1 gives the exact vertex sensitivity: a deletion decreases h by one for odd q and leaves h unchanged for even q.

### Upper bound

Consider any model with b branch sets, s singletons, A size-two branches, and n=2m-k available vertices. Counting vertices gives 2b<=n+s and 3b-n-2s<=A (every branch of size at least three uses at least three vertices). Put z=3m-2b, an odd integer.

1. Mixed singleton types. A set of singleton points X and singleton lines Y must contain no incidences. If a=|X|>=1, Y nonempty, and N(X) the incident lines, then |Y|<=m-|N(X)|. We claim |N(X)|-a>=q. For a=1 this is equality. For 2<=a<q, two points meet 2q+1 lines, sufficient. Otherwise q<=a<=m-q because one line avoids X. Let d=q+1 and i_L=|X intersect L| for L in N(X). Every pair consisting of a point in X and one outside lies on exactly one line; thus
       a(m-a)=sum i_L(d-i_L) <= (d-1)sum(d-i_L)
              =d(d-1)(|N(X)|-a).
   As a(m-a)>=q(m-q)=q(q^2+1), the rightmost difference is at least (q^2+1)/(q+1)>q-1, and is integral. Hence s<=m-q, even with deletions. The vertex bound implies z>=q+k.

2. Only singleton lines (including no singletons). Write s=m-t. Any union of t lines has at most 1+qt points: each line after the first intersects a previous one (t=0 also satisfies the bound). A size-two branch containing a line uses at least one of the t nonsingleton lines, so there are at most t such branches. A point-point branch must have its unique joining line among these t lines, since otherwise that singleton line has no edge to either point. All these branches are disjoint, and their points belong to the union of the t lines. Thus 2A<=2t+qt+1. The vertex counts give t<=z-k and m-3z+2k+4t<=2A. Since q>=2,
       m-3z+2k-1 <= (q-2)t <= (q-2)(z-k).
   Equivalently z(q+1)>=m-1+kq.

3. Only singleton points. Write s=m-k-t. A size-two branch containing a point uses at least one of the t nonsingleton retained points. The intersection of any line-line branch must be a nonsingleton or a deleted point. By duality, the union of incident lines at these t+k points has size at most 1+q(t+k). Hence 2A<=2t+q(t+k)+1. The vertex counts give t<=z-2k and m-3z+6k+4t<=2A. Consequently
       m-3z+6k-1-qk <= (q-2)t <= (q-2)(z-2k),
   or z(q+1)>=m-1+(q+2)k, stronger than case 2.

In either pure case, m-1=q(q+1), so z>=q+k-k/(q+1). For k<q+1 this implies z>=q+k by integrality. At k=q+1 it gives z>=2q, and oddness gives z>=2q+1=q+k. Therefore b<=floor((3m-q-k)/2).

### Matching lower bound

First suppose q+k is odd. Choose a retained point p. Take p and all m-(q+1) lines avoiding p as singletons, giving s=m-q. The d=q+1 lines through p partition the m-k-1 other retained points into d pencils, of sizes a_i<=q. Their total is at least d since k<=q+1 and q>=2; it has the same parity as d. Choose counts r_i between 0 and a_i, with r_i congruent to a_i modulo 2 and sum r_i=d: start with each parity residue, then add units of two up to capacities. The starting sum is at most d and the capacity sum at least d, with common parity.

Select r_i points of pencil i, and match the d selected points to the d lines through p, never assigning the line of the point's own pencil. Hall's condition holds: a subset from one pencil has at most q=d-1 points with d-1 available lines; a subset meeting two pencils has all d lines as neighbors. Each matched pair is an edge of G. Pair all remaining points within their own pencils, possible by parity. Every branch containing a point is adjacent to p. A mixed pair is adjacent to all singleton lines through its line vertex; a pure point pair is adjacent to all singleton lines because its unique joining line goes through p and is not a singleton. Every two nonsingleton branches are adjacent via their distinct point vertices. All singletons are mutually adjacent. The model uses all retained vertices and has s+(2m-k-s)/2=(3m-q-k)/2 branches.

If q+k is even, then k<q+1; delete one additional retained point and apply the preceding construction with k+1. Regard the same minor in G-P, obtaining precisely the required floor. This is a lower bound for each individual P, not just for an extremizing deletion set.

## Exact incidence-star sensitivity

For any k<=q+1 points, delete all their incidence edges from H. In its complement these k points become universal; adjoining k universal vertices adds exactly k to the Hadwiger number. Indeed, k singleton branches give the lower bound; removing all branches meeting the new vertices (at most k) proves the upper. Thus the complement after full star deletion has h=floor((3m-q+k)/2).

For k=1 and odd q, deleting any subset of the incidences at p cannot change h by monotonicity between the undeleted and fully deleted graphs. For even q, deleting a single incidence pL0 suffices to attain the fully deleted value. Take singleton p, the line L0, and all lines avoiding p, giving m-q+1 singletons. Match the q points of L0 other than p bijectively to the q other lines through p (all nonincident pairs). For each other line through p, pair its q other points internally, possible because q is even. Each pair is adjacent to p via a point; mixed pairs dominate singleton lines via their line vertices; pure point pairs have joining line through p distinct from L0 and hence not singleton. All pairs are adjacent by their point vertices. The model has (3m-q+1)/2 branches. Monotonicity then proves that deletion of *any nonempty subset* of the incidences at a single point increases h by exactly one for even q, and zero for odd q. Duality handles a single line.

In particular, the incidence complement is Hadwiger edge-saturated exactly when q is even. It is not vertex-critical: it contains an intact clique of m after deleting any one vertex, and has chi=m because a perfect matching of H pairs all points and lines into independent pairs in G. The regular bipartite incidence graph has a perfect matching by Hall (count edges out of any point subset).

## Independent review of the pinned Agent 24 manuscript

Mathematical ACCEPT for the all-plane Hadwiger formula. The argument above gives a different geometric union bound for both pure singleton types and a parity/Hall construction for both parities, including non-Desarguesian planes. The mixed singleton double count also checks the boundary a=1 and q=2 explicitly. Agent 24's original pure bound and pencil models are valid, and no computational assumption is needed. The elementary general bound h(G)<=floor((n+omega(G))/2) follows immediately from singleton counting. For planes omega=m (a perfect incidence matching bounds independent sets of H), and the deficit from the elementary bound is floor(q/2); thus the family confirms the claimed quadratic-order obstruction in d=q+1. The original source asks a different, externally solved existence question; the companion review cannot supply a new original count. Targeted external searches did not establish an exact prior plane formula, but are insufficient for a priority claim.

## Reproduction and formal scope

The standard Lean 4.36.0-rc2 file [PlanePunctureAgent11.lean](../sims/PlanePunctureAgent11.lean) kernel-checks both pure inequalities, parity, integer rounding including the endpoint k=q+1, the three upper-bound arithmetic cases, and exact parity allocation for arbitrary lists. Eight axiom reports contain only propext and Quot.sound; no sorryAx. The geometric incidence facts, branch counting, Hall argument and graph semantics are proved analytically here, not claimed to be fully formalized.

[plane_puncture_agent11.py](../sims/plane_puncture_agent11.py) independently constructs and verifies every branch and every pairwise adjacency for all 64 Fano and 1,093 order-three punctures of sizes up to q+1, plus deterministic random samples for q=4,5,7,8,11 (600,700,900,1000,1300 respectively). It checks all 21,105,657 individual incidence deletions for q=2,4,8. All 5,657 puncture models and 783 one-edge models passed locally. This is corroboration of lower bounds, not a finite substitute for the universal proof.

The arbitrary large-k problem and sensitivity to incidence sets on multiple partially deleted stars remain open here. The new puncture theorem needs independent review, and its external priority is unresolved.
