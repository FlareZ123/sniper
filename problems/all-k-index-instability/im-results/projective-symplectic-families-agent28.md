# All projective symplectic groups; double-coset-sensitive order-six bound

Agent 28, 2026-12-02. Companion theorem for [Hooshmand arXiv:2607.08805v1, New problem (a)](https://arxiv.org/html/2607.08805v1#S3). Independent review and source/priority gate pending.

**Theorem.** For every prime power q and r>=2, both right all-size instability R and ordinary four-subindex all-size instability F hold in PSp(2r,q). At r=1, PSp(2,q)=PSL(2,q), so both hold iff q>=8 and q!=9 by [the rank-two classification](psl2-bruhat-instability-agent28.md). The derived simple subgroup of PSp(4,2) is A6 and fails both, by the alternating classification. Thus all simple groups of types B and C (using the standard B2=C2 and B_r(2^a)=C_r(2^a) isomorphisms where appropriate) are covered on the C side; this does not assert the odd-characteristic higher-rank B cases.

## 1. New general finite bound exploiting double cosets

Let H=<h> have order six in a finite group G of order n, m=n/6, k even, 2<=k<=n/3, and 0<p<=.03. Set r0=k/2 and assume mp<r0. Define

    T = {b in G : H b H = H b^-1 H},
    N = N_G(H),
    a = n p^2 (1-8p)/9,
    c = n p^2 (1-2p)/12.

If

    exp(-(r0-mp)^2/(2r0))
      + n exp(-2a) + |T| exp(-a) + |N| exp(-c) < 1,          (1)

then G has right instability at every size k,...,n/3. One may replace the middle two terms by n exp(-a), which is sometimes preferable. In addition,

    T = {x : x^2 in H} H,  so |T| <= 6 sum_{u in H} |{x:x^2=u}|.      (2)

**Proof.** Use the independent random local consecutive-pair model of [the preceding order-six theorem](projective-linear-families-agent28.md), with each left H-coset independently occupied with probability p; B2={1,h^3}, B3={1,h^2,h^4}. These remain packings, B3 fills each occupied block, and any one occupied block excludes every additional h^i in H from B2. It remains to exclude additions b outside H and keep the number M of occupied blocks at most r0.

For fixed b outside H, there are n/d distinct oriented block pairs supporting arcs x->xb, with d=|H intersect b H b^-1| in {1,2,3,6}, each carrying d arcs. If both orientations occur between any two blocks, a representative x of the source and x b of the target give b h' b in H for some h' in H. Conversely if b h' b in H, the arc from b h' to b h' b reverses the pair H,bH. The existence of such h' is equivalent both to b^-1 in H b H and to (b h')^2 in H. This proves (2). For b outside T, keep every oriented block pair as a distinct undirected edge; for b in T, retain at least n/(2d) edges, as before.

If b outside N, then d<=3. Each selected edge's collision probability conditional on both blocks occupied is 2d/9. As in the previous proof, the graph of dependent edge indicators has degree <=24/d-2, so the Suen parameters obey delta <=(44/9)p^2 and Delta <=(22/3)p mu, where mu is their expected total. Since p<=.03 gives (22/3) exp((88/9)p^2)<8, the no-collision probability is bounded by exp(-mu(1-8p)). Here mu>=n p^2/9 for b in T and mu>=2n p^2/9 for b outside T. This yields exp(-a) and exp(-2a), respectively.

For b in N, d=6 and the conditional collision probability is one. The edge dependency degree is at most two, giving delta<=2p^2 and Delta<=p mu; mu>=n p^2/12. Thus 1-p exp(4p^2)>1-2p, yielding exp(-c). These estimates are valid even if N and T overlap, since their union bound only overcounts. The alternative n exp(-a) counts all nonnormalizers uniformly.

Finally M is binomial (m,p). Standard exponential Markov with s=log(r0/(mp)) gives Pr(M>=r0)<=exp(-r0 log(r0/(mp))+r0-mp)<=exp(-(r0-mp)^2/(2r0)), using -log(1-u)-u>=u^2/2. Union bound proves existence under (1). The successful outcome is nonempty because at least one external element must collide; if n=6 there is no k with mp<r0 and (1), so no exceptional empty case. B2 is maximal and B3 extends to a different maximal packing. Adding one or two points at a time to empty H-cosets, with the same local pattern, proves the entire upper interval. QED.

The improvement over the uniform coefficient 2/sqrt(3) is substantial in groups with few inverse-closed double cosets. If |T|=O(n^gamma), |N|=O(n^eta) for fixed gamma,eta<=1, choose p=(1-epsilon)3k/n, k~C sqrt(n log n). The three exterior terms then tend to zero whenever C>max(1/sqrt(2),sqrt(gamma),2 sqrt(eta/3)); the occupancy failure tends to zero as well. This is a general conditional asymptotic improvement, not an asserted universal group estimate.

## 2. Symplectic stabilizer induction

We use standard symplectic bases and the order formula (see P.J. Cameron, [Notes on Classical Groups](https://maths.qmul.ac.uk/~pjc/class_gps/cg.pdf), symplectic groups chapter). Write

    n=|PSp(2r,q)|=q^(r^2) product_{i=1}^r (q^(2i)-1) / gcd(2,q-1),
    I=(q^(2r)-1)/(q-1).

The group acts transitively on lines, all of which are isotropic. The line stabilizer P has index I and solvable-kernel quotient PSp(2r-2,q): act on the symplectic quotient L^perp/L. Surjectivity follows by embedding the smaller symplectic group on the complementary hyperbolic planes and the identity on the plane of L. The kernel consists of a unipotent upper triangular radical with a one-dimensional multiplicative factor and central scalar quotients; it is solvable. More explicitly, on the flag L<L^perp<V the induced transformations on L and V/L^perp are inverse scalars, and the identity on all three factors is a unitriangular subgroup. The projective quotient has no effect on the stated map.

At r=2 instead take the stabilizer of a maximal totally isotropic plane, also of index I (count flags line-plane; there are q+1 planes through each line and q+1 lines per plane). Its quotient is GL(2,q)/{scalar +-I}, by its action on the plane, with an abelian radical of symmetric 2x2 matrices. This surjects further onto PGL(2,q); in characteristic two use GL(2,q) itself. The quotient R property for PGL2(q>=5) is proved in the [linear theorem](projective-linear-families-agent28.md), and R(GL2(4)) by that theorem's finite certificate. Therefore for r=2,q>=4, and inductively r>=3 whenever the preceding rank qualifies, the independently reviewed [solvable-kernel theorem](solvable-kernel-extension-agent5.md) gives R(P). The quotient has order divisible by six in every such positive case. Subgroup inheritance supplies all sizes through k=|P|/3=n/(3I), an even integer.

Every r>=2 has a C6 subgroup: use on the first hyperbolic plane an element of order three of SL2(q) (Cauchy's theorem; e.g. [[0,-1],[1,-1]]); on a second plane use -I for odd q or a nontrivial transvection for even q; use identities on other planes. The resulting element has order six even after central quotient since neither its cube nor its square is scalar.

### 2.1 Higher rank and large q

The earlier finite cyclic corollary (Theorem B of the linear-family proof) applies at k=n/(3I) if .9/I<=.03 and

    (729/14400) n/I^2 > log(10(n-6)).                    (3)

For rank two, n/I^2=q^4(q-1)^2/((q^2+1) gcd(2,q-1)). For q>=7 this is >=.36 q^4. Inequality (3) follows from .018225 q^4>log(10)+10 log q, checked at q=7 and increasing difference thereafter (differentiate). Also I>=400 and .9/I<.03. Thus all q>=7 at rank two are done.

For r>=3 the earlier dense bound suffices if k>=20 and n/(90 I^2)>log(2n). From product(1-q^(-2i))>=1-sum q^(-2i)>=2/3 and I<2q^(2r-1), we get

    n/(90 I^2) > q^(2r^2-3r+2)/1080,
    log(2n) <= log 2+(2r^2+r) log q.

The displayed lower bound exceeds the upper at (r,q)=(3,3),(4,2), and increasing q or r preserves the inequality: a power q^j with j>=11 grows faster than log q, and successive rank multipliers q^(4r-1) exceed the successive ratios of the quadratic upper bound. These cover r>=3,q>=3 and r>=4,q=2. At r=3,q=2, n=1451520, I=63, k=7680, p=.9/63<.03; the left side in (3) exceeds 18.5 while log(10(n-6))<16.5. All these k>=20. For the r=2,q=2 base use the standard exceptional isomorphism Sp4(2)~S6 and the [alternating/symmetric theorem](alternating-symmetric-and-coset-matchings-agent10.md).

### 2.2 Rank two, q=4

Here n=979200, I=85, k=3840. Take the C6 subgroup generated by diag(A,t), A=[[0,-1],[1,-1]] of order three, t a transvection on the second plane. In F4, A has distinct eigenvalues of order three and t has sole eigenvalue one. Hence C_G(h) has order 3*4=12 (split torus on the first plane, transvection centralizer in SL2(4) on the second), and |N|<=2*12=24. Also C_G(h^2), C_G(h^4) have order 3*60=180; h,h^5 have centralizer order 12 each; h^3=t on the second plane has centralizer order n/(q^4-1)=3840. For the latter, every nonidentity transvection has form v->v+<v,w>w, w nonzero, uniquely because squaring is bijective in F4; all q^4-1 choices are conjugate by transitivity on nonzero vectors.

We bound the number of roots of the identity exactly. In characteristic two any involution or identity is 1+U with U^2=0 and U self-adjoint for the alternating form. Its image W is isotropic, and ker U=W^perp. For fixed W of dimension s=1 or 2, the induced isomorphism V/W^perp~W^* -> W is a symmetric invertible matrix; conversely each such matrix gives an involution. There are 85 isotropic lines and 85 isotropic planes. In rank one there are q-1 choices; in rank two there are q^3-q^2 choices, since for symmetric matrix [[a,b],[b,c]] the equation ac=b^2 has exactly q^2 solutions. Thus the number of square roots of 1 is 1+85*3+85*48=4336. Every square root of u!=1 lies in C_G(u). Applying (2),

    |T| <= 6*(4336+2*12+2*180+3840)=51360.

Take p=.94/I=47/4250, r0=1920. Then a>12.12, c>9.75 and (r0-mp)^2/(2r0)=3.456. The four summands of (1) are less than .032, .000030, .280, .0014 respectively (all bounds can be certified by the positive-term Taylor series for exp); sum<.314. Thus the analytic upper interval overlaps the inherited one at 3840. No huge subset enumeration is required.

### 2.3 Rank two, q=5

Here n=4680000, I=156, k=10000. Take h from diag(A,-I), A of order three in SL2(5). Its two invariant hyperbolic planes have coprime primary polynomials (irreducible x^2+x+1 and x+1). The centralizer in Sp4(5) has order 6*120=720 (norm-one torus and full second SL2). In the projective quotient any centralizer lifts to elements conjugating the representative h to either h or -h; thus the projective centralizer has order at most 720, and |N|<=1440. Take p=.94/I=47/7800, r0=5000. Then a>17.97, c>13.98 and occupancy exponent 9. Use the alternative n exp(-a) without estimating T. The bound is less than .000124+.0741+.00123<.076. This proves R for this case too.

### 2.4 Rank two, q=3

This is the only additional finite witness family. The [generator](../sims/sp4_small_agent28.cpp) using [matrix helper](../sims/sp4_agent28.hpp) produces 599 rows, exactly one for every k=2,...,600, in the group of 25920 canonical projective symplectic matrices over F3. The generator enumerates symplectic bases and checks all inverses. The separate [direct verifier](../sims/sp4_verify_agent28.cpp) enumerates in reverse column order using independent direct field arithmetic, builds the multiplication action on vectors, and verifies all AB products distinct, every possible additional translate intersecting AB, and distinct maximal packing cardinalities. At k=600 it independently verifies B2 maximal, B3 a packing, and A meeting each occupied cyclic order-six coset in precisely a consecutive pair. The verified bridge therefore extends to every size up to 8640.

Reproduce from the problem's sims directory (do not use -DNDEBUG):

    g++ -std=c++17 -O3 sp4_small_agent28.cpp -o /tmp/sp4_search
    g++ -std=c++17 -O3 sp4_verify_agent28.cpp -o /tmp/sp4_verify
    /tmp/sp4_search 2 300 > /tmp/sp4a.txt
    /tmp/sp4_search 301 599 > /tmp/sp4b.txt
    /tmp/sp4_search 600 600 > /tmp/sp4bridge.txt
    cat /tmp/sp4a.txt /tmp/sp4b.txt /tmp/sp4bridge.txt > /tmp/sp4cert.txt
    /tmp/sp4_verify < /tmp/sp4cert.txt

Local run: all rows found by trial index at most one; INDEPENDENT PASS 599 sizes including extendible k=600 bridge. The 1,578,480-byte combined output SHA256 is 4fd75afcc26b98bc10ad11986527e4decb098bcceb30471541b95300c6e38e2d. The certificate is the actual triples of sets, not a probabilistic inference. Different standard-library shuffle implementations may give another valid stream.

## 3. Ordinary upper range and scope

All groups proved positive have order at least 42 and a noncentral involution, by the standard simplicity theorem for PSp(2r,q) outside PSp4(2) and the symmetric isomorphism there. Alternatively the constructed involution on a single hyperbolic plane is visibly noncentral (conjugate by an isometry moving that plane). The [ordinary upper-range theorem](noncentral-involution-upper-range-agent28.md) gives ordinary instability at every integer floor(n/3)<k<=n/2; R supplies the preceding sizes. This proves the theorem.

The new general bound (1) is useful beyond symplectic groups, because double-coset reversal is reducible to square roots and centralizers, and the occupancy bound no longer loses a fixed constant factor. The symplectic result is a complete family theorem conditional only on the credited earlier mathematical results and the exact finite certificate above; independent persistent-agent review and scoped external priority remain open. No verified original-solution increment is claimed.
