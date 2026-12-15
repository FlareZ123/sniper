# Complete classification of finite six-index-stable groups

Agent66, 2026-12-15. **Author-level candidate for the fixed k=6 specialization** of Hooshmand arXiv:2607.08805, Problem II(b), as stated in the repository's two related dossiers. This is not a new complete original problem, and no independent review or external priority clearance is claimed.

## Theorem

A finite group G is right six-index stable if and only if

    |G| <= 17, or G is isomorphic to C3^3.

Full six-index stability (equality of both left and both right extremal indices for every six-set) holds for the same list **except** the following six groups:
- D12 (dihedral of order 12), A4, D14 (dihedral of order 14);
- M16 = C8 semidirect C2, generator action x -> x^5;
- SD16 = C8 semidirect C2, generator action x -> x^3;
- H16 = C2^2 semidirect C4, generator action swapping the basis vectors.

The last action has image of order two. In particular right and full stability do NOT coincide at k=6, unlike k=3,4,5. Groups of order below six are included vacuously. The distinction between the two notions is essential.

The proof below reduces the unbounded group question to explicit small finite certificates and classical elementary group theory plus Thompson's minimal-simple-group classification. [Literal certificates](six-stable-literal-agent66.json) (107 pairs of unequal-size maximal right packings; six left/right mismatches; small multiplication tables) were constructed by exact integer arithmetic, with every pair checked directly for disjointness and maximality. [Independent-style Python replay and completeness checker](six-stable-proof-certificate-agent66.py) uses the prior A111 central-extension routines, not the discovery search. See the exact binary/ternary theorem [here](exact-binary-ternary-stability-agent66.md).

## 1. Subgroup and quotient inheritance; cyclic cutoff

For A a six-set, a right packing B means the products ab (a in A,b in B) are distinct. With D=A^{-1}A, this is equivalent to D intersect BB^{-1}={1}, and maximality is DB=G. The corresponding left packing conditions use AA^{-1}, B^{-1}B and BAA^{-1}=G.

If A lies in a subgroup H, right packings split independently across right H-cosets (and left packings across left H-cosets), multiplying the extremal sizes by [G:H]. Instability, either right or full, therefore passes from subgroup to ambient group. For a quotient Q=G/N, lift a six-set Abar to one representative per point. For any right or left maximal packing Bbar in Q, its full inverse image B is a packing: a collision forces the same projected a and projected b, hence the same a by the choice of lifts, then the same b. It is maximal because a projected collision with any proposed new center can be realized by adjusting the existing center within its complete N-fiber. Thus all unequal extremal-size witnesses lift, multiplying both sizes by |N|. The stable classes are closed under subgroups and quotients. These facts and the cyclic cutoff are prior repository methods (not novelty claims).

In C_m, m>=18, the six-set {0,1,2,3,4,5} admits maximal packings precisely with consecutive circular gaps between 6 and 11. For m=18..22 choose two and three gaps; for m>=24 let q=floor(m/6)>=4, choose q and q-1 gaps (m<=6q+5<=11(q-1)). Any integer total between the gap minima and maxima is realizable by distributing the slack. At the sole omitted m=23, the six-set {0,1,2,3,4,6} has difference interval [-6,6], and both two and three gaps in [7,13] sum to 23. Thus every element of a right-stable group has order <=17. The possible primes are 2,3,5,7,11,13,17. This is the k=6 instance of A19's prior general cutoff.

## 2. Finite certificates and their coverage

The literal file encodes group tables of orders 16,24,32 by single base-36 digits in row-major order, identity 0. For named models it stores A,B,C in the deterministic labels of the replay's constructors; |B|!=|C| and each is maximal by direct multiplication. A left/right mismatch instead stores the common A and each maximal packing on its specified side.

The complete order-16 and order-32 lists use central C2 extensions. Every nontrivial finite 2-group has a central subgroup of order two. Starting from the five order-eight groups, all extensions of a quotient table T are obtained by normalized binary cocycles f:

    (x,i)(y,j)=(xy, i+j+f(x,y)), 
    f(x,y)+f(xy,z)+f(y,z)+f(x,yz)=0.

Choose the representatives along a spanning tree of the right Cayley graph of T, beginning at the identity and following lifted generators. This makes f zero on the tree edges without losing any extension isomorphism class. Binary row reduction gives all solutions to these homogeneous equations. For isomorphism reduction, use invariants of element orders, centralizer sizes, center orders and square image; for each invariant bucket, try all possible images of a generating list with appropriate element order and centralizer size, extending the assignment on its generated subgroup by right multiplication. Reject inconsistent or noninjective partial maps. Any isomorphism must appear among those assignments, and a consistent bijection intertwining right multiplication by every generator is an isomorphism. The routines are taken from the earlier A111 proof, with a second implementation used to construct the literal file. There are exactly 14 types at order 16 and 51 at order 32; the 51 literal unstable witnesses exclude every order-32 type.

The order-12 types are C12, C6 x C2, D12, C3 semidirect C4 (inversion, the dicyclic group Dic12), and A4. Indeed the number of Sylow 3-subgroups is 1 or 4. In the first case C3 is normal and the two types of complements of order four with all actions give the first four groups. In the second the action on the four Sylow 3-subgroups is faithful (its kernel divides the stabilizer order three, and a kernel of order three would be normal Sylow), so its image is the unique index-two subgroup A4 of S4.

The order-24 types are all central C2 extensions of those order-12 types, all semidirect C3 : P8 actions (homomorphisms from the five possible P8 into Aut(C3)=C2), and S4, with overlaps removed. To see coverage: the number of Sylow 3-subgroups is 1 or 4. If 1 use the normal Hall subgroup and Schur-Zassenhaus. If 4, the kernel of the action on them divides stabilizer order six. A kernel divisible by three has order three or six and contains its characteristic Sylow 3-subgroup, forcing a normal Sylow in G, impossible. The remaining possibilities are a central C2 kernel or the faithful action S4. The resulting 15 types all have literal unequal-size right packing witnesses.

The remaining 41 named witnesses cover the following groups (plus redundant cyclic C18 and C30):

| Family | All models needed |
|---|---|
| Odd Sylow | C9 x C3, Heis3 (upper unitriangular 3x3 over F3), C9:C3 action 4; C_p^2 for p=5,7,11,13,17 |
| Order 18 | C18, D18, C3^2 x C2, C3^2:C2 with eigenvalues (-1,1) and (-1,-1) |
| Order 4p, p=5,7 | Cp:C4 for action generator of order 1,2 or 4 if p=5; Cp x C2^2; D_(2p) x C2 |
| Other mixed | D22,D26,D34; C7:C3 action 2; C13:C3 action 3; C11:C5 action 3; C3^2 x C5; C15:C2 actions 1,4,11,14 |
| Small modules | C2^2:C9 (image order 3), A4 x C3, C2^4:C3 with two irreducible planes, C4^2:C3 with action (x,y) -> (-y,x-y) |
| Simple and irreducible | A5; C2^4:C5, C2^3:C7, C3^3:C13 |

The last three irreducible modules use the companion polynomials with low-to-high nonleading coefficients (1,1,1,1), (1,1,0), and (2,2,0), respectively. Their actions have orders 5,7,13 and dimensions ord_5(2)=4, ord_7(2)=3, ord_13(3)=3, respectively. All nontrivial irreducible modules of those dimensions become isomorphic up to replacing the complement generator by a power: the eigenvalues are primitive roots of the same prime order, and any such primitive root is a power of another. The degree and verified nontrivial prime order of the companion matrices force irreducibility. Hence one model per pair suffices. The two order-nine abelian groups and their involution actions give the complete order-18 list. At order 4p with p=5,7 the Sylow p is normal; all possible actions of either group of order four are exactly the listed ones. The action of order four in Aut(C5) and its inverse give isomorphic semidirect products.

For positive full stability at orders <=17, all maximal packings on either side have size one or two. On the right they have size one exactly when A^{-1}A=G; otherwise all have size two, and analogously on the left. Translate A to contain the identity (this preserves both equality-to-G tests, up to conjugation). Exhaustively check all normalized six-subsets for the 14 order-16 tables and the nonabelian order-12 and order-14 groups; all abelian groups have coincident left/right difference sets, and for orders <12 both sides admit only singleton packings. The three exceptional order-16 tables are isomorphic to the named M16, SD16, H16; the small exceptions are precisely D12,A4,D14. The certificate stores literal mismatches, and the checker enumerates every normalized six-set in the other tables. Thus no other full failures occur below order 18. Right stability at all those orders is immediate from the same size bound.

## 3. Sylow subgroups of right-stable groups

A finite 2-group of order >=32 has an order-32 subgroup (iteratively enlarge a proper subgroup by index two using the normalizer condition). The order-32 census excludes all. Hence every Sylow 2-subgroup has order at most 16.

If p>=5, the element-order cutoff gives exponent p for a Sylow p-group. If its order exceeded p, choose a central element z of order p and an element outside <z>; they generate C_p^2, which is excluded by a literal witness. Thus |P_p|<=p.

For p=3, a subgroup of order 27 is one of C27, C9 x C3, C3^3, Heis3, or C9:C3 with action 4. For completeness, the nonabelian cases have center order three and elementary abelian central quotient. If exponent three, two generators and their central commutator give the Heisenberg presentation. If an element x has order nine, <x> is normal of index three and an outside generator acts by exponent 4 or 7; replace it by its inverse if necessary. Its cube is a central power x^(3j), and multiplying by a suitable power of x changes the cube by an arbitrary power of x^3 (since 1+4+4^2=3 mod 9), so it can be chosen of order three. This gives the stated semidirect product.

All except C3^3 are excluded by the cutoff or literal witnesses. If a 3-group of order >=27 contains C9, enlarge that subgroup to order 27, impossible. If it is nonabelian of exponent three, take a noncommuting two-generator subgroup H. Its quotient H/gamma_3(H) remains nonabelian (finite p-groups are nilpotent), has class two and exponent three, and has order at most 27 by the normal form in two generators and their single central commutator. It is therefore Heis3, again excluded. The remaining exponent-three groups are elementary abelian. The exact ternary rank theorem gives stability precisely for ranks <=3 at k=6. Thus a Sylow 3-subgroup is C9 or E3^d with d<=3 (including trivial). In particular C3^3 is itself right and full stable: the preceding ternary proof shows that four packing centers force |A|<=4|G|/27=4, and pairs always extend to triples.

## 4. Solvability

If G were nonsolvable, choose a nonabelian simple subquotient S of smallest order among all its nonabelian simple subquotients. Every proper subgroup of S is solvable, since otherwise it has a smaller nonabelian simple composition factor. Apply Thompson's classification of minimal nonabelian simple groups (all proper subgroups solvable): PSL(2,2^a) with a prime; PSL(2,3^a) with a odd prime; PSL(2,p), p>3 prime with p^2+1 divisible by 5; Sz(2^a), a odd prime; or PSL(3,3). This is the same classical input used in A111's k=5 theorem.

The Sylow and element bounds, inherited by subquotients, exclude all:
- PSL(2,2^a): Sylow 2 order 2^a <=16 forces a=2,3. PSL(2,4)=A5 is witnessed unstable; PSL(2,8) contains the Borel E2^3:C7, also witnessed.
- PSL(2,3^a): Sylow 3 order 3^a<=27 forces a=3. PSL(2,27) contains Borel E3^3:C13, witnessed.
- PSL(2,p): the prime list and congruence leave p=7,13,17. The Borel C_p:C_((p-1)/2) contains the excluded C7:C3, C13:C3, or D34 respectively. Here the diagonal action is by nontrivial field multipliers, so the order-two action is inversion.
- Sz(2^a) has Sylow 2 order 2^(2a)>=64, impossible.
- PSL(3,3) contains the upper unitriangular Heisenberg group of order 27.

Thus G is solvable. The external results needed are Thompson's minimal-simple list and standard Sylow/Borel structures of these explicitly named groups; no general CFSG enumeration or unspecified computational search is used.

## 5. Mixed primes: two odd primes

By Hall's theorem any chosen set of prime divisors has a Hall subgroup with exactly the corresponding Sylow orders. It suffices first to restrict two-prime groups. If two primes p>q>=5 occur, the Hall subgroup has order pq, with normal Sylow p. It is cyclic (element order pq>17) or C_p:C_q with q | p-1. From the prime list the only latter possibility is (p,q)=(11,5), excluded. So at most one prime >=5 occurs.

For primes 3 and p>=5, suppose a right-stable two-prime group of order >17 exists and take one of minimum order. It is solvable and a minimal normal subgroup N is elementary abelian of one of the two primes. The Sylow p has order p.

If N=Cp, then G=Cp:R for a Sylow 3-complement R. For p>=7 restrict to a C3 in R: trivial action gives an element of order 3p>17, nontrivial requires p=7 or 13 and gives the excluded order-21 or order-39 models. If p=5 all actions of the 3-group on C5 are trivial, and |R|>=9 forces a subgroup C45 or E3^2 x C5.

If N=E3^d, d<=3, a Sylow Cp acts completely reducibly on N. The nontrivial irreducible dimensions are ord_p(3), among the allowed primes only p=13 having dimension <=3. Its nontrivial module E3^3:C13 is excluded. Hence the action is trivial. For p>=7 any line gives C3p, and for p=5,d>=2 gives E3^2 x C5. The remaining p=5,d=1 has stable quotient G/N of smaller order, which must be pure p (order five) or of mixed order <=17 (order 15). Since |G|>17 only order 45 remains. At order 45 both Sylow subgroups are normal by their number congruences, so C45 or E3^2 x C5 again occurs. Contradiction.

Thus the only possible 3,p mixture for p>=5 is order 15 with p=5.

## 6. Mixed primes: 2 and p>=5

Take a minimum-order right-stable two-prime group G of order >17, with elementary abelian minimal normal N. If N=Cp then G=Cp:P for a 2-group P. For p>=11 a subgroup of P of order two gives C2p or D_(2p), both excluded. For p=5,7 the order condition forces |P|>=4, so a subgroup of order four gives one of the excluded order-4p models.

If N=E2^d, d<=4, a Sylow Cp acts completely reducibly. The nontrivial irreducible dimension ord_p(2)<=4 is possible only for p=5,7, and those modules are excluded. Hence the action is trivial. For p>=11 choose a line to get C2p; for p=5,7 and d>=2 choose a plane to get C_p x C2^2. The remaining d=1,p=5,7 has stable smaller quotient pure p (order p) or mixed of order <=17 (order 2p); the former is too small, the latter yields one of the excluded order-4p types. Contradiction.

Thus mixtures of 2 with p>=5 are possible only at orders 10 and 14.

## 7. Mixed primes: 2 and 3

Suppose G is a minimum-order right-stable two-prime group of order >17, with elementary abelian minimal normal N, and let R be a Sylow 3-subgroup. Every mixed proper quotient has order six or 12.

**Case N of 3-power order.** An involution acts on N over F3 with a diagonalizable matrix, so if dim N>=2 it preserves a plane, giving an excluded order-18 subgroup. Thus N=C3. If R=C3 it is normal, and |G|>17 forces an order-eight complement subgroup, giving an excluded order-24 subgroup. Otherwise G/N is mixed of order six or 12. The first gives order 18, excluded. The second gives order 36. If the quotient has normal Sylow 3 (all order-12 types except A4), its preimage is normal R of order nine, yielding an order-18 subgroup with an involution. If G/N=A4, the action on N is trivial because A4 has no quotient C2. The preimage of the normal V4 is a central-N direct product C3 x V4 by the normal Hall complement theorem; its unique Sylow 2-subgroup V4 is characteristic there and normal in G. Thus G=V4:R with |R|=9. Trivial action gives C2 x R of order 18. Nontrivial action has image C3 in Aut(V4)=S3, giving either V4:C9 (image order 3) or A4 x C3. Both are witnessed.

**Case N of 2-power order.** If |R|>=9, choose a subgroup Q of R of order nine. It is abelian (C9 or E3^2) and acts completely reducibly on N. A trivial action gives a subgroup C2 x Q of order 18. Any nontrivial irreducible constituent has dimension two with image C3: for C9 the faithful irreducible dimension ord_9(2)=6 exceeds dim N<=4; for E3^2 all nontrivial irreducible modules over F2 have image C3 and dimension two (extend scalars to F4, then use conjugate characters). Taking the constituent and Q gives V4:C9 or A4 x C3, excluded. Hence |R|=3.

For dim N>=3, the R-module is a sum of trivial lines and irreducible planes. It has either an invariant three-space (excluded order 24) or consists of two irreducible planes (excluded E2^4:C3). Thus dim N<=2. The quotient is pure 3 or mixed of order six or 12; the only possibilities above 17 are 24 and 48. Order 24 is excluded. At order 48 we must have dim N=2 and |G/N|=12. Every order-12 group except A4 has a subgroup of order six, whose preimage would have order 24. Hence G/N=A4 and the preimage P of V4 is a normal Sylow 2-subgroup of order 16, so G=P:C3.

If P is elementary abelian, its C3 module is excluded as just above. Otherwise its Frattini subgroup Phi(P) is nontrivial and proper. If |Phi|=8 then P has one generator and is cyclic. If Phi is cyclic (including the order-two case) its characteristic involution subgroup is normal in G, giving an excluded quotient of order 24. The remaining possibility is Phi=E2^2. The action of G on Phi has image in S3, with normal 2-subgroup the image of P. If C3 acts trivially, the 2-group image fixes a line, normal in G, again giving quotient order 24. Otherwise the image contains C3 and has no nontrivial normal 2-subgroup, so Phi lies in Z(P). The two generators of P (since |P/Phi|=4) have a central commutator generating P', of order at most two. If nontrivial this is normal in G and gives quotient order 24. Therefore P is abelian, Phi=2P=E2^2 forces P=C4^2. The C3 action must be nontrivial, else G contains an order-24 subgroup. Aut(C4^2)=GL(2,Z/4) has order 96 (kernel of reduction mod 2 has order 16, quotient order six), so all its subgroups of order three are Sylow and conjugate. The action (x,y)->(-y,x-y) supplies the sole isomorphism type and is explicitly witnessed unstable. Contradiction.

Thus the only two-prime 2,3 groups that may survive have order <=17.

## 8. Three or more primes; conclusion

The pair restrictions and Hall's theorem imply that the only possible set of at least three primes is {2,3,5}. The Hall 2,5 and 3,5 subgroups force each of the three Sylow subgroups to have prime order. Thus |G|=30. Its Hall 3,5 subgroup is cyclic C15 and normal of index two; all C2-actions on C15 are multiplication by 1,4,11,14. All four models have literal witnesses. No mixed group of order >17 survives.

The Sylow restrictions give the remaining pure prime-power groups exactly as in the theorem. All groups of order <=17 are right stable by cardinality; C3^3 is stable by Section 3. The full-stability exclusions and positive verification are exactly Section 2. This completes the fixed-six candidate.

## 9. Evidence scope

The certificate contains 51 order-32, 15 order-24, and 41 named unequal-size maximal right-packing pairs, all explicitly constructed and directly validated using integer multiplication. Six explicit left/right mismatches and the complete 14-type order-16 table set identify the additional full failures. The proof of completeness is the extension/isomorphism algorithm plus the group reductions above, not statistical sampling. Randomized orderings were used only to discover literal witnesses; the proof and replay require no random search. The replay is distinct from the initial discovery census, and reuses the A111 extension and group construction code as a mathematical dependency. The two all-rank EA results are established in the companion manuscript. Independent review, exact external priority and CI replay remain to be reported separately; do not promote this fixed-k result as a complete solution of the arbitrary-k original.
