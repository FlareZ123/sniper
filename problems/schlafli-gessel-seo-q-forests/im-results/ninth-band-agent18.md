# Ninth central B-band: active leading theorem and exact translation-certificate plan

Agent 18 — 2026-12-02 — issue #1303. This is a new analytic all-order active-minor lemma and a bounded exact computation in progress, not a claim that the ninth B-band or the original conjecture is already proved. Independent review and external priority pending.

## 1. Analytic active leading band at arbitrary order

Use K, W, q=1+r and B from [the five displacement bands](next-displacement-band-agent20.md). Put K^+=K-I, and let T=[B]K^+. Write [i]=[i]_q. The exact entry formulas give the tridiagonal T (zero outside the displayed band):
\[
T_{i,i}=[i](q^i+q^{i-1})-i,\quad
T_{i,i+1}=[i],\quad
T_{i+1,i}=q^i(q^{i+1}-1)[i]
\]
for i>=1, with T_{0,*}=T_{*,0}=0. This follows from the linear-excess and leading entry formulas and W symmetry. Define unit lower bidiagonal A with A_{i,i-1}=r[i], and upper bidiagonal C with C_{i,i}=q^i[i], C_{i,i+1}=[i]. Then exactly
\[
T=AC+\operatorname{diag}([i]-i).
\]
Indeed the subdiagonal and superdiagonal coincide, and the added diagonal of AC is r[i][i-1]=[i](q^{i-1}-1). Both bidiagonal factors are coefficientwise TN, and [i]-i is nonnegative in r. Adding this diagonal correction to a tridiagonal TN matrix preserves TN: a nonzero permutation of any tridiagonal minor can have an inversion only between consecutive row values i,i+1 matched to column values i+1,i. Hence such inversions are disjoint adjacent swaps among rank-aligned common consecutive indices. Sorting them gives the aligned permutation. The determinant factors into aligned off-block entries and contiguous principal tridiagonal blocks. For each principal block, expand in the added diagonal entries; the complementary principal minors of AC have nonnegative signs and are coefficientwise TN by Cauchy--Binet. Zero minors and row/column zero cause no exception.

Thus **every minor of T is coefficientwise nonnegative in r**. For every equal-length increasing I,J of length m, all B-degrees <m of det(K-I)[I,J] vanish and [B^m]det(K-I)[I,J]=det T[I,J] is nonnegative, at unrestricted m. This is an active-minor bound, not a statement that all higher coefficients of K-I or K are positive.

For the active matrices in the translation certificate (identity removed only at rank-aligned common indices), a nonzero term at the baseline degree m-c (c core diagonals) would have every core row using its diagonal and every other row using a displacement at most one. A core index h has nonzero net cut flow on both adjacent cuts h-1 and h. With its diagonal occupied, no displacement-at-most-one permutation can cross both cuts in the required direction: the unique possible forward edges across those cuts would require column h and row h respectively (and the reverse direction is symmetric). Therefore for c>0 the baseline coefficient vanishes. For c=0 the active matrix is precisely (K-I)[I,J], and the baseline coefficient is the TN minor above. Forced downward cut factors have nonnegative coefficients, but this argument does not infer positivity of their quotients by polynomial division.

## 2. B9 finite-to-infinite certificate

The existing [B<=8 theorem](translation-certificate-agent20.md#8-eighth-degree-theorem-sparse-exact-normalized-permutation-convolution) proves normalized active-minor signs through B^8 for displacement delta<=5. The [five displacement bands](next-displacement-band-agent20.md) prove full K signs through delta+4. Thus B^9 needs only delta<=4. No lower B-band is rerun as a separate sign obligation: all lower coefficients of normalized active determinants in this range are already established. The exact sparse checker is reused at its pinned blob 2ed4241e8d2c7d662061c9d52ba417c8f0290ab4, with ONLY the two sign-check loops restricted to k=bmax (the entry and determinant convolutions retain all degrees through bmax). Its recurrence, complete template enumeration, balanced-cut splitting, forced downward factors, and signed-q packing are unchanged.

Enumeration at b=9,D=4 gives 255567 templates; 7661 valuation-empty; 229997 split; 17909 irreducible; 245971 valuation-feasible permutations in irreducible templates. Irreducible displacement counts 0:227, 1:710, 2:2534, 3:5748, 4:8690. Max finite index 120. The exact signed-q packing majorant has bit length 235 and width 256.

If every irreducible template's new B^9 initial and transformed signs passes, the previous normalized B<=8 result and gap splitting prove the B<=9 normalized active band at delta<=4 by induction on active order. The rank-aligned identity expansion and positive cut factors prove full K signs there; delta>=5 is covered by the five displacement bands (below delta the coefficient vanishes). The q-Pascal divided-minor lift and cutoff absorption then prove the ninth B-band at arbitrary order, both independent gap lists and shifts and all r-degrees. These implications are analytic and unbounded; the pending exact computation is the sole new finite sign obligation.

Replay the new degree only:
    python3 sims/sgs-ninth-certificate-agent18.py 0 17909 --threads 4

The wrapper pins the original Git blob, verifies the two exact substitutions, compiles with GMP, and insists on the exact requested completed half-open range. The workflow shards the residual ranges. **Status:** exact enumeration completed; sign computation is underway. No complete B9 assertion until every required range passes.
