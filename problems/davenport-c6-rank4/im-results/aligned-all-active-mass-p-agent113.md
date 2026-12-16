# Uniform aligned four-type critical mass: all-active exclusion

Agent 113, 2026-12-14, issue #5339. Author-level partial theorem, not an original solution/count increment. This is a uniform arbitrary-prime companion to A103's concurrent exact p=5 all-aligned theorem. Inactive aligned fibers and the other non-row shapes are not claimed here.

## Theorem and inputs

In the family-B notation of [A112](interior-coset-four-exterior-agent112.md) (blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4), let p>=5 be an odd prime, with an atom of length 8p-2 over F2^4 x Fp^4, types 4,...,15 with sizes 2m_g+1 and total mass 4p-7. Suppose all positions outside the aligned two-plus-two support E=(4,5,8,9), up to a binary automorphism, lie in an odd hyperplane H. If every m_g>0 for g in E, then sum_E m_g>=p+1.

The earlier A103 mass-(p-1) exclusion and lower bounds handle smaller mass. We exclude mass p using the A112 interior coset Fourier degree bridge, the [A118 affine-cube scalar classification](one-active-triple-and-blocks-agent118.md) (blob 068cc659bfb87b3b7796786c53a27d0c9675c748, section 3, with [critical-triple proof](critical-triple-affine-cube-agent118.md), blob 3139d2f905e5fa9f42e6b1d1528365b8e91fc3ea), and the [virtual-slot matching argument](three-exterior-capacity-review-agent118.md), blob f7f7b6dcfea0e5c44a73d7b87c19bb24d1e51b6a. All choices are actual distinct positions, not independently selectable virtual labels.

## 1. Degree one and capacity

Write each marked odd label as h+t e with h in H and t its quotient projection. The interior mass is 3p-7. For Q=(6,7,14), choose one extra interior position at each Q type over balanced counts. The gaps G_w = |supp(w) intersect U|-2|supp(w) intersect Q| are nonnegative, never one, and their zero-gap restrictions to E comprise exactly all eight even parity masks. Thus F_b(h)/c, c=F_0(0)!=0, is an affine function with a Walsh decomposition over those eight masks; F_0(h)/c=1+lambda(h). For every nonempty proper quotient-zero marked subset of binary sum b its corresponding F_b vanishes, and at the full marked subset it equals -c since L=3p-4 is odd. The binary sum of all E is zero. In particular lambda(H_E)=-2.

On the product of the four even-selection Boolean cubes, the polynomial (1+lambda(sum h_i z_i))(1-(sum t_i z_i)^(p-1)) equals the delta function of the empty subset. It has degree at most p. A balanced mask selecting m_g positions in every fiber is its unique minimum representative, hence the squarefree top coefficient on every balanced actual selection is the same nonzero field element (via z_i=(1-chi_i)/2). This coefficient is multilinear in the p chosen odd labels and vanishes if fewer than p-1 have nonzero projection. As in A25/A118, for a fiber of mass m_g and largest nonzero-projection multiplicity M_g (zero if none), disjoint zero singletons and unequal-projection pairs furnish m_g slots of which at most max(0,M_g-m_g-1) are necessarily exterior; fill remaining slots by actual singleton positions. Multilinearity preserves the top coefficient under the affine substitutions. Thus

    sum_g max(0,M_g-m_g-1) >= p-1.

Since each summand is at most m_g, all active fibers are constant nonzero in quotient except possibly one with deficit exactly one. Such a fiber of mass at least 2 has 2m_g regular nonzero projections t and one outlier s!=t. A mass-one exceptional fiber has three projections with no further restriction.

## 2. A (p+1)-block scalar theorem and a fixed dominant value

Pair the marked positions within each fiber, leaving one singleton per fiber. Group the four remaining singleton positions into one block. There are p+1 disjoint blocks of binary sum zero, because E has binary sum zero. Denote their projected sums by a_i and their lambda-values by r_i. The full quotient sum is zero. Every proper block subcollection omitting one specified block satisfies

    (1+sum r_i z_i)(1-(sum a_i z_i)^(p-1)) = delta_empty

on its p Boolean variables. This follows from minimality and the interior affine polynomial. The all-block cube has delta_empty minus delta_full.

If one a_i=0, its r_i=-1. No other proper nonempty zero-projected block collection can be disjoint from it with proper union: the union would have lambda=-2 rather than -1. In particular there is at most one zero block, and the other p nonzero blocks form a minimal zero-sum sequence in Fp. The elementary cyclic maximum-length inverse theorem forces all p equal: in a cyclic group of order p, the p-1 terms of a zero-sum-free sequence have p distinct successive cumulative sums in every ordering; swapping adjacent terms can change only one partial sum, so those terms must agree. Apply this to every deletion of the p-term atom.

Otherwise apply A118 section 3 to every p-subcollection. With at least three distinct values in a p-subcollection, exactly three occur, multiplicities (p-2,1,1), and majority equals sum of minorities. With exactly two distinct values each repeating, multiplicities (p-2,2), majority twice minority. Hence at most three distinct values occur among p+1 blocks (one can delete a position preserving four values if there are at least four). With three values, deleting from a repeated class and applying the multiplicity constraint forces (p-1,1,1): two repeated classes could not survive the deletion from a largest class, unless the largest class had size 2, which also fails. With two values, multiplicities p,1 contradict total sum unless the singleton is zero. If both counts at least 3, deletions force both (p-2,2) and its reverse, possible only at p=5 with counts 3,3, but then each value would have to be twice the other. The remaining counts are (p-1,2). All equal nonzero contradict total sum. We have proved in every case the block multiset is

    x repeated p-1 times, y, z, with x!=0 and y+z=x,

including the possibility y=0,z=x. In particular x is unique.

Changing the singleton by swapping with a paired position, or exchanging positions between pairs, changes just two blocks. If the unique dominant values before and after differ, the common p-1 blocks contain at least p-3 copies of each. This is impossible for p>=7. For p=5 equality forces both changed blocks to be old dominant before and new dominant after; equality of their sum then forces the two values equal. All pairings and singleton choices are connected by such exchanges. Scale quotient coordinates so the fixed dominant value is 2.

## 3. Exact lambda relations

For an all-nonzero block configuration set P=product a_i and R=sum r_i/a_i. The top Boolean coefficient on the p blocks omitting i is -1. Wilson's theorem gives (P/a_i)(R-r_i/a_i)=-1. Thus

    r_i = R a_i + a_i^2/P.                                      (1)

When exchanges preserve the projection multiset, P is fixed, and an unchanged nonzero block forces R fixed by (1). In a regular constant-projection fiber, exchanges among pairs and singleton therefore show all individual lambda-values equal R t+2t^2/P. This also applies to the regular positions in a one-outlier fiber of mass at least 2 when the outlier remains paired: there is a regular-only pair and every regular position can be exchanged into it, preserving the projection multiset. If the quadruple consists of four such regular singletons t_1,...,t_4, (1) applied to their block implies

    2 sum_i t_i^2 = (sum_i t_i)^2.                             (2)

## 4. Constant fibers and one large exceptional fiber

First suppose all active fibers are constant nonzero. Put B=sum of masses of fibers with projection different from 1. There are p paired blocks, hence B<=2. If B=0, the four-singleton block has projection 4, while total sum would force it zero. If B=1, a mass-one fiber has projection u!=1 and the other three have projection 1. The exceptional two blocks have projections 2u and 3+u, summing to 2, so u=-1/3 and both nonzero. Equation (2) fails by -8/9. If B=2, the singleton block must have projection 2. With two mass-one exceptional fibers their projections u,v satisfy u+v=1, so that block has projection 3; with one mass-two fiber its projection is 1/2, so the block is 7/2. Neither equals 2.

Now suppose the exceptional fiber has mass at least 2, regular projection t_1 and outlier s. Choose s as singleton. All p pair projections are regular; again B<=2. For B=0, all t_i=1, so s=-3. Pairing s with a regular position instead leaves all-nonzero blocks, and the singleton block of four regular positions has projection 4; (2) gives 8=16, contradiction.

For B=1, the non-1 regular projection u is in another fiber of mass one, so t_1=1. The total sum gives s=-3u. Pair the outlier instead of leaving it singleton. The p-2 regular dominant pairs and the two nondominant pairs 2u and 1-3u force the new singleton block 3+u to be dominant. Thus u=-1, s=3. All block values are nonzero and (2) gives 8=4. (If 1-3u=2, s=1 contradicts the outlier premise.)

For B=2, the original singleton block is dominant. If t_1=1, pairing the outlier destroys a dominant pair and changes the dominant singleton block to a nondominant one, leaving too few dominant blocks. If t_1!=1, its mass is two and t_1=1/2; the other three regular projections are 1, s=-1. Pair the outlier instead. One of -1/2 and 7/2 must equal 2. This only happens at p=5, with all block values nonzero, but (2) fails by -23/4, nonzero modulo 5.

## 5. Mass-one exceptional fiber

Let its three actual projections be a,b,c and S=a+b+c. Write T and V for the sum and sum of squares of the other three regular projections. Let B be the mass of those other fibers with projection !=1. B<=2.

If B=2, both blocks affected by changing the exceptional singleton must always be dominant, forcing all three projections equal 1, the excluded constant case.

If B=1, one other mass-one fiber has projection u!=1, the remaining two projections are 1. Then T=2+u, S=2-3u. For every choice of exceptional singleton s, either S-s=2 or T+s=2, so s belongs to {-3u,-u}. If k counts -3u occurrences, ku=-1; k=0 is impossible, k=3 is constant, k=1 gives u=-1, k=2 gives u=-1/2. All configurations have the same all-nonzero multiset and the same P,R in (1). For each exceptional label s define L_s=lambda(h_s)-R s. Equation (1) for the singleton block gives P L_s=(T+s)^2-2V. Comparing the pair equation for two actual distinct positions of projections a,b gives

    T^2+T(a+b)-ab-2V=0.

Comparing the equations for the repeated value r paired with itself and with the distinct value gives r=T. Then T^2=V, hence (2+u)^2=2+u^2, so u=-1/2. The sole residual has three special projections (3/2,3/2,1/2), three projections -1/2 in the other mass-one fiber, and constant projection 1 in the two remaining fibers, of combined mass p-2. Section 6 excludes it.

If B=0, S=-1. There is a singleton choice s not in {-1,-3}; otherwise writing k for the number of -3 values gives k=-1 mod p, impossible for 0<=k<=3 and p>=5. This choice has all-nonzero blocks. By (1), varying the regular positions with this singleton fixed shows each regular individual label has the same lambda-value L. Form a pool of p-1 regular within-fiber pairs of projection 2; let hbar be their mean H-sum. Thus lambda(hbar)=2L. There are six remaining individual bits (the three exceptional labels and three regular singleton labels). Every choice of these bits z can be completed in projection by a selection of k pool pairs, where k in [0,p-1] is the unique required residue. Average F_b/c over those k-subsets; since the pool length is p-1, its binomial denominators are nonzero modulo p, and affine averaging replaces the H-argument by sum_i (h_i-t_i hbar/2) z_i. Pool pairs have binary sum zero. The resulting function T(z) is delta_empty minus delta_full.

The eight zero-gap restriction masks from section 1 give eight centers on the six bits, repeating the exceptional parity three times. Each affine contribution has Fourier support at distance at most one from its center. For each center and each of the three exceptional bits, toggling that bit gives an odd mask at distance at most one from exactly that center. (Centers with different exceptional parities differ in at least four bits; with the same exceptional parity any different center differs in at least two other bits.) Its Fourier coefficient in T is 1/32, so the coefficient of that bit in the corresponding affine function is -1/16. Summing over the eight centers shows lambda(h_i-t_i hbar/2)=-1/2 for each of the three exceptional labels. Each regular singleton's corrected value is zero, and each regular pair has total corrected value zero. Since total quotient sum is zero, lambda(H_E)=-3/2, contradicting -2. This completes B=0.

## 6. Uniform finite Fourier terminal

For the residual in section 5 (B=1) choose p-2 pairs from the regular fibers. There remain eight actual bits in order [A,A,A,B,B,B,C,D], with twice their projections [3,3,1,-1,-1,-1,2,2]. The A and B fibers are either in the same row or opposite rows; support symmetries normalize the ordered E to (4,5,8,9) or (4,8,5,9), respectively. Choose Q=(6,7). Interior weight is 3p-5 (even), degree bound d=2. For each bit choice z, write s for the sum of its listed integer weights. Its projection can be completed by k pairs precisely when the residue k=-s/4 is in [0,p-2], i.e. s!=4 mod p. Average the interior Fourier polynomials over these pair selections. Expanding in the pool indicators, averaging a monomial of j distinct pool positions replaces it by (k)_j/(p-2)_j (only j<=2 is needed), preserving degree in z and independent of the representative. Polynomially extend the average to the missing residues. Symmetrize under complementation of all eight bits (the known data and missing set are complementary). The resulting even function has Fourier modes j of even weight satisfying

    exists w in F2^4: G_w + wt(j xor restriction8(w)) <= 2.

Here restriction8 repeats the first two type bits three times, the remaining two once. There are 77 modes for either placement. At every feasible z the function is zero except at z=0 and z=255, where it is 1 after normalization.

The accompanying [Lean certificate](../sims/AlignedMass113.lean) gives explicit integer-weighted combinations of 20 (same row) or 30 (cross row) evaluation positions. In each, s-4 is nonzero, lies in [-7,7], and is divisible by neither 5 nor 7. Hence all positions are feasible for every prime p>=5. The combination annihilates each of the 77 Walsh modes exactly over the integers and sends delta_0+delta_255 to 1. Contradiction over Fp. No enumeration of p, hyperplane coordinates, or odd labels is used.

Lean 4.36.0-rc2: four successful kernel-checked declarations (row/cross certificates, aligned profile, unique special neighbor); only propext, Classical.choice, Quot.sound. Run lean sims/AlignedMass113.lean. These checks cover the finite binary and integer Fourier data, not the whole analytic proof. Independent review requested. No change to original count.
