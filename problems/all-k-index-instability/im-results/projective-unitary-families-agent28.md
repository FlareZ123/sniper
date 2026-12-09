# Complete projective unitary families; matching covers and bidirectional S3 seeds

Agent 28, 2026-12-02. Companion theorem for [Hooshmand arXiv:2607.08805v1, New problem (a)](https://arxiv.org/html/2607.08805v1#S3). Independent persistent-agent review and scoped external priority pending.

**Theorem A.** For every prime power q and d>=3, both right all-size instability R and ordinary four-subindex all-size instability F hold in PSU(d,q), except PSU(3,2), which fails both at size two. Both hold in every PGU(d,q) for d>=3, including PGU(3,2). At d=2, PSU and PGU are PSL2 and PGL2 respectively, with the [exact linear-family exceptions](projective-linear-families-agent28.md).

Two new general tools make the unitary proof possible: an odd-order matching bridge using a complete-graph cover, and a bidirectional S3 collision bound that recovers much of the loss from inverse-closed double cosets. Only 374 small-field cardinality rows (including three extension bridges), independently checked directly, are needed. No large-group search is used for q>=7.

## 1. Complete-graph covers as coset matching bridges

Recall [Agent10's coset graph lemma](alternating-symmetric-and-coset-matchings-agent10.md): for L<=G, g outside L, put edges {Lb,Lgb} on right cosets of L. If the graph has maximal matchings of distinct sizes, then G has right instability at every size 2(|M|+[L:M]-1)<=k<=2|L| for any subgroup M<=L. This follows by choosing a difference basis S0=M union a right transversal, saturating A^-1 A for A=S union Tg with S,T containing S0. Matching maximality equals packing maximality.

Here is a useful new criterion for the odd-index case. Suppose G is nonabelian simple, B is a subgroup of index I, L normal in B with prime index l, and the graph for an involution w outside B covers K_I under Lb->Bb, with l vertices per fiber and a perfect matching of edges between every distinct pair of fibers, no within-fiber edges. Each component projects onto K_I and covers it with constant fiber cardinality. G acts transitively on components, so their number divides l. If disconnected it would be l, yielding a nontrivial homomorphism G->S_l, impossible for |G|>l! by simplicity. Thus the graph is connected when l=2 or 3 for all groups here.

* If I is even and l=2, it has even order 2I and valency I-1. It is neither complete nor complete bipartite (the only regular complete bipartite graph on 2I vertices has valency I). By Sumner's randomly-matchable-graph theorem and the connected vertex-transitive matching theorem, it has maximal matchings of distinct sizes.
* If I is odd and l>=3 odd, pair all base vertices except one in K_I and lift those edges to full matchings between their fibers. The resulting maximal matching leaves exactly l vertices of one independent fiber unmatched. A larger matching misses just one vertex by Godsil–Royle, *Algebraic Graph Theory*, Theorem 3.5.1 (also stated as Theorem 5.8 in [Presentations for vertex-transitive graphs](https://link.springer.com/article/10.1007/s10801-021-01070-6)). Thus the matching interval also applies in odd order, despite the existence of other odd equimatchable graphs.

## 2. A sharper S3 seed estimate

Use the order-six block model and notation from the [linear-family proof](projective-linear-families-agent28.md) and [symplectic refinement](projective-symplectic-families-agent28.md). Let H=S3, B2={1,t} for a reflection t, B3 its C3, and local patterns uniform among left translates of {1,u},{1,v} for the other two reflections. There are exactly six equiprobable two-point patterns. Each H-block independently occupied with probability p; occupied pattern A has two points and AB2 four. Let n=|G|, m=n/6, k even, r=k/2, 0<p<=.03, mp<r. Put x=np^2 and

    T={b:HbH=Hb^-1H}={z:z^2 in H}H,
    d(b)=|H intersect b H b^-1|,
    N=N_G(H).

As before, M occupied blocks exceeds r with probability at most exp(-(r-mp)^2/(2r)); probability of missing either local type at most 2 exp(-mp/2).

Fix b outside H. The directed pairs of H-blocks carrying arcs a->ab each have d=d(b) arcs. If b outside T there are n/d distinct undirected edges and none reversed, with maximum degree 12/d. If b in T, EVERY directed pair has its reverse (the pair orbit is transitive under left multiplication), so there are n/(2d) undirected edges, maximum degree 6/d. In this case let the collision event be the union of the events of both orientations, not just one.

For d=1 with reverse, the two single-arc probabilities are each 2/9 conditional on both blocks occupied. Their intersection requires one specified point of each block in its two-point pattern, so probability <=1/9. Thus union probability >=1/3. For d=2, the forward probability is >=1/3 by the earlier calculation. The union for reverse pairs is always >=4/9, as follows by an exact local finite calculation: the possible domains or ranges of two arcs are the nine two-element left cosets of order-two subgroups in S3, with either bijection, giving 162 maps. Independently allow any such map in the reverse direction, a superset of actual possibilities. For each of the 162^2 ordered map pairs, enumerate the 6*6 equally likely local pattern pairs. The minimum successful counts are 12 for a single map and 16 for a pair of opposed maps. [Complete 29-line replay](../sims/s3_reverse_agent28.py) checks all 26,244 map pairs; no structural assumption about b is needed. For d=3 use the previous conditional lower bound 2/3, and for d=6 use 5/6 (even without both orientations).

Apply Suen as previously: with edge-event dependency degree D, conditional on three adjacent blocks occupied, fixing the shared block bounds the probability of the second event by one, so Delta<=Dp mu/2 and delta<=Dp^2. The preceding sharper one-direction d=1 estimate uses Delta<=22p mu/3 and delta<=44p^2/9. For p<=.03 these yield the following **upper** bounds for the probability of no collision for b, conditional only on the chosen group parameters, not on occupancy count:

| type of b | mu lower bound | no-collision bound |
|---|---:|---:|
|d=1, b outside T|2x/9|exp(-2x(1-8p)/9)|
|d=1, b in T|x/6|exp(-x(1-6p)/6)|
|d=2, b outside T|x/6|exp(-x(1-6p)/6)|
|d=2, b in T|x/9|exp(-x(1-3p)/9)|
|d=3, either|x/9|exp(-x(1-3p)/9)|
|d=6, either|5x/72|exp(-5x/72)|

Indeed D<=10 for reversed d=1 and unreversed d=2, D<=4 for reversed d=2; the resulting factors 1-5p exp(20p^2), 1-2p exp(8p^2) exceed 1-6p,1-3p. For d=3 use the earlier conditional bound 2/3 for one orientation, taking D<=6, Delta<=2p mu, delta<=4p^2. For d=6 reversed, edges are disjoint so the exponential is direct; unreversed, D<=2 and mu>=5x/36, hence the same weaker displayed bound. Union over the six classes plus occupancy and missing-type errors proves existence whenever the sum is <1. Successful A extends by local patterns as before, giving all k..n/3. A convenient uniform simplification for all nonnormalizers is exp(-x(1-8p)/9); for normalizers keep exp(-5x/72).

There is also a useful refinement of the reverse d=2 count. As the three reflections of H are conjugate within H, every double coset HbH with d=2 has a representative z centralizing t. If b in T, then z^-1=a z c with a,c in H. Conjugating the intersection subgroup <t> on both sides shows a,c normalize <t> in H, hence lie in <t>. Thus z^2 in <t>. Conversely such representatives belong to T. The double coset size is 36/2=18 and contains exactly two centralizing representatives z,zt (any other a z c centralizing t has a,c in <t>). Consequently

    |{b:d=2}| <= 9 |C_G(t)|,
    |{b:d=2,b in T}| <= 9 |{z in C_G(t):z^2 in <t>}|.          (1)

The first inequality also follows directly by counting transporters of pairs of reflections. Since H has a unique C3, |{b:d=3}|<=|N_G(C3)|<=2|C_G(s)| for a 3-cycle s, and |{b:d=6}|=|N|. The previous general square-root bound |T|<=6 sum_{u in H}|{z:z^2=u}| remains available.

## 3. Rank one PSU(3,q)

Use the standard Hermitian polar action and order formulas (P.J. Cameron, [Notes on Classical Groups, Chapter 5](https://maths.qmul.ac.uk/~pjc/class_gps/ch5.pdf); the explicit isotropic-line coordinates are also in Iverson–Mixon, [Algebraic Combinatorics, Section 6.3](https://numdam.org/item/10.5802/alco.324.pdf)). Write

    z=gcd(3,q+1), m=(q^2-1)/z, I=q^3+1,
    n=q^3 m I, B=U:C_m, |U|=q^3, |Z(U)|=q.

Here B stabilizes an isotropic line, U is the upper unitriangular subgroup in an anti-diagonal Hermitian basis, and T0=C_m is the diagonal torus. Explicitly U has parameters (a,b) in F_(q^2) with b+b^q=-a^(q+1), multiplication (a,b)(a',b')=(a+a',b+b'-a^q a'), center a=0, and acts regularly on the other I-1 isotropic lines. The opposite-line involution w swaps the outer basis vectors and multiplies the middle by -1, normalizes the torus, and B intersect wBw is exactly the torus. PSU(3,q) is simple for q>=3.

### 3.1 Lower range, including nondivisible-by-three tori

For q>=4, m>=8 and never 7 or 11; the credited cyclic theorem gives right instability in the torus at all sizes through floor(m/3). The [cross-fiber lemma](arbitrary-kernel-extension-agent10.md), Section 2, applies to the quotient pair in B/U. For an order-p subgroup of U (p the field characteristic), choose interval S of length a=ceil(sqrt(p)) and progression T of length ceil(p/a); their cross differences saturate the subgroup and their total size is <=2a. For q>=4 other than q=5, floor(m/3)>=2a-1: for even q p=2, for q=7,9 check directly, and for odd q>=11 use m>=(q^2-1)/3 and p<=q. Thus the cross-fiber interval connects the torus lower range to every k<=2p. For q=5 the torus supplies k=2, the exact finite rows in Section 6 supply k=3,4, and choose a=2, progression length 3, giving k=5..10. Along a chain of p-subgroups of U from order p to q^3, use a subgroup M of index p and a transversal in its successor L; the same cross-fiber lemma gives [|M|+p,2|L|], overlapping the preceding range as |M|>=p. Thus every size through 2q^3 occurs (witnesses need not lie in U). Finally the full/partial-fiber lift from unstable quotient r-sets fills every size q^3+1 through q^3 floor(m/3), with no divisibility assumption on m. In particular we have

    [2, L0=q^3 floor(m/3)]

for all q>=4. All witnesses transfer from B to G by subgroup inheritance.

### 3.2 Matching bridge

For odd q>=5 take the index-two subgroup of the torus, and for q=4,8,16 take its index-three subgroup. Let l=2 or 3 respectively and L=U:C_(m/l) normal in B. Then L intersect wLw has order m/l, so the coset graph from Section 1 has valency q^3 and one neighbor per other B-fiber: at L the neighbors project to B w u, u in U, which are exactly the I-1 distinct other base vertices. Thus it is an l-cover of K_I. The simplicity argument in Section 1 applies. For odd q, I even and l=2; for even q, I odd and l=3. Choose M=Z(U):C_(m/l), of order q m/l and index q^2 in L. The matching lemma gives

    2(q m/l + q^2 -1) <= k <= 2 q^3 m/l.

The lower endpoint is at most L0: for odd q=5 it is 88<=250, for odd q>=7 use m>=16 and q>=7; for q=4,8,16 direct substitution (m=15,21,255). Consequently the inherited range extends to K=2 q^3 m/l.

### 3.3 Odd q>=7 and even q>=16, except q=32

For odd q there is a cyclic order-six subgroup: embed SU2(q)~SL2(q) on a nondegenerate two-space, multiply an order-three element by its central -I, and act trivially on the complement. Projective order remains six. At the matching upper endpoint K=q^3 m, use p=.9*3K/n=2.7/I. For q=7,9,11 the earlier sharper cyclic seed theorem has exponent beta n p^2 a(p)>27,47,23.9 respectively, all exceeding log(10(n-6)) (<18,20,20.4). The occupancy Markov term is <.9. For all odd q>=13 use the earlier finite cyclic corollary: 729 K^2/(1600 n) = .455625 m q^3/(q^3+1) >= .15(q^2-1) > log 10 + 8 log q > log(10(n-6)), where the middle inequality holds at q=13 and its difference increases. Also p<.03. Thus all odd q>=7 close.

For even q use the permutation S3 subgroup on an orthonormal basis. At q=16 matching bridge K=696320, n=4279234560, p=.9*3K/n<.03; the earlier uniform S3 theorem with a(p)>3/4 has exterior exponent >43 >log(20n), and missing-type probability <.05. For q>=64 take K=L0 and p=.9*3K/n. Here K^2/n=q^3 floor(m/3)^2/((q^3+1)m)>=q^2/28 (use m>=(q^2-1)/3 and (m-2)^2/m>=m-4). The uniform S3 exponent is >=.3796875 K^2/n > .0135 q^2 > log20+8 log q; last inequality holds at 64 and increases. Occupancy <.9 and missing types <.05. This settles these even fields. The only remaining large-field cases are q=8,32.

### 3.4 q=8 and q=32: bidirectional bound

For even q, let H=S3 permutation matrices, t=(12), s=(123). Every involution in PSU3(q) is a transvection: lift to an involution by multiplying central scalar (odd-order center); in dimension three a nonzero square-zero self-adjoint operator has rank one and isotropic image. Each isotropic line gives q-1 such transvections, so total I(q-1). The centralizer of t has order q^3(q+1)/z: all transvections are conjugate (norm is surjective), equivalently C_G(t)=U:C_((q+1)/z) in its fixed-line stabilizer. Projective centralizers of t lift to actual centralizers since its sole eigenvalue is one. In U, squaring gives (0,a^(q+1)); the roots of 1 number q, of t number q(q+1). The torus quotient of C_G(t) is odd, so these exhaust roots there. Consequently (1) gives the reverse d=2 bound 9q(q+2).

For q=8, s has three distinct norm-one eigenvalues in F64; its SU centralizer is the diagonal norm-one determinant-one torus of order (q+1)^2=81. Projective centralizing permits at most z extra cosets of this centralizer before dividing by z, so |C_G(s)|<=81. For either q=8 or32, the permutation representation of S3 has nondegenerate fixed line and complementary two-space, with s diagonalizable into its two nontrivial eigenvalues, interchanged by t. Any unitary centralizer acts by norm-one scalars on these two spaces, with determinant relation; SU centralizer has order q+1. Projective centralization cannot introduce a scalar character H->C_z (H abelianization C2, z odd). Therefore |N_G(H)|<=6(q+1)/z, using Aut(S3)=S3.

At q=8, n=5515776, K=7168 from Section 3.2. The six class sizes in Section 2 are bounded respectively by

    n; |T|<=6(1+3591+3*1536+2*81)=50172;
    9*1536=13824; 9*8*10=720; 2*81=162; 18.

For |T| use the general root bound, since each root of a nonidentity u commutes with u. Set p=(193/200)*3K/n, r=3584, x=np^2>78.07. The occupancy error, six external errors, and missing-type error are bounded respectively by

    .112, .272, .151, .042, .136, .031, .080, .000001.

These rational upper bounds follow by substitution into the table of Section 2 (exponentials bounded using their positive-term Taylor series); sum<.825. Thus the full upper interval follows.

At q=32, m=341, n=366157135872, K=L0=3702784. Take p=.94*3K/n. Then x>297.77 and p<.000029. Use the uniform nonnormalizer bound n exp(-x(1-8p)/9)<.0016 and normalizer bound 66 exp(-5x/72)<.000001. Occupancy and missing types each <.000001. Sum<.002. This completes the rank-one infinite proof.

### 3.5 Small q and PGU3

Section 6 proves PSU3(3) at every k=2..300 with an extendible bridge at 300, and PSU3(4), PSU3(5) at K=640,1000 respectively with extendible bridges (the lower ranges from Sections 3.1–2 reach these K). Thus every PSU3(q>=3) has R. PSU3(2) has order72 and element orders exactly 1,2,3,4 by the independent exact matrix computation in Section 6, so both R/F fail by the known pair criterion.

PGU3(2), order216, qualifies by direct witnesses at all 2..72. For q>=3, PGU3/PSU3 has index z=1 or3. When z=3 and q>=5, inherit R through k=|PGU3|/9, and the earlier dense order-six bound applies since |PGU3|/(90*9)>log(2|PGU3|) already at q=5 and increasing thereafter. Both groups contain S3. Hence all PGU3 qualify.

## 4. Degree four and higher

Let d>=4. The standard formulas for PSU(d,q) are

    n=q^(d(d-1)/2) product_{i=2}^d(q^i-(-1)^i)/gcd(d,q+1),
    I=(q^d-(-1)^d)(q^(d-1)-(-1)^(d-1))/(q^2-1)

for the group order and the index of the isotropic-line stabilizer. The stabilizer acts on the Hermitian quotient L^perp/L of dimension d-2, surjecting onto PGU(d-2,q) with solvable kernel: in an adapted basis the diagonal blocks are a,A,a^(-q), with det A=a^(q-1) in SU, and every determinant of a unitary A is in the image of a->a^(q-1). The remaining kernel is scalar on the middle block with unitriangular radical. The same holds for PGU with no determinant restriction. When the quotient has R and even order divisible by three, the [reviewed solvable-kernel theorem](solvable-kernel-extension-agent5.md) gives R for the stabilizer, supplying sizes through the even k=n/(3I).

Every group in these dimensions contains S3 via signed permutation matrices on a three-dimensional orthonormal block; it contains C6 as well by commuting an order-three element in SU2(q) on one nondegenerate plane and an involution in SU2(q) on a second. Neither power of order two or three becomes scalar. Thus the earlier seed theorems apply.

### 4.1 Degree four

For q>=4 instead stabilize a maximal totally isotropic plane, index J=(q+1)(q^3+1) by counting line-plane flags. Its Levi action is GL2(q^2) with determinant in F_q^* (diagonal blocks A,A^(-dagger), det A^(q-1)=1). It surjects onto PSL2(q^2): for odd q all determinants in F_q^* are squares in F_(q^2), and every SL2 matrix occurs; for even q PSL=PGL. Kernel solvable (scalar quotient and unipotent radical). The quotient qualifies by the rank-two theorem since q^2>=16. Thus all sizes through k=n/(3J) occur. The earlier dense bound suffices at q=4 since n=1018368000, J=325 and n/(90J^2)>107>log(2n). For q>=5, n>=(2/3)q^15/4, J<1.3q^4, so n/(90J^2)>q^7/913>log(2.4)+15log q>=log(2n), checked at 5 and monotone.

For q=3, n=3265920. Stabilize a nonisotropic line; the stabilizer L is GU3(3) modulo its four scalar matrices, hence PGU3(3)=PSU3(3) of order 6048, and qualifies through k=2016. The orthogonality graph on the 540 nonisotropic lines is a single orbital graph (Witt extension and determinant adjustment on the orthogonal complement). It is connected: for any two distinct nonisotropic lines their common perpendicular has dimension two and cannot be totally isotropic, since then it equals its own perpendicular, the span of the given lines. A Hermitian space not totally isotropic has a vector of nonzero norm (polarization), hence the two vertices have a common neighbor. This graph is not complete (nonorthogonal distinct lines exist), nor bipartite (it contains a triangle from an orthonormal basis). Sumner and the even-order vertex-transitive matching theorem give different maximal matching sizes. Take M of order216, the Borel in PSU3(3), with index28 in L. The coset graph lemma gives [486,12096], overlapping 2016. At K=12096 the cyclic finite corollary applies: 729 K^2/(1600 n)=20.412>log(10(n-6))<17.31 and p=2.7K/n<.03. So this case qualifies. For q=2 use the standard exceptional isomorphism PSU4(2)~PSp4(3), covered by [the symplectic theorem](projective-symplectic-families-agent28.md).

### 4.2 Higher degree

For d>=5 the line-stabilizer quotient PGU(d-2,q) qualifies inductively, beginning with all PGU3,PGU4 (the latter below). Use

    n>=(2/3)q^(d^2-1)/d, n<1.2q^(d^2-1), I<1.5q^(2d-3).

The lower product bound uses product(1-q^-2i)>=1-1/(q^2-1)>=2/3; the upper uses odd factors product(1+q^-i)<=exp(1/(q(q^2-1)))<1.2. The bound for I follows immediately from its displayed formula for d>=5. Thus n/(90I^2)>q^((d-2)^2+1)/(304d)>log(2.4)+(d^2-1)log q at (d,q)=(5,3),(6,2), and thereafter by increasing q or d (the successive power multiplier exceeds the quadratic ratio). The dense seed bound gives all upper sizes. At d=5,q=2, n=13685760,I=165,k=27648, and 729 k^2/(1600 n)>25.44>log(10(n-6))<18.74, so the cyclic finite corollary applies.

To propagate PGU(d,q) from PSU(d,q), put e=gcd(d,q+1)=[PGU:PSU]. If e=1 no change. Otherwise inherit sizes through k=n_PGU/(3e) even and use the dense bound: n_PGU/(90e^2)>=q^(d^2-1)/(135d^2)>log(2.4)+(d^2-1)log q, at d=4,q=2 and monotonically thereafter. This also supplies PGU4 for the degree induction. These arguments prove all asserted right cases.

## 5. Ordinary property

All positive groups have order>=42 and noncentral involutions: PSU simple for d>=3 except the excluded PSU3(2), PGU contains PSU or at q=2,d=3 directly contains the noncentral permutation involutions in S3. The [ordinary upper-range theorem](noncentral-involution-upper-range-agent28.md) supplies every floor(n/3)<k<=n/2; R supplies the preceding sizes. Pair stability excludes the stated negative cases. This finishes Theorem A.

## 6. Exact finite matrix witnesses

[Generator](../sims/unitary3_small_agent28.cpp), [matrix helper](../sims/unitary3_agent28.hpp), [independent direct verifier](../sims/unitary3_verify_agent28.cpp). The group is represented by orthonormal columns over F_(q^2), determinant one for PSU, arbitrary norm-one determinant for PGU, canonical under the appropriate norm-one scalar center. First two orthonormal columns determine the third via the conjugated cross product; PGU includes every norm-one multiple. The independent verifier uses separate polynomial field arithmetic, reverse pair enumeration, an explicit determinant check and row-dot matrix multiplication. It checks every AB product distinct and every possible extra translate for intersection with the packed union. For the extendible bridges it additionally verifies an actual order-six subgroup, packing B3 and the precise local coset patterns. There are 374 rows (748 maximal packings) and one complete element-order census. Every row passed.

    g++ -std=c++17 -O3 unitary3_small_agent28.cpp -o /tmp/u3search
    g++ -std=c++17 -O3 unitary3_verify_agent28.cpp -o /tmp/u3verify
    /tmp/u3verify 2 0
    for args in "2 1 2 72 0" "3 0 2 300 1" "4 0 640 640 1" "5 0 3 4 0" "5 0 1000 1000 1"; do
        set -- $args
        /tmp/u3search "$@" > /tmp/u3cert
        /tmp/u3verify "$@" < /tmp/u3cert || exit 1
        sha256sum /tmp/u3cert
    done

Run from the sims directory, without -DNDEBUG. In the above order, output SHA256 digests on the tested implementation:

    0fca220d5df6a66cada214b3526e7b9048d195be262d3f2a67e8770b4f48841a
    9c594c63bf124acbeea9dc9764aa385ac878464b9c2f359dc177371e385e38d7
    c9669f39c75c33c2a9b14f8b0d683567c66611738286a36f331b422abc3d948f
    4b8323b8c56b467e3fcea2dbba987388946e2a7788b6a6d21b555887ee6bd8a9
    bd303347893f2f26c8d0edcfa9411dbc505d01cc4c6c112dd97dbd6e739a4272

All row searches succeeded by trial index one, most at zero; these probabilities are irrelevant to the proof, which uses only direct checks. Local 26,244-map collision replay also PASS. No verified-original increment is asserted: this is a complete family classification and new general tools, still requiring independent persistent-agent review and scoped external novelty assessment.
