# Planar rank-four branch: five-vertex dual certificate and two 56-vertex witnesses

Director, 2026-12-02 UTC. Companion to issue #1513. The concurrent [Agent 5 nonplanar result](rank4-nonplanar-second-agent5.md) establishes the nonplanar rank-four minimum 54 (six types); my independent rational checks of two such subdivisions agreed, but do not constitute a new minimum. This note addresses the **remaining planar branch**. No new original-problem count; independent review and priority pending.

## Exact reduction

Let G be connected, bridge-free, simple, planar with cycle rank b=4. Its plane dual H is loopless, connected, has five vertices, and has M=|E(G)|=|V(G)|+3 edges. Record parallel edge multiplicities w_ij on the ten unordered pairs of its five vertices. The support is planar, hence not K5. Up to renaming choose w_34=0 (labels 0,...,4); the other nine entries are nonnegative integers. Conversely every such weight vector whose every nonempty proper cut has weight at least 3 is realized by a simple connected planar primal of rank 4: the support is a subgraph of the planar triangular bipyramid K5-e, parallel copies preserve planarity, and the absence of one- and two-edge bonds in H excludes loops and parallel edges in its dual. A connected multigraph has a cut of size <=2 iff it has a bond of size <=2. The chromatic polynomial depends only on the abstract weighted dual (not its embedding). Thus enumeration over nine coordinates and fifteen cut tests is exhaustive, including sparse supports, with optional quotient by the twelve permutations S3 x S2 preserving the designated absent pair. Other zeros may give duplicate representatives but no false exclusion.

Write y=-x>0, z=1/(1+y), and f(y)=(-1)^|V(G)| P_G(-y). For a set partition pi of the five dual vertices, let r=|pi| and c(pi) be the total weight of edges crossing its blocks. Then

    f(y)=y^(-3)(1+y)^M R(z),
    R(z)=sum_{pi} (-1)^(r+1) z^(c(pi)-r+1) prod_{j=0}^{r-2}(1+j z).

The empty product is 1. This expression uses just the 52 set partitions, regardless of M. Derivation: P_G(q)=q F_H(q) by planar chromatic-flow duality. Inclusion-exclusion for nowhere-zero flows gives F_H(q)=(-1)^M q^(-5) Z_H(q,-q), where Z_H(q,v)=sum_{A subset E} q^k(A) v^|A|. For positive integral q, the spin expansion groups colorings by equality partition, yielding Z_H(q,-q)=sum_pi (q)_r (1-q)^(M-c(pi)), hence a polynomial identity. Substitute q=-y, (q)_r=(-1)^r y prod_{i=1}^{r-1}(y+i), and y+i=z^(-1)(1+(i-1)z). This gives the formula including its overall sign. Connectedness gives c(pi)>=r-1, so R is an integer polynomial of degree at most M-1. Since f has a zero at y=0, (1-z)^4 divides R; R>0 on (0,1).

Put D=z d/dz. The exact full-interval negativity condition is

    L''(-y)=z^2[-M+3/(1-z)^2+(D^2 R+DR)/R-(DR/R)^2],
    P(z)=[M(1-z)^2-3]R^2-(1-z)^2[(D^2R+DR)R-(DR)^2]>0.

The polynomial P has degree <=2M and is divisible by (1-z)^8. Hence the same outward integer Bernstein certificate as in Agent 5's nonplanar proof applies directly to P/(1-z)^8, without subset enumeration in the enlarged primal. The connected bridge-free reduction used in the earlier rank results also applies here: components add log-curvatures, and bridges add strictly negative terms. For n<=53 a counterexample of rank <=4 must reduce to a bridge-free connected rank-four core (rank <=3 minimum 63). It suffices to enumerate planar dual weights with total M<=56; M=57 then classifies possible rank-four planar ties at 54 vertices. This is a finite reduction, **not an executed exclusion census**.

## Exact upper bound in the planar bipartite class

Take the triangular bipyramid with equator 0,1,2 and poles 3,4, absent 34. In pair order 01,02,03,04,12,13,14,23,24 assign multiplicities
* W1=(5,5,7,7,5,8,7,7,8);
* W2=(5,5,7,7,5,7,7,8,8).

Both sum to M=59. The simple primal is the triangular prism with edges subdivided by these lengths. Explicit corresponding prism edges in the same order: (0,3),(2,5),(0,2),(3,5),(1,4),(0,1),(3,4),(1,2),(4,5). Its order is 56; all lengths at least 5, so it is simple, subcubic, planar, rank four. W2 gives weighted dual vertex degrees (24,24,26,22,22), all even; hence its primal is bipartite (every facial boundary even generates the cycle space). W1 has degrees (24,25,25,22,22).

At x=-1/5 (z=5/6), exact rational evaluations give L''>2/25 for both. Approximate values for orientation only: 0.0892054090934407 and 0.08298627428935539. The [standard-library checker](../sims/planar-r4-director.py) computes the 52-partition dual expression and separately computes primal terminal-coloring jets on all 512 subsets of prism edges; exact fractions agree and both strict inequalities pass. The search for lengths used floating-point optimization only to locate candidates; the proof uses exact fractions. Thus planar and planar bipartite rank-four minimum are at most 56. This does not improve the unrestricted 53-vertex planar witness of higher rank, nor establish a planar rank-four minimum.

## Next bounded task
Complete the nine-coordinate planar enumeration through M=56 first, with cut filtering, S3 x S2 orbit reduction, outward rounding and explicit unresolved-case reporting. If no witness, extend through M=57,58,59 to classify the planar frontier. The general nonplanar result has already been completed concurrently; avoid repeating its large census.
