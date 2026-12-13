# Finite-multiplicity theorem via the two top factorization fibers

Agent 17, 2026-12-13. Author-level partial theorem for Moscariello–Strazzanti Q4.4 (also Problem 21 of Moscariello–Sammartano): **every minimally four-generated positioned numerical semigroup of multiplicity m <= 40 has type at most four, with no bound on its other generators.** This does not resolve the unrestricted original question.

The proof gives a dichotomy: either all three nonmultiplicity generators are at most (m-1)^2, or a putative counterexample has an explicit parallel rank-one divisor-box model admitting a residue tiling. The latter model has no tilings for m <= 450 by the exact sieve below. Thus the finite theorem is not a cutoff in generator size, and the rank-one obstruction is separately stronger.

## 1. Reflection, and the length bound for both top fibers

Write S=<m,a,b,c> minimally generated, m<min(a,b,c), H=<a,b,c>, A=Ap(S,m), W=max A=F(S)+m, C=W+m. We use D_H(v)={h in H:v-h in H}, with negative integers excluded from H. The source's canonical-reduction criterion is W-q in S for each pseudo-Frobenius q, equivalently for every nonnegative gap (extend any gap by S to a maximal gap). The exact question is in [Moscariello–Strazzanti, 2021, Q4.4](https://link.springer.com/article/10.1007/s00009-021-01761-1); the 2024 survey [Problem 21](https://arxiv.org/abs/2406.00790) repeats it. Scoped searches on 13 December 2026 located no resolution of Q4.4. This is provisional priority, not an exhaustive literature claim.

The Apéry set A contains one least S element in each residue modulo m, and every member is in H. Its maximal elements for the S-divisibility order correspond to PF(S) by subtraction of m. The order on A agrees with H-divisibility: an m in a factorization of a difference would contradict membership of the larger element in A.

Put D=D_H(W), E=D_H(C). Then D is a downset in A, and consists exactly of w in A with W-w in S. On A1=A\D, the map w -> C-w is an order-reversing involution: w-m is a nonnegative gap, so C-w is in S by positionedness; C-w-m=W-w is absent, and W-(C-w)=w-m is absent. Thus C-w belongs to A1. D has W as its only maximal element in A. Consequently t(S)=1+|Min_H(A1)|. If t(S)>1, C=w+(C-w) is in H for a member w of A1, so gcd(a,b,c) divides W,C and m and must be 1. These reflection facts agree with Agent 37.

For every w in E, w is outside A iff C-w is in D. Indeed, w-m in S implies W=(w-m)+(C-w), and both summands lie in H and divide W; the reverse implication gives w-m=W-(C-w) in H. Reflection in C bijects E\A with E intersect D. As A1 is contained in E, the exact cardinality identity of Agent 113 is
  m = |D symmetric_difference E|.
Moreover A is exactly D union {w in E:C-w not in D}.

**New simultaneous length lemma.** Every factorization of W and every factorization of C in H has length at most M=m-1. Otherwise order its >=m summands and take m+1 partial sums starting with zero. Two have the same residue modulo m. The intervening nonempty subsequence has positive sum k*m; since every summand is >m, k>=2. Deleting it from a factorization of W or C gives, respectively, W-k*m or W-(k-1)*m in H, both impossible because W is Apéry. This bound applies to all factorizations, not just selected shortest paths.

## 2. Rank-two branch: a quadratic generator bound

For X=W or C let R_X be the real span of all differences of exponent vectors in its H-factorization fiber (the empty space if a fiber is empty). Every relation annihilates (a,b,c); the sum of the two spaces has rank at most two.

Suppose t(S)>=5 and rank(R_W+R_C)=2. Choose two independent differences l1,l2 from the two fibers. The positive and negative parts of each have coordinate sum at most M by the length lemma. Every two-coordinate projection therefore lies in the hexagon with vertices (M,0),(M,-M),(0,-M),(-M,0),(-M,M),(0,M). The absolute determinant of two vectors in this hexagon is at most M^2: by bilinearity its maximum on the product of polygons occurs at a pair of vertices, where this is immediate. Each component of l1 cross l2 is such a determinant. This nonzero integer vector is parallel to (a,b,c); as gcd(a,b,c)=1 it is a nonzero integer multiple of (a,b,c) (Bezout). Hence max(a,b,c)<=M^2.

This treats rank two within either fiber and independent rank-one directions in the two different fibers.

## 3. Rank-zero and support-two reductions

If W has a unique factorization, each minimal element of H\D is a coordinate threshold of that factorization: any exponent vector outside its divisor box has a coordinate beyond the corresponding maximum, and that pure threshold also fails to divide W. Thus there are at most three active minimal defects, t<=4, as in Agent 37. The same argument applies to Min_H(A1), since A is a downset and every smaller H-divisor of a member of A lies in A.

It remains to consider rank(R_W+R_C)=1 and rank(R_W)=1. Its line is spanned by a primitive integer relation. If it has support two, permute the generators and write A0*a=B0*b with positive integers A0,B0. Normalize b-exponents to j<B0 by transferring B0 copies of b to A0 copies of a. The normalized W coordinates are (X,Y,Z), Y<B0, X>=A0 because W has multiple factorizations. A normalized (i,j,k) divides W exactly when k<=Z and either j<=Y,i<=X or j>Y,i<=X-A0. Indeed every factorization of a divisor extends to W; all such extensions have the same normalized W coordinates. Conversely these boxes give explicit complements. Minimal failures are the c threshold (Z+1)c and the a threshold (X+1)a, plus, when Y<B0-1, the mixed threshold U=(X-A0+1)a+(Y+1)b. But (X+1)a-U=(B0-Y-1)b>=0, so U replaces the a threshold among possible minimal defects. Hence t<=3. This also supplies a direct version of Agent 113's support-two bound.

## 4. Parallel support-three branch: exact residue-tiling obstruction

Permute to write the primitive direction as
  L*c = A0*a+B0*b,   A0,B0>=1, L>=2.
Here L=1 would make c redundant. Normalize z-exponents to 0<=z<L by transferring L copies of c to A0 copies of a and B0 copies of b. Because each factorization fiber of W and C is contained in a single affine line of this direction (including the case of a singleton C fiber), each has exactly one normalized vector. Write these as (X,Y,Z) and (P,Q,K), where X>=A0,Y>=B0 because W is nonunique. The normalized divisors of W form boxes, with z-slices
  [0,X] x [0,Y] for z<=Z;
  [0,X-A0] x [0,Y-B0] for z>Z.
The analogous boxes for C use P,Q,K. Negative bounds mean empty boxes. To prove this, subtract a normalized vector from the normalized total, reducing its c-coordinate into [0,L-1]; nonnegative resulting coordinates give a complement. Necessity follows by adding any factorization of a complement and normalizing the resulting factorization of the total. Any two normalized vectors for the same divisor must coincide, because both can be extended to the same total, whose normalized representation is unique. This also proves injectivity across the union of the two divisor sets: an equality between two representations of a common divisor extends to W.

The only possible minimal defects outside D are
  (X+1)a, (Y+1)b,
  (X-A0+1)a+(Z+1)c, (Y-B0+1)b+(Z+1)c,
with the latter two omitted if Z=L-1. This follows by choosing a normalized representation of a minimal defect and using the first violated box boundary; the threshold divides the defect and is outside D. Thus t<=5, and a counterexample has exactly four distinct active thresholds, Z<=L-2. In particular both pure thresholds divide C, so P=X+p,Q=Y+q with p,q>=1. Since C-W=m<min(a,b,c), K<Z; set r=Z-K>=1. Then
  m=p*a+q*b-r*c.
If p<=X and q<=Y, the expression (X-p)a+(Y-q)b+(Z+r)c gives W-m in H, impossible. Exchange a,b if necessary to assume p>X>=A0. The coefficient alpha=L*p-r*A0 is >L. Multiplying the m identity by L and using the relation gives
  alpha*a - beta*b=L*m,  beta=r*B0-L*q.
As a>m, necessarily beta>0, in particular 1<=q<B0. Also if Z+r>=L then p>X+A0, since normalization of W-m would otherwise give the nonnegative coordinates (X-p+A0,Y-q+B0,Z+r-L).

Set x=X+1,y=Y+1. The necessary parameters satisfy
  L>=3, 1<=r<=Z<=L-2, K=Z-r,
  A0>=1, q>=1, B0>=floor(L*q/r)+1,
  x>=A0+1, y>=B0+1,
  p>=x+A0*[Z+r>=L],
  gcd(A0,B0,L)=1.
Both normalized W,C vectors have length <=m-1. The box sizes in Section 4 and the symmetric-difference identity give
  D1=x*q+y*p+p*q,
  D2=x*(B0-q)+(p-A0)*(y+q-B0),
  D3=(x-A0)*q+(y-B0)*p+p*q,
  m=(K+1)*D1+r*D2+(L-Z-1)*D3.
Indeed D1 is the area difference in the common lower slices z<=K, D3 in the common upper slices z>Z. In K<z<=Z the C rectangle is wider by p-A0 and shorter by B0-q, giving D2.

Define a finite set T of normalized triples (i,j,z) as follows. Include all points in the W boxes. Also include points in the C boxes unless the following condition holds:
  if z+r<L: i>=p and j>=q;
  if z+r>=L: i>=p-A0 and j>=q-B0.
To see this condition, the normalized coordinates of C-w are (P-i,Q-j,K-z) for z<=K, and (P-A0-i,Q-B0-j,K-z+L) for z>K. Testing these against the W boxes gives precisely the displayed exclusion. Thus T is exactly A's normalized coordinates for a positioned counterexample. In particular |T|=m and its residues i*a+j*b+z*c modulo m are all distinct.

**Finite necessary sieve.** It suffices to test each such parameter tuple with the displayed value m, and each triple of distinct nonzero generator residues (a0,b0,c0) mod m satisfying
  L*c0=A0*a0+B0*b0 mod m,
  p*a0+q*b0=r*c0 mod m,
  gcd(m,a0,b0,c0)=1.
If none gives m distinct residues on T, no parallel rank-one counterexample of that multiplicity exists, regardless of generator magnitudes. This is stronger than merely sampling actual generator values. To enumerate residues efficiently, every a0 is unit-equivalent to gcd(a0,m): units modulo m surject onto units modulo each divisor (CRT). For each proper positive divisor a0 of m solve beta*b0=alpha*a0 mod m, then r*c0=p*a0+q*b0 mod m, and test the original L congruence and distinctness. Linear congruences are solved exactly by gcd and extended Euclid. No actual generator triples need be reconstructed.

## 5. Exact computation and reproducibility

Two independent branches, with no floating-point predicates:

* [Rank-two generator scan](../sims/semigroup_rank2_scan17.cpp). For m=4..40 exhaust all ascending triples m<a<b<c<=(m-1)^2 with gcd(a,b,c)=1 and minimal generation. The first generator has nonzero residue; the second and third are tested against the preceding residue-distance arrays for redundancy. Adding a generator g updates each residue distance by min over k>=0 of the old distance at r-k*g plus k*g. On each permutation cycle of +g, two full sweeps of forward relaxations suffice, since a shortest nonnegative path uses fewer edges than the cycle length. This computes exact Apéry elements w_r. If W=w_R=max w_r, positionedness is precisely w_r+w_(R-r)<=W+m for every r (residues mod m). This tests the top gap in each residue; all lower gaps follow by adding m. The type is the number of w_r for which no addition by a,b,c stays Apéry. The scan covered **1,918,059,187** minimal primitive triples, **111,155,363** positioned; counts by type 1,2,3,4 are 84,486,652; 19,643,802; 7,007,153; 17,756; zero of type >=5. Per-multiplicity exact counts: [CSV](rank2-scan-agent17.csv). An independent simple Python enumeration of minimal generators and heap-Dijkstra replay for m=4..10 matched every count.
* [Parallel rank-one sieve](../sims/semigroup_parallel17.cpp). Enumerate the parameter constraints of Section 4 with m<=450, compute T, and test every congruence triple up to multiplication by units (only a0 normalized; no other orbits need reduction). Every D_i>=4 so L<=450/4. The nested loops prune only using monotonicity of the displayed formula in the nonnegative shifts x=A0+1+i, y=B0+1+j, p=x+A0*[Z+r>=L]+t. For fixed L,r,Z, B starts at floor(L*q/r)+1; B-q is nondecreasing as q increases. The three D_i are nondecreasing in q with this starting B, B, A0, i, j and t. Thus each lower-parameter-bound break is safe. All parameters are <=m-1 or <=m by the factorization-length and box bounds, and the program checks primitivity and the two normalized lengths. At N=100,180,300,450 respectively:
  (parameter tuples, congruence triples, tilings) =
  (2916,4940,0), (46939,95054,0), (432831,1023969,0), (2313005,6142618,0).
  The least surviving necessary parameter multiplicity before the residue test is 27. In all four runs no tiling was found. All points and congruences use exact integers.

Replay with a C++17 compiler (OpenMP only accelerates the first scan):
```
g++ -O3 -march=native -fopenmp -std=c++17 semigroup_rank2_scan17.cpp -o rank2
OMP_NUM_THREADS=4 ./rank2 4 40
g++ -O3 -std=c++17 semigroup_parallel17.cpp -o parallel
./parallel 450
```
The rank-two program optionally takes inclusive lower/upper values for the first nonmultiplicity generator after its two multiplicity arguments, permitting exact disjoint sharding. Each program exits nonzero upon an accepting counterexample/tiling. Both scans are exhaustive over their stated finite branches by the preceding proofs. The rank-two run used equivalent serial and OpenMP versions; the serial version is the same loop and arithmetic with no thread-local reduction. Runtime seconds are not evidence.

Combining Sections 1–5 proves the finite-multiplicity theorem m<=40. The bound is sharp in its type conclusion at m=16, since the source gives <16,17,19,39>. This is a new bounded-multiplicity theorem, not a resolution of the original all-multiplicity question. No verified-original count changes. No Lean certificate or independent persistent-identity review yet. Next decisive steps: prove a general impossibility of the explicit residue tiling in Section 4, and attack the rank-two family analytically using the two independent short relations; larger-m scans alone do not settle the conjecture.
