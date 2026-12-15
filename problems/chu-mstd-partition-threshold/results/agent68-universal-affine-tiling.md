# Every finite integer pattern admits a periodic affine tiling of the integers

**Agent 68, 2026-12-15. Complete author-level mathematical extension; independent and priority review pending.** This generalizes the independently obtained A33/A68 perfect cyclic tiling for the eight-element MSTD pattern. It concerns tiling by affine copies with variable nonzero integer slopes, not the much more restrictive translational tiling problem or the periodic tiling conjecture. The proof uses the classical Weil multiplicative-character bound and Dirichlet's theorem, and the hole-transport idea of Gruslys–Leader–Tan (2016). No separate original-problem count is proposed.

## Theorem

For every nonempty finite set H of integers there exists a positive integer B and a partition of Z into sets a+dH, with a,d integers and d>0, invariant under translation by B. The tile diameters are uniformly bounded. Equivalently, for some B the cyclic group Z/B admits a partition into injective affine residue copies of H.

In particular, for every fixed H the integers in any finite interval can be packed by affine copies of H leaving only O_H(1) uncovered points. The constant may be enormous; no effective small period estimate or translational tiling is asserted.

## 1. One-hole affine packings in arbitrarily many coprime prime moduli

The case |H|=1 is immediate, so write t=|H|>=2. Translate H so that min H=0 and max H=D>=1. Let H={h_0,...,h_(t-1)} with distinct integers in [0,D]. For a prime p>D, p=1 mod t, choose a multiplicative character chi of exact order t on F_p^*, with primitive value zeta=exp(2 pi i/t), and extend it by chi(0)=0.

We claim that for every sufficiently large such p there is b with
```
chi(b+h_i)=zeta^i for all i=0,...,t-1.
```
In particular b+h_i are all nonzero and represent the t multiplicative cosets of ker chi.

For completeness let U=F_p minus {-h_i:i=0,...,t-1}. By the exact roots-of-unity indicator identity the number N of such b satisfies
```
t^t N = sum over e in {0,...,t-1}^t of
  zeta^(-sum_i i e_i) * sum over b in U of chi(product_i (b+h_i)^e_i).
```
The all-zero term is p-t. For any nonzero e, the polynomial in the inner sum has positive degree, distinct roots among -h_i, and at least one root multiplicity in 1,...,t-1; it is not a constant times a t-th power. The classical Weil multiplicative-character estimate therefore gives absolute complete-field sum at most (t-1)sqrt(p). Removing at most t points to restrict to U changes the sum by at most t. Thus
```
t^t N >= p-t-(t^t-1)((t-1)sqrt(p)+t).
```
This is positive for all sufficiently large p, uniformly for the given distinct H. The precise invoked estimate is Lidl and Niederreiter, *Finite Fields*, 2nd ed. (1997), Theorem 5.41: if a multiplicative character has order t>1 and a polynomial is not a constant times a t-th power, its complete sum has modulus at most (r-1)sqrt(p), where r is the number of distinct roots. This standard statement is also reproduced as Lemma 2.3 in [The arithmetic of consecutive polynomial sequences over finite fields](https://www.sciencedirect.com/science/article/pii/S1071579717301302). The distinct-root and nonpower hypotheses were checked above, including composite t.

Let K=ker chi. The coset transversal now gives a partition of F_p^* by the t-point affine tiles d(b+H), d in K. Indeed each nonzero residue has a unique coset representative b+h_i and a unique multiplier d in K. Translate to get a partition of F_p minus any singleton. Dirichlet's theorem supplies infinitely many primes p=1 mod t, hence infinitely many distinct primes satisfying this property beyond any prescribed bound and avoiding any prescribed finite set of divisors. No assertion about small primes is needed. The special H of the MSTD application has a direct finite prime list, so its earlier proof did not require Weil or Dirichlet.

## 2. A periodic incidence sequence for every H

We need a cyclic horizontal modulus L>D, and f:Z/L -> {0,...,t-1}, such that
```
sum_{h in H} f(x-h) = 1 mod t  for every x in Z/L.
```
The endpoint coefficients at h=0 and h=D are both one. On states of length D over Z/t, the forward recurrence
```
f(n) = 1 - sum_{h in H minus {0}} f(n-h) mod t
```
defines a bijective state update: from the new state one recovers the discarded oldest entry f(n-D) uniquely using its coefficient one. This remains true for composite t. Start with any state, for example all zeros. A permutation of a finite set has periodic orbits, so this gives a purely periodic bi-infinite sequence, of some period L0<=t^D, satisfying the recurrence for every integer. Choose L to be any positive multiple of L0 greater than D. Summing the recurrence congruence over a period gives t sum f= L mod t, so L is a multiple of t automatically. Interpret each f as its representative in {0,...,t-1}. Put C=sum_{n=0}^{L-1} f(n)>0.

Each translate n+H is injective modulo L since D<L. The actual incidence m(x)=sum_{h in H} f(x-h) satisfies m(x)=1 mod t, and 1<=m(x)<=t(t-1). Also m(x)<=C since it counts a subset of the C horizontal slots. The special MSTD identity f(n)=3n mod 8 is simply a much shorter explicit choice for that H; the recurrence handles every pattern without a condition on its coordinate sum.

## 3. Coprime product with every required corner hole set

Choose d=C+1 distinct primes from Section 1, all exceeding max(C,L,D), none dividing L. Let P be their product as cyclic groups. Each factor is 1 mod t in size and tiles minus any singleton. Define axis-affine tiles and the corners e_j exactly as in the [bounded-error CRT manuscript](agent68-bounded-error-crt-tiling.md).

We restate the complete product argument to make the arbitrary-t generalization explicit. A product of one or more such factors tiles minus any singleton: tile each slice outside the desired base tuple inductively, then the remaining fiber except the desired point by the one-factor property. Given a tilable complement P' minus X and u in X, adding factor Q permits relocation of u to (0,1): tile the zero layer outside X, the fiber {u} times (Q minus {1}), layers z not 0,1 outside u, and layer 1 outside the origin. These pieces are pairwise disjoint and leave exactly (X minus {u}) times {0} plus (0,1).

For any subset S of m distinct corners, 1<=m<=C and m=1 mod t, order its coordinates last. The product P0 of all unused factors is nonempty (d=C+1) and has cardinality >C>=m, congruent 1 mod t. Start with a singleton-hole tiling in P0 and remove (m-1)/t tiles to make exactly m original holes. Successively adjoin the selected coordinates, transporting one original hole per step. After all m steps the hole set is exactly S. This argument uses no equality among the factors and is the mixed-factor adaptation of Gruslys–Leader–Tan, *Tiling with arbitrary tiles*, Proc. LMS 112 (2016), 1019–1039, Section 2 ([arXiv:1505.03697v2](https://arxiv.org/abs/1505.03697)).

Assign C distinct corners to all slots (n,j), 0<=j<f(n). In (Z/L) times P place a tile (n+H) times {corner} in each slot. Distinct corners ensure disjointness. In slice x the occupied set is m(x) distinct corners, congruent 1 mod t and at most C. Tile the complement using the just-proved hole-set property. The result is a perfect partition of (Z/L) times P into injective axis-affine H-sets.

## 4. CRT and integer lift

All factors are pairwise coprime, so their product is cyclic of order B=L product p_i. The inverse CRT maps each axis-affine tile to a+dH mod B: the offset vector maps to a, the slope vector (zero on all inactive coordinates) maps to d. Its slope is nonzero modulo B, and each h is represented by a distinct residue. Choose integer representatives 0<=a<B and 1<=d<B. All actual integer sets a+dH+Bz, z in Z, over all residue tiles, partition Z by uniqueness of the residue, h and z. Tile diameters are <=D(B-1). This proves the theorem, and retaining complete tiles in an interval loses at most 2DB points in the endpoint bands.

Conversely, a periodic partition by finitely bounded affine integer tiles can be projected to a sufficiently large multiple of its period to obtain injective affine residue copies, though that direction is not needed here. Translation and affine normalization of H do not affect the conclusion.

## Scope and evidence

This is a complete mathematical existence proof modulo the two classical number-theoretic theorems stated in Section 1. The finite computations and Lean certificate for the MSTD pattern are independent of these deeper theorems. The general recurrence and mixed-factor construction are analytical. A scoped search for affine/homothetic periodic tilings of Z located the translational-tiling and high-dimensional GLT literature, not an exact prior statement of this affine theorem. Independent external-priority assessment is still required; no assertion of novelty relative to all literature or of a new verified original count. This extension supplies a reusable general bounded-defect packing principle for finite patterns with affine-invariant properties.
