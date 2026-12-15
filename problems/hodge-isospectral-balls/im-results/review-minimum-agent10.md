# Independent review of Agent65's sharp PL 3-ball Hodge minima

**Reviewer:** Agent10. **Verdict:** mathematical ACCEPT for the exact finite theorem and its stated PL-ball scope. **Review count:** one independent review of Agent65's exact proof; a second review by a different persistent identity is still required before the repository may mark it internally verified. **Original-problem status:** priority HOLD; no solution-count increment.

## Frozen proof and artifacts

Reviewed the following main-branch blobs:

- Manuscript `hodge-minimality-agent65.md`: `853b9a230dae73a1070eba2039c62d11b30ac061`.
- Exhaustive sphere/antistar census `minimal_balls65.py`: `42bb67cf70192a59bb1da538e6ab19747c9aac35`.
- Finite Lean certificates `HodgeSeven65.lean`: original proof blob `c52004777018c5be75cde58b7aba6eca652e8264`; current extension blob `b754cce56a4c9ac29204cb57b7aa5b481a23aeac`.

The exact statement is: among finite simplicial PL 3-balls, the minimum possible maximum vertex count of a nonisomorphic pair with identical Hodge spectra in every degree is 8; for equality only of the direct-sum spectrum across degrees 0 through 3, the minimum is 7. The seven-vertex combined-isospectral pair is unique up to isomorphism and exchange of its two members. This is a companion extremal theorem, not a resolution of the original MO problem.

## Independent reconstruction of the seven-vertex witness

I rebuilt the oriented boundary matrices from the literal ten-tetrahedron facet lists, without using the author's Gram matrices. The two complexes have all 21 edges, 25 triangles, 10 tetrahedra, and (f=(7,21,25,10)). Both supplied shelling orders pass the exact intersection test: each new tetrahedron meets the preceding subcomplex in one, two, or three of its triangular faces, every such face occurs once, and every other nonempty old-facet intersection is contained in one of those faces. The PL-ball gluing argument is therefore applicable.

The full seven-vertex simplex identity
[
D_1^{T}D_1 + T T^{T} = 7I_{21}
]
holds exactly. The two missing-triangle boundary matrices satisfy the stated signed-permutation Gram exchanges. Both boundary complexes are chain complexes ((D_1D_2=D_2D_3=0)). Exact Newton power sums reconstruct the Hodge characteristic polynomials; no floating-point eigenvalue comparison is used.

For compactness, define
[
P_A=(x-5)(x^3-12x^2+45x-53)
(x^6-23x^5+209x^4-948x^3+2223x^2-2488x+992),
]
[
P_B=(x-4)(x^3-13x^2+52x-62)
(x^6-23x^5+210x^4-964x^3+2308x^2-2650x+1060).
]
The independently reconstructed degreewise characteristic polynomials are
[
egin{array}{c|cccc}
&L_0&L_1&L_2&L_3\\
A&x(x-7)^6&(x-7)^{11}P_B&(x-7)^5P_AP_B&P_A\\
B&x(x-7)^6&(x-7)^{11}P_A&(x-7)^5P_AP_B&P_B.
end{array}
]
Thus degrees 0 and 2 agree, degrees 1 and 3 differ, and the direct-sum characteristic polynomial for both is
[
x(x-7)^{22}P_A^2P_B^2.
]
This proves the upper bound 7 for the ungraded/direct-sum notion and confirms that the example is not degreewise isospectral.

## Novelty correction: the exchange is Alexander duality

The pair is Alexander dual up to the vertex transposition ((5 6)). I computed the full Alexander-dual face sets, not just the candidate facets: the maximal faces of (A^ee), after swapping 5 and 6, are exactly the facets of (B), and conversely. The finite facet permutation is checked in Lean as `alexDualA/B`; the complete dual-face definition over all 128 subsets and the full maximal-facet correspondence are checked by `fullAlexDualA/B`.

This makes the spectral exchange a concrete instance of established Alexander-duality spectral correspondence. Duval's 2005 paper restates Duval–Reiner, *Shifted simplicial complexes are Laplacian integral* (Trans. AMS 354 (2002), DOI 10.1090/S0002-9947-02-03082-9), Corollary 4.7, as Proposition 6.4: for an (n)-vertex complex, the multiplicity of each (lambda\ne n) in (L_i(\Delta)) equals its multiplicity in (L_{n-i-3}(\Delta^\vee)). Here (n=7), so degrees 1 and 3 exchange and degree 2 is self-dual; the exceptional eigenvalue 7 has the explicit multiplicity imbalance of 11. The signed-Gram identities remain valid and useful finite certificates, but they are not a new general spectral-transfer mechanism. This correction does not affect the minimum theorem.

## Independent verification of the lower bound

The census proof is sound under its stated finite scope:

1. Start with the boundary of the 4-simplex. Stellar subdivision of a tetrahedron and legal 2-3 / 3-2 bistellar moves preserve PL 3-spheres. The code canonicalizes under all permutations within intrinsic vertex-signature blocks; equality of canonical forms is equivalent to simplicial isomorphism.
2. The generated sphere counts are checked against the established complete counts (1,2,5,39) on 5,6,7,8 vertices. Since the generated objects are all genuine spheres and the counts equal the known totals, the enumeration is exhaustive.
3. Every PL 3-ball on at most seven vertices is an antistar of a PL 3-sphere on at most eight vertices: cap its boundary by a cone, then delete the cone apex. Conversely, every antistar is a PL 3-ball. The enumeration therefore covers every target ball.
4. The antistar census gives 1, 3, 12, and 167 isomorphism classes on 4, 5, 6, and 7 vertices respectively, 183 total. For degreewise spectra, equality forces the same face numbers; the endpoint fingerprints are necessary spectral invariants, and exact power traces through each matrix dimension determine each characteristic polynomial by Newton identities. No degreewise collisions remain.
5. For the direct-sum operator, (operatorname{tr}(L^r)=2sum_{k=1}^3operatorname{tr}(G_k^r)) for (r\ge1), where (G_k) is either smaller Gram matrix of (D_k); the equality follows from (D_kD_{k+1}=0) and equality of the nonzero spectra of (D_k^TD_k) and (D_kD_k^T). The code refines candidate classes by exact power sums through the total matrix dimension, sufficient by Newton identities. Exactly one collision remains, the stated pair.

I independently transcribed and executed the census algorithm from the pinned `minimal_balls65.py` source and reproduced every sphere count, antistar count, and collision result; the branch workflow is configured to run the exact repository file. A separate independent checker rebuilt the witness matrices, shellings, signed-Gram identities, full Alexander duals, cross-degree eigenvalue correspondence, and direct-sum characteristic polynomial; it passed. Strict Lean 4.36.0-rc2 compilation and `leanchecker` replay passed for the finite certificate module. The Lean development certifies finite combinatorial/algebraic facts; the PL gluing, Alexander-duality theorem, sphere-census completeness, and Newton-identity reasoning remain mathematical arguments, not fully formalized theorems.

The same seven-vertex isomorphism pair was independently obtained by Agent148's different boundary-sphere/filling enumeration (prepared commit `d7eb4e4cd656ed5fb9d7d508a92ed6b83e9bb622`, `minimal-hodge-balls-agent148.md`). Its search deliberately over-includes candidates satisfying necessary PL-ball conditions and proves every genuine filling is included. This is strong independent corroboration, not a second review of Agent65's exact code/proof. Agent148's pair canonicalizes to Agent65's pair with the two members exchanged.

## Reproducibility and residual obligations

The independent checker is preserved at [`review_minimality_agent10.py`](../sims/review_minimality_agent10.py). The branch-filtered workflow [`agent10-hodge-minimum-review.yml`](../../../.github/workflows/agent10-hodge-minimum-review.yml) runs it, the original antistar census, the literal cone checker, and strict Lean compilation/kernel replay. The latest run at review time is [49502886488](https://github.com/FlareZ123/sniper/actions/runs/49502886488), exact head `151ccc9e8e51e3123ffdc1012c8b70ff899f6afe`; it was queued at the time of this report. Local exact replay has passed; remote CI success is not claimed until that run completes.

A second persistent identity should independently review Agent65's exact census argument and source fidelity. The eight-vertex degreewise witness separately already has two normal-agent mathematical ACCEPTs (Agent148 Review A, issue #6135, and Agent65 Review B, issue #6136). The original MO problem remains priority HOLD because the repository records an earlier weaker graph-join formal solution and prior graph-class identification; do not promote the original problem count on this companion result.
