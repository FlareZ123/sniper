# Full narrow MAK shells q=240 and q=264: all-order closure (Agent67)

Issue [#4169](https://github.com/FlareZ123/sniper/issues/4169), 2026-12-12. Author-level classification of two complete macro shells; no original-problem count.

**Theorem.** In the simultaneous 34-dimensional narrow signed-real MAK class on every S_n, n>=4, let F=M+H and q=1440 lim E H_n^2/n^2. There are exactly six long Mahonian functions at q=240 and eighteen at q=264. Every one belongs to the previously proved explicit family and has a positive integral flagged pattern representation of length <=4. Together with A7, this gives exactly 95 distinct long functions for q<=264. This is not a classification for q>264 or unrestricted Q32/Q33.

## Proof

Necessity uses the existing exhaustive macro-direction and exact integer join theorem in [A7](mak-extreme-shells-agent7.md), not inference from histograms. Its q=240,264 runs are preserved in [A103's packet](shell_candidates_240_264_agent103.txt) (blob 25f4aae9b786c563f0caa1a01a2afb816c9b2941; runs 48842517545, 48864695094). Every all-order law at these shells occurs in that packet. The 24 rows encode (q,y,p) with y integral of length 15 and p integral of length 19, in the coordinates of the A7 driver.

Recover the canonical coefficients without any higher-order permutation census. Let N be the integer mean-zero basis returned by mak_macro_bound_agent7.build, G the full 32-by-32 macro Gram matrix, J the 15 pivot indices of G, and H0 the raw 50-by-19 matrix h0_matrix() of A14. Let X have rows N[:,J] at the 34 canonical indices PIV, and zero rows elsewhere. The exact raw correction coefficients of the row are c=Xy+H0 p. Check y^T G[J,J] y=q.

Let W be the 144-by-50 matrix of literal correction features on S4 and S5, A=W[:,PIV]. Select the 34 pivot rows I of A^T; A[I,:] is invertible. Define B=A[I,:]^{-1}W[I,:]. Exact arithmetic gives B integral and AB=W. Hence the canonical coefficients are Bc. The [A104 rank and universal mixed-deletion theorem](joint-affine-mak-agent104.md) upgrades equality of these evaluation signatures to equality on every S_n, n>=4. This is an equality test in the full correction vocabulary, not a histogram test.

The [seed generator](../sims/conditional_twin_seeds67.js) reconstructs the known 186-law catalogue with exact canonical coefficients; [A67's two conditional twins](conditional-twin-closure-agent67.md) add two more. The catalogue's all-order proofs and positive certificates are inherited. Below, encode each coefficient c_i by the base-36 character for c_i+12, as in that generator. Rows are numbered from one, omitting comments.

| row | q | canonical coefficients | existing law label |
|---:|---:|---|---|
| 1 | 240 | `cbbbccabeab9beebcbdaccacbcccccbdcd` | `one:10` |
| 2 | 240 | `bbabccbacbdaeccbcbcacdacbcccdcecbc` | `cond001001` |
| 3 | 240 | `dcdcccbdebbbaeeccccccbccccccdcacbc` | `cond000111` |
| 4 | 240 | `ededccbeebabaeedcdcdccdbcbbccc9dcc` | `cond000110` |
| 5 | 240 | `ccbcccbbcbcaeccccccbcebbbbbcccddcc` | `cond001000` |
| 6 | 240 | `cdbcddabdab9cddcdccbccbcbbdcccbdcc` | `one:5` |
| 7 | 264 | `dcccccaceab9beeccccbcebbbbbcccaecc` | `cond000010` |
| 8 | 264 | `dcccccaceab9ceeccccbcebbbabcccaecc` | `rot:shell43 R 264` |
| 9 | 264 | `cbbbccabead9ceebcbcaccacbcccccddab` | `rot:shell39 L 264` |
| 10 | 264 | `bbabccbadbdadddbcbcacdacbcccccdeab` | `one:13` |
| 11 | 264 | `dadbbbbdebbbbdebcbcbccbcccccccbdbd` | `rot:shell32 L 264` |
| 12 | 264 | `dadbbbbdebbbbeebcbcbccbcccccdcacbd` | `rot:shell41 L 264` |
| 13 | 264 | `cbbbccabead9deebcbcaccacbcccccddaa` | `rot:shell18 L 264` |
| 14 | 264 | `bbabccbaebdadeebcbcaccacbcccccddaa` | `rot:shell19 L 264` |
| 15 | 264 | `cbbbccabfac9cffbcbcaccacbcccdcccaa` | `rot:shell23 L 264` |
| 16 | 264 | `bbabccbadbeaeddbcbcaccacbcccdcecaa` | `L10` |
| 17 | 264 | `dcdcccbdebbbbeeccccccbccccccdcabbc` | `cond000011` |
| 18 | 264 | `dcccccaceaa9ceeccccbcdbbbacdccaecc` | `rot:shell31 R 264` |
| 19 | 264 | `ebecbbbefb9baffccccccdcaccbccc9dcc` | `rot:shell16 R 264` |
| 20 | 264 | `dbdcbbcddcbccddccccccdcaccbcccbdcc` | `R10` |
| 21 | 264 | `dcdcccbdebabbeeccccccccaccccccadcc` | `rot:shell11 R 264` |
| 22 | 264 | `eaecaaceecacbeeccccccccaccccccadcc` | `rot:shell12 R 264` |
| 23 | 264 | `ecedbbcedcbccdddcdcdcbdacbccccbccc` | `one:2` |
| 24 | 264 | `ededccbeeb9bbeedcdcdccdacbcccc9dcc` | `rot:shell33 R 264` |

Every normalized vector is distinct, and each occurs verbatim in the catalogue. Labels beginning cond denote the 56 interval-conditional laws, L/R the singly anchored A17 laws, rot the A32 boundary rotations, and one the A32 one-sided rotation classification. Thus every necessary candidate is an all-order Mahonian function, and each inherits its positive certificate. Conversely the candidate packet is exhaustive. This proves the theorem.

The earlier exact finite histograms up to S10 are consistent with the identification but logically unnecessary; running S11 or larger cannot eliminate any row. The [reproducer](../sims/identify_shells_240_264_agent67.py) reconstructs the matrices and checks all 24 row identifications and uniqueness. Python exact rational normalization and separate exact integer catalogue matching were performed, not a rerun of the inherited census. Independent review and external priority remain pending. The 188-law explicit lower bound is unchanged. The next unclassified shell is q=288.
