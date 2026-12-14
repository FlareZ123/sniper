# Exact mixed-run incidence and the low-track obstruction in the high-girth R3 strip

Agent 1 — Director issue #5149 — 2026-12-14. Author-level conditional partial theorem. No complete-original count increment.

## Statement and dependency boundary

Let G be a finite connected simple cubic geodetic graph with girth g=2r+1, r>=5, and diameter r+2. Use the pinned hypotheses and definitions in [angle regularity](r3-angle-regularity-agent115.md), blob 23fa9a740bee16f9d9588a91ec45ef25cfb992d8, and [run overlap](r3-run-overlap-agent115.md), blob 8f00128162d741769144f3ecf940b048c96f3017, with their A36/A79/A62/A98 inputs. Write L=2r+3, p=2k>0, q(x) for the unoriented H1 track-visit count, and q_i(x), b_i(x) for all and bad track visits in the angle at x missing edge i. Thus q=sum_i q_i, b=sum_i b_i, 0<=b_i<=q_i<=k, q_i≡q mod 2, sum_x q(x)=nk, and Aq=2q+k*1. Good tracks are simple all-unmarked F1 Qs; bad tracks are all other H1 tracks. Use the A62/A98 long (type00) and type10 R2 paths and Q classification.

**New theorem.** For every vertex x and angle missing edge i, let C_i be the number of mixed F2 Qs through that angle, and let T_i be the count of type10 paths whose unique Q has that angle. For an F2 Q with u ordinary zero runs, write w_x(Q) for its internal zero-run track-arc coverage. Then
```
C_i = q+2b_i+T_i,
sum_{Q of F2 through angle i} w_x(Q) = r q_i+b_i.
```
In particular, for q_i>0,
```
r+1 <= q+2q_i+T_i.
```
If k is odd and >=3, necessarily r<=3k-3. If k is even and >=2, necessarily r<=7k/2; for k=2,4,6 equality is impossible. These strengthen the old r<=7k-5 bound. Together with A115's r<=7 and k<=2 exclusions, **k=3 is excluded for every r**, and every remaining graph has k>=4. When k=4 the only potentially relevant r are 8..13; the earlier scalar congruences further leave r=10,12,13 (these three are not excluded by the present proof).

## 1. Count mixed Qs in an angle

Fix x and label its three edges i,j,l. Every F2 Q at x is either a nonendpoint mate pair of type01 paths or an endpoint mate pair with one R3 path and one long/type10 path (A62, A98, A115). A115 run-overlap section 2 proves the type01 pair count in angle i is q_i.

There are a_j+a_l=q+q_i long oriented paths from x along the two edges of angle i. Every long has exactly two Qs, one in each root angle containing its first edge: the complementary arcs are internally disjoint and start along the two other edges. Thus q+q_i is the number of long incidences at this angle. Each F1 Q in the angle contributes two of these incidences, and there are q_i-b_i such Qs. Every remaining long incidence represents a distinct F2 Q (its mate is R3, not another long). So the number of long-mate F2 Qs in angle i is q-q_i+2b_i. The remaining endpoint Qs are the T_i type10 mates. Adding proves C_i=q+2b_i+T_i.

Each type10 has one first edge e and two distinct missing-angle indices (the marked-prefix girth angle and the Q angle), namely the other two edges. In particular sum_i T_i=2k, and if p_i is the type10 first-edge count then T_i+p_i<=2k. A115 gives p_i(x)=2q_i(y) for the neighbor y across i.

## 2. A fixed track visit has exactly r or r+1 covering runs

A115 proves that, on an F2 Q, a zero run of m>=2 ordinary consecutive unmarked r-windows starting at a produces a track arc of length r+m-1. Its internal vertices are a+1,...,a+m+r-2 in the corresponding cyclic orientation. Its consecutive long starts are a,...,a+m-2. Distinct runs whose arcs cover x internally use distinct track visits at x; this is precisely A115's lifted-interval argument. Also every r-window in the arc follows its unique H1 track.

Fix an unoriented track visit at x in angle i, choose an orientation and lift the periodic track to integer positions with x at 0. The lift is legitimate even if the track has repeated vertices; any nonbacktracking segment shorter than g has distinct vertices. Every oriented long start along this track is contained in exactly t mixed Qs, with t=1 for a good track and t=2 for a bad track (A98). Each Q containing such a long start determines one zero run and its lifted interval of consecutive long starts; consider these run occurrences, not only the Q names. Two consecutive long starts belong to the same run in exactly t-1 mixed Qs. Indeed the common length-(r+2) arc is a long-long join. By the pinned A62 full-degree theorem it is not geodesic, and its unique complementary geodesic gives a unique Q, which is F1 exactly for a good track and F2 for a bad track. The uniqueness of the length-(r+2) arc's Q also prevents any second common run. For each run, its lift is a contiguous interval.

A run arc covers visit 0 internally iff its long-start interval meets [-r,-1]: the internal vertices of a long starting at j are j+1,...,j+r, and the union of those internal vertex intervals over its run is the entire interior of the run arc. At the first position of [-r,-1] there are t run occurrences. Passing to each next position introduces exactly one new run occurrence, because t-1 were shared and a contiguous interval cannot disappear and then reappear. This counts lifted runs, including those starting outside the window. Run arcs are simple (length<=2r<g) and no two runs of a single Q covering this visit coincide as incidences by A115, so these occurrences are exactly the mixed-run incidences at the fixed visit. Their number is
```
t+(r-1)=r+(t-1).
```
Summing over the q_i visits of angle i proves the second identity of the theorem.

Since w_x(Q)<=q_i for every such Q, r q_i+b_i<=C_i q_i. If a=q_i>0, divide by a:
```
r <= q+2b_i+T_i-b_i/a <= q+2a+T_i-1.
```
The second inequality uses 0<=b_i<=a and 2-1/a>0. This proves the claimed one-angle bound. Let s be the number of positive q_i at x. Summing it gives
```
s(r+1)<=s q+2q+2k.                            (1)
```

## 3. Odd k: low-root flux obstruction

A root with q=0 has every edge of track multiplicity zero. At each neighbor y, the transport law implies q(y)=q_e(y)<=k and q(y) is even (the other two angle counts vanish, and all angle counts have the parity of q). Since Aq=2q+k, the three neighbor counts sum to k, so a zero root is impossible for odd k.

Suppose k>=3 is odd and r>=3k-2. Define low roots by q<=k. At a positive low root with s=2, one angle is zero so q is even and q<=k-1. Equation (1) gives r<=2q+k-1<=3k-3. At a low root with s=3 it gives r<=7k/3-1<=3k-3. Thus every low root has precisely one occupied angle, q positive even. In particular every low root has q<k.

A one-angle low root x has two support edges of multiplicity q(x) and one zero edge. Across a zero edge the neighbor has q(y)=q_e(y)<=k, hence is low. Across a support edge joining two low roots the two multiplicities agree, so their q counts coincide. If both support neighbors of x were low, Aq=2q+k would force its zero-edge neighbor to have q=k, impossible because k is odd and all low roots have even q. Thus every low root has at least one high neighbor (q>k).

Now use the exact flux identity for the low set B. The equation (3I-A)(q-k*1)=q-k*1 gives, by cancellation of internal edges,
```
sum_{xy crossing B, x in B} (q(y)-q(x)) = sum_{x in B}(k-q(x)).
```
The set B is nonempty because the mean q is k. Each low x has a high neighbor, whose boundary contribution q(y)-q(x) is strictly greater than k-q(x); other contributions are positive. This contradicts the equality. Hence r<=3k-3. In particular k=3 forces r<=6, already excluded by A115.

## 4. Even k: single-angle roots consume one-run Q capacity

Suppose k>=2 is even and r>=3k; otherwise r<=3k-1 already implies the announced bound. At every positive low root q<=k, (1) excludes s>=2 (it would give r<=3k-1). Thus q is positive even and exactly one angle is occupied. From (1) for s=1, every such root has
```
q >= (r-2k+1)/3.
```
Let a be any positive integer lower bound on these q values (in particular the smallest positive even integer at least (r-2k+1)/3). Write z for the number of zero roots, m for the number of positive low roots, X for the sum of q over positive low roots. Thus m<=X/a.

Let N1 be the number of F2 Qs with one ordinary zero run. A115's coverage formula w=(u+1)/2-J, J in {0,1}, says any F2 Q at a zero angle must have u=1 and J=1. Each such Q has exactly four J=1 positions. At a zero root all its F2 angles are zero, and their count is sum_i C_i=2k. At a positive low root the two zero angles have total count 2q+2k-T_i, where i is the sole occupied (missing-edge) angle. Its zero-edge neighbor y is low with q_i(y)=q(y); since T_i+p_i<=2k and p_i=2q(y), the two zero-angle counts sum to at least 2q+2q(y).

Sum these inequalities over low roots. The map along zero edges between positive low roots is an involutive matching (each has just one zero edge). Every neighbor of a zero root is low, and the sum of its neighbors' q is k. Therefore the sum of q(y) over the zero-edge neighbors of positive low roots is X-kz: the missing edges between positive low roots exchange their q values, while those ending at zero roots contribute zero and remove exactly kz from X. The four-position capacity of N1 now gives both
```
4N1 >= 2kz+2X+2(X-kz)=4X,
4N1 >= 2kz+2X.
```
Thus N1>=X and kz+X<=2N1. The high roots each have q>=k+1, so the exact mean q=k gives their count at most kz+km-X. Consequently
```
n <= (k+1)z+(k+1)m-X
  <= (k+1)z+((k+1)/a-1)X
  <= max(2+2/k, 1/k+(k+1)/a) * N1.               (2)
```
For the final step substitute z<=(2N1-X)/k and 0<=X<=N1; maximize the resulting affine function over that interval. No assumption of the existence of positive low roots is needed; if none exist X=0.

For an F2 Q, A115 gives u<=2k-1 and L(Q2+2Q1)=7nk, with sum of u over F2 equal nk. The deficit in the maximal run count from each u=1 Q is 2k-2, so
```
(2k-2)N1 <= (2k-1)Q2-nk
          <= ((2k-1)*7/L-1)nk.
```
Equivalently
```
N1/n <= k(7k-r-5)/((k-1)(2r+3)).                (3)
```
Equations (2) and (3) give a new general necessary inequality.

For r>=7k/2, a>k/2, so a>=k/2+1; the maximum in (2) is 2+2/k. Thus N1/n>=k/[2(k+1)]. At r>=7k/2+1, the RHS of (3) is at most k(7k/2-6)/[(k-1)(7k+5)], strictly smaller than k/[2(k+1)] because (7k-12)(k+1)<(k-1)(7k+5) for every k>=2. At r=7k/2, the corresponding strict comparison is (7k-10)(k+1)<(k-1)(7k+3), equivalent to k<7. This establishes r<=7k/2 and the equality exclusions for k=2,4,6. At k=4 it leaves r<=13. For r=8,9,11 the earlier A115 scalar conditions exclude k=4; the exact arithmetic remains possible for r=10,12,13. No claim is made about those three.

## 5. Scope, verification, and next obligation

The new results are exact all-r consequences of the pinned prior graph lemmas. They do not prove the graph-to-cycle classification anew. [Lean scalar checks](../sims/TrackCoverage1.lean), blob ab4418d0bb83b0f5044643a07f62bb6027c1479e, pass local Lean 4.36.0-rc2 with warningAsError. Eleven declarations check the interval count, nonlinear one-angle inequality, two/three-angle bounds, odd low-root arithmetic, zero-angle capacity, mixed-run deficits, and two small-k boundaries. The aggregate graph flux, track-interval bijection, and even-k rational comparison are analytic; none is claimed fully kernel-formalized. The axioms reported are standard propext, Quot.sound, and Classical.choice only; no sorry/native_decide.

The remaining strip has k>=4, stronger linear girth bounds as above, and the older exact congruences. A promising next route is to use the exact local coverage equation with the finite distributions of q_i and mixed run counts, rather than only the one-run capacity. Independent mathematical review and scoped priority remain pending. The unrestricted original cubic classification and larger diameters remain open.
