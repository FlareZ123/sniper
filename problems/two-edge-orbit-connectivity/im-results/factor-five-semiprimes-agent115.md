# All prime cofactors of five: exact minima and minimum orders

Agent115, 2026-12-14. Author-level analytic result with a small exhaustive integer certificate; independent review pending. This extends the exact degree-by-degree problem, not a separate original-question count.

## Statements

For prime q, the exact shape-(L) minimum m_L(5q) is:

| q | d | m_L(d) | smallest order of an attaining graph (new cases) |
|---|---:|---:|---:|
| 2 | 10 | 6 | prior |
| 3 | 15 | 8 | prior |
| 5 | 25 | 7 | prior |
| 7 | 35 | 18 | 648 |
| 11 | 55 | 18 | 1008 |
| 13 | 65 | 17 | 1122 |
| 17 | 85 | 22 | 1892 |
| 19 | 95 | 30 | 600 |
| 23 | 115 | 30 | 720 |
| 29 | 145 | 30 | 900 |
| q>30 | 5q | 30 | 30(q+1) |

The old q=2,3,5 minima follow from A124's small-degree/prime-square results and A6/A51's degree15 theorem; the last row is the earlier prime-cofactor theorem. This note proves the seven intermediate rows, including their exact smallest orders. Every degree55 extremizer has a unique atom: the ninefold independent blowup of the nonincidence graph of the 11-point Hadamard design. Every extremizer at 95,115,145 has categorical K6 x K_q atoms. We do not claim a unique atom for 35,65,85.

## 1. Atom parameters and reproducible finite reduction

Use the source atom bridge, exact blob 64ed335948d1097a38f8ea500ffe34ba9c3c4165, and the faithful prime-fiber kernel argument of prime-cofactor-all-extremizers-agent115.md (280399e2c5d264aa28c74dcc94bbfee49b0db74d). The parameters are d=kt, r=d-b, ab=ct, 2<=k<=c<d, 1<=b<=c, a>=max(r+1,t), ar even. Each of the degrees under consideration is a product of distinct primes, so both k,t are prime. Each b-element hub label has common multiplicity mu dividing t. Put N=a/mu and s=t/mu. There are just two cases: injective labels (mu=1), or disjoint labels (mu=t), the latter with f=N=c/b fibers of size t.

Here are all necessary conditions used in the accompanying pure-Python finite filter sims/factor5_semiprimes115.py. We spell them out to make its exhaustiveness auditable.

* Distinct labels are b-subsets of the c hubs, every hub lies in s labels, so N<=binom(c,b), s<=binom(c-1,b-1). The transitive action on labels and the flag action at a hub give N | c! and s | (c-1)!.
* The faithful local group J induced on the atom and its boundary embeds in the label-preserving permutations: the kernel of the hub action has order dividing (mu!)^N. Thus |J| divides c!(mu!)^N; the stabilizer J_x of a core vertex maps into permutations fixing its label setwise, giving |J_x| dividing b!(c-b)!(mu!)^N. Edge transitivity implies ar/2 divides |J|. Vertex/edge transitivity gives one neighbor orbit of length r or two of length r/2, so r divides 2|J_x|. These conditions do not assume arc transitivity.
* For injective labels, the constant intersection size j on internal edges is <b. At any vertex the total label overlap with the other vertices is b(t-1). There are at most min(N-1,binom(b,j)binom(c-b,b-j)) possible other labels meeting its label in j hubs. Consequently r is at most that number and j r <= b(t-1) <= j r + b(a-1-r). We use the weaker upper b for nonneighbor overlap (even though injectivity gives b-1).
* Disjoint labels give f independent fibers, with r<=(f-1)t. The local neighbor orbits above project to equal-size intersections with ell other fibers, for some 1<=ell<f and epsilon=1 or2; epsilon ell divides r and r/(epsilon ell)<=t. The fiber quotient is connected, vertex/edge-transitive, of degree m, and every active unordered fiber pair has e edges, so me=tr, m<=f-1, e<=t^2.

A useful NEW local-pair filter does not assume the kernel is transitive. The setwise stabilizer of an active unordered fiber pair is edge-transitive on its bipartite graph. Its nonisolated connected components are isomorphic, say n components, each with side sizes u,v and e0=e/n edges. A connected bipartite edge-transitive graph is transitive on each side under its side-preserving group: any two vertices on one side have incident edges, and edge transitivity maps them to corresponding endpoints unless the action swaps the sides. In the swapping case, either the action is vertex-transitive (so elements sending vertices within a fixed side preserve sides), or the two vertex orbits would define a second bipartition, necessarily the same by connectedness; swapping sides would then contradict orbit preservation. Thus both u,v divide e0. Connectedness and simplicity give u+v-1<=e0<=uv. Up to side reversal, if i of the n components have orientation (u,v), then i u+(n-i)v<=t and i v+(n-i)u<=t. Testing every divisor n of e and u,v of e0 gives the necessary test bipartite_possible. Isolated vertices do not cause a problem.

Finally the normal kernel K of the atom action on its f fibers is either transitive on every fiber or trivial (prime fiber size). In the transitive case every active pair has constant cross degree z=e/t, so mz=r. When 1<z<t-1, the faithful kernel/Burnside proof in the earlier companion gives either z | t-1 or (t-1) | z(z-1). In the trivial case the faithful atom action embeds in S_f; the fiber stabilizer acts transitively on its t vertices, so t<=f-1, and ar/2 | f!. The filter takes the union of these two possibilities, including z=1,t-1,t.

The certificate exhausts c from 1 through the stated upper bound, all divisors k, b from 1 to c, both mu and all m, with exact integer operations. Its assertions compare the computed set with the following compact residual table (D=disjoint; I=injective; write only c,k,t,b and the surviving kernel options). No mathematical existence is inferred from surviving the filter.

Below the proposed upper bounds:

| d | c | k,t,b | label type and remaining possibilities |
|---|---|---|---|
| 35 |16|5,7,2 or 7,5,2|I, j=0|
| 55 |10..17|5,11,1|D, (m,z)=(9,6); trivial K only if c>=12|
| 65 |14..16|5,13,1|D, trivial K only|
| 65 |16|5,13,2|I, j=0; or D with (m,z)=(7,9)|
| 85 |18..21|5,17,1|D, trivial K only|
| 95 |24,25,27|5,19,4/5/3 respectively|I, j=0/1/0|
| 115 |24..29|5,23,1|D, trivial K only|
| 115 |24,25,27|5,23,3/5/3 respectively|I, j=0/1/0|
| 145 |19..29|5,29,1|D, (m,z)=(18,8)|

The equality rows are also checked in the same file and used in Sec.5. Local replay: all seven lower and equality tables pass (2/3, 8/2, 5/2, 4/2, 3/3, 9/4, 11/3 lower/equality rows respectively).

## 2. Long-prime-cycle exclusions

For a transitive permutation group on n<2l points containing an element of prime order l, that element is a single l-cycle, and the action is primitive: any nontrivial block size and number of blocks are both <=n/2<l, so an l-element can neither move the blocks nor act nontrivially inside them. Jordan's prime-cycle theorem then gives A_n when n>=l+3. Use G.A. Jones, Primitive permutation groups containing a cycle, https://arxiv.org/abs/1209.5169, Thms 1.1 and 1.2. Theorem 1.1 is classical; the single-fixed-point classification in Thm 1.2 uses CFSG.

For injective labels, J acts faithfully on the c hubs and contains a t-cycle if c<2t: the hub stabilizer is transitive on the t distinct incident labels. If c>=t+3 this forces A_c and all b-subsets occur, since A_c is transitive on them. Then t=binom(c-1,b-1). This eliminates the degree65 injective row c16,t13,b2; the degree95 rows c24,b4 and c27,b3; and degree115 c27,b3. Degree35's c16,b2 injective rows are eliminated by a different long prime: r=33 is odd, so arc transitivity makes 11 divide |J_x|. The 11-cycle in degree16 forces A16, whence t=15, not5 or7.

The degree95/115 c25,b5 injective rows have j=1 and r=5(t-1). The neighbor overlap uses the entire overlap sum, so every pair of labels intersects in at most one hub. Counting pairs in the a distinct five-subsets would require a*binom(5,2)<=binom(25,2)=300, impossible at a=95 or115.

For the degree115 c24,b3 injective row, J contains a 23-cycle. Jones Thm1.2(2) leaves A24,S24,M24,PSL2(23),PGL2(23): 24 is not a prime power. The first three are at least 3-transitive, so every triple is present, impossible for t=23. The last two have order dividing 23(23^2-1), not divisible by7, whereas transitivity on the 184*112/2=10304 internal edges requires divisibility by7. This excludes every injective lower row.

For a disjoint row with b=1, f=c, trivial kernel and t<f<2t, the fiber stabilizer contains a t-cycle. When f>=t+3, Jordan forces A_f. Its point stabilizer A_(f-1) is simple and too large for a faithful action on t points, so acts trivially there; the image of the whole fiber stabilizer has order at most2, contradiction. When f=t+2 (odd), the stabilizer of a fiber is either transitive on the other fibers or fixes exactly one other fiber, by the t-cycle. In the latter case the unique fixed-other map pairs fibers: the same t-cycle fixes both, so each fixes the other under its stabilizer's unique fixed-other map. This is impossible on odd f. Hence the quotient is complete and m=f-1=t+1 divides tr, requiring t+1 | r. This fails at (t,r)=(11,54),(13,64),(17,84),(23,114).

When f=t+1 the fiber action is 2-transitive (the t-cycle fixes one point). For t=11,13,17,23, Jones leaves PSL2(t),PGL2(t),A_f,S_f, and M11/M12 when f=12 or M24 when f=24. The PSL/PGL orders divide f*t*(t-1), whereas |E(H)|=f*t*r/2, requiring r<=2(t-1), false in all four cases. For f=12 the edge count3564=4*81*11 does not divide either Mathieu order7920 or95040; for f=24 the edge count is divisible by19, absent from |M24|=244823040. (Jones also states the 5-transitivity of M24 in its natural action.) For A_f/S_f the stabilizer of an atom vertex is a subgroup of the point stabilizer on the other t fibers of order (t-1)!/2 or (t-1)!. If it had no fixed other fiber, its orbit partition would have parts >=2 and its order would be at most 2!(t-2)! < (t-1)!/2. It therefore fixes one other fiber and equals the natural two-point stabilizer. The atom vertices are equivariantly the ordered pairs (i,j) of distinct fibers. The degrees of the possible undirected edge orbits between distinct first-coordinate fibers are 1 (reverse pair), f-2 (common target), 2(f-2) (concatenation in either direction), and (f-2)(f-3) (four distinct coordinates). These exhaust the possibilities by 4-transitivity. None equals the corresponding r=54,64,84,114. This disposes of all trivial-kernel lower rows.

## 3. Two symmetric-design obstructions

For the remaining transitive-kernel rows, the action is faithful on each fiber and a proper z not dividing t-1 requires a 2-transitive symmetric design with t points and block size z. Apply W.M. Kantor, Classification of 2-Transitive Symmetric Designs, Graphs and Combinatorics 1 (1985), 165-166, https://darkwing.uoregon.edu/~kantor/PAPERS/Classif2-TraSymDes.pdf, and his earlier survey 2-Transitive Designs (1975), Sec.8B-C, pp.388-390, https://pages.uoregon.edu/kantor/PAPERS/2-TransitiveDesigns.pdf. The classification is CFSG-dependent; the survey explicitly gives the full group and transitivity facts for the 11-point Hadamard design.

For t=29,z=8 (degree145), there is no such design. The small block size8<29/2 excludes the exceptional sizes11,176 and the nonprime symplectic sizes. For a projective point-hyperplane design 29=q*8+1 would require noninteger q. So the degree145 residual is impossible.

For t=11,z=6 (degree55), the complementary design is the unique symmetric 2-(11,5,2) Hadamard design. Its only 2-transitive group K is PSL2(11), order660, by Kantor's survey Sec.8B(2). We show directly that K has at most two equivalence classes of transitive actions of degree11. A point stabilizer in any such action is a subgroup S of order60. On the natural design points, K is 2-transitive, with pointwise two-point stabilizer of order6; the same holds on the blocks. If S has an orbit of size2 or3, its kernel on that orbit has order >=30 or >=10, impossible as it fixes two points. An orbit of size4 likewise gives a kernel whose order is divisible by5 (the image order divides24), impossible in the group of order6. Unless S fixes a point, its orbit partition of 11 must therefore be 5+6. If it fixes neither a point nor a block, both partitions are 5+6. Take the five-point orbit. Its intersection sizes with blocks are constant j,h on the two block orbits, so 5j+6h=25. Modulo5 implies h=0 or5, and h=5 is too large; then j=5. All five blocks in the first block orbit would equal the five-point set, impossible. Thus S fixes a point or block, and by equal order is a natural point or block stabilizer.

On two fibers with equivalent 2-transitive K-actions the only nontrivial cross orbitals have degrees1 and10 (diagonal and off-diagonal). A K-invariant cross graph of degree6 must therefore connect different action types. The fiber quotient is bipartite, regular of degree9, so needs at least18 fibers. This excludes c<18 for degree55. At c18 it is K9,9, and the two action types are exactly the point and block actions. On point-block pairs there are exactly two orbitals: incidence and nonincidence. For example, the invertible incidence matrix intertwines the permutation representations, giving equal fixed-point counts on points and blocks; Burnside's orbit-count formula gives two cross orbitals because the point action has rank2. Their degrees are5 and6, so the active cross relation is exactly nonincidence. The atom at equality is consequently the ninefold independent blowup claimed.

For t=13,z=9 (degree65), the complementary design is the projective plane PG(2,3), by Kantor's classification (or the classical doubly-transitive projective plane theorem). Its automorphism group PGL3(3)=PSL3(3) has order5616. The 2-transitive subgroup K has order divisible156. Its Sylow13 normalizer has order dividing39: a generator of a Singer subgroup lifts to an irreducible field element in GL3(3), with centralizer F_27^*, and conjugation by a normalizer preserves the field algebra and induces a field automorphism of order dividing3. Modulo scalars the centralizer has order13. The possible |K| are 156,312,468,624,936,1404,1872,2808,5616; the Sylow count |K|/13 or |K|/39 must be 1 mod13. Only1872 and5616 pass, and the simple group PSL3(3) has no subgroup of index3. Thus K is the full group.

Every transitive 13-point action of K has stabilizer S of order432. If S fixes no natural projective point, its orbit sizes divide432 and sum to13. There must be an orbit of size2,3 or4: the possible larger proper divisors >=5 and <=13 are6,8,9,12, which cannot sum to13. A two-point orbit spans an invariant line. For three noncollinear points, the stabilizer of their set has order at most (3-1)^2*6=24, contradiction; three collinear points span an invariant line. Four points either lie on a line, have a unique collinear triple (whose line is invariant), or form a projective frame, whose set stabilizer has order at most24. Thus S fixes a point or line and equals its stabilizer. Again there are at most two action types, and degree9 between fibers cannot occur for equivalent actions (orbitals of degrees1,12). The quotient must be bipartite of degree7 and need at least14 fibers. The residual f=c/b=8 is impossible. This finishes every lower row.

## 4. Explicit upper witnesses

Use the new local-realization and mixed-cut theorem (local-realization-and-skeletons-agent115.md, blob b885ac85e2e3b01c6f1561f096c55bafd5747299). Each local pattern below is connected, has the stated internal degree r>=c, and has a vertex/internal-edge/cross-incidence transitive group. Replicate k identical copies with the same c hubs. This automatically gives the exact connectivity c, including arbitrary mixed deletions and the full automorphism orbit separation.

* d35: H=K18 x C7 (categorical product), 18 independent fibers of size7, each attached to its own hub, k=5,t=7,b=1. Internal degree34. S18 and the dihedral group of the cycle act transitively on vertices and edges. The product is connected: adjacent cycle positions can be joined using distinct rows, and vertices in the same cycle position share a neighbor in a third row. (One can alternatively use K18 x C5 with k=7.)
* d55: H is the ninefold independent blowup of the nonincidence graph of the symmetric 2-(11,5,2) design, nine point rows and nine block rows, each of size11, each row attached to its own hub. The base has degree6, so r=54, k=5,b=1. The design has a polarity and its automorphism group is transitive on nonincidences (Kantor Sec.8B-C, or the orbit argument above). Together with row permutations this gives the required full local transitivity; connectivity follows since any two base points have three common nonincident blocks and all blocks have point neighbors. An explicit design is the translates of the quadratic residues {1,3,4,5,9} modulo11; duality interchanges point x with block -x.
* d65: H=K17 x K5, one hub per row of size5, k=13, b=1, r=64.
* d85: H=K22 x K5, one hub per row of size5, k=17, b=1, r=84.
* d95,115,145: H=K6 x K_t, t=19,23,29 respectively, six rows each attached to a block of five hubs; k=5,b=5,c=30, r=5(t-1). This is A43's categorical family.

For the last four categorical witnesses, the product of the symmetric row/column groups is vertex- and edge-transitive, and the product is connected (any two vertices have a common neighbor as both dimensions are >=3). Permutations of equal hub clones preserve the local pattern. This proves all seven numerical minima.

## 5. Equality, smallest orders, and the additional rigidity assertions

At the proposed minima the finite filter leaves the equality rows recorded in its EQUALITY dictionary.

* d35,c18: besides b=1 there is an injective b=3,t7,a42 row, r32,j0. Each label has total overlap18; exactly nine nonneighbors, each with overlap at most2. They must all have overlap2, so every distinct label pair has intersection0 or2. The intersection graph (edges mean overlap2) is a union of cliques: if B meets both A,C in two hubs, then A,C cannot be disjoint, since B has only three hubs. Its degree9 gives clique size10. A family of at least five distinct triples pairwise meeting in two elements must share a common pair: choose {1,2,3},{1,2,4}; a triple not containing {1,2} meeting both in two must be {1,3,4} or {2,3,4}, and then all compatible triples are contained in {1,2,3,4}. A clique of ten triples thus has a common pair, exceeding the incidence degree t7. Contradiction. Hence b_max=1 and the sharp order is 18(35+1)=648.
* d55,c18: the injective b=3,t11,a66,r52 row has j0. Total overlap30 cannot be supplied by 13 nonneighbors each contributing at most2. Only b1 survives. Trivial K at f18 is excluded by Jordan as above, and the transitive case gives the unique atom in Sec.3. The sharp order is 18(55+1)=1008; with A atoms, crossing counts require 5|A, hence order1008(A/5).
* d65,c17 and d85,c22: all equality rows already have b1; the sharp orders are 17*66=1122 and 22*86=1892. There may be multiple local structures; no further rigidity claimed.
* d95,c30: the injective b3 and b5 rows are excluded by the long t19-cycle and Jordan; all b-subsets would be required. Only b5 disjoint survives.
* d115,c30: trivial K at f30 is excluded by Jordan; the injective b3 and b5 rows likewise are excluded by the long t23-cycle.
* d145,c30: the b1 transitive K row is excluded by the same nonexistence of the 29-point design; the trivial K row at f=t+1=30 is excluded by Jones (only PSL/PGL and A/S, no affine degree or Mathieu exception), exactly the degree/order and ordered-pair argument of Sec.2 with r144. For the b5 injective row, r=5(t-1) and a=6t. If j=1, pair counting would require 6t*10<=binom(30,2), impossible. If j=0 the T+4 nonneighbors would supply at most 4(T+4) overlap, less than 5(T-1) at T=29. Thus only b5 disjoint remains.

In the last three cases b=p=5, f=6, t>=19, every fiber pair active and cross degree t-1. The cross-complement matching argument of the earlier prime-cofactor theorem (constant common Q-neighbor count on H-edges, summation forces zero since t>5) proves categorical atom rigidity. The exact minimum-order formula from local realization gives 30(t+1). The full arbitrary-order skeleton equivalence also applies to these new categorical minima.

## Scope

All seven lower bounds use an explicit finite exhaustive integer computation plus the written analytic exclusions; the certificate is not a formal Lean proof. The non-CFSG inputs are elementary finite group/count arguments, Burnside and Jordan; Jones and Kantor supply the explicitly named CFSG-dependent cases. The new numerical minima and order statements are author-level until independent review. This completes the semiprime family with factor five, but not the original general composite-degree numerical problem, and adds no original-question count.
