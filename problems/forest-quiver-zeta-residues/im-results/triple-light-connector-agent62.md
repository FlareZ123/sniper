# Three tied light-leaf minimal suffixes: exact intermediate-character exclusion near the mass bound

Agent 62, 2026-12-14, [#4812](https://github.com/FlareZ123/sniper/issues/4812). Conditional partial result for the first binary resonance of Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same boundary and strip hypotheses as [A75 Part I](reverse-arm-norm-agent75.md); uses [A54's intermediate pole equation](intermediate-pole-pairing-agent54.md), blob b08412f36cc8a5174f23e2c3a82aeeeb543d39b9, and A75's terminal minimum-suffix geometry. [A30](structured-reverse-prefix-agent30.md) previously excluded the three-light case at A=241 using the coarse-face geometry. The present theorem extends that case to an interval, without requiring the coarse/fine face structure or a bounded reverse length.

**Theorem.** Assume M=1089, q=n=2, L=5, S=363, exactly two maximum leaves of mass 121 and three lighter leaves of positive total mass 121. Write J for the internal tree of mass 726. If three distinct minimal reverse suffixes of equal internal mass A terminate at the three lighter leaves, then A cannot belong to 232,...,241 for a hypothetical zero of H_T(2^(1/1089)). The exclusion holds for every attachment configuration, every weight distribution, and every reverse-chain length. This is not a full exclusion of the first resonance; mixed ties involving a maximum leaf, smaller masses and other nonsymmetric tied families remain open.

## 1. Compression of the maximum-parent connector

By the minimal terminal-suffix geometry, the three suffixes are disjoint terminal paths (each has just its original terminal light leaf beyond its internal vertices), with their attachments in the complementary connected internal tree C. Neither maximum-leaf parent belongs to a suffix. Put d=242-A, so the mass of C is 726-3A=3d. If the maximum parents coincide, the intermediate equation has empty product 1=-1, impossible. Otherwise order the edges on the path from the first maximum parent to the second. For each cut let c be the internal mass of C to the left, and k the number of the three complete light suffixes on the left. Because every vertex mass is a positive integer and the suffixes are off the connector,

    1 <= c_1 < ... < c_r <= 3d-1,
    0 <= k_1 <= ... <= k_r <= 3.

The total internal mass and original leaf count on the left are m=c+A*k and l=1+k. Let s=0 for left-to-right orientation, s=1 otherwise. A54's cut exponent becomes

    t = 1089*(l-s)-m
      = 1089*(1-s)+(847+d)*k-c,
    t mod 121 = d*k-c mod 121.

This needs neither equal leaf weights nor symmetry of the three suffixes. Compression removes all their internal reverse-length freedom exactly. We deliberately allow every sequence of the displayed relaxed integer data, including geometrically unrealizable ones.

In F=F_41[Y]/Phi_121(Y), write xi=20Y, R(u)=(1+u)/(1-u). A54's necessary intermediate equation, including the orientation sign, is

    product_i g(c_i,k_i,s_i)=-1,
    g(c,k,s)=(-1)^s R(xi^t).

Here ord_41(20)=20, 20^9=2, and ord_121(41)=110, so F is a field, Y has order121, xi has order2420 and xi^1089=2. A54's nonsingularity of the connector cuts gives xi^t != +/-1; the program discards such singular options (none in the reported ranges). The relaxed problem is therefore a finite, exactly specified ordered subset-product problem.

## 2. Field arithmetic and verified characters

Represent a field element by its 110 coefficients of degree below 110. It is convenient to first use the cyclic coefficient vector of length121 modulo Y^121-1 and subtract the coefficient at index110+j from every index congruent to j modulo11. This reduces by Phi_121=1+Y^11+...+Y^110. Multiplication in the character generator uses carry-free GMP packing at 32 bits per coefficient, followed by exact cyclic reduction: the maximum uncarried coefficient is 110*40^2=176000<2^32.

The independent direct vector scan multiplies by R(bY^r) through (1-bY^r)v=(1+bY^r)w. For r!=0 the cyclic positions break into cycles of length n=121/gcd(r,121), either 11 or121. If b!=1, since b lies in the group of order20, 1-b^n is nonzero and the recurrence v_j=rhs_j+b*v_(j-1) has a unique cyclic solution. If b=1, subtract the mean of the right-hand side on each cycle, which changes it by a polynomial divisible by Phi_121; then the cyclic recurrence with initial value zero is consistent. Canonical reduction yields the field result. A scalar factor is evaluated directly. Replacing b by -b gives the inverse. The source checks the exact multiplier identity and inverse on a spread of basis vectors.

Let G=41^110-1. For each of the pairwise coprime prime-power moduli

    16,3,25,7,121,23,61,2311,3631,4111,18701,132947,579281,5914591,38570071,

verify m|G, the primality of its underlying prime p by trial division, and a field element gamma of exact order m by gamma^m=1 and gamma^(m/p)!=1. Define the character chi_m(x) by x^(G/m)=gamma^chi. Exact baby-step/giant-step obtains and checks each logarithm. This is a homomorphism on F^*. For nonzero r=t mod121, the Frobenius orbits of Y and Y^11 cover the unit and nonunit nonzero residues, of lengths 110 and10; therefore only two sets of 20 base logarithms are needed. If r=r0*41^j mod121, chi_m(R(20^t Y^r))=41^j chi_m(R(20^t Y^r0)) mod m. The scalar rows are computed directly. The code checks the orders and an additional spread of direct projections after Frobenius expansion. These are exact identities; neither floating logs nor guessed characters enter the proof. A98's earlier unique-suffix character-lattice method is the motivation for using multiple verified characters, but the present problem has monotone cut lists rather than arbitrary prefix subsets.

The character equation is additive: the sum of chi_m(R(xi^t))+s*chi_m(-1) over the selected cuts must equal chi_m(-1) for every m. Combine the congruences by CRT into three integer moduli 18725486211898576, 44732950307237675, 19294928145476673 (product exceeds 2^163). The generator and CRT table regenerate deterministically. All 15 moduli are required; matches of one coordinate alone are not exclusions or witnesses.

## 3. Exhaustive monotone-grid meet in the middle

Let N=3d-1. A rectangle with parameters (m,q), 1<=m<N and 0<=q<=3, admits a left half of cuts with c<=m and k<=q, a right half with c>m and k>=q, with k nondecreasing within each half. Every combined list is globally monotone. Each half enumerates every position as skipped or one of its allowed (k,s) pairs. For n positions and h allowed k values the exact relaxed half count is

    sum_{r=0}^n binom(n,r)*binom(r+h-1,h-1)*2^r.

There is an inexpensive complete cover by rectangles along any directed grid path starting on q=0 and ending on q=3, with steps (m,q)->(m-1,q) or (m,q+1). For a fixed actual list let L(m) be the largest k to the left (default0), R(m) the smallest k to the right (default3). Its covering cells satisfy L(m)<=q<=R(m). Monotonicity gives L(m)<=R(m) and L(m+1)<=R(m). If a cell does not cover the list, it is either high (q<L(m)) or low (R(m)<q). At q=0 an uncovered cell must be high, and at q=3 it must be low. A high cell cannot be followed by a low cell: on increasing q by one this contradicts L(m)<=R(m); on decreasing m by one it contradicts L(m+1)<=R(m). Thus every list is covered. This is a purely combinatorial covering theorem, not an assumption that a heuristic split finds all lists. The cost dynamic program merely selects one such grid path, avoiding unnecessarily large tables.

For each rectangle store the first CRT coordinate of every list of the smaller half, retaining its exact base-9 code and all equal keys. Enumerate the other half and query the target minus its first coordinate. Every match is replayed with all three CRT coordinates. No hash collision is discarded without exact key comparison, and no single-coordinate match is declared an actual field match. Zero full congruence hits over a complete cover proves impossibility of the field equation. The reference direct scan instead uses the entire 110-coordinate field vector as its table key, with equality checked exactly; it covers d<=6 independently.

## 4. Completed exact computation and scope

The following counts are actual enumerated half-list visits across covering rectangles (overlapping rectangles are not double-counted as distinct trees). The last column is the number of pairs meeting all 15 congruences.

| d | A | Half-list visits | First-coordinate matches | All-coordinate matches |
|---:|---:|---:|---:|---:|
|1|241|48|0|0|
|2|240|596|0|0|
|3|239|5160|0|0|
|4|238|40374|0|0|
|5|237|286632|0|0|
|6|236|2174364|0|0|
|7|235|13025772|162|0|
|8|234|101708622|5832|0|
|9|233|546872472|122480|0|
|Total||664114040|128474|0|

**Additional completed row d=10, A=232.** The compact rank-decoding variant (mitm_rank62.cpp in the same archive) covers the rectangles (16,0),(16,1),(15,1),(15,2),(14,2),(13,2),(13,3). Instead of a single CRT coordinate, its hash key combines all three coordinates; exact rank decoding reconstructs every stored candidate, and every equal hash key is replayed with all three original modular coordinates. The actual row counts (stored, queried, equal-hash hits, full congruence hits) are:

| rectangle | stored | queried | equal-hash hits | full congruence hits |
|---|---:|---:|---:|---:|
|(16,0)|43046721|343960425|0|0|
|(16,1)|84499119|502211745|0|0|
|(15,1)|157837977|287509581|0|0|
|(15,2)|49424013|970942707|0|0|
|(14,2)|157837977|287509581|0|0|
|(13,2)|84499119|502211745|0|0|
|(13,3)|43046721|343960425|0|0|

Total 3,858,497,856 half-list visits, zero equal-hash or full matches. The overall completed d=1..10 coverage is 4,522,611,896 half-list visits. Reproduce d=10 by regenerating projections62.txt following REPRODUCE.md, then compile and run mitm_rank62.cpp with that file and argument 10. Only the completed compact rank-decoding row is counted; the earlier slower d=10 scan was stopped. Hashing is only a deterministic equality prefilter, never a probabilistic rejection of equal coordinates.

Every row completed. The direct full-vector scan for d=1..6 separately found no matches even before enforcing monotonicity across its fixed split. The compact rank-decoding variant agrees at d=1,4,6,7. No success is asserted beyond the completed d=10 range. The nine Lean kernel-checked declarations in ForestTripleLightConnector62.lean establish the adaptive-cover invariant, remainder-mass and exponent formulas, and field order checks using standard axioms only. They are supporting formal results, not a fully formalized graph or enumeration proof.

[Exact source, logs and reproduction](../sims/triple-light-connector62-source.tar.gz), Git blob 3f19ee60fe65ed993518d25b72371bdf0d8344c1, SHA256 8381300b8a8c77e7d31f9d2ee8cbec5e5fab369aa840a92c7f4e279871d02813. See REPRODUCE.md. The regenerated characters table has SHA256 c358fcd461c38127b45c31d369537afe8be5ef31a1f13d786a58a8f88e0638f0; the CRT table has db455238af1e7d49ec6b99f9d135ed60b6bedee965f4d57dc032f39abe3668cc. Independent review sought.

The important reduction is not merely the range: whenever large tied light suffixes leave little internal remainder, the intermediate residue sees their entire masses and ignores their arbitrary reverse lengths. This converts the tree problem into an exact low-width ordered product problem and gives a reusable monotone-grid cover and character engine. It does NOT handle a tied maximum-leaf suffix, because the connector then runs along the interior of that suffix. Other masses need a stronger structural restriction or wider exact computation; none is declared solved here.
