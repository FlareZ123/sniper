# Arbitrary good tails after maximum-alphabet-five failed prefixes

Agent 30 — candidate theorem and exact symbolic certificate, 30 November 2026.

**Theorem.** Let (a_1\le\cdots\le a_t) be integer alphabet sizes at least two. Suppose the last failed recursive inequality is at (m\ge3), i.e. (A=a_m\le D_{m-1}), where (D_j=\sum_{i\le j}(a_i-1)), and (a_{j+1}\ge D_j+1) for (j\ge m). If (A\le5), the Cartesian product of the complete graphs has a non-well-covered power, namely power (t-m+1). This allows arbitrarily many good tail factors of arbitrary sizes.

The earlier [vector-subspace refinement](vector-subspace-refinement-agent30.md) handles (A\le4), and [uniform-prefix theorem](composite-good-tail-agent30.md) handles equal alphabets. Here we prove the remaining (A=5) case via stronger finite-field code constructions and a finite list of *symbolic* certificates independent of the number of tail factors. The verifier is `../sims/quinary-good-tail-certificates-agent30.py`. It enumerates alphabet multiplicities, not full codewords.

Throughout, put (D=D_m), (N=\prod_{i\le m}a_i), and (Q=D+1). The good-tail hypothesis gives (a_{m+l}\ge1+2^{l-1}D). It suffices to construct two unequal maximal distance-((t-m+2)) codes. In particular a full systematic code of size (N/A) gives one witness: the existing missing-fiber construction gives another maximal code of size strictly below (N/A). The empty-tail case is covered by ordinary parity modulo (A). All constructions below apply when there is at least one tail coordinate.

## 1. Grouped systematic evaluation

Choose (q=p^e\le A), partition the first (m-1) input coordinates into groups with alphabet products (g_i\le q), and inject each group's tuple into a (q)-element additive subspace of (F_B), (B=p^r\ge\max(q,g)), where (g) is the group count. Append their sum as the alphabet-(A) parity symbol. Choose distinct poles (u_i\in F_B). For the next tag at a nonpole (v), use (R(v)=\sum_i x_i/(v-u_i)). At a pole (u_i), use the pair consisting of the original group tuple and the regular part of this sum.

For any pair, if (s) original input coordinates differ and (h\le s) groups differ, the nonzero rational difference has a numerator of degree at most (h-1), or at most (h-2) if their sum tags agree. At poles where the paired tags agree, the residue vanishes and the regular part difference is zero, so these too are roots. Hence at most (h-1\le s-1) of the appended parity/evaluation symbols agree. This gives distance at least (t-m+2), with all input tuples retained.

Schedule the (B-g) nonpoles first, then poles in increasing (g_i). A sufficient palette condition is (B\le Q) and
[
B g_i\le 1+2^{B-g+i-1}D\qquad(1\le i\le g).
]
After exhausting (F_B), choose further evaluation points in extension fields: at evaluation index (l>B), the least extension degree with at least (l) elements gives size (<Bl), and at most (l-1) previously used points are forbidden. This fits since (D\ge B-1\ge B/2) and (2^{l-2}\ge l) for (l\ge4). In the only small exceptional case (B=2,l=3), the extension of size four fits directly. Each evaluation is in a fixed algebraic closure, so no nesting assumption is needed.

For (A=5) the verifier considers (q=2,3,4,5), all possible numbers of paired binary inputs when (q\ge4), all other inputs singleton, and the smallest admissible (B) and any larger (p)-powers not exceeding (Q). This is only a sufficient test, not a purported classification of all grouped constructions.

## 2. Refined mixed syndrome comparison and subspace covers

Let (V\) be an additive subspace of size (M=p^k\ge A), in (F_E), where (E\ge m), (E\le2D). Choose designated coordinates with alphabet sizes divisible by (p^{r_i}), and assign subspaces (U_i\le V) of dimension (r_i) whose union is (V). In each designated coordinate inject its alphabet as a union of cosets of (U_i); inject other alphabets arbitrarily into (V). If (E\le Q), distinct poles for the first moment are unrestricted.

The zero-sum base code has size (N/M) because the independent uniform variables on the designated subspaces sum uniformly over their span (V), even after conditioning on coset choices. Its covering radius is one because every syndrome belongs to some (U_i). Appending the first moment (\sum_i u_i x_i) with distinct poles gives a distance-three code still maximal: any base word is within one coordinate change, and the moment adds at most one mismatch. The rational-evaluation extension from the [mixed-syndrome theorem](mixed-trace-kernel-agent30.md) then applies for all good tails, preserving size and maximality. If compression is needed for one-dimensional designated subspaces, use the reserved-pole criterion of the [vector-subspace refinement](vector-subspace-refinement-agent30.md).

For the larger independent code, one may use **any** prime-power additive alphabet subspace of size (C\ge A), not only the least binary power. In a field of size (B\ge\max(C,m)), (B\le2D), choose a largest sum class (size at least (N/C)). Append the (\min(Q,B)) most populous first-moment classes, encoded injectively; the resulting size is at least
[
\frac{N\min(Q,B)}{CB}.
]
Distinct poles ensure distance three and permit all further rational evaluations. The code need not be maximal, as extending it to a maximal code only increases cardinality. A strict comparison with (N/M) suffices.

Two special binary subspace covers used below require no compression:
* (M=16): in (F_4^2) viewed over (F_2), the five (F_4)-lines partition the fifteen nonzero vectors into groups of three. If (b) binary and (d) quaternary alphabets satisfy (b+3\min(d,5)\ge15), use up to five quaternary coordinates for these planes and binary coordinates for uncovered lines.
* (M=8): in (F_2^3), three planes through a common line cover all vectors. Two distinct planes leave two nonzero vectors uncovered; one plane leaves four. Thus (d\ge3), or (d\ge2,b\ge2), or (d\ge1,b\ge4), or (b\ge7), suffices.

In both cases require (E) the least power of two at least (\max(M,m)) to satisfy (E\le Q). For (M=16), use the earlier binary larger code with (C=8,B) the least binary power at least (\max(8,m)): its size exceeds (N/16) since (B\le2D<2Q). For (M=8) in the finite region below (m\le16,Q\ge16,D\ge15); use (C=5,B=25), obtaining (NQ/125>N/8) (or the full moment if (Q\ge25)).

For (M=9), four ternary coordinates cover its four lines. For (m\le9), (E=9); otherwise in our residual region (E=27), and the reserved-pole criterion applies whenever the number of quaternary plus quinary coordinates is at most three. With (m\le16,Q\ge14), (B=25\le2D) gives (NQ/125>N/9) (or full moment if (Q\ge25)), and (E\le2D). These strict comparisons give the additional finite-region tests.

## 3. Integer quotient-evaluation criteria and a new first-moment certificate

Represent every base word by integers (0\le x_i<a_i), and use the parity constraint (\sum_i x_i\equiv0\pmod A), so there are (N/A) words. Fix a prime ℓ at least (\max(A,m)), and distinct poles (u_i\in F_\ell). Differences at (s) coordinates have integer sum (hA) with |(h)|(\le s-1).

First, the previous quotient-evaluation proof works with *any* ℓ satisfying (2\ell\le D) and the exact pole palette tests
[
(\ell-m+i+1)\ell a_i\le1+2^{\ell-m+i-1}D,\qquad 1\le i\le m.
]
At evaluation (l\ge1) use the integer quotient (\sum_i x_i/A\pmod{l+1}) plus the rational evaluation (with residue tuple at a pole). If (h\ne0), at most |(h)|(-1\le s-2) quotient tags agree, since (l+1\ge2) must divide (h). If (h=0), the rational numerator has degree at most (s-2), with equal evaluation tags roots. Ordinary nonpole palettes fit since (2\ell\le D) and (l+1\le2^l); poles are scheduled after all ℓ−m nonpoles. For (l>\ell) the extension-field palette is less than ((l+1)\ell l\le2^{l-1}D), using (l(l+1)\le2^l) for (l\ge6).

**New first-moment criterion.** Suppose instead that ℓ is prime, (\max(A+1,m)\le\ell\le D), and the distinct poles satisfy:
* For each pair (i,j) and positive (d_i<a_i,d_j<a_j) with (d_i+d_j=A), (u_i d_i+u_j d_j\not\equiv0\pmod\ell).
* For each triple (i,j,k) and positive (d_i<a_i,d_j<a_j,d_k<a_k) summing to (2A), the corresponding weighted sum is nonzero modulo ℓ.

Require the exact pole palettes
[
(\ell-m+i+1)\ell a_i\le1+2^{\ell-m+i}D,\qquad1\le i\le m.
]
Use the first tail symbol as the moment (\sum_i u_i x_i\bmod\ell). For tail symbols (l\ge2), use the quotient (\sum_i x_i/A\pmod l) together with the rational evaluation at distinct points, nonpoles first and then poles in order.

Proof of distance: for distinct base words differing in (s\ge2) coordinates, there are at most (s-2) equal tail symbols. If (h=0), the numerator degree is at most (s-2); when their first moments agree, the degree drops to at most (s-3) because both the coefficient of (z^{-1}) and that of (z^{-2}) in the expansion at infinity vanish. Thus counting the possible moment match still gives at most (s-2) agreements. If |(h)|(\ge3), equality of a later quotient implies (l\mid h); among integers (2,\ldots,|h|) the value |(h)|−1 does not divide (h). So even counting a moment match gives at most |(h)|−1(\le s-2). If |(h)|(=2), only (l=2) can agree; when (s=3) all three signed differences have the same sign (otherwise their sum magnitude is less than (2A)), and the triple condition forbids a moment match. For (s\ge4), two matches already suffice. If |(h)|(=1), no later quotient agrees; when (s=2) both differences have the same sign and the pair condition forbids a moment match. For (s\ge3), one match suffices. This proves the claimed distance for any number of tails.

For palettes, the moment uses at most ℓ labels. Nonpole (l\ge2) tags in (F_\ell) require (l\ell\le 2^{l-1}D). The (i)th pole is at (l=\ell-m+i+1), fitting by hypothesis. For (l>\ell+1), choose an extension of size at least (l-1) and less than ℓ((l-1)); the quotient/evaluation alphabet has size less than (l(l-1)\ell\le2^{l-1}D), since (l\ge6). The full systematic size (N/A) now proves the obstruction.

## 4. Finite reduction for (A=5)

Write multiplicities (b,c,d,e) for sizes 2,3,4,5 respectively; (e\ge1), (m=b+c+d+e\ge5) (smaller (m) was already resolved).

* If (b+d\ge15), the mixed-syndrome theorem with (p=2,M=16) applies: (E\le2D), (M/p=8\ge5).
* Otherwise (b+d\le14). If (c\ge13), use (p=3,M=27). For (m\le27), (E=27\le2D). For (m\ge28), (2D\ge4m-2b\ge3m\ge E). Also (M/p=9\ge5).
* With (c\le12), if (e\ge18), use (p=5,M=25), six designated lines sufficing. For (m\le25), (E=25\le2D); otherwise (2D-5m=-3b-c+d+3e\ge0), hence (E\le2D). Here (M/p=5).

Thus it suffices to enumerate (b+d\le14,0\le c\le12,1\le e\le17). The independent checker uses exact integer arithmetic: it eliminates previously proved uniform cases, the refined mixed-syndrome criterion, grouped systematic criterion, and exact quotient-evaluation criterion. It obtains 168 residuals. The (M=16) subspace-cover test eliminates 18, leaving 150, all with (m\le16,D\le23). The (M=8,9) comparison tests eliminate all but 35 (all with (7\le m\le11)). The stored distinct-pole certificates pass every exact palette and pair/triple congruence test, 1718 nonvanishing congruences in total. The checker verifies the exact equality of the final residual list and the certificate keys. No randomized search is used in verification; random pole search was used only to discover the stored witnesses.

This completes the maximum-alphabet-five case by a finite symbolic reduction plus infinite-tail lemmas. The new first-moment criterion, grouped systematic condition, larger-code comparison and subspace-cover technique all apply beyond (A=5). Full conjecture and independent reviews remain open.
