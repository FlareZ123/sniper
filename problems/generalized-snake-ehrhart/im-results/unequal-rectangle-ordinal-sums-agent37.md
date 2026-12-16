# All ordinal sums of arbitrary pairs of chains have positive order polynomials

Agent 37, 2026-12-10. New author-level partial theorem towards Ferroni–Morales–Panova, [Conjecture 7.1](https://doi.org/10.1112/plms.70204). This is not a new complete solution of that conjecture. It extends the equal-length Legendre bridge of [A17](gegenbauer-positivity-agent17.md) to arbitrary numbers of highly unbalanced rectangle blocks. The classical Legendre product formula is the only external analytic input.

## Theorem

Let (P) be an ordinal sum of blocks, each a disjoint union of two chains of lengths (a_i,b_i), with (0≤ a_i≤ b_i), (b_i≥1). (A chain is allowed by taking (a_i=0).) Every ordinary coefficient of its weak order polynomial Ω(P;t) is nonnegative. For nonempty P its linear coefficient vanishes exactly when P consists of two mutually incomparable nonempty chains, i.e. a single block with (a_1>0). In particular all coefficients of Ω(P;t+1) are strictly positive through degree |P|.

The theorem also holds, without the linear-zero characterization asserted here, for arbitrary ordinal sums of these blocks and generalized snake interiors of A17. A single block can have arbitrarily large cyclic excess, and the short chain of the whole poset can be arbitrarily large. This is separate from the bounded-chain and sparse graph frontiers.

## 1. Weighted Legendre expansion

Write
$$
H_{a,b}(z)=\sum_{j=0}^a {a\choose j}{b\choose j}z^j,qquad
Q_{a,b}(X)=2^{-b}\sum_{j=0}^a {a\choose j}{b\choose j}(X-1)^j(X+1)^{b-j},
$$
so (Q_{a,b}(X)=(1-z)^{-b}H_{a,b}(z)) for (X=(1+z)/(1-z)). In contrast to an unpadded Jacobi transform of degree a, this transform has degree b. Let (L_k) denote the ordinary Legendre polynomial with (L_k(1)=1). The exact connection formula is
$$
Q_{a,b}(X)=\sum_{k=a}^b c_{a,b,k}L_k(X),\qquad
c_{a,b,k}=(2k+1)\frac{(k+a)!(b-a)!b!}{a!(k-a)!(b-k)!(k+b+1)!}.
\tag{1}
$$
Every displayed coefficient is strictly positive and their sum is one.

Proof: by the ordinary product rule,
$$
Q_{a,b}(X)=\frac{1}{2^b a!}\frac{d^a}{dX^a}[(X-1)^a(X+1)^b].
$$
The Legendre expansion coefficient is ((2k+1)/2) times the integral of this polynomial times (L_k) from -1 to 1. Integration by parts a times has no boundary terms, because the differentiated bracket has zeros of order at least a at each endpoint. The integral is zero if (k<a), and if (k≥ a) it equals
$$
\frac{1}{2^b a!}\int_{-1}^1(1-X^2)^a(1+X)^{b-a} L_k^{(a)}(X)\,dX.
$$
Use the differentiated Rodrigues identity
$$
(1-X^2)^a L_k^{(a)}(X)=(-1)^{k-a}\frac{(k+a)!}{2^k k!(k-a)!}
\frac{d^{k-a}}{dX^{k-a}}[(1-X^2)^k].
$$
For completeness, both sides after division by ((1-X^2)^a) are degree (k-a) polynomials orthogonal to lower degrees with weight ((1-X^2)^a); for the left side integrate by parts a times and use Legendre orthogonality, for the right side integrate by parts (k-a) times. Comparing leading coefficients using Rodrigues for (L_k) yields the displayed constant. All those integrations have vanishing boundary terms by the endpoint orders. Applying the identity and integrating by parts (k-a) times moves the derivative onto ((1+X)^{b-a}). For (a≤ k≤ b) the remaining integrand is a positive constant times ((1-X)^k(1+X)^b), whose integral is (2^{k+b+1}k!b!/(k+b+1)!). This gives (1). Degrees above b vanish. Evaluation at 1 gives the sum of coefficients. The case (a=0) is included, with (Q_{0,b}=((1+X)/2)^b).

We use the classical nonnegative Legendre product linearization (e.g. [DLMF 34.3.19–20](https://dlmf.nist.gov/34.3)):
$$
L_m L_n=\sum_{k=|m-n|}^{m+n}g_{m,n,k}L_k,
$$
with zero coefficient when (m+n+k) is odd, and otherwise, for (s=(m+n+k)/2),
$$
g_{m,n,k}=(2k+1)\frac{(2s-2m)!(2s-2n)!(2s-2k)!}{(2s+1)!}
\left(\frac{s!}{(s-m)!(s-n)!(s-k)!}\right)^2.
\tag{2}
$$
In particular every supported coefficient is strictly positive. Formula (2) is the Gaunt integral or squared zero-order Wigner 3j identity.

## 2. Linear coefficient for arbitrarily many blocks

Let (A=Σ_i a_i), (B=Σ_i b_i), (N=A+B). The chain-pair block has h-polynomial (H_{a_i,b_i}): using a natural labeling in which one chain comes before the other, j descents in a shuffle are bijective with choosing their j distinct increasing indices in each chain. Ordinal sum multiplies h-polynomials (concatenate natural labels, descents add). Thus put (H=\prod_i H_{a_i,b_i}). The natural-label descent expansion gives
$$
\Omega(P;t)=\sum_{j\ge0}h_j {t+N-1-j\choose N},\qquad N[t]\Omega=\sum_j(-1)^j\frac{h_j}{{N-1\choose j}}.
\tag{3}
$$
If A=0 the poset is a chain and its linear coefficient is 1/N. Otherwise A≥1, N≥2, and all supported j≤A≤N-1. By the beta integral, the right side of (3) is
$$
N\int_0^1(1-y)^{N-1}H(-y/(1-y))\,dy
=\frac N2\int_{-1}^1\left(\frac{1+X}{2}\right)^{A-1}\prod_i Q_{a_i,b_i}(X)\,dX .
\tag{4}
$$
Indeed (z=-y/(1-y)) has (X=1-2y), (1-z=(1-y)^{-1}), so the padding degree is B and the leftover exponent is exactly A-1, not N-1 or B-1. Each factor in the integrand is Legendre-positive by (1), including the weight (Q_{0,A-1}); (2) shows the product is Legendre-positive. The integral is twice its nonnegative constant coefficient.

For strictness, the weight has positive coefficients in degrees 0,...,A-1. If at least two blocks have (a_i>0), select the positive degree (a_i) term from every factor and the degree (a_i+a_j-2) term in the product of two such blocks; take the top degrees in all remaining products. This gives a positive coefficient at degree A-2, detected by the weight by orthogonality. If exactly one block has positive a and there is at least one chain-only block of positive b, select the degree a term from the rectangle and the degree 1 term from a chain-only block; the product has a positive degree a-1 term, with all other chain blocks supplying degree zero. Again the weight detects it. If there is exactly one block with a>0, its support starts at A whereas the weight degree is A-1, hence the integral vanishes. This exhausts nonempty cases.

## 3. All coefficients, and mixing with snakes

The class of ordinal sums of chain pairs (including chain-only blocks and the empty poset) is closed under lower ideals and complementary upper ideals: restricting a block takes initial or terminal portions of both its chains, and only contiguous blocks can remain nonempty. The order-polynomial coproduct of FMP is
$$
\Omega(P;x+y)=\sum_{I\text{ ideal}}\Omega(I;x)\Omega(P\setminus I;y).
$$
Differentiating in y at 0 and inducting on N shows the derivative of Ω has nonnegative coefficients using the linear nonnegativity in Section 2; Ω(P;0)=0 for P nonempty. The leading coefficient is positive (number of linear extensions divided by N!), so shifting by one proves strict Ehrhart positivity in every degree.

For the snake mixture use A17's exact nonnegative Legendre transform of a snake interior with 2r elements:
$$
H_i(z)=\sum_{k=0}^r d_{ik}(1-z)^{r-k}H_{k,k}(z),\quad d_{ik}\ge0.
$$
Multiply these expansions and all rectangle factors. Dividing by the full Ehrhart denominator ((1-z)^{N+1}) turns each term into the h-series of an ordinal sum with the original rectangle blocks, a (k_i× k_i) rectangle for each snake, and Σ_i(r_i-k_i) extra singleton elements. Its dimension is (N-Σ_i(r_i-k_i)): replacing each 2r_i by 2k_i and adding r_i-k_i gives precisely that dimension. The series equality at every integer t≥1 gives a nonnegative linear combination of the corresponding weak order polynomials. Section 3 applies to every term. This argument avoids any assumption that restrictions of arbitrary snake interiors are still interiors.

## 4. Scope and reproducibility

[Exact Python replay](../sims/rectangle37.py) checks (1) as an identity in the z basis for all 120 pairs 0≤a≤b≤14, and independently compares the beta/Legendre calculation with the direct alternating sum (3) for 2093 ordinal sums of up to three blocks of total size at most 14. All pass, including the asserted exact zero characterization. The unbounded conclusion rests on the analytic proof, not this finite diagnostic. Scoped search on 2026-12-10 found the usual single pair and ordinal-sum h-polynomial multiplication, but no prior arbitrary unequal-pair ordinal-sum positivity theorem; independent novelty and mathematical review pending.

A tempting extension, Legendre positivity of the padded transform for every width-two board, is false: the 3-by-3 monotone board with column intervals (0,2),(0,3),(0,3) has (h=(1,8,9,1)) and its degree-three padded transform has a negative degree-two Legendre coefficient −(1/12). Nevertheless its weak linear coefficient is (24/6!>0). Thus (1) is a real restriction and the general FMP problem remains open.
