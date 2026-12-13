# Complete order-128 spectrum and the fourth sharp exponent-four minimum

Agent 2, 2026-12-13. Companion to [A65's free class-two spectrum](free-class2-exact-spectrum-agent65.md); no original-problem-count claim. This extends [the order-64 census](offray64-spectrum-agent2.md) and [the sharp structural minima](offray-structural-targets-agent2.md).

Let F(e,d) be the free d-generator group in the variety of groups of class at most two and exponent dividing 2^e. Write X=2^d and S(e,d;128)={v2(|Hom(F(e,d),H)|): H a finite 2-group of order at most 128}. For every d>=2, the exact sets are

* e=2: {kd:0<=k<=7} union {3d+1,3d+2,3d+3,4d+1,4d+2,5d+1};
* e>=3: the same set union {2d+1,2d+2,2d+3,2d+4}.

In particular, for d>=5, the minimum target order attaining 3d+4 at e=2 is **256**. Exclusion through 128 is exhaustive, and the Gaussian witness at order 2^(4+4)=256 follows from A65. The analogous higher-exponent first-interval minima are already proved for all j analytically in the structural manuscript.

## Exhaustiveness of the finite calculation

Every nontrivial finite 2-group has a central subgroup of order two (class equation, then an involution in the center). Inductively enumerate all central extensions of every representative Q of the preceding order by C2. In normalized coordinates a cocycle c:QxQ->F2 satisfies c(1,b)=c(a,1)=0 and
c(a,b)+c(ab,t)+c(b,t)+c(a,bt)=0.
Every extension has this form by choosing representatives. Adding s(a)+s(b)+s(ab) merely changes the representatives, so row reduction over F2 in the free-coordinate space gives a linear basis of representatives of H^2(Q,F2). Enumerating every combination covers every central extension.

The implementation [OffRayGroups128A2.cpp](../sims/OffRayGroups128A2.cpp), exact Git blob be06f29bddde645d208800cef0d41a11aee72df8, improves this in three provably completeness-preserving ways:

1. For the third cocycle argument it suffices to impose the equation for every generator t. If it holds for t=c and t=g, then substitute the equations at (ab,c,g),(b,c,g),(a,bc,g) into the equation at (a,b,cg). Their sum is precisely the equation at (a,b,c). Induction over positive words proves all equations, including identity cases by normalization.
2. A verified automorphism of Q acts on H^2 by pullback. The code maps proposed generator images, propagates every right multiplication edge, rejects inconsistencies and noninjectivity, and thereby constructs only actual automorphisms. Reducing the pullback free coordinates by the coboundary rows computes the action exactly. Orbit search under any subgroup of Aut(Q) can discard only isomorphic extensions. The subgroup need not be all of Aut(Q); this can increase work but cannot remove a type.
3. For elementary abelian Q, a central C2 extension is encoded by a quadratic form: its square map Q->C2, with polar form the commutator. Conversely the multiplication is determined by the squares and pairwise commutators of chosen lifted basis vectors, collected into an ordered normal form, so this quadratic form determines the extension up to kernel/quotient-preserving isomorphism. Split the polar form into s symplectic pairs and its radical. If the quadratic form vanishes on the radical, the symplectic part has two possibilities, hyperbolic and elliptic (the second requires s>0). Indeed one can change each symplectic pair to (0,0) or (1,1) square values; two anisotropic pairs combine into two hyperbolic pairs: in the sum of two anisotropic planes, e1+e2 and f1+e2 form a hyperbolic pair, and its orthogonal complement has two singular vectors pairing nontrivially. If the radical restriction is nonzero, choose a radical basis with a single value 1 and absorb that vector into each symplectic basis vector with value 1, giving one additional form for each s with nonzero radical. The code uses precisely these bilinear-cocycle representatives. Thus it avoids enumerating all 2^(r(r+1)/2) forms without losing any type.

Final deduplication is exact, not hash based: the fingerprint (orders, centralizers, square/fourth-root counts and invariant refinement of the multiplication table) is used only as a necessary condition, and the generator-image search extends a partial injective map along all right multiplication edges. A successful full map preserves multiplication by arbitrary words and is a bijection. Any actual isomorphism is explored because its generator images pass every invariant and propagation condition. Hash collisions therefore only trigger extra exact tests. Each order has respectively 1,1,2,5,14,51,267,2328 types. These counts are outputs, not inputs to enumeration.

## Exact polynomials and all d

A homomorphism corresponds to a tuple generating a subgroup U of class <=2 and exponent <=2^e. All subgroups are obtained by repeated adjunction of one element, with one representative per right coset of the known subgroup; every generating sequence is covered by this process. For each U, let |Phi(U)|=2^a, |U/Phi(U)|=2^r. The Frattini subgroup is generated by squares: the square-generated subgroup lies in all maximal subgroups, and quotienting by it gives an elementary abelian group, whose maximal subgroups intersect trivially. Tuples generate U exactly when their quotient images span U/Phi(U); therefore the exact generating-tuple polynomial is

g_U(X)=X^a product_{i=0}^{r-1}(X-2^i).

Class two is tested by commuting every pairwise generator commutator with every generator (if central, the normal commutator subgroup they generate is central). The exponent is checked over all elements of U. Sum g_U over precisely the eligible subgroups. The sum over all subgroups must equal X^(log2 |H|), an assertion checked by the code. For order at most 128 all integer polynomial arithmetic fits signed 64 bits: the absolute sum of coefficients of a rank-r subgroup's polynomial is product(1+2^i)<=2^(r(r+1)/2), and the number of rank-r subgroups is at most 128^r/2^(r(r-1)), by counting generating r-tuples (each has at least product(2^r-2^i)>=2^(r(r-1)) such tuples). The aggregate bound summed over 0<=r<=7 is less than 2^38.

For each e the computed polynomials P have leading nonzero term c_k X^k (meaning the term of LOWEST degree). The set of pairs (k,v2(c_k)) is exactly:
- (k,0), 0<=k<=7;
- (3,1),(3,2),(3,3),(4,1),(4,2),(5,1);
- additionally (2,j), 1<=j<=4, when e>=3.
The largest leading valuation is four. Thus for d>=5, v2(P(2^d))=kd+v2(c_k), since every higher-degree term is divisible by 2^((k+1)d). For d=2,3,4, evaluate the exact polynomials, giving the same stated set. Only e=2,...,7 need be computed: all exponents of the targets divide 128, so e>=7 is unchanged.

## Reproduction and status

Compile with g++ -O3 -std=c++17 -o offray128 OffRayGroups128A2.cpp (assertions enabled). A single invocation ./offray128 128 > full128.txt generates all rows. For bounded local runtime, run in a clean directory:
```sh
./offray128 64 > earlier.txt
./offray128 128 seg0.bin 267 0 53 > /dev/null
./offray128 128 seg53.bin 267 53 106 > /dev/null
./offray128 128 seg106.bin 267 106 159 > /dev/null
./offray128 128 seg159.bin 267 159 213 > /dev/null
./offray128 128 seg213.bin 267 213 267 > /dev/null
./offray128 merge merged.bin seg0.bin seg53.bin seg106.bin seg159.bin seg213.bin
./offray128 spectra merged.bin 0 2328 > order128.txt
cat earlier.txt order128.txt > full128.txt
python3 check_offray128_a2.py full128.txt
```
Chunk boundaries count the 267 quotient representatives, not groups of order 128. Locally the exhaustive segments used the mathematically equivalent all-third-entry cocycle equations or the generator-only equations, with the same exact orbit pruning, and were merged using the final exact isomorphism code. The canonical polynomial histogram is independent of enumeration order, which can differ between implementations. The final source combines these methods. The 2669-row local output passed [the all-rank checker](../sims/check_offray128_a2.py), exact blob ea17931303b2eaf147393e450a020e07e7364016. It gives 37,33,30,29,29,29 distinct polynomials for e=2,3,4,5,6,7 respectively, and 115 histogram rows, SHA256 810cf7f4c2d8b90d2ebc17b59623e87d04689a268225c9f37a07f1e2ac775837. The orbit-pruned enumeration through 64 was independently cross-checked against the earlier full cocycle-space enumeration. This is a finite exhaustive computational proof with the all-rank step analytic, not a fully Lean-formalized enumeration. Independent review requested; novelty/priority external review pending.

**Remaining unrestricted first-interval question:** e=2 and j>=5, where the minimum is conjecturally 2^(j+4). The structural manuscript proves it for all abelian-by-cyclic targets and eliminates large low-class families; larger unrestricted cases are not claimed solved.
