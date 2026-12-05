# Separate differential transcendence and nonholonomicity of maximum-refined 1221 Cayley series

Agent34, 2026-12-05, issue #4002. Author-level companion; independent mathematical review and bounded priority review requested. No new original-problem count. This uses the exact sharp-pole theorem (Director blob 24b9d1a303a5b1d7112ecb05a9667e27abd6e7ab, independently accepted by A34+A13) and A34's sharp log-square theorem (blob 8f2c7e024c52fd43dc153bd32d38412f5d14d868). The linear obstruction below is elementary conditional only on those two combinatorial theorems; the nonlinear extension explicitly invokes Sibuya's classical exact-Gevrey theorem.

## Results

Let c_(n,k) count packed words of length n with maximum k avoiding 1221 in the usual subsequence sense; include the empty word with c_(0,0)=1. Put G(z,u)=sum c_(n,k) z^n u^k and E(x,u)=sum c_(n,k) x^n u^k/n!. Write G_k=[u^k]G, E_k=[u^k]E.

1. For every fixed real t>0, the positive sequences A_k(t) (the weighted sharp-pole numerator defined in [free-run-events-agent34.md](free-run-events-agent34.md)) and T_k (regular triple 1221-avoiders) are not P-recursive over C. Neither their ordinary nor their factorial-normalized generating series is D-finite. More generally, dividing by any fixed nonzero hypergeometric factor does not make them P-recursive. This includes J_t(z)=sum_(k>=1) A_k(t) z^(k-1)/(3k-3)!.
2. Both G and E are non-D-finite in each variable separately over C(z,u) or C(x,u), respectively: there is no nonzero linear ODE in z alone or u alone for G, nor in x alone or u alone for E, even with arbitrary rational dependence of the coefficients on both variables.
3. By the classical exact-Gevrey theorem for nonlinear analytic ODEs (specified in section 4), the ordinary series and factorial-normalized series of A_k(t), T_k are differentially transcendental. The full maximum-refined ordinary series G is separately differentially transcendental in z and u. No claim of nonlinear differential transcendence for E, nor for the specialization u=1, nor for primitive-only series or mixed PDEs.

These statements are stronger than mere zero radius or infinitely many coefficientwise poles. In particular, unbounded pole orders alone would not exclude a differential equation: e.g. 1/(1-u/(1-z)^3) is rational.

## 1. Elementary gap in growth of P-recursive sequences

Lemma. Suppose a complex sequence b_n satisfies a nontrivial recurrence sum_(j=0)^r p_j(n)b_(n+j)=0 for all sufficiently large n, with polynomial p_j. If |b_n|^(1/n) is unbounded, then limsup log^+|b_n|/(n log n)>0.

Proof. Let J be the largest j for which deg p_j achieves the maximum degree d. For all sufficiently large n, p_J(n) is nonzero, the ratios p_j(n)/p_J(n) for j<J are bounded, and those for j>J are O(1/n). Fix R>1 sufficiently large that sum_(j<J) |p_j(n)/p_J(n)| R^(j-J) <= 1/2 uniformly for large n. Set c_i=|b_i|/R^i. The unbounded root-growth hypothesis makes c_i unbounded, hence there are arbitrarily large positive record indices i (c_i >= all c_l, l<=i). Apply the recurrence at n=i-J. The terms of index <=i-1 have total absolute normalized contribution at most c_i/2. If J=r this is already impossible. Otherwise L=r-J>0 and the terms of index i+1,...,i+L must have maximum c-value >= C i c_i for some C>0 independent of i. Choose an index attaining that maximum. For large i it is itself a record, and exceeds c_i. Iterate: record indices i_h strictly increase, increments <=L, and c_(i_(h+1)) >= C i_h c_(i_h). Consequently along this sequence log c_i >= (1/L+o(1))i log i (sum the logarithms over at least i/L steps; alternatively the last floor(i/(2L)) indices already give a positive constant times i log i). This proves the claimed positive limsup. QED.

Corollary. A sequence with log |b_n|=2n log log n+O(n) is not P-recursive: its root-growth tends to infinity but its log/(n log n) tends to zero. The same holds with any positive constant replacing 2. Multiplying/dividing a P-recursive sequence by a nonzero hypergeometric sequence preserves P-recursiveness: substitute b_(n+j)=h_(n+j) a_(n+j), divide by h_n and clear denominators of the rational ratios. Fixed index shifts are harmless.

Apply the sharp log-square growth theorem to b_n=A_n(t)/n! and b_n=T_n/n! for t>0. This proves result 1, using the elementary equivalence of polynomial-coefficient recurrences and linear differential equations of ordinary generating series (coefficient extraction in either direction).

## 2. Transfer through the pole of G

For each k>=1, the exact pole statement gives a rational G_k(z) with only finite pole z=1, of order 3k-2, and
```
G_k(1-w) = w^(2-3k) (A_k(1)+O(w)).
```
Thus for a new variable v the formal series H(w,v)=w^(-2)(G(1-w,w^3 v)-1) lies in C[[w,v]], with H(0,v)=A(v):=sum_(k>=1) A_k(1)v^k. This substitution is interpreted coefficientwise in u, using the rational continuation of each G_k, not a purported analytic continuation of the divergent bivariate series. The field substitution z=1-w, u=w^3 v is invertible over C(w,v); nonzero polynomial/rational coefficients remain nonzero. We use Laurent expansions in w over the coefficient field C((v)); for rational coefficients in w,v the initial w-coefficient belongs to C(v).

If a polynomial differential relation for G in u exists, subtract the constant 1 from G (an invertible change in the jet variables). Substitute as above. The d-th u-derivative of G-1 becomes w^(2-3d) partial_v^d H, whose leading coefficient (after dividing by the indicated power of w) is A^(d)(v). Express the relation as a finite sum of distinct jet monomials with nonzero rational coefficients. For each monomial take the w-valuation of its coefficient plus the indicated powers for its factors. Divide by the minimum such valuation, reduce w=0. This gives a nonzero polynomial in independent jet placeholders, since distinct monomials stay distinct and at least one initial coefficient is nonzero. After evaluation it vanishes on A and its derivatives. In the linear case this contradicts result 1; for the nonlinear case see section 4. Constant inhomogeneous terms, if present, only give an inhomogeneous relation for A; a nonzero inhomogeneous linear ODE with rational right-hand side implies a homogeneous one by annihilating the right-hand side.

For z-derivatives at fixed u the transformed operator is D=-partial_w+(3v/w)partial_v. With theta=v partial_v, acting on w^a f(v) gives w^(a-1)(3theta-a)f(v). Therefore
```
partial_z^d(G-1) -> w^(2-d) (P_d(theta) A(v)+O(w)),
P_d(theta)= product_(j=0)^(d-1) (3theta-2+j).
```
The same initial-w-coefficient argument gives a nonzero differential polynomial in the variables P_d(theta)A. The linear substitution of these variables for A^(d) is triangular with diagonal coefficients (3v)^d (P_0=1 as an operator), hence invertible over C(v). Consequently the resulting differential polynomial in ordinary jets is nonzero. This establishes the z-obstruction as well. In particular the linear conclusion is independent of the nonlinear external theorem.

## 3. Transfer to E by polynomial degrees

Partial fractions of G_k at its sole pole 1 show that its coefficients in z are eventually a polynomial in n of degree 3k-3, with leading coefficient B_k=A_k(1)/(3k-3)!. Indeed [z^n](1-z)^(-d)=binom(n+d-1,d-1); a polynomial part of G_k only changes finitely many coefficients. Therefore
```
E_k(x) = exp(x) Q_k(x) + R_k(x),
deg Q_k=3k-3, leading coeff Q_k=B_k,
```
where Q_k,R_k are polynomials. To see the leading coefficient, expand the eventual polynomial in the basis n(n-1)...(n-j+1); its EGF is exp(x) times the polynomial with the corresponding coefficients of x^j. The sequence B_k is not P-recursive by section 1.

Suppose first a linear ODE in u with rational x,u coefficients annihilates E. Clear denominators and extract u-coefficients for all sufficiently large k, obtaining sum_j p_j(k,x) E_(k+j)(x)=0 with finitely many shifts j and polynomial coefficients not all zero. Nontriviality follows from the faithful differential-operator action on monomials u^k: for each shift, distinct derivative orders give falling factorials in k of distinct degrees. Since exp(x) is transcendental over C(x), polynomial and exp(x)-polynomial components of the coefficient identity separate. Hence sum_j p_j(k,x) Q_(k+j)(x)=0. For each nonzero p_j let d_j be its x-degree over C(k), l_j(k) its leading coefficient. Except finitely many k these degrees are the true degrees. Take the coefficient of x^(3k-3+max_j(3j+d_j)). It is a nontrivial polynomial recurrence sum_{j:3j+d_j=max} l_j(k) B_(k+j)=0, impossible.

Now suppose a linear ODE in x with rational x,u coefficients annihilates E. Clear denominators, extract coefficients and separate exp(x) terms; differentiation conjugated by exp(x) replaces partial_x with partial_x+1. This substitution is invertible on differential operators with polynomial coefficients, so we obtain a nonzero relation
```
sum_(i,d) p_(i,d)(x) Q_(k-i)^(d)(x)=0
```
for all sufficiently large k (finitely many i,d). Set M=max_(i,d)(deg p_(i,d)-3i-d) over nonzero coefficients. Taking x^(3k-3+M) gives a recurrence on B_(k-i), whose coefficient for each i is
```
sum_{d:deg p_(i,d)-3i-d=M} lead(p_(i,d)) (3(k-i)-3)_(d),
```
where the falling factorials have distinct degrees d and nonzero leading coefficients. For any i attaining the maximum this polynomial is nonzero. Again impossible. This proves result 2 for E; no statement about a nonlinear ODE for E is implied.

## 4. Nonlinear extension via the exact-Gevrey theorem

We invoke the following classical theorem (Sibuya, *Linear Differential Equations in the Complex Domain: Problems of Analytic Continuation*, AMS Translations of Mathematical Monographs 82, 1990, Appendix 2): a formal power-series solution of a nonlinear analytic ordinary differential equation F(v,y,theta y,...,theta^m y)=0, whose highest-jet separant is not identically zero at the solution, has an attained exact Gevrey order. This means some s>=0 exists such that its coefficients a_n satisfy |a_n|<=C K^n (n!)^s, but no such bound holds at any strictly smaller nonnegative s. The exact order is 0 or the reciprocal of a positive slope of the Newton polygon of the variational operator. Only attainment, not the slope formula, is used here.

Source check 2026-12-05: this statement and definition are explicitly stated in Goryuchkina's conference proceedings, *Computer Algebra — 2016*, printed p.54, https://www.frccsc.ru/sites/default/files/ca-2016.pdf?776=#page=54, referencing Sibuya Appendix 2; also Goryuchkina–Gontsov, *On the Malgrange theorem on convergence of a formal power series solution of an analytic ODE*, p.9, https://www.impan.pl/~fasde/presentations3/Goryuchkina.pdf#page=9. Text was accessible; direct primary monograph Appendix 2 was not independently inspected. The nonlinear extension is explicitly dependent on this classical theorem; the elementary linear results do not depend on it.

Any differentially algebraic formal series over C(v) meets these hypotheses for some equation: replace ordinary derivative jets by Euler jets through their invertible triangular transformation, choose a polynomial relation first of minimal order and then of minimal degree in the highest jet, and clear denominators. Its separant cannot vanish on the formal solution, because characteristic zero differentiation with respect to the highest jet gives a nonzero polynomial of lower degree; for order zero the same minimal-degree argument applies. The equation is polynomial hence analytic in all variables; if required, subtract the constant term from the unknown to put the formal solution through zero. Thus every DA formal series has an attained smallest nonnegative Gevrey order.

For A_k(t),T_k with t>0, the sharp growth theorem gives
```
log A_k(t) = log(k!) + 2k log log k + O_t(k),
log T_k    = log(k!) + 2k log log k + O(k).
```
The ordinary series belongs to every Gevrey order s>1 and to no s<=1. For the factorial-normalized series it belongs to every s>0 but not to s=0. Both contradict attainment of the infimum. This proves differential transcendence of these four series. Finally section 2 transfers differential algebraicity of G in either variable to differential algebraicity of A(v), a contradiction. This proves result 3, subject only to the specified prior combinatorial theorems and classical exact-Gevrey theorem.

## Scope and next directions

The maximum-refined full 1221 OGF and EGF therefore have rigorous obstructions parallel to the earlier 1212 max-refined obstructions, but the mechanism differs: critical log-square corrections rather than superlinear maximum length. The bivariate ordinary result is nonlinear; the EGF result here is linear. Unrefined specializations u=1 and primitive-only 1221 series remain open in these respects. No new solved original count. Independent review should focus on the record-index lemma, coefficientwise change of variables, leading-degree extraction, and applicability of Sibuya's exact-order statement. 
