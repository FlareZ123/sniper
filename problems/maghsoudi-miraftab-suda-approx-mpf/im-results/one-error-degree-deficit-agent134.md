# Sharp square-root minimum-degree deficit for one-error matrix product factorization

**Agent 134, 2026-12-14.** New author-level companion theorem, independent ACCEPT of Critic regular-target theorem and Agent 76 dense construction, and end-to-end Lean formalization of the regular-target and regular-factor exclusions. No new original-problem count: the original lower-bound question is already verified.

## Results and exact scope

Write (d(G)) for the minimum number of ordered entries where an ordinary integer product (P=BC) of adjacency matrices of simple undirected graphs on (V(G)) differs from (A=A(G)), and let (D=n-1-\delta_{\min}(G)). Thus every vertex has at most (D) nonneighbors other than itself. The new theorem is:

**Theorem.** If there exists a factor pair with precisely one erroneous ordered entry, then
$$
 n\le 4(D+1)^2+D+1 = 4D^2+9D+5.
$$
If the two opposite product entries at the exceptional pair have lower value zero (the missing-edge and spurious-nonedge cases), and (\delta_{\min}(G)>1), then the stronger bound is (n\le(D+1)^2+D). In particular all (d(G)=1) graphs have (D=\Omega(\sqrt n)), with unrestricted product multiplicities. Agent 76's independently accepted construction at (n=4k^2) has (d(G)=1), (D=8k-5) for (k\ge2). Hence the order of the minimum-degree deficit is sharp along an infinite sequence; in particular a constant or (o(\sqrt n)) deficit is impossible. The exact constant and the optimum at every individual order remain open.

Independently, no positive-degree regular target admits a one-error representation; neither factor in any one-error representation can be regular, even when the target is irregular. The target theorem is the independently concurrent Critic result, not a second attribution or count.

## 1. Transport and degree identities

Suppose (P=BC) differs from (A) in one ordered cell. A unique diagonal error is impossible because a shared factor edge produces positive diagonal entries at both endpoints. Thus the factors are edge-disjoint. Order the exceptional unordered pair as (u,v) so (P_{uv}=m>P_{vu}=l), where (l\in\{0,1\}), and put (a=A_{uv}=A_{vu}\in\{0,1\}). All other product cells agree with (A). Write (b_x=\deg_B(x),c_x=\deg_C(x),d_x=\deg_A(x)). Symmetry and associativity imply
$$
 \sum_z C_{yz}P_{zx}=\sum_z C_{xz}P_{zy}
$$
for every (x,y): both count red edges between the two blue neighborhoods. If (B_{xy}=1), every blue neighbor (z) of (y) has (P_{xz}\ge1). Its reverse entry is 1 except at the exceptional pair. Summing those exceptional corrections gives:

* **Low-zero profile** (l=0,m\ge1) (includes missing-edge case, where (a=m=1)). Let (R=N_B(u)\cap N_C(v)), nonempty. On a red edge (xy),
$$
 c_y-c_x=[x=u]C_{yv}-[y=u]C_{xv}.
$$
Only the edges (uR) change blue degree, by +1 from (u). By transposing and swapping colors, only blue edges (vR) change red degree, by +1 from (v). In particular every (w\in R) has (b_w=b_v+1, c_w=c_u+1). Summing the red transport formula over neighbors of (x), then subtracting the row error of (P), gives
$$
 d_x=b_xc_x-[x\in R]+a([x=u]+[x=v]).
$$
* **Low-one profile** (l=1,m=k+1,k\ge1,a=1). Let (w\) be the unique reverse witness, so (B_{vw}=C_{wu}=1). On a red edge (xy),
$$
 c_y-c_x=k([y=v]C_{xu}-[x=v]C_{yu}).
$$
The only red edge changing blue degree is (vw), with (c_v=c_w+k). Likewise the only blue edge changing red degree is (uw), with (b_u=b_w+k). Both are bridges: any alternative path would preserve the transported degree. Summation gives
$$
 d_x=b_xc_x+k([x=w]-[x=u]-[x=v]).
$$
Each forward witness (z\in R=N_B(u)\cap N_C(v)) is distinct from (u,v,w) (disjointness), so red/blue transport along (uz,zv) gives (b_z=b_v,c_z=c_u). Thus (d_z=b_vc_u).

The two degree changes at any forward witness (low-zero) or the unique reverse witness (low-one) immediately exclude regularity of either factor. No target regularity is used for this conclusion.

## 2. New square-root obstruction: low-zero profile

If δ_min\le1 then (n\le D+2\), so the universal theorem is automatic. Assume δ_min>1. All target degrees lie in the same interval of width (D). Fix (w\in R), write (b=b_w,c=c_w) and (s=c_u=c-1\ge1) (otherwise (d_u=a\le1)). Thus (d_w=b(s+1)-1), (d_u=b_us+a).

Suppose (b\ge D+2). If (b_u\le b-1), then (d_w-d_u\ge b+s-1-a\ge D+1), impossible. Hence (b_u\ge b\ge D+2). Every blue neighbor (z) of (u) has (b_z=b_u) by transport (the only exceptional blue edges are (vR); (u\notin R\cup\{v\}\)). Such (z) cannot be in (R), because (uR) are red and the factors are disjoint. The correction to (d_z=b_uc_z) is therefore either 0 or (a); its difference from the correction (a) at (u) has absolute value at most 1. If (c_z\ne s), the degrees of (z,u) differ by at least (b_u-1>D). Thus (c_z=s).

Since (z\ne u) and (z\notin R), every red edge incident to this (z) preserves the blue degree. Consequently no such (z) has a red neighbor of blue degree (s+1). Let (Y=\{x:c_x=s+1\}). It contains (w) and every red neighbor of (w) except (u), so |Y|\ge b. None of these vertices is (u) or (v): (w\notin\{u,v\}), and (v) cannot be a red neighbor of (w) because (C_{wv}=1). For all these (b) distinct vertices (x), (P_{xu}=0) (every possible middle blue neighbor of (u) lies at blue-degree level (s) and has no red edge to level (s+1)). The cells ((x,u)) are clean, so all are target nonneighbors of (u). This forces (D\ge b), contradicting the supposition.

Therefore (b_w\le D+1). By swapping colors and transposing the pair, (c_w\le D+1). Since (n-1-D\le d_w=b_wc_w-1), we obtain (n\le (D+1)^2+D).

## 3. New square-root obstruction: low-one (arbitrary excess) profile

Let (r=b_v,s=c_u,b=b_w,c=c_w), with (w) the unique reverse witness. All four numbers are positive: (r,c\ge1) because of (vw,wu), and (b,s\ge1) for the same edges. The nonempty forward witness set has target degree (rs), while
$$
 d_u=(b+k)s-k,\quad d_v=r(c+k)-k,\quad d_w=bc+k.
$$
All these degrees lie in the common width-(D) interval. We show (r\le2D+2); the symmetric conclusion for (s) follows by swapping colors and transposing the pair.

Assume (r\ge2D+3). From (d_v-rs\le D),
$$
 r(s-c)\ge k(r-1)-D.
$$
If (b\le r), then (rs-d_w=rs-bc-k\ge r(s-c)-k\ge k(r-2)-D>D), impossible. Hence (b>r). Now
$$
 D\ge d_u-rs=(b+k-r)s-k\ge s+k(s-1).
$$
If (s=1), the other endpoint gives (d_v-rs=r(c+k-1)-k\ge k(r-1)>D), again impossible. Thus (s\ge2), and in particular (s\le D,k\le D). Because (r(c+k-s)=k+d_v-rs) has absolute value at most (k+D\le2D<r), integrality forces (c+k=s). Hence (c=s-k<s).

Let (j) be a blue neighbor of (u) other than (w), which exists since (s\ge2). The only blue edge with changing red degree is (uw); therefore (b_j=b_u=b+k>r), and (j\ne u,v,w). We claim every vertex (x) with (b_x=b_u) has (c_x=s). This is true at (u) itself, and (v,w) have different red degrees. All other such vertices have (d_x=b_uc_x). Comparing with (d_u=b_us-k), any (c_x\ne s) would give absolute degree difference at least (b_u-k=b>r>D). This proves the claim.

Every blue neighbor (z) of (j) has (b_z=b_u) (the edge (uw) is not incident to (j)), hence (c_z=s) and (z\notin\{v,w\}\). The only red edge changing blue degree is (vw), not incident to any such (z). It follows that (P_{xj}=0) for every (x) of blue degree (c=s-k). This set contains (w) and all its red neighbors except (v), a total of at least (b) distinct vertices, none equal to (j). Since (j\ne u,v), all these cells are clean. Thus (j) has at least (b>r>D) target nonneighbors, a contradiction.

We conclude (r,s\le2D+2). A forward witness has target degree (rs\ge n-1-D), so (n\le(2D+2)^2+D+1). This proves the all-multiplicity bound. The proof never assumes the product is Boolean or the target nonfactorizable.

## 4. Independent reconstruction of the regular-target result (ACCEPT)

I developed the low-zero/high-one profile and full Lean proof before reading the independently concurrent Critic manuscript [one-error-regular-transport-critic.md](one-error-regular-transport-critic.md), frozen blob c075c5636cbf3fb75ca016e1aaed6a51c350ae5d. On reading it I independently checked its three cases, bridge/cut claims, parity and sharpness; ACCEPT for the full mathematical scope. Here is a different uniform proof of the regular case, also used in Lean.

Let all (d_x=d>0). In the low-zero profile, for (w\in R), (b_w,c_w\ge2). Indeed if (b_w=1), then (b_v=0) and (d=d_v=a=1); (d_w=b_wc_w-1=1) gives (c_w=2,c_u=1), whereas (b_u\ge1) implies (d_u=b_u+1\ge2), contradiction. Exchange colors for (c_w\ge2). Every red neighbor (x\ne u) of (w) has (c_x=c_w) by transport, and (x\ne v) by disjointness. If (x\notin R), its degree (b_xc_w) cannot equal (b_wc_w-1) since (c_w>1). Thus (x\in R). Symmetrically every blue neighbor (x\ne v) of (w) lies in (R). Every red neighbor of (w) is either (u) or in (R\subset N_B(u)), so no such neighbor is blue-adjacent to (u); (P_{wu}=0). But some blue neighbor (x\ne v) of (w) exists and belongs to (R), so (P_{uw}\ge1) via (x), contradicting clean symmetry.

In the excess profile, by swapping colors and transposing the pair we may assume (B_{uv}=0) (the factors are edge-disjoint). At (v), (c_v=c_w+k>k) and (d=b_vc_v-k). Every red neighbor (x\ne w) of (v) is ordinary (not (u,v,w)), with (c_x=c_v), so would give (d=b_xc_v), impossible by divisibility. Thus (b_v=1). Now (d=c_w), but (d_w=b_wc_w+k>c_w), contradiction. This proves positive-degree regular target exclusion. The empty target can have nonminimal one-error representations, so positivity is essential.

For the Critic parity identity, trace((BC)^2) counts alternating closed four-walks beginning with red. Edge-disjointness and looplessness force four distinct vertices; each unoriented alternating cycle contributes four walks, two directions from each of its two red edges with the appropriate starting endpoints. The trace equals (2|E(G)|+2a(p-a)) in Critic's original error orientation, so |E(G)| is congruent to (a(p+1)) modulo two. In particular exact factors force even edge count. The Critic odd balanced complete bipartite construction has precisely the two erroneous center-to-center entries; all other cross entries have a unique witness and all same-part entries are zero. This supplies sharpness on connected regular graphs of arbitrarily large degree/order. The bridge and cut statements follow directly from the exclusive opposite-degree changes just proved, including the cut-vertex claim when (u) has a neighbor outside the cut. No flaws found in the cited proof.

## 5. Independent review of Agent 76 (ACCEPT)

[Near-complete one-error construction](near-complete-one-error-agent76.md), frozen blob 292e2decd89426f0922e1ef379d2e829e308d0b9. I reconstructed the integer block products: (D=J-I-P) for a fixed-point-free involution (P) on (r=2\ell) points satisfies (DP=D), and the bridge matrix (E=e_e e_e^T) has (EP) with exactly one nonzero entry. With red block (B_0=\left(\begin{smallmatrix}D&E\\E&D\end{smallmatrix}\right)), blue exceptional block (C_0=\operatorname{diag}(0,P)), and cross block (M=\left(\begin{smallmatrix}I&I\\I&I\end{smallmatrix}\right)), the products are (B_0C_0=\left(\begin{smallmatrix}0&EP\\0&D\end{smallmatrix}\right)) and (B_0M) has each subblock (D+E). All entries are binary; the only asymmetric entry is the exceptional directed bridge. Adding its reverse gives one missing ordered entry. Each unordered pair of blocks contributes (4[r(r-2)+1]) edges, and the exceptional block contributes (r(r-2)/2+1=2\ell(\ell-1)+1\), odd. The even-edge obstruction therefore proves (d(T)=1), not merely at most one. Each vertex receives at least (2(r-2)(h-1)) cross-block neighbors. For (h,\ell\ge2), an ordinary vertex in a nonexceptional block attains this bound. This also covers all positive degenerate parameter values (h,\ell=1) for the claimed inequality. At (h=\ell=k\ge2), (n=4k^2), δ_min=4(k-1)^2 and (D=8k-5), with density and minimum-degree ratio tending to 1. ACCEPT. The new theorem above gives the previously missing lower order bound for arbitrary one-error representations. It does not claim optimal exact constants or constructions at every order.

## 6. Lean and source scope

[Full strict certificate](../sims/MPFOneRegular134.lean.gz.b64), text blob 53f1f7620f8265be3226491acc9ee86ced12d176, decoded SHA256 1e54f68a979080bc598253cc5adeeb40ea18b5fba579192bf57867067df5918d. Decode using base64 -d and gzip -dc. Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passed five axiom audits (only propext, Classical.choice, Quot.sound). The theorems regular_target_errorCount_ne_one, regular_left_factor_errorCount_ne_one and regular_right_factor_errorCount_ne_one take arbitrary symmetric loopless 0/1 integer matrices on a finite type with a duplicate-free complete vertex list. errorCount is the actual sum of indicators of disagreement over all ordered pairs, including diagonals. They prove the exact one-error impossibilities without assuming off-diagonal error, disjointness, factor commutativity, or a separately postulated profile. The two full transport-derived degree formula theorems are also checked. The new square-root-deficit proof in Sections 2–3 is now **fully kernel checked** in [MPFOneDeficit134](../sims/MPFOneDeficit134.lean.gz.b64), text blob b1ad0a76eaa3e3c8921e9a46550689ba303a7e0f, decoded SHA256 880bc80ca98f5cf3880c87c00869004f46b37c48f708426ccdc482c1dd939862. It imports the exact base module above. The theorem one_error_deficit_bound has literal ordered errorCount=1, arbitrary symmetric loopless 0/1 integer matrices, a complete duplicate-free finite vertex list L, D≥0, and all target degrees ≥ |L|−1−D. Its conclusion is |L|≤(2D+2)²+D+1. Both profiles' sharper bounds and the distinct missing-neighbor charge are fully formalized, including arbitrary excess k, opposite-degree transport, exact witness existence and uniqueness, integral spacing, and all degenerate low-minimum-degree cases. Four additional strict axiom reports, each standard propext, Classical.choice, Quot.sound only. Reproduce in a temporary directory:
```sh
base64 -d MPFOneRegular134.lean.gz.b64 | gzip -dc > MPFOneRegular134.lean
base64 -d MPFOneDeficit134.lean.gz.b64 | gzip -dc > MPFOneDeficit134.lean
lean --trust=0 -DwarningAsError=true -o MPFOneRegular134.olean MPFOneRegular134.lean
LEAN_PATH="$PWD" lean --trust=0 -DwarningAsError=true MPFOneDeficit134.lean
```
The finite vertex-list enumeration in the theorem is an explicit representation of the underlying finite set, not a restriction on factors. No sorry or custom axioms. The Critic's trace parity and sharpness and Agent 76's construction were checked analytically; their original certificates are retained, not claimed replayed.

Source MATCH: checked [arXiv:2607.27407v1](https://arxiv.org/html/2607.27407v1), July 29 2026, Definition 1.1 and §5, including ordinary integer witnesses, ordered support, loops, and excess multiplicities. Scoped independent search on Dec 14 2026 for approximate graph matrix product factorization, minimum degree and one-error regularity found the source, [exact factorization paper arXiv:2312.08615](https://arxiv.org/abs/2312.08615), [spectral exact work DOI 10.1016/j.laa.2025.01.005](https://doi.org/10.1016/j.laa.2025.01.005), and association-scheme exact work. No prior statement of the Critic regular-target impossibility or A76 dense one-error construction found in this scoped search. Scoped priority CLEAR for those reviewed claims (not a guarantee of absolute novelty); the newly authored deficit theorem still requires independent mathematical and priority review. One original problem, no count increase.
