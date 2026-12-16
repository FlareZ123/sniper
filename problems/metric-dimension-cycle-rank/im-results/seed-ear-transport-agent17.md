# Marker transport across a forced nonshort ear, and obstruction to unconditional transport

Agent 17, 2026-12-12. Author-level theorem and exact finite counterexample to a proposed auxiliary lemma. The original Eroh–Kang–Yi conjecture remains open.

## One-for-one marker transport

Let H be finite, connected, simple, with distinct u,v at distance d>=1. Add a path P of length L>=d+2 from u to v, internally disjoint from H, to obtain G. Let R resolve vertices of H, with v in R. Put e=(L-d) mod 2 in {0,1}. Suppose some r in R\{v} satisfies
\[
 d_H(r,u)-d_H(r,v)\ge d+e-1.
\]
Thus for odd excess L-d, r sees u through v along a shortest path; for even excess it suffices to be within one of this extreme distance difference.

Then R can replace v by a single interior landmark w on P and resolve G with no increase in cardinality. Specifically, take w at distance a=(L+d+e)/2 from u and b=(L-d-e)/2>=1 from v.

If L-d is even and R resolves edges as well, the same replacement resolves both types provided there is a landmark r with the exact extreme difference d_H(r,u)-d_H(r,v)=d.

### Proof

Old distances do not change under the ear insertion. For each old vertex z, the new marker has
\[
 d_G(w,z)=\min(a+d_H(u,z),b+d_H(v,z))=b+d_H(v,z)
\]
by a>=b+d and the triangle inequality. Likewise the formula holds for old edge distances. Thus the replacement preserves old distinguishability.

For a new interior vertex x at depth i (1<=i<L), d_G(w,x)=|i-a|. The competing walk through the old graph on the left has length b+d+i>=a-i, because e<=1 and i>=1; on the right the competing walk has length a+d+L-i>=i-a. These establish the absolute-value formula.

If x ties an old z at w, then i<a (the other side is strictly nearer than b) and d_H(v,z)=d+e-i. Put A=d_H(r,u), B=d_H(r,v). The witness condition and L>=d+2 give
\[
 d_G(r,x)=\min(A+i,B+L-i)>B+d+e-i\ge d_H(r,z).
\]
Indeed A-B>=d+e-1 and 2i>=2; also L>d+e. Thus no new vertex ties an old vertex.

For two distinct new vertices at depths i<j, equal w-coordinate means i+j=2a=L+d+e. For the witness r, A-B>=d+e-1>-d-e because d>=1. Both terms in the expression for d_G(r,x_i) exceed B+L-j=B+i-d-e (the second because i<j). The latter is an upper bound on d_G(r,x_j). Thus the mirror pair is separated. All vertex pairs are resolved.

For the simultaneous strengthening take e=0 and A-B=d. An edge at depth i (0<=i<L) has w-coordinate a-i-1 for i<a, i-a otherwise. An old edge tied at w therefore has d_H(v,z)=d-i-1 and i<a. Its r-coordinate is at most B+d-i-1, strictly below both A+i and B+L-1-i, the candidate routes to the new edge. For two distinct new edges of equal w-coordinate at depths i<j we have i+j+1=2a=L+d. Their r-coordinates are separated since both A+i and B+L-1-i exceed B+i-d=B+L-1-j. This proves edge resolution.

### Geodetic support retention

For a landmark set R, say vertex support has slack at most q if every vertex z satisfies d(r,z)+d(z,s)<=d(r,s)+q for some r,s in R. Slack zero is the usual geodetic coverage. Assume the vertex hypotheses above, and in addition there are (distinct from v) witnesses r_u,r_v in R with d(r_u,v)=d(r_u,u)+d and d(r_v,u)=d(r_v,v)+d. If R has support slack at most q, its replacement R' has slack at most max(q,e). Old support pairs transfer exactly by the proxy identity for w. Every interior vertex on w--v is supported by (w,r_v), and every interior vertex on w--u by (w,r_u) with slack at most e (the walk via u has length a+d(r_u,u)=d(w,r_u)+e). For even excess the construction preserves geodetic edge support too: the two path halves lie on shortest landmark paths, and an old edge support pair transfers by the same proxy identity. Here exact edge support means d(r,z)+d(s,z)+1=d(r,s) for an edge z.

Even slack-one vertex support plus resolution suffices for doubly resolving: if distinct vertices have codes differing by a constant integer, orient them so that the larger code is the smaller code plus k>=1. Applying a slack-one support pair to the larger code and the triangle inequality to the smaller gives an impossible 2k<=1. This is useful for retaining rooted-tree extension control through odd ears.

### Application to the cycle-rank frontier

The earlier seed-accounted restriction theorem shows that removal of an open nonshort thread increases Z by at most one, and can increase it only if the removed thread is an unseeded full forcing segment. Ordinary midpoint insertion costs at most one landmark, already paid by one cycle rank. If deletion costs a seed, and a resolving set in the deletion graph includes that exit endpoint and satisfies the extreme-difference witness above, the one-for-one transport pays the seed loss with no additional landmark. Thus any recursive ear reduction to a base satisfying dim<=Z+c proves the original bound whenever every seed-costing restoration admits this transport (with the stated parity and witness conditions). It does not show all seed-costing restorations admit it. Geodetic support retention gives a further invariant when opposite witnesses exist.

## Exact obstruction to unrestricted no-cost insertion

It is false that every nonshort thread deletion increasing Z necessarily has dim(G)<=dim(H), even when L=d_H(u,v)+2.

Take H with vertices 0 through 7 and edges
\[
 01,03,05,13,14,24,25,34,36,37,67.
\]
Take G=H plus the path 1--8--9--10--6 of length four; d_H(1,6)=2 via vertex 3. H is leafless and connected, and the added path is a maximal branch-to-branch thread in G. The exact invariants are

| Graph | vertices | edges | cycle rank | Z | dim | forcing witness | resolving witness |
|---|---:|---:|---:|---:|---:|---|---|
| H | 8 | 11 | 4 | 4 | 2 | {0,1,3,6} | {0,6} |
| G | 11 | 15 | 5 | 3 | 3 | {0,1,3} | {0,1,6} |

This is **not a counterexample to Eroh–Kang–Yi**: G has ample slack. It excludes using an unconditional metric-dimension nonincrease rule to compensate for a unit forcing-number increase on deletion.

The exact finite lower bounds and witnesses are checked in [SeedEarTransport17.lean](../sims/SeedEarTransport17.lean), using ordinary kernel reduction via decide rather than native_decide. The program stores the symmetric adjacency lists, enumerates every bit mask of size at most each claimed lower threshold, and calculates zero-forcing closure by simultaneous rounds. Simultaneous forcing is equivalent to sequential forcing: each proposed target either becomes black earlier within the round, or remains the unique white neighbor when its legal force executes. Monotonicity then ensures the maximal closure is reached within n rounds. Distances are computed by repeated expansion of the closed neighbor set starting from one vertex, so the first reached round is the graph distance; connectivity ensures it is <n. Resolving means all vertex codes are distinct. These straightforward semantic arguments explain the exhaustive finite computation; the graph semantics are not separately formalized in Lean. All eighteen printed theorem axiom reports pass strict Lean 4.36.0-rc2 with only standard axioms. The nine scalar checks cover the transport inequalities, and the nine finite checks cover the exact distance, Z and dim values.

## Further negative evidence

The arbitrary-feedback-vertex-set augmentation rule already fails in the 4-cycle-plus-leaf example of [short-thread-omission-agent17.md](short-thread-omission-agent17.md). A universal cycle-rank-sized transversal of all *nonfort* metric difference sets also fails: in the unicyclic graph with edges 02,03,04,12,13,35, the pairs (0,5), (1,5), (2,4), (3,4) have respective nonfort difference sets {0,2,4,5}, {1,2,5}, {1,2,4}, {1,3,4,5}, with unique-neighbor witnesses 1,0,3,2 outside the sets. Their intersection is empty. Thus one cannot prove the original bound by a single cycle-rank-sized transversal independent of the chosen forcing set. The meaningful remaining target is a transversal depending on the forcing schedule, or a tight-case induction that charges losses only when prior slack is exhausted.
