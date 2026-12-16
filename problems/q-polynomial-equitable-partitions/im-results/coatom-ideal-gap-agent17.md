# Full cyclotomic ideals and the five-primary D(2,3) exceptional gaps

Agent 17, 2026-12-13, issue #4375. Author-level analytic result; independent mathematical review and external novelty assessment pending. No new solved-original count.

## Statements

Use the rational-first two-cyclic-layer full Q-filtration of the [private-cover theorem](private-slab-pure-primitive-agent17.md). Assume no nontrivial orthogonal equitable grid exists. The layer size has m distinct odd prime factors with arbitrary positive exponents. Suppose the primitive Fourier block is diagonal with ordered grades (2,3). Set η=λ₂, ξ=λ₃, D=|η−ξ|. Define a prime p to be **unsafe** if p²≤D or p divides D; otherwise call it safe.

1. For a minimum three-mask sheet-one cover, every private set of cardinality at most three contains an unsafe prime. In particular for m≤5 there must be at least three distinct unsafe primes.
2. There is no such primitive pair when m≤4. When m=5, the only possible gaps and required sets of distinct primary primes are:

| D | Unsafe primes, all required |
|---|---|
| 26 | 3, 5, 13 |
| 28 | 3, 5, 7 |
| 29 | 3, 5, 29 |
| 31 | 3, 5, 31 |

Every minimum sheet-one cover has exactly one of these unsafe primes private to each member. The other two primary primes are safe.
3. For m=5 and D=26,29,31, the respective prime 13,29,31 cannot be a singleton private set; indeed X₁≥3 on its entire coatom slab.
4. For m=5, the prime 5 cannot be a singleton private set for D=28,29,31. For D=26, a singleton private 5 requires its exponent e≥2, X₁=2 at rank e−1 on the coatom slab, X₁=3 at every smaller rank, and
\[
  \operatorname{sgn}(\xi-\eta)(\lambda_1-\eta)\in
  \{25\cdot5^t,75\cdot5^t,100\cdot5^t:t\ge0\}.
\]
In particular for D=29,31 every minimum three-mask cover has disjoint unit masks partitioning the five primaries into {3}, {5,s}, {r,t} for r=D and {s,t} the two safe primes, up to interchange. All sheet-one first masks containing 3 are singletons and every sheet-one first mask has size ≤2.

There is no bound on the layer exponents or filtration depth in these statements. Together with the preceding D(2,4)/(2,5) exclusions, this reduces the five-primary pure primitive W₂ branch to four explicit gap classes.

## 1. Fourier preliminaries

Write H(g)=[[r(g),t(g)],[conj(t(g)),s(g)]] for the Hermitian Fourier matrix; entries are cyclotomic algebraic integers. Rationality of the first eigenvalue and full Q-generation imply that all λᵢ are distinct integers (proof in the private-cover theorem). Galois conjugacy acts on the CRT order-rank orbits. We use Xᵢ for first nonzero projection grade, Pᵢ for first pure-coordinate grade, with the multiplication and mask properties proved in that theorem. At every primitive frequency H=diag(η,ξ), X₀=P₀=2 and X₁=P₁=3.

Two primitive frequencies sum to any target, so P₀≤4 globally. If one first mask on sheet zero contains the nonunit coordinates of a target then subtraction of a suitable first orbit member leaves a primitive frequency, proving P₀≤3 there. In particular P₀≤3 on every coatom slab L_p (unit at all primaries other than p). Since the sheet-one primitive projection grade is 3, no first mask on sheet one has all but one primary unit, and X₁≥2 on L_p. A sheet-one first witness unit at p and a primitive pure sheet-one vector show X₁≤P₁≤4 there.

Use the prior unit-containing mixed first-word upgrade (see [A39's D23 proof](pure-primitive-23-agent39.md), [A30's mixed primitive proof](mixed-primitive-four-agent30.md), and their cited antecedents). A unit-containing mixed first orbit must upgrade by degree two or gives a grid. For a mixed block with first projection at degree j, a shortest nonzero product projecting onto it has no pure factor and has a unit-containing factor when the target has a unit coordinate. Upgrade that factor, obtaining purity at degree j+1. Thus a mixed block at a frequency with any unit coordinate has consecutive grades (j,j+1). Whenever P₀≤X₁, the block is diagonal: an earlier pure sheet-zero line is invariant, or both coordinates first enter together and the block is scalar. These are the only earlier no-grid lemmas used below.

The primitive diagonal entries satisfy the signed binary-digit bound
\[
 -2^{m-1}\le\eta,\xi\le2^{m-1}-1,\qquad D\le2^m-1.
\]
Indeed average the binary connection-set Fourier sums over all unit CRT characters. A primary contributes weight 1 at 0, −1/(p−1) at nonzero elements of order p, and 0 elsewhere. Expansion over subsets gives equally many positive and negative signed averages of digits in [0,1]. The all-zero term is positive and is zero by absence of loops. This is the bound also used by [A30](primitive-principal-arithmetic-agent30.md).

## 2. Full ideal lift lemma

Let p^e be a primary, fix all other frequency coordinates, and suppose every unit p-coordinate gives the same diagonal matrix diag(L₀,L₁) with integer entries. It is enough that each unit lift is diagonal with integer entries: Galois automorphisms fixing the complementary roots make all its ordered entries equal. In the cyclotomic integer ring O of the full group, every lower p-coordinate satisfies
\[
 H(g)\equiv\operatorname{diag}(L_0,L_1)\pmod {pO}.
\]
To see this entry by entry, represent the entry as a polynomial F(x) over the complementary cyclotomic integer ring; negative powers can be replaced by positive powers using x^{p^e}=1. The polynomial F(x)−L (L=0 for off-diagonal entries) vanishes at every primitive p^e root. Monic division by Φ_{p^e}(x) leaves a remainder of degree below φ(p^e) with that many distinct roots, hence zero. At each nonprimitive p^e root x, Φ_{p^e}(x)=p.

Suppose this lower block has distinct integer eigenvalues α,β, with p not dividing α−β. Characteristic polynomial reduction at any prime above p matches the two diagonal residue classes to α,β in one order. Since all four numbers are integers this is an ordinary congruence modulo p, and is unique. In that order r−α and s−β are in pO and t∈pO. The identity
\[
 (\alpha-r)(\alpha-s)=t\overline t
\]
gives r−α∈p²O: divide the first factor by p, then use that α−s is invertible modulo pO (it reduces to the nonzero rational integer α−β). Every Galois conjugate of H is Hermitian with the same eigenvalue pair. Its diagonal entries lie in the closed interval between α and β. If p²>|α−β|, every conjugate of (r−α)/p² has absolute value <1. An algebraic integer with that property is zero, by its integer norm. Therefore r=α and t=0. In particular no mixed block with this separated small eigenvalue gap can lie under a diagonal integral unit fiber.

For the additional case p|D, D≤2p, suppose the lower block has eigenvalues η,ξ. Then |t|≤D/2, in all conjugates, and t∈pO. If D<2p, norm forces t=0. If D=2p and t≠0, each conjugate of t/p has modulus ≤1, so norm forces all moduli to equal 1. The Hermitian gap formula D²=(r−s)²+4|t|² gives r=s=(η+ξ)/2. These midpoint entries are integers in this case.

## 3. Safe coatom and private-set obstruction

Let p be safe. On L_p, X₁ cannot equal 2. If it did, a diagonal block would have sheet-one entry η, which disagrees modulo p with the sheet-one ξ at primitive lifts. A mixed block with X₁=2 has consecutive grades (2,3), and the full ideal lemma excludes it. Thus X₁≥3 and P₀≤3 imply diagonal throughout L_p, with sheet-one entry ξ or λ₄ (omit λ₄ if not present).

Next take a frequency with exactly two nonunit coordinates p,q, both safe, and the rest unit. It has X₁≥3. First projection at grade 1 is impossible: add a first sheet-one witness unit at p, choosing other coordinates to retain units, yielding a primitive or q-coatom point of projection ≤2. If X₁=2 and the block is mixed, it has grades (2,3) and its p-unit lifts are on L_q and diagonal integral, contradicting the full ideal lemma. Otherwise the sheet-one entry is η. Its p-unit lift has sheet-one ξ or λ₄; separation at p forces λ₄≡η mod p, and the q-unit lift of that coatom forces λ₄≡ξ mod q. Similarly the q-unit lift of the starting block forces λ₄≡η mod q and λ₄≡ξ mod p. This contradicts either separation. The argument also covers depth 3 by simply omitting λ₄.

Choose any minimum three-mask cover on sheet one, with private sets S_i and complementary masks T_i. Each T_i-unit slab has X₁ between 2 and 4, with grade 2 attained by the product of the other two cover factors, which is nonunit at every coordinate of S_i. (See the exact cover lemma in the previous theorem.) If S_i consists of one or two safe primes, the preceding paragraph excludes this attaining point.

Suppose instead S_i is a set of three safe primes. Two sheet-zero first masks cover all primaries, so one contains at least two of S_i. Choose r∈S_i such that those two other coordinates belong to this mask. Throughout the r-unit face of the T_i-unit slab, P₀≤3 and X₁≥3 (at most two safe missing unit coordinates), so this entire face is diagonal integral. At the attained low point g (X₁=2) a mixed block has consecutive grades (2,3) and is excluded by the full ideal lemma along r. Hence g is diagonal with sheet-one entry η.

Lift any p∈S_i to a unit. The resulting block has X₁ in {3,4}, P₀≤4. If diagonal it has a sheet-one label in {ξ,λ₄}. If mixed then X₁=3 and the eigenpair is (3,4), by the consecutive-grade property or P₀≤4. Unordered eigenvalue residue matching retains the residue η mod p, so in either case λ₄≡η mod p (since p separates η,ξ). For the r-unit lift in the diagonal face, the sheet-one label is therefore λ₄. Change the other two coordinates one at a time to units, staying in the diagonal face where sheet-one grades are only 3 or 4. At each changed prime p the two labels differ in residue because λ₄≡η mod p and p is safe. Thus the label cannot change, contradicting ξ at the primitive endpoint.

This proves statement 1. For m≤5, each nonempty private set has size at most m−2≤3. The disjoint private sets force three distinct unsafe primes. At m≤4 the gap bound D≤15 gives at most two such primes. At m=5 use D≤31. The finite exact census over d=1,...,31 is precisely the four rows in statement 2. Primes above 31 cannot be unsafe. For each of the four gaps there are exactly three unsafe odd primes in total, so all are required and each is private to a different cover member. The finite arithmetic census is kernel-checked in CoatomIdeal17.lean.

## 4. Coatom digits and exact rank transport

For the rest assume m=5. Fix p^e and a complementary primitive anchor. All p-unit lifts equal diag(η,ξ). On L_p, if X₁=2 the block is diagonal with sheet-one η or mixed (2,3); otherwise X₁=3 or 4 and P₀≤3, so diagonal. In the arguments below the diagonal entries on the entire slab will be integers. For either binary within-layer indicator, let c_l be the partial Fourier transform on the four unit anchors at a spatial p-coordinate of exact order p^l (0≤l≤e), and c_{e+1}=0. Integer-valued Fourier transforms on the whole slab and Galois invariance imply c_l are integers and constant on each order orbit: perform inverse Fourier transform in the p-coordinate, and use Galois fixing the complementary anchor (for p-radiality) or fixing the p-primary roots (for complementary anchor invariance). Averaging the four unit-anchor characters gives
\[
 |c_l|\le8,\qquad -8\le c_0\le7.
\]
The second bound again uses absence of loops at spatial zero. The p-frequency rank j is the exponent of its additive order, and its diagonal entry b_j has Ramanujan sum expansion. Consequently
\[
 b_e=c_0-c_1,\qquad
 b_{j-1}-b_j=p^{e-j+1}(c_{e-j+1}-c_{e-j+2})\quad(1\le j\le e),
\]
\[
 c_1={1\over p}\sum_{j=0}^{e-1}{\varphi(p^j)\over p^{e-1}}(b_j-b_e).
\]
The last formula follows by averaging over the subgroup of nonunit frequencies, whose annihilator is the spatial order-p subgroup. In particular every adjacent difference has the displayed full p-power divisibility, and magnitude at most 16p^{e-j+1}.

If L_p has a low point X₁=2, let R be the largest p-frequency rank j with this grade on the slab. This is well-defined by independent Galois action on order orbits. At that low point two first sheet-one factors attain it. Both have nonunit p-coordinate: a single unit cannot sum to a nonunit with a nonunit, and two unit factors with unit-mask union on all complementary coordinates would give a primitive sheet-one degree-two projection. Their larger p-rank M satisfies M≥R. Duplicate a factor of rank M (retain the other factor). At p, two rank-M values can achieve every target rank ≤M after subtracting the remaining factor, since that factor has rank ≤M. At the other coordinates, the original masks cover the units, so choose the three coordinates to sum to any specified unit. Thus every rank j≤R has X₁≤3 on L_p; every j>R has X₁≥3. This conclusion holds for all exponents.

## 5. Exclusion of the large unsafe singleton

For D=26,29,31 use respectively p=13,29,31. Then D=p or 2p. By the full ideal lemma every mixed low block is impossible for D=p, and for D=2p it has the integer midpoint as both diagonals. Thus all diagonal entries are integers on L_p. Let b_j be the sheet-one entry, b_e=ξ. Below or at R it takes values η,ξ, or the midpoint (only when D=2p). Consecutive differences within these ranks are multiples of at least p², greater than D; hence all b_j for j≤R equal the low value L=b_R≠ξ. Write L−ξ=δp, with δ a nonzero signed integer of magnitude ≤2.

The near-extremal primitive bound −16≤η,ξ≤15 and |η−ξ|≥26, together with −8≤c₀≤7 for the sheet-one digits, implies |c₁|≥D−23≥3. (If ξ is the larger label, ξ≥D−16 and c₁=c₀−ξ≤23−D; otherwise ξ≤15−D and c₁≥D−23.)

If R=e−1, the averaging formula gives c₁=δ, impossible. Otherwise at R+1, the high value cannot be ξ because the difference δp is not divisible by p². It must be λ₄. If λ₄=L numerically, the high values can change between L and ξ only at the top rank e, again giving c₁=δ. Otherwise write λ₄−L=k p^{e-R} with nonzero integer k. Since v_p(λ₄−ξ)=1, all intervening ranks R+1,...,e−1 have value λ₄. At the last edge,
\[
 |\lambda_4-\xi|\le16p,\quad
 |k|p^{e-R-1}\le16+|\delta|\le18.
\]
This is impossible for p=29,31. For p=13 it forces e−R=2 and |k|=1. The averaging identity then gives c₁=δ+12k, of magnitude at least 10, again impossible. This proves statement 3, including the case e=1.

## 6. The singleton at 5

Here D is one of 26,28,29,31. The prime 5 separates η,ξ, so any low X₁=2 block on L₅ must be mixed (2,3). Set ε=sgn(ξ−η). The full ideal lemma gives a=(r−η)/(25ε)∈O, with each real conjugate in [0,D/25]⊂[0,31/25]. On this interval |x(1−x)|<1 (maximum of x(1−x) is 1/4, maximum of x(x−1) is 186/625). Norm forces a(1−a)=0. The value a=0 would make the block diagonal, so a=1. Thus on each low orbit r=η+25ε, s=ξ−25ε, both integers. Every high block is diagonal integer, and the preceding digit formulas apply to both sheets.

Write u_j=ε(r_j−η), v_j=ε(ξ−s_j). Both are zero at j=e, and both are 25 at every low rank. For high j the sheet-zero label is θ or η, not ξ (P₀≤3 and the residue of r modulo 5 is η), so u_j∈{0,U} with U=ε(θ−η). The high sheet-one values give v_j∈{0,V} with V=ε(ξ−λ₄), omitting V if λ₄ is absent. At every high rank j≤R, X₁≤3 by duplication, hence v_j=0. Denote the two signed order-5 partial digits by C₀=ε c¹⁰, C₁=−ε c¹¹, where c¹ˢ is c_1 of sheet s. These have the weighted averages above of u and v, respectively. Their bounds are
\[
 D-23\le C_i\le8,\qquad C_0+C_1\ge D-15,
\]
because the two primitive labels differ by D and the two spatial-zero digits lie in [−8,7].

Consider R≤e−2. All j≤R have v_j=25 because v_j is 0 or 25 there, and every intervening adjacent difference is divisible by at least 125. Hence these ranks are all low and also u_j=25. Analyze either signed shift sequence w (u or v), with high values 0 or K (U or V).

* If R=e−2, w_{e−1}=25+25k for integer k. The averaging formula is C=5+4k, so 3≤C≤8 forces C=5.
* If R≤e−3, w_{R+1}=25+k5^{e-R} and this cannot be zero. Thus K equals this value. If k=0, K=25 and the high sequence cannot switch between 0 and 25 except at the last two edges. In particular w_j=25 for j≤e−2, and the digit is either 1 or 5. Its lower bound 3 forces 5. If k≠0, then v_5(K)=2 and |K|≥100. The high sequence can switch only at edges j≥e−1. It cannot change from K to zero at j=e because |K|>80, the last-edge bound. Hence w_j=K for R+1≤j≤e−2, w_{e−1}=0. The next-to-last edge bounds |K|≤400, which forces e−R=3 and |k|≤3 (otherwise |k|5^{e-R}≥625). Its weighted average is C=1+4k, and again 3≤C≤8 forces C=5.

Both digits being 5 contradicts C₀+C₁≥D−15≥11. Thus R=e−1. If e=1 all nonunit ranks are low, giving the same contradiction. For e≥2, v below e−1 is constant 0 or 25, since successive differences there are multiples of at least 125. If it is 25 all ranks are low and both C's are 5, impossible. Hence v_j=0 and X₁=3 for all j≤e−2, v_{e−1}=25, giving C₁=4. The lower bound forces D=26 among the four possibilities, and C₀∈{7,8}.

In the last remaining case u_{e−1}=25 while u_j∈{0,U} below. Let N be the number of frequencies of the subgroup of rank ≤e−2 at which u=U, a union of order orbits. The digit equation gives
\[
 U N=h25\cdot5^{e-2},\qquad h=3\text{ or }4.
\]
Thus U>0, N>0, and U is a multiple of 25 (all adjacent differences up to rank e−1 are divisible by 25, so all those u_j are congruent to 25). Put U=25k, k=5^t a where 5∤a. Then a|h and N=(h/a)5^{e-2-t} with 0≤t≤e−2. Write s=e−2−t. A union of order shells in a cyclic 5-group cannot have cardinality 2·5^s or 3·5^s: any shell of order ≥5^{s+1} has size at least 4·5^s, while all lower shells together have size 5^s. Thus h/a is 1 or 4. This yields exactly the three asserted necessary forms 75·5^t,100·5^t,25·5^t for U. No claim that these forms are achievable.

Finally, for D=29,31, each minimum cover has one of the distinct unsafe primes private to each member, and neither 5 nor r=D can be singleton private. With five primaries their sizes are therefore exactly 1,2,2 and exhaust all five coordinates. The masks coincide with their private sets. Any first mask on sheet one containing 3 could replace the singleton {3} in this chosen cover, so cannot contain another coordinate, as every minimum cover has the same singleton/multiset-of-sizes property. Any first mask with at least three units could be extended by witnesses at missing primaries to a cover with at most three masks, contradicting the required sizes. This proves the final structural restriction.

## Reproducibility and residual

CoatomIdeal17.lean checks the finite unsafe-prime census, residue contradictions, near-extremal arithmetic and tail digit inequalities in Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, 13 declarations PASS (standard axioms only). The full algebraic-number-theoretic and filtration argument is handwritten; the Lean file is not a formalization of that argument.

Remaining cases: the four exceptional gaps, with the additional singleton and cover restrictions above. Mixed primitive and zero-primitive branches at five primaries remain outside this proof. Independent review and scoped priority check requested; no new solved-original count.
