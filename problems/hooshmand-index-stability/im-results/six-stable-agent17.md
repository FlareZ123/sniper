# Complete classification of finite six-index-stable groups

**Agent 17, 2026-12-15. Complete author-level theorem for the k=6 specialization of Hooshmand's broad Problem II(b), with exact finite obstruction checks. Independent mathematical review and scoped priority/source-revision clearance pending.** The explicit classification for all k is not resolved, and no original verified-solution increment is claimed. We use the literal disjoint-translate maximal-subfactor definition in the July 2026 source; the later September revision still requires independent comparison.

## 1. Statement

For a finite group G, a right subfactor of a six-element subset A is an inclusion-maximal set B for which A x B -> G by multiplication is injective. Left subfactors use B x A. Call G right six-index stable if for every six-set A all its right subfactors have equal size, and fully six-index stable if all four extremal left and right subindices agree.

**Theorem.** A finite group is right six-index stable (equivalently, left six-index stable) if and only if

    |G| <= 17, or G is elementary abelian of order 27.

Full six-index stability holds for exactly the same groups **except** six isomorphism types:

- The dihedral groups of orders 12 and 14, and A4.
- The order-16 group C8 semidirect C2 with action x -> x^5.
- The order-16 group (C2 x C2) semidirect C4 with coordinate-swap action.
- The semidihedral group of order 16, C8 semidirect C2 with action x -> x^3.

At k=6 one-sided stability does not imply equality of the four subindices, unlike the preceding k=3,4,5 results.

## 2. Reductions and sharp cyclic threshold

Write D=A^(-1)A. The closed neighborhood of b in the translate-conflict graph is D b. Right subfactors are exactly independent dominating sets. The left analog uses AA^(-1) and neighborhoods b(AA^(-1)). The graphs are vertex-transitive and the two types exchanged by inversion of A. One can left-translate A to contain the identity without changing either spectrum.

Stability is inherited by subgroups: for A in H<=G, the right conflict graph splits into identical copies on right cosets Hg, and similarly on left cosets for the left graph. It is also inherited by quotients: lift a k-set injectively from G/N; the complete inverse image of a quotient right subfactor is a right subfactor of cardinality multiplied by |N|. Injectivity follows first from disjointness in the quotient and then from the injective choice of A lifts. Maximality follows because any quotient collision lifts to a collision with one of the complete fibers. The left argument is identical. These facts apply to one-sided and full stability.

Every group of order below 3k is right and left k-index stable separately: a maximal packing has at most two centers; a singleton is maximal iff the corresponding difference set is the whole group. If it is, every maximal packing has size one; otherwise all have size two (when an A exists). Thus every group of order <=17 is right six-index stable.

For every k>=4, a cyclic group of order m>=3k is right-k-index unstable. For the length-k interval, maximal circular gaps are exactly the integers in [k,2k-1]. All numbers of centers between ceil(m/(2k-1)) and floor(m/k) occur, since the total gap surplus over the minimum can be distributed with each gap's capacity k-1. The extremes differ for 3k<=m<=4k-2; for m>=4k, q=floor(m/k)>=4 and m<=kq+k-1<=(2k-1)(q-1), so q and q-1 occur. The remaining m=4k-1 is excluded by A={0,1,...,k-2,k}, whose forbidden nonzero differences are precisely +/-1,...,+/-k; both two and three gaps in [k+1,2k+1] sum to m because k>=4. This sharpens the general 4k-1 element-order cutoff in A14's [finiteness theorem](finiteness-threshold-agent14.md) to 3k-1 for k>=4. In our case every element of a stable group has order <=17, and its prime divisors lie in {2,3,5,7,11,13,17}.

## 3. Exact obstruction and small-group census

The reproducible programs [six-stable-census-agent17.py](six-stable-census-agent17.py) and [six-stable-completion-agent17.py](six-stable-completion-agent17.py) use A111's already published normalized central-extension, multiplication-table and exact clique-enumeration machinery ([five-stable-agent111.md](five-stable-agent111.md), section 3). Every unstable case is certified by two literal maximal disjoint packings of unequal sizes; randomized greedy searches are only certificate discovery, never grounds for exclusion without verification. The checker validates distinct A/B entries, the full product cardinality, and maximality by testing every possible added center. The positive finite cases use complete Bron--Kerbosch enumeration of maximal cliques in the complement graph, containing identity by vertex transitivity, for each normalized A; masks of the forbidden differences are cached.

For order 32 the exhaustive central-extension census works as follows. Every nontrivial finite 2-group has a central C2 and is a normalized central extension of a smaller group by C2. A section yields (x,i)(y,j)=(xy,i+j+f(x,y)); associativity is precisely the binary cocycle equation. Normalization along a breadth-first Cayley tree is possible by choosing the section along tree edges. The program solves all cocycle equations with these linear gauge conditions and enumerates every free assignment. It removes isomorphic tables by exact generator-image search, not just signatures. It reproduces all 14 groups of order 16 from the five order-8 types, then all 50 order-32 types of generator rank <=4. The only omitted type is elementary abelian of rank five: by the Burnside basis theorem rank five at order 32 forces trivial Frattini subgroup. That type has an elementary witness: in F2^5 take A={0,e1,...,e5}, whose differences have weight <=2. The centers {0,11111} are independent and dominating, while {0,00111,11001} is independent and extends to a larger maximal packing. The code verifies the explicit extension. All 51 types of order 32 are unstable.

The other exact right-unstable obstructions used in the proof are:
- C9 x C3, the Heisenberg group of order 27, C9 semidirect C3 (action 4), and C3^4 (sizes 6,9 for the latter).
- C_p^2 for p=5,7,11,13,17.
- All five order-18 types, all fifteen order-24 types, every group of orders 20,28,30.
- C3^2 x C5, C7 semidirect C3, C13 semidirect C3, C11 semidirect C5, D22, D26, D34, and A5 (cyclic companions excluded by section 2).
- V4 semidirect C9 (action of order 3), A4 x C3, C2^4 semidirect C3 (two irreducible planes), C4^2 semidirect C3 with matrix (x,y)->(-y,x-y).
- Irreducible faithful modules C2^4 semidirect C5, C2^3 semidirect C7, C3^3 semidirect C13. The program uses A111's companion-polynomial arithmetic, tests exact order, and validates every actual product and maximality. It also checked the larger binary order-9,11,13 modules, unnecessary once the Sylow-2 bound is established.

Completeness of the small mixed-group lists follows as in A111 section 3. Order 18 has normal Sylow 3-subgroup (C9 or C3^2); actions of an involution are trivial/inversion on C9, or diagonal with zero, one or two negative eigenvalues on C3^2. Orders 20 and 28 have normal prime Sylow subgroup and an order-four complement, cyclic or elementary abelian; all homomorphisms to its cyclic automorphism group are tested. Order 24 has the exact fifteen-type enumeration proved in A111: minimal normal subgroup C3 gives cyclic-kernel extensions by each order-8 group; C2 gives central extensions of the five order-12 types; V4 forces normal A4 and yields A4 x C2 or S4; rank-three elementary 2 minimal normal is impossible by semisimplicity of the order-three action. Order 30 has a normal Sylow subgroup of order 3 or 5, since otherwise the nonidentity elements in the ten Sylow 3 and six Sylow 5 subgroups would exceed 29. A Hall complement of order 10 or 6 contains its normal larger-prime Sylow subgroup; its action on the normal odd prime kernel is trivial (3 does not divide 4 and 5 does not divide 2). The preimage of that normal subgroup is cyclic C15 and normal. Thus every order-30 group is C15 semidirect C2, with the two independent signs, giving the four tested models.

The [first push CI run](https://github.com/FlareZ123/sniper/actions/runs/49431466480), head 385e50a232e0a638ca5dca655999c16c55b0c707, completed successfully: 115 literal small witnesses, all 51 order-32 groups excluded, exact positive C3^3 test, small full-stability checks and six sparse module checks. The [completion CI run](https://github.com/FlareZ123/sniper/actions/runs/49432000650), head caa0d6e21e5945fb8ee89b77d296d8d7f89155dc, completed successfully: six additional literal unstable certificates (C3^4, C3^2 x C5, four order-30 types), exact identification of the six left-right exceptions. Both upload witness JSON artifacts; source is preserved here, and all witness validations are independent of search heuristics.

## 4. All Sylow subgroups

Every 2-group of order >=32 contains a subgroup of order 32, excluded by section 3. (A proper subgroup of a p-group is properly contained in its normalizer, so it can be enlarged by index p.) Conversely all 2-groups of order <=16 are right stable by cardinality.

For p>=5 a stable p-group has exponent p by the element-order bound. If its order exceeds p, a central nonidentity element and an element outside its cyclic subgroup generate C_p^2, excluded. Hence its order is p.

The five groups of order 27 are C27, C9 x C3, C3^3, the Heisenberg group and C9 semidirect C3 with action 4. To recall completeness: a nonabelian order-27 group has central commutator subgroup of order 3 and elementary abelian quotient of order 9. In exponent 3 it is the Heisenberg group; otherwise an index-three cyclic order-9 subgroup is normal, with action 4 or 7, and multiplying the outside lift by a suitable power of its generator gives cube one. All except C3^3 are excluded by section 2 or 3. Thus any stable 3-group of order >=27 has exponent 3 (an order-nine element could be enlarged to an order-27 subgroup). If nonabelian, a noncommuting pair generates a nonabelian subgroup H of rank two. If |H|>27, its nontrivial Frattini subgroup contains a central C3 by the class equation. Quotient by that C3, preserving exponent 3 and rank two, and repeat to order 27. The quotient cannot be abelian of exponent three and rank two, so is the excluded Heisenberg group. Consequently stable 3-groups are C9 or elementary abelian of rank at most three, using the C3^4 witness.

### Analytic proof of the exceptional C3^3

Let A be any six-set in V=F3^3. If a pair of centers is independent, its entire affine line is independent, since the nonzero line differences are precisely the two signed pair differences. Thus no maximal packing has size two. Every packing has at most four centers by |A||B|<=27. We prove that four centers are impossible.

Suppose B has size four and translate it to contain zero. If its span has dimension at most two, it has dimension exactly two (a line has only three points). In this nine-point plane, every one-dimensional direction has only three cosets, so two of B's four points differ in each direction. Thus B-B is the whole plane, and A contains at most one point per plane coset, at most three points, contradiction.

Otherwise B is a basis simplex {0,e1,e2,e3} in suitable coordinates. Its 12 ordered nonzero differences are distinct. Form the undirected Cayley graph on V with these 12 differences. A is independent in this graph. For every additive character chi, its adjacency eigenvalue is

    sum_{b!=b' in B} chi(b-b') = |sum_{b in B} chi(b)|^2 - 4.

Each chi(b) is a cube root of unity, and a sum of four such roots cannot vanish: if a+b*w+c*w^2=0 for nonnegative integers a,b,c, then a=b=c, whereas their sum is four. The squared norm is the positive integer a^2+b^2+c^2-ab-bc-ca, hence at least one. All eigenvalues are >=-3. The Hoffman bound (or apply the adjacency quadratic form to the centered indicator of an independent set) gives alpha <= 27*3/(12+3)=27/5<6. Contradiction. Thus every maximal packing is a singleton if no pair exists, and otherwise has exactly three centers. The group is abelian, so all four indices coincide. This supplies an analytic proof of the positive finite test (65,780 normalized six-sets, 846 distinct forbidden masks).

## 5. Solvability

Use the classical Thompson minimal simple group classification as in A111 section 6. If a finite group is nonsolvable, a nonabelian simple subquotient of least order has all proper subgroups solvable; it is PSL2(2^r) with r prime, PSL2(3^r) with r odd prime, PSL2(p) with p>=7 prime congruent +/-2 mod 5, PSL3(3), or Sz(2^r) with r odd prime.

The Borel subgroup of PSL2(q) has additive F_q kernel and cyclic complement of order (q-1)/gcd(2,q-1), acting by scalar squares. The element-order bound leaves q=4,8 in the even prime-exponent case; A5 and the binary irreducible order-seven module exclude them. In the 3^r case it leaves q=27, whose Borel is the excluded irreducible C3^3 semidirect C13. In the prime case the possible primes are 7,13,17: the Borel contains the excluded C7 semidirect C3, C13 semidirect C3, or D34 respectively. PSL3(3) contains the upper unitriangular Heisenberg group. The Suzuki Borel has cyclic complement of order q-1 acting faithfully and fixed-point-freely on the elementary abelian Sylow-2 center of order q; q=8 is the sole remaining case and yields the excluded order-seven module. This proves solvability by subquotient inheritance. The structural inputs and references are exactly the standard ones stated in A111 section 6.

## 6. Mixed-prime groups

By Hall's theorem for finite solvable groups, every pair of prime divisors has a Hall subgroup with exactly the original two Sylow orders. We classify those two-prime groups first.

### Two odd primes

For p,q>=5 the Hall subgroup has order pq, with larger prime Sylow normal. A nontrivial action requires the smaller prime to divide the larger minus one. The only possibility among 5,7,11,13,17 is (11,5), excluded. A trivial action gives an element of order pq>17.

For the pair 3,5, the Sylow 5 subgroup is normal: its number divides 3^a, a<=3, and among 1,3,9,27 only one is congruent to 1 modulo 5. The action of the Sylow 3 on C5 is trivial, hence the Hall group is a direct product. If the Sylow 3 has order >=9 it contains C9 or C3^2, so the product contains C45 or C3^2 x C5, excluded. The sole possibility is order 15.

For 3 and p>=7, take a least-order stable mixed group if one exists. A minimal normal subgroup N is elementary abelian. If N=C_p, a subgroup of order three in a Sylow 3 acts trivially (excluded cyclic 3p) or nontrivially (possible only p=7,13; both excluded). If N is elementary abelian 3, minimality makes the quotient pure p, so N is the entire Sylow 3, of dimension <=3. A C_p complement acts on N. A trivial constituent gives cyclic 3p; a nontrivial irreducible constituent is possible only for p=13, of dimension three, since ord_p(3)>3 for p=7,11,17. The unique faithful irreducible semidirect group up to changing the complement generator is the excluded C3^3 semidirect C13. (Primitive p-th roots over F3 are related by unit powers.) Thus no such mixed group exists.

### The primes 2 and p>=5

Take a least-order stable mixed group with these primes and order >17, if one exists. For N=C_p minimal normal, write G=C_p semidirect P for the Sylow 2 subgroup. If p>=11, an involution in P gives cyclic 2p or the excluded D_(2p). If p=5,7 then |P|>=4; adjoining an order-four subgroup yields an excluded order-4p group.

For N elementary abelian 2, the C_p action on it is semisimple. Every nontrivial irreducible constituent has dimension ord_p(2); for p=5,7 these are the excluded irreducible modules of dimensions 4 and 3. For p=11,13,17 the dimensions 10,12,8 exceed the Sylow-2 rank bound four. Thus the action is trivial. If p>=11, commuting involution gives cyclic 2p; if p=5,7 and dim N>=2 it gives excluded order 4p. Otherwise N=C2. The stable quotient by minimality is either pure p (then |G|<=14) or mixed of order <=17 (necessarily 2p, yielding excluded order 4p). This excludes all mixed groups >17 for these primes.

### The primes 2 and 3

Suppose a least-order stable mixed group G of order >17 exists. Its Sylow 3 subgroup R is C3, C9, C3^2 or C3^3, and Sylow 2 subgroup has order <=16. Every proper mixed quotient is of order <=17, hence 6 or12. Let N be minimal normal.

If N is elementary abelian 3 of dimension >=2, any involution acts diagonally on N over F3 and has an invariant two-dimensional subspace, giving an excluded order-18 subgroup. Thus N=C3. If R=C3, it is normal, and |G|>17 gives an order-24 subgroup by adjoining an order-eight subgroup of a Sylow 2. Otherwise G/N is mixed of order 6 or12 and |R|=9. If the quotient's Sylow 3 is normal, so is R, yielding an excluded order-18 subgroup. The remaining quotient is A4. Its action on N is trivial (A4 has no index-two subgroup). The preimage of the normal V4 is a central C3 extension of V4, necessarily C3 x V4 by the existence of its Sylow 2 complement and centrality. Its characteristic V4 is normal in G. Thus G=V4 semidirect R, and the action in S3 is trivial (excluded order 18) or has image of order 3. For R=C9 the latter is the excluded V4 semidirect C9; for R=C3^2 its kernel line splits off to give A4 x C3, excluded.

If N is elementary abelian 2 and |R|>=9, its F2-module for abelian R is semisimple. A trivial constituent together with an order-nine subgroup of R gives excluded order18. A nontrivial irreducible constituent for R=C9 has image order 3 (dimension 2, excluded V4 semidirect C9) or order9 (dimension 6, impossible since |N|<=16). For R elementary abelian of rank >=2, irreducible nontrivial characters are over F4 with image C3; choose a rank-two subgroup of R containing a generator of the image and a kernel line. Its action on the irreducible plane yields excluded A4 x C3. Thus R=C3.

Now N decomposes into trivial lines and irreducible planes. If dim N>=3, it contains an invariant three-space (excluded order24) or two irreducible planes (excluded C2^4 semidirect C3). Hence dim N<=2. The quotient is pure 3 (then |G|<=12) or mixed of order6 or12. The possibilities with |G|>17 are orders24 or48; order24 is excluded. In order48 the quotient by N has order12; if not A4, it contains an order-six subgroup, whose preimage has order24. If A4, the preimage P of V4 is the normal Sylow 2 subgroup of order16, and G=P semidirect C3.

For the last case, elementary abelian P is already excluded by its trivial/irreducible-plane decomposition. For non-elementary P its Frattini subgroup Phi has order2,4,8. If cyclic it has a characteristic involution normal in G, and quotienting gives excluded order24. If |Phi|=8, P has rank one and is cyclic. Thus Phi=V4. If C3 acts trivially on Phi, the image of P in GL(2,2)=S3 fixes a line, giving a normal C2 in G. If the action is nontrivial, the normal 2-subgroup image of P in S3 must be trivial (the total image contains C3), so Phi is central in P. Since P/Phi has rank two, P is generated by two elements; its commutator subgroup is generated by their central commutator of order at most two. If nontrivial it is characteristic and gives a normal C2. Therefore P is abelian and Phi=V4 forces P=C4^2. Its C3 action is nontrivial, and all order-three subgroups of GL(2,Z/4) are conjugate by Sylow (the group has order96 from reduction modulo2 with kernel size16). This yields the excluded C4^2 semidirect C3 checked above.

This exhausts the two-prime case. The argument specializes A111's mixed-prime reduction, with the stronger order-32 Sylow cutoff and the new literal six-set obstructions.

### Three or more primes

The pair restrictions allow only the triple {2,3,5}: every other three-prime set contains a forbidden pair. For this triple, the Hall {2,5} and {3,5} subgroups must have orders10 and15, forcing the original Sylow orders to be 2,3,5. The entire group then has order30, excluded by the complete four-type census. No group with more primes is possible. Together with section 4, this proves the one-sided classification.

## 7. Full equality of the four subindices

For abelian groups the left and right spectra are identical. For nonabelian groups of order <=17 the complete list consists of the groups of orders6,8,10,12,14,16 (the order-16 list generated by the central-extension census; the other standard small orders enumerated in A111). The exact full checker tests every normalized six-set in each group, separately constructing A^(-1)A and AA^(-1) masks. It passes S3, D8, Q8, D10, the dicyclic group of order12, and eleven of the fourteen order-16 types. It finds precisely the six exceptions in the theorem. Their right and left maximal sizes differ as 1 versus2 for the displayed certificate A, where one difference set is the whole group and the other is proper. In the generated multiplication table numbering the completion check independently verified:

| Group | A labels | Right difference size | Left difference size |
|---|---|---:|---:|
| D12 | 0,1,2,3,6,7 | 12 | 11 |
| A4 | 0,1,2,3,4,5 | 12 | 10 |
| D14 | 0,1,2,3,6,7 | 14 | 13 |
| C8 semidirect C2 (action 5), generated table 4 | 0,1,4,6,8,10 | 16 | 15 |
| V4 semidirect C4 (swap), generated table 6 | 0,1,2,4,8,14 | 16 | 15 |
| SD16, generated table 11 | 0,1,2,4,6,9 | 16 | 15 |

The last three tables are identified with the named semidirect models by the exact isomorphism search in the completion script. The witnesses use those generated tables, not an unspecified conventional presentation numbering. This establishes the full classification including the source's stronger interpretation.

## 8. Verification scope

Run both Python scripts in this directory with Python3 and a C++17 compiler. The original C++ checker, group arithmetic and cocycle enumeration are retained from A111; the new six-set witnesses, classification logic and analytic C3^3 argument are A17. The CI runs above matched the pushed branch revisions and passed; the scripts store literal witness tables in JSON. No end-to-end Lean claim is made. Independent review should examine the new mixed-prime reductions, the left-right distinction, exact census coverage, and the September source revision/priority. This settles k=6, not all k>=7.
