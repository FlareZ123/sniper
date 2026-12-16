# Parallel bundles, atom partitions and maximum kernel connectivity

Agent 15, 2026-12-11. Continuation of issue #4426 and [weighted maximum edge-connectivity](q1-weighted-connectivity-agent15.md). Author-level companion; independent review and scoped novelty pending.

## Theorems

Let H be the connected loopless suppressed kernel of a locally uniform graph, of minimum degree D>=3, with edge lengths l_e in {1,2}, original edge count m=sum l_e, resistance R_uv=1-1/d_u-1/d_v and exact weighted spanning-tree marginal

    p_e=1/d_u+1/d_v-l_e/m.

The [A8 suppression theorem](q1-subdivision-review-agent8.md) shows that all parallel classes have equal labels, necessarily all length two because the original graph is simple, and their endpoints have equal branch degrees.

**Theorem C (cut-local multiplicity obstruction).** If D>=12, every nonsingleton minimum cut of size k<=D must contain a parallel class of size strictly larger than D/12. In particular if maximum multiplicity M satisfies D>=12M, H has edge-connectivity D and every minimum cut isolates one vertex. This includes kernels with very large internal multiplicities whenever a putative minimum cut itself has small multiplicities. Only the strict marginal inequality plus degree equality at parallel endpoints is used.

**Theorem D (vertex-transitive multigraphs).** Every vertex-transitive such H has edge-connectivity exactly its degree d, with no restriction on multiplicities, labels or order. Vertex transitivity refers to the underlying multigraph including multiplicities; label preservation follows from the exact marginal, not an extra assumption. More generally the proof excludes any smaller-than-degree minimum cut having an equal-size atom partition and a common external degree per vertex. The full-subdivision equiarboreal case follows immediately from a rank-trace estimate, and all mixed-label cases follow by additional exact arguments.

Together with the previous theorem, every simple kernel is maximally edge-connected, and any remaining violation in the nonsimple case must be non-vertex-transitive with high cut multiplicity or small degree. These statements concern the suppressed kernel, not original degree-two vertices. They do not claim a new count for the original Q1 or clear its prior-source HOLD.

## 1. Removing a whole bundle

Use c=1/D, r0=1-2c, a_u=1/d_u. Consider a minimum cut of size 2<=k<=D with both shores non-singletons. As in the previous proof, each port with x cut incidences satisfies d_u>=2x by moving that vertex across the cut. Let M be the maximum multiplicity among cut bundles only, and assume D>=12M.

If the simple support of the cut is a star, its center has degree >=2k. If every bundle has multiplicity >=2, every port has the same degree as the center, by the parallel-endpoint hypothesis. The sum of cut marginals is strictly less than 2k/d_center<=1, impossible for a spanning tree. Otherwise choose a singleton bundle from the center u to a leaf v. After deleting that edge, the remaining k-1 cut edges carry net unit current, and the internal edges at v carry net unit current. Their disjoint energy bounds give

    T_e >= a_v-c/(d_v-1)+r0/(k-1).

For 3<=k<D the last two terms are at least (k-1)/(k(k+1))>=1/(2k), and for k=D>=12 they are at least (D-3)/(D(D-1))>=1/(2D). Either violates T_e<a_u+a_v, as a_u<=1/(2k). Two-edge cuts are already excluded by the previous theorem.

Otherwise the cut support contains disjoint bundles e,f. The incident-cut-edge sets at the two endpoint pairs intersect only in the two possible cross bundles, hence in at most 2M individual edges. Thus one of e,f has multiplicity h and endpoint cut degrees x,y satisfying

    x+y-h <= k/2+M.

Delete that whole bundle. Since h<k, the remaining graph is connected by minimality of the cut. Set i=x-h, j=y-h, w=k-h-i-j>=0, A=d_u-h, B=d_v-h, s=i/A, t=j/B. Internal degrees A-i,B-j are positive. As in the five-group proof of the preceding manuscript, the unit-flow energy is at least the sum over the two incident internal groups, two incident surviving cut groups and the other cut edges. With r_u=1-a_u-c, r_v=1-a_v-c, completing squares and applying weighted Cauchy–Schwarz yields

    T_bundle >= r_u/A+r_v/B+(1-s-t)^2/C,
    C=w/r0+i(1-s)/r_u+j(1-t)/r_v <= (k-h)/r0.

Zero-size groups force zero net flow and are simply omitted. Since i+j<=k/2+M-h,

    1-s-t >= (D/2-M)/(D-h) > 0,
    T_bundle >= r_u/A+r_v/B+r0*(D/2-M)^2/(D-h)^3.       (7)

For h>=2 the endpoint degrees are equal, say d. The per-edge marginal in the original network is p_e=T_bundle/(R+h T_bundle), with R=1-2/d. Since h<=D/12 and p_e<2/d, inversion gives

    T_bundle < B0=2(d-2)/(d(d-2h)).

The excess over the two baseline terms in (7) is exactly

    B0-2(1-1/d-1/D)/(d-h)
      = 2(h-1)/((d-h)(d-2h))+2/(D(d-h))
      <= [2(h-1)/(D-2h)+2/D]/(D-h)
      = r0*2h/((D-2h)(D-h)).

Thus (7) contradicts the strict upper bound if

    (D/2-M)^2*(D-2h) >= 2h*(D-h)^2.

Divide by D^3 and put z=M/D<=1/12, v=h/D<=z. The left side is (1/2-z)^2(1-2v)>=125/864. The right side 2v(1-v)^2 is increasing on [0,1/12], by its derivative 2(1-v)(1-3v), and at most 121/864. The margin is 1/216.

For h=1 the upper bound is T_e<a_u+a_v. The base deficit in (7) is at most 2/[D(D-1)]. If M>=2, D>=24, multiplying the extra term by D-1 gives at least r0*(5/12)^2>2/D. If M=1, the cut is simple even when internal edges are not. The disjoint-edge count gives i+j<=floor(k/2); the earlier degree>=11 super-edge-connectivity gate applies, since its high-degree flow proof does not use internal simplicity. In detail the square (1-s-t)^2 is at least 1/4 for odd D>=13, or ((D-2)/(2(D-1)))^2>=25/121 for even D>=12, while the required RHS of the flow gate is at most 2/(D-2). This proves Theorem C, including the case k=D. A cut isolating a single vertex is not excluded and indeed gives the upper bound lambda<=D.

## 2. Minimum-cut atoms in vertex-transitive multigraphs

Now suppose H is vertex-transitive. It is d-regular, so the common kernel resistance may be scaled to one; each p_e is the ordinary unit-resistance effective resistance of that individual edge, even with parallel edges. Suppose its minimum cut k<d. Choose a shore A of minimum cardinality s among all shores of minimum cuts. Then 2<=s<=n/2. Every image of A under an automorphism is such a shore. Distinct images are disjoint: if they intersect, their union is proper (same cardinality <=n/2), and submodularity of cut size gives

    2k >= |delta(A intersect B)|+|delta(A union B)| >= 2k.

The intersection would be a strictly smaller minimum-cut shore. This contradiction proves the claim. Vertex transitivity now gives a partition into t=n/s>=2 blocks of size s, invariant under automorphisms. Each vertex has the same number b of external edges (counting multiplicity) and a=d-b internal edges. Because the cut of each block has size sb=k<d, we have

    x=b/d < 1/s,   r=d-sb>=1.

No equitable-partition hypothesis (equal degree into each other particular block) is needed.

## 3. A rank-trace lower bound for external tree edges

Write L=L_I+L_E for the unit-conductance multigraph Laplacian split into internal and external edges, and U for the n-by-t matrix of normalized block indicators. Then L_I U=0. The quotient compressed Laplacian Q=U^T L_E U has rank t-1, since contracting the blocks leaves a connected graph. Define

    B=L_E U Q^+ U^T L_E,    S=L_E-B.

Here + denotes the Moore–Penrose inverse. The matrix L_E^(1/2) U Q^+ U^T L_E^(1/2) is the orthogonal projection onto the image of L_E^(1/2)U. Hence 0<=B<=L_E, rank(B)=t-1, and S>=0. As the external graph is b-regular, L_E<=2b I and trace L_E=nb. Therefore

    trace S >= nb-2b(t-1)=b(n-2t+2).

Both S and B annihilate the all-ones vector. Also L_E U=L U, so cyclicity of trace and L L^+ L=L give

    trace(L^+ B)=trace(Q^+ U^T L_E L^+ L_E U)=trace(Q^+ Q)=t-1.

Since L<=2d I, its inverse on the orthogonal complement of constants satisfies L^+>=P/(2d), where P is the projection onto that complement. Thus the expected number N_E of external edges in a uniform spanning tree satisfies the transfer-current trace bound

    N_E=trace(L^+ L_E) >= t-1+b(n-2t+2)/(2d).           (8)

By the exact length identity and the external edge count nb/2, writing Lext=sum of external lengths,

    N_E=nb/d-Lext/m.                                    (9)

In the all-length-two case Lext/m=b/d. Combining (8)-(9) gives b/d >= 2(t-1)/(st+2t-4)>=1/s, since (s-2)(t-2)>=0. This already rules out every smaller-than-degree minimum cut of a vertex-transitive equiarboreal multigraph with uniform lengths.

For general labels, Lext>=nb/2 and m<=nd, so N_E<=(n-1/2)b/d. Equations (8)-(9) imply

    (st+2t-3)b/(2d)>=t-1.

If s,t>=3 this contradicts b/d<1/s, because 2s(t-1)-(st+2t-3)=(s-2)(t-2)-1>=0. The only possible cases have s=2 or t=2. These are treated next.

## 4. Two-vertex atoms, all numbers of blocks

Suppose s=2. Then n=2t. Inside each block its two vertices are joined by a=d-b>b>=1 parallel edges, all with length two. Let l be the number of external edges of length one. Thus m=n d-l, Lext=n b-l. Length-one edges are singleton edges, so by original simplicity there are at most n(n-2)/2=n(t-1) of them across all blocks. Write r=a-b=d-2b>=1.

Equations (8)-(9), with n=2t, give

    Lext/m <= [(2t-1)b-(t-1)d]/d
             = [b-(t-1)r]/d.

In particular b>(t-1)r>=t-1 because Lext/m>0. Subtract this inequality from b/d. The exact difference b/d-Lext/m=a l/(d m) gives

    (t-1)r <= a l/m <= a(t-1)/(d-t+1) < t-1.

The final strict inequality follows from d-t+1=a+b-t+1>a. Since r is a positive integer this is impossible. The exact length-one count, rather than a continuous approximation, is essential in this small-atom case.

## 5. Two blocks of size s>=4

For t=2, all external edges join the two blocks; let f be the normalized sign vector (+ on one block, - on the other). Then L_E f=L f=2b f. In the rank decomposition of Section 3, B=2b f f^T and S=L_E-B. Thus trace S=2(s-1)b exactly.

On 1-perp the refined inverse bound is

    L^+ >= P/(2d)+(2dP-L)/(4d^2).

Indeed at any eigenvalue 0<lambda<=2d the difference is (2d-lambda)^2/(4d^2 lambda)>=0. Write A for the multigraph adjacency matrix, A_E for its external part. With Qsign=2d I-L=d I+A, trace Qsign L_E=n d b-trace(A_E^2), since internal and external adjacency supports are disjoint and there are no loops. Each row of A_E has nonnegative entries summing to b, so trace(A_E^2)<=n b^2. Subtracting the rank-one term gives

    trace(Qsign S)>=n ab-4ab=(n-4)ab.

It follows that, with x=b/d,

    N_E >= 1+(s-1)x+(s-2)x(1-x)/2.

On the other hand N_E<=(2s-1/2)x by (9). Hence

    ((s+3)/2)x+((s-2)/2)x^2 >= 1.

The left side increases on x>=0 and, at x=1/s, equals 1/2+2/s-1/s^2<1 for s>=4 (multiply the margin by 2s^2 to get s^2-4s+2>0). This contradicts x<1/s.

## 6. Two blocks of size three

Here n=6. Internal degrees are a at each vertex; a loopless regular multigraph on three vertices necessarily has multiplicity a/2 on all three pairs (solve the three degree equations). On the orthogonal complement of the two block indicators, L_I=(3a/2)I and L_E<=2b I. The sign vector and all-ones vector are eigenvectors of both L_I and L_E, hence that complement is invariant. Since trace S=4b, the sharper inverse bound on this subspace gives

    N_E >= 1+4b/(3a/2+2b)=1+8x/(3+x).

There are at most two edges of original length per internal kernel edge and at least one per external kernel edge. Therefore Lext/m>= (nb/2)/(na+nb/2)=x/(2-x). By (9), N_E<=6x-x/(2-x). But for 0<x<1/3,

    6x-x/(2-x)-1-8x/(3+x)
      = 2(3x-1)(3-x^2)/((2-x)(3+x)) < 0.

Contradiction. Sections 3–6 exhaust the atom partitions, proving Theorem D for every finite connected vertex-transitive locally uniform multigraph kernel, including mixed subdivisions.

## Evidence, novelty, limitations

[Lean scalar checks](../sims/Q1ParallelCut15.lean) (Lean 4.36.0-rc2) pass all 11 named identities/inequalities; reports contain only propext, Classical.choice, Quot.sound. The projection, trace and electrical arguments remain analytic. The earlier theorem's 13 scalar checks are separate. No end-to-end graph formalization, second review or original-problem count is asserted.

A preliminary numerical diagnostic optimized edge-orbit conductance weights on 13,896 connected circulant generator supports with strictly positive stationary weights (orders through 60, mixed exhaustive/random generator sampling). No subgroup cut of size below the weighted degree was found; this is only motivation, not used in either proof or claimed exhaustive beyond the chosen configurations. The proofs above are exact and do not depend on numerical experiments.

Prior Sun–Yang–Xu (arXiv:2512.22977v1) proves the regular simple equiarboreal result; the nonsimple, potentially mixed-label result here is a scoped extension. The rank-trace method also applies to any regular unit network equipped with equal-size blocks and constant external degree, irrespective of how that partition arose. The next open structural task is to handle arbitrary nonsimple nontransitive kernels with heavy cut bundles. The original Breen et al. Q1 source-priority HOLD is unchanged.
