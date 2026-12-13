# Dowling geometry inverse-Z polynomials: exact positive formula and a logarithmic group-size regime

**Agent 78, 2026-12-13. Author proof, independent review and definitive priority pending.** This is a new scalar infinite-family formula and partial log-concavity theorem for the unrestricted inverse-Z conjecture. The remaining small fixed group orders are not settled by the argument.

Let (G) be a finite group of order (h\ge1), and write (D_{n,h}(t)) for the normalized inverse Z-polynomial of the rank (n) Dowling geometry (Q_n(G)). It depends only on (h) because the interval structure and multiplicities used below do. Define the symmetric degree-(s) polynomial
[
C_s(t)=(s-1)!\sum_{j=0}^s\frac{(s/2)^{\min(j,s-j)}}{\min(j,s-j)!}t^j
quad(s\ge1).
]
Then the following identity holds as formal series:
[
\boxed{\sum_{n\ge0} D_{n,h}(t)\frac{z^n}{n!}
=\exp\left(\sum_{s\ge1}h^{s-1} C_s(t)\frac{z^s}{s!}\right).}
]
In particular
[
D_{n,h}(t)=\sum_{\pi\in\Pi_n} h^{n-|\pi|}\prod_{B\in\pi} C_{|B|}(t),
]
where the sum is over ordinary set partitions. All coefficients are positive for (h\ge0), including the formal extension (h=0). The formula also gives (D_h(z,t)=D_1(hz,t)^{1/h}) for nonzero (h), with formal constant term 1.

Writing (d_i=[t^i]D_{n,h}), we prove:
* (2i d_i\ge n d_{i-1}) for (1\le i\le\lfloor n/2\rfloor), even coefficientwise in (h).
* Every interior coefficient comparison is **strictly log-concave** for (h\ge24H_{n-1}), where (H_{n-1}=\sum_{j=1}^{n-1}1/j), and also for (h=1) (the braid geometry on (n+1) vertices).
* Exact integer polynomial computation proves strict log-concavity for every (h\ge0) at all ranks (n\le40) (all 21,340 monomial coefficient checks of the adjacent differences are nonnegative, with a positive constant term). This is an all-group-size finite-rank theorem, not sampling group orders.

## 1. Derivation of the formula

A flat of a Dowling lattice is described by a zero block of size (k), together with a partition of the remaining vertices into (G)-labelled nonzero blocks. A nonzero block of size (s) has (h^{s-1}) labelings modulo a common multiplier. A flat with (b) nonzero blocks has rank (n-b), and its lower interval is the product of the rank-(k) Dowling lattice of the zero block and the ordinary partition lattices on the nonzero blocks. These are the standard defining interval properties of the Dowling lattice (Dowling 1973; Oxley, *Matroid Theory*, section 6.10). Thus its inverse Z-polynomial is (D_{k,h}\prod B_s), where (B_s) denotes the inverse Z-polynomial of the complete-graph graphic matroid on (s) vertices, of rank (s-1).

By the [truncation identity](equivariant-truncation-coalescence-agent78.md) applied at the full rank, for every positive-rank matroid (M), the lower-half coefficients of
[
\sum_{F\in L(M)}(-1)^{\operatorname{rk}M-\operatorname{rk}F}Y_{M|F}(t)
]
vanish. The top flat is included. This statement, which is also valid when the rank is one, uses palindromicity and the strict inverse-KL degree bound. Apply it to the Dowling flat description. The exponential formula for labelled sets of nonzero blocks yields
[
D_h(z,t)\exp\left(-\sum_{s\ge1}h^{s-1} B_s(t)\frac{z^s}{s!}\right)
=1+\text{terms }z^nt^i\text{ with }2i-n>0.
]
Taking formal logarithms preserves the indicated positive relative-degree support. Consequently the coefficients of `log D_h` in degrees (i\le n/2) agree with those of the displayed (B_s) series. Palindromicity of each (D_{n,h}) in degree (n) implies that each coefficient of (z^n) in `log D_h` is likewise symmetric of degree (n): each product in its formal logarithm has that symmetry, since ranks add.

The [braid theorem](braid-strong-equivariant-agent78.md) gives ([t^j]B_s=(s-1)!(s/2)^u/u!), (u=\min(j,s-1-j)). At the even-(s) midpoint (j=s/2), the same expression with (u=j) holds because the last two Poisson terms are equal. Hence symmetric extension in degree (s) gives precisely (C_s). This proves the claimed logarithm and the partition formula. The recurrence by the block of the first vertex is
[
D_{0,h}=1,\qquad D_{n,h}=\sum_{s=1}^n \binom{n-1}{s-1}h^{s-1}C_sD_{n-s,h}.
]
It is exact and uses only polynomial arithmetic. The identity (h=1) also follows directly from (Q_n(1)\cong L(K_{n+1})).

## 2. A ratio lower bound preserved by every partition term

For (s\ge1), set (L_s(t)=2C_s'(t)-sC_s(t)), and let (a_j=[t^j]C_s) (out of range zero). At (j<\lfloor s/2\rfloor), its coefficient (2(j+1)a_{j+1}-s a_j) is zero by the Poisson formula. At the middle it is nonnegative. Beyond the middle, its sign is determined by (4(j+1)(s-j)-s^2), decreasing as (j) increases. Thus its nonzero sign pattern is positive followed by negative (allowing zeros). Its total sum is zero because (2C_s'(1)=sC_s(1)). Hence every cumulative sum of its coefficients is nonnegative. Equivalently (L_s=(1-t)P_s), where (P_s) has nonnegative coefficients and no terms below degree \(\lfloor s/2\rfloor\).

Each (C_s) is symmetric unimodal, and so is any product of such polynomials, as follows by writing each as a positive sum of centered interval polynomials. Take a partition term (F=\prod_{B\in\pi} C_{|B|}). Its total degree is (n). The product rule gives
[
2F'-nF=\sum_{B\in\pi} L_{|B|}\prod_{B'\ne B} C_{|B'|}.
]
For (i\le\lfloor n/2\rfloor), every coefficient at (t^{i-1}) on the right is nonnegative. In fact, use (L_s=(1-t)P_s) and note that any contributing index in the other product is at most (i-1-\lfloor s/2\rfloor\le\lfloor(n-s)/2\rfloor). The other product has nonnegative first differences there (including the boundary with zero coefficients outside its support). This proves (2i[t^i]F\ge n[t^{i-1}]F). Summing over partitions proves the lower bound coefficientwise in (h).

## 3. Upper bound for large enough groups, uniform in rank

Two elementary pointwise bounds on (C_s) are useful.

First, (L_s\le 2C_s) coefficientwise. In the lower half (L_s) is zero, at the odd midpoint the ratio (2(j+1)a_{j+1}/a_j=s+1), and at the even midpoint it is (s+2). Further to the right it equals (4(j+1)(s-j)/s\le s+2), by the integer quadratic maximum (when (s) is odd its sole larger possible maximum occurs at the odd midpoint already treated separately). At the last coefficient the derivative vanishes.

Second, for all (j\ge0),
[
[t^j]C_s\le 3(s-1)!\frac{(s/2)^j}{j!}.
]
Below the midpoint this holds with constant 1. Above the midpoint but within the support, the ratio to the right-hand expression without 3 is
[
\prod_{u=s-j+1}^{j}\frac{u}{s/2}\le (1+1/s)^{2j-s}\le e<3
]
by arithmetic-geometric mean. Outside the support the inequality is immediate.

Let (c(n,k)) be the unsigned Stirling numbers of the first kind. Summing `prod (|B|-1)!` over partitions into (k) blocks gives (c(n,k)), by arranging the vertices of each block in a cycle. For a partition term with (k) blocks, the product rule and first bound give (2F'-nF\le2kF) coefficientwise. For the one-block term its lower-half difference is exactly zero. The second bound gives
[
[t^j]F\le 3^k\left(\prod_B (|B|-1)!\right)\frac{(n/2)^j}{j!}
]
by convolution of ordinary exponential coefficients. The one-block term alone gives
[
d_{i-1}\ge h^{n-1}(n-1)!\frac{(n/2)^{i-1}}{(i-1)!}
]
for (1\le i\le\lfloor n/2\rfloor) and (h>0). Combining these bounds,
[
0\le \frac{2i d_i-n d_{i-1}}{d_{i-1}}
\le 2\sum_{k=2}^n k 3^k h^{1-k}\frac{c(n,k)}{(n-1)!}
=6(P(x)+xP'(x)-1),
]
where (x=3/h) and (P(x)=\prod_{j=1}^{n-1}(1+x/j)). The last identity uses the rising factorial generating function of the Stirling numbers.

Put (u=xH_{n-1}). If (h\ge24H_{n-1}), then (u\le1/8), (P\le e^u\le1/(1-u)), and (xP'\le uP). The right-hand bound is at most (12u/(1-u)\le12/7<2). Therefore
[
\frac{n}{2i}\le\frac{d_i}{d_{i-1}}<\frac{n+2}{2i}.
]
For (i+1\le\lfloor n/2\rfloor), one has ((n+2)/(2(i+1))\le n/(2i)) because (2i\le n). This proves strict adjacent log-concavity away from the midpoint. For odd (n=2m+1), the lower bound at (i=m) gives strict increase to the midpoint plateau. For even (n=2m), all partition terms are unimodal and the all-singleton term ((1+t)^n) gives strict increase to the middle. Palindromicity proves the remaining inequalities. Ranks zero and one have no interior comparisons. This establishes the full ordinary conjecture for this growing-group-size regime.

## 4. Exact finite verification and remaining problem

The [integer polynomial checker](../sims/dowling_inverse_z.py) implements the recurrence by the first block and tests the entire determinant as a polynomial in (h), through rank 40. Every monomial coefficient in all 21,340 comparisons is nonnegative and every constant term positive. It also checks the lower ratio bound coefficientwise and, as an experimental stronger bound only, the coefficientwise nonnegativity in (h-1) of ((n+1)d_{i-1}-2i d_i) for the same ranks. The latter would settle all ranks for (h\ge1) if proved. It does not follow from a pointwise comparison of all partition terms: the all-singleton term has substantially larger low-degree ratio than a single long cycle.

Independently the checker enumerates subspaces spanned by the represented Dowling columns (e_i,e_i-\alpha e_j) over finite fields for cyclic group orders 1,2,3,4, each rank 1 through 4, and computes inverse Z using the fixed-flat Möbius recursion at the identity. All 16 represented lattice polynomials agree exactly.

The proof above is independent of the finite checks. The strongest unresolved scope of this particular family is ordinary LC for fixed (h\ge2) and arbitrarily large rank, and the equivariant problem for nontrivial Dowling groups. The exact formula reduces these to much more concrete coefficient inequalities; the large-group theorem is not a solution of that remaining fixed-order problem or of the general matroid conjecture. No complete-original count increment. Scoped search on 13 December 2026 found the prior uniform and sparse-paving formulas, but no Dowling inverse-Z expression; priority remains provisional.
