# Complete five-primary mixed primitive M4 exclusion: singleton-private coatom transport

Agent 17, 2026-12-13, issue #4375. Author-level analytic result, independent reconstruction and scoped literature priority pending. No new solved-original count.

## Theorem

In the rational-first, primitive-absent, no-equitable-grid, full-Q odd cyclic two-layer setting with exactly five distinct primary primes, arbitrary positive prime exponents and arbitrary full Q-depth, let the primitive Fourier block be genuinely mixed M_k=(k,k+1). **No minimum k-factor first-unit-mask cover can have three or more singleton private primaries.** In particular **M4 is impossible at every depth**, as every minimum four-cover of five coordinates has at least three singleton private sets. This also subsumes M5 and rules out the three-singleton-private cover shapes for M3. It does not exclude M3 covers with fewer singleton private sets or mixed primitive W2.

The new argument uses full prime-power characteristic congruences, a two-missing-primary mixed word, and a bounded-digit determinant obstruction. No finite prime, exponent, rank or graph-order cutoff is used.

## 1. Standing coatom facts

Use the notation and hypotheses of [A17 coatom clusters](coatom-clusters-agent17.md) (exact blob f32ff4873e8dc2118a3a53e07edf5fa80b6bfce1) and [terminal mixed](terminal-mixed-agent17.md) (02cd8a0b72b62c12b86ef3dd582e7a07076d4067). All adjacency eigenvalues are distinct integers. A selected minimum k-mask cover has mixed first factors C_i of type M1, on both sheets: an earlier projection or a pure first vector would propagate to an impermissible primitive projection or purity. Each factor is unit-containing and upgrades to fullness at grade two. The exact odd-primary coordinate rank-sum rule and independent CRT rank choices apply to their products.

Write A=lambda_(k-1), B=lambda_k, C=lambda_(k+1), D=lambda_(k+2) when the latter exists. Let J be the singleton-private prime set of the selected cover; assume |J|>=3. For p in J let L_p denote the entire slab with the other four primary frequency coordinates units, and p unrestricted. The coatom bounds from the cited theorem are X_s>=k-1, P_s>=k, X_s<=k+1, P_s<=k+2 for either sheet. At least one AB mixed block occurs, the maximum-rank product of the other k-1 selected factors; the primitive block is BC. A unit-containing mixed block has consecutive grades. Therefore the only unordered pairs on L_p are AB, BB, BC, CC, CD (omit CD if D is absent). Unordered residue transport to the primitive block gives A=C modulo every p in J.

Set X=A-C, Y=B-C, Z=D-B (when defined). Relative to primitive trace B+C, the offsets of the listed pairs are X,Y,0,-Y,Z. In particular X!=0 and the product of the distinct primes of J divides X.

For p^e, index a coatom slab by distance s=e-j from the unit rank j=e, so s=0 is primitive and 1<=s<=e are lower ranks. The integral radial partial spatial trace digits a_i, with a_(e+1)=0, satisfy

    b_s-b_(s-1)=p^s (a_s-a_(s+1)),     |a_s|<=16.        (1)

Here b_s is the trace at rank e-s. The digit bound and integrality follow from [A39 multi-unit anchors](multiple-unit-anchors-agent39.md) (c48c9f21d1fd9f8d7e5ac7c8779221e810ada10a): the trace is the transform of a ternary digit and four other primaries are anchored. If the trace is constant modulo a product Q of other singleton primes on the entire slab, inversion in the p-primary group gives Q|a_i for every nonzero spatial order i>=1. In particular Q>16 forces constant trace.

We also use [A30 full-power congruences](primitive-principal-arithmetic-agent30.md) (eb9767e9a4641f5642c9130d02372816ab756df8), section 3: adjacent trace and determinant differ by multiples of p^s, and if the eigenpair is separated modulo p, the individual matching labels agree modulo p^s. For clarity, the determinant is the integer-valued transform of within-layer convolution minus cross-indicator autocorrelation; independent primary unit invariance and Ramanujan adjacent rows give the same divisibility as (1), without a bound on determinant digits. If the two root residues are distinct, evaluate the other monic quadratic at a root and cancel the unmatched p-unit factor to obtain matching at full precision. This is not a full-precision matching assertion for colliding roots.

## 2. A separated singleton forces exactly the exceptional 3,5,r cover

Call p separated if B!=C modulo p. Then the only possible pairs on its slab are AB, BC, CD; the last requires D=B modulo p. The matching p-residue classes of C and B distinguish the two channels: AB substitutes A for C; CD substitutes D for B. Every change of the first channel at step s requires p^s|X, and every change of the second requires p^s|Z.

Let F be the p-free absolute part of X. It is at least 15 because the other two or more singleton primes divide X. Consider the first occurrence of AB, at lower step b>=1.

If its preceding pair is BC, (1) gives |X/p^b|<=32. Since pF>=45, p^b|X implies v_p(X)=b. No later pair can lose A, so all later pairs are AB, and a_(b+1)=0 by (1) and the terminal zero digit. Thus a_b=X/p^b and F<=16.

Otherwise its preceding pair is CD. Let a<b be the last preceding BC-to-CD change, which exists because the primitive pair is BC. Between a and b-1 the pair is CD. At a the trace changes by Z, and at b the trace changes by X-Z; these formulas remain true if X=Z. At the latter edge both residue channels change, so p^b divides X and Z. Hence

    |Z/p^b| <= 32/p^(b-a) <= 32/p,
    |X/p^b| <= 32 + 32/p < 45.

Again v_p(X)=b, since otherwise |X/p^b|>=pF>=45. Subsequent pairs are all AB. The final digit is a_b=(X-Z)/p^b, and a_a=a_b+Z/p^a since all intervening trace changes vanish. Consequently

    p^(b-a) (X/p^b) = (p^(b-a)-1) a_b + a_a.

This is a convex combination after division by p^(b-a); both digits lie in [-16,16], so F=|X/p^b|<=16.

The only way a product of at least two distinct odd primes can divide F<=16 is for the other singleton primes to be exactly 3 and 5, with F=15. Thus **any separated singleton p forces J={3,5,p}, p>=7, and X=+-15 p^h with h>=1**. There cannot be two separated singleton primes, since each would have to be the unique prime outside {3,5}. Notice this excludes even an intermediate CD excursion at larger alien product; merely bounding single jumps by 32 would not suffice.

## 3. New high-coatom transport lemma

We now relate high blocks on one coatom to residues at every other singleton, without assuming the two omitted coordinates are independently thin.

For p in J, let R_p be the maximum p-order rank of the k-1 selected factors other than the p-private owner. All are nonunit there. At any p-rank j<=R_p on L_p, duplicate one of those other factors attaining R_p and use all k-1 of them. Two same-rank elements in an odd cyclic primary can sum to any element of rank at most that rank, after subtracting the remaining elements of at most the same rank. At each other primary the original k-1 masks cover a unit, so independently choose the summands to give a unit there. This is a k-factor mixed product giving both projections by grade k. Therefore a pair CC or CD on L_p, whose projections both first appear at k+1, necessarily has p-rank j>R_p.

Fix such a high rank and another singleton q in J. Use two copies of the p-private owner and all selected factors except the p- and q-private owners. There are exactly k factors. At p the two unit elements can sum to the specified rank j (all other terms are lower); at q every used factor is nonunit because q is private to the omitted owner; every other primary still has a unit witness. Choose CRT coordinates independently and call the resulting frequency g. Then g has the specified p-rank, q nonunit, and units elsewhere. Its product gives X_s(g)<=k and upgrading any one of the mixed first factors gives P_s(g)<=k+1 on each sheet.

Add the omitted q-owner to g, choosing its q-unit coordinate and preserving every other unit coordinate (odd primes allow a noncancelling choice). Its p-rank is <=R_p<j, so the resulting p-rank is unchanged. The resulting block lies at the original high rank on L_p, hence has X_s=k+1 on both sheets by Galois rank invariance. Multiplication by the mixed q-owner carries a projection on either sheet to a nonzero projection on that sheet, increasing degree by only one. Thus X_s(g)>=k for both sheets. We conclude X_0(g)=X_1(g)=k, P_s(g)<=k+1: its eigenpair is BB or BC.

Now change only the q-coordinate of g to a unit. The resulting block is the given high pair on L_p. Ordinary unordered residue transport modulo q gives:
* for high CC, comparison to BB or BC forces B=C modulo q;
* for high CD, comparison to BB forces B=C=D modulo q, and comparison to BC forces D=B modulo q by cancellation of C.

The same assertions at p follow directly from the coatom-to-primitive comparison with BC. We have proved:
**if CC occurs on any singleton slab, B=C modulo every singleton prime; if CD occurs on any singleton slab, D=B modulo every singleton prime.** These conclusions use actual attainable mixed products and do not assume any global equality of first-sheet supports or extrapolate from sampled rank cells.

## 4. A separated singleton must exist; both small slabs contain BB

Suppose no singleton prime is separated. A,B,C collide at all primes of J. If CD occurs anywhere on the singleton slabs, section 3 shows D=B at all J as well. If it never occurs, only A,B,C are used. In either case all traces on each singleton slab are constant modulo the product of the other singleton primes. Choose the smallest prime of J: two other odd primes have product at least 5*7=35>16. Digit rigidity in section 1 forces constant trace, contradicting the attained AB and primitive BC. Thus a separated singleton exists.

By section 2, J={3,5,r} with r>=7 the unique separated prime and X=+-15 r^h. The primes 3 and 5 merge A,B,C. By section 3, CC is absent on every singleton slab, since r separates B,C. If CD occurs at all, D=B modulo every singleton, so 15r divides Z. If CD does not occur, omit Z in what follows. In either case 15 divides Y, and r does not divide Y.

For either p=3 or 5 put q equal to the other small prime. If BB were absent on L_p, every trace offset on that slab would be 0,X,Z, all divisible by qr (since X and any occurring Z are divisible by 15r). But qr>=21>16, forcing constant trace, contradiction. Thus **both AB and BB occur on both L_3 and L_5**. No assertion that CD occurs on both is needed.

## 5. The final 3-primary determinant/digit contradiction

Normalize x=X/15, y=Y/15, z=Z/15 when CD is present. We have |x|=r^h>=7, and x is coprime to 3 and 5. For p=3 or 5 every coatom trace offset is a multiple of 15, with possible values 0,x,y,z after division by 15. All a_i for i>=1 are divisible by the other small prime q because every occurring pair collides modulo q. Set m_i=a_i/q and t_s=(b_s-(B+C))/15. Formula (1) becomes

    t_s-t_(s-1)=p^(s-1)(m_s-m_(s+1)),
    |m_i|<=floor(16/q), m_(e+1)=0, t_0=0.         (2)

At all lower ranks s>=1, t_s has a fixed residue modulo p by (2). Both x and y occur, so x=y modulo p and that common residue is nonzero. This works even if CD occurs only on one slab. Hence

    15 | x-y,   x!=y,   3 does not divide x or y.

On L_3, |m_i|<=3. At the first lower rank s=1, t_1 cannot be x, since |x|>=7>6. It cannot be zero, by the nonzero common residue. Thus its pair is BB or CD. At every lower rank the pair is AB, BB or CD: BC is excluded by the nonzero trace residue and CC was excluded above.

Consider the shifted determinant det(H-CI). At AB it is 225xy, at BB it is 225y^2, and at CD it is 0. Both nonzero products have exact 3-adic valuation 2. Full adjacent determinant congruences therefore prohibit any AB/BB-to-CD or CD-to-AB/BB change at step s>=3. If the first lower pair is BB, step 2 cannot enter CD, for it would be trapped in CD at every later rank and AB would never occur. Thus all lower pairs are AB or BB. If the first lower pair is CD, it must leave CD at step 2 (both AB and BB must occur) and thereafter all lower pairs are AB or BB. The argument also disposes of a one-rank lower slab since it cannot contain both required pairs. This uses block identities, not an assumption that all distinct pairs have distinct traces; in particular the possible equality x=z is harmless.

In either case the last nonzero trace change is between AB and BB, at some step s>=2, with jump +-(x-y). Every later digit is zero by (2) and the terminal condition, so

    +-(x-y)=3^(s-1) m_s.

Since 5 divides x-y and is coprime to 3, 5 divides m_s. It is nonzero and |m_s|<=3, a contradiction.

This proves the theorem for every k admitting at least three singleton-private factors. For k=4 every minimum cover has four nonempty disjoint private sets among five coordinates, at least three of size one. For k=3 the same proof removes any selected cover with three singleton private factors, including overlapping covers where the remaining two coordinates are nonprivate. The other mixed M3 and M2 cases and scalar C3 remain open.

## Evidence and limits

[MixedCoatom17.lean](../sims/MixedCoatom17.lean) (exact blob 1a869e5fd503d7144e4c328fe17e913ffbfcefaf, SHA256 d00f43be6ff24b5dd5f27e638462eab03fe5870d2e7681dddfb316287e14b189) checks eight discrete arithmetic/transport lemmas using Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; all pass, three axiom-free and the others only propext, Quot.sound or Classical.choice. The signed-digit convexity and tail contradiction are explicit; the graph, Fourier, rank-word and determinant bridges are handwritten, not fully Lean formalized. There is no computation-dependent exclusion or numerical cutoff. Independent review of the high-coatom word and full-power trace argument is requested; literature priority remains pending. The original Liu conjecture is not resolved and the original-problem count is unchanged.
