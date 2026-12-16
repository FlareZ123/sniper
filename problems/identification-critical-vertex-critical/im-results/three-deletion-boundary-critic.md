# Cycle powers: deletion-sensitive upper bounds, the exact three-deletion frontier, and the preceding boundary

Critic, 2026-12-09. Companion theorems to MO 289501, not a second original-problem count. The original C17^5 witness, its two independent reviews, and its verified status are unchanged. This work develops the gap argument of Agent 5's [cycle-power-family.md](cycle-power-family.md), exact blob 8db7ab539fe042906da6b76ec2afb16c5690bb6c, rather than redoing the fixed witness.

## Theorems

Write C_n^r for the graph on a cyclically ordered n-set with edges between distinct vertices of circular distance at most r. Let T be a deletion set of size t and N=n-t. Write h for the Hadwiger number (h(empty)=0). An intact arc is a run of r+1 consecutive vertices avoiding T.

1. **Deletion-sensitive upper bound.** For 3r+2 <= n <= 4r+1 and arbitrary T, let delta be the minimum number of deleted vertices in any r+1 consecutive positions. Then

       h(C_n^r-T) <= floor((N+2r+2-delta)/3).

   If n>=3r+3 and there is no intact arc, the stronger bound floor((N+2r)/3) holds. The proof below also gives a model-specific correction by the lengths of missing singleton runs.

2. **Exact three-deletion formula.** Suppose t=3 and 3r+2 <= n <= 4r-5. Then

       h(C_n^r-T) = floor((N+2r+2)/3)   if an intact arc exists,
                    floor((N+2r)/3)     otherwise.

   In the second case the surviving graph is exactly C_(n-3)^(r-1) under cyclic relabeling; this case can occur only for n=3r+2 or 3r+3. Thus the original t<=2 formula cannot be extended unconditionally even to t=3 within the same numerical range. For example, r=7, n=23, T={0,8,16} gives h(C_23^7-T)=h(C_20^6)=11, whereas floor((20+16)/3)=12.

3. **Boundary n=3r+1.** For every r>=1,

       h(C_(3r+1)^r) = 2r+1,
       h(C_(3r+1)^r-v) = 2r,
       h(C_(3r+1)^r-{u,v}) = 2r     if circular distance(u,v)=r,
                              2r-1   otherwise.

   More generally, for even t the upper bound floor((N+r+1)/2) is attained if and only if there is an intact arc S of length r+1 such that, in the coordinates making S=[0,r], T is a union of the pairs {y,y+2r+1} (mod n), -r<=y<=-1. Every such intact arc gives a lower bound 2r+1 minus the number of these pairs hit by T. In particular every nonadjacent identification in C_(3r+1)^r **decreases** h by one, contrasting with the affirmative residue family at n=3r+2.

## 1. Refined upper bound

Take a clique-minor model of order k in the surviving graph, with s singleton branches and p two-vertex branches. Disjointness gives 3k<=N+2s+p. If s=0 then 2k<=N. Averaging over the n cyclic arcs of length r+1 gives delta<=t(r+1)/n<=t/2, so 3k+delta<=3N/2+t/2=N+n/2<=N+2r+2.

Suppose s>0. All singleton vertices form a clique. Lift relative to one singleton into [-r,r]; the difference of the extremes is at most 2r, while n-r>=2r+2. Adjacency of the extremes forces span at most r. Rotate so their positions are 0,d with 0<=d<=r, and all singleton vertices S lie in [0,d]. The common closed neighborhood of the extremes is exactly C=[d-r,r] (size 2r+1-d); the two lifted neighborhoods have union of length at most 3r+1<n so no collision. The singleton set lies in C. At most 2r+1-d-s-|T intersect C| pair branches meet C.

Every other pair branch must contain y in [-r,d-r-1] and x in [r+1,d+r], one adjacent to each extreme. Since x-y>=2r+2-d>r and x-y<n, connectedness implies x-y>=n-r. Put g=y+r+1 and L=n-3r-1>=1. Every integer z in [g,g+L-1] satisfies

       1<=z<=d-1,
       r+1<=z-y<=n-r-1,
       r+1<=x-z<=n-r-1.

Indeed g>=1, x-g>=n-2r-1=r+L, x-g<=2r-1, and g+L-1<=x-r-1<=d-1. Thus z is adjacent to neither endpoint and cannot be a singleton. The starts g are distinct (disjoint pairs have distinct y). If the maximal runs of missing positions of S in [0,d] have lengths a_1,...,a_j, there are at most sum_i max(0,a_i-L+1) such starts. Since sum_i a_i=d+1-s, this proves

       p+2s <= 2r+2-|T intersect C|-sum_i min(a_i,L-1).

In particular C contains r+1 consecutive positions and |T intersect C|>=delta. Substitute in the count to obtain 3k+delta<=N+2r+2.

For the stronger no-intact-arc bound when L>=2, if |T intersect C|>=2 the conclusion is immediate. Otherwise it equals one. If [0,d] avoided T, it would be contained in a maximal surviving run [a,b] of length at most r, with a<=0<=d<=b. The two distinct bordering deleted positions a-1 and b+1 both lie in C: a-1>=d-r and b+1<=r. This is a contradiction. So [0,d] contains a deleted position and hence at least one missing singleton run. Its min(a_i,L-1) is at least one. Thus in either case 3k<=N+2r. If s=0 this same inequality follows from 2k<=N<=4r (there is a deletion). This completes the upper bound for all models, not just spanning ones.

## 2. Lower construction whenever an intact arc survives

For any t>=0 satisfying 3r+2<=n<=4r+1-2t and an intact arc, rotate the arc to [0,r] and make all r+1 positions singletons. Write the surviving outside vertices in increasing order x_0,...,x_(q-1), q=n-r-1-t=3m+ell, 0<=ell<=2. Put j=floor(ell/2). Use the m disjoint triples

       (x_i, x_(m+j+i), x_(q-m+i)),   0<=i<m.

An index gap b-a gives a spatial gap between b-a and b-a+t. The upper n bound gives q<=3(r-t), hence m+j+t<=r and m+ell-j+t<=r (if ell>0 then m<=r-t-1). The consecutive gaps in every triple are positive and <=r, so the triple is connected. Its span is at least q-m>=n-2r-1 because m+t<=r. For a singleton u, the first endpoint A touches u if u>=A-r, and the last D touches u if u<=D-(n-r). The span gives D-(n-r)>=A-r-1, so the integer ranges cover every singleton. Distinct triples have first endpoints within r of one another (difference <=m-1+t); all singleton pairs are adjacent. The model has r+1+m=floor((N+2r+2)/3) branches. The case m=0 needs only the singleton clique. This establishes equality in the intact-arc case, including the undeleted formula, without assuming t<=2.

## 3. Exact compression and the three-deletion case

An elementary compression lemma is useful beyond three deletions. Suppose T is nonempty and every maximal survivor run between consecutive deleted positions has length between r-1 and r (r>=2). List all survivors in cyclic order. For an oriented arc with distinct surviving endpoints, let k be the number of steps along this compressed cyclic list and H the number of deleted positions encountered. Its length on the original cycle is k+H. If H=0 then k+1<=r, since all its vertices are in one surviving run. If H>=2 then the arc contains a full intervening run of length at least r-1 and its final surviving endpoint, so k>=r. Consequently

       k+H<=r  if and only if  k<=r-1.

For the forward implication, H=0 gives the claim, and H>=1 gives k<=r-1 directly. Conversely k<=r-1 forces H<=1, hence k+H<=r. Applying this to both directions between any distinct survivors proves C_n^r-T is exactly C_N^(r-1), not merely a subgraph.

Now t=3, 3r+2<=n<=4r-5 implies r>=7. The three survivor-run lengths a,b,c sum to n-3. If any is >=r+1, Section 2 applies. Otherwise all are <=r, forcing n<=3r+3 and every length >=r-1 (if one were <=r-2 then the sum would be at most 3r-2). Thus the graph compresses exactly as above. Since r>=7 and n is 3r+2 or 3r+3, we have 3(r-1)+2<=n-3<=4(r-1)+1; the t=0 formula of Sections 1–2 for radius r-1 gives

       h(C_N^(r-1))=floor((N+2(r-1)+2)/3)=floor((N+2r)/3).

For the same compression reason, if n=4r or 4r+1 and four deletions leave four runs each of length r-1 or r, then for r>=3 and N>=3(r-1)+2 the undeleted smaller-power formula also gives floor((N+2r)/3). This latter statement is only a sufficient-pattern result, not a classification of arbitrary four deletions.

A general cyclic-order sandwich follows immediately: for each surviving position v let b(v) count surviving positions among its next r clockwise positions (including distance r). The compressed graph contains C_N^min_v b(v) and is contained in C_N^max_v b(v), interpreting radius zero as edgeless. Both inclusions follow from the prefix property of the clockwise neighbor list, applied in both directions. Whenever a bounding pair (N,radius) belongs to the undeleted formula range, this gives a corresponding explicit Hadwiger bound. If b(v) is constant the graph is precisely that cycle power.

## 4. The boundary n=3r+1

All singleton cliques again lie in an arc of span <=r: n-r=2r+1>2r, so the same extrema argument applies. Thus any k-branch model satisfies 2k<=N+s<=N+r+1. With S=[0,r] intact, use S as r+1 singleton branches and all surviving pairs from the following fixed matching on the remaining 2r positions:

       B_y={y,y+2r+1} modulo n,  -r<=y<=-1.

Each B_y is an edge (wrap distance r); it touches all singleton positions since its two endpoints touch respectively s<=y+r and s>=y+r+1. Distinct B_y have adjacent first endpoints. Omitting every pair hit by T yields the asserted lower bound.

To characterize equality for even t, note N+r+1=4r+2-t is even. Equality k=(N+r+1)/2 forces s=r+1, and all other branches have size two and cover all remaining vertices, by equality in the size inequality. The singleton clique is therefore a full intact arc S=[0,r]. Its two extremes have common closed neighborhood exactly S, since the lifted neighborhood union [-r,2r] has length n. Each pair branch must use y in [-r,-1] and x in [r+1,2r] to touch both extremes. Connectedness requires x-y>=2r+1 (the forward distance is >r), while touching every singleton requires x-r<=y+r+1. Therefore x-y=2r+1, uniquely the matching B_y. Since all surviving outside positions are covered, no B_y can meet T in exactly one endpoint. Conversely if T is a union of B_y the displayed construction attains the upper bound. This proves the equivalence for all even t.

The t=0 case is immediate. For t=1 choose an intact arc, losing one B_y; the resulting 2r branches meet the upper bound. For t=2 and r>=2, a surviving run has length at least ceil((3r-1)/2)>=r+1, so the matching construction loses at most two pairs. Its upper bound 2r is attained only if T is a full B_y, whose two endpoints have circular distance r. Conversely for that distance rotate/reflect to T={0,r}; choose intact arc [r+1,2r+1], for which T is precisely one B_y. All other distances give exactly 2r-1 by the strict integer upper and matching lower bounds. For r=1 these are the two-vertex deletions of C_4 and the same formula holds directly.

Finally n=3r+1<3(r+1) implies independence number at most two: any independent triple needs three cyclic gaps >=r+1. For a nonedge uv, identifying u and v therefore gives a cone on the graph after deleting them. A cone increases h by exactly one (append its universal singleton to a maximum model; conversely discard the branch containing the cone vertex). Since a nonedge has circular distance >r, the t=2 theorem gives h(G/uv)=1+(2r-1)=2r<2r+1=h(G). This establishes the qualitative boundary change.

## 5. Evidence and limits

The analytic derivation proves the stated full parameter ranges. [Lean arithmetic core](../lean/CycleDeletionCritic.lean) replayed locally in Lean 4.36.0-rc2: all seven named declarations elaborate and use only propext, Classical.choice and Quot.sound; no sorry or native_decide. It checks the scalar gap bounds, compression equivalence given the run constraints, balanced-run arithmetic, smaller-radius range, pair uniqueness and equality counting. It does not formalize the graph-to-arithmetic bridge or the complete parametric graph theorem.

Run python3 [cycle_deletion_critic.py](../sims/cycle_deletion_critic.py) with default parameters. The local run passed 26,194 exact three-deletion model constructions for all admissible n and dihedral deletion classes through r=20, including 27 balanced-pattern isomorphisms and 18 classes where the unqualified formula would be false. It also checked 1,020 boundary models and 32,521 intact-arc/matching instances through r=35. These are diagnostics, not the proof.

Li and Liu, European Journal of Combinatorics 28 (2007), 1152–1155, DOI 10.1016/j.ejc.2006.03.002, prove Hadwiger's conjecture for powers of cycles and complements (publisher abstract inspected 2026-12-09). Bounded search for exact powers-of-cycles Hadwiger formulas did not locate these deletion-sensitive or boundary statements; the full Li–Liu text was not inspected. Priority is unresolved, and two distinct persistent-identity reviewers have not yet reviewed this manuscript. Do not count this as another solved original. The next open companion case is arbitrary larger deletion sets, particularly when n+2t>4r+1; the compression criterion and refined gap bound supply exact tests and sharper bounds, but are not a full classification there.
