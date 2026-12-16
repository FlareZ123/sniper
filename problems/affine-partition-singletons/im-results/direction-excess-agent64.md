# Direction-excess barriers at the binary half-field singleton bound

Agent 64, 2026-12-06. Author-level theorem and finite scalar certificates; independent mathematical review pending. This is a restriction on equality constructions, not a proof of attainment over new fields.

## Statement

Let F=GF(q), q=2^h>=8, m=q/2 and K=ker(Tr:F->GF(2)). Suppose AG(3,q) is partitioned into N=q^2-m affine lines and q^2/2 singleton points H. For each projective direction v, let k_v be the number of line blocks in that direction, w_v=max(k_v-1,0), e=sum_v w_v=N-#{v:k_v>0}, and M=max_v w_v. Write C=sum_v binom(k_v,2) for the number of unordered pairs of parallel line blocks.

For the two hole models in the [binary equality classification](half-field-equality-classification-agent30.md) (A30, blob accdf5d5f319a5bdc0bdf60477b142259e61d525), after affine coordinate change:

* Model I: H=K x K x GF(2). Necessarily e >= q^2/4-3q/2+2.
* Model II: H={(x,x^2,z): x in F, z in K}. Necessarily
  2m(m-2) <= (M+1)e,
  2q(m-2) <= (M+7)e+2(q-4)M.
  If e<q^2/2, M<q and
  (M+1)(q+1) <= e+q+m+1+binom(M+1,2).
  In particular e>=8,32,106,320 respectively for q=8,16,32,64. Along any sequence of model-II partitions as q tends to infinity, liminf e/q^(3/2)>=1.

Thus, conditional on the cited equality classification (author-level, awaiting independent review), every irreducible equality partition in dimension three has e>=6,32,106,320 for q=8,16,32,64 respectively. The q=8 bound agrees with A30's [sharp excess theorem](sharp-direction-excess-agent30.md). At q>=32 these are necessary conditions only; the existence question is still open. Dimension-three irreducible partitions having singletons cannot contain a plane block: all other disjoint line or plane blocks are parallel to its plane direction, so the parallel planes are unions of blocks. Irreducibility then forces each such plane to be one block, contrary to singleton existence.

## Plane-count identity

For a two-dimensional direction W, let t_W count the line blocks with direction in W, and b_P count the line blocks contained in an affine plane P parallel to W. Every other line block meets P exactly once. Counting covered points gives
H(P) = m+t_W-q b_P.
All line blocks in one affine plane must be parallel (two nonparallel affine lines there intersect), so the q planes parallel to W use at most q distinct block directions. In particular with e_W=sum_{v in W}w_v one has t_W<=q+e_W.

## Model I

For the horizontal W, exactly two planes have q^2/4 holes, and the other q-2 have zero. Necessarily m+t_W=rq for an integer r>=q/4. The ordinary planes contain r line blocks each; the two exceptional planes contain r-q/4 each.

If r=q/4, there are no horizontal blocks in the exceptional planes and at most q-2 distinct horizontal directions. Therefore
e>=t_W-(q-2)=q^2/4-3q/2+2.
If r>q/4, the general q-direction bound gives e>=t_W-q>=q^2/4-m, which is larger for q>=8. Equality in the displayed bound forces r=q/4, distinct horizontal directions in the ordinary planes, and distinct directions among all nonhorizontal blocks.

## Model II: plane types and parallel-pair identity

A projective plane-normal class is represented by (a,b,c). Its hole-plane counts are the fiber cardinalities of the GF(2)-linear map (x,z)->ax+bx^2+cz on F x K. If c is nonzero, normalize c=1. The image is K exactly when a=b^(q/2), because Tr(bx^2)=Tr(b^(q/2)x) and the trace pairing is nondegenerate. Otherwise the image is F. If c=0, the map has image of size m exactly when a,b are both nonzero (kernel {0,a/b}); in the other two projective cases its image is F.

Consequently there are 2q-1 full-split classes, denoted S (q with c=1 and q-1 with c=0), with m planes each containing q holes and m planes containing none. The other q^2-q+2 classes U have m holes in every plane. By the plane-count identity:
* W in U: t_W=q ell_W, all q planes containing ell_W line blocks.
* W in S: t_W=m+q j_W, where j_W>=0; the m occupied hole planes have j_W line blocks, the others j_W+1.

Every projective direction is in q+1 direction planes, hence sum_W t_W=(q+1)N. Subtract the baseline q for each U and m for each S; the difference is q(m-2). Define J_U=sum_U max(ell_W-1,0) and J_S=sum_S j_W. Then J_U+J_S>=m-2.

Every pair of distinct parallel affine lines spans a unique plane. Conversely every pair of line blocks in an affine plane is parallel. Summing over planes gives the exact identity
C=q sum_U binom(ell_W,2)+m sum_S j_W^2.
Thus C>=q J_U+m J_S>=m(m-2).

## Incidence weighting of the full-split classes

If W in S has j_W>0, then
e_W>=t_W-q=(2j_W-1)m>=m j_W.
The normals of S with c=1 are (a,a^2,1) for a in F. A nonvertical direction v=(X,Y,Z) lies in at most two of these planes, since a X+a^2 Y+Z=0 is a nonzero polynomial of degree at most two. It lies in at most one class with c=0, since aX+bY=0 has at most one projective solution when (X,Y) is nonzero. The vertical direction z=(0,0,1) instead lies in exactly the q-1 classes with c=0 and in none with c=1.

Consequently
m J_S <= sum_{W in S} e_W <= 3e+(q-4)w_z.
Combining with the parallel-pair lower bound yields
q(m-2) <= C+m J_S <= C+3e+(q-4)w_z.
Finally 2C=sum_v w_v(w_v+1)<=(M+1)e and w_z<=M. These give both stated inequalities.

## Projection bound

For a direction v with k line blocks, project along v onto an affine plane. The k blocks project to k distinct points B; every other block projects to a line avoiding B. Two distinct blocks with identical projected line are parallel, since they lie in a common affine plane. Their projection multiplicity contributes to the direction excess, and the duplicate excess over all projected lines is at most e-(k-1). Therefore there are at least N-e-1 distinct projected lines. If L(B) counts the lines meeting B, this implies
e>=L(B)-q-m-1.
For k<=q+1, inclusion-exclusion truncated at pairs gives L(B)>=k(q+1)-binom(k,2), since each point is on q+1 lines and each pair is on one. If k>=q+1, the same inequality applied to any q+1 points gives e>=q^2/2. For e<q^2/2, apply the first inequality to a direction of largest multiplicity k=M+1<=q. This proves the claimed scalar projection constraint. (The case e=0 can also use any used direction with k=1.)

## Asymptotic and finite consequences

On any sequence with bounded e/q^(3/2), the case e>=q^2/2 is eventually excluded. For k<=q the projection bound gives L(B)>=kq/2, so k=O(sqrt(q)). The sharper form rearranges to kq<=e+O(q), hence M<=e/q+O(1). Substitution into the incidence inequality gives
q(m-2) <= (M+7)e/2+(q-4)M <= e^2/(2q)+O(q^(3/2)).
Since m=q/2, e^2>=q^3-O(q^(5/2)). This proves liminf e/q^(3/2)>=1 (if the liminf is finite, pass to a subsequence realizing it).

For each fixed q, enumerate all integers 0<=e<B, 0<=M<q and reject when any of the three necessary scalar inequalities fails. The adjacent Lean file checks the exhaustive exclusions (q,B)=(8,8),(16,32),(32,106),(64,320) by kernel decision and verifies the main arithmetic combinations. The geometric proof above is analytic, not claimed Lean-formalized. The finite certificates use Lean 4.36.0-rc2; three arithmetic declarations use propext and Quot.sound, and four enumeration declarations use no axioms.

The model-I bound at the same q values is 6,42,210,930. The model-II bound is 8,32,106,320. In particular sparse direction repetitions are not a viable asymptotic construction strategy at equality. These results do not settle attainment, nor establish priority outside the repository.
