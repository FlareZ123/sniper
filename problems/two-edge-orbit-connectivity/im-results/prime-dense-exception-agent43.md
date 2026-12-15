# Uniform prime lower bound, near-balanced exact minima, and square-grid rigidity

Agent 43, 15 Dec 2026. **Author-level new companion; independent review requested.** This removes the finite-range restriction in A40's stronger quadratic prime bound, using the established classification of point-distance-transitive partial quadrangles. It does not claim a new original-question count or a classification-free all-prime theorem. The square-grid rigidity argument, apart from the prime atom reduction and the all-level lower bound, is elementary.

## 1. Statements

Use f(p), a,r,m and s=a-1-r as in the dossier and the independently reviewed [prime module theorem](prime-valency-modules-agent40.md). For prime p congruent to 1 modulo 6, p>3, p!=157, let D_0 be the least positive D=5 mod 6 with

    3 D^2+2 D+3 >= 4p.

Then

    f(p) >= min{ceil(3(p+1)/4), 2(p+D_0)/3}.                 (1)

The only possible exception to the stronger atom inequality 4r<=s^2 in the m=2 branch is p=157, where the complementary atom is the Gewirtz graph (a,s,r)=(56,10,45) and the previously known f(157)=112 applies. Consequently along primes p=1 mod 6 tending to infinity,

    f(p) >= 2p/3 + (4 sqrt(3)/9) sqrt(p) - O(1).

In particular, for all sufficiently large such primes the explicit real lower bound is (6p-2+2sqrt(12p-8))/9. This improves the previously unconditional coefficient 2sqrt(6)/9 in the square-root correction.

**Exact near-balanced family.** Let m_1,m_2>=4 be even, S=m_1+m_2 divisible by 6, and p=3m_1 m_2-S+1 prime. If

    (m_1-m_2)^2 < 12S-44,

then f(p)=2m_1 m_2. This is an unbounded parameter criterion, not a claim that infinitely many of its values are prime. It generalizes A124's finite ellipse criterion in [rectangular-prime-minima-agent124.md](rectangular-prime-minima-agent124.md). The exact enumerator below yields 1023 distinct prime instances up to 10^6, of which 11 are in the dossier's previous 46-case table (thus 1012 additional exact cases relative to that table).

**Square-grid rigidity.** For every integer h=5 mod 6, h>=5, such that p=3h^2+4h+2 is prime, f(p)=2(h+1)^2, and all minimizers, up to graph isomorphism, are exactly

    C_n[K_(h+1) x K_(h+1)],   n>=4,

where x is the categorical graph product (adjacent iff both coordinates differ), and brackets denote the lexicographic product.

## 2. Rank-three reduction of the dense exception

The reviewed module theorem gives any deficient prime-valency graph as H[Delta], p=ma+r and connectivity ma, where Delta is connected vertex/edge-transitive on a vertices with valency r, and H is connected noncomplete vertex/edge-transitive of degree m>=2. The m>=3 branch gives ma>=3(p+1)/4 by r<=a-1. Thus only m=2 matters.

For p=1 mod 6, r=p-2a odd, a even by handshaking, and s=3a-p-1=4 mod 6 is positive even. The complement F of Delta is connected and has no true twins, since gcd(a,r)=1 (see A40's [local orbit argument](local-orbit-prime-minima-agent40.md)). Odd valency makes Delta arc-transitive: two separate oriented-edge orbits would each have outgoing degree r/2.

Here is the relevant part of A40's [structural dichotomy](prime-atom-srg-dichotomy-agent40.md), including the rank-three conclusion. The number mu of common F-neighbors of a nonadjacent pair is constant and positive. Counting 2-walks from x shows r mu+2T=s(s-1), where T counts F-edges within N_F(x); hence mu is even. If mu>=4, then 4r<s^2. Otherwise mu=2. For local F-neighbor orbits B_i of Aut(Delta)_x, let b_i=|B_i| and c_i be the number of common F-neighbors in B_i of x and a fixed Delta-neighbor z. Each c_i>0 by the true-twin exclusion: if c_i=0, no member y of B_i has F-neighbors outside N_F[x], giving N_F[y]=N_F[x]. Sum c_i=2, so there are at most two orbits.

If there are two, each c_i=1. The symmetric paired-orbital incidence matrix C_ij on an ordered Delta-edge has row/column sums 1, so it is diagonal or off-diagonal. Each directed F-orbital of outgoing degree b_i also has incoming degree b_i by transitivity. For a fixed y in B_i, counting pairs (z,y) over z in N_Delta(x) shows it has exactly r/b_i such F-neighbors. In the diagonal case all these neighbors send type-i arcs to y, as does x; hence r<=b_i(b_i-1) for both i. In the off-diagonal case r<=b_1 b_2. Both yield 4r<=(b_1+b_2)^2=s^2. Therefore **if 4r>s^2, there is exactly one local F-neighbor orbit**. The full automorphism group acts rank three; F is a strongly regular graph (a,s,lambda,2), with lambda=s-1-2r/s.

In the dense exceptional case write s=2h, r=ht with t=s-1-lambda. Since r is odd, h,t are odd and lambda even. Since s=4 mod6, h=5 mod6, so h>=5. The dense inequality is exactly t>h, and lambda>=0 gives t<=2h-1.

## 3. Parity forces a partial quadrangle

The rank-three action is transitive on nonadjacent pairs of F. The two common neighbors of such a pair are thus always adjacent, or always nonadjacent. Suppose they are always adjacent. For any x, the local graph on N_F(x) is lambda-regular on s vertices. Every nonadjacent pair y,z in this local graph has precisely one common local neighbor: in F it has two common neighbors, one x and the other w; the supposed property makes w adjacent to x. At each local vertex, count length-two walks excluding backtracking. The total lambda(lambda-1) is even; those with adjacent endpoint number twice the number of local triangles through the vertex, even; those with nonadjacent endpoint number s-1-lambda, odd. Contradiction.

Thus the two common neighbors of any nonadjacent F-pair are nonadjacent. In particular no induced diamond exists. Each local graph is a disjoint union of cliques: an induced three-vertex path within it would have nonadjacent endpoints whose common neighbors (the middle vertex and x) are adjacent. Each local clique has lambda+1 vertices. The maximal cliques of F, of size lambda+2, are its lines. Each edge lies on a unique line, any two lines meet in at most one point, and three pairwise collinear points lie on one line. Each point is on j=s/(lambda+1) lines, and every pair of noncollinear points has exactly two common collinear points. These are precisely a partial quadrangle PQ(lambda+1,j-1,2). It is proper, not a generalized quadrangle: in a generalized quadrangle each of the j lines through a point contains exactly one point collinear with any noncollinear given point, so mu=j; here j=2 would give r=s^2/4, contrary to strict density. Its collineation group includes the rank-three automorphism group of F and is point-distance-transitive (point distances in the incidence graph are 2 and 4).

## 4. The uniform classification step

Use Buekenhout and Van Maldeghem, *A characterization of some rank 2 incidence geometries by their automorphism group*, Mitt. Math. Sem. Giessen 218 (1994), 1-70, Proposition 4 ([bibliographic record](https://biblio.ugent.be/publication/242821)); see the authors' consolidated formulation in F. De Clerck and H. Van Maldeghem, *Some Classes of Rank 2 Geometries*, Handbook of Incidence Geometry (1995), Chapter 10, Theorem 36 and Tables 1-2, pp. 468-469 ([author PDF](https://cage.ugent.be/~hvm/artikels/42.pdf)). This is a finite-simple-group-classification-dependent theorem, not an assertion about arbitrary SRGs with mu=2. It gives the following exhaustive alternatives for a proper partial quadrangle with point-distance-transitive group G.

* The point set is AG(1,q), with G <= AΓL_1(q).
* Thin case (line size 2): the rank-three pentagon, Petersen, Hoffman-Singleton, Gewirtz, 77- and 100-vertex Higman-Sims family, and Clebsch graphs.
* Thick case: the affine ovoid geometries T_3^*(Q) for elliptic quadrics and T_3^*(O) for Suzuki-Tits ovoids (points AG(4,q)), or the affine 11-cap example on AG(5,3).

For the first case, a=q=2^d since a is even. G_x embeds in the semilinear group ΓL_1(2^d). Its intersection C with the multiplicative scalars is normal and acts freely on nonzero vectors. Thus |C| divides both subdegrees s=2h and r=ht, so |C|<=gcd(s,r)=h. On the other hand G_x/C has order <=d, because it embeds into the field automorphism group. A suborbit of size r is a union of C-orbits and therefore r/|C|<=d. Thus t<=d. The inequalities above give

    2^(h+2) <= 2^t <= 2^d = a = 1+2h+ht <= 2h^2+h+1,

impossible for h>=5. At h=5 the leftmost number is 128>56; induction uses 2(2h^2+h+1)>2(h+1)^2+(h+1)+1 for h>=5.

In the thin list only Gewirtz and Clebsch have mu=2 (apart from generalized quadrangle grids already excluded). Clebsch has odd valency 5, so only Gewirtz survives, with (a,s,r)=(56,10,45). Then p=157. In the thick list, the 11-cap example has odd order 3^5. For the two ovoid cases the valency is (q^2+1)(q-1), order q^4, and lambda=q-2 (each line is an affine line of q points); the SRG counting identity gives mu=q(q-1). Even order forces q even, and thickness forces q>=4, so mu>=12. No thick case survives. This proves the claimed all-level removal of the dense exception.

Substitute s=D-1 and r=(p-2D)/3 in 4r<=s^2 to obtain 3D^2+2D+3>=4p. Since D=3a-p is positive and 5 mod6, ma=2a>=2(p+D_0)/3. Combine m>=3 and nondeficient cases to prove (1). The asymptotic follows by solving the quadratic; the m>=3 bound is strictly larger for sufficiently large p.

## 5. Exact near-balanced family

Let the product atom Delta=K_(m_1) x K_(m_2), a=m_1 m_2, r=(m_1-1)(m_2-1). It is connected and vertex/arc-transitive (independent coordinate permutations; common neighbor exists for any two vertices). Set H=K_(2,2). As proved by A124, H[Delta] has degree p=3a-S+1 and connectivity 2a, and at most two edge orbits. This gives the upper witness. The prime 157 is not in this family: (3m_1-1)(3m_2-1)=3*157-2=469=7*67, whereas both factors must be 5 mod6 and >=11.

For D=S-1, D=5 mod6 and

    (3D^2+2D+3)-4p = 3(m_1-m_2)^2,
    (3(D-6)^2+2(D-6)+3)-4p = 3[(m_1-m_2)^2-12S+44].

The first is nonnegative, the second is strictly negative by hypothesis. D>=11 and the quadratic is increasing for D>0, so D_0=D. Also a>=3S-6: equivalently (m_1-3)(m_2-3)>=3, automatic for even m_i>=4 and S divisible by6 (only the pair (4,4) fails, and it has S=8). Hence 2a<=3(p+1)/4, and (1) gives f(p)>=2a, proving equality.

The accompanying [exact Python enumerator](../sims/nearbalanced_prime43.py) produces all such pairs with p<=10^6 and verifies every arithmetic substitution, optionally emitting their JSON table. To see the finite enumeration is exhaustive, use symmetry m_1<=m_2, so 3m_1^2-2m_1+1<=p. For fixed m_1, the bound p<=L gives m_2<=(L+m_1-1)/(3m_1-1); the near-balanced inequality is (m_2-m_1-6)^2<24m_1-8, supplying another explicit bound. Enumerate even m_i in these ranges and sieve primes up to L. The 1023 values are all distinct, with 11 overlaps with the previous 46-case table. Counts at L=10^3,10^4,10^5,10^6 are 12,50,226,1023. This is not a finite graph census: every returned prime has the explicit upper graph and the all-level theoretical lower bound.

## 6. Square-grid equality characterization

Let h be as in the theorem. Take m_1=m_2=h+1. The near-balanced criterion holds and f(p)=2(h+1)^2. The m>=3 branch has strictly larger connectivity because

    3(p+1)/4 - 2(h+1)^2 = (h^2-4h+1)/4 > 0.

Any minimizer thus has m=2, a=(h+1)^2, r=h^2, s=2h and 4r=s^2. Necessarily mu=2 since mu>=4 gives the strict inequality 4r<=s(s-1)<s^2. If there is one local orbit, F is SRG and lambda=h-1 is even; the parity argument in Section 3 applies verbatim (it needs only s and lambda even, rank three, mu=2). Each local graph is therefore two cliques of size h.

If there are two local orbits, the diagonal case in Section 2 yields strict 4r<s^2, so C must be off-diagonal and b_1=b_2=h by equality in the product and arithmetic-mean bounds. Each y in B_1 has exactly h F-neighbors in N_Delta(x), all sending type-2 arcs into y; these exhaust its incoming type-2 degree. Thus all arcs into y from N_F(x) are type 1, and symmetrically all into B_2 from N_F(x) are type 2. Every y has exactly 2h-1-h=h-1 neighbors within N_F(x). If the two orbitals are self-paired under reversal, there can be no edge between B_1 and B_2 (its endpoint types would differ), so the local graph again consists of two h-cliques. If they are paired with each other, there can be no edge within either class; orient F by the first orbital. Then x->y for y in B_1 and z->x for z in B_2, and every local edge between y,z is z->y. Such an edge exists because h-1>0. At z, both x and y belong to its first local orbit, where there cannot be an internal edge, contradicting x->y. This rules out the paired alternative.

It remains to identify F from the two-clique local structure, without a rank-three classification. Its maximal cliques (lines) each have h+1 points, each point is on exactly two, and each edge is on exactly one. Form the simple graph B whose vertices are lines and whose edges are points of F, joining the two lines through the point. B is connected and (h+1)-regular; it is triangle-free because a triangle of lines would give three pairwise adjacent points of F not on one line. F is the line graph of B. For any two disjoint edges of B, exactly two edges run between their endpoints (these are the two common neighbors in F). Triangle-freeness makes these two cross edges a perfect matching. In particular every path u-v-w-x of four distinct vertices closes by the edge ux. Hence B has diameter at most two. Fix u. Every w outside N_B(u) other than u shares some neighbor x with u; the path v-u-x-w for any other v in N_B(u) forces vw. Thus all w outside N_B(u) have the same neighborhood N_B(u); no edges can lie inside either part by triangle-freeness. B is complete bipartite, with each part h+1 by regularity. Its line graph F is the square lattice graph, so Delta is its categorical-product complement.

The degree-two H in the module theorem is a cycle of length n>=4 (noncomplete), proving necessity of the stated minimizers. Conversely for every such n, C_n[Delta] has degree p and connectivity 2a: deletion of fewer than two full fibers leaves a connected path or cycle of occupied fibers, and all its complete joins connect the remaining graph; two separated empty fibers disconnect it. Natural product automorphisms give at most two edge orbits. This proves the complete equality characterization.

## 7. Scope

The new lower bound is unconditional as a mathematical theorem with an explicit CFSG-dependent established classification input, pending independent exact-pin review here. The parity and two-orbit equality arguments are new elementary reductions. No claim is made to classify arbitrary strongly regular graphs with mu=2, or to settle all prime minima. The 1023 cases are exact consequences of the new parameter theorem, not heuristic arithmetic predictions. The original source's distinct shape-(L) equality and Mader-equality counts are unchanged.
