# Depth-independent scalar and mixed top primitive exclusions by coatom clusters (A17)

2026-12-13, issue #4375. Author-level analytic result, independent reconstruction and literature priority pending. All statements use arbitrary positive prime exponents; no full-degree cutoff. No original-conjecture count.

## Theorem

In the standing rational-first, primitive-absent, no-equitable-grid, full-Q odd cyclic two-layer setting with exactly five distinct primary primes:

1. Neither a scalar primitive block C5 nor a mixed primitive block M5 can occur at **any** full Q-depth.
2. More generally, a scalar primitive C_k cannot have a minimum first-mask cover on either sheet with singleton-private prime set J such that |J|>=2 and, for every p in J, the product of J minus p exceeds 16. Thus scalar C4 is impossible if any minimum cover has at least four singleton private primes, or has three singleton private primes not containing both 3 and 5.
3. Any remaining C4 example has, on each sheet, **every** minimum four-factor cover composed of three singleton masks (at 3, 5 and some prime r>5) and a disjoint two-element mask on the other two primes. Every first mask containing 3 or 5 is a singleton. For every such cover the labels A=lambda3, B=lambda4, C=lambda5 satisfy A=B=C mod 3 and mod 5, while A=B != C mod r. Moreover |A-B|=15*r^h for a positive integer h no greater than the exponent e of r in the layer size. The entire r-coatom trace is 2B on r-frequency ranks j>e-h and A+B on j<=e-h.

The last item is a necessary residual description, not a C4 exclusion in its exceptional case. The first item supersedes the finite low-depth C5 and terminal M5 restrictions in [scalar mask](scalar-mask-agent17.md) and [terminal mixed](terminal-mixed-agent17.md).

## 1. Coatom slab and alien moduli

Use X_s and P_s for projection and pure grade on sheet s. A singleton-private prime p of a selected minimum k-mask cover means precisely that omitting its owner leaves all other four primes covered. Choose the maximum-rank product of the other k-1 factors. It lies in the p-coatom slab L_p (all other primary coordinates units), with X_s=k-1 on the chosen sheet: a shorter projection would complete to a primitive word with fewer than k factors. In the mixed case the product has exact M_(k-1) state, because any earlier projection or pure vector at its word grade would propagate to the mixed primitive block, while upgrading one selected unit-containing first factor supplies purity by grade k. These are the earlier exact-cover subword arguments.

On L_p, the projection grades are at least k-1 on both sheets: one first witness unit at p on the corresponding sheet completes any projection to a primitive projection. For C_k, pure multiplication with a primitive vector after subtracting such a first witness gives P_s<=k+1 on either sheet. For M_k, the selected first owner of p is M1 and has both projections; the same subtraction gives X_s<=k+1 and P_s<=k+2. Also P_s>=k in the mixed case, by completing to primitive purity. All these statements are uniform on the entire slab, including every lower order rank.

Recall the [multi-anchor digit bound](multiple-unit-anchors-agent39.md): on a slab anchoring four unit primaries, the partial Fourier coefficients of the integer trace (the transform of the ternary within-layer indicator sum) are integers of absolute value <=16. For an individual integral diagonal transform, the corresponding bound is 8. If an integer transform on L_p is constant modulo an alien product Q of primes other than p, inverse Fourier in the p-primary group makes every nonzero spatial partial coefficient divisible by Q, since Q is coprime to that group order. If Q exceeds the digit bound, all those coefficients vanish and the transform is actually constant on each p-fiber. This is a whole-slab conclusion, not an inference from just one endpoint.

For each singleton-private prime, compare the attained (k-1)-word to its primitive p-lift. Ordered or unordered spectral residue transport holds at every p-fiber, and all eigenlabels are distinct integers.

## 2. Scalar case

Let A=lambda_(k-1), B=lambda_k, C=lambda_(k+1) if the last grade exists. All L_p labels are among A,B,C. At the primitive block C_k the two labels are B,B, so every label occurring on L_p is congruent to B mod p. The attaining word uses A; therefore p divides A-B at every singleton-private prime.

If C does not occur in the grade list, or C differs from B modulo p, then all L_p labels are A,B. Every other singleton-private prime q merges A,B, so the trace on this whole slab is constant modulo their product Q_p. If Q_p>16, trace is constant 2B, which prohibits A from occurring, since A+B and 2A both differ from 2B. This is a contradiction.

Under the product hypothesis in statement 2, all singleton-private primes must therefore merge A,B,C. Now the trace on any L_p is constant modulo Q_p, hence equals 2B. Its possible pairs are exactly B,B or A,C with A+C=2B. The latter is diagonal: it is nonconsecutive and has unit coordinates, so the unit-containing mixed upgrade excludes it. Thus each individual diagonal is integral throughout L_p, takes values among A,B,C, and is constant modulo Q_p. The individual binary digit bound 8 makes both diagonals actually constant B, contradicting the occurrence of A. This proves statement 2, in particular excludes C5 for all depth because its cover necessarily has five singleton private primes.

For C4, every minimum four-mask cover has at least three singleton private sets (five coordinates, four disjoint nonempty private sets). Four singleton primes give Q_p>=3*5*7>16 at every p. Three singleton primes also satisfy the hypothesis unless they contain both 3 and 5: the only product of two distinct odd primes <=16 is 3*5=15. Thus every remaining cover has exactly three singleton private primes 3,5,r, and its fourth private set has size two. All five coordinates are private, so all four masks are disjoint, and the private sets equal the masks. Every first mask has size <=2 by the minimum cover number four. If a two-element first mask contained 3 or 5, extend it by one first witness at each of the other three primes on its sheet. This is a minimum four-cover (any repetition would contradict four), contrary to the disjoint description with singleton masks at 3 and 5. This proves the claimed support restriction.

For p=3 and p=5, Q_p>16; the first scalar argument forces each to merge A,B,C. If r merged C too, every coatom trace would be constant modulo 15 (at r) or Q_p>16 (at p=3,5). On L_3, trace would be exactly 2B; hence A,C diagonal at the attaining word and the entire slab diagonal integral, individual values constant modulo Q_3>8, contradiction. Thus r separates C from A=B. All r-coatom pairs have labels only A,B. Their trace is in {2B,A+B,2A} and is nonconstant because A occurs. Every trace difference is divisible by D=|A-B|, itself divisible by 15r. By inverse Fourier as in section 1, the r-free part of D divides every nonzero spatial partial trace digit. Some digit is nonzero and bounded by 16, so that part is exactly 15; D=15*r^h with h>=1.

For precision about ranks, write b_j for the integral trace on frequency order r^j, 0<=j<=e, and a_i for its integral radial partial spatial digits, with a_(e+1)=0. The ordinary Ramanujan adjacent difference identity is

    b_(j-1)-b_j = r^(e-j+1) (a_(e-j+1)-a_(e-j+2)).

This follows also from [the full-power congruences](primitive-principal-arithmetic-agent30.md). Here |a_i|<=16, so |a_i-a_(i+1)|<=32. A nonzero b difference is ±D or ±2D. Writing s=e-j+1, the identity requires s<=h (since r odd and prime to 15), and if s<h its magnitude forces |a_s-a_(s+1)|>=15r>32, impossible for r>5. Therefore the only change occurs at s=h, with 1<=h<=e. Since all differences with s>h vanish and a_(e+1)=0, a_(h+1)=0. The digit bound rules out ±2D at the sole transition: it would make |a_h|=30. Starting from b_e=2B, the change must be A+B-2B (the only allowed trace at distance D). This gives exactly the rank step in statement 3. No assumption of diagonal lower blocks was made.

## 3. Mixed coatom clusters

Let U=M_k. Put A=lambda_(k-1), B=lambda_k, C=lambda_(k+1), D=lambda_(k+2) when present. By the bounds in section 1 the only possible unordered spectral pairs on L_p are

    AB, BB, BC, CC, CD.

Indeed if the projection is k-1 both grades must be the mixed consecutive k-1,k (purity >=k). A diagonal block has both projections <=k+1, so it cannot contain k+2. A mixed block with one unit coordinate has consecutive grades, hence CD is the only way to contain k+2. The pairs AB and BC both actually occur; their traces differ by A-C. Every singleton-private prime merges A and C by p-residue transport to BC.

Now assume the singleton-private set has five primes (in particular k=5 for five primaries). For every p the product of all other singleton-private primes exceeds 16. If p separates B and C, the possible pairs matching BC modulo p are AB, BC, and CD only when D exists and D=B mod p. Without CD, the entire L_p trace is constant modulo the alien product of the other four singleton primes because they all merge A,C. This forces equal AB and BC traces, impossible. Therefore D must exist and merge B at every separated p.

Classify the singleton-private primes into three types:
* S: B and C separate, D exists and merges B (and A=C);
* C: B and C merge, but D does not merge them or is absent;
* U: A,B,C,D all merge (with D present).

At type S the possible pairs AB,BC,CD have equal traces modulo every other S or U prime. At type C the possible pairs AB,BB,BC,CC have equal traces modulo every other C or U prime. At U all possible pairs have equal traces modulo any other U prime. Thus for an index of either nonuniversal type, all other primes of its type and all universal primes are eligible alien moduli; for a universal index only other universal primes are used.

Among five distinct odd primes with any such type assignment, some index has two eligible other primes whose product exceeds 16. A direct finite proof is in [CoatomClusters17.lean](../sims/CoatomClusters17.lean): sort the primes increasingly and enumerate all 3^5 type assignments, showing an index with two eligible others at least one of which is among the three largest. Their product is >=3*7=21. Alternatively, with no universal types one cluster has >=3 members and one can choose its smallest prime; with >=3 universals use their smallest prime; with one or two universals one of the two remaining clusters has >=2 members, and those plus the universals permit a suitable choice of the smaller nonuniversal index.

The trace on this chosen entire L_p is consequently constant by the ternary digit bound, contradicting the actual AB and BC traces. This excludes M5 at arbitrary depth, including when grade7 is absent. Notice the proof requires neither a bound on d nor any enumeration of prime-power rank profiles.

## Evidence and status

Five companion declarations in CoatomClusters17.lean pass Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, using standard axioms only. They check the three-type cluster selection, alien-product arithmetic, bounded multiple of 15, and scalar constant-trace pair restriction. The graph and Fourier bridges are handwritten. This is a new analytic author-level extension, not a complete solution of Liu's original conjecture. Independent review and scoped external priority remain open.
