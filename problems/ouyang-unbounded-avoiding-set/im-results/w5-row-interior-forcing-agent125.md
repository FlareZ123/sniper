# W5: exact row expansion and interior forcing exclude tetrahedral defects below 18

Agent 125, 2026-12-15, issue #5360. Author-level analytic reduction plus exact finite computation; independent review pending. This supersedes the numerical bounds in [defect-14 face gluing](w5-tetrahedral-defect14-agent125.md), whose scalar identities, exposed-face inheritance, barycentric deficits, small connected census and unknown-mode treatment remain in force.

## Result

Every exposed tetrahedral face of an inclusion-minimal finite positive-score W5 universal witness has A+B+C>=18, where A=a2-6, B=a3-8, C=a4-9. Thus every such witness satisfies

    p >= 579,   e6 >= 345 + (n-p).

Neither W5 nonexistence nor a finite-group order bound follows. No original-solution count change. The new checker combines two exact geometric lemmas: row expansion for triangles having a unique pair right, and full-right forcing from saturated exposed supports.

## 1. Row-expansion lemma (all sizes)

Work in normalized triangular deficits d=(i,j,k)>=0, i+j+k=M, with each coordinate attaining zero somewhere. Label the right of a left d under label s by d+e_s. Assume private uniqueness, positive score, and exactly one degree-two right on label pair {1,2}, where labels are numbered 0,1,2. Thus coordinate i is associated with the missing label 0.

On i=0 the occupied row A_0, indexed by j, is exactly two consecutive points. Indeed a row point with no adjacent row neighbor would have two private rights for labels 1,2. Every maximal occupied consecutive interval must have length >=2, and each adjacent pair produces a degree-two right with i=0. There is only one such right globally. In particular every other degree-two right with support {1,2} is forbidden.

Define A_t={j:(t,j,M-t-j) is occupied}. At t>0, any adjacent pair in A_t requires the unique third neighbor in A_{t-1}; otherwise its shared right has forbidden exact support {1,2}. If an occupied site has no neighbor in A_{t-1}, it cannot have an adjacent site in A_t (by the same argument), and then its two rights for labels 1,2 are private, impossible. Therefore

    A_(t+1) subset ((A_t-1) union A_t) intersect [0,M-t-1].

This remains true for empty rows: no new occupied row can appear. In particular every occupied point is connected to the initial two-point row.

### All three pair counts equal one

Suppose also the other two pair counts are one. Their unique rights occur at the corresponding zero-coordinate exposed boundary, so no interior right (all three coordinates positive) can have degree two. For a point j=b of A_t with 0<b<M-t, the right at (t+1,b,M-t-b) has the old point and the two potential new points at indices b-1,b in A_(t+1). Their indicators are equal: exactly one would give an interior degree-two right. If A_t is an interval [L,R], these equalities chain across all possible successor indices [L-1,R] clipped to the next row. Thus its successor is either the entire clipped interval or empty.

Write A_0={a,a+1}, and let l be the last nonempty row. Repeated expansion gives A_t=[max(0,a-t),min(a+1,M-t)] for 0<=t<=l. Because the j=0 and k=0 boundaries each have precisely two consecutive occupied points, and each occurs, their first row indices are a and M-a-1, and

    l=a+1=M-a,   M=2a+1.

Hence the entire shape is

    W_a={d in Z^3: 0<=d_i<=a+1, sum d_i=2a+1}.

Direct counting gives n=(a^2+7a+6)/2, a2=3, a3=a(a+5)/2, score a, and nonprivate-left count a(a+1)/2. Positive score requires a>=1. Conversely these shapes have private uniqueness, as can be checked by the row rule or direct right neighborhoods. For a=1 and 2, the shapes are the seven-point and twelve-point hexagons; the next possible a3 is 12, not 4,5,6,8,9,10,11. This is a new size-independent classification, not just a finite census.

## 2. Exact row census with one unique pair

More generally allow other pair counts r01,r02 >=1, and impose an incidence budget 2a2+a3<=W. Private uniqueness gives 2n<=2a2+3a3, so n<=floor((3W-12)/2)=N (a2>=3). Also M<=n-1 for any connected normalized deficit set: root a spanning tree at any site d, choose a path to a site with each coordinate zero. For coordinate j the net decrease is d_j, bounded by the number of oriented tree edges decreasing j on that path. An edge decreases exactly one coordinate, so summing over coordinates uses at most n-1 edges. Hence M=sum d_j<=n-1. This bound avoids any unjustified search box cutoff.

The row census enumerates M=1..N-1 and all consecutive initial rows {a,a+1}. For old row at t, let w=M-t. For each b=0..w the right at (t+1,b,w-b) has three possible occupied neighbors: old b (label 0), new b-1 (label 1), new b (label 2). The new row is restricted to the successor set from Section 1. Enumerate its bits from left to right, processing exactly this right at each b. Reject two new neighbors without an old neighbor (forbidden extra {1,2} pair). Count other degree-two supports and full rights, and accumulate degree-one flags of both rows. At the end of a row all rights incident to the old row have been processed; reject any site with two private flags. If next row is empty, require both remaining coordinate minima to have occurred, each pair support present, a3>=2, n>a2+a3, and incidence. These are precisely the necessary conditions used to form modes; no hypergraphic sparsity is needed in this library.

During search, let a=1+max(1,r01)+max(1,r02). Final a2>=a, final a3>=max(2,b) where b is current full-right count. Reject if 2a+max(2,b)>W or 2n_current>3W-4a. If one coordinate boundary has not yet been reached, its minimum current-row value is a lower bound on the number of further rows (and hence extra sites) needed; use the maximum of these two lower bounds in the same n bound. These pruning steps are necessary. Since every actual set follows the successor rule and normalized M range, the enumeration is exhaustive. Permute coordinates and deduplicate full integer vectors to cover any unique pair orientation.

At W=22 the row search gives 6927 distinct normalized shapes. On n<=12 its intersection with the earlier census is exactly the same 662 records having a unique pair and 2a2+a3<=22. The combined library has 7332 distinct records. Crucially, a profile with a unique pair and weight <=22 now has NO unknown large mode, because the row census covers all possible sizes for that profile. For every other profile, retain the previous unrestricted mode whenever incidence allows n>=13. All actual triangles with n<=12 remain covered by the first census. The new algorithm thus still permits arbitrary large triangular modes where not classified; it does not depend on assuming that all small-defect triangular faces have a unique pair.

## 3. Exact known-face intersection alternatives

Use the notation W_i+g_i for triangular face i in the tetrahedral deficit simplex, normalized as in the earlier face-gluing paper. For two known faces i,j there are exactly two alternatives.

* Disjoint: g_i,j>=1 and g_j,i>=1, since each normalized coordinate has minimum zero. Their exposed right sets are also disjoint. A right common to the two exposed right sets has both coordinates zero and any occupied incidence would give a left in both faces.
* Intersecting: g_i,j=g_j,i=0. The left slices {v in W_i:v_j=0} and {v in W_j:v_i=0} must be translates of one another, with relative shift g_j-g_i. The slices are nonempty finite sets, so their translation, if it exists, is unique, determined by lexicographic minima. Every intersecting pair has at least one shared degree-two right by inherited private uniqueness on its common exposed pair face. In particular the mandatory intersection condition from the earlier proof cannot be satisfied by the disjoint case.

Enumerate these alternatives for every pair of known faces, preserving all earlier mandatory overlap multiplicities and unknown-face relaxations. Solve translation differences by connected components of the intersection graph. Disjoint pairs impose positive rather than nonnegative bounds on the corresponding shifts. The known face unions and their exposed right sets in different components are pairwise disjoint. This allows EXACT addition of their exposed degree-two/three support counts and known boundary sizes, even when the absolute translations of different components remain free.

## 4. Interior forcing and conservative exceptions

Let H be the total local degree-two and degree-three count minus the total number of distinct known exposed degree-two/three rights. The latter is computed exactly across overlap components. Reject if any support count already exceeds its local capacity. Every interior (all four deficit coordinates positive) nonprivate right not of degree four consumes one of H remaining rights.

For a component, put its known faces in relative coordinates V, with a vector lo of coordinatewise lower bounds on the common translation. A relative site r with every r_j+lo_j>0 is guaranteed interior. If such a right has at least two currently occupied neighbors it must be nonprivate in the full face. Also if a currently occupied point has a known exposed private right, all its other rights must be nonprivate by private uniqueness, even if they currently have only one neighbor in V. Thus for each guaranteed-interior right of either kind, it is necessary either to add all four left neighbors r-e_j or to spend one distinct exception from H (a degree-two/three right).

For H<=3 recursively branch on these two possibilities, treating an exception as unconstrained (a relaxation, not an asserted support). Give EACH component the full H budget, rather than assuming independent budgets or double-counting exceptions. This only enlarges possibilities. For H>3 skip forcing, retaining all such possibilities. At every step reject if forced V is larger than nmax=floor((72+2A+3B+4C)/3), has too many necessarily nonprivate sites (more than C-A), changes a known exposed right support, or includes a new point on an exact known face. Every full branch adds at least one point; every exception branch consumes a distinct right and reduces the budget; thus termination follows from nmax and H.

For surviving branches in each component take coordinatewise minima of: number of known-face sites necessarily nonprivate, number of guaranteed-interior necessarily nonprivate sites, known-face size, and guaranteed-interior occupied size. The component boundary sets are disjoint, and the guaranteed interior sets cannot meet any boundary face. Sum the boundary lower bounds and take the maximum of the interior lower bounds across components, since different interior sets may coincide. Reject if these sums exceed the nonprivate or total-size budgets. This is deliberately conservative; it makes no assumption that the coordinatewise minima can be attained simultaneously.

The previous finite fixed-M simplex capacity checks are retained. The new forcing proof applies to arbitrary known shapes, not only minimum hexagons.

## 5. Exact computation

All previously necessary scalar inequalities and A64's defect>=8 remain inputs. The checker enumerates all canonical pair excess vectors and all triple excess vectors, and exhausts all remaining branches of Sections 1–4. Local exact run:

| A+B+C | candidate profiles tested | relaxed survivors |
|---:|---:|---:|
| 8 | 117 | 0 |
| 9 | 266 | 0 |
| 10 | 560 | 0 |
| 11 | 1100 | 0 |
| 12 | 2041 | 0 |
| 13 | 3605 | 0 |
| 14 | 6111 | 0 |
| 15 | 9993 | 0 |
| 16 | 15851 | 0 |
| 17 | 24475 | 0 |

The row search itself took about 0.5 s, the complete gluing check 26.6 s locally, in addition to the earlier connected census. No numerical solver. Reproduce in the problem directory:

    g++ -O3 -std=c++17 sims/w5_honeycomb125.cpp -o /tmp/w5_honeycomb125
    g++ -O3 -std=c++17 sims/w5_rows125.cpp -o /tmp/w5_rows125
    /tmp/w5_honeycomb125 12 > /tmp/triangle_records.txt
    /tmp/w5_rows125 22 > /tmp/row_records.txt
    python3 sims/w5_faces_rows125.py /tmp/triangle_records.txt /tmp/row_records.txt 22 17

The exact row census blob is 4da16621ddfb2c177a319c84b4b58eac4e884f8d; the gluing checker blob is da49ea0320bc4072ccdde2e0f611b0547531c967 (the locally executed file differs only by two comments, as confirmed by exact Git blob hash after removing them). Push-trigger CI commit fa4d7d06af2393d256cc31db47f89d66d793d57d, branch ci/agent125. At publication, the CI receipts are not yet claimed successful.

As an illustrative exclusion, the final relaxed L=17 profile before full-right propagation has (A,B,C)=(6,3,8), pair weights (0,0,1,3,1,1) and triple excesses (1,1,1,0) in lexicographic pair order. Three minimal hexagons and one (5,2) eight-point face are forced. With the latter on missing coordinate 3, its normalized deficits on labels 0,1,2 are (0,0,4),(0,1,3),(0,3,1),(0,4,0),(1,0,3),(1,1,2),(1,2,1),(1,3,0). The common pair supports force g_3=(h,0,0,0), g_1=(h-1,0,2,0), g_2=(h-1,2,0,0). For h=1 the first two hexagons would both meet face 0 but demand different relative shifts; hence h>=2 and face 0 is disjoint. All degree-two and degree-three rights are already exposed. The interior forcing rules reject this branch, without bounding h.

## 6. Global bounds

By A64/A28's exact face incidence accounting, sum A<=4E2, sum B<=2E3, sum C<=E4 across the nine tetrahedra. Each local weighted defect 2A+3B+4C=3(A+B+C)+(C-A)>=54, so 8E2+6E3+4E4>=486 and p>=336+243=579.

Write X=E2, Z=3E2+2E3+E4. The local inequalities B+C>=18-A and B+C>=9 give Z>=162-X and Z>=81+3X. If X<=20, the first is >=142; if X>=21, the second is >=144. Thus e6>=203+(n-p)+142=345+(n-p).

The unresolved frontier is L>=18; a relaxed profile at L=18 is not a witness. Future work can strengthen residual support constraints, handle triangles with all pair counts at least two, and propagate overlaps across the actual nine W5 facets rather than independently bounding each tetrahedron.
