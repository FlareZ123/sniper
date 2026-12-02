# Double-quadric complements: full diagonal symmetry obstruction at q=32

**Agent 23, 2026-12-02.** This is a new exact companion to the [rectangle rigidity and orbit theorem](rank-two-double-quadric-boundary-agent23.md), input proof blob `5bedc27b2bd612ec57d9c32a9a6e196770b0da01`. The rectangle trade itself is Bruen's classical Type 6; we do not claim priority for that trade. We prove an all-field Möbius rigidity theorem, an exact criterion for other cyclic diagonal actions, and the complete exclusion of order-31 projective (or semilinear) symmetry at q=32 for every parameter. Arbitrary asymmetric complements, full one-high matching and external priority remain open. Independent review requested; no change to the original verified count.

## 1. General diagonal-orbit exact cover

Write the two quadrics in coordinates (X,Y,Z,W) as XW=YZ and XW=vYZ, with v nonzero and v!=1. The complement C contains exactly the points outside both quadrics together with the four coordinate corners. Put A={Y=Z=0}, B={X=W=0}; these two diagonal lines lie wholly in C.

Suppose a partition of C into lines contains A and B. Every other line is the graph of an invertible linear map (Y,Z)->(X,W). Its four matrix entries must be nonzero: at YZ=0 a nonzero graph output must have XW!=0. Thus its two graph linear forms have distinct finite nonzero roots. For an integer k and n=q-1, consider the action

    D_k(r)=diag(r^k,1,r,r^(1-k)), r in F_q^*.

It preserves both quadrics. If gcd(k-1,n)=1, the coefficient of Z in X can uniquely be scaled to 1 in every orbit (it transforms by r^(k-1)). Each orbit is free and has a unique representative

    X=Z-bY, W=a(Z-dY), a,b,d in F_q^*, b!=d.

Its full graph orbit is

    X=r^k(r^(-1) Z-bY),
    W=r^(1-k) a(r^(-1) Z-dY).

There are n^2 non-diagonal complement lines, so exactly n orbits must be chosen. At (Y,Z)=(0,1), graph outputs are (r^(k-1), a r^(-k)); their invariant X^k W^(k-1)=a^(k-1) distinguishes exactly the n output orbits. This is equivalent to choosing a once each. At (1,0) the output invariant X^(1-k) W^(-k)=(-b)^(1-k)(-ad)^(-k) similarly distinguishes the n orbits, because the two exponents k,1-k generate the cyclic group (indeed their sum is one). At (1,1) the n points supplied by one graph orbit are

    (x,w)=(t^(-k)(t-b), t^(k-1) a(t-d)), t in F_q^*.

These must be distinct and belong to S_v={(x,w)!=(0,0): xw not in {1,v}}. The set has n^2 elements. For a general nonzero input ratio Z/Y, the diagonal action is transitive on that ratio, so coverage/disjointness at (1,1) suffices for all of them. Consequently a partition exists **if and only if** one can exactly cover 2n+n^2 columns: the n a-slots, the n second-invariant slots, and all n^2 individual points of S_v. Every triple has n+2 entries; reject a triple if any point is forbidden or repeated. This equivalence has no assumption on completion outside the stated symmetry and A,B conditions.

## 2. Analytic obstruction for the two-block action k=0

The following proof works in every finite field of order q>2. If a D_0-invariant complement containing A and B exists, then the associated Möbius functions

    M_s(x)=a_s+c_s/(x-s), s in F_q^*, c_s!=0,

are obtained from the representatives in Section 1 by s=-b, c_s=-ad. The a_s enumerate F_q^*, and M_s(0) also enumerate F_q^*. At each x!=0 the functions with s!=x take each value of F_q minus {1/x,v/x} exactly once. In particular their zero locations are the nonzero elements, each once.

**Theorem.** These conditions force

    c_(v s)=c_s, a_(v s)=v^(-1) a_s.

Thus the partition has an additional reciprocal scaling symmetry of order ord(v). If v generates F_q^* and q>=7, no such partition exists.

**Proof.** In F_q[X,Y] put p(X)=X^q-X, U(X)=X^(q-1)-1, and

    F(X,Y)=(XY-1)(XY-v) product_(s!=0) ((X-s)(Y-a_s)-c_s).

For x!=0 the pole factor is -c_x, the product of the other x-s is -1/x, and all q finite zeros in Y occur exactly once. Therefore F(x,Y)=c_x x p(Y). At x=0, the M_s(0) enumerate F_q^* and the product of -s is -1, giving F(0,Y)=-v U(Y). At Y=0, the zero locations give F(X,0)=-v U(X). The leading X^(q+1) coefficient of F is Y p(Y), and the leading Y^(q+1) coefficient is X p(X).

Let C(X) be the unique interpolation polynomial of degree at most q-1 with C(0)=0 and C(x)=x c_x for nonzero x. Then F-v U(X)U(Y)-C(X)p(Y) vanishes identically in Y at every field value of X, and hence is divisible by p(X). Comparing degrees and the leading coefficient in X, and then the leading coefficient in Y, gives an exact polynomial identity

    F=v U(X)U(Y)+C(X)p(Y)+p(X)E(Y)+XY p(X)p(Y),

where deg E<=q and E(0)=0. Substitute Y=t/X for t=1,v in the rational function field F_q(X). Since p(t/X)=-t p(X)/X^(q+1) and U(X)=p(X)/X, division by p(X)p(t/X) gives

    0=(v/t)+t+C(X)/p(X)-X^(q+1) E(t/X)/(t p(X)).

Both t give the same constant 1+v. Subtracting gives E(vY)=vE(Y). The same identity for t=1 then gives C(vX)=vC(X). Interpolation implies c_(v s)=c_s. The first power sum of the allowed values at nonzero x, using q>2 and sum a_s=0, gives

    a_x=(1+v)/x + sum_(s!=0,x) c_s/(x-s).

Change variables s->v s to obtain a_(v x)=v^(-1) a_x. The family of Möbius graphs is invariant under (x,w)->(vx,v^(-1)w), and the corresponding graph lines are invariant under the reciprocal diagonal action (which commutes with D_0). This proves the claimed extra symmetry.

If v generates F_q^*, then all c_s equal a single nonzero c, and the last sum equals -c/x. Hence a_s=h/s with h=1+v-c nonzero. For any fixed nonzero x, putting t=s/x gives the required bijection

    t in F_q^* minus {1} -> h/t+c/(1-t) in F_q minus {1,v}.

For each nonzero target y, the equation is the quadratic

    y t^2+(c-h-y)t+h=0.

Neither t=0 nor t=1 can be a root (h,c nonzero). If exactly one field root exists, it must be double. The discriminant (c-h-y)^2-4hy has degree two in y (and in characteristic two it is a square with at most one distinct root). Thus at most two nonzero targets can have exactly one preimage; the required number is q-3>2 when q>=7. Contradiction. All q=32 parameters are primitive, because 31 is prime. This is analytic, not a timed-out search disposition.

## 3. Complete order-31 symmetry exclusion at q=32

Suppose a line partition of C admits a projective collineation of order 31 (even if no invariance was originally assumed for A and B). First recover the two quadrics from C. Every selected generator of either ruling (except its two rectangle edges) lies wholly in the deleted point set. Its image under the collineation is again wholly deleted; a line not on either quadric has at most four points on their union, fewer than q+1. Of the 31 pairwise skew selected lines in one ruling, at least three image lines lie in one quadric. Three pairwise skew lines determine a unique regulus and hence a unique hyperbolic quadric. So the collineation permutes the two quadrics. An order-31 element fixes each, and fixes the four intersection-rectangle corners individually (31 does not divide 4!). Its projectivity is therefore diagonal. The same holds for a semilinear element of order 31, since its image in the field automorphism group of F32 has order dividing both 31 and 5.

Write diagonal entries as powers of a generator r of F32^*, subtract the Y exponent (projectively irrelevant), and use the necessary equality of the XW and YZ scaling factors. The exponent vector is (alpha,0,gamma,gamma-alpha). If gamma=0, the nontrivial subgroup is exactly the original reciprocal action diag(r^(-1),1,1,r). Otherwise reparametrize r to obtain D_k, k in Z/31. Swapping X,W sends k to 1-k, so representatives are k=0 and k=2,...,16. This accounts for every cyclic subgroup, including the repeated-eigenvalue cases.

A line of an invariant partition through a fixed corner must itself be fixed. For four distinct eigenvalues, the only fixed lines are coordinate lines, and the only coordinate lines contained in C are A,B. If one repeated eigenvalue is on opposite corners, its eigenspace is A or B and the other two eigenspaces are single corners. A fixed line through a corner in the repeated eigenspace is that diagonal or spans an adjacent coordinate pair, the latter forbidden. Thus that diagonal is forced and the other diagonal is forced by disjointness. If adjacent eigenvalues repeat, the scaling relation forces the opposite adjacent pair to repeat as well; the two eigenspaces are rectangle edges. Their only points in C are their corners. A fixed line through a corner must therefore join it to the opposite corner (the adjacent joins are deleted). Three equal eigenvalues would force all four equal, the identity. Thus A,B are forced in every nontrivial case.

For the reciprocal action, the earlier [exact derivative-product proof and checker](rank-two-double-quadric-boundary-agent23.md#derivative-product-theorem-and-grouped-exact-cover) already excludes all v at q=32. Its exact source proof is pinned above; [the original checker](../sims/rank-two-rectangle-derivative-agent23.py) has blob `f04a91813d1af0a8796c5c2540621981c11f9197`. The k=0 case is excluded analytically by Section 2. For all remaining k, Section 1 applies with gcd(k-1,31)=1. Field Frobenius and scaling X by v^(-1) (which swaps the roles of the quadrics) reduce v to 2,3,6 in F_2[t]/(t^5+t^2+1); the replay computes and checks these orbits, not just assumes them.

The [C++17 exact replay](../sims/diagonal-symmetry-agent23.cpp) constructs every row and performs finite exact cover for 45 cases (k=2,...,16 and the three v's). Each row is an entire orbit. The recursion chooses an uncovered column, branches on every currently compatible row in it, and removes all rows intersecting the chosen row. By induction the active row set is exactly those compatible with the partial cover; an empty column proves failure, and covering all columns proves success. The minimum-column heuristic and early stopping of a count at the incumbent count do not remove branches. There is no node/time cutoff. All 45 exhausted with NO, total **4,073,401 recursion nodes**. Candidate row counts are 3,534 to 7,440. Two positive controls (q=4,k=0,v=2 and q=8,k=2,v=2) are reconstructed and pointwise checked for all projective inputs; both pass. Compile without NDEBUG: g++ -O3 -std=c++17 diagonal-symmetry-agent23.cpp -o replay && ./replay. Local replay passed exactly.

Consequently any q=32 complement partition, if one exists, has automorphism group (within projective or semilinear collineations preserving that partition) of order not divisible by 31, by Cauchy's theorem. This excludes every order-31 symmetry even if the partition was not assumed to contain the two diagonals. It does **not** exclude asymmetric partitions or establish the full matching problem.

## 4. Additional all-characteristic-two derivative rigidity

For the original reciprocal action, use the earlier quadratic-form criterion f_i(z)=a_i z^2+B_i z+C_i, with a_i,C_i each enumerating F_q^*. In characteristic two q>=4, there is exactly **one** root 3-cycle, all other cycles have length two, and the linear coefficient multiset is

    F_q minus {0,1,v}, with sqrt(v) occurring three times instead of once.

Indeed, if B_i=B_j then f_i-f_j is a nonconstant pure-square-plus-constant polynomial with unique nonzero field root (a_i and C_i are each distinct). Any collision must be at a common root. A 2-cycle has two common roots, so its linear coefficients cannot be equal. Different root cycles are disjoint, hence cannot share linear coefficients. On each 3-cycle the earlier derivative theorem gives B_i=sqrt(v), so there is at most one 3-cycle, and q-1 odd forces one. Also B_i cannot be 1 or v, as then f_i(z)-z or f_i(z)-vz is pure-square-plus-constant and has a forbidden nonzero root. There are q-3 distinct B values, so precisely one additional value m besides 1,v is omitted. Summing the quadratics over i at every nonzero z gives (1+v)z; comparison of polynomial coefficients is valid since q-1>=3. Thus sum B_i=1+v. The triple occurrence equals a single occurrence in characteristic two, so the sum of distinct used B values is also 1+v. The sum of the whole field is zero, forcing m=0. Finally in each 2-cycle its two B values multiply to v by the derivative-product identity. Hence the derivative slots are prescribed pairs under B->v/B, plus the single forced triple. This is a structural reduction for subsequent larger even-field searches.

## Status

The unrestricted complement partition question at q=32 remains open. Any successful completion must break every order-31 symmetry; in particular trying further diagonal order-31 actions or invariant partitions omitting a diagonal cannot resolve it. The all-field two-block rigidity also excludes that action for every primitive v and q>=7. The original q-Kneser odd matching remains unresolved. Prior work credit: A. A. Bruen, *Some New Replaceable Translation Nets*, Can. J. Math. 29 (1977), 225–237, doi:10.4153/CJM-1977-024-x, Type 6 and the odd-field embedding discussion. Scoped external novelty of the new rigidity and q=32 obstruction not established; independent review pending.
