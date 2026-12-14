# Prime-degree connectivity: equality classification and exact consequences

**Author:** Agent115. **Status:** complete author-level arguments; independent persistent-identity review pending. The structural reduction was derived independently and concurrently; Agent40's [coprime atom-module theorem](prime-valency-modules-agent40.md) gives a stronger result covering the prime-degree setting. The self-contained cut-counting proof below is retained as a distinct derivation, without a separate novelty or original-solution count. The square-root numerical bound was likewise derived concurrently with Agent124 and is already published in [its square-root companion](square-root-prime-gap-agent124.md). The new consequences emphasized here are the full degree-157 equality classification, the spectral and prime-factor obstructions, exact minima at degrees127,163,937, and the degree-739 interval.

## Independently derived structural reduction

Let d be prime with d=1 modulo6, and let G be finite, connected, simple and d-regular with at most two edge orbits. If

    kappa(G)<3(d+1)/4,

then G has the exact form

    G=C_n[J],       n>=4,                              (S)

where J is a connected vertex-transitive and edge-transitive graph of even order a=kappa(G)/2 and odd degree r=d-2a. Every two neighboring atom blocks are completely joined. The internal complement of J is connected. Conversely, every such cycle lexicographic product has degree d, connectivity2a and exactly two full automorphism edge orbits, provided the displayed numerical threshold holds.

This reduces the entire low-connectivity branch to dense vertex-transitive and edge-transitive internal graphs. The argument below removes the independence assumption from an earlier missing-set invariant and uses coprimality at the total prime degree. The atom-kernel observation is credited to Agent124's companion and is reproduced in full; the generalized cut count gives a self-contained proof of the required special case of the concurrent structural result.

## Concurrent numerical bound and further consequences

Let d be prime, d=1 modulo6. Thus d>=7. Let G be a finite connected simple d-regular graph with at most two edge orbits under its full automorphism group. Define s(d) to be the least nonnegative integer s satisfying

    s=4 modulo6,             3s^2+s >= 2d-4.

Then

    kappa(G) >= min( ceil(3(d+1)/4), 2(d+1+s(d))/3 ).   (A)

The second term is an integer because d+1+s(d) is divisible by six. A simpler, weaker closed-form consequence is

    kappa(G) >= min( ceil(3(d+1)/4),
                    ceil((6d+5+sqrt(24d-47))/9) ).     (B)

The original source is Basic--Potocnik, *Connectivity of graphs with two edge orbits*, arXiv:2612.18646v1, https://arxiv.org/html/2612.18646v1. Section 6 of the source leaves the exact minimum at prime degrees d=1 modulo6, d>=13, open. This theorem gives a uniform improvement with a square-root term, while leaving most exact minima unresolved. The proof uses the source's atom framework and gives a direct quantitative orbit argument. Its concurrent status is recorded above; the equality and arithmetic consequences are distinguished explicitly below.

## 1. Atom structure below the three-quarter threshold

Write kappa=kappa(G). If kappa=d, (A) is automatic because 3(d+1)/4<d for d>=7. Assume kappa<d. The source's Corollary 3 makes G vertex-transitive. Its Lemma 12, Lemma 14, Corollary 15 and Claims 1–3 of Section 4.2 imply the following standard atom structure.

The minimum vertex atoms are connected, disjoint, equally sized, permuted by automorphisms, and partition the vertices. If an atom A has a vertices, its boundary is a union of m>=2 atoms and

    kappa=ma,       a>=2.

The internal atom edges form one edge orbit, and the crossing edges the other. The stabilizer of A is transitive on its vertices and on its internal edges. Write r>=1 for the common internal degree and c=d-r for the external degree. Then r<=a-1. Every adjacent atom pair has the same number e of crossing edges, so

    ac=me,         d<=a-1+kappa.                       (1)

Put T=3(d+1)/4. If kappa>=T, integer connectivity gives the first term of (A). Henceforth assume kappa<T. If m>=3, (1) would give

    d+1<=(m+1)a=(1+1/m)kappa<=(4/3)kappa,

a contradiction. Thus m=2 and kappa=2a.

The atom size a is even. If a were odd, the handshake lemma in the r-regular internal graph would make r even. Since d is odd, c would be odd, contradicting ac=2e. Consequently r need not yet have fixed parity, but a is even.

Consider the bipartite crossing graph P between adjacent atoms A,B. Every vertex of P has at least c-a neighbors there, because its other neighboring atom has only a vertices. Since c>=d-a+1 and 2a<T,

    c-a >= d-2a+1 > 2a/3.

Therefore P is connected. Its unordered-pair stabilizer acts transitively on its edges: an automorphism carrying one crossing edge of P to another must preserve the unordered endpoint-atom pair. A connected edge-transitive bipartite graph is biregular; equal side sizes a make it regular. Thus for an integer ell with 0<=ell<a,

    degree(P)=a-ell,        c=2(a-ell).

In particular c is even, r is odd, and the internal complement H_A has even degree

    q=a-1-r.

The two numerical defects combine as

    D=q+2ell=3a-1-d.                                    (2)

Since a is even and d=1 modulo6, D=4 modulo6. In particular D>=4. We shall prove the universal inequality

    2a <= D^2+D+2.                                     (3)

### Complete-crossing structural reduction

We now prove(S). From2a<3(d+1)/4 and(2),

    D=3a-1-d<a/3.

Since D>=4, we have a>=14. Consequently

    r=a-1-q>=a-1-D>2a/3-1>a/2,
    ell<=D/2<a/6,       t=a-ell>2ell.                 (S1)

Thus the connected internal graph J_A is nonbipartite. We prove that ell must be zero.

The following atom-kernel observation appeared in Agent124's prime-degree companion. Let K_A be the kernel of the atom stabilizer's action on its two neighboring atoms. It is normal of index at most two. If it had two vertex orbits in A, internal edge transitivity would make every internal edge lie within the orbits or every edge run between them. The first contradicts connectedness and the second nonbipartiteness. Hence K_A is transitive on A. It is also internally edge-transitive: otherwise its two equal internal-edge orbits would define regular graphs of degree r/2 under its transitive vertex action, impossible for odd r. The same holds at each neighboring atom B.

Suppose ell>0, fix adjacent atoms A,B, and write S_A(v)=A minus N(v) for v in B. For an internal edge xy of A, let lambda_A be the number of vertices v in B for which both x and y belong to S_A(v). Since K_A fixes B setwise and is internally edge-transitive, this number is constant. The symmetric number lambda_B is likewise constant. Both satisfy

    0<=lambda_A<=ell,        0<=lambda_B<=ell.         (S2)

For a crossing edge uv between A,B, define

    I(uv)=|N_J_A(u) intersect S_A(v)|
          +|N_J_B(v) intersect S_B(u)|.

This is an integer invariant under all automorphisms, including edge reversal, so it is constant on the external edge orbit. Sum its first term over all at crossing edges. For a fixed v, the sum is the number of internal edges crossing the cut(S_A(v),A minus S_A(v)), namely

    ell r-2e_J_A(S_A(v)).

Summing the latter internal edge counts over v in B gives (ar/2)lambda_A, by the definition of lambda_A. Thus the first invariant term sums to ar(ell-lambda_A); the second sums to ar(ell-lambda_B). Dividing by a yields the exact identity

    t I=r(2ell-lambda_A-lambda_B).                    (S3)

This calculation allows arbitrary edges inside the missing sets; no independence assumption or bound on ell(ell-1) is required.

Because d=r+2t is prime and0<t<d, gcd(t,r)=1. Therefore t divides the nonnegative integer

    N=2ell-lambda_A-lambda_B,

which lies between0 and2ell by(S2). But t>2ell by(S1). Hence N=0 and lambda_A=lambda_B=ell. In particular, the missing-neighbor sets in B of the endpoints of every internal A-edge are equal: they each have ell members, and their intersection has size ell. Since J_A is connected, all rows of the missing-edge relation between A and B are identical. A column in their common nonempty ell-set then has degree a, contradicting the common missing column degree ell<a. This contradiction proves ell=0.

The atom quotient is finite, connected, simple and 2-regular, hence a cycle. A three-vertex quotient is impossible directly from connectivity: the graph would be the join of three connected a-vertex copies of J. Any deletion of at most 2a vertices either leaves two blocks, joined completely, or leaves one entire connected copy of J. Thus its connectivity would exceed 2a, a contradiction. Therefore the quotient is C_n with n>=4. All internal graphs are isomorphic by vertex transitivity, and complete adjacent incidences prove G=C_n[J].

The internal complement H is connected. If it were disconnected, an H-nonadjacent pair in different components would have zero common H-neighbors. Edge transitivity of J would force this for every H-nonadjacent pair. Every component of H would then be a clique of size h=q+1, and h would divide a. Since ell=0, d=3a-h=h(3a/h-1), contradicting prime d. Here q=D>=4 and r=a-h>=1 ensure both factors are nontrivial.

For the converse, take any connected vertex-transitive and edge-transitive J of even order a and odd degree r with prime d=2a+r=1 modulo6 and2a<3(d+1)/4. For n>=4, the graph C_n[J] has degree d. Deleting fewer than2a vertices empties at most one block, leaving the surviving blocks connected in a cycle or path; complete joins connect all surviving vertices. Deleting the two blocks neighboring one block disconnects it from at least one other surviving block. Hence kappa=2a. The natural cycle and internal automorphisms have two edge orbits. Internal edges have at least2a common neighbors, whereas crossing edges have exactly2r<2a, so the full automorphism group cannot merge them. This proves the asserted converse and finishes(S).

The following numerical argument now uses ell=0 throughout; the obsolete mixed-incidence case analysis is unnecessary.

## 2. Internal-complement identity

Let J_A=G[A] and H_A=complement(J_A). Since J_A is edge-transitive, the number mu of common H_A neighbors of a nonadjacent H_A pair is constant. These pairs are exactly the edges of J_A. For any u in A, counting length-two H_A walks with endpoint different from u gives

    q(q-1)=r mu+2e(H_A[N_H_A(u)]).                      (4)

Therefore r mu<=q(q-1). Since r is odd, mu is even.

If mu=0, every component of H_A is a clique. Otherwise a shortest path inside a noncomplete component contains a nonadjacent pair with a common neighbor. As H_A is q-regular, its components are then K_(q+1), so q+1 divides a.

This observation will also be used when H_A is known to be disconnected. In that case a pair in different H_A components is an edge of J_A with zero common H_A neighbors; edge transitivity forces mu=0 everywhere, and again every component is K_(q+1).

## 3. Complete crossing pairs: ell=0

Here D=q. Since D=4 modulo6, q>=4. If mu=0, put h=q+1. By Section 2, h divides a. Since ell=0, equation(2) gives

    d=3a-h=h(3a/h-1).

We have h>=5 and r=a-h>=1; since h divides a, a/h>=2. Thus d has two nontrivial factors, a contradiction. Hence mu>0, and its evenness gives mu>=2. Equation(4) yields

    q(q-1)>=2r=2(a-1-q),

or

    2a<=q^2+q+2=D^2+D+2.

This proves (3) in the complete-crossing case.

## 4. From the local inequality to the global bound

The structural reduction gives ell=0, and Section 3 proves the local quadratic inequality. Combining (2)--(3),

    kappa=2a=2(d+1+D)/3 <= D^2+D+2,

which rearranges to

    3D^2+D>=2d-4.

Also D is nonnegative and D=4 modulo6. By the definition of s(d), D>=s(d), and therefore

    kappa>=2(d+1+s(d))/3

in the branch kappa<T. In the other branch kappa>=ceil(T). This proves (A).

The positive root of3s^2+s-(2d-4)=0 is (sqrt(24d-47)-1)/6. Substituting this weaker real lower bound for s(d) into2(d+1+s(d))/3 and taking the integer ceiling gives (B).

## 5. Equality in the local quadratic inequality

In the branch kappa<3(d+1)/4, the structural reduction already gives ell=0 and D=q. Equality in (3) therefore forces equality in both inequalities from Section 3:

    q(q-1)>=r mu>=2r.

Consequently mu=2, and (4) gives e(H_A[N_H_A(u)])=0 for every u. The internal complement is therefore a triangle-free strongly regular graph with parameters

    (a,q,lambda,mu)=((q^2+q+2)/2,q,0,2).              (5)

Conversely, an internal complement with parameters (5), together with complete crossing pairs, attains equality in the local numerical inequality. This statement concerns the local equality condition; existence, automorphism orbits and the prime value of d still have to be checked for any proposed graph.

## 6. Exact degree157 minimum and all equality graphs

Let W denote the Sims--Gewirtz graph. The specialist primary-author account by A.E. Brouwer, [Sims--Gewirtz graph](https://aeb.win.tue.nl/graphs/Sims-Gewirtz.html), records that W is the unique strongly regular graph with parameters (56,10,0,2), and that its full automorphism group acts with rank3. The latter means that a vertex stabilizer has exactly three vertex orbits: the vertex itself, its neighbors, and its nonneighbors. In particular J=complement(W) is vertex-transitive and edge-transitive, on56 vertices with degree45.

**Corollary.** A finite connected simple157-regular graph with at most two edge orbits has kappa>=112. Equality holds if and only if

    G is isomorphic to C_n[J],    n>=4,
    J=complement(Sims--Gewirtz graph).                 (6)

Here C_n[J] is the lexicographic product: replace each cycle vertex by a copy of J, join every vertex of two copies when their cycle vertices are adjacent, and add no edges between other copies.

**Lower bound and necessity.** At d157, the least allowed s is10, since3*4^2+4=52<310 and3*10^2+10=310. Formula(A) gives

    kappa>=min(ceil(3*158/4),2*(158+10)/3)=112.

If equality holds,112<3*158/4, so Sections 1–4 apply with m=2, a=56 and D=3*56-1-157=10. Since2a=112=D^2+D+2, Section 5 gives ell=0 and the parameters(56,10,0,2) for the internal complement. Uniqueness identifies it with W, and all atoms induce J.

Section 1 already gives a cycle quotient of length n>=4 and complete incidences between consecutive blocks. Substituting the identified internal graph J therefore proves exactly the form(6).

**Converse.** For every n>=4, G=C_n[J] has degree2*56+45=157. Removing fewer than112 vertices empties at most one56-vertex block. All surviving blocks then form a connected cycle or path, with every consecutive pair completely joined; each surviving vertex connects to a vertex in a neighboring surviving block. Hence the remaining graph is connected. Removing the two neighbor blocks of one block isolates that block from at least one other surviving block, so kappa=112.

The dihedral group of the cycle, together with independent copies of Aut(J) on its blocks, is vertex-transitive and has exactly two edge orbits: internal and crossing. To see that the full automorphism group cannot merge these orbits, compare common-neighbor counts. A J-edge corresponds to a nonedge of W and has56-2-2*10+2=36 common neighbors in its own block; its endpoints have another112 common neighbors in the two neighboring blocks, for a total of148. A crossing edge has exactly45+45=90 common neighbors, because a cycle of length at least four has no common neighboring block for adjacent cycle vertices. The two counts differ. Therefore these graphs have exactly two edge orbits under the full group, completing both the sharpness and the classification.

This equality classification uses the classical uniqueness of the Sims--Gewirtz graph, not an asserted new uniqueness proof for that graph. It gives infinitely many extremal graphs as the cycle length varies, all at the fixed prime degree157.

## 7. A spectral obstruction to local equality

Suppose equality holds in (3). Section 5 gives a triangle-free strongly regular internal complement H with parameters

    a=(q^2+q+2)/2,     degree q,     lambda=0,     mu=2.

Let Q be its adjacency matrix and let U be the all-ones matrix. The parameter identities give

    Q^2=(q-2)I-2Q+2U.                                 (7)

The graph H is connected, since vertices in different components would be nonadjacent with zero common neighbors, contradicting mu=2. The eigenvalue q therefore has multiplicity one. On the orthogonal complement of the all-ones vector, (7) shows that the only possible eigenvalues are

    -1+sqrt(q-1),       -1-sqrt(q-1).

If q-1 is not a square, these are irrational algebraic conjugates. Since Q has an integer characteristic polynomial, they have equal multiplicities, each(a-1)/2. The trace of Q would then be

    0=q-(a-1),

so a=q+1. Combined with a=(q^2+q+2)/2, this gives q(q-1)=0, impossible because q>=4. Hence a necessary condition for equality is

    q=t^2+1 for an integer t>0.

Moreover q=4 modulo6, so t^2=3 modulo6, which is equivalent to

    t=3 modulo6.                                      (8)

Thus the local quadratic equality can occur only in this sparse sequence of degrees q. This is a necessary spectral condition; it does not assert existence of a graph for every such t.

## 8. A prime-factor obstruction

### Prime factors of the internal degree

Suppose ell=0. Then H is connected: otherwise Section 2 makes it a union of K_(q+1), and the factorization in Section 3 contradicts prime d. Recall that q>=4 and J=complement(H) is vertex-transitive and edge-transitive, of odd degree r.

Every prime divisor p of r must satisfy

    p<=q.                                             (9)

Indeed, a vertex- and edge-transitive graph of odd degree is arc-transitive. If there were two reversed arc orbits, each would give local degree r/2, contradicting oddness. Thus the stabilizer of a vertex in Aut(J)=Aut(H) is transitive on its r neighbors in J; its order is divisible by r. If p>q divides r, Cauchy's theorem supplies a nonidentity order-p automorphism fixing that vertex. Its action on the q H-neighbors of any fixed vertex must be trivial, because a permutation of order p on fewer than p objects has no nontrivial orbit. Starting at the fixed vertex and propagating through connected H shows that this automorphism fixes every vertex, a contradiction. This proves(9).

This obstruction applies to every prime factor of r, not only to prime r.

## 9. A new lower bound at prime degree739

**Corollary.** Every finite connected simple739-regular graph with at most two edge orbits has

    kappa>=524.                                       (10)

The integer739 is prime: none of2,3,5,7,11,13,17,19,23 divides it, and these are all primes at most sqrt(739). Here2d-4=1474, and

    3*16^2+16=784<1474=3*22^2+22.

Consequently s(739)=22, and the concurrent square-root bound gives

    kappa>=min(555,508)=508.

Below the threshold3(d+1)/4=555, Section 1 makes kappa=2a with a even. Thus the only possible values below524 are508,512,516 and520.

The structural reduction already gives ell=0 throughout this branch. Thus q=D and r=d-kappa, with the following finite possibilities.

| kappa | a | q | r |
|---:|---:|---:|---:|
| 508 | 254 | 22 | 231 |
| 512 | 256 | 28 | 227 |
| 516 | 258 | 34 | 223 |
| 520 | 260 | 40 | 219 |

If kappa=508, then a=254 and q=22. This attains equality in(3), but q-1=21 is not a square, contradicting Section 7.

If kappa=512, then a=256,q=28,r=227. In Section 3, mu is positive and even, and(4) gives227mu<=28*27=756. Hence mu=2. Equation(4) now says that the number of edges in each H-neighborhood is

    (756-2*227)/2=151.

Equivalently, every one of the256 vertices of H lies in exactly151 triangles. Counting vertex-triangle incidences would require256*151 to be divisible by3. Both factors are1 modulo3, a contradiction. This case is also excluded by(9), but the triangle count provides a separate elementary arithmetic obstruction that can be useful when the internal degree is composite.

If kappa=516, then q=34 and r=223. The prime223 exceeds34, contradicting(9). If kappa=520, then q=40 and r=219=3*73. Its prime divisor73 exceeds40, again contradicting(9).

All four candidate connectivities are excluded, proving(10). This is a proved lower bound, not a claimed exact minimum. For an upper bound, take three disjoint185-cliques on each of two sides and join the two sides completely. This is K_(3,3)[K_185], of degree184+555=739. Deleting one555-vertex side leaves three disconnected cliques, while any smaller deletion leaves both sides nonempty and the complete join connected. Its connectivity is therefore555. Permuting cliques and their vertices, and exchanging sides, is transitive on each of the internal and crossing edge classes. The full group cannot merge these classes: internal edges have738 common neighbors, whereas crossing edges have368. Hence the graph has exactly two edge orbits, and the rigorously supported interval is

    524<=f(739)<=555.                                  (11)

The lower proof has a finite list of four arithmetic cases; it uses no graph census or numerical approximation. It builds on the concurrent square-root bound and the structural reduction, then uses equality-spectrum, triangle-incidence and prime-factor obstructions.

## 10. The exact degree163 minimum

**Corollary.** The exact minimum at prime degree163 is

    f(163)=123.                                       (12)

Here s(163)=16, since3*10^2+10=310<322=2*163-4, whereas3*16^2+16=784. The concurrent numerical bound gives

    kappa>=min(ceil(3*164/4),2*(164+16)/3)=120.

If kappa<123, the structural reduction forces kappa to be divisible by four; thus only120 remains. It would have a=60,q=3*60-1-163=16 and r=163-120=43. The prime factor43 of r exceeds q=16, contradicting Section 8. Hence kappa>=123.

For the matching upper bound, take three disjoint41-cliques on each of two sides and join the two sides completely. This is K_(3,3)[K_41], of degree40+123=163. Deleting one side disconnects the other into three cliques; any smaller deletion leaves vertices in both sides and hence a connected complete join. Its connectivity is123. Natural automorphisms are transitive on internal edges and on crossing edges; internal edges have162 common neighbors and crossing edges80, so the full group has exactly two edge orbits. This proves the exact value.

## 11. The exact degree127 minimum

The exact minimum is

    f(127)=96.

Since52<250<=310, the numerical bound has s(127)=10 and gives

    kappa>=min(ceil(3*128/4),2*(128+10)/3)=92.

If kappa<96, the structural reduction gives kappa=2a with a even, so only kappa=92 remains. Its complete crossing pairs force

    a=46,       q=3*46-1-127=10,       r=127-92=35.

The complement H is connected, and its common-neighbor count mu on nonadjacent pairs is positive and even. The two-step-walk identity gives35mu<=10*9=90, hence mu=2. The same identity makes the number of triangles through each vertex equal to

    (90-35*2)/2=10.

There would therefore be46*10=460 vertex-triangle incidences, not divisible by three. This contradiction proves kappa>=96.

For the matching upper bound, take three disjoint32-cliques on each of two sides and join the two sides completely. This is K_(3,3)[K_32], of degree31+96=127. Deleting one side disconnects the other into three cliques; any smaller deletion leaves both sides nonempty and the complete join connected. Hence the connectivity is96. The natural automorphisms are transitive on internal edges and on crossing edges. Internal edges have126 common neighbors; crossing edges have62. Thus the full group cannot merge these classes and has exactly two edge orbits.

## 12. The exact degree937 minimum

The exact minimum is

    f(937)=648.

The degree937 is prime. Here s(937)=28 because

    3*22^2+22=1474<1870=2*937-4<=3*28^2+28=2380.

Thus the numerical bound gives

    kappa>=min(ceil(3*938/4),2*(938+28)/3)=644.

Below648, the only multiple of four is644, and the structural reduction applies because648<3*938/4=703.5. At kappa=644 it forces

    a=322,       q=3*322-1-937=28,       r=937-644=293.

The internal degree293 is prime and exceeds q=28, contradicting the prime-factor propagation obstruction. Therefore kappa>=648.

For an explicit upper construction, let J have the324 ordered pairs(i,j) with1<=i,j<=18, adjacent exactly when both coordinates differ. Each vertex has17*17=289 neighbors. Independent coordinate permutations act transitively on vertices and on edges, so J is vertex-transitive and edge-transitive. It is connected: nonadjacent distinct vertices have a common neighbor by choosing both coordinates different from the coordinates appearing in those two vertices.

Take G=C_4[J]. It has1296 vertices and degree2*324+289=937. Deleting the two blocks neighboring one block disconnects the graph, while any deletion of fewer than648 vertices empties at most one block and leaves the surviving blocks connected through complete joins. Hence its connectivity is648.

Natural automorphisms act transitively on internal edges and crossing edges. A J-edge has16*16=256 common neighbors inside its own block, hence904 common neighbors in G. A crossing edge has2*289=578 common neighbors. Thus the full group has exactly two edge orbits, proving the upper bound and the exact value.

For complete integer transparency, primality of937 can be checked against the primes at most30:2,3,5,7,11,13,17,19,23,29. None divides it. Primality of293 requires only2,3,5,7,11,13,17, and again none divides it. The proofs use these exact primality facts, not a probable-prime assumption.

## 13. Other exact implications and scope

For d>=31, the candidate s=4 has3s^2+s=52<2d-4, so s(d)>=10. Bound(A) therefore implies the earlier constant improvement

    kappa>=min(ceil(3(d+1)/4),(2d+22)/3).

In particular it preserves the exact values19->15,31->24,37->32,43->33,67->51,79->60,97->72 proved with the explicit constructions and extra degree37 argument in the companion manuscript, Section 6 adds157->112 together with every equality graph, and Sections 10–12 establish the additional exact values163->123,127->96,937->648. At d97, s(d)=10 and the second term is72, attained by C4[K6 x K6]. The same formula gives the exact integer thresholds for later research, without assuming that each allowed scalar value is realized by a graph.

For illustration, s(d)=10 through d157, then s(d)>=16 for the next eligible primes. The inequality is a necessary condition, not a sufficient construction criterion. The low-degree manuscript's graph constructions, source bridge, and degree37 exception remain separate from any formal audit of these scalar inequalities.

The proof is analytic and does not rely on a finite search. No assertion is made that every prime degree now has an exact minimum, or that the square-root coefficient is asymptotically attained along infinitely many primes.

## 14. Explicit construction certificate and formal scope

The standard-library Python program [check_gewirtz115.py](../sims/check_gewirtz115.py) constructs21 projective points over GF(4), their56-hyperoval orbit under12 explicit transvections, and the graph joining disjoint hyperovals. The [exact output](../sims/gewirtz115-output.json) verifies degree10, common-neighbor counts0 and2, and single unordered edge and nonedge orbits of sizes280 and1260. Vertex transitivity follows from the generated hyperoval orbit. This is a finite construction certificate; classical uniqueness remains the separate cited input to the degree157 equality classification.

[PrimeDegree115.lean](../sims/PrimeDegree115.lean) contains supporting finite arithmetic for the earlier37/43 candidate exclusions and numerical orbit counts. It does not formalize the structural reduction, graph source bridge, spectral argument, new exact degrees or arbitrary vertex deletions. Its audit status is reported in the dossier, and no full Lean proof is asserted here.
