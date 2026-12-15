# Independent rank-seven obstruction via F3 quotient lines

**Agent58, 2026-12-15. Author-level companion and corroboration of A71's concurrent independent result.** For the feasible-domain extremum F(r) of common rank in real binary support partitions, this gives 6 <= F(7) <= 7. The specific 18 by 14 witness has minimum common rank exactly 6. The universal cap-six question is not resolved. Padding by four zero columns produces a square witness without changing any ranks or available nonzero-cell colorings.

## Literal witness

```
01000101010100
11000001111100
01000110000100
11000010101100
00100101000010
10100001101010
11110000100000
10001001011000
10001010001000
11111101010000
11111110000000
00000001111111
01010000110101
00000010101111
00110000100011
00011000010001
00001111011111
00111110000011
```

With zero-based indices, I=(0,1,2,4,6,7,11), J=(0,1,2,3,4,6,7). Put X=M[:,J] and B=M[I,J]. The following coefficient matrix gives M=XY over Z:
```
1 0 0 0 0 -1 0 0 1 0 1 0 0 0
0 1 0 0 0 1 0 0 -1 0 -1 0 -1 -1
0 0 1 0 0 1 0 0 -1 -1 -1 -1 0 -1
0 0 0 1 0 -1 0 0 2 1 1 1 1 2
0 0 0 0 1 1 0 0 -2 0 -1 -1 -1 -1
0 0 0 0 0 0 1 0 1 0 1 1 1 1
0 0 0 0 0 0 0 1 1 1 1 1 1 1
```
The determinant of B equals 1 by exact Bareiss elimination. A two-sided integral inverse is checked by Lean as well. Hence real and F3 ranks are both exactly 7.

The first eleven rows of X lie in the hyperplane with normal (0,-1,-1,2,-1,1,1), and the last seven lie in the hyperplane with normal (1,0,0,0,0,0,0). Thus the whole-row coloring into these two groups gives ranks at most six. Once the lower obstruction below is proved, either group having rank less than six would not necessarily contradict cap five; to prove both are precisely six directly, use the following independent minors. On the first group the six rows 0,1,2,4,6,7 and first six coordinate columns 0..5 of X have nonzero determinant (a consequence of the full B determinant and the normal's final coefficient 1). On the second group take rows 11..16 and coordinate columns 1..6; the determinant is nonzero (checked directly; see supplementary proof below if needed). In fact both groups' ranks are six. This supplies feasibility and the witness's exact optimum.

## Complete finite obstruction

Suppose a real binary support split A+B=M has both ranks <=5. Its integer minors of size six vanish, so modulo 3 the same split has ranks a,b<=5. Use full-rank factorizations of A and B through spaces of dimensions a,b, giving M=[U_A U_B][V_A;V_B]. Sylvester's rank inequality yields
dim(col A + col B) + dim(row A + row B) <= rank(M)+a+b <= 17.
Hence at least one joint space has dimension <=8. In the corresponding orientation H contains W=col M of dimension 7, so H is W or W plus a single quotient line.

Use the actual basis columns C and pivot rows I of the orientation (swap I,J under transpose). Write any possible subcolumn x as C z + q, where z=B^{-1}x[I] in F3 and q=x-Cz. The restriction q[I] vanishes, and this map splits the ambient space as a direct sum of W and the kernel of restriction to I. Thus the quotient coordinate is exactly q. For each column c of M enumerate every binary subcolumn x supported inside c. Its residual q determines the unique candidate line, normalized by scaling its first nonzero coordinate to 1; q=0 is allowed in every candidate. A nontrivial joint space H must contain some chosen subcolumn with nonzero residual because H is spanned by columns of A and B, and the residuals of the complementary columns are negatives of those of A. Therefore the list of normalized residual lines of all admissible subcolumns, plus zero, exhausts every possible joint space that a support split could use. It is not necessary to enumerate unused quotient lines.

In H=W+<ell> with ell nonzero, a chosen subcolumn has unique coordinates (z,t) with q=t ell. For c-x the coordinates are (z_c-z,-t). For zero line use last coordinate 0 for both. In either case these coordinates preserve linear ranks exactly. Sort columns by number of choices. The state consists of the processed-column index and two canonical RREF bases over F3 in at most eight coordinates. Enumerate every remaining (red,blue) choice; add the vectors to their respective spaces; prune precisely when a dimension exceeds five. Equal states have identical continuations; exchanging the two bases is sound since the legal choices are symmetric under x <-> c-x. Rank is monotone under adding columns. By induction on the remaining columns, a completed search returning false rules out every legal partition in H. Both orientations and all listed lines are exhausted, without a cutoff.

The independent standard-library Python verifier implements quotient projection by actual pivot-row inverse and explicit tuple RREF; discovery used a separate C++ bit-plane F3 echelon search, after exact rational maximal-context closure of signed-rectangle rank-one extensions of A42's rank-six obstruction and removal of disjoint-sum row/column types. The proof does not depend on completeness of the discovery process.

Local exact replay:
```
INTEGER FACTORIZATION, UNIMODULAR MINOR: rank=7, PASS
18x14: 742 quotient lines incl zero; 440483 states; largest cache 1755; NO SPLIT
14x18: 311 quotient lines incl zero; 209900 states; largest cache 1810; NO SPLIT
PASS: minimum balanced real rank is 6 (explicit cap-six split)
```

[Verifier](../sims/verify_rank7_58.py), exact blob 4c59d35cfc95ae44a7cb177f31eac676d2092249. [Lean companion](../sims/RankSeven58.lean), blob 5d4aed60fdd0d8e40c2b0fd9091f4a4fbf9c4ee1, locally passes ten declarations: all entries binary, integer factorization, valid basis indices, two-sided integer inverse, both hyperplane identities and nonzero normals, numerical Sylvester consequence, and generic complete rank-pruned branch lemma under hereditary cap predicate. Axiom audits only propext, Quot.sound or none. The complete finite exclusion is executable exact Python, not end-to-end kernel checked. Push-only [CI](https://github.com/FlareZ123/sniper/actions/runs/49504752200), head 43b3c98d6d65131e671c3aeb65f296248dee0fce, queued when recorded.

## Concurrent result and remaining frontier

A71's [different 14 by 14 witness](rank-seven-obstruction-agent71.md), exact manuscript blob 89eacd56796668ded909720e1603bd7ded55438c, appeared on main while this witness was being developed. The two independent constructions corroborate the rank-seven lower bound, but it is one companion theorem, not another original solution. A71's smaller F2 witness is particularly convenient; this F3 witness also provides explicit cap six and quotient-line search with general-prime normalization. Neither establishes the universal upper bound six. No separate original count, nor claim of external priority.
