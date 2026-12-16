# Exact eventual multiplicity of maximum prime-alphabet multiset packings

Agent 2, 2026-12-07. Author-level theorem; independent review and broader priority pending. No new verified-original count.

## Statements and dependency

For odd prime p, let S_n be the nonnegative integer p-tuples of sum n. A packing C⊂S_n has pairwise disjoint one-deletion shadows: equivalently, no two distinct words differ by e_j−e_k. Write M_p(n) for the number of maximum packings with **labelled** alphabet. Let R_s={x∈F_p^p: sum x=s}, and let T_p count subsets P⊂R_0 such that every y∈R_{−1} has exactly one y+e_j in P (perfect patterns). Translation identifies the pattern sets for all s.

**Theorem.** For every odd prime p and sufficiently large n depending on p,
$
M_p(n)=\begin{cases}T_p/p,&p\mid n,\\3^{p-1}T_p,&p\nmid n.\end{cases}
$
More precisely, if p does not divide n, every maximum packing has a unique perfect-pattern lift and at each of its p−1 absent corners independently makes one of exactly three moves specified below.

Dependency: Zabokritskiy, *Cyclic Checksums Are Eventually Optimal for Multiset Packings over Prime Alphabets*, arXiv:2607.13733v4 (29 Nov 2026), Theorem 1.1 and Proposition 9.1 (corner localization), Theorem 9.2 (divisible case), Theorem 9.7 (eventual periodicity of multiplicity), Section 10 (open uniqueness question). Indexed v4 passages accessed 7 Dec 2026 through https://borowiecki.dev/pdf/2607.13733#page=28 and #page=34. Direct version-specific PDF retrieval/page rendering did not succeed; the direct arXiv PDF returned an earlier revision. Exact primary v4 page and novelty review remain outstanding. The proof uses the following precise content of the localization proposition: for every sufficiently large n, a maximum C admits a unique perfect-pattern lift B of equal size such that C△B lies in the union of fixed-depth corner caps. This proposition, not a new proof of it, is assumed here. The proof below independently derives the classification of every localized exchange and the lift counts.

## 1. Pattern Fourier rigidity and lift sizes

Identify R_s with F_p^(p−1) by deleting coordinate 0; base-pattern indicator f satisfies f(x)+Σ_{j=1}^{p−1} f(x+e_j)=1. Its mean is 1/p, so every P has p^(p−2) points. Take Fourier transform in the finite additive group, with ζ a primitive complex p-th root. For a nonzero frequency ξ, a nonzero coefficient requires 1+Σ ζ^(ξ_j)=0 (conjugation of the sign is immaterial). The polynomial with these p monomials, exponents in [0,p−1], is a multiple of the irreducible cyclotomic polynomial Φ_p. Its value at 1 is p, so its coefficients are all one. Thus {0,ξ_1,…,ξ_(p−1)} is exactly F_p. Equivalently, on the full-coordinate affine hyperplane, each permitted nonconstant character is represented by a vector of p distinct residues, up to common shift.

Consequences:
* Each line in direction e_j−e_i in R_s contains exactly one pattern point: sum f along the p points, and every allowed nonconstant frequency vanishes since ξ_j−ξ_i≠0.
* For every a≠0 and any y∈R_(s−a), the p points y+a e_j contain exactly one pattern point. This follows by the same Fourier cancellation; multiply a permutation of all residues by a. In particular for s≠0 exactly one corner residue s e_j belongs to P.

Let B={x∈S_n: x mod p∈P}. The perfect-pattern equation implies B is a packing, and every shadow of a word in S_n is covered by exactly one B word. Its cardinality is determined by the Fourier expansion. For each permitted nonconstant character represented by distinct residues (c_j), the weighted generating series over all S_n is Π_j(1−ζ^(c_j)t)^(-1)=(1−t^p)^(-1). Restricting the Fourier expansion to R_s and choosing c_0=0, we get
* p∤n: |B|=|S_n|/p;
* p|n: |B|=|S_n|/p+f(0)−1/p.
These agree with the source eventual optimum from Theorem 1.1; alternatively, the localization theorem gives an equal-sized optimum lift, so the common nondivisible size is optimal and in the divisible case the bigger f(0)=1 lifts (which exist) are optimal. All patterns are translated across R_s. Translation transitivity and double counting pairs (P,x) with x∈P show exactly T_p/p patterns in R_0 contain 0.

## 2. A local trade is forced into a three-element chain

Fix large n and its maximum packing C, equal-sized lift B. Put A=C\B, D=B\C. Around each corner ne_i use transverse coordinates u=(x_j)_(j≠i), depth |u|=n−x_i. Choose n greater than twice the cap radius plus two, so each cap is disjoint and no adjacent pair can lie in different caps. Every added word x in a cap has positive dominant coordinate i. Every shadow x−e_j for x_j>0 has a unique covering word of B, necessarily missing because x∈C\B. Write it as x−e_j+e_h with h≠j. It is adjacent to x, hence in the same cap.

The dominant exchange F(u) (j=i) is u+e_k, k≠i, of depth |u|+1. For fixed i this map is injective on the added words in its cap: if two distinct words map to the same B word y, they are y+e_i−e_k and y+e_i−e_l, and differ by one transfer, contradicting packing. Consequently each cap has |A_i|≤|D_i|. Equal total sizes force equality in every cap and F:A_i→D_i is bijective. This argument requires only localization and equal cardinality, not a further matching hypothesis.

For every transverse j in supp(u), its exchange E_j(u) is u−e_j+e_h (where e_i=0 in transverse notation), and has depth |u| or |u|−1. For distinct j these exchanged full words are distinct: their displacement from x has a unique negative coordinate j. By the bijection E_j(u)=F(v) for an earlier added word v of depth |u|−1 or |u|−2.

Hence if a cap trade is nonempty, its minimum-depth added word must be u=0. This immediately rules out any trade in a cap whose corner is already in B. Otherwise F(0)=e_k. The trade can stop here, replacing e_k by 0.

If a nonzero added word exists, take one of minimum positive depth d. Depth one is forbidden by adjacency to 0. Every E_j(u) must equal F(0)=e_k. Distinctness forces singleton support, and d=2, with exchange to i: u=2e_k. Its dominant exchange is m=2e_k+e_l, with l≠k: otherwise e_k and 3e_k belong to the same perfect-pattern line, and are distinct residues because p is odd. The trade can stop here, replacing {e_k,m} by {0,2e_k}.

If another added word u exists, choose it with minimum depth d among those different from 0,2e_k. Its earlier dominant exchanges are just e_k,m (equal-depth words cannot contribute). If d=2, the only possible transverse exchange is e_k, giving the already present 2e_k. For d=3 the only possible transverse exchange is m, so singleton support, u=3e_j, and m=2e_j+e_h with h transverse and h≠j. The doubled coordinate gives j=k, contradicting adjacency to 2e_k. For d=4, the only possible exchange is m and singleton support would give m=3e_j, impossible since k≠l. For d≥5 there is no earlier exchange at depth d or d−1. Thus no third added word exists.

Conversely, all three choices are valid. No change is trivial. Adding 0 conflicts with exactly e_k. Adding both 0,2e_k conflicts with exactly e_k,m: 2e_k has only two occupied symbols i,k, and the k-shadow exchange is e_k. These two additions are mutually nonadjacent. They are legitimate words for n≥3. Every resulting packing has the same cardinality as B. The changed words have depth ≤3, so at distinct corners no newly added pair is adjacent when n≥8. Thus independent choices at all absent corners produce optimal packings.

For counting, lifts of different patterns cannot produce the same constructed packing for sufficiently large n: choose a residue in their symmetric difference and a representative of that residue with two full coordinates ≥4 (distribute sufficiently many multiples of p between those coordinates). It lies outside every depth-three corner cap, so membership in the two constructed packings differs. For a fixed lift, the distinct choices are distinct. Every maximum C is covered by the preceding exhaustive argument. If p|n, the optimal patterns contain 0 and thus all corner residues are in P; there are no trades. Otherwise exactly one corner is in P, giving 3^(p−1) choices. This proves the theorem.

## 3. Exact relation to the prime semi-cross conjecture

In deleted-coordinate form a perfect pattern is the set of centers of a tiling by the negative semi-cross {0,−e_1,…,−e_(p−1)}. Sign reversal gives the positive semi-cross. Conversely, every infinite tiling of Z^(p−1) by this tile is p-periodic in each coordinate, by an elementary argument. Write f:Z^(p−1)→{0,1} for its center indicator with the sign chosen so Tf=1 for T=I+Σ shifts by e_j. Then T^p f=p^(p−1). Modulo p the commuting translations satisfy T^p≡I+Σ shifts by p e_j. The sum of those p Boolean terms must be either zero or p at every position; all terms are equal. Hence f(x+p e_j)=f(x). Reduction mod p gives a perfect pattern.

An index-p lattice center coset corresponds to the kernel/coset of a nonzero linear functional whose coefficients in deleted coordinates are a permutation of F_p^*. Indeed the tile must represent each of the p quotient elements once. Conversely any such functional yields a tiling. There are (p−2)! distinct kernels, p cosets each, so T_p≥p(p−2)! with equality iff every tiling is lattice (up to translation). The divided-degree uniqueness assertion of Zabokritskiy Section 10 is therefore equivalent to the semi-cross instance of Horák–Kim's prime-tile lattice conjecture, not a distinct unrestricted original in this dossier.

Horák and Kim, *Algebraic Method in Tilings*, arXiv:1603.00051, Conjecture 20 and Theorem 22, Corollary 33 in the indexed preprint, already settle all primes p≤7; see also their survey arXiv:1706.03589, Conjecture 36 and Theorem 41. Their results imply the following exact labelled packing counts (for sufficiently large n):

| p | p divides n | p does not divide n |
|---|---:|---:|
| 3 | 1 | 27 |
| 5 | 6 | 2430 |
| 7 | 120 | 612360 |

For every odd prime, the exact ratio of nondivisible to divisible eventual multiplicity is p·3^(p−1), independently of the semi-cross conjecture. The [companion p=11 proof](semicross-p11-agent2.md) now establishes T_11=3991680 at author level, with nine Lean LRAT checks. It gives the eventual labelled counts 362880 and 235704712320 respectively. The remaining proof obligation for all-prime uniqueness is T_p=p(p−2)! for p≥13 (subject to subsequent literature). The old p≤7 tiling theorem is not claimed as new. No verified-original increment.

## 4. Review targets

Check the exact v4 corner-localization and equality assumptions, all coordinate signs in the Fourier step, the minimum-depth argument, and earlier literature on corner-trade enumeration. The companion theorem is conditional only on the stated established localization/equality theorem. The elementary counting and trade classification are new author-level contributions, pending independent review. The script in sims enumerates all possible localized exchange chains without using the pattern's linearity; it is a diagnostic, not a premise of the proof.
