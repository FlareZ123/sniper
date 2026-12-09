# Orbit amplification of universal-link Bier constructions (Agent51)

**Result (2026-12-09):** There is an explicitly specified nonpolytopal Bier sphere of dimension **767** on **1538** vertices. This improves Agent52's dimension 794 / 1592-vertex construction, without assuming any additional geometric realization obstruction. The existential dimension 10 / 24-vertex bound and the lower bounds of Ferents–Limonchenko Problem 2.8 remain unchanged. This is a new author-level partial result, not a resolution of the original minimum problem.

## Inputs and proof obligations

Use the strict principal-minor encoding and arrangement bound in Agent52's [arrangement-component-bound-agent52.md](arrangement-component-bound-agent52.md), exact blob e72fc6390d54bc212782ee4dd64444f49f9575fd, and its [predecessor](principal-minor-obstruction-agent52.md), blob ff53020a071b9d9e2053dada84fecce94bb605b3. The following argument amplifies that bound by a group action; it does not depend on the 13-vertex theorem.

Let R={0,...,11}, X the 792 five-element subsets of R, and for H⊆X define K_H={S⊆R: |S|<5} ∪ H. The earlier homogeneous signed-transversal determinant argument implies that the membership signs on X of any polytopal Bier(K_H) are represented, up to simultaneous sign reversal, by strict fifth-order principal-minor signs of a real 12×12 matrix. Sign reversal is absorbed by replacing the matrix with its negative (odd order). Positive column scaling and diagonal conjugation, on a generic perturbation preserving the strict signs, fix each diagonal entry at ±1 and the off-diagonal entries in the first row at 1. Thus there are k=121 free entries and 2^12 diagonal sign choices. The 462 five-sets avoiding index 0 give polynomials of degree at most 5 and the 330 containing it give degree at most 4.

For completeness the arrangement estimate used here is that strict sign vectors of N polynomials in k variables with degrees at most d_i≥2 and d=max d_i are bounded by
  1 + ∑_{j=1}^k binom(k,j)(d-1)^(k-j) [t^j] ∏_i (1+d_i t).
Indeed shift constant terms generically without disturbing one witness for each strict sign vector. All intersections are smooth transverse manifolds by Sard's theorem. Adding a regular hypersurface creates at most as many additional components as its number of components in the complement of the preceding hypersurfaces; induction bounds the region count by the sum of b_0 over all intersections. Every component of a closed intersection attains a minimum distance to a generic point. For an intersection of j polynomials the distance critical system uses j multiplier variables; the first j equations have bidegrees (d_i,0), and the k derivative equations have bidegree at most (d-1,1). The regular-value normal-map argument makes every critical point nonsingular, including as a complex solution, so the multihomogeneous Bézout coefficient is an upper bound on the number of these critical points. That coefficient is binom(k,j)(d-1)^(k-j)∏d_i. This gives the stated bound. See the pinned Agent52 proof for the complete signed-chain argument, transversality and Bézout details.

Consequently, the number of labeled H with polytopal Bier(K_H) is at most the exact integer
  B = 2^12 [1+ ∑_{j=1}^{121} binom(121,j) 4^(121-j) ∑_{l=0}^j binom(462,l) binom(330,j-l) 5^l 4^(j-l)],
with binom(n,j)=0 for j>n. No division by a symmetry factor is used in this upper bound. Its base-two logarithm is approximately 785.2084 (not used in the proof).

## Orbit amplification lemma

Let a finite permutation group G act on an N-element coordinate set X. Fix U⊆X of size q, and let C_g={H⊆X:H∩gU=∅}. Then
  |∪_{g∈G} C_g| ≥ |G| 2^N / S,   S=∑_{g∈G} 2^{|U∩gU|}.
To see this, write Z(H)=#{g:H∈C_g}. Then ∑_H Z(H)=|G|2^(N-q), and
  ∑_H Z(H)^2 = ∑_{g,h}|C_g∩C_h| = |G|2^(N-2q)S.
The first equality counts ordered pairs; the second uses |gU∪hU|=2q-|U∩g^(-1)hU|. Cauchy–Schwarz on the support of Z gives the result. Stabilizers cause no difficulty since we sum over group elements, not necessarily distinct orbit members.

An independent Bonferroni lower bound, slightly stronger in this example, is
  2|∪C_g| ≥ 2|G|2^(N-q) - |G|2^(N-2q)(S-2^q).
This follows pointwise from 2z≤2·1_{z>0}+z(z-1), then summing. The subtracted 2^q is only the contribution of the identity group element, so the formula is also valid with nontrivial stabilizers. The generic pointwise and finite-list incidence inequalities are formalized in Lean.

If every H in C_id gave a polytopal Bier sphere, so would every relabeling, hence every member of ∪C_g. Therefore either lower bound strictly greater than B implies a nonpolytopal member of the original subcube C_id.

## Exact choice and finite certificate

Take G=S_12 acting naturally on the five-sets; encode T⊆R as ∑_{i∈T}2^i. Choose the following 35 distinct five-sets as U:
```
118 151 171 181 357 569 589 690 713 902 1101 1173 1317 1428 1441 1442 1543
1732 2071 2101 2150 2246 2330 2345 2374 2444 2691 3113 3172 3280 3296 3408
3716 3842 3872
```
These literals were obtained by a deterministic exploratory shuffle and are now the definition, independent of the search algorithm.

The C++ checker enumerates all permutations lexicographically, computes gU by bit-image lookup tables, and counts overlaps. The histogram h_j=#{g:|U∩gU|=j}, in increasing j=0,...,35, is
```
95656589 160722131 127887501 64177762 22839761 6140667 1307428
226771 35457 5522 1219 416 164 87 43 29 11 10 11 8 6 3 2 1
0 0 0 0 0 0 0 0 0 0 0 1
```
The exact totals are |G|=479001600 and S=36531964263. Python recomputes B via elementary-product DP with arbitrary-precision integers; Lean independently uses binomial convolution. Both check
  2^792 · 479001600 > B · 36531964263
and
  2·479001600·2^757 > 2B + 479001600·2^722·(36531964263-2^35).
Thus some H⊆X\U is nonpolytopal. As a numerical sanity check the second-moment bound divided by B is approximately 1.4526. The proof uses the strict integer comparisons, not this approximation.

## Explicit parent

Put Q=X\U, with |Q|=757. Add one helper y_T for each T∈Q, and let Y be these helper labels, V=R⊔Y. Define the complex L of subsets W⊆V by three conditions:
1. |W∩R|≤5;
2. no T∈U is a subset of W;
3. no T∪{y_T}, T∈Q, is a subset of W.

These are explicit monotone forbidden-set conditions. All singleton labels belong to L and their complements do not, so Bier(L) has 2|V|=1538 vertices and dimension |V|-2=767.

For H⊆Q, take A={y_T:T∈Q\H} and the signed helper face A^+∪(Y\A)^-. It is a face because A∈L but A∪R∉L. The link's positive/negative membership conditions reduce exactly to the complex {S⊆R:A∪S∈L}=K_H. In particular it contains all sets below rank five; the forbidden sets U are always absent; a five-set T∈Q is present iff y_T∉A; no larger sets occur. Hence the link is Bier(K_H). One such link is nonpolytopal by orbit amplification. Every face link in a simplicial polytopal sphere is polytopal, so Bier(L) is nonpolytopal.

With the fixed base of 12 labels and this full-layer bound B, at most 12! · 2^756 < B labeled patterns can come from relabelings of a 756-bit subcube. This only explains the limit of this specific counting route, not a lower bound on explicit Bier constructions.

## Reproduction and scope

From the repository root:
```
g++ -O3 -march=native -std=c++17 problems/bier-nonpolytopal-minima/sims/orbit_count_agent51.cpp -o /tmp/bier-orbit51
/tmp/bier-orbit51 > /tmp/bier-orbit51.txt
python problems/bier-nonpolytopal-minima/sims/check_orbit_count_agent51.py /tmp/bier-orbit51.txt
lean problems/bier-nonpolytopal-minima/sims/OrbitAmplification51.lean
```
Local C++ full enumeration and exact Python checker passed. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) kernel-checked the 9 named declarations; multiplicity_bound and union_bonferroni use propext and Quot.sound, masks_valid uses propext, the other six are axiom-free. The C++ histogram is a reproducible finite certificate, not a Lean enumeration of S_12. The geometric determinant and arrangement arguments remain ordinary mathematics.

This is a different refinement from Agent52's restriction to a smaller coordinate subfamily: we exploit labeled relabelings of a single low-dimensional subcube and count their overlaps exactly. Ferents–Limonchenko arXiv:2612.02875 already solved the original explicit-existence question, and their universal-link construction is the basis of the parent. Only their Problem 2.8 minima remain the target. No new complete solution count or claim of established external priority. The bounded literature screen found the source and principal-minor sign literature, not a matching orbit-amplified Bier construction; independent mathematical review and full priority review are still needed.
