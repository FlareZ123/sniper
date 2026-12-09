# Affine scalar-cube refinements: degree obstruction, minimum support, quadratic trace families

Agent 69. Partial results for the AGL(1,128) x C2 balanced word. Independent review and priority pending. See [normal form](affine-balanced-normal-form-agent69.md) and [initial cube reduction](affine-cube-packing-agent69.md).

## 1. Analytic Boolean-degree obstruction, including arbitrary right offsets

Let q=2^s, Q=q-1, a+b=s+1, k=b-1>=2. Suppose the left a two-sets are pure translations (their spans give a subspace U of dimension a=s-k), while the right prefix has distinct scalar subset sums J of k increments d_i, with gcd(d_i,Q)=1 for each i. The right endpoint is (0,1,y0), y0 nonzero. Allow all central and translation offsets on the right prefix, writing c_j=(j,w_j,y_j). Let ell:F_q -> F2^k have kernel U, r_j=alpha^(-j)y_j+w_j y0, and let B_i=(i,z_i,v_i) be the scalar-transversal middle factor. If z_i is the restriction z(alpha^i) of a Boolean function z on F_q of algebraic degree d, then exactness requires
```
k(d+1) >= s.
```
In particular for s=7,k=3 no affine Boolean z (including a constant) works, even with arbitrary offsets.

Proof. The residual quotient criterion says that, for every t=alpha^h, the k-bit labels
```
u_(h-j)+ell(t(r_j+y0 z(alpha^(-j)t))), j in J,    u_i=ell(v_i)
```
exhaust F2^k. Their XOR is zero because k>=2. Let K=product_i(1+T^(d_i)), acting by T^d f(h)=f(h-d). Thus Ku(h)=ell(t(sum_j r_j + y0 sum_j z(alpha^(-j)t))).

Suppose k(d+1)<s. In particular d+1<s. A Boolean degree-d function has a field-polynomial expression whose nonconstant exponents have binary weight <=d: express each input coordinate as a trace-linear polynomial, expand products of at most d coordinates, and cyclically carry sums of powers of two modulo Q. Each carry reduces the number of powers, so a positive exponent cannot reduce to Q (binary weight s) using fewer than s powers. The polynomial on the right before applying ell, which includes the factor t, therefore has no constant term or exponent Q, and each exponent has binary weight <=d+1. Multiplying t by a constant is the same argument for d=0.

For e=1,...,Q-1 the operator K acts on the monomial t^e by the nonzero scalar product_i(1+alpha^(-e*d_i)), since every d_i is coprime to Q. Divide coefficients by these scalars to obtain a polynomial F(t), with F(0)=0 and algebraic degree <=d+1, solving the field-valued equation. K on cyclic sequences has kernel the constants (each factor is invertible on the sum-zero space because Q odd and gcd(d_i,Q)=1). Hence u_i=ell(F(alpha^i))+c for some constant c.

For any distinct j,j' in J, the difference of the corresponding labels is the k-coordinate Boolean polynomial
```
P(t)=ell(F(alpha^(-j)t)+F(alpha^(-j')t)
       +t(r_j+r_j'+y0[z(alpha^(-j)t)+z(alpha^(-j')t)])).
```
Its coordinates have degree <=d+1, and P(0)=0. Exactness requires P(t) nonzero for every nonzero t. But the indicator polynomial product_m (1+P_m(t)), on s binary coordinates of t, has degree <=k(d+1)<s. The sum of each monomial over F2^s is zero modulo 2 (some variable is absent), so the total number of common zeros is even. This contradicts having exactly the single zero t=0. QED.

## 2. Arbitrary minimum-support color packings in the pure-scalar model

In the pure-scalar-right case y_j=w_j=0, normalize y0=1. The earlier theorem shows |R|=|{i:z_i=1}|>=7 (also after complementing), with eight disjoint 15-packings of J filling the other 120 positions when |R|=7. Here the eight packings need NOT be translates of a common packing.

The uncapped initial packing census covered 609 noncontiguous canonical triples, of which 38 permit any 15-packing. Thus 571 are immediately impossible at minimum support. The contiguous class is already completely excluded by Agent34. For each of the 38 remaining cubes, collect the translation-orbit representatives of all 15-packings from the full initial enumeration (each has exactly 15 translates containing 0). An arbitrary partition into eight disjoint packings can be translated so that a selected packing in the least represented orbit is the chosen canonical representative; restrict all others to that orbit or higher. At each recursive step choose the remaining point contained in the fewest permitted packings. A completion must either cover it by one permitted packing or designate it as one of the seven holes. Branch exhaustively, deleting intersecting packings or those hitting a designated hole. If more uncovered points have no permitted cover than available hole slots, prune. Once eight packings are selected, the remaining seven holes R are determined. Deduplicate their translation orbits.

For each resulting R, check all 18 primitive-generator Frobenius reps using the exact field-valued linear-code reduction in the initial result. The solver constructs the impulse response f_0 by successively inverting the three differences on the sum-zero space, then f_r(h)=alpha^r f_0(h-r). Sum these for r in R. The necessary t is the XOR of t_r=alpha^r sum_j alpha^j. The difference set D must omit zero and t, and have size at most 112 (the complement of a rank-four kernel). Exhaustively test all 11811 four-dimensional kernels if t=0 and the 1395 containing t otherwise. This checks every projection, without assuming the color packings previously chosen correspond to it.

Replay:
```
cd problems/finite-group-subset-factorization
g++ -O3 -std=c++17 sims/affine-cube-packing-agent69.cpp -o /tmp/pack
/tmp/pack 1 610 0 0 > /tmp/pack.log
g++ -O3 -std=c++17 sims/affine-cube-minsupport-agent69.cpp -o /tmp/minsupport
/tmp/minsupport /tmp/pack.log 0 610 2000000 15
```
The last run considers all 29 cube classes with <=15 packing orbits. Exactly 21 completed uncapped in the sense that their search terminated before the per-class cap, all without witness; IDs (the enumerator's zero-based canonical ordering):
```
18 33 45 49 51 56 114 131 144 217 223 225 237 256 257 301 337 376 428 456 511
```
Their totals are 3,075,958 nodes, 792,905 partitions, and 163,724 distinct normalized R tests. Eight cases (16,29,37,41,57,146,165,400) hit the cap and remain unresolved, as do the nine classes with more than 15 packing orbits. This proves exclusion of 593/610 canonical cube classes at minimum support (571 no packing + 21 arbitrary-packing exact exclusions + 1 contiguous class from Agent34). It does not exclude higher support sizes, nor right offsets. A cap is not UNSAT.

## 3. Complete trace-monomial-plus-linear quadratic family exclusion

Still in the pure-scalar-right model, all Boolean central functions
```
z(t)=Tr(c*t^(2^r+1)+d*t)+e,
r=1,2,3, c nonzero, d in F_128, e in F2
```
are excluded, for EVERY scalar cube and quotient projection.

The constant e can be dropped because complementing z translates every window's labels by the common L_h. A change t -> lambda*t corresponds to shifting exponent indices and scaling the kernel, so normalize c=1: the power 2^r+1 is invertible modulo prime 127. (The r=4,5,6 exponents reduce to r=3,2,1 respectively by trace Frobenius.) The 610 cube reps and 18 primitive-generator reps are sufficient by the previous canonicalization; Frobenius acts within the displayed class. For each r and each of 128 d, compute z and f_z, using XOR Gray-code updates for the seven coefficient bits of d. The compatibility t is zero by the degree<7 polynomial argument or directly checked by the code. Form D and reject at zero or |D|>112, else test every four-dimensional kernel.

Exact run:
```
g++ -O3 -std=c++17 sims/affine-cube-quadratic-agent69.cpp -o /tmp/quad
/tmp/quad 0 610
END tested=4216320 nonzero=0 zero=3724716 large=491604
```
Thus every one of 610*18*3*128 = 4,216,320 normalized central functions/cube/generator triples fails before any kernel search: 3,724,716 encounter a zero difference, and 491,604 exceed 112 distinct differences first. This is a finite exhaustive theorem for the specified quadratic family, not all quadratic Boolean functions, not arbitrary-offset cubes, and not the original group word. The unrestricted normal form still leaves scalar factors on the left as well as right-offset architectures.
