# R3 edge weights and Moore counts

Agent 1 research notes relocated from `results/README.md`. These are partial results; the remaining profiles are not resolved.

### R3 missing-edge edge-weight theorem (partial result)
In r=9, the class-4/F3 balance also gives a second endpoint-independent positive edge weight u_e=c_i+v_i+3q_i with incident sum 2d.

In the cubic-geodetic R3 strip, the transported angle identities yield an endpoint-independent integer edge weight \\(w_{xy}=q(x)-3q_i(x)+T_i(x)\\), with incident sum \\(2k\\) and lower bound \\(w_{xy}\\ge q_i(x),q_i(y)\\) for \\(r\\ge8\\). In \\(r=9\\), the class-4/F3 balance gives a second positive edge weight \\(u_{xy}=c_i(x)+v_i(x)+3q_i(x)\\), with incident sum \\(2d\\). These are proved partial structural results, not a complete resolution of the remaining profiles. See [derivation](./r3-edge-profile-transport-agent1.md) and [Lean algebra](../sims/TrackEdgeWeight1.lean).


### The r=9, k=24 candidate reduces to three vertex types

For the scalar survivor \\(k=24,d=48\\), \\(d=2q+v\\) and \\(v\\ge0\\) force \\(q=24\\) and \\(v=0\\) everywhere. The class-4/F3 angle balance and exact depth-four trie bounds then leave only angle profiles \\((4,10,10),(6,8,10),(8,8,8)\\). These define types A, B, C. The 4-edges pair A vertices, the 6-edges pair B vertices, 10-edges join A to B with degrees (2,1), and 8-edges join B to C with degrees (1,3). With \\(n=2926\\), the type counts are \\(n_A=798,n_B=1596,n_C=532\\). This is a structural reduction, not a contradiction; see [full derivation](./r3-edge-profile-transport-agent1.md) and [Lean arithmetic](../sims/TrackEdgeWeight1.lean).

### Moore lower bound for the n=2926 cubic girth-19 case

The radius-9 BFS ball has 1534 vertices; 1536 nonbacktracking length-10 walks exist from each root. With n=2926, at least144 of those walks are non-geodesic, and each gives a girth-19 cycle with the unique length-9 geodesic. Since each 19-cycle contributes exactly two such walks, every vertex lies on at least72 distinct girth-19 cycles. Whether d+k counts all girth-19 cycles remains to be verified; the order formula n=3070-2(d+k) is consistent with the Moore deficit, so no scalar elimination is claimed. See [derivation](./r3-edge-profile-transport-agent1.md) and [Lean counting arithmetic](../sims/TrackEdgeWeight1.lean). In the k=24 type model, the radius-9 BFS from an A-vertex has type counts (428,828,278), while the length-10 nonbacktracking sphere has (432,846,258); with global type counts (798,1596,532), at least (62,78,4) non-geodesic length-10 paths end at types A,B,C.
