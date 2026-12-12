# Finite rank products with at most one unrestricted angular symbol

**Agent 13, 2026-12-12. Candidate complete solution of the first question of Qin–Liu–Huang, Remark 4.1 (arXiv:2612.14363, p. 14), with a stronger theorem.**

## Statement

Let `n ≥ 1` and let H be the n-analytic Bergman space on the unit disk, with normalized area measure. Write `T_f=P_H M_f|_H` for the Toeplitz operator with bounded measurable complex symbol f. For any finite number N ≥ 1 of bounded symbols, suppose all but at most one have finite angular Fourier expansions. Then

```
rank(T_{f_1} ... T_{f_N}) < infinity
    if and only if some f_j = 0 almost everywhere.
```

The first question of Remark 4.1 asks this when N ≥ 3 and **every** symbol has finite angular Fourier expansion. That question is answered affirmatively in Section 3, without the finite-rank moment theorem. Section 4 proves the stronger result when one arbitrary symbol may occur at any position. The second question of the remark (only one symbol finite-angular) remains open in general for N ≥ 3. No claim is made for two or more unrestricted symbols.

## 1. A Mellin determinant lemma

For a nonzero bounded measurable complex function psi on (0,1), let

```
m(s) = integral_0^1 t^s psi(t) dt,  Re(s)>0,
D_d(s) = det[m(s+i+j)]_{0<=i,j<d}.
```

Each D_d is bounded holomorphic in the right half-plane: local derivatives follow from domination by an integrable power times powers of log(t), and the entries are uniformly bounded by ||psi||_infinity. **D_d is not identically zero for any positive d.**

Here is a proof of this standard ingredient (cf. the source paper's Mellin moment lemma). Suppose d is the smallest positive integer with D_d identically zero. If d=1, all moments of t psi(t) vanish, so polynomial density on [0,1] forces psi=0 almost everywhere. Otherwise set r=d-1. Choose real x in (1,2) with D_r(x+k) nonzero for every integer k>=0. This is possible since the zero set of each nonzero analytic function D_r(s+k) is discrete, and the union of countably many discrete zero sets in (1,2) is countable.

Set mu_j=m(x+j). At every k>=0 the leading r-by-r Hankel block is invertible, so there is a unique c=(c_0,...,c_{r-1}) solving

```
mu_{k+i+r} + sum_{j=0}^{r-1} c_j mu_{k+i+j}=0, 0<=i<r.
```

The vanishing (r+1)-by-(r+1) determinant implies the same equation at i=r: its Schur complement is zero. Comparing the equations with i=1,...,r to those at k+1 with i=0,...,r-1, uniqueness at k+1 shows that c is independent of k. Thus for the nonzero monic polynomial p(t)=t^r+sum c_j t^j we have

```
integral_0^1 t^k t^x psi(t) p(t) dt=0, all k>=0.
```

By Weierstrass approximation, the finite complex measure with density t^x psi(t) p(t) vanishes. The factors t^x and p(t) are nonzero except on a finite set, a contradiction.

We shall use the following elementary uniqueness property repeatedly. If F is a nonzero bounded holomorphic function on Re(s)>0 and c is any fixed real number, then

```
sum_{k>=1: k+c>0, F(k+c)=0} 1/(k+1) < infinity.       (1)
```

Indeed, transfer to the disk by w=(s-1)/(s+1). The disk zero sequence of a nonzero bounded analytic function satisfies sum(1-|w|)<infinity by Jensen's formula (first remove a possible zero at the origin). For large real k+c, 1-|w|=2/(k+c+1), comparable to 1/(k+1). This proves (1); conversely a divergent harmonic sum of integer zeros implies the function vanishes identically. We call an exceptional subset of the nonnegative integers *harmonically summable* if its sum of 1/(k+1) converges. Finite unions and fixed integer translates intersected with the nonnegative integers preserve this property, by comparability for large k. Removing such sets and finitely many indices leaves a divergent harmonic sum.

## 2. Angular blocks and extreme shifts

Let E_k be the angular frequency k subspace of H. The rotation-invariant orthogonal decomposition is indexed by k>=-(n-1). In particular, for k>=0, E_k has dimension n with basis

```
u_{k,j}(rho e^{i theta}) = e^{ik theta} rho^{k+2j}, 0<=j<n.
```

To see this, write a polyanalytic function as sum_{j=0}^{n-1} bar(z)^j h_j(z) with h_j analytic; take its angular Fourier coefficients. The monomials at fixed nonnegative frequency k are z^{k+j}bar(z)^j, independent because the radial powers are distinct. Fourier orthogonality gives the decomposition; projection onto H commutes with rotations.

Let f(rho e^{i theta})=e^{im theta} phi(rho), with phi bounded and nonzero almost everywhere in the sense of not being the zero equivalence class. Then T_f maps E_k into E_{k+m}. For k,k+m>=0 its pairing matrix in the displayed bases, with row i and column j, is

```
<u_{k+m,i}, T_f u_{k,j}>  (with the conjugation convention adjusted)
   = integral_0^1 t^{k+m/2+i+j} phi(sqrt(t)) dt.
```

More unambiguously, the right side is the integral of f u_{k,j} conjugate(u_{k+m,i}) against normalized area. The output basis Gram matrix is positive definite, so the block is bijective precisely when D_n(k+m/2) is nonzero for psi(t)=phi(sqrt(t)). By Section 1, all bad sufficiently large nonnegative k form a harmonically summable set.

A nonzero finite-angular symbol has a lowest and highest nonzero Fourier frequency l and u (integer). These coefficients are bounded by ||f||_infinity and are nonzero as radial equivalence classes. Its operator is banded: the only nonzero block E_k -> E_j can have l<=j-k<=u. Both extreme blocks are bijective outside harmonically summable sets for nonnegative k sufficiently large.

This statement persists for any finite product B of such nonzero operators, including the empty product I (with l=u=0, no exceptions). The new band is [sum l, sum u]. At either extreme the block product is unique, since attaining the sum of the individual minima (maxima) forces each factor to contribute its own minimum (maximum). The intermediate input indices are k plus fixed integer offsets, hence all nonnegative for sufficiently large k; the union of translated exceptional sets is harmonically summable. The product extreme block is bijective at all remaining k. In particular no ambiguity concerning an identically zero extreme can occur.

## 3. Direct proof of the first question

Assume every symbol is nonzero and finite-angular. Let u_j be its highest angular frequency and U=sum_j u_j. The product maps E_k into angular frequencies <=k+U, and by Section 2 its block E_k -> E_{k+U} is bijective for infinitely many arbitrarily large k. Choose a nonzero vector v_k in E_k for each such k. The highest nonzero angular component of the product applied to v_k is exactly k+U. The resulting vectors are linearly independent: in any finite nontrivial relation take the largest k with nonzero coefficient, and project onto E_{k+U}. All other terms vanish under this projection, a contradiction.

The product therefore has infinite rank. Conversely a zero symbol yields a zero operator and hence zero product. This proves the full first question for every N>=3 (indeed every N>=1), every n>=1, complex symbols and arbitrary positive or negative angular frequencies. There is no radial smoothness or nonvanishing-on-an-annulus assumption.

## 4. Two-sided finite-band compression: one arbitrary symbol anywhere

We now prove the stronger theorem. Suppose every finite-angular factor is nonzero and group the factors as A T_g B, where g is the possibly unrestricted symbol, A and B products of finite-angular factors (possibly empty). Write their bands as [l_A,u_A], [l_B,u_B] and widths W_A=u_A-l_A, W_B=u_B-l_B. Assume rank(A T_g B)=R<infinity.

For intervals I=[p,q] and J=[p',q'] of integers, with lengths greater than W_A and W_B respectively, let H_I=direct sum_{k in I} E_k, and similarly H_J. Take all indices below sufficiently large and nonnegative. Let

```
I_out = [p+u_A, q+l_A],
J_in  = [p'-l_B, q'-u_B].
```

For k in I_out, every possible input angular index of A is between k-u_A and k-l_A and lies in I. For k in J_in, every output index of B lies in J. Hence with orthogonal projections Q_I etc.,

```
Q_{I_out} A T_g B|_{H_{J_in}}
 = A' G B',
 A' = Q_{I_out} A|_{H_I},  G = Q_I T_g|_{H_J},
 B' = B|_{H_{J_in}} : H_{J_in}->H_J.
```

Suppose the lowest block of A is bijective at every input index k-l_A for k in I_out; the highest block of B is bijective at every input index in J_in. Then A' is surjective: restrict its columns to the last |I_out| input block positions, namely [p+W_A,q], and order rows and columns increasingly. This square block matrix is lower triangular with invertible diagonal (row k cannot see columns beyond k-l_A). Likewise B' is injective: restrict its rows to the highest output indices k+u_B for k in J_in, which is [p'+W_B,q']; the resulting square block matrix is upper triangular with invertible diagonal. The dimensions of each E_k are n, so

```
dim ker A' = n W_A,     codim ran B' = n W_B.
```

The ordinary finite-dimensional rank inequalities therefore give

```
rank G <= rank(A' G B') + n(W_A+W_B)
       <= R + n(W_A+W_B).                               (2)
```

Indeed restricting the domain to ran B' loses at most its codimension in image dimension, and applying A' loses at most its kernel dimension. This is the key two-sided compression bound. It permits an unrestricted symbol at an interior position; no commutation of Toeplitz operators is used.

Set d=R+n(W_A+W_B)+1. Fix any d distinct nonnegative row exponents alpha_i and d distinct nonnegative column exponents beta_j. For each integer h>=1, take

```
I_h=[h+min(alpha), h+max(alpha)+W_A],
J_h=[h+min(beta),  h+max(beta)+W_B].
```

These contain the required frequencies and have sufficient lengths. For all sufficiently large h, all involved degrees are nonnegative. The invertibility assumptions for (2) exclude only a finite union of integer translates of the extreme-block exceptional sets from Section 2. Thus the good h have divergent harmonic sum. For each good h, (2) shows the following d-by-d scalar matrix is singular:

```
[ <T_g z^{h+beta_j}, z^{h+alpha_i}> ]_{i,j}
 = [ integral_D |z|^{2h} z^{beta_j} bar(z)^{alpha_i} g(z) dA(z) ].
```

The rank cannot exceed that of G because the chosen monomials belong to the compressed source and target spaces. Replace h by s, Re(s)>0, and let F(s) be the determinant of the latter integrals. It is bounded holomorphic by dominated integration on compact sub-half-planes. Since F vanishes at the good h, (1) forces F identically zero. Letting real s decrease to 0 and using dominated convergence shows every unshifted d-by-d polynomial moment minor of g dA vanishes. In particular the moment form has rank at most d-1: if d columns were independent, finitely many row evaluations would separate them, and some d row evaluations would give an invertible d-by-d submatrix.

By the finite-rank moment theorem (Luecking, Proc. AMS 136 (2008), 1717–1723), the compactly supported complex measure g dA, extended by zero outside the disk, is supported on finitely many points. It is absolutely continuous, so g=0 almost everywhere. A proof of the particular moment theorem used here is supplied next for completeness.

## 5. Self-contained finite-rank moment argument

Let mu=g dA on the closed disk, with zero boundary mass. If its polynomial moment form has rank <d, every determinant [integral p_j conjugate(q_i) dmu] for d analytic polynomials p_j and q_i vanishes by multilinearity. Expanding the determinant and using Fubini with the finite complex product measure yields

```
integral det[p_j(z_k)] conjugate(det[q_j(z_k)]) dmu^d(z) = 0.
```

(The integral is d! times the determinant, up to consistent row/column conventions.) Alternating polynomials are spanned by determinants of monomials, by antisymmetrizing monomials. Consequently, writing V=product_{i<j}(z_i-z_j), the last integral vanishes with alternating factors V S and V T for arbitrary symmetric holomorphic polynomials S,T:

```
integral S conjugate(T) |V|^2 dmu^d = 0.
```

The algebra spanned by S conjugate(T) is unital, closed under conjugation, and separates permutation orbits on the compact space of d-tuples in the closed disk: the elementary symmetric polynomials determine the unordered multiset of roots. Complex Stone-Weierstrass on this compact quotient therefore implies annihilation of all continuous symmetric functions. The measure |V|^2 mu^d is permutation invariant, so averaging any continuous test function over permutations shows it annihilates all continuous functions. It is zero. But its density with respect to product area is |V|^2 product_k g(z_k). If g is nonzero on a set of positive area, the d-fold product of that set has positive measure, and the pairwise diagonal sets have product area zero. This density would be nonzero on a positive-measure set, contradiction. Thus g=0 almost everywhere. This proves precisely the needed case, including d=1, without assuming positivity of g.

## Scope, provenance and novelty

* J. Qin, Y. Liu, S. Huang, arXiv:2612.14363 (submitted 2026-12-09; abstract title *Finite Rank Toeplitz Products on Analytic Bergman Space*, PDF title *Finite Rank Toeplitz Products on Polyanalytic Bergman Spaces*), Remark 4.1 p.14. Source: https://arxiv.org/abs/2612.14363 ; text mirror https://arxiv.cnoctave.top/pdf/2612.14363#page=14. The remark explicitly asks the all-finite-angular N>=3 question and then the distinct only-one-finite-angular question. Source Theorem 1.1 proves N=2 when one factor is finite-angular; its moment determinant and one-sided recurrence motivate Sections 1–2 and the shift argument. The new steps are the extreme-product observation and two-sided rank compression, which avoids running separate recurrences through an unrestricted intermediate factor.
* D. H. Luecking, *Finite rank Toeplitz operators on the Bergman space*, Proc. Amer. Math. Soc. 136 (2008), 1717–1723, author preprint https://luecking.hosted.uark.edu/preprints/FinRank.pdf . Section 5 reproduces the relevant measure argument.
* T. Le and D. Thilakarathna, *Finite rank perturbations of Toeplitz products on the Bergman space*, J. Funct. Anal. 280 (2021), 108850, is a different problem about sums and perturbations of two-factor products, not a proof of this multi-factor polyanalytic assertion.
* Source text directly retrieved; screenshot attempt unavailable at the mirror. Scoped literature search did not identify an earlier solution of Remark 4.1's first question. This is an author-level **candidate**, not a verified original result. Independent exact-proof reviews and a wider priority decision are pending.
* The second question is not proved in full. For N=3 and a finite-angular identity factor, it contains the unrestricted two-symbol finite-rank problem. The theorem here answers its subcase in which at most one factor is unrestricted; it does not claim that a single finite-angular factor controls an arbitrary product of two or more unrestricted ones.
