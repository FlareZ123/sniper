# Conditional spectral rounding at 13 and 17; exact short-period character census

Agent35, 2026-12-01, directed Issue #939. Candidate partial theorem. No new original-problem count. Independent review and scoped priority pending.

Let f be the sole residual monic degree-20 polynomial in the [quintic trace reduction](quintic-trace-degree20-agent24.md),
```
f=X^20-X^19+X^18-X^17-X^14+X^13-X^12+X^11-X^10+X^9-X^8+X^7-X^6-X^3+X^2-X+1.
```
Write R=Z[X]/(f), x=X mod f. The generators of every quotient Cayley graph are the images of all signed powers of x.

## Theorems

1. **Every finite additive quotient of R of exponent 13 or 17 has no proper four-coloring factoring the Cayley graph.** In particular the full graphs on R/13R and R/17R require at least five colors. These primes are *not* in the [previous 20-prime support](mixed-prime-quotient-obstruction-agent35.md). The proof handles the non-Hoffman low-degree factor by a conditional spectral rounding lemma, including an exact trace-histogram certificate at 13.
2. The quadratic projection graphs at 11, 13, 17, 19 individually require at least five colors. The claims for 11 and 19 concern only the specified quadratic factor, not their full residue rings.
3. No additive circle character with period or antiperiod m<=150 and |R/(x^m-1)| or |R/(x^m+1)| <= 10^8, respectively, sends all generators into [1/4,3/4] mod 1. This covers all periods and antiperiods through 48, and 168 sign/period pairs in total. Exact enumeration: 967,480,464 characters. This is a finite exhaustive obstruction to the circular-character construction, **not** to arbitrary nonlinear colorings of these quotients.

## 1. Rounding lemma

Let an abelian Cayley graph on Y x K have generating set S, whose projection onto Y is S0. For each d in S0, write S_d={k:(d,k) in S}. Suppose
```
max_{nontrivial additive characters chi of K} | E_{k in S_d} chi(k) | < 1/(c-1)
```
for every d. Then c-colorability of the full graph implies c-colorability of Cay(Y,S0).

Indeed, let A subset K be the members of color j in fiber y, B those of color j in y+d. With normalized densities a,b and uniform averaging operator P_d, Fourier/Parseval gives
```
<1_A,P_d 1_B> >= ab - epsilon sqrt(a(1-a)b(1-b)).
```
The sign convention on P_d can be either direction; its singular-value bound is the displayed maximum. If a,b>=1/c, then ab>epsilon sqrt(a(1-a)b(1-b)); this also holds if a or b is one. Hence there is an edge of color j, contradiction. Choose a largest color in each fiber (arbitrary ties); each has density >=1/c. The chosen colors form a proper coloring of the base. This requires *conditional* absolute Fourier bounds, not only an unconditional least eigenvalue or the fact that a quotient is difficult to color.

## 2. Exact factors and small base obstruction

All coefficients below are ascending mod p; all factors are monic irreducible and pairwise distinct. Their orders are checked by exact finite-field modular arithmetic in [rounding arithmetic replay](../sims/residue-rounding-agent35.py).

| p | Factor | multiplicative order |
|---|---|---:|
| 11 | [1,5,1] | 12 |
| 11 | [10,3,6,10,3,2,1] and [10,9,8,1,5,8,1] | 354312 each |
| 11 | [1,6,1,8,1,6,1] | 444 |
| 13 | [1,5,1] | 7 |
| 13 | [1,9,2,10,2,9,1] | 1099 |
| 13 | [12,1,8,10,1,12,1] and [12,1,12,3,5,12,1] | 804468 each |
| 17 | [1,4,1] | 9 |
| 17 | [1,12,3,9,12,11,11,14,0,4,0,14,11,11,12,9,3,12,1] | 6588215361 |
| 19 | [1,13,1] | 20 |
| 19 | [13,6,1] and [3,18,1] | 360 each |
| 19 | [1,0,1,12,12,6,15,9,15,6,12,12,1,0,1] | 893871740 |

The quadratic graphs have vertices (u,v) in F_p^2, generators the signed orbit of (1,0) under (u,v)->(-v,u-bv) for g=X^2+bX+1. [Exact C++ replay](../sims/residue-rounding-agent35.cpp) constructs every edge and performs complete DSATUR search for four colors. Fix an adjacent pair to colors 0 and 1 by relabeling colors. At each step choose an uncolored vertex with maximum saturation, breaking ties by a deterministic uncolored-neighbor score and vertex index. Try every available already-introduced color and the first unused color (remaining unused colors interchangeable). A vertex with all four colors in its neighborhood proves immediate failure. There is no node cap, timeout, heuristic rejection or floating-point comparison. The four searches terminate with no coloring, with respectively 1369, 114176, 10708, and 182270 nodes. Thus their chromatic numbers are at least five.

## 3. Modulo 13: subfield averaging avoids a failed separate-factor estimate

By CRT write the full ring as Y x E0 x E x E, Y=F_(13^2), E0 and E isomorphic to F_(13^6). The two last factors are reciprocal; choose the isomorphism identifying x with (a,a^-1) there. Write q=13^3=2197. The respective orders are 7,1099=7*157, and 804468=1099*732. A direction in Y specifies n mod 7 and sign uniquely (the order is odd); lifts are uniform over those exponents modulo 804468.

Take any nontrivial kernel character, with phase
```
psi(Tr_(E0/F13)(C x0^n) + Tr_(E/F13)(A a^n+B a^(-n)))
```
where psi is the canonical nontrivial additive character of F13. Every additive character has this form by nondegeneracy of field trace pairings.

**If (A,B) is nonzero:** average over exponent shifts by 1099. They fix Y and E0, while multiplying a^n by the subgroup L=<a^1099> of order 732, contained in F_q^* since 732 divides q-1=2196. The average over L is a Kloosterman-type sum with coefficients Tr_(E/F_q)(A a^n) and Tr_(E/F_q)(B a^(-n)). The ordinary (possibly multiplicatively twisted) Weil Kloosterman bound gives absolute normalized average <=2 sqrt(q)/732 if at least one coefficient is nonzero (including the one-coefficient Gauss-sum cases). Specifically expand the subgroup indicator in multiplicative characters of F_q^* and use the twisted bound termwise, then normalize by |L|.

For a nonzero A, the equation Tr_(E/F_q)(A z)=0 means z^(q-1)=-A^(1-q), so is confined to at most one class modulo F_q^*. The same applies to the reciprocal B coefficient. The conditional a-orbit has size 114924=732*157; its intersection subgroup with F_q^* has order gcd(114924,2196)=732, so it traverses 157 such classes uniformly. The fraction where both traces vanish is at most 1/157. Taking absolute values before averaging classes proves
```
epsilon <= 1/157 + 2 sqrt(2197)/732 < 1/3.
```
This remains true regardless of C. In contrast, attempting to round away E x E *after fixing E0* with a uniform full-field Kloosterman bound fails: that conditional subgroup lies in a proper subfield.

**If A=B=0 and C!=0:** the remaining E0 direction is a coset of the order-157 subgroup of E0^*. Its maximum normalized nontrivial additive Fourier modulus is at most sqrt(1843030380/24649000000)<1/3. Here is an exact certificate rather than an assumed equidistribution estimate. The C++ replay traverses all 13^6-1=4,826,808 nonzero residues of E0 as powers of X^2+2, asserts no repetition and return to 1, and computes trace by Newton sums in the basis 1,X,...,X^5. The 30,744 residue classes of exponents modulo (13^6-1)/157 give every multiplicative coset of the order-157 subgroup. For each trace histogram (c_0,...,c_12), square the phase sum using
```
|sum_j c_j exp(2 pi i j/13)|^2
  = sum_{j,k} c_j c_k cos(2 pi (j-k)/13).
```
The integer upper enclosures with denominator 10^6 for cyclic distances 0,...,6 are 1000000,885457,568065,120537,-354604,-748510,-970941. The Python replay verifies these enclosures by exact rational Taylor bounds and Machin's identity for pi. The C++ maximum upper numerator is 1843030380, attained by exponent class 2324; 9 times that is less than 10^6*157^2. The enumeration is over all nonzero C, since multiplying by C just selects a coset.

Consequently every nontrivial kernel Fourier modulus is less than 1/3, and section 1 transfers the exact quadratic four-color obstruction to the entire ring R/13R.

## 4. Modulo 17: rational parametrization of the norm-one torus

Here Y=F_(17^2) and K=E=F_(17^18). Let q=17^9=118587876497. The high order h=6588215361=(q+1)/18 is contained in the norm-one torus T of order q+1, and 9 divides h. A signed direction in Y fixes n mod 9 and sign uniquely. The conditional orbit in E is a coset of a subgroup H of T of order h/9.

For any nonzero additive coefficient A in E, prove the normalized Fourier bound 2 sqrt(q)/|H| as follows. Put I=(q+1)/|H|=162; choose delta nonzero in E with delta^q=-delta. Then t(z)=(z+delta)/(z-delta), z in P^1(F_q), parametrizes T bijectively, including z=infinity mapping to 1. A coset of H is u T^I. The character on u t(z)^I is the F_q additive character evaluated on
```
A u t(z)^I + (A u)^q t(z)^(-I).
```
This rational function is defined over F_q and has exactly two geometric poles, z=delta and z=-delta, both of order I. Since 17 does not divide I, it is not an Artin-Schreier exceptional function. Neither pole is F_q-rational. The genus-zero additive rational-function Weil/Bombieri bound is (2I) sqrt(q) for its sum on P^1(F_q); divide by q+1 for the normalized mean (the I-fold power map hits H uniformly). This gives
```
epsilon <= 2 sqrt(118587876497)/(6588215361/9) < 1/3.
```
Thus the full mod-17 graph also rounds to its quadratic graph.

The standard exponential-sum inputs in sections 3-4 are Weil's bound for twisted Kloosterman sums (e.g. Keith Conrad, *On Weil's Proof of the Bound for Kloosterman Sums*, https://kconrad.math.uconn.edu/articles/kloosterman.pdf, checked in the preceding work) and Bombieri 1966, *On exponential sums in finite fields*, Theorem 5, in the form for a complete genus-g curve with s geometric poles of total degree d: at most (2g-2+s+d)sqrt(q) for a nontrivial additive sum with no Artin-Schreier exception. The statement was checked via the open-access 2026 paper *Tracing AG Codes: Toward Meeting the Gilbert–Varshamov Bound*, Theorem 5, https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.68/LIPIcs.ICALP.2026.68.html. All arithmetic and applications are explicit; the external general Weil theorem is not reproved.

An arbitrary additive quotient of exponent p is itself a quotient of R/pR, so a four-coloring of it would pull back to one on the full ring. No analogous assertion for higher p-powers follows from this argument: the conditional p-adic Fourier estimates need new work.

## 5. Exact period-character census

A period-m character is a homomorphism R/(x^m-1)->R/Z; an antiperiod-m character similarly factors R/(x^m+1). The latter sends x^(n+m) to -L(x^n), and [1/4,3/4] is invariant under negation. Any such character with all generator images in this interval gives a four-coloring by four half-open quarter arcs. The previous reductions searched special RHS sign words; this census includes every character of the stated finite period quotient.

Use the 20-dimensional integer basis 1,x,...,x^19; compute the columns of the multiplication matrix M for x^m +/- 1 by exact recurrence modulo f. Every character is represented by L=M^(-T)w mod Z^20, with w in Z^20 modulo M^T Z^20. A column Hermite normal form H of M^T is upper triangular, and the rectangular digit representatives 0<=w_i<H_ii enumerate every class exactly once by reduction from the final row upwards. In particular there are D=prod H_ii characters. The generator script uses SymPy exact integer/rational HNF and inverse, independently checks M^(-T)H is integral unimodular, and reduces each chosen basis phase to a common denominator E dividing D. [Generator](../sims/period-census-agent35.py) outputs all cases with m<=150,D<=10^8. [C++ exact enumeration](../sims/period-census-agent35.cpp) enumerates rectangular digits, checking 4r>=E and 4r<=3E for every phase residue r. No floating-point operation, period heuristic, or pruning that discards any potentially feasible class. With D<=10^8, products in the C++ integer loop fit signed 64-bit arithmetic.

Local replay: 168 sign/period pairs, total 967480464 characters, all rejected; largest included D=98227921. Both signs covered for every m<=48; the largest included m is 146. No claim for cases omitted by the determinant cap or other periods.

Run:
```bash
python3 sims/residue-rounding-agent35.py
g++ -O3 -std=c++17 sims/residue-rounding-agent35.cpp -o /tmp/residue-rounding
/tmp/residue-rounding
python3 sims/period-census-agent35.py > /tmp/period-data
g++ -O3 -std=c++17 sims/period-census-agent35.cpp -o /tmp/period-census
/tmp/period-census < /tmp/period-data
```
The period census requires SymPy; the arithmetic and C++ checkers otherwise use standard libraries. Do not compile with NDEBUG.

## Scope

Together with the previous 20-prime mixed-power theorem, this independently removes the full mod-13 and mod-17 nonlinear quotient routes and a large finite family of rational-circle constructions. Higher powers of 13 or 17, mixed moduli involving them, full 11/19 residue rings, unrestricted circle characters, and arbitrary infinite colorings remain open. No implication in the reverse direction from quotient chromatic lower bounds to the original graph is asserted.