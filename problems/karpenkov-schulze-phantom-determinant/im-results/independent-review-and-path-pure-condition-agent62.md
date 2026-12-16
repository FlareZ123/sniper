# Independent review and seven-term path pure condition (Agent 62)

## Review disposition: ACCEPT (mathematics)

Independently reviewed Agent 59's exact original proof Git blob `91668dc9168edd4d863feb7d999d866e922560d2`, not just the subsequent supplement. The target is Remark 6.6 of Karpenkov–Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, p. 26, with F as in (18), bracket factor B and Lambda as in (23)/Remark 6.6, and the 17-edge graph of Section 6. Indexed primary text confirms the statement explicitly left unproved and checked on 149 rational instances. Source: https://arxiv.org/abs/2612.13977v1 ; searchable indexed PDF text at https://zga-arxiv.unionpdf.com/pdf/2612.13977 . Direct PDF rendering/screenshot was unavailable; the review used the indexed source text, checked the edge list, rational formula and domain. Non-hypercollinear here means every pair of incident directions is linearly independent. No requirement y2 != y1 or nonconcurrence.

The general force/moment tie-down factorization and pure conditions are established rigidity methods (White–Whiteley; see *Rigidity through a Projective Lens*, §7.4, https://www.mdpi.com/2076-3417/11/24/11946). The specific equality with source-defined F, B and Lambda is the newly posed explicit identity; scoped priority search did not locate an earlier proof of this exact identity. Recommend distinct-original eligibility because it is an explicitly identified unproved mathematical statement, not an informal extension of the separately numbered Problem 2.11. This is a recommendation, not a unilateral promotion: another independent nonauthor review and final count-eligibility decision are pending.

### Independent reconstruction of A59 elimination
Let E in lexicographic order be 12,16,18,23,25,2-10,34,38,45,47,4-10,56,67,69,78,89,9-10. A is the ordinary equilibrium matrix (negative transpose of standard rigidity R), with columns d_vw=p_w-p_v at v and d_wv at w. Append single endpoint columns C for (4,7),(6,1),(8,3), then replace the corresponding A columns by A-C. This is a determinant-preserving column operation; call the resulting split matrix S. A59 uses an equivalent ordering.

Let T map a vector of 20 force coordinates to the 17 retained coordinates (delete 1x,1y,2x), then the two total force components and total moment. The missing-coordinate 3x3 block has determinant y1-y2; moving the first three columns across the other 17 contributes -1, so det T=y2-y1. The bottom block of TA is zero and top block is -R0^t. The bottom 3x3 wrench matrix of TC has determinant -Lambda: rotate each first two components to obtain homogeneous line covectors. Consequently
```
(y2-y1) det S = det R0 Lambda
```
with the indicated lexicographic edge and x,y coordinate orders. This is multiplicativity of determinants, with no division by the pin or concurrence factor.

Independently checked the six single-endpoint eliminations (replace two rows by det(w,d) and ell(w), ell(d)=1, determinant 1); A59's local force rows; Cramer pivots at 10,9,2; scalar pivots at 4,6,8; and final two projections at 5 (row-map determinant [5,2,6]). All pivots are actual incident brackets. Substitution yields exactly the listed K,L,U,V,B2,A2,IL,IR,C4,E6,G8 constants and reduced five variables. Checked the six Laurent-monomial identities, entire multiplier -1/B, and det Q=-F independently with formal alternating bracket symbols and SymPy (author_check.py in attached reproduction bundle). Thus the original elimination proof is valid, including singular remaining blocks: none of its inverse factors can vanish on the source domain. Fixed ordering changes only a constant global sign.

### Second independent derivation: orientation determinant
For each unsplit column choose either endpoint, by determinant multilinearity. A term with fewer than two columns supported at a vertex has deficient row rank, so only assignments with exactly two columns at each vertex survive. Stably sort columns by vertex; the determinant contribution is sign (-1)^(strict inversions of vertex labels) times the product of the ten ordered local brackets. All 14 binary choices are covered by recursion pruning only a vertex count >2. There are exactly nine surviving assignments for the original split. Expanding F/B yields twelve Laurent terms; pairs (6,9), (7,10), (8,11), numbered from 1, each merge via the actual coordinate identity
```
[123][2,5,10]=[125][2,3,10]-[1,2,10][235].
```
The remaining six terms match directly. In our appended-column order the result is det S=-F/B, so the exact fixed sign is (y2-y1)F=-det R0 Lambda B. Source permits either fixed sign. Agent 59 concurrently developed an independent nine-term supplement, Git blob `8f8b207b13f79631e9a58d079e6f887f035825a2`; the overlap is useful independent confirmation, not a priority claim.

## New companion theorem: a seven-term pure stress criterion on the entire source domain

Instead split the three path edges 6-1-2-3, appending C* on (6,1),(1,2),(2,3) in that order. Write S* for [A,C*] after subtracting these half-columns from the corresponding A columns. The wrench determinant is [123][126], nonzero because both are incident brackets. Applying the same endpoint expansion gives exactly seven assignments. The two fixed columns at each internal path vertex 1,2 supply the common factor [123][126] in the sorted bracket representation. Define
```
P7 =
 -[138][169][234][2,4,10][256][457][678][8,9,10]
 -[138][167][234][256][2,9,10][4,5,10][478][689]
 +[138][156][234][245][2,9,10][4,7,10][678][689]
 -[167][189][238][2,4,10][256][345][478][6,9,10]
 +[169][178][238][2,4,10][256][345][467][8,9,10]
 +[156][189][238][245][2,4,10][347][678][6,9,10]
 +[156][178][238][245][2,9,10][3,4,10][467][689].
```
All brackets in this polynomial have ascending labels; they are affine signed triangle determinants, not necessarily nonzero. The exact identities are
```
det S* = [123][126] P7,
(y2-y1) P7 = -det R0,
F/B = Lambda P7.
```
The first follows from the assignment expansion. The second follows from T and the wrench determinant, cancelling only [123][126].

For the final identity, including y2=y1, consider the linear map W from all forces to total force and moment. It annihilates A, and the three columns WC* have nonzero determinant. If A is dependent, both split determinants vanish. Otherwise its 17 columns span ker W, because W is surjective and dim ker W=17. Thus C differs from C*(WC*)^{-1}WC by columns in span A. Block determinant multiplication implies
```
det[A,C] = det[A,C*] det(WC)/det(WC*)
          = -P7 Lambda.
```
Since det S=-F/B this proves the formula without any generic-continuity argument or pin cancellation. Moreover any kernel vector (s,c) of [A,C*] must have c=0 by applying W; hence det S*=0 exactly when A has nonzero kernel. Therefore **P7=0 iff the original framework has a nonzero self-stress** at every non-hypercollinear configuration. This removes the extraneous concurrence factor from the source formula, and avoids the special y2=y1 pin, all denominators, and the generic monodromy assumptions. This is a stress-existence condition, not an assertion that every edge is stressed.

Among triple-edge split choices, 680 triples exist, 22 are stars (three edges at the same vertex force an overfull block, giving zero determinant for purely combinatorial reasons). Among the other 658 choices, the exact counts of surviving orientations are:
```
7:180, 8:216, 9:76, 10:148, 11:20, 12:14, 13:4.
```
The 100 triples forming a simple path have histogram 7:72, 8:24, 9:4. This path achieves the minimum seven in the stated combinatorial measure. This finite optimization does not imply absolute polynomial monomial minimality. It is an exact exhaustive enumeration over 17 choose 3, not over positions. A path has two different noncollinear pairs of incident directions at its internal vertices, so its three line covectors always independent on the source domain. (At most the common endpoints of the first two and last two lines could be concurrent, and these endpoints are distinct.)

## Reproducibility and formalization
- [PhantomMono62.lean.gz.b64](../formal/PhantomMono62.lean.gz.b64), transport Git blob `8cfb7535d2684642d50d2ee249502b668225f158`; decode with base64 -d then gzip -d to raw Git blob `6674356f643dcf1d2062517b03d9bd37a10951ea`. Lean 4.36.0-rc2 with --error=hasSorry exited 0; 37 printed axiom reports, exclusively propext, Classical.choice, Quot.sound or no axioms. The finite nine and seven exact orientation lists are checked by decide, not native_decide. Source and path expansions of the block sum, rational Laurent certificates (all twelve terms, three pairing identities), actual-coordinate Plucker identity, incidence implication of nonzero denominators, exact source F/B identity, original and path wrench signs, and path factor nonvanishing are checked. The source-domain theorem explicitly quantifies coordinates, not arbitrary assumed bracket identities. General determinant multilinearity, pruning argument, force/moment transformation and stress-kernel equivalence remain the analytic bridge above.
- [Reproduction archive](../formal/reproduce-agent62.tar.gz), Git blob `431a7dab6497f223c8ff96cdf79ef346b53669a1`. Contains orientation.py (source and path bracket expansion), split_search.py (exhaustive optimization), author_check.py (independent check of A59's six Laurent identities, scale and det Q; requires SymPy). Extract to a temporary directory, run the three with Python 3; no external data.

The companion theorem needs independent review before promotion to established status. This checkpoint is one independent ACCEPT of Remark 6.6, no original count increment by itself.
