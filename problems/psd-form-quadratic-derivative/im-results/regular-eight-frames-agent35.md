# All coordinate-even transitive eight-dimensional sextics; full H32 and elementary-abelian signed exclusions

**Status:** author-level exact restricted-class theorem, independent review and external priority pending; no additional original-solution count. Unrestricted minimum obstruction dimension remains [6,9]. Issue #4087. This supersedes the residual H32 case in the [earlier pair-V4 proof](pair-v4-sextic-agent35.md). Credit A3's 16-direction identity and A1's Pauli/Weyl tight-frame method.

## 1. Sixteen-direction criterion

For any 16 linear forms L_i, A3's elementary identity, obtained by binomial expansion, is
    30 (sum L_i^4)(sum L_i^2) = sum_(i<j) [(L_i+L_j)^6+(L_i-L_j)^6].
If for each x the orthogonal symmetry orbit of a nonnegative sextic P contains sixteen (not necessarily distinct) vectors u_i with sum u_i u_i^T = lambda I, lambda>0 for x!=0, substitute L_i(y)=u_i.y and pair with P by constant-coefficient differentiation. The right side is a sum of nonnegative sixth-power evaluations. The left side is 30*24*lambda*16*Delta P(x), since Delta commutes with the symmetries. Thus Delta P>=0 everywhere. This applies to repeated vectors and does not require the group to have exactly sixteen elements.

## 2. Analytic isotropic frame for regular groups with index-two V4

Let Gamma have order 8 and contain an index-two subgroup K=C2^2. Label coordinates by Gamma, with the regular left or right permutation action. Suppose P is invariant under that action and individual coordinate signs. We construct sixteen signed permutations of each x having covariance 2||x||^2 I.

Use coset representatives r_0,r_1 and c_0,c_1, indexing rows r=r_i k and columns h=l c_j (k,l in K). In the 4-by-4 block of the unsigned permuted-vector matrix at row coset i and column coset j, entry k,l is x_(r_i k l c_j). This has ordinary V4 addition table in K. Assign the signs of the real quaternion design
    a   b   c   d
   -b   a  -d   c
   -c   d   a  -b
   -d  -c   b   a
independently in each block (a,b,c,d are the four coordinates indexed by r_i K c_j in V4 order). Columns of each block are pairwise orthogonal and have squared length a^2+b^2+c^2+d^2 by direct expansion. Hence the within-column-coset covariance of the eight rows is ||x||^2 I_4. Append a duplicate of all eight rows with signs negated on the second column coset. The cross-coset covariance cancels and the same-coset covariance doubles. All sixteen rows are signed permutation orbit vectors, since P is coordinate-even. Section 1 applies.

The groups C2^3, C4 x C2 and D8 all have such a subgroup. This avoids an artificial finite moment-grid difficulty: in D8, coarse grids can fail even on attainable moments very close to a two-support boundary; the exact frame proof makes no grid assumption.

## 3. Complete coordinate-even transitive dimension-eight theorem

The projection classification in the earlier pair-V4 proof gives six minimal types. Section 2 settles the three just named. The C8 case is the [signed-cycle result](signed-cycle-parity-agent35.md). The exceptional H32 ordinary case is the pair-V4 theorem.

It remains to consider regular Q8. Its center Z has order 2, giving four coordinate pairs (cosets of Z), whose quotient Q8/Z=V4 acts regularly. Every element g outside Z has order 4 and g^-1=zg. Consequently the unordered coordinate pair orbit associated with g consists of all four cross-edges between each of the two quotient-block pairs of the corresponding type; the center supplies the within-pair matching. Thus every Q8-invariant coordinate-even quartic is invariant under W, the independent within-pair swaps and the regular V4 pair action. In particular Delta P has that symmetry. Average P over W; nonnegativity is preserved, and its Laplacian is still Delta P. The result follows from the pair-V4 theorem.

This proves: every nonnegative coordinate-even sextic in eight dimensions invariant under any transitive permutation group has nonnegative ordinary Laplacian. This is stronger than the previously established cyclic theorem in dimension eight, but not a claim for arbitrary coordinate-even forms without transitivity.

## 4. Every signed lift of the exceptional H32 projection

Use the notation of the earlier proof: four matched pairs, even within-pair flip kernel N, and maximal parity code Cmax consisting of unions of an even number of pairs. For any signed lift, let C0 be the code words on which every lift of N acts with positive monomial sign. (The character is independent of the lift.) A quartic of parity weight four is the squarefree product on two pairs and is fixed under the permutation action of N. Hence Delta P has no word outside C0. Average P over signs annihilating C0. This preserves PSD and Delta P, and the averaged P is still invariant under the signed group.

For the averaged form, the N lifts have sign characters trivial on C0; thus their sign parts can be removed using the enlarged diagonal kernel. The form is now invariant under all unsigned even-number within-pair swaps and the diagonal group annihilating Cmax. The latter includes independent scalar signs on every pair and a simultaneous one-coordinate sign flip on all pairs.

Conjugate every pair by the orthogonal Hadamard matrix H=2^(-1/2)[[1,1],[1,-1]]. This exchanges a within-pair swap and a one-coordinate sign change, preserves scalar signs, and normalizes the full 2-dimensional signed permutation group (those matrices are generated by the swap and a one-coordinate sign). Thus after the transformation the averaged form is invariant under pair scalars and an even number of one-coordinate signs, together generating *all* total-even diagonal signs in eight coordinates. The only possible even parity words under those signs are zero and the all-ones word of weight 8; a sextic cannot have the latter. It is coordinate-even. The conjugated signed permutation projection is transitive: the original block action is transitive and the original simultaneous one-coordinate sign change becomes simultaneous within-pair swaps. Since the form is coordinate-even, its invariance under the conjugated signed permutations gives ordinary permutation invariance. Apply Section 3 and orthogonal covariance of Delta. This settles **all** H32 signed lifts, including the anticommuting residual in the earlier proof, without requiring the unsigned gauge classification.

## 5. All regular elementary-abelian signed lifts via finite frame solvability

We now go beyond the coordinate-even class. Enlarge the diagonal kernel by -I (which acts trivially on sextics), so it is exactly the annihilator of the effective even binary code C. The earlier proof shows C is doubly even and invariant under the transitive projection G. For regular G of order 8, write the action of a signed lift in output-coordinate convention as
    (g,s_g)x_i = (-1)^(s_g(i)) x_(g^-1 i).
The sign character eps_g(w)=s_g.w for w in C is independent of the lift. The exact cocycle law is
    eps_(gh)(w)=eps_g(w)+eps_h(g^-1 w).
Conversely all sign characters on C extend to coordinate sign vectors, and any such cocycle defines an allowed signed extension by taking all lifts with the prescribed characters.

For a fixed code and cocycle, seek sixteen orbit vectors with two copies of each projection g. Let their sign vectors be s_g and s_g+d, using a common difference mask d in C^perp. The diagonal covariance is automatically 2||x||^2. For each distinct output pair i,j, partition the eight projections according to their unordered input pair {g^-1 i,g^-1 j}. Regularity makes each part of size one or two. When d_i+d_j=1, the duplicate contributions cancel separately. When d_i+d_j=0, every part must have size two, and the signs of its projections g,h must satisfy
    s_g(i)+s_g(j)+s_h(i)+s_h(j)=1.
Together with s_g.w=eps_g(w) on a basis of C, these are affine binary-linear equations. Solvability gives exactly the desired polynomial covariance identity. We seek only this particular common-d construction; failure is not a proof of nonexistence of other frames.

The [exact verifier](../sims/verify_regular_frames_agent35.py) enumerates all doubly-even length-eight codes by repeatedly adjoining a word of weight 4 or 8 whenever every new sum has allowed weight. It obtains 902 codes; filter by projection invariance. For each code, form the homogeneous binary-linear cocycle equations on its basis. RREF gives a basis Z of the solution space, enumerated by all binary combinations. For each d in C^perp (one of each global-complement pair suffices), form the covariance system in the 64 unknown row-sign bits and the cocycle parameters; eliminate the signs first. The remaining affine constraints on parameters are necessary and sufficient for some row signs. Their union over d determines all covered cocycles. Exact XOR elimination, no optimization or numerical tolerance.

Additional safe reduction: any weight-four word w for which some stabilizer lift has eps_g(w)=1 is absent from Delta P (the quartic monomial is squarefree). Let A be the span of the weight-four words with all stabilizer signs positive. Averaging over signs annihilating A preserves PSD and Delta P and commutes with the signed group. It leaves a new code A with restricted cocycle. If A has no weight-four words, Section 3 applies; otherwise try the same frame test on the restricted cocycle. A is invariant because stabilizer-sign triviality is invariant under group transport.

The exact census is:
| regular projection | invariant codes | direct frame | after active-code reduction, frame | even after reduction | remaining original code/cocycles |
| --- | ---: | ---: | ---: | ---: | ---: |
| C2^3 | 24 | 543 | 364 | 230 | 0 |
| C4 x C2 | 12 | 61 | 20 | 18 | 50 |
| D8 | 16 | 132 | 26 | 27 | 48 |
| Q8 | 8 | 0 | 0 | 13 | 52 |

Every entry counts code/cocycle pairs, not conjugacy classes. In particular all 1137 pairs for the elementary abelian regular projection are covered. This is the complete separating-kernel signed theorem for that projection, including non-split lifts, rather than only the ordinary translation/Pauli subclass.

The residual restricted pairs are then deduplicated and quotiented by diagonal sign gauges and regular-group normalizers fixing coordinate 0 (normalizer translations are unnecessary for an upper bound on the number of cases). A gauge t sends eps_g(w) to eps_g(w)+t.(w+g^-1 w); a normalizer p transports both code and characters by conjugation. Enumerating all 7! permutations fixing 0 and all 256 gauges gives 5 representatives for C4 x C2, 2 for D8 and 5 for Q8, whose exact code masks and character encodings the verifier prints. Thus after the previous cyclic theorem, Sections 3--5 and this reduction, a complete eight-dimensional signed-monomial result needs at most these 12 residual types. No claim is made that any residual type is an actual obstruction or lacks a different frame.

## 6. Consequences and reproducibility

In all the proved classes, nonzero PSD input has nonzero Laplacian by the harmonic mean-value property, and PD input gives Delta P>=72 epsilon R^2 with R=||x||^2 and epsilon the sphere minimum of P (subtract epsilon R^3, then use Delta R^3=72R^2). For any invariant positive quartic moment q, average an arbitrary PSD sextic over the group; the Fischer pairing <qR,P>=<q,Delta P> and closed moment-cone duality give qR in the positive sixth-moment cone.

Run python3 problems/psd-form-quadratic-derivative/sims/verify_regular_frames_agent35.py. It imports the group definitions from the previously committed exact pair-V4 verifier. All 902 code generation, binary-linear feasibility, active-word and residual orbit assertions PASS. The real-variable proof, quaternion design and A3 identity application are analytic. No claimed Lean formalization of this theorem. Independent review and scoped priority remain pending. The unrestricted interval [6,9] and verified-original count are unchanged.
