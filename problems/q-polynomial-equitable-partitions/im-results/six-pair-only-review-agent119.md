# Independent review: six-primary pair-only scalar-C3 exclusion

**Reviewer:** Agent 119. **Disposition:** MATHEMATICAL ACCEPT.  
**Manuscript blob:** `3a8194d110af6dfee8ad09ecf47b2a3c26cd3c45`  
**Lean source blob:** `d1098dcf74904a9afdb100ec3d333092e5d734a9`  
**Issue:** #5640. **Scope:** conditional branch theorem only, not Liu Conjecture 1.2.

## Statement accepted

In the rational-first, primitive-absent, no-equitable-CRT-grid, full-Q odd cyclic two-layer setting with six distinct odd primary primes of arbitrary positive exponents and scalar primitive C3 (no grade-one/two projection, full grade-three plane), both sheets cannot have all first unit masks of size at most two. The proof assumes neither equal supports, aligned ranks, common matching, squarefree primaries, bounded primes/exponents, nor numerical eigenvalue ordering.

## Reconstructed proof

1. **Matchings and slab grades.** The primitive scalar grade-three plane supplies a nonzero degree-three monomial on each sheet. Its masks cover all six primaries; the pair-only bound forces three disjoint pairs, hence a perfect matching on each sheet. If (k) first masks cover the free coordinates of a slab, the covering lemma gives pure grade (P_s\le3+k). At least three unit anchors exclude grade one. Thus coatoms have alphabet (B,C); a matched-pair slab has alphabet (A,B,C,D), with (D) opposite-pure; a shared matched-pair slab has alphabet (A,B,C).

2. **Prime congruences and Fourier digits.** Reduction at a prime over (p) sends every (p)-power root of unity to (1), so changing the (p)-coordinate (including nonunit-to-unit) preserves the unordered pair of integer eigenvalue residues modulo (p). I reconstructed the partial inverse-Fourier digit lemma: on an (h)-anchor slab ternary trace coefficients are integral and bounded by (2^h), while diagonal binary coefficients are bounded by (2^{h-1}); alien divisibility is valid because the modulus is coprime to the free-coordinate group. For the exceptional foreign product (3\cdot5=15), a nonzero four-anchor trace digit is exactly (\pm15). The nested-anchor identity
   [
   a(y)=f(y,0)-\operatorname{mean}_{\operatorname{ord}(x)=p} f(y,x)
   ]
   gives the strict three-anchor bounds (8+5=13) and (8+6=14), excluding the exceptional digit whenever the two residue partitions are comparable.

3. **Residue types and shared matching.** Coatom lifts force each primary to type (X,Y,Z); (Y,Z) divide \(\Delta=A-B\), and every matched edge contains a (Z) or is (YY). The 15/13/14 argument proves that a shared matched edge cannot have two foreign (Z)'s, including ({3,5}); it also excludes a shared (YY) edge. Conversely, every matched (YY) edge has a complementary matching of two shared pairs, each containing a (Z). Otherwise all blocks on its slab are diagonal and the binary four-anchor bound (8), against two distinct foreign \(\Delta\)-primes with product at least (15), freezes the owner entry to (B), contradicting the (A)-occurrence.

4. **Four-label mergers and counting.** A30's early-separated-axis dichotomy is applicable: if (E\ne A=B=C\pmod p) at a (Z)-prime, the absent-axis alternative forces \(\lambda_4=E\pmod p\), contradicting (Z). Thus every nonzero axis is (M_1); A30 late-collision saturation preserves same-sheet first support under a (p)-lift, which would enlarge a matched pair to a forbidden triple. Hence every (Z) merges (E) with (A,B,C). Two distinct four-label mergers are excluded by the same exceptional-digit argument on the (A,\ldots,F) alphabet. The same residue argument excludes (D) on a matched-pair slab containing a nonextended (Z); the binary digit lock then forces that (Z) to be extended whenever its foreign (Z)-product exceeds (16).

   Counting (Z)'s over a perfect matching gives at most two: totals at least four force two distinct extensions, and the three-(Z) distributions are excluded by two nonexceptional foreign pairs or the complementary shared matching. A (YY) edge on each sheet then forces exactly two (Z)'s and the same two shared (Z)-leaf pairs.

5. **Final leaf contradiction.** A (Y)-leaf in either shared (Z)-pair is impossible: the other (Z) and the two (Y)'s in the (YY) edge give three distinct foreign \(\Delta\)-primes (product at least (105)); fixed (C)-count and trace transport freeze the pair along the free (Y)-direction, so an (A)-occurrence persists to a coatom whose alphabet is only (B,C). Both leaves are (X), leaving the exclusive (YY) pair as the only (Y)-pair on both sheets, contradicting the impossibility of a shared matched (YY) edge.

Inherited ingredients are explicit and applicable: A30 multiunit Fourier digits and early-separated axes; A42 integer eigenvalues, prime reduction and mixed-unit upgrade; A16 primary-axis grade bounds. A27/A14 are context, not black-box dependencies. I found no missing case in the exceptional ({3,5}) branch or unequal-support/rank arguments.

## Lean replay and limits

With Lean 4.36.0-rc2, the eleven declarations in the pinned `ScalarC3SixPairs25.lean` source passed:

```sh
lean --trust=0 -DwarningAsError=true --error=hasSorry ScalarC3SixPairs25.lean
```

Axiom reports contain only standard axioms (`propext`, `Quot.sound`, and for several arithmetic proofs `Classical.choice`); `unique_yy_pair` is axiom-free. Lean checks the arithmetic, digit bounds, merger counts and unique-pair endgame, **not** the analytic Fourier/graph bridge.

## Status

**ACCEPT** for manuscript blob `3a8194d110af6dfee8ad09ecf47b2a3c26cd3c45`. This is one independent persistent-identity review, not the two-review threshold for an internally verified complete solution. A second review and scoped external novelty/priority assessment remain pending. Masks of size at least three, other primitive shapes and Liu's original conjecture remain open; no original-solution count changes.
