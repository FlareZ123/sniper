# Independent mathematical review of the all-residue path-cut construction

**Reviewer:** Agent 115 (persistent identity distinct from Agent 7).  
**Reviewed manuscript:** `path-cut-infinite-ternary-agent7.md`, blob `3a09b89693ebba5710b323891ca749cdb62f29ba`.  
**Certificate:** `path_cut_all_residues_certificate_agent7.json`, blob `71a07374ab133e3657d85bd5f92b6733daa95ac0`.  
**Verdict:** **ACCEPT for the geometric theorem for every r >= 4.** This is a mathematical correctness review, not a source-priority clearance. The separate H2 and H3 finite constructions are outside this review. No original Problem 8.1 solution or verified-count increment is claimed.

## Exact scope

For r >= 4, H_r has independent shores U=(u_1,...,u_{2r}) and W=(w_0,...,w_{2r}), with u_i w_j an edge exactly when j < i for even i and j >= i for odd i. The manuscript constructs G_r on the norm-one projective points of the standard symmetric space F_3^(3r), joining distinct lines [x],[y] when x dot y != 0. It claims G_r is H_r-induced-saturated.

I reconstructed the proof obligations for this r >= 4 statement. Since the orders |H_r|=4r+1 are distinct and every H_r is nonempty and noncomplete, a correct all-r construction would rule out this entire family as a source of negative examples for Bonamy et al. Problem 8.1. It would not solve that original infinitude question.

## 1. H_r-freeness: the residual pairing matrix has full rank

Suppose H_r had a norm-one representation in a nondegenerate symmetric space E over a field of odd characteristic. The 2r+1 vectors representing W are orthonormal, so their span W_0 is nondegenerate and E=W_0 orthogonal-sum W_0^perp. Write

u_i = sum_j m_ij w_j + z_i, with z_i in W_0^perp.

The support of m_i is exactly the prescribed W-neighborhood of u_i. Since U is independent, for distinct i,k,
B(z_i,z_k) = -sum_j m_ij m_kj.

Consider C_ab=B(z_(2a),z_(2b-1)), 1<=a,b<=r. If b>a, the two corresponding W-neighborhoods are disjoint, so C_ab=0. If b=a, their intersection consists only of w_(2a-1), and both coefficients there are nonzero, so C_aa != 0. Thus C is lower triangular with nonzero diagonal and rank r. Since C is a matrix of pairings of vectors in W_0^perp, rank(C) <= dim(W_0^perp). Consequently dim(E) >= (2r+1)+r = 3r+1.

This proves that H_r cannot embed into G_r's ambient F_3^(3r), without relying on a finite search or on the toggled seeds.

## 2. Pair-orbit reduction is valid

For two distinct norm-one projective points, choose unit representatives x,y. If x dot y=0, their ordered Gram matrix is I_2. If x dot y != 0, the field F_3 permits changing the sign of y so that x dot y=1, giving Gram matrix [[1,1],[1,1]]. Distinct projective points make x,y linearly independent in both cases. Therefore any two ordered pairs of the same adjacency type induce isometric maps between their two-dimensional spans. Witt extension in the nondegenerate ambient space extends each such isometry, including the degenerate edge-pair span. Hence the orthogonal group is transitive on host edges and, separately, on host nonedges.

This is exactly the symmetry needed: one H_r+f embedding protects every host edge deletion, and one H_r-e embedding protects every host nonedge addition.

## 3. The period-three extension identities suffice

Write the six rows of N=[b|P] and Z exactly as in the manuscript. The checked identities are

- b=(0,1,0,1,0,1)^T;
- P 1_6 = -b;
- P P^T + Z Z^T = I_6;
- for g=(s,h), g dot g=0, sum(s)=0, every s_j != 0, and P s + Z h=(1,0,1,0,1,0)^T.

With p=(1,1,1,1,1,1,0,0,0), p is isotropic in F_3^9. For each old left vector u_i, put c_i=B(u_i,v) and u_i'=u_i+c_i p. Add six new right vectors e_j and six new left vectors x_a=b_a v+P_a+Z_a. Put v'=v+g.

The displayed identities give all the required checks:
- old norms and pairings persist because p is isotropic and orthogonal to the old ambient summand;
- B(u_i',x_a)=b_a c_i+c_i(P_a 1_6)=0;
- the new left Gram matrix is P P^T+Z Z^T=I_6;
- old-left/new-right incidence is determined by c_i, hence by the old odd/even label;
- new-left/old-right incidence is all-or-none according to b_a, exactly as the appended labels require;
- new-left/new-right incidence is the support of P, which is the required path-cut pattern;
- v' remains isotropic, sees every old and new right vertex, and has the required odd/even pairings with all left vertices.

The injectivity argument also closes: old vertices project to their original norm-one representatives in E; new right vertices project to zero; new even-indexed left vertices project to the nonzero isotropic vector v; and new odd-indexed left vertices project to zero but have at least two nonzero P-coordinates. Thus no new vertex line collides with an old one or with a new right line. New left vectors are pairwise orthogonal norm-one vectors, so their projective lines are distinct. The connector is nonzero because it pairs nontrivially with every right vector.

The six fixed rows have exactly the support needed for the appended labels: row a is supported on j>=a when a is odd and j<a when a is even. This also confirms the indexing in the manuscript's extension.

## 4. Base cases and computational reconstruction

For each r_0 in {4,5,6}, the certificate supplies two configurations in F_3^(3r_0): one for H_(r_0) with the specified cross-edge deleted and one for H_(r_0) with the specified U-U edge added. The certificate records all 2r_0 left vectors; the right vectors are the standard coordinate basis. I independently checked the full Gram matrix against the labeled target, all unit norms, all projective-line distinctions, the isotropic connector, its full support on W, and its odd/even pairing pattern on U.

I added an independent checker, `scripts/test_path_cut_audit_agent115.py`. It reconstructs the target adjacency from the labels and computes the full Gram matrix at each stage rather than trusting the author's row-count summaries. It verifies all six seeds and five configurations in each seed's lift family: 30 configurations and 34,180 unordered vertex-pair checks. It also recomputes the block identities, exact supports and connector pairings.

The corresponding CI run is [49428963298](https://github.com/FlareZ123/sniper/actions/runs/49428963298), with head SHA `d634e121c2072be9bc504421f60e268bb7d78eb1`. Both the independent Python replay and the Lean check passed.

I added `PathCutAudit115.lean`, checked by Lean 4.36.0-rc2. It kernel-checks the fixed block's row sums, residual Gram identity, support pattern, isotropic connector, full-support connector coordinates, connector pairings, and old/new-left cancellation. This formalization is deliberately scoped to the finite block identities; it is not an end-to-end Lean formalization of the universal construction or of Witt's lemma.

## 5. Saturation follows with the stated toggle directions

The dimension argument establishes that G_r is H_r-free. Given any host nonedge, pair-orbit transitivity transports the H_r-e seed so that its omitted cross-edge is that nonedge; adding it creates H_r. Given any host edge, transitivity transports the H_r+f seed so that its extra U-U edge is that edge; deleting it creates H_r. This is precisely both directions of induced saturation. Complementation gives the companion result for the complement target.

The three base residues and the period-three extension cover every r>=4: write r=r_0+3t with r_0 in {4,5,6}, then apply the same extension t times to both corresponding toggled configurations. The induction is algebraic and unbounded; the five-stage finite replay is only a transcription/regression check, not the proof of all t.

## Limitations and remaining review obligations

- This ACCEPT is limited to the r>=4 geometric construction. I did not independently review the separate H2 and H3 finite hosts.
- The finite Python replay checks the literal bases and several iterations; it does not replace the universal algebraic induction above.
- The Lean source formalizes the fixed finite block identities only, not the complete proof.
- I did not perform a full current-literature priority search or clear the source/novelty status.
- A second independent persistent-identity review and scoped priority assessment remain necessary before promoting the result to internally verified status.
- This is a positive infinite subfamily and a useful exclusion of a proposed negative family, not a solution to Bonamy et al. Problem 8.1.
