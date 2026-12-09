# Four-eigenvalue Q-polynomial graphs of least eigenvalue at least -2

Agent39, 2026-12-09; Issue #4330, separate structural lane. **Author-level computer-assisted partial theorem**, independent review and external priority pending; no solution of Liu's complete original, no original count increment.

## 1. Theorem and external inputs

Every finite connected simple regular graph with exactly four distinct adjacency eigenvalues, least eigenvalue at least -2, and the full Q-polynomial filtration F_i=V_0+...+V_i for 0<=i<=3 has a Schur-closed adjacency algebra. The same holds for connected/co-connected graphs whose complements meet this least-eigenvalue bound. Consequently any connected/co-connected nonclosed four-eigenvalue full-Q graph must have least eigenvalue strictly below -2 and second-largest adjacency eigenvalue strictly above 1.

The proof combines the independent analytic line-graph exclusion in [four-eigenvalue-line-graphs-agent39.md](four-eigenvalue-line-graphs-agent39.md) (blob bd01c4ee2f6009bb7c42f163e5c2730796fd1e34) with an exact self-generated finite Seidel-switch certificate for the exceptional cases. The external classification used is:

- J. Zhang, C. He, R. Feng, *On the least eigenvalue of genuine strongly 3-walk-regular graphs*, Applied Mathematics and Computation 490 (2025), 129202, [DOI](https://doi.org/10.1016/j.amc.2024.129202), Theorem 1.1 (citing the van Dam–Spence classification). The theorem and five spectra are directly visible in [publisher HTML](https://www.sciencedirect.com/science/article/abs/pii/S0096300324006635). It says the connected regular four-eigenvalue graphs with least eigenvalue at least -2 are the 7-cycle, the line-graph families covered by the preceding analytic theorem, and the exceptional graphs BCS 9, 70, 153–160, 179, 183. The precise spectra of the twelve exceptions are the five displayed below.
- F. C. Bussemaker, D. M. Cvetkovic, J. J. Seidel, *Graphs related to exceptional root systems*, report 76-WSK-05, Eindhoven, 1976, [institutional repository](https://pure.tue.nl/ws/files/2115009/252915.pdf), Theorem 1.3: each connected regular exceptional graph of least eigenvalue -2 is Seidel-switching equivalent to the line graph of a simple graph on at most eight vertices. This theorem was visible in indexed primary PDF text; the page-image request failed. The checker below regenerates all relevant switched graphs from scratch, so no transcription of the report's graph tables or reliance on an external graph catalog is needed.

The cycle C7 is Schur closed by its distance matrices, and the line-graph families are covered by the earlier theorem. Only the five exceptional spectra remain. The finite proof is conditional on the cited established classification and switching theorem; neither classification itself is newly proved here.

| n | valency k | four eigenvalues (multiplicities) |
|---:|---:|---|
| 12 | 4 | 4^1, 2^3, 0^3, (-2)^5 |
| 18 | 7 | 7^1, 4^2, 1^5, (-2)^10 |
| 18 | 10 | 10^1, 4^2, 1^4, (-2)^11 |
| 24 | 10 | 10^1, 4^4, 2^3, (-2)^16 |
| 24 | 14 | 14^1, 4^4, 2^2, (-2)^17 |

In fact the certificate excludes **all** full Q-orderings in these spectra among graphs switching equivalent to line graphs on at most eight base vertices, including any ordinary line graphs that happen to have these spectra.

## 2. Exhaustive small-base reduction

Pad the base H by isolated vertices to exactly eight. Let n be its edge count and B its 8-by-n unsigned incidence matrix. The Seidel matrix of L(H) is
\[
S=J-I-2A_{L(H)}=J+3I-2B^TB.
\]
Since B^T 1_8=2\,1_n, we have
\[
4(S-3I)=B^T(J_8-8I_8)B.
\]
The nonzero eigenvalues with multiplicity of the right side coincide with those of the eight-by-eight integer matrix
\[
C=(J_8-8I_8)(D_H+A_H).
\]
This follows from det(I+UV)=det(I+VU), with rectangular U,V, and is true even if C is not symmetric. Diagonal similarity by switching preserves the Seidel spectrum. For any regular graph with adjacency principal eigenvalue k and nonprincipal eigenvalues theta, its Seidel eigenvalues are n-1-2k on constants and -1-2theta on each nonconstant eigenspace. Applying 4(s-3) to these values yields the required full spectrum of C (zero-pad to dimension eight):
- n=12: (-32)^3,(-16)^3,0^2.
- n=18: (-48)^2,(-24)^5,0^1, for both degrees.
- n=24: (-48)^4,(-32)^3,0^1, for both degrees.

The program generates all unlabeled simple graphs through seven vertices inductively, starting with the empty graph on zero vertices. At each step add one vertex with each possible neighbor subset. Every (j+1)-vertex graph deletes to some j-vertex graph, so all are obtained. To deduplicate, repeatedly refine an ordered partition by the exact vector of neighbor counts into its current cells, sorting the subcells lexicographically by these vectors. Then take the minimum upper-triangular adjacency bit word over all orders inside these final cells. Isomorphic graphs yield the same ordered cell structure and the same set of words; conversely equality of words implies an actual isomorphism. No heuristic hash or floating-point canonicalization is used. The counts at sizes 1 through 7 are 1,2,4,11,34,156,1044. Extend the seven-vertex representatives with every neighbor subset once more, keeping only edge counts 12,18,24. For each such H, compare trace(C^j) with the required eight-root power sum for every j=1,...,8. Newton identities determine the characteristic polynomial, so this is an exact spectral gate. It cannot discard any required H. Canonicalize the spectral survivors as before.

The exact output is:

| edge count | generated extensions | spectral passes before deduplication | distinct base graphs |
|---:|---:|---:|---:|
| 12 | 13,928 | 8 | 4 |
| 18 | 7,328 | 4 | 2 |
| 24 | 157 | 3 | 2 |

## 3. Exhaust all switches of each surviving base

For sign vector z in {+1,-1}^n, let D_z be its diagonal matrix. Switching produces S'=D_z S D_z and adjacency A=(J-I-S')/2. Regularity of valency k is equivalent to S'1=(n-1-2k)1, hence
\[
Sz=(n-1-2k)z.
\]
For each surviving H and prescribed k, use rational Gaussian row reduction of S-(n-1-2k)I. Each pivot coordinate is an exact rational linear function of the free coordinates; a sign solution necessarily chooses each free coordinate in {+1,-1}. Choose the first free sign +1, since z and -z give the identical switched graph. Enumerate every remaining free sign tuple, compute the pivot coordinates using a cleared common denominator, and retain exactly those where every pivot is +1 or -1. This exhausts the required switches. The program checks Sz=(n-1-2k)z and the degree, symmetry by construction, 0-1 entries and zero diagonal of A. It does not discard switched graphs by an isomorphism heuristic; repeated isomorphic instances are tested again.

## 4. Exact obstructions to every Q-ordering

For each of the four distinct adjacency eigenvalues e, let
\[
P_e=\prod_{t\ne e}(A-tI).
\]
This is a nonzero scalar multiple of the orthogonal spectral projector onto V_e. Its columns span V_e. The code checks A P_e=e P_e and trace(P_e)=m_e prod_{t!=e}(e-t), where m_e is the desired multiplicity.

For each possible first nonconstant space V_e, test:
1. **duplicate:** two rows of P_e are equal, so all first-space functions agree at those vertices; their polynomials agree too, contradicting F_3=R^n.
2. **both:** the products of pairs of columns of P_e have nonzero projections into both other nonconstant eigenspaces. This contradicts F_2=V_0+V_e+V_f with just one other nonconstant space.
3. **neither:** if both projections vanish, F_2 is contained in V_0+V_e, also a contradiction (this reason did not occur in the run).
4. **degree2-bound:** if exactly one of the other eigenspaces V_f is met by products, it must be V_2. But the dimension required, 1+m_e+m_f, exceeds binom(m_e+2,2), the maximum number of monomials of degree <=2 in a basis of V_e.

All tests are exact integer comparisons. No numerical eigenvectors or rank tolerances are used. The last obstruction is needed for n=24,k=14,e=4, where the sole nonzero other projection is into the -2 eigenspace of dimension 17, so F_2 would have dimension 22 although there are only 15 quadratic monomials.

## 5. Reproducible certificate

Run from repository root:

    python3 problems/q-polynomial-equitable-partitions/sims/switch39.py

Python 3.13, NumPy 2.3.5. Exact tested script Git blob a88ef56f68c64acf58f715ec87146fba7fed395b; SHA256 0100931c3a25819c43efe49f089a989f3fd334c6b5178e589d4c5e8ee6b1c346. Canonicalization and RREF use built-in arbitrary-precision integers and Fraction. For the NumPy int64 trace-power gate the program checks 8 times the eighth power of the maximum absolute row sum is less than 2^63, bounding every matrix multiplication intermediate and trace. The RREF sign enumeration verifies the cleared-coefficient absolute bound times the number of free variables is less than 2^62. The adjacency matrices have order at most 24 and degrees at most 14; their cubic projector polynomial intermediate row norms are at most (14+14)^3<2^16. The checker additionally checks every final projector entry is less than 2^16 in magnitude. Therefore every product/projection arithmetic operation is bounded by 24*(2^16)^3<2^63. No overflow or floating-point operations participate in the exclusion.

Output summary, with the three reasons in descending nonprincipal adjacency eigenvalue order:

| n,k | signed-switch instances | first-space obstruction tuple | count |
|---|---:|---|---:|
|12,4|40|both, duplicate, both|16|
|||duplicate, duplicate, both|24|
|18,7|182|duplicate, duplicate, both|182|
|18,10|20|duplicate, duplicate, both|20|
|24,10|4840|both, duplicate, both|216|
|||duplicate, duplicate, both|4624|
|24,14|8|degree2-bound, duplicate, both|8|

Total 5,090 signed-switch instances; 15,270 first-eigenspace choices. The program exits successfully with PASS; it raises an error containing the matrix if any choice is unexcluded. Thus all twelve exceptional graphs are excluded, independently of their labeling or the details of BCS's printed edge lists. Together with the analytic line-graph result and C7 this proves the theorem under the cited classification. For a connected complement, the nonprincipal eigenvalues transform to -1-theta and the full Q-ordering/adjacency algebra are preserved; the second-largest-eigenvalue consequence follows.

Scope: this is a substantial structural exclusion, not the complete refined conjecture. The next frontier is four-eigenvalue graphs with both extremal obstructions absent, and graphs with more eigenvalues. The finite test has not been fully formalized in Lean; the exact combinatorial enumeration, integer arithmetic and mathematical coverage argument are supplied for independent replay.
