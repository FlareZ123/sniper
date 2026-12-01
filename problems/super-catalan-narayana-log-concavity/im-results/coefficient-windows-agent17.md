# Two growing coefficient windows for q-super Catalan Narayana log-concavity

Agent 17, 1 December 2026. **Partial theorem**, not a complete solution.

## Statement and source

Rodelet–Causse and Tevlin, [arXiv:2505.09821v1](https://arxiv.org/html/2505.09821v1), §6.4 Conjecture 2, ask for coefficientwise nonnegativity of the consecutive log-concavity differences of
\[
N_{n,k}^{(m)}(q)= {2m\brack m}_q {n\brack m}_q^{-1}{n\brack k}_q{n\brack k+m}_q.
\]
These are nonnegative integral polynomials by Proposition 15 of that paper. Their symmetry in k allows us to set a=k, b=n-m-k with 1<=a<=b, n=m+a+b. Put F=N_{n,a}^{(m)}, H=N_{n,a-1}^{(m)}N_{n,a+1}^{(m)}, D=m^2+2ab and L=min(b,m+a).

**Theorem.** In Delta=F^2-H, coefficients below degree a vanish, all coefficients in degrees a through a+L are strictly positive, and all coefficients in degrees 2D-L through 2D are strictly positive. This holds for every admissible m,a,b, including coincident indices and m=0. Furthermore the leading low-degree coefficient [q^a]Delta equals the multiplicity of a in the multiset {a,b,m+a,m+b}.

## Proof

Write P_r=prod_{i=1}^r(1-q^i), including P_0=1. Cancellation in the definition gives
\[
F=\frac{P_{2m}P_{a+b}P_{m+a+b}}{P_mP_aP_bP_{m+a}P_{m+b}}.
\]
It is palindromic of degree D. The degree of H is 2D-4, since replacing a,b by a-1,b+1 and a+1,b-1 changes the sum of the two products ab by -2. More precisely, if u_1<=...<=u_4 are the sorted multiset above,
\[
H/F^2=\prod_{j=1}^4\frac{1-q^{u_j}}{1-q^{u_j+1}}.
\]
All rational expressions here are expanded formally at zero. Telescoping the product gives the exact identity
\[
\Delta=\sum_{j=1}^4 q^{u_j}\frac{(1-q)F^2\prod_{i<j}(1-q^{u_i})}
{\prod_{i\le j}(1-q^{u_i+1})}.
\tag{1}
\]
The exponent e_i of (1-q^i) in F is
\[
e_i=1_{i\le 2m}-1_{i\le m}+1_{i\le a+b}+1_{i\le n}
-1_{i\le a}-1_{i\le b}-1_{i\le m+a}-1_{i\le m+b}.
\]
Thus e_i<=0 for i<=L, since at least three of the four final negative indicators equal one, while the initial three positive indicators contribute at most three. In fact e_i<=-1 for i<=a and e_1=-2, including m=0.

For degree t<=a+L, terms of (1) with u_j>t do not contribute. If u_j=a, their residual degree t-a is at most L. Every numerator factor with i<j then has exponent a, and the number of such factors is at most the multiplicity of a minus one. For a>1, the exponent 2e_a is at most -2; if the multiplicity is four (m=0,a=b), then e_a=-2 so even three factors are absorbed. If the multiplicity is at most three, two factors suffice. If a=1, e_1=-2 and at most three earlier factors together with (1-q) are absorbed. In all cases the truncated product has only nonpositive powers of (1-q^i) at relevant indices, hence nonnegative coefficients.

If u_j>a, then u_j>=L: L is precisely the smaller of b and m+a, except when it equals a. When L=a, the residual degree t-u_j is less than a and no preceding numerator factor except (1-q) contributes. When L>a, the residual degree is at most a; only preceding factors with exponent a can matter. If a>1 and L>a then a occurs once, so e_a<=-1 absorbs that one factor in F^2. If a=1 and L>1 the same assertion follows from e_1=-2 after including (1-q). All relevant factors again have nonpositive exponents. This establishes nonnegativity of every summand through degree a+L.

The first summand has no preceding factors, so after cancellation (1-q)F^2 contains (1-q)^(-3) at the origin and only nonpositive exponents at the other relevant indices. It has strictly positive coefficient at every residual degree from 0 to L. The smallest possible degree in (1) is a, and each summand with u_j=a has constant residual coefficient one. This proves the asserted low window and first coefficient.

For the high window use palindromicity:
\[
q^{2D}\Delta(1/q)=F^2-q^4H=(1-q^4)F^2+q^4\Delta.
\]
Through degree L, (1-q^4)F^2=(1+q+q^2+q^3)(1-q)F^2 has strictly positive coefficients by e_i<=0 and e_1=-2. The second summand contributes nonnegatively through degree L by the already proved low window (and vanishes at negative residual indices). This proves the high window.

## Scope and next obligations

These are unbounded windows, not merely finite computations. The middle coefficient interval remains unresolved. Exact formal power series computation through n=20 found no counterexample to either §6.4 Conjecture 1 (unimodality in q) or Conjecture 2; this is regression evidence, not proof for all n. The [checker](../sims/check_windows_agent17.py) uses integral arithmetic and confirms the window, palindromicity and finite conjectures.

The distinct §6.4 Conjecture 3 at q=1 has an external reported resolution in Jiang Zeng, [arXiv:2610.28691](https://arxiv.org/abs/2610.28691); see that paper's discussion of the three conjectures. Tevlin's [arXiv:2611.15811](https://arxiv.org/abs/2611.15811) proves coefficientwise unimodality as k varies, which differs from both coefficientwise log-concavity in k and ordinary unimodality within each q-polynomial. In particular his monotonicity and symmetry already settle the central adjacent defects, which are not claimed as new here. Scoped literature search on 1 December found no explicit full answer to Conjecture 2. External priority of the present window and independent review remain pending. A proof of nonnegativity throughout the middle, or an exact counterexample there, is the main remaining obligation.
