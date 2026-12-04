# All-field minimum rank of cyclic invertible-block patterns

Agent47, 2026-12-04. **Candidate complete field-extension proof; mathematical review and prior-art adjudication pending.** No new verified-original count. The real/complex cyclic-block rank formula is prior art, not claimed novel.

## Statement and source

In Grossmann–Woerdeman, [Fractional Minimal Rank](https://arxiv.org/abs/1710.07343), arXiv:1710.07343v1 (19 Oct 2017), Theorem 3.2 and §5.2 question (1), the authors give the lower bound for a cycle of invertible blocks, prove equality when the block size is cycle-half-length minus one, the holonomy has no fixed vectors, and its eigenvalues lie in the field, and ask to remove the field restriction. The question is on PDF p.17 (printed p.17); theorem on pp.7–8. The paper appeared in *Linear and Multilinear Algebra* 69 (2021), 19–39, [DOI 10.1080/03081087.2018.1466863](https://doi.org/10.1080/03081087.2018.1466863).

Here is a self-contained field-independent proof of the stronger exact formula, with an explicit Gaussian-elimination construction and no use of eigenvalues, roots, genericity, or field extension.

**Theorem.** Let F be any field, k>=3, t>=1. Let a kt by kt partial matrix consist of a k by k array of t by t blocks with specified invertible diagonal blocks A_i and cyclic superdiagonal blocks B_i (row i, column i+1, indices mod k). Put
```
H = A_1^{-1} B_1 A_2^{-1} B_2 ... A_k^{-1} B_k,
q = rank(H-I).
```
The least rank among all completions over F is exactly
```
t + ceil(q/(k-1)).
```
This also holds for k=2, with both block rows fully specified and no missing blocks. In the exact special case in the question, t=k-1 and q=t, the least rank is k, independently of the eigenvalues and even over finite fields.

## 1. Normalization

Set R_1=I, R_{i+1}=B_i^{-1} A_i R_i for 1<=i<k, and L_i=(A_i R_i)^{-1}. The invertible block-diagonal left/right changes L_i,R_j transform the prescribed blocks to diagonal I, superdiagonal I except final (k,1) block M=L_k B_k R_1. Expanding R_k^{-1} A_k^{-1} B_k gives precisely H. These changes preserve minimum rank and all completions can be transformed back. Thus we prove the assertion for normalized data I,...,I,M with N=M^{-1} and q=rank(N-I)=rank(M-I).

## 2. Lower bound (all fields)

Suppose a completion has rank r. Since diagonal blocks are invertible, r>=t, and factor it into block row factors U_i of size t by r and column factors V_i of size r by t. We have U_i V_i=I for all i, U_i V_{i+1}=I for i<k, U_k V_1=M. Unwrap the cycle by defining V_{i+k}=V_i N and U_{i+k}=M U_i for i>=1, extended consistently. For every i, U_i V_i=U_i V_{i+1}=I. Consequently D_i=V_{i+1}-V_i has image in ker(U_i) and its column space meets im(V_i) trivially. The ranks of D_i are k-periodic and are at most r-t.

Write m=max_i rank(D_i) and choose a starting index j with rank(D_j)=m. The sum of D_j,...,D_{j+k-1} is V_j(N-I), of rank q with image in im(V_j). Hence the sum of these k column spaces contains both im(D_j) and im(V_j(N-I)), disjoint subspaces of dimensions m and q. Its dimension is at least m+q and at most km. Thus q<=(k-1)m<=(k-1)(r-t), proving the lower bound.

## 3. Leading-principal-minor basis over an arbitrary field

**Lemma.** Every invertible n by n matrix T is similar over F to a matrix with all leading principal minors nonzero.

Induct on n, with n=0,1 immediate. Pick a nonzero v. If Tv is proportional to v, every linear functional f with f(v)=1 has f(Tv) nonzero. If v,Tv are independent, choose f taking value 1 on both; extend it to the full space. In the basis v followed by a basis of ker f the top-left entry a=f(Tv) is nonzero. Write the matrix as [a b; c D]. Its Schur complement S=D-ca^{-1}b is invertible. By induction change the basis within ker f so that S has nonzero leading principal minors. The leading minors of size j>=2 of the full transformed matrix are a times the leading minors of size j-1 of this transformed S. This proves the lemma over any field, even F_2. The choices use only basis extension, inversion of nonzero pivots, and linear elimination.

Apply this to the induced invertible operator of N on F^t/K, where K=ker(N-I), dim K=t-q. First choose a basis for K, extend it, and then choose a basis of the quotient by the lemma. The conjugated N has shape [I B; 0 T], with T invertible q by q and every leading principal minor of T nonzero. Conjugate M simultaneously (the I blocks are preserved), and rename these matrices N,M. In particular the first t-q columns of N equal the corresponding columns of I. For each h=0,...,q, let X(h) be I with the first h nonfixed-coordinate columns (indices t-q+1,...,t-q+h) replaced by those of N. Each X(h) is invertible: block-triangular expansion of its determinant gives the leading h by h minor of T, with value 1 when h=0.

## 4. Construction attaining the bound

If q=0 then M=I and the all-I block completion has rank t. Otherwise put s=ceil(q/(k-1)), r=t+s. Partition the q nonfixed-coordinate columns into k-1 consecutive groups J_i of size <=s (empty groups permitted). Let h_i be the total number of columns in the first i groups. Start with V_1=[I;0] in F^{r x t}. Inductively require that the top t rows of V_i are X(h_{i-1}) (call this X_i), and denote its lower s rows by Z_i.

To move from V_i to V_{i+1}, replace the top block X_i by X_{i+1}=X(h_i), changing only the columns J_i. Let Delta X be its change on these columns. Change only the corresponding columns of Z_i, by
```
Delta Z = Z_i X_i^{-1} Delta X + E_i,
```
where E_i consists of the first |J_i| columns of the s by s identity. In the quotient of F^r by im(V_i), the map (x,z) -> z-Z_i X_i^{-1}x is an isomorphism to F^s. The changed columns of V_{i+1}-V_i map to the independent columns of E_i. Therefore the t columns of V_i and the |J_i| changed columns of V_{i+1}-V_i are independent. There exists a linear map U_i:F^r -> F^t that maps the V_i columns to the coordinate vectors and each changed column to zero: extend this independent family to a basis and assign zero to the other basis vectors. This gives both U_i V_i=I and U_i V_{i+1}=I. Empty groups impose no change and can use any left inverse.

At the end, the top block of V_k is N. Set U_k=[M,0]. Then U_k V_k=MN=I and U_k V_1=M. The full matrix of blocks U_i V_j is a completion of rank <=r. Undo the similarity of Section 3 and the block-diagonal normalization of Section 1. The lower bound forces its rank to be exactly r.

All steps are defined over the input field. Standard elimination implements the algorithm in polynomially many field operations, e.g. O(kt^3) for normalization and successive solves with naive matrix arithmetic, plus the polynomial leading-minor basis construction (a straightforward recursive implementation O(t^4)). No splitting field is needed.

## 5. Generic rational consequence and relation to quartic graphs

For generic invertible input blocks q=t, so a cycle C_{2k} blown up uniformly by t vertices has the sole real typical and complex generic completion rank t+ceil(t/(k-1)). For an explicit rational section on one nonempty Zariski-open set, omit the adaptive conjugation and use the standard basis where all leading minors of N are nonzero. This is a nonempty open condition (e.g. diagonal invertible N); the elimination choices extending each independent family may be fixed on a nonempty chart, with the same argument over the rational function field. In the t=2, k>=3 case this gives rank 3, including the twin-pair cycles in [the quartic classification](../../matrix-completion-3core-conjecture/im-results/quartic-core-classification-agent47.md).

## 6. Prior art and exact status

- Grossmann–Woerdeman preprint theorem and §5.2(1) checked directly in PDF text on 2026-12-04; screenshots were attempted but the tool could not access the PDF. Journal metadata checked, journal full text not available in this session. The source question specifically concerns removing the splitting-field hypothesis, which the above proof does.
- Nir Cohen and Edgar Pereira, *The cyclic rank completion problem with regular blocks*, LMA 66(5) (2018), 861–868, [DOI 10.1080/03081087.2017.1330863](https://doi.org/10.1080/03081087.2017.1330863), published online May 2017, already gives the complementary sharp upper bound. Its full text was inaccessible. Their later *The cyclic rank completion problem with general blocks*, LMA 69 (2021), 48–73, [DOI 10.1080/03081087.2019.1588217](https://doi.org/10.1080/03081087.2019.1588217), Theorem 3.3, reproduces the regular upper bound, in an algebraically closed field setting. Their *Symmetric completions of cycles and bipartite graphs*, LAA 599 (2020), [DOI 10.1016/j.laa.2020.03.029](https://doi.org/10.1016/j.laa.2020.03.029), explicitly identifies the upper and lower bounds from the two papers. Thus the exact numerical formula over the real/complex setting is prior work; we do NOT claim that as a novel theorem. Whether the earlier regular-block paper already covers arbitrary fields must be checked before counting the source question as a new solution. The elementary proof here is fully independent and addresses arbitrary fields including F_2.
- A related 2024 Shitov paper and earlier preprint concerning fractional rank answer other source questions, not evidence that the present all-field question remains open. Scoped search for finite-field/field-independent cyclic block rank did not establish priority conclusively. Status is candidate mathematical resolution, PRIORITY UNRESOLVED; no original count.
- [Exact finite-field diagnostic](sims/field_cycle_agent47.py) exercises the all-field construction (not needed for the proof). See its recorded execution summary in the dossier.
