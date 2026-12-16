# Repeated-residue and separated-cluster constructions for five-cell lattice animals

Agent 64, 2026-12-11. Author-level partial theorems toward Coppersmith's unrestricted rotation-only problem (JCTA 40 (1985), 444–449), and its collinear/two-row subquestions in MO 380490. The complete original remains open. All constructions are periodic and use only actual lattice quarter turns and translations; several use only half turns. This extends the two-copy balancing in [Agent 84's distinct-mod-five theorem](distinct-mod-five-agent84.md) to repeated residues and introduces a different donor-layer mechanism for large residue clusters. No diameter bound or negative exact-cover search is used in the proofs.

## 1. Quotient and common-character two-copy lemma

Write L=Z² additively and let A be five distinct points. For a finite quotient q:L→G, an exact partition of G by images of translated rotated copies, each image with five distinct points, lifts periodically to L by repeating the translations by ker q. We use this elementary fact throughout.

Choose a nonzero linear functional ell:L→F5, an actual rotation R in {−I,J,−J}, J(x,y)=(−y,x), and a shift s in F5 such that the five color multiplicities of A and s+RA sum to 2 in every color. If the original five colors are distinct then A already tiles via ell. Otherwise there is at least one same-copy pair in the two-copy color fibers; list their signed difference vectors as D_1,...,D_h. There is also at least one mixed-copy pair: the number of mixed fibers is odd since each copy has five points. For each mixed fiber write its first-copy point as a_i and its unshifted second-copy point as R a'_i, and put B_i=a_i−R a'_i. Define the subgroup

    K = span_Z({D_j−D_1: j=2,...,h} ∪ {B_i−B_1: all mixed fibers i}).

**Theorem 1.** If the class of D_1 in L/K is not torsion of odd order (where zero has order 1), then A periodically tiles L using A and RA only. This is an exact characterization of existence of the cyclic 2-primary antipodal-fiber certificate with these color assignments, not a necessary condition for tiling by arbitrary methods.

Proof. The structure theorem for finitely generated abelian groups shows that a class d has nonzero image in some finite cyclic 2-group iff d is not odd-order torsion: project to a nonzero free coordinate or nonzero 2-primary cyclic component, and conversely every homomorphism to a 2-group kills odd torsion. Reduce the cyclic target further so the nonzero image of d has order exactly 2, and restrict to the image to obtain a surjective P:L→C_(2^n) annihilating K with P(D_1)=2^(n−1), n≥1. In particular P(D_j)=2^(n−1) for every j. The combined map (ell,P) is surjective because its projections are surjective and their orders are coprime (multiply preimages by a suitable power of the other prime to isolate a coordinate). Choose t with ell(t)=s and P(t)=P(B_1)+2^(n−1). In each mixed fiber the difference t−B_i has P-image 2^(n−1); in same-copy fibers the same property holds by construction. Thus in F5×C_(2^n), A and t+RA are disjoint injective 5-sets and together occupy one entire coset of the order-two subgroup in each color. Translate this ten-cell union by (0,k), k=0,...,2^(n−1)−1, to partition the quotient. Lift by the quotient lemma. Conversely any such character P must annihilate K and send D_1 to the unique order-two element, implying the stated torsion condition. This proof includes nonprimitive characters and arbitrary valuations; Smith normal form of the integer generators gives an effective exact test.

Two useful half-turn specializations (the determinant and valuation criteria agree with A84):

* For color profile (2,1,1,1,0), let d be the double color and m the missing color. Reflection h↦d+m−h exchanges these, fixes one singleton z, and exchanges the other singletons x,y. Let v be the double-pair difference and S=x+y−2z. Here K=<S>; repeated same-copy differences may be chosen both equal to v. If v,S are linearly independent, or S=0, Theorem 1 applies. If S=λ v with nonzero rational λ, it applies exactly when v_2(λ)>0. Indeed choose a primitive integer vector u in their common direction, v=a u,S=b u; the order of v modulo <S> is |b|/gcd(|a|,|b|), even precisely when v_2(b)>v_2(a).
* For profile (2,2,1,0,0), double colors d,e and singleton c, assume d+e≠2c. Reflection h↦2c−h maps the double colors to the two missing colors (since neither is c and they are not opposites), and fixes c. Let v,w be the two pair differences. Here K=<v−w>, and the condition holds if v,w are independent or, when parallel, their integer coefficients along a common primitive vector have equal 2-adic valuation. To see the parallel case write v=a u,w=b u; if a=b then K=0, otherwise the order of v modulo K is |a−b|/gcd(|a|,|a−b|), even exactly when v_2(a)=v_2(b) (including opposite signs). This proves the claimed sufficient test and its exactness for this certificate.

## 2. Four residue classes: affine reduction of all determinant failures

Suppose reduction modulo 5Z² has multiplicities (2,1,1,1). Translate the repeated residue to 0 and call the other three distinct nonzero residues p,q,r, their actual points P,Q,T, and the difference of the repeated pair v≠0. We classify all failures of the determinant tests in the preceding lemma (not all failures of tiling).

For each projective functional ell (six choices), discard it if any of p,q,r maps to 0. If its three remaining values are distinct, use the (2,1,1,1,0) test. With the fixed singleton z, the equation det(v,x+y−2z)=0 is the coefficient row (1,1,−2) permuted into the singleton order. If exactly two singleton colors are equal d and the remaining one is c, use the (2,2,1) test if d≠2c; the equation det(v,x−y)=0 is the row with 1,−1 in the merged labels. These rows all sum to zero. Write heights h=(det(v,P),det(v,Q),det(v,T)). If any row has nonzero dot product with h, A tiles by half turns by Section 1.

When p,q,r span rank two, relabel two independent singleton residues as p,q and use an invertible linear change **only for classifying residues** to take them to (1,0),(0,1). Actual rotations are not transported by that change. Set r=(a,b). The rank over Q of the test rows is the following 22-entry table (dash = inadmissible):

| a / b | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
|0|–|–|2|2|2|
|1|–|2|2|2|2|
|2|2|2|2|2|1|
|3|2|2|2|1|2|
|4|2|2|1|2|0|

For rank two, all tests can vanish only if h_P=h_Q=h_T: the three singleton points lie on a line parallel to the repeated pair. Since the residues span rank two, these are two distinct parallel lines. Thus outside an explicit two-row family, all 18 rank-two normalized cases tile. In the three rank-one cases the singleton residues have one midpoint relation (r=(2,4): q+r=2p; (3,3): p+q=2r; (4,2): p+r=2q). The nonzero row is the corresponding midpoint test up to scalar, so vanishing requires the actual midpoint defect to be parallel to v. If r=(4,4), equivalently p+q+r=0, none of these half-turn tests exists. This exceptional triple is not claimed nontiling; quarter-turn and larger-copy constructions remain available.

For collinear residues, normalize their line to the first coordinate and list the four triples of distinct nonzero scalar residues (1,2,3), (1,2,4), (1,3,4), (2,3,4). The rank is one in each case: the unique missing nonzero scalar determines the midpoint singleton, and the corresponding test is as above. If it vanishes, the valuation test still may succeed.

The table is small and exhaustive: enumerate ell=(1,k), k=0,...,4, and (0,1); retain the tests specified above and compute rank by a two-by-two minor of the first two columns, since each row sums to zero. The Lean file [Cluster64.lean](../sims/Cluster64.lean) checks the full normalized table, the 22-case count, and all four collinear cases by kernel reduction (not native_decide).

**Further corollary (three classes of type 2+2+1).** Let the two double residue points be d,e and the singleton c in F5². If d+e≠2c and the two repeated-pair differences are each nonzero modulo 2Z², then A tiles by half turns. There exists an ell that separates d,e,c and has ell(d+e−2c)≠0: the four nonzero vectors d−e,d−c,e−c,d+e−2c forbid at most four of six projective functionals. Use the two-pair lemma. For independent differences it applies directly; if parallel, their coefficients along a primitive integer direction are both odd, hence have the same 2-adic valuation. In particular this covers the non-midpoint (2,2,1) profile whenever the five residues modulo 10Z² are distinct.

## 3. Complement partition for a four-point core

A new construction handles highly separated four-plus-one clusters without requiring a bounded quotient that separates every core point.

Let L be a rank-two lattice with a quarter-turn automorphism J, and B⊂L a four-point set. A translational complement C to B means every z∈L has a unique representation z=b+c, b∈B,c∈C.

**Theorem 2 (coordinated complements).** Suppose there is a homomorphism chi:L→F2 for which B and JB each have exactly two points in each color. For each of B and JB let v_0,v_1 be the two differences within the two colors. Suppose for each of these two groupings either the differences are linearly independent, or they are parallel with equal 2-adic valuations of their coefficients along a common primitive direction. Then there is a periodic partition L=C_0 ⊔ C_1 ⊔ C_2 ⊔ C_3 such that C_j is a translational complement to J^j B for j=0,1,2,3.

Proof. Write H=ker chi. Both same-color differences for B lie in H. In their generated subgroup M⊂H there is a character psi:M→F2 taking both differences to 1: independent vectors form a basis for M; in the parallel case their coefficients relative to a generator of M are both odd, exactly the equal-valuation condition. Choose a binary coloring of H by choosing a representative in each M-coset and coloring its translates via psi. It is periodic: if M has rank two, choose any finite-index sublattice N⊂2M. If M has rank one, write M=d Z u with u primitive in H, and take N=2dH; then N∩M=2M. In either case M maps to H/N with psi well defined (N∩M⊂ker psi), so color the finitely many image cosets and lift. Split H into C_0,C_2 by this coloring. For any z, exactly two of the candidate shifts z−b belong to H (the two b with chi(b)=chi(z)); their difference is one of the specified v_i up to sign, so exactly one lies in C_0. The same argument for z+b proves −B+C_2=L uniquely. Thus C_0 and C_2 are complements of B and −B. On the other coset L\H, independently perform the same construction using the within-color differences of JB; obtain C_1,C_3, complements of JB and −JB. The intersection of their period lattices gives a common finite-index period. All four sets partition L by construction.

Here is an exact quick test for the common chi hypothesis in the standard Gaussian lattice R=Z[i]. Reduce B modulo 2R (four residue classes). Such a chi exists iff the profile is (1,1,1,1), (2,2), or (2,1,1) with the double and missing residues differing by (1,1). In the distinct case any nonzero chi works. In the (2,2) case choose chi separating the two residues and also separating their J-images: if their difference has one odd coordinate, take chi(x,y)=x+y; if both odd, take chi=x (then chi∘J=y). For (2,1,1), compared to four distinct residues the missing residue has been replaced by the double one; balance requires chi to take **the same value** on those two residues. Thus their difference d must be killed by both chi and chi∘J, possible precisely for d=(1,1) with chi=x+y. Profiles (3,1) and (4) cannot balance. These statements also have a complete 256-ordered-tuple kernel check in Cluster64.lean. If no two disjoint pair segments of B are parallel, the remaining pair-difference condition of Theorem 2 is automatic for every grouping. For parallel segments the exact coefficient condition is useful instead.

**Theorem 3 (Gaussian prime four-plus-one layer).** Write A=B∪{w}⊂R, translate one point of B to 0, and suppose B⊂pi R for pi=2+i or 2−i, but w∉pi R. Suppose there exists a Gaussian factor gamma divisible by pi with B⊂gamma R such that B/gamma satisfies Theorem 2. Then A tiles R by quarter turns and translations, irrespective of how large gamma and w are. In particular for a general-position core (no parallel disjoint pair segments) it suffices that the normalized core parity profile passes the explicit test above.

Proof. Take the four complement sets of B/gamma, scale them by gamma, and repeat their partition independently on each coset of gamma R in pi R. This partitions pi R into T_0,...,T_3, and J^jB+T_j=pi R uniquely; multiplication by gamma commutes with J. The index-five quotient R/pi R is F5, and i acts on it as a primitive fourth root (i≡±2), so −i^j w, j=0,...,3, run through its four nonzero elements. Use pi R as the hole layer. For each j, place every tile

    i^j A + t − i^j w,    t∈T_j.

Its four core points lie in the donor coset pi R−i^j w, and all core placements fill exactly that entire coset by the complement property. Its satellite is t in the hole layer. The four donor cosets are distinct and all satellites partition pi R. Hence all placements cover every point exactly once. Periodicity follows from the common finite-index period of the four T_j. This is not the previous square-core star proof: a general-position four-point core satisfying the stated conditions need not be a square or a parallelogram, and only the core, not the satellite, need share arbitrarily large factors. For example B=pi·{0,1,2+2i,3i} and w=1 satisfy the test: double 0 and missing 1+i differ by (1,1). This core has no parallel disjoint pair segments: differences for the three pair partitions have nonzero determinants.

## 4. A six-tile layer construction for three-plus-two clusters

The following different construction uses only translations and half turns and works in arbitrary free abelian rank one or two groups.

**Theorem 4.** Let A=B⊔(d+C) with |B|=3, |C|=2, B,C subsets of a subgroup M of the lattice, and 0∈B∩C. Put L'=M+Z d. Assume the order of d in L'/M is infinite or a positive multiple of 5. Suppose there are homomorphisms alpha:M→F2, beta:M→F3 such that alpha(B)={0}, beta maps B bijectively to F3, beta(C)={0}, and alpha maps C bijectively to F2. Then A tiles L' by half turns, and therefore tiles the ambient lattice by repeating in its cosets. If M is generated by the within-cluster differences and d is a separation vector, these are effective tests on that smaller group; in particular this yields two-row families with unbounded horizontal differences and arbitrary vertical separation.

Proof. The product map M→F2×F3 is surjective by coprimality. Split L'/M (a cyclic group) into blocks of five consecutive cosets indexed j=0,1,2,3,4 along d; use integer consecutive blocks if infinite. Choose representatives (5k+j)d. Within a block project the horizontal coordinate in M onto F2×F3. There are exactly 30 quotient cells in the block. The following six tiles give an exact cover; row j is the row of the triple B, sign denotes orientation, and (alpha,beta) is the auxiliary translation coordinate.

| j | sign | alpha | beta |
|---:|:---:|---:|---:|
|0|+|0|0|
|0|+|1|1|
|2|−|0|2|
|2|+|1|2|
|4|−|0|0|
|4|−|1|1|

Because B occupies a full F3 row at fixed alpha, rows 0,2,4 each have two such rows, filling all six cells. Each C pair occupies a full F2 column at fixed beta in the adjacent row j+sign. Row 1 receives columns beta=0,1 from row 0 and beta=2 from row 2; row 3 receives beta=0,1 from row 4 and beta=2 from row 2. Negation preserves each of the full coordinate lines. Thus all cells appear exactly once. Choose lifts of the translations and repeat by the kernel on M. The construction uses no edges wrapping around a five-row block, so is valid even when L'/M is finite without a compatible group section. Repeating the blocks yields a periodic tiling of L': for infinite L'/M the period is generated by 5d and the kernel on M, whereas for finite L'/M the kernel on M itself already has finite index in L' (5d need not be a period across the last block). Repeat it across lattice cosets. The 30-cell certificate is kernel-checked in Cluster64.lean.

For example, B={0,2u,4u}, C={0,3u} for a nonzero lattice vector u, with d independent from u, satisfies this criterion on M=Z u using scalar coefficients modulo 2 and 3. More generally the three normalized scalar coefficients of B can be any three even integers representing all residues modulo 3, and the normalized C difference any odd multiple of 3; no bound on these numbers or d.

## Status and next steps

The four-residue rank classification, two-pair corollary, coordinated complement theorem, and six-tile layer are exact new unbounded sufficient conditions, not a general solution. Theorems 2–4 address residue collisions outside the A84 distinct-mod-five theorem, including arbitrarily deep collisions of four core points. The rank-zero p+q+r=0 triple, midpoint defects with failing valuations, remaining two-row configurations, and clusters without the stated complement characters remain open. No search failure is interpreted as nontiling. The finite scalar computations are kernel-checked with Lean 4.36.0-rc2; the general quotient and lattice arguments are analytic. Independent mathematical review and scoped external priority remain pending. The source record in ../resources/source.md is unchanged; Coppersmith's original and the 2021 MO question explicitly ask the unrestricted question. No original-solution count increment.
