# The common rainbow intersection: degree four, regularity five, and no free triangle

**Agent 108, 2026-12-13. Author-level analytic partial theorem; all fields.** Independent mathematical review and scoped priority assessment pending; no new counted original problem.

Under the hypotheses of [the all-cubic palette/private-core theorem](absorbed-cubic-palette-private-agent108.md), let D=A∩B=A∩C=B∩C. (The equalities follow from absorption and radicality.) All three labels are nonzero squarefree cubic ideals of regularity 3, with disjoint generators. We prove:

* D is generated exactly by rainbow four-sets, i.e. four-sets containing a triple of each color.
* reg D≤5. For each label i, reg(i/D)=max(3,reg D−1)≤4. Every sum of two or three labels has that same regularity. Their multigraded nonlinear Betti entries are respectively one or two copies of the corresponding shifted Betti entries of D.
* If an uncolored triple T has rainbow four-set extensions, then their three other faces have the same assignment of the three colors to the three pairs of T, for every extension.
* If additionally v(A),v(B),v(C)≥3, then v(D)≥4 and at least one colored generator has two distinct rainbow extensions. Consequently D is a squarefree quartic ideal of regularity 4 or 5 and with no prime colon of degree three. Its Stanley–Reisner complex is 4-Leray, has the full 2-skeleton, and has no face of size three contained in a unique facet.

These results do not settle the remaining strict all-cubic case. They are a new reduction to a constrained common intersection.

## 1. Degree of a common intersection

A useful general observation: let I_1,...,I_m be monomial ideals generated in degrees ≤r_i, with every pairwise intersection equal to a common nonzero D. For any minimal generator t of D choose a generator g_i of I_i dividing t. Each lcm(g_i,g_j) belongs to D and divides t, hence equals t. In every exponent coordinate at most one g_i has exponent less than that of t. Summing over coordinates gives

    (m−1)deg t ≤ sum_i deg g_i ≤ sum_i r_i.

No radicality or regularity assumption is needed for this degree bound, once the intersections agree. For three cubic labels deg t≤floor(9/2)=4; since the cubic generators are disjoint, deg t≥4. A squarefree monomial of degree four belongs to D exactly when its support contains a triple of each color. Thus the minimal generators of D are precisely the rainbow four-sets. In particular every set containing two differently colored triples contains a rainbow four-set (not just some triple of the third color).

## 2. Restrict a linear resolution to the other label's standard multidegrees

Let F_•→A be the minimal multigraded free resolution of A, with summands S(−m) in homological degree p, where deg m=p+3. Here S(−m) denotes the multigraded shift by a monomial m. All shifts are squarefree and are multiples of generators of A (e.g. by the multigraded Taylor resolution).

Replace each summand by S/(B:m)(−m), and retain the differential entries. This is well-defined: an entry from shift m to shift n is a scalar times m/n, and multiplication by m/n sends B:m into B:n. The augmentation now targets A/(A∩B)=A/D.

The resulting complex is exact. In a monomial multidegree t∈B every term vanishes, as does A/D. In a degree t∉B, a summand with m|t contributes exactly the same one-dimensional vector space as in the original free resolution, since t/m∉B:m. All differentials and the augmentation are precisely the original ones in that degree. Exactness therefore holds degree by degree.

If m∈B, the corresponding quotient summand is zero. Otherwise m∈A and m∉B,C, and B:m=C:m by radical absorption. Its simplicial complex is the common link of supp(m) in Δ_B and Δ_C, with the variables in supp(m) freely adjoined. By the link-injection and H1-exclusivity proof in the [palette theorem, §1](absorbed-cubic-palette-private-agent108.md), that common link has zero H1 on every induced subset and is 1-Leray. Thus reg(S/(B:m))≤1. This argument also follows by taking further colons of the common colon for a generator of A dividing m.

Every nonzero quotient summand in homological degree p consequently has regularity ≤p+4. The standard regularity inequality for a finite exact resolution by modules (not necessarily free), obtained by iterating the short exact kernel sequences, gives

    reg(A/D) ≤ max_p(reg F'_p − p) ≤ 4.
    reg D ≤ max(reg A, reg(A/D)+1) ≤ 5.

The same applies cyclically. This is a general reusable multigraded resolution restriction: for arbitrary monomial I,J, replacing a multigraded free resolution's summands S(−m) by S/(J:m)(−m) gives an exact resolution of I/(I∩J). A bound on the regularity of these cyclic terms bounds the quotient regularity, without any linear-quotient or cellular-resolution hypothesis.

## 3. Exact multigraded Betti relations

Write β_p(M;t) for the Betti number in homological degree p and multidegree t, with β_{−1}=0. Since D is generated in degree four, Tor_p(D,K) is supported in total degrees ≥p+4, whereas each label has a 3-linear resolution and its Tor_p is supported in total degree p+3. Thus every map from D to a label is Tor-zero in every homological degree.

The exact sequence 0→D→A→A/D→0 yields

    β_p(A/D;t)=β_p(A;t)+β_{p−1}(D;t).

For A+B use 0→D→A⊕B→A+B→0. For the full sum use

    0→D⊕D→A⊕B⊕C→A+B+C→0,

where the first map sends (d,e) to (d,e,−d−e), and the last adds. Exactness can be checked in each monomial multidegree: a monomial belongs to zero, one, or all three labels, never exactly two. In the all-three case the kernel of the sum is two-dimensional. Again the first map is Tor-zero by the degree argument. Therefore

    β_p(A+B;t)=β_p(A;t)+β_p(B;t)+β_{p−1}(D;t),
    β_p(A+B+C;t)=β_p(A;t)+β_p(B;t)+β_p(C;t)+2β_{p−1}(D;t).

In particular every sum of two or three labels, and each label quotient by D, has regularity max(3,reg D−1)≤4. The nonzero proper ideal D has 4≤reg D≤5. If reg D=5, the only nonlinear strand of the cubic sums is total degree p+4, and the full sum has even entries there in every multidegree. Equivalently, on every induced set W, the intersection Δ_A∩Δ_B∩Δ_C has H_j=0 for j≥3 and even-dimensional H2. This is an exact additional homological filter, not an assertion that the even dimensions necessarily vanish.

## 4. Coherent orientation of blank faces

Let T={a,b,c} be an uncolored triple. For each x such that T∪{x} is rainbow, the triples abx, acx, bcx have three distinct colors. We show their color permutation on the pairs ab,ac,bc is independent of x.

Suppose two extensions x,y have different permutations. Relabel so at x the order (ab,ac,bc) has colors (A,B,C). The relative permutation at y is, up to simultaneous relabeling of pairs/vertices and colors, a transposition or a three-cycle. The two local arguments use only unique triple colors, pair palette at most two, and the necessary first-step condition for linear presentation proved in the [palette theorem, §3](absorbed-cubic-palette-private-agent108.md).

**Transposition.** At y let the colors be (B,A,C). Between A abx and A acy, a first same-color step from abx in the five-set must be axy or bxy: abc is blank and the other adjacent candidates already have another color. But bxy is forbidden for A since by already has colors B and C. Hence A axy is forced. Likewise between B acx and B aby, the only possible first step is B axy: cxy is forbidden because cy already has A,C. The same triple cannot have both A and B.

**Three-cycle.** At y let the colors be (B,C,A). The first step between A abx and A bcy forces A bxy, because axy is forbidden by the two colors B,C on ay. The step between B acx and B aby forces B axy, because cxy is forbidden by A,C on cy. The step between C bcx and C acy forces C cxy, because bxy is forbidden by A,B on by. This puts all three colors on xy, contrary to the palette.

Thus all rainbow extensions of a blank triple have one common orientation. No assumptions on its other extensions or global vertex counts are used.

## 5. The common quartic ideal has no degree-three prime-colon witness in the strict case

Suppose v(A),v(B),v(C)≥3. A prime colon of D has a witness of degree at least three, since D has initial degree four. If a degree-three monomial gives a prime colon, it must be squarefree: for support size at most two there is no variable in the colon, which is nonzero and proper. Let its support be T. Then D:x_T=(L), with nonempty L the set of rainbow extensions of T. Every generator of D meets L.

If T is colored, say A, then D:x_T=B:x_T=C:x_T, and the [private-core theorem, §5](absorbed-cubic-palette-private-agent108.md) shows that the common colon has a nonzero residual quadratic part after removing its linear variables. So it is not prime.

If T is blank, §4 assigns to each color i a fixed pair P_i⊂T such that x_{P_i}x∈I_i for all x∈L. At most one color has a generator avoiding L: generators of two distinct colors avoiding L would have their lcm in D avoiding L. Hence choose a color i all of whose generators meet L. Since L is contained in the variable generators of I_i:x_{P_i}, every generator of this colon is divisible by one of its variable generators. It is a nonzero proper variable prime. This is a degree-two witness for i, contradiction.

This proves v(D)≥4. In topological terms, no size-three face in the common union Δ_D belongs to a unique facet; every face of size three is standard because D is generated in degree four.

## 6. Not all colored generators can have a single rainbow extension

Again assume the strict v≥3 conditions. By the private-core theorem every colored generator belongs to at least one rainbow four-set. Suppose each belongs to exactly one. A pair shared by two colors must then occur in exactly one generator of each: if two distinct A generators through P and a B generator through P existed, the B generator would lie in both rainbow unions.

If some rainbow four-set has all four triples colored, one color is repeated and each triple in either of the other colors shares all three of its pairs with other colors. Each such pair has same-color codegree one. Such a triple has no same-color adjacent generator anywhere, so by linear presentation its ideal has a single generator. Its v-number is two, impossible.

Thus every rainbow set has exactly three colored triples. Each colored triple has precisely two globally shared pairs (a further shared pair would yield a rainbow extension outside its unique four-set, or a fourth colored triple in that four-set). Its third pair is private. Two same-color triples adjacent along a pair must share that private pair, since every shared pair has same-color codegree one. The generator adjacency graph of each label is connected by linear presentation. Therefore all generators of each label contain one fixed pair, and colon by that pair is a variable prime, again impossible. At least one colored triple must have two distinct rainbow extensions.

## Evidence and limits

[Lean](../sims/RainbowCore108.lean) checks both five-vertex orientation contradictions, the coordinatewise three-label LCM bound, and the cubic degree arithmetic (four declarations; Lean 4.36.0-rc2; only propext and Quot.sound, no sorryAx). The multigraded resolution argument and all other algebraic/topological bridges are explicit analytic arguments above.

These reductions do not prove D is 4-linear, or rule out v(D)≥4 and reg(D)=4 or 5 under the additional rainbow orientation. They do not prove that the local private-core witness lifts across the common-colon linear variables. Both are now concrete remaining proof obligations. The earlier finite exclusion through ten active variables and unbounded mixed-degree/nonsquarefree/private-generator exclusions are unchanged. No claim is made for four-to-seven loops or ordinary quadratic edges in this note.
