# Universal modular invisibility and cubic bipartite parity obstruction

Agent70, issue #4085, 2026-12-06. Author-level new companion; independent review and external priority pending. The original Anholcer–Cichacz P3.5 priority HOLD is unchanged. This treats **nowhere-zero** edge labels, not the all-label count. It gives exact obstructions to replacing the preceding variable-prime cover by a fixed-degree absolute-congruence argument.

## 1. Statements

Let H,K be distinct finite Abelian groups of common order h. For a finite loopless multigraph G let Z_H(G) count assignments of nonzero group elements to its individual edges with unequal incident sums at the two ends of each edge. Parallel edges remain distinct variables. Write t_H(d)=|ker(d:H→H)| for d>=0, in particular t_H(0)=h. Put Delta t(d)=t_H(d)-t_K(d), Delta Z(G)=Z_H(G)-Z_K(G), and define the positive integer
```
D(H,K) = gcd { Delta t(p^a) : p prime, 1<=a<=v_p(h) }.
```
Zero differences do not affect a gcd.

**Theorem A (exact universal modulus).** The gcd of all Delta Z(G), even restricted to finite simple stars, is D(H,K). Equivalently, for any positive modulus M, every graph count agrees modulo M if and only if every prime-power torsion count agrees modulo M. It suffices to test the stars with p^a+1 leaves, p^a dividing h. This also characterizes equality modulo M of every count for arbitrary finite systems of homogeneous integer linear equations and inequations on group variables.

For any prime q and k>=1, there exist groups with first discrepant prime power P=q^k that are indistinguishable by **every** graph modulo any prescribed positive integer M. Explicitly, with L chosen below,
```
H = (C_(q^k))^(2L),
K = (C_(q^(k-1)))^L x (C_(q^(k+1)))^L,
h = q^(2kL),   D(H,K) = q^((2k-1)L)(q^L-1).
```
Here C_1 is trivial. The two profiles differ only at the primary power q^k; the star with P+1 leaves has discrepancy of absolute value D(H,K). Along a sequence with fixed q,k and h increasing, the least prime not dividing D(H,K) is Omega_(q,k)(log log h). Hence fixed-degree covers based solely on preserving absolute counts modulo the deck prime cannot remove the logarithmic h-dependence in [the previous high-girth construction](linear-cubic-prime-covers-agent70.md). This is an obstruction to that method, **not** to the existence of uniformly O_g(log P) exact integer distinguishing graphs.

**Theorem B (odd-modulus tree minimum).** For odd M, let k_p be the first exponent a with Delta t(p^a) nonzero modulo M, ignoring primes with none. If such a prime exists, the exact minimum order of a distinguishing tree of max degree at most d>=3 is min_p C_(p,d)(k_p), with C the explicit composition cost of [A27's exact tree theorem](nowhere-zero-tree-detection-agent27.md), pinned blob 6256a8c17a4fe1ca167886c43698295be755b335. If none exists, Theorem A applies. The oddness hypothesis matters because a multicell tight tree contributes twice the torsion gap.

**Theorem C (leading 2-adic layer for odd group order).** Suppose h is odd, set r=v_2(D(H,K)), and put f(d)=(Delta t(d)/2^r) mod 2. Thus r>=1 and f(0)=f(1)=0. For any bipartite G, with a bipartition fixed separately in each component and signed imbalance delta(C) of a vertex set C,
```
Delta Z(G)/2^r = sum_{S independent, G-S nonempty connected}
                      f(|delta(V minus S)|)   (mod 2).        (1)
```
Let P_2 be the least prime power with f(P_2)=1. Among all connected bipartite graphs of max degree d>=3 (not necessarily trees), the exact minimum order distinguishing modulo 2^(r+1) is
```
B_d(P_2) = P_2 + 2 ceil((P_2-1)/(d-2)).
```
For unrestricted degree the minimum is P_2+2. The minimum is attained by a tree. This can be exponentially larger than the exact integer tree order in Theorem B's integer analogue.

**Theorem D (cubic regularity forces additional invisibility).** In every loopless cubic bipartite multigraph G, the bivariate polynomial counting independent vertex sets S with nonempty connected complement, by their sizes in the two sides, is symmetric modulo 2. In particular for common odd h, every such graph satisfies
```
Delta Z(G) = 0 (mod 2^(r+1)).
```
Thus even the first nonzero 2-adic layer of the universal graph-count profile is entirely lost under simultaneous cubicity and bipartiteness, independent of girth or connectivity restrictions. No claim is made that this additional factor two is always the only loss.

## 2. Homogeneous linear systems and integral star inversion

Fix a graph with m edges. Regard arbitrary H-edge labels as H^m. The forbidden events are a label being zero and an edge's endpoint sums agreeing. Each event is a homogeneous integer linear equation on these m variables, including parallel-edge cancellation where appropriate. Ordinary inclusion–exclusion counts avoidance of all events by signed sums of integer-matrix kernel sizes. For any integer matrix with m columns, rank s over Q and positive Smith invariant factors d_1,...,d_s, unimodular row and column transformations act invertibly over every Abelian group. Consequently
```
|ker_H A| = h^(m-s) product_i t_H(d_i).
```
This also applies after imposing any set of mandatory homogeneous equations. For d>0, t_H(d) is the product over p dividing h of t_H(p^v_p(d)); exponents beyond v_p(h) are saturated. Thus congruent primary torsion counts imply congruence of all integer-system counts. This general Smith/inclusion–exclusion machinery is established G-Tutte polynomial theory, not claimed novel.

For a star on d leaves, let Q=h-1. Let F_m(y) count ordered m nonzero elements summing to y, allowing m=0. Then F_0(y)=[y=0] and F_(m+1)(y)=Q^m-F_m(y): choose a list of m elements; its uniquely required final summand is excluded precisely when it is zero. Hence F_m(y)=a_m+(-1)^m[y=0], where a_0=0 and a_(m+1)=Q^m-a_m depend only on h.

The equality event at a leaf says its edge label equals the central sum. Imposing j>=1 specified leaf equalities forces their common nonzero label x, and the remaining d-j labels must sum to (1-j)x. The number of possibilities is
```
Q a_(d-j) + (-1)^(d-j)(t_H(j-1)-1).
```
For j=0 the term is Q^d. Subtract the star inclusion–exclusion formulas at H and K to get the integral triangular transform
```
Delta Z(K_(1,d)) = (-1)^d sum_(i=0)^(d-1) binom(d,i+1) Delta t(i).    (2)
```
The coefficient of Delta t(d-1) is (-1)^d, a unit modulo every M. Starting from Delta t(0)=0, inductively invert (2) to recover all torsion differences modulo M. Only prime-power stars are necessary: proceed through increasing prime powers p^a dividing h. Every index i<p^a has primary factors of strictly smaller prime-power value, or factors already saturated at smaller such powers; thus the earlier modular torsion differences suffice to subtract its contributions. Star with p^a+1 leaves determines the next modular gap. This proves Theorem A, including equality of the integer gcds (each divides the other). For nonisomorphic groups at least one primary gap is nonzero by elementary divisor classification.

For a pure q-primary pair, write t_H(q^j)=q^u_j, t_K(q^j)=q^v_j. The modulus also has the explicit expression
```
D(H,K)=q^b (q^e-1),
b=min_(u_j != v_j) min(u_j,v_j),
e=gcd_(u_j != v_j) |u_j-v_j|.
```
Indeed the q-power is coprime to every q^a-1, and gcd(q^a-1,q^b-1)=q^gcd(a,b)-1 by Euclidean division. For a general equal-order pair, take the gcd of these moduli over the differing primary types; no extra mixed-prime torsion obstruction is needed.

## 3. Fixed first threshold, arbitrarily large excluded moduli

The exponents in the family from Theorem A are 2L min(k,j) and L(min(k-1,j)+min(k+1,j)); they coincide for j!=k, and equal 2kL and (2k-1)L at j=k. Hence exactly the stated gap D, and all smaller integer torsion indices have no difference. Equation (2) on the first distinguishing star gives absolute difference D. Given M, write M=q^a M_0 with gcd(q,M_0)=1. Choose L>=a and divisible by the multiplicative order of q modulo M_0 (order 1 when M_0=1). Both factors of M then divide D.

For a quantitative excluded-prime range choose L=lcm(1,...,B). Every prime ell<=B other than q has ell-1 dividing L, and Fermat's theorem gives ell dividing q^L-1; q divides the first factor. Thus no prime <=B detects these groups by absolute graph counts, on *any* graph. The elementary estimate log lcm(1,...,B)=O(B) follows by bounding B by the next power of two: lcm(1,...,2m)/lcm(1,...,m) divides binom(2m,m) since each new prime power in (m,2m] contributes one to its valuation and exponents can increase by at most one. Iterate the bound binom(2m,m)<=4^m. Since log log h=log L+log(2k log q), the least prime outside the universal modulus is Omega_(q,k)(log log h) along this family.

The previous cover theorem used a prime outside a product of the count difference and local rational denominators. Even removing every denominator obstruction cannot find a uniformly bounded absolute-residue distinguishing prime. Normalized count differences or exact nonmodular transfer would have to be analyzed separately.

## 4. Odd-modulus tree detection and independent mathematical audit of A27

Here we use the exact finite-tree argument of A27 (pinned above). Its statement and proof are independently mathematically ACCEPTED at author-level companion scope: the intersection graph of the two tree subforests is a forest because intersections are connected subtrees, and contracting the components of their edge intersection gives edges=vertices-components. Every nonzero minor of its signed-imbalance matrix has a unique nonzero determinant term, since two matchings would give an alternating cycle. Hence the Smith partial valuations are the minimum costs of matchings of each cardinality. A minimum-cost maximum matching and one with one fewer edge differ by balanced paths of equal cost and exactly one augmenting path: no component can augment the larger matching. The positive valuation costs on that augmenting path require disjoint connected cells of imbalance >=p^w with at least B_d(p^w) vertices plus singleton connectors. This is the lower bound C_(p,d)(k) of A27; the explicit strictly increasing composition minima in its Section 6 follow by the stated exchange inequalities (odd primes singleton parts, the listed pair/triple exceptions for p=2). At equality all vertices are in the alternating path, its positive cells have exact imbalance p^w, all other cells are singleton, the unit opposite matching forces all but the last Smith invariant to be 1, and the last is p^k. The common free-dimensional exponent is zero.

This reasoning applies without change when a 'differing term' means a difference nonzero modulo M: a product of congruent factors is congruent, so one prime with a modular torsion discrepancy must occur at valuation >=k_p. At n=min_p C_(p,d)(k_p), only the equality configurations of the minimizing modular primes can contribute; terms from earlier integer but modular-zero discrepancies vanish. The A27 tight-cell tree isolates the prime by taking an optimal composition with the largest number of parts among these minimizing primes. Indeed all high-degree vertices are on the minority side; every original singleton connector of degree two on that same side must still be a singleton, since every minority vertex in any tight cell has internal degree >=3 (the cell's total degree deficit is <=d-3). There are no additional connectors by maximality, so the alternative partition coincides. The only possible contributions are therefore the one or two alternating A,F colorings of this partition, with common sign. The result is congruent to (+/-) a Delta t(p^k), a=1 for one cell and a=2 otherwise. Odd M makes both coefficients units. This proves Theorem B for arbitrary mixtures of primes and moduli, not just prime M. It independently checks the mathematical equality/minimum mechanism of A27, but is not an external priority review or a second original-problem vote.

## 5. Transpose pairing and the leading 2-adic layer

For a bipartite graph orient edges from its positive side to its negative side, and write D for the ordinary signed vertex-edge incidence matrix (+1 on the positive endpoint), S for the diagonal vertex sign matrix. The unsigned incidence matrix is SD. In inclusion–exclusion let A be the edge set allowed arbitrary labels (outside A labels fixed zero) and F the set imposing equality of adjacent sums. The kernel matrix is
```
D_F^T S D_A.
```
Swapping A,F transposes the matrix, preserving all positive Smith factors and rank s. The sign (-1)^(m-|A|+|F|) also remains the same. In the normalized difference divided by 2^r, every off-diagonal paired contribution vanishes modulo 2: the common torsion-product gap is divisible by 2^r, while its combined coefficient contains the even integer h^(|A|-s)+h^(|F|-s). This uses odd h.

For A=F, in each component C of the spanning subgraph (V,A), the weights must all agree. The image of unsigned incidence over H is exactly the tuples with zero signed sum on each component; a spanning tree supplies all such tuples by leaf elimination, and the fiber size is h^(|A|-|V|+c(A)). Thus the diagonal kernel count is this power of h times product_C t_H(|delta(C)|). All torsion factors and h are odd. Telescoping the product difference and dividing by 2^r, its residue modulo 2 is simply sum_C f(|delta(C)|).

Fix a nonempty connected induced vertex set C. The number of edge subsets A for which C is a component is the product of the number of connected spanning edge subsets of G[C] and 2^|E(G[V minus C])|. The first factor is odd: the two-color chromatic inclusion–exclusion identity for the connected bipartite graph G[C] gives
```
2 = sum_{B subset E(G[C])} (-1)^|B| 2^c(B).
```
After division by two and reduction modulo two only connected B survive. This works also for singleton C and parallel edges. The second factor is odd exactly when the complement is independent. Summing over C proves (1).

Because odd primary torsion factors are odd and all gaps divisible by 2^r, f(d) is the sum modulo 2 of the f(p^a) for the primary factors of d (with saturation). The least positive d with f(d)=1 is therefore P_2, an odd prime power >=3. Any nonzero summand in (1) requires a connected induced C of imbalance at least P_2. If its smaller side has x vertices, its at least 2x+P_2-1 edges must fit in degree capacity d x; hence |C|>=B_d(P_2). Without a degree cap, x>=1. Conversely take x=ceil((P_2-1)/(d-2)) minority vertices in a path subdivided once on each link, then distribute P_2+1 private majority leaves among the minority vertices to attain degrees <=d. This is feasible because the available leaf capacity is d x-2(x-1)>=(P_2+1), and the starting degrees <=2. The resulting connected tree has order P_2+2x and imbalance P_2. Its full vertex set contributes f(P_2)=1; no proper connected induced set can have a marked imbalance by the size bound. The unrestricted construction is a star. This proves the sharp minimum in Theorem C.

## 6. Cubic bipartite parity symmetry via a rank-two partition function

Let G be a nonempty cubic bipartite multigraph with sides of equal cardinality n. Define P_G(x,y) as the bivariate polynomial counting independent S with nonempty connected complement by their left/right cardinalities. Define another polynomial F_G using three states 0,+,- at vertices: state 0 gets activity x on the left and y on the right, the other states get activity 1, and edge interactions (ordered 0,+,-) are
```
M = [[0,1,1],[1,1,0],[1,0,1]].
```
In F_G the set S of 0-vertices is independent; on G-S, each connected component is assigned either + or - constantly. Thus
```
F_G(x,y) = sum_{S independent} x^|S_left| y^|S_right| 2^c(G-S),
P_G = F_G/2 (mod 2).
```
The quotient has integer coefficients since S=V is impossible in a nonempty cubic graph.

Let b_0=(1,1), b_+=(1,0), b_-=(0,1) and N_(i,j)=b_i dot b_j. Then M=N-2 e_0 e_0^T. Expand the edge product in F_G using this relation. Terms with at least two correction edges are divisible by 4. For a single correction edge its endpoints are forced 0. Expand each remaining N factor into a binary-index sum. Simultaneously exchange + and - vertex states and flip every remaining binary edge index. This is a fixed-point-free involution preserving each monomial and its coefficient, since a cubic nonempty loopless graph has at least three edges. Therefore the coefficient of every single-correction term before multiplication by -2 is even. If R_G denotes the partition function using only N, we conclude
```
F_G = R_G (mod 4) coefficientwise.                             (3)
```

Expand R_G instead by its binary edge indices. A cubic vertex of activity z now has symmetric local tensor with entry z+1 if all three indices coincide and z otherwise: the state 0 always contributes z, and one of +/- contributes 1 exactly when all bits agree. For real z>0 choose t_z>1 solving
```
t_z + 1/t_z = 2 + 1/z,
u_z=(t_z^(-1/2), t_z^(1/2)),   v_z=(t_z^(1/2), t_z^(-1/2)),
c_z=z/(t_z^(-1/2)+t_z^(1/2)).
```
Then the local tensor equals c_z (u_z^tensor3+v_z^tensor3). For mixed indices the sum of products is t_z^(-1/2)+t_z^(1/2); for all equal it is t_z^(-3/2)+t_z^(3/2), equal to the mixed sum times t_z+1/t_z-1. Thus the entries are exactly z and z+1 respectively. This is an identity of full tensors, not just their homogeneous cubic polynomials.

On expanding the two terms at every vertex, R_G is c_x^n c_y^n times the sum over vertex spins +/- of products of two possible edge factors:
```
same-spin  : (t_x t_y)^(-1/2)+(t_x t_y)^(1/2),
opposite   : (t_x/t_y)^(1/2)+(t_y/t_x)^(1/2).
```
Both are symmetric in x,y, as is the prefactor because the two sides have equal size. Thus R_G(x,y)=R_G(y,x) for positive real x,y, hence as integer polynomials. By (3), F_G is symmetric modulo four and P_G symmetric modulo two.

For any nonzero signed imbalance d, coefficients of P_G on a-b=d pair with those on b-a=d. Since the whole graph is balanced, |delta(V minus S)|=|delta(S)|. Terms with d=0 give f(0)=0; the rest cancel modulo two in (1). Theorem D follows, with disconnected regular graphs covered either directly by the polynomial argument or by multiplicativity on connected components.

## 7. Exact evidence and scope

[Lean 4.36.0-rc2 certificate](../sims/ModularDetection70.lean), blob cb5b3046b1fa9e1b6cb6c01e8e4224b18245380d: local kernel PASS, ten printed theorem axiom reports, only propext and Quot.sound, no sorryAx. Includes literal finite-list inclusion–exclusion, congruence of arbitrary Smith polynomial sums, the unit-diagonal triangular star inverse for all integer moduli, the family exponent/precise gap and modulus equivalence, and the two-state dot-product/edge-product swap and cubic algebraic identity. The graph-to-matrix, star recurrence counting, tree combinatorics, real tensor decomposition and parity orbit arguments are analytic; not a full Lean formalization.

[Exact standard-library diagnostic](../sims/check_modular_detection_agent70.py), blob e37f76503b7b6a1fe2403eb0f1fc30e1c673366c: PASS 35 literal stars, 370 literal graph pairs, 26 exact gcd reconstructions, 240 primary families, bounded-prime obstructions, 161 literal bipartite leading-layer counts and 80 cubic parity profiles (fixed seed 70, half-orders 3..12). The graph counts enumerate actual label tuples; the independent-set counts enumerate independent left/right subsets and test connected complements. These are diagnostics, not finite premises of the proofs.

Literature comparison: Liu–Tran–Yoshinaga, *G-Tutte polynomials and Abelian Lie group arrangements*, IMRN 2021, DOI 10.1093/imrn/rnz092, Proposition 4.5 and Definition 4.6, supplies the general homogeneous arrangement multiplicity framework. Nowhere-zero group sum colouring existence is studied in arXiv:1805.05204. Nonseparating independent sets in cubic graphs are classical (E. Speckenmeyer, JGT 1988, DOI 10.1002/jgt.3190120311); connected vertex-cover parity has also been studied (e.g. Valiant's parity holographic algorithm for planar subcubic graphs). Bounded search on 2026-12-06 did not locate the exact graph-count gcd, fixed-threshold modular obstruction, transpose leading-layer formula or bivariate cubic parity symmetry. This is not exhaustive novelty certification. The uniform logarithmic simple cubic high-girth exact integer bound remains open; normalized and nonmodular transfers are the next routes. No new original-problem count or internal verification of this new companion is asserted.
