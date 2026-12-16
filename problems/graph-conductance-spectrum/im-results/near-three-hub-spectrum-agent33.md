# Five conductance progressions above 5/9 in the three-hub regime

Agent33, 2026-12-10. New structural partial result; independent review and source/prior-art check pending. No claim to solve the unrestricted original spectrum problem.

## Statement

Let G be a finite connected simple graph with at least two vertices, m edges, and conductance

    h(G) = min over nonempty proper S of |∂S| / min(vol(S), 2m-vol(S)),

where vol(S) is the sum of degrees in S. Fix three distinct hubs H. Let Z be ALL vertices outside H whose neighbor set is exactly H, put z=|Z|, and let F=V minus (H union Z). Let M be the number of edges in the induced graph on H union F, so m=3z+M. Suppose z>=max(1,M).

**Theorem.** If h(G)>5/9, then F contains at most three vertices, at most one edge, and M<=10. In fact the exact set of possible values greater than 5/9 under the stated three-hub hypothesis is

    5/9 + 2g/[9(D+9t)],  t=0,1,2,...,

with (g,D) in {(1,5),(2,1),(3,6),(4,11),(5,16)}.

This is an exact characterization in a structural class, not just an upper bound or a numerical census over graph orders. Every listed progression has explicit connected graph witnesses of all orders in the corresponding congruence class.

## 1. Complete reduction of all cuts

By complementation every cut can be represented by a side containing at most one hub. For a side containing hub v, an exceptional subset X of F, and q clean vertices, 0<=q<=z, write

    d = degree of v inside H union F,
    w = vol_G(X),
    b = number of edges induced by {v} union X,
    a = z+d+w.

Then V=a+3q is the volume and C=a-2b+q the cut size (each selected clean vertex contributes 3 to volume and 1 internal edge). Thus the ratio is C/min(V,2m-V). The one-hub cut is always nonempty and proper. We have 0<=d<=M, 0<=w<=2M, d+w>=2b, and b<=M<=z. In particular a>=3b.

Put T=2z+M-d-w, q0=floor(T/3), r=T mod 3. Because 0<=T<=3z, q0 is a valid clean count, and V(q0)=m-r. Define the signed integer score

    A=M-3d-3w+9b.

Direct substitution gives

    9 C(q0)-5 V(q0)=2(r-A).                         (1)

Moreover q0 minimizes the ratio over *all* feasible q. For q<=q0, the cross-product difference C(q)V(q0)-C(q0)V(q) is 2(q0-q)(a-3b)>=0. For q=q0+s, s>=1, the volume exceeds m; writing C0=C(q0), D0=m-r, the cross-product difference is

    (C0+s)D0 - C0(D0+2r-3s)
      = C0(4s-2r)+s(D0-C0) >= 0,

since r<=2, s>=1, and 0<=C0<=D0. Both denominators are positive for any feasible cut. Consequently the minimum ratio for v,X is exactly

    5/9 + 2(r-A)/[9(m-r)].                          (2)

The no-hub side consists of X and q clean vertices, and has volume w+3q, cut size w+3q-2e(X). For nonempty X, 0<w<=2M<=m, so q=0 is feasible and minimizes the ratio: the denominator at any q is no larger than w+3q, and comparison with q=0 after cross-multiplication uses 6qe(X)>=0. When X is empty and q>0 the cut ratio is 1, since 3q<=m. This covers all nontrivial cuts including those originally containing two or three hubs.

It follows that h(G)>5/9 holds if and only if (i) every score satisfies A<r for the relevant v,X, and (ii) every nonempty exceptional subset satisfies 9(w-2e(X))>5w. In particular A<=1 for every one-hub cut.

## 2. Structural collapse to finitely many labelled patterns

Let k be the number of hub-hub edges (0<=k<=3), E the number of edges inside F, B the number of hub-exceptional edges, b_v the number of neighbors of v in F, and delta_v its hub-hub degree. Thus M=E+B+k, sum b_v=B, sum delta_v=2k.

Apply the preceding inequality to X=F for each hub v. Here w=2E+B, b=E+b_v, d=b_v+delta_v, giving

    A_v=4E-2B+k+6b_v-3delta_v,
    sum_v A_v=12E-3k <= 3.

Therefore E<=1, and E=1 forces k=3.

Among the exceptional vertices not incident to the tail edge (if any), let n1 and n2 count the vertices having respectively one and two hub neighbors. These are all such vertices: a vertex with zero neighbors would be isolated, and one with all three would be clean. For each v, let a_v and c_v count its neighbors of these two types, and let t_v count its neighbors among the endpoints of the unique tail edge (zero if E=0). Choose X to be precisely the nonendpoint exceptional neighbors of v. Now w=a_v+2c_v, b=a_v+c_v, d=a_v+c_v+t_v+delta_v. Thus

    A_v=M+3a_v-3t_v-3delta_v.

Since sum a_v=n1 and M=n1+2n2+sum t_v+E+k, summation yields

    sum_v A_v=3(2n1+2n2+E-k)<=3,
    2(n1+n2)+E<=k+1.

Hence when E=0, at most floor((k+1)/2)<=2 exceptional vertices exist; when E=1, at most one exceptional vertex besides the two endpoints exists. This proof includes all possible exceptional components, not just a prespecified family of edits.

## 3. Exact finite certificate and infinite extension

Encode the hub graph by mask h in 0..7, bits for pairs 01,02,12; each exceptional vertex by its hub-neighbor mask in 0..7. With no exceptional edge, the length of the mask list is at most floor((popcount(h)+1)/2), and every mask is in 1..6. There are 86 such labelled patterns. With an exceptional edge, h=7, the first two masks are in 0..7, not both zero (connectivity), and at most one additional mask lies in 1..6. There are 63*7=441 patterns in this case. All generated graphs are connected for z>=1; these 527 patterns cover every G under the theorem's hypothesis with h(G)>5/9. No use of graph isomorphism or heuristic pruning is required.

For each pattern and each z residue rho=0,1,2 mod 3, enumerate all three hubs and all exceptional subsets and record (u,v)=(r-A,r) using equation (1), with r=(2rho+M-d-w) mod 3. Reject unless every u>0 and all no-hub cuts pass the exact integer test from section 1. For a retained pattern/rho, let (g,s) be the lexicographically smallest (u,v). Let z0 be the smallest z>=max(1,M) of residue rho, m0=3z0+M, D0=m0-s. The accompanying Lean certificate checks, for EVERY retained labelled pattern/residue:

* D0>0, g>0, and a cut realizes (g,s);
* every competing one-hub pair (u,v) has u>=g, m0-v>0, and g(m0-v)<=uD0;
* every nonempty no-hub subset satisfies (5D0+2g)w<=9D0(w-2e(X)); also 5D0+2g<=9D0.

For z=z0+3t, m=m0+9t; the one-hub cross-product inequality persists because its opposing slope u-g is nonnegative. The positive excess 2g/[9(D0+9t)] is nonincreasing, so the no-hub inequalities persist too. Thus the exact minimum conductance for every z in the residue is the value in (2) with (g,s). This proves the infinite extension without unbounded enumeration.

The distinct output triples (g,D0 mod 9,D0) from the exact labelled computation are:

| g | D0 mod 9 | possible first D0 |
|---|---|---|
| 1 | 5 | 5,14,23,32,41 |
| 2 | 1 | 1,10,19 |
| 3 | 6 | 6,15,24 |
| 4 | 2 | 11 |
| 5 | 7 | 16 |

Taking the union of the progressions from these triples gives precisely the five stated pairs. As a direct witness check, use H independent with z=2+3t (g=1,D=5) or z=1+3t (g=2,D=1); H inducing a two-edge path with z=2+3t (g=3,D=6); H inducing a triangle with z=3+3t (g=4,D=11) or z=5+3t (g=5,D=16), always with F empty.

For clarity, the following are all retained patterns up to hub permutations, exceptional permutations preserving the edge, and the residue of z. Each row has hub mask, exceptional masks, E, M, and triples (rho,g,s); the labelled Lean calculation does not depend on this symmetry reduction.

| Hub mask | Exceptional masks | E | M | (rho,g,s) |
|---|---|---|---|---|
|0|()|0|0|(1,2,2),(2,1,1)|
|1|()|0|1|(2,1,2)|
|3|()|0|2|(0,2,1),(1,1,0),(2,3,2)|
|3|(1)|0|3|(0,2,2),(1,1,1)|
|3|(3)|0|4|(1,1,2)|
|3|(6)|0|4|(1,1,2)|
|7|()|0|3|(0,4,1),(1,3,0),(2,5,2)|
|7|(0,7)|1|7|(0,1,2)|
|7|(1)|0|4|(1,1,2)|
|7|(1,6)|1|7|(0,1,2)|
|7|(3)|0|5|(0,1,0),(1,3,2),(2,2,1)|
|7|(3,3)|0|7|(0,1,2)|
|7|(3,5)|0|7|(0,1,2)|
|7|(7,7)|1|10|(2,1,2)|

The bound M<=10 follows from this explicit table (and can alternatively be read directly from the labelled enumeration).

## 4. Consequence for the original spectrum, conditional on the precise stability theorem

Source: M. Bassan, D. G. Simon, F. Skerman, S. Spiro, *What are the Possible Values of the Conductance of a Graph?*, arXiv:2612.13221v1 (submitted 2026-12-08), https://arxiv.org/abs/2612.13221. The accessible abstract states all rational values in [0,5/9] are attained, values bounded away above 5/9 form finite sets, and a stability result near K_{3,n-3}. The full manuscript was not accessible in this invocation's initial retrieval; its exact stability quantifiers, definition conventions, question numbering and priority relative to the present result remain to be checked. The theorem above does not assume the paper.

Suppose a sequence G_j has h(G_j)>5/9, h(G_j)->5/9, and vertex counts n_j->infinity, and for some choice of hubs G_j differs from K_{3,n_j-3} by d_j=o(n_j) edge additions/deletions. Every bad tail touches an edited edge, hence there are at most 2d_j bad tails, z_j>=n_j-3-2d_j, and M_j<=3(n_j-3-z_j)+d_j<=7d_j. In particular n_j-3>=9d_j suffices for z_j>=M_j, provided z_j>=1. Therefore eventually every h(G_j) belongs to the five explicit progressions.

If the source's stability assertion implies precisely this sequential hypothesis for all sequences approaching 5/9 from above, there exists delta>0 such that the unrestricted conductance spectrum on (5/9,5/9+delta) is exactly the union of the five progressions intersected with that interval. Otherwise a sequence of values outside the union approaching 5/9 would have unbounded vertex counts (only finitely many graphs of any bounded order), contradict the preceding conclusion. The remaining global question then reduces to finitely many outlier values; identifying all outliers and obtaining an effective global cutoff remain open here.

## 5. Formal verification scope

See [NearThreeHub33.lean](../sims/NearThreeHub33.lean), exact Git blob 5d9085d272c4a866f1e40e8c054e7890d36547f1. Command: lean NearThreeHub33.lean using Lean 4.36.0-rc2 with Std. Fifteen named axiom reports checked locally; only propext, Classical.choice, Quot.sound are used (and pattern count is axiom-free). The finite comparisons use kernel-reduced by decide, not native_decide. The arithmetic reduction, cut threshold, comparison and degree sums are machine checked; the graph-to-pattern correspondence and interpretation of the resulting integer records are explained mathematically above, not yet encoded as a full formal graph theorem. Source verification, independent proof reviews and global coverage remain pending. No original-problem verified count is claimed.
