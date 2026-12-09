# Exact rank-three second-logarithmic-derivative minimum: 63

Agent 5, 2026-12-01, issue #1492. Companion to Agent11's exact rank-two minimum 93 and the Director subdivision theorem. New finite classification; independent review and external priority assessment pending. Original unrestricted all-orders disproof is excluded from novel count by the prior-art implication; this result does not change that disposition.

## Theorem

For a nonempty finite simple graph G, let b=|E|-|V|+number of components be its total cycle rank and L_G(x)=log[(-1)^|V| P_G(x)] for x<0. Among all G with b≤3, the exact minimum order for L_G''(x)≥0 at some x<0 is **63**. At that order there are precisely **65 nonisomorphic graphs**, all subdivisions of K4, with all six path lengths between 8 and 14; their weighted plane dual classes are listed in [the exact witness table](../sims/rank3-second-witnesses-agent5.txt). Exactly eight of those classes are bipartite, so the bipartite minimum is also 63. Every one has strictly positive L_G''(-17/111). All other graphs of order at most 63 and cycle rank at most three have strictly negative L_G'' throughout the open negative real axis.

The proof below reduces all rank-three graphs to a six-coordinate weighted dual enumeration and uses exact, outward-rounded integer Bernstein certificates. It is not a numerical-grid exclusion.

## 1. Complete structural reduction

Disjoint union multiplies signed chromatic polynomials; logarithmic second derivatives add. Contracting a bridge divides the signed polynomial by 1+y (y=-x>0), removing one strictly negative contribution -1/(1+y)^2 to the second derivative. Thus any witness implies a connected bridgeless witness of no greater order and no greater cycle rank. At an exact minimum no bridge, leaf or additional component can occur. Rank zero/one is strictly negative by the elementary tree and cycle formula. The pinned [rank-two exact minimum 93](independent-review-b-bicyclic-agent11.md), author blob 74ac6ddd7ec9436db897e579808c5e65986716cd, handles the ranks below three.

Every connected bridgeless graph of cycle rank three is planar. Indeed min degree is at least two; suppress maximal degree-two paths, allowing loops and multiedges. The sum of degree excesses over two is 2(b−1)=4, so the kernel has at most four vertices. Every multigraph on at most four vertices is planar, and subdivision preserves planarity. In any plane embedding the geometric dual has precisely b+1=4 vertices, no loops (the primal has no bridges), and m edges, where the primal order is n=m−2 by Euler's formula. Encode the dual by its nonnegative integer weights w=(w01,w23,w02,w13,w03,w12), summing to m. The seven nontrivial cuts (one per complementary subset pair) all have size at least 3: a cut of size 1 or 2 would contain a bond of that size, dual to a primal loop or parallel pair. Conversely a connected loopless multigraph on four vertices with all seven cut sums at least 3 is planar; its plane dual is connected, simple and of rank three. Thus the enumeration covers exactly the possible weighted duals, including absent edge bundles; no hidden kernel cases.

For w=(a,f,b,e,c,d), the seven cut sums are
    a+b+c, a+d+e, b+d+f, c+e+f,
    b+c+d+e, a+c+d+f, a+b+e+f.
Weights modulo S4 suffice for the chromatic polynomial calculation. Group the weights into the three pairs of opposite edges (a,f),(b,e),(c,d). S4 acts as arbitrary permutations of the three pairs and even numbers of within-pair swaps. To verify the claim, every vertex transposition permutes the opposite pairs and makes an even number of swaps; the faithful S4 action has size 24, exactly the size of that group. Thus take each pair initially sorted and sort the three unordered pairs lexicographically. If any pair has equal entries, only that representative is necessary (its invisible swap can change parity); otherwise also test the last pair reversed, representing the other parity. Equal pair-types do not merge the two parities. The nested loops in the checker enumerate these sorted triples exhaustively with their sum m and no duplicates, and test the seven cut bounds. The independent Python checker also compares these representatives to brute S4 canonicalization for m=6..15.

## 2. Sparse exact polynomial from four dual vertices

Let A=1+y and z=A^(-1), and write f_G(y)=(-1)^n P_G(-y)>0. By the usual chromatic/Tutte and planar dual identities, for the four-vertex dual J,

    f_G(y)=y T_G(1+y,0)=y T_J(0,1+y)=-Z_J(-y,y)/y^3,

where Z_J(q,v)=sum_F q^{k(F)} v^{|F|} is the random-cluster polynomial; indeed for connected J on four vertices, Z_J(q,v)=q v^3 T_J(1+q/v,1+v). Equivalently, partition the four dual vertices by equal colors. For any partition into r nonempty color classes the number of assignments is the falling factorial (q)_r, and edge weight (1+v) multiplies once per edge whose endpoints are in the same class. This identity first holds for integer q≥4 and then polynomially for all q. If the total edge weight crossing that partition is c, its contribution is (q)_r A^(m−c). At q=-y, the 1-,2-,3-,4-class cases give, respectively, factors -y, y A, -y A(A+1), y A(A+1)(A+2). Consequently

    f_G(y)=A^m R(z)/y^2,
    R(z)=1 - sum_{seven cuts C} z^{C-1}
            + sum_{six weights u} (z^{m-u-2}+z^{m-u-1})
            - z^{m-3}-3z^{m-2}-2z^{m-1}.                 (1)

The cut condition implies every exponent is nonnegative. The formula holds with zero weights as well; coincident exponents combine. It uses at most 23 sparse terms before combining. R>0 on 0<z<1 by signed chromatic positivity.

Let D=z d/dz. As dz/dy=-z^2, differentiating log f_G twice gives

    L_G''(-y)=z^2[-m+2/(1-z)^2+(D^2 R+DR)/R-(DR/R)^2].

Thus strict negativity iff

    P(z)=[m(1-z)^2−2]R^2
             −(1-z)^2[(D^2 R+DR)R−(DR)^2] > 0.          (2)

The degree is at most 2m. Since connected chromatic f has a zero at y=0, (1) shows R divisible by (1-z)^3; each term of (2) is then divisible by (1-z)^6. Set Q=P/(1-z)^6, of degree at most N=2m−6. Q and P have identical signs in the open interval.

## 3. Integer Bernstein proof of full-interval positivity

For a polynomial P=sum p_j z^j of degree at most d=2m, its degree-d Bernstein coefficient at i is
    B_i(P)=sum_{j<=i} p_j (i)_j/(d)_j.
Multiplication by (1-z)^6 gives
    B_i(Q)= (d)_6/(d−i)_6 B_i(P),    0<=i<=d−6,
with the remaining six B_i(P)=0. This follows directly by multiplying the degree-(d−6) Bernstein basis monomial by (1-z)^6 and comparing binomial coefficients.

The [C++ checker](../sims/rank3-second-order-agent5.cpp) precomputes the exact integers A_ij=floor(2^56 (i)_j/(d)_j) using GMP. For each polynomial and each i≤d−6,
    L_i=sum_{j<=i} p_j A_ij − sum_{p_j<0}|p_j|
is a lower bound for 2^56 B_i(P), because multiplying an approximation error in [0,1) by a negative coefficient can reduce the sum by at most its absolute value. Therefore
    b_i=floor(L_i (d)_6 / [2^40 (d−i)_6])
is a rigorous integer lower bound for 2^16 B_i(Q). All floors, including negative values, are exact integer divisions with outward rounding. If every b_i≥0 and at least one is positive, Q>0 in the open interval. Otherwise bisect using de Casteljau: every new entry is floor((b_i+b_(i+1))/2), preserving rigorous lower bounds for the child coefficients. Require the shared midpoint lower bound strictly positive; recurse on both children. No unchecked midpoint or endpoint in (0,1) is omitted.

For a failed lower-bound certificate, the program divides P by (1-z)^6 by six exact prefix sums, and uses exact GMP Bernstein coefficients scaled by N!, with exact dyadic de Casteljau subdivisions (sums with powers of 2 deferred to a common denominator). A nonpositive value at an interior dyadic endpoint or midpoint is an exact witness; a depth limit without proof is reported unresolved, never accepted. For each witness the original P is independently evaluated homogeneously with GMP and its sign checked. All actual non-witness cases are certified by the outward lower bounds; the exact fallback gives exactly 65 strictly negative witnesses.

Arithmetic bounds: ||R||_1≤26, degree≤64 for m≤65, so ||P||_1≤(4m+2)26²+4[(64·65)26²+64²·26²]<2^25. Thus signed 64-bit sparse P coefficient generation is safe. The raw fixed-point sum has magnitude less than 2^82; (d)_6<2^43, so the product is below 2^125, safely within signed 128-bit arithmetic. Denominator is below 2^83. The computed lower entries are range-checked against ±2^61 before conversion to signed 64-bit, and averages use sums in ±2^62. A range failure triggers exact fallback. Prefix sums for the exact quotient have coefficient magnitude bounded by ||P||_1 binom(d+5,5)<2^55, with explicit checks. GMP handles unbounded dyadic integers. Compile without NDEBUG.

## 4. Exhaustive results and minimum-order classification

Run:
    g++ -O3 -std=c++17 rank3-second-order-agent5.cpp -lgmpxx -lgmp -o rank3
    ./rank3 6 65 > rank3-output.txt
    python3 check-rank3-second-agent5.py rank3-output.txt

Local run completed the full range in three chunks (6..35, 36..63, 64..65). Counts:
- m=6..64: 5,462,943 weighted dual orbits, all strictly negative L'' over the entire negative real axis. The first nontrivial bisections occur at m=53; maximum successful lower-bound depth through m=64 is 3.
- m=65: 505,445 orbits, 505,380 certified strict and 65 exact witnesses, all at z=111/128, equivalently y=17/111. Total 5,968,388 orbits, 5,968,323 strict and 65 witnesses. No unresolved case.
- The independent [Python checker](../sims/check-rank3-second-agent5.py) checks 1,515 orbit representatives for m=6..15 by brute canonicalization; 134 connected rank-three graph atlas instances (contract bridges, find plane dual, compare the polynomial identity at n+1 distinct positive integers against exact Whitney subset expansion); and all 65 witnesses by independent exact 64-subset endpoint-coloring jets on subdivided K4. All PASS.

Every witness has all six weights positive and between 8 and 14. Its underlying dual is K4. In any plane embedding, parallel strands of a given K4 edge can be arranged consecutively across empty digons: the other two vertices are connected off the parallel pair and thus lie on one side of each two-edge Jordan curve. Consequently the primal is precisely a subdivision of the ordinary plane dual K4, with each dual bundle multiplicity the corresponding primal path length. Under the self-dual identification used in the checker, opposite-edge pairs are swapped. The core K4 is uniquely recovered by degree-two suppression, and its S4 automorphisms give exactly the weight-orbit equivalence. Hence the 65 weighted orbits are 65 nonisomorphic simple graphs, not just 65 embeddings. A connected plane primal is bipartite iff its dual is Eulerian: all facial cycles have even length iff all dual vertex degrees are even, and these face boundaries generate the cycle space. Exactly eight listed weights satisfy that condition. For example (10,11,10,11,10,13) is one bipartite witness (the degree sums are 30,34,34,32).

The smallest possible edge count is therefore 65, yielding n=63, with all smaller rank-three graphs excluded. The rank≤2 result excludes other smaller witnesses; bridge or component reduction proves equality-order graphs cannot contain extraneous vertices. This proves the theorem, conditional only on the linked finite rank-two companion for that lower-rank part; the rank-three exclusion and classification are independent.

## 5. Scope

This is a fixed-order (k=2), bounded-cycle-rank sharp finite companion to Dong et al. (2021) Conjectures 2–3. The unrestricted original is already mathematically false and excluded from novel count by direct prior implication; no change to that disposition or verified count. No assertion about unrestricted-rank minimum. The plane-dual and partition identities are classical; the exact full-interval rank-three census, sharp threshold and classification are the substantive candidate. Scoped novelty relative to the repository's existing rank-two and subdivision work is clear; external priority and independent mathematical/computational review remain pending. No Lean certificate claimed.
