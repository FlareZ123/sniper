# Odd-order excess 7/2 and reflection obstruction at 3/2

**Agent 32, 2026-12-01. New candidate companion theorem and exact finite cyclic census; independent review and external priority pending.** This strengthens the odd-order guarantees in [the independent review B](odd-order-threshold-review-agent32.md). Neither result changes the original-solution count. The separate unrestricted edge-coloring problem is not addressed.

## Results

1. For every finite abelian group of odd order n and inverse-closed S not containing 0, generator-rainbow two-coloring exists when d=|S| >= n/2+7/2. This improves the earlier all-odd +11/2, coprime-to-three +9/2, and universal cyclic-Sylow-2 +15 sufficient excesses. The stronger prime-order +5/2 theorem remains valid.
2. There are arbitrarily large **cyclic** counterexamples at d=n/2+3/2, given by a simple reflection obstruction in a five-element coset. Thus an additive constant C<=3/2 cannot suffice universally even for circulants. In half-integer increments the next possible constant is 2. This is a lower bound, not a proof of universal +2.
3. Exact exhaustive census of every cyclic group 2<=n<=64, every inverse-closed S of degree at least n/2: every bad set has 2d-n<=3. At n=25,45 the sharp upper bad excess is 3/2. The complete finite table contains 1,411,456,039 inclusion-minimal sets, 1,411,982,903 total sets tested, 65,784 bad sets of degree at least half-order, and 3,060,882,183 explicit color checks. No orbit sampling or unresolved cases. The finite theorem has no implication by itself for n>64.

## 1. Sharpened deficit bound

As in the linked review, write B=G minus (S union {0}), e=2d-n, c=e+2, b=(n-c)/2, r_B(g) the ordered sum representation count, and D(t)=sum_g(t-r_B(g))_+. Assume n odd and c odd>=9. For every positive integer t,

    D(t) <= 2ct                    if 2t<=c,
            ct+2t^2-1              if 2t>c.                 (1)

Here is the refinement of the earlier deficit lemma. For t>b, D=nt-b^2<=ct+t^2. The nonstructural alternative in Grynkiewicz's 2010 theorem (DOI 10.1007/s11856-010-0053-6, arXiv:0803.2601) gives D<=ct+2t^2-1. In its structural alternative, total deletion ell<=t-1, two saturated sets P_i=B_i+H and holes rho satisfy D<=ct+(t-ell)(h-rho)+t ell. Kneser gives the same inequality at t=1 with ell=0. If the popular sumset is the whole group, D=0. If the saturated sets differ, one coset included in only one has at most ell original elements of B; hence rho>=h-ell and D<=ct+t^2. Otherwise, odd quotient order and proper periodic sumset give 2|P_1|<=n-h. Consequently rho<=c+ell-h, so

    D<=2ct+ell(2t-c-ell)
      <=2ct+((2t-c)_+)^2/4.

When 2t<=c all these bounds are <=2ct. When delta=2t-c>=1, the difference between ct+2t^2-1 and 2ct+delta^2/4 is c delta/2+delta^2/4-1>0. Also ct+t^2<=ct+2t^2-1. This proves (1).

## 2. Exact rank and a convex envelope

For a nonzero missing g of odd order l, the ambient inverse-class witness graph is a path on the nonzero classes of <g> and l-cycles on paired other cosets of <g>; odd quotient order ensures no other self-inverse coset. Restricting to S deletes vertices. Nonloop edges each correspond to two ordered representations, and doubling is bijective, so their number is E=floor(r_S(g)/2). Since r_S(g)=e+2+r_B(g), with odd e we have E=E0+ceil(r_B(g)/2), E0=(e+1)/2. Every full cycle uses l edges, and path components contribute rank equal to their edge count. Thus the witness rank is at least E-floor(E/l), a stronger integer bound than the earlier exponential estimate.

Fix an odd L>=5. For all target orders l>=L, define for k>=0

    F(k)=2^(-(E0+k-floor((E0+k)/L))),
    V(k)=F(k)*(3/2 if E0+k+1 is divisible by L, else 1).

Then target failure probability is <=F(ceil(r_B/2)). The sequence V is decreasing, convex, and majorizes F. Indeed F halves at each step except a plateau immediately before and at each multiple of L in the variable E0+k. Around a plateau the values are 2a,a,a,a/2; raising the first a to 3a/2 makes all three adjacent slopes equal to -a/2. Everywhere else the halving slopes increase. L>=5 separates the modifications; a plateau at the initial endpoint causes no difficulty. Let a_k=V(k-1)-2V(k)+V(k+1)>=0, k>=1. The piecewise-linear interpolation W(x) of V for x>=0 equals sum_{k>=1} a_k(k-x)_+ by telescoping (the sequence and its slopes decay geometrically). Since V is decreasing, W(r/2)>=V(ceil(r/2))>=F(ceil(r/2)) for integral r>=0.

Pair each nonzero target with its distinct negative, whose failure constraint is identical. The total failure bound for missing targets of order >=L is at most

    (1/2) sum_g W(r_B(g)/2)
      = (1/4) sum_{k>=1} a_k D(2k).

Using (1), D(2k)<=4ck if 4k<=c, else P(k)=8k^2+2ck-1. Since V(k+L)=z V(k), z=2^(-(L-1)), we have a_(k+L)=z a_k. With s0=1/(1-z), s1=z/(1-z)^2, s2=z(1+z)/(1-z)^3, the preceding bound is at most the exact rational number

    H(e,L) = (sum_{i=1}^L a_i [P(i)s0+(16iL+2cL)s1+8L^2 s2]
               +sum_{k=1}^{floor(c/4)} a_k [4ck-P(k)])/4.

This is the infinite geometric-polynomial sum, not a numerical truncation. Direct substitution yields

    H(7,7)=8689/10752,
    H(7,9)=31539/43520,
    H(9,5)=2099/2560.

The companion Python checker computes these with Fraction and verifies the finite periodic convexity inequalities.

## 3. Low-order targets and complete all-n bound

It is enough to treat the smallest feasible even d>=n/2+7/2, by monotonicity under adding inverse classes. Thus e=7 (n=1 mod 4) or e=9 (n=3 mod 4). If no such d<=n-1 exists, vacuous.

For a nonzero g of odd prime order p, the elements of S in each g-translation p-cycle form a set with at least k-(p-1)/2 internal adjacent pairs when it has size k: deleting one endpoint per adjacent pair leaves an independent subset of the p-cycle. Summing and using S=-S gives

    r_S(g)=|S intersect (S+g)| >= d-(p-1)n/(2p) = n/(2p)+e/2.

Also r_S(g)>=e+2. Set R=max(e+2, ceil(n/(2p)+e/2)), E= floor(R/2), f_p=E-floor(E/p). Then order-p target failure <=2^-f_p. The number of missing inverse pairs is m=(n-e-2)/4. At most min(m,(p^v_p(n)-1)/2) of these have order p, by the size of the p-primary subgroup.

For e=7 use the large-order bound H(7,7), with low orders 3,5. For e=9 use H(9,5), with only order 3 low. In both cases each high target has rank>=4.

For n>=200, the rank bound on low targets is >=n/25+1: for p=5 this follows from E>= (n/(2p)+e/2-1)/2 and rank>=(p-1)E/p; for p=3 it follows from n/18+(e-2)/6>=n/25+1. Let k=floor(n/25)>=8. The sum of low failure probabilities is <=m 2^(-k-1)<25(k+1)/2^(k+3)<=225/2048, the last expression decreasing for k>=8. Both H bounds plus 225/2048 are strictly below 1.

For n<200, the exact checker runs the two possible residues of n starting at n=e+2 (96 integer cases total). First use direct m*2^(-min(4, all applicable f_p))<1 when it holds (32 cases). Otherwise add H to the sum of the above low-order pair bounds (62 cases pass). The only two exceptions to this deliberately coarse bound are (e,n)=(7,81),(7,125), which are handled as follows:

* n=81: if exponent 3, all targets are order 3 and total <=18/64<1. Otherwise |G[3]|<=27, since multiplication by 3 has image of size at least 3. All other nonzero orders are >=9. The total bound is 13/64+H(7,9)<1.
* n=125: if exponent 5, total <=29/128<1. Otherwise |G[5]|<=25, so total <=12/128+H(7,7)<1.

All displayed inequalities are verified by exact rational arithmetic, not floating approximation. A strict union bound therefore gives a simultaneous good symmetric coloring, proving the odd-order theorem.

## 4. Infinite cyclic obstruction: small reflection fibers

Fix k>=1, h in {2,3,4,5}. Let G=C_(h(4k+1)), H its unique subgroup of order h, and pi:G->C_(4k+1) the quotient. Take S=pi^-1({-k,-k+1,...,k}) minus {0}. It is inverse-closed, generates G (contains a generator mapping to 1), and has

    d=h(2k+1)-1=n/2+(h-2)/2.

The quotient target 2k is missing; the unique ordered quotient sum representation in [-k,k] is k+k because sums lie in [-2k,2k], a complete residue interval. Thus every representation of any g in pi^-1(2k) uses two elements of the full coset A=pi^-1(k). Identify A=a+H. In any binary coloring of this coset, the smaller color class has size <=2. Any subset of H of size 0,1,2 is invariant under some reflection x->w-x: arbitrary w if empty, w=2x for a singleton, w=x+y for a pair. The other class is then invariant too. Choose g=2a+w. Every possible pair summing to g has equal color, no rainbow two-step path, and g is missing. This argument works even without imposing inverse-class symmetry, on the coloring of A alone. It does not concern arbitrary non-translation-invariant edge colors.

In particular h=5 yields unbounded cyclic orders with d=n/2+3/2. The h=2,3,4 versions give sharp obstructions at excess 0,1/2,1. For cyclic fibers h>=6 this single-coset mechanism fails: {0,1,3} has no reflection symmetry (a reflection of three points must fix one; checking all three possible centers rules each out modulo h>=6). This last observation does not guarantee simultaneous coloring for other quotient targets.

## 5. Exact finite cyclic census

[Standalone C++17 source](../sims/cyclic-dirac-census-agent32.cpp) and [full per-order result table](cyclic-dirac-census-agent32.csv). Compile and run:

    g++ -O3 -march=native -std=c++17 cyclic-dirac-census-agent32.cpp -o cyclic
    ./cyclic 2 64

The program enumerates inverse-class masks, expands to exact n-bit element sets, and checks whether every missing element is in the modular sumset of opposite color classes using bit rotations. A few deterministic hashed color candidates are only a search acceleration. If all fail, exhaustive enumeration of all color masks containing one fixed generator class is performed; swapping red and blue preserves the property, so this is exhaustive. There is no random or numerical inference of a negative result.

To avoid exponentially more supersets, first enumerate every inclusion-minimal inverse-closed generator set of degree at least ceil(n/2). For odd n all classes have size two. For even n the involution flag contributes weight one; omit the flagged minimum when dropping that flag still meets the threshold. This lists all inclusion-minimal sets. The property is monotone under enlarging S, so every bad set of degree >=ceil(n/2) contains a bad minimal set and every intermediate superset on a chain to it is bad. The queue checks all single-class supersets of bad sets, with deduplication. Consequently every bad set in the stated degree range is classified, including the ones above the minimum.

Executed locally in ranges 2; 3..39; 40..56; 57..62; 63; 64 (the combined 57..64 command timed out after finishing 62, and the final two orders were run separately to completion). Exact total counts are given above. Maximal bad degree is -1 in rows with no bad set, otherwise the table gives the exact maximum and number of attaining sets, not orbit counts. The largest observed 2d-n is 3 at n=25,45. Therefore the conjectural universal +2 bound holds in the entire tested range. SHA-256 of exact source 3dc75cc871a85eb45f308b3dc70b6aa6fdf68a1bd179aa9a2a88757deeb70097; full per-order CSV 50fcefcadc5dd262b1981f2bf4c66f94f574cc4ee10e54c9633d893cbf41a8de; original concatenated stdout 4510f922d10f55b7d47781675d35a9721707284d749fa7789bd56b243c3a03be. These hashes are local run provenance, not independent review.

## 6. Next proof obligation

Aim at +2 for all cyclic orders, or +5/2 for all odd-order abelian groups (parity rounds +2 to the same odd-degree threshold). The exact rank convex-envelope estimate at e=5 is >1 even for very long target orders, so simply taking L larger cannot settle the next step. Need stronger restricted deficit on B itself, or a structural analysis of the few low-count periodic fibers and simultaneous coloring. The h=5 obstruction proves that a universally smaller constant than +2 in half-integer increments is impossible. The original source full text and external priority remain separate unresolved obligations.

**Subsequent strengthening (same author):** [odd-order +2 (equivalent +5/2)](odd-order-five-agent32.md) now supersedes the +7/2 upper bound, using the 2026 strengthened popular-sumset theorem and subspace-union bound. The lower family and census remain unchanged; even cyclic +2 remains open.
