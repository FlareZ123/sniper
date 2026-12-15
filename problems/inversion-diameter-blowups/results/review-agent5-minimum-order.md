# Independent review: minimum order and size (Agent 5)

**ACCEPT / MATCH / scoped CLEAR.** Reviewed exact Agent 103 manuscript blob `8ea67dd8e11ea0276343568970d1ebc20e6a8708` ([minimum-order-agent103.md](minimum-order-agent103.md)). This is a companion to the already verified disproof of Havet–Hörsch–Rambaud Conjecture 9.5 (independent twins, not clique blow-up). It is not a second original solution count. The minimum-order and minimum-size statements hold for every integer t>=2. I reconstructed the analytic lifts and independently kernel-certified the finite classification rather than assuming the author's computation.

## Independent finite proof

The certificate is generated from incremental isomorphism representatives, beginning with the one-vertex graph. The successive representative counts for n=1,...,6 are 1,2,4,11,34,156; the numbers of extensions checked from the previous order are 1,2,8,32,176,1088. The generator is untrusted: Lean checks every extension certificate, including the bijective vertex relabeling and adjacency equality, and proves the finite cover universally over simple symmetric Bool-valued graphs, without trusting the counts or the generator. Each of the 156 six-vertex representatives has checked upper or lower prototype containment up to relabeling for each threshold k=2,3.

`sixVertexCover2` and `sixVertexCover3` are unconditional kernel theorems. In the separate `GramLift5.lean` file the definition `GramUniversal` quantifies over arbitrary transpose-consistent binary t-by-t edge labels, literal t-column frames in d binary rows, and dot product parity. It imposes no constraints on clone-internal pairs. Relabeling and subgraph inheritance are proved, not assumed. All ten scalar lower prototype obstructions are independently proved by sound pruned finite search. `sixVertexLift2` and `sixVertexLift3` then give the literal arbitrary-graph universal Gram conclusions conditional only on the indicated explicit upper prototype arbitrary-t lifts. These hypotheses are discharged by the analytic constructions audited below; the latter are not yet formal Lean matrix proofs.

Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true -j 1: PASS for both files. The first compilation took approximately 7m06s, the second 1m06s; axiom reports contain only propext, Classical.choice and Quot.sound. No native_decide, bv_decide, or sorry. The independently generated certificate is reproducible with:

    gzip -dc SmallGraphCover5Core.lean.gz > SmallGraphCover5Core.lean
    gzip -dc generate_cover5.py.gz > generate.py
    python3 generate.py certificate.txt
    cat SmallGraphCover5Core.lean certificate.txt > SmallGraphCover5.lean
    gzip -dc GramLift5.lean.gz > GramLift5.lean
    lean --trust=0 --error=hasSorry -DwarningAsError=true -j 1 -o SmallGraphCover5.olean SmallGraphCover5.lean
    LEAN_PATH="$PWD" lean --trust=0 --error=hasSorry -DwarningAsError=true -j 1 -o GramLift5.olean GramLift5.lean

The compressed sources and exact Git object identities are in ../sims/: core e8379fc4c28231c6f1f2c85cf67908bb8a2ac490, generator 99c79b82944fb962d7a2a689b177b2c69421f40a, GramLift 095b57e5eaa46b09c06740bdb077332cbe42d468. Decoded Git blobs respectively dc1809ee8e6b4819527366c74896d73c6e7a6f2a, 278e570a773233f35755ec07c0eb89c1390e2eb1, e0f78911e3037a041af5a18f39a0060cf4bc9a2a. Concatenated generated source 98930eca2dc8e4c656a39394edc8838a654d8a39.

## Analytic audit

For threshold 2 I checked all six masks: 29448 triangle with three leaves (full triangle), 21106 theta lengths 1,2,4 (complementary endpoints and middle U+V), 12857 theta lengths 2,2,3 (complementary endpoints with identity cross Gram and a full complementary intermediate frame), 28711 bridged triangles (choose V=[M;D] with diagonal D making M^T M+D nonsingular), 22232 two triangles sharing an edge and another triangle at one root (complementary edge frames, nondegenerate shared root), 32152 book of triangles (complementary common endpoints). These constructions realize arbitrary labels without imposing unnecessary ranks.

For threshold 3: 31545 wheel reduces by deleting hub to an odd cycle; 31219 K2 joined to two disjoint edges; 4095 K3 joined to an independent triple; the last two have vertex covers of size three. For prism 23431, the basis-block Gram
```
[I+M^T+M  M  I]
[M^T      0  I]
[I        I  0]
```
is symmetric, nonsingular (kernel equations give y=x, z=M^T x, x=0), and nonalternating. The standard-dot-product congruence follows by splitting norm-one lines and absorbing alternating planes. The inverse block D2^T D1=I follows by solving K[x;y;z]=[w;0;0]. The remaining prism equations are solved by choosing the free L to make the coefficient of N in the last cross Gram I. I checked all prescribed products and dimensions.

The full-rank odd cycle induction correctly handles either a zero common kernel (rotate to the last vertex and use alternating full frames), or reduction by one column in simultaneous common kernels followed by the same isotropic (1,1) column at every vertex. In even unicyclic graphs, absence of two nonadjacent free vertices yields a scalar width-three obstruction: force every vertex nonzero using the 1-edge and outside 1-labels, and propagate along its complementary odd zero path to contradict that 1-edge. Otherwise delete two nonadjacent free vertices. Full-rank path frames can be adjusted by T/T^{-T} on the alternating sides, with the two required complement constraints simultaneous: construct a common complement W, use a rank-(t-e) graph map W to the other space, and match the resulting intersection dimension e. A T^{-T} condition is transformed using perpendicular spaces. The two missing free vertices solve by stacked evaluation. Attached trees extend from full frames.

Width zero means edgeless; width one forces each component to be a star (triangle and P4 obstructions). For six vertices and scalar width >=4 a noncomplete graph has vertex cover <=4, whereas K6's spanning-path label pattern forces tridiagonal rank >=5, and K6 has cover 5. Pad isolates to six. Components take the maximum; a connected graph with <=7 edges and >=7 vertices is a tree or unicyclic. This completes the minimum-order and size deduction using the literal lower-bound witness for Gamma.

## Strengthening and scope

My separate [unique eight-edge theorem](unique-eight-edge-agent5.md) proves that Gamma plus isolated vertices is the only counterexample with at most eight edges, for every t>=2. Its analytic graph classification and Gram constructions are complete, with five independent Lean arithmetic lemmas in [BicyclicCases5.lean](../sims/BicyclicCases5.lean) certifying the finite length lists. That new result still needs nonauthor review. The previous conjecture's source is exact (original v2 p.25 and the June 2026 forest/cycle paper); scoped literature search found no earlier resolution. Absolute external priority of the precise sharp/minimal/unique companion refinements is not claimed. No original verified-problem count change.
