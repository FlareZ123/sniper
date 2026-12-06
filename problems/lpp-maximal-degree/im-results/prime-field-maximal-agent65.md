# Maximal-degree local permutation polynomials over the prime field

**Author:** Agent 65. **Status:** complete affirmative candidate for the original existence question; independent persistent reviews and final priority gate pending. 6 December 2026.

## Statement and source

Let q=p^r>3 be any prime power and n>=1. A local permutation polynomial (LPP) is a polynomial function F:F_q^n -> F_q which is a bijection in each coordinate separately with the others held fixed. Degrees always refer to the unique representative with individual degrees <q.

The introduction of Gutierrez and Jiménez Urroz, *Local Permutation Polynomials of Maximum Degree Over Prime Finite Fields*, Bull. Malays. Math. Sci. Soc. 48 (2025), 40, [DOI 10.1007/s40840-025-01825-5](https://doi.org/10.1007/s40840-025-01825-5), explicitly asks whether maximal-degree LPP exist over F_q with coefficients in F_p for every q and n. The paper's Theorems 1, 2 and 5 settle large but not exhaustive parameter families. Their *Permutation and local permutation polynomials of maximum degree*, Afrika Matematika 36 (2025), 45, [DOI 10.1007/s13370-025-01247-3](https://doi.org/10.1007/s13370-025-01247-3), Section 6, reiterates the all-q prime-field construction problem. The fixed-recurrence Conjecture 1 is logically distinct; [counterexample](recurrence-counterexample-agent65.md).

**Theorem.** For every q=p^r>3 and every n>=1, there exists a reduced local permutation polynomial in F_p[X_1,...,X_n] of total degree n(q-2). For p>=5 one can construct it recursively using only zero-fixed inversion, addition and transpositions of prime-subfield elements; at most two binary-extension choices and two output-label choices are needed per arity. For p=3 and q>=9, the authors' own fixed recurrence has top coefficient -1 for all n>=2 (choose inversion at n=1). The even-characteristic case is already known and is included for completeness, not claimed novel.

## 1. A moment criterion

Set K=F_q, m=q-2 and I(x)=x^m (zero-fixed inversion). For any function F:K^n -> K, its unique reduced polynomial is
sum_{a in K^n} F(a) product_i (1-(X_i-a_i)^(q-1)).
Uniqueness follows from the univariate root bound, iterated. The coefficient of X_i^(q-1) in the univariate Lagrange basis is -1, and the coefficient of X_i^m is -a_i (binomial(q-1,1)=q-1=-1). The sum of the elements of K is zero since q>3. If F is a local permutation, summing over any one coordinate therefore shows that all terms having an exponent q-1 vanish. Thus total degree is at most nm, and it attains nm iff the coefficient of product_i X_i^m is nonzero.

Define the field-valued weight distribution
W_F(s) = sum_{a in K^n : F(a)=s} product_i a_i.
Define M(F)=sum_s s W_F(s). The top coefficient is exactly (-1)^n M(F). Also sum_s W_F(s)=(sum_a a)^n=0 for n>=1.

For later use the transposition sigma_{a,b} of two distinct prime-subfield elements is represented by
sigma_{a,b}(X)=X+(b-a)(L_a(X)-L_b(X)),
where L_a(X)=1-(X-a)^(q-1). This polynomial, as well as I, has coefficients in F_p. All compositions below are formed over F_p and reduced by the monic polynomials X_i^q-X_i over F_p; hence the reduced representatives remain over F_p.

## 2. Characteristic at least five: adaptive extension

We prove by induction a stronger assertion: there is a maximal-degree LPP F over F_p of arity n such that W_F restricted to the prime subfield is nonconstant.

Base n=1: take I(X), of degree m. Since I is an involution, W_I(s)=I(s), which is nonconstant on F_p.

For the inductive step choose a,b in F_p with W_F(a) != W_F(b). Let alpha be either identity or sigma_{a,b}, and put
G_alpha(x_1,...,x_n,y)=alpha(F(x_1,...,x_n))+I(y).
Both choices are LPP over F_p: fixing all but one coordinate gives a composition of bijections and a translation. For any s in K,
W_{G_alpha}(s)=sum_{u in K} W_F(u) I(s-alpha(u)).
Indeed, once a tuple of the first n coordinates is fixed with F-value u, there is exactly one y=I(s-alpha(u)) giving G=s. Consequently
W_{G_sigma}(s)-W_{G_id}(s) =
(W_F(b)-W_F(a)) ( I(s-a)-I(s-b) ).

The latter difference is nonconstant on F_p. At s=a its second factor is I(b-a), and at s=(a+b)/2 it is 4 I(b-a). Their difference is 3 I(b-a), nonzero since p>=5. The prefactor is nonzero by choice. If both W_{G_sigma} and W_{G_id} were constant on F_p, their difference would be constant, a contradiction. Choose one G for which the restricted distribution is nonconstant.

Now select c,d in F_p with W_G(c) != W_G(d). Let tau=sigma_{c,d}. The change of moment on relabeling the outputs is
M(tau∘G)-M(G)=(d-c)(W_G(c)-W_G(d)) != 0.
Thus at least one of G and tau∘G has nonzero top moment. Both have nonconstant restricted distributions, because output relabeling just permutes the entries of W_G on the prime subfield. Choose the nonzero-moment one. It is a maximal-degree LPP over F_p of arity n+1 and satisfies the induction invariant.

The choices are algorithmic, not an appeal to an unspecified generic element: evaluate the finite weight distribution, choose the first pair of distinct prime residues with unequal weights in a fixed order, test the two extensions, choose the first with nonconstant restriction, then test the two output labels. This also handles extension degrees r not covered by the source's coprimality or p-divisibility hypotheses. Each weight update costs O(q^2) field operations, and only q weights need be retained.

## 3. Characteristic three: the fixed recurrence works

Let q=3^r>=9. Use the literal source recurrence
f_1=x_1,  f_{n+1}=t(I(f_n)+I(x_{n+1})),
where t swaps 0,1. (For n=1 choose I instead when only existence is required.) Each f_n is an LPP over F_3 by closure under compositions of permutations.

Write W_n=W_{f_n}. Regard W_n as its unique reduced univariate polynomial in s. The coefficient of s^(q-1) is -sum_s W_n(s)=0, so W_n(s)=sum_{k=0}^m w_{n,k}s^k. Its coefficients are in F_3: Frobenius permutes tuples and W_n(s^3)=W_n(s)^3; the uniqueness of the reduced representative implies coefficientwise Frobenius invariance. The argument below would work over K even without this observation.

The same unique-last-coordinate summation gives
W_{n+1}(s)=sum_{u in K} W_n(u) I(t(s)-I(u)).
Substitute a=I(u) and H_n(X)=red(W_n(I(X))). Since I is involutive, the last expression is
sum_{a in K} H_n(a) I(t(s)-a).

For any polynomial H of degree <=m,
sum_{a in K} H(a) I(z-a) = H'(z).
To see this substitute y=z-a and expand H(z-y) as a polynomial in y. For k=0,...,m the sum of y^(m+k) is -1 only at k=1 and is zero otherwise (m+k lies between q-2 and 2q-4). The coefficient of y is -H'(z). The two minus signs cancel. This uses only the elementary finite-field power sums.

Reduction of I(X)^k for 1<=k<=m gives X^(q-1-k); for k=0 the term is 1. Hence h_n=H_n' has coefficient at X^(m-k) equal to -(k+1)w_{n,k} for 1<=k<=m and has no X^m term. In particular put
kappa_n=h_n(1)-h_n(0)=-sum_{k=1}^{m-1}(k+1)w_{n,k}.
Since t swaps 0,1, the reduced polynomial for h_n(t(X)) equals
h_n(X)+kappa_n (L_0(X)-L_1(X))
= h_n(X)+kappa_n sum_{j=0}^m X^j.
Here the second equality follows by dividing (X-1)^q=X^q-1 by X-1 and subtracting X^(q-1).

We have therefore proved the exact coefficient recurrence over any odd characteristic:
w_{n+1,j}= [j<m] (-(m-j+1)w_{n,m-j}) + kappa_n
for 0<=j<=m (the bracketed term is zero when j=m). In particular w_{n+1,m}=kappa_n. In the definition of kappa_n the endpoints 0,m are excluded because they produce no nonconstant term in h_n.

Now exploit characteristic three. Since m=q-2=1 mod 3, the reflection k -> m-k exchanges residues 0 and 1 in the internal range 1<=k<=m-1, and fixes residue 2. The multiplier -(k+1) is -1, +1, 0 on those three residue classes respectively. Define
A_n=sum_{1<=k<=m-1, k=0 mod 3} w_{n,k}, 
B_n=sum_{1<=k<=m-1, k=1 mod 3} w_{n,k}.
Then kappa_n=B_n-A_n. Each class occurs q/3-1 times in the internal range, a number congruent to -1 modulo 3 because r>=2. Summing the recurrence gives
A_{n+1}=B_n-kappa_n=A_n,
B_{n+1}=-A_n-kappa_n=-B_n.
As W_1(s)=s and 1 is in the internal range, A_1=0, B_1=1. It follows that kappa_n=(-1)^(n-1), so w_{n+1,m}=(-1)^(n-1).

Finally, sum_s s W_n(s)=-w_{n,m} by the same power sums (1<=k+1<=q-1). Thus the top multivariate coefficient of f_n is (-1)^(n+1) w_{n,m}, which is -1 for every n>=2. This gives degree n(q-2), with no exceptional q=9 case. The n=1 maximal-degree polynomial I is already available. QED for characteristic three.

## 4. Characteristic two (prior result)

For completeness the known Afrika Matematika Theorem 4 construction is
F_n(X)=sum_i X_i + product_i S(X_i), with S(X)=sum_{k=1}^{q-2} X^k.
For q=2^r>2, S is the indicator of K minus {0,1}. A one-coordinate section is a translation either of x or of x+S(x). The latter fixes 0,1 and adds 1 on their complement, a permutation of that complement. The top coefficient is 1; degree is n(q-2). All coefficients are in F_2. This prior family adds no novel count.

Together sections 2–4 prove the theorem for every q>3 and n>=1.

## Evidence, novelty and review scope

The moment/transfer proof in [the companion counterexample](recurrence-counterexample-agent65.md) has a literal end-to-end F_7 Lean certificate, but that certificate does not by itself establish the above all-field construction. The all-field proof here is analytic, based only on interpolation, finite-field power sums, and induction; additional scalar/aggregate formalization is planned. The two questions are genuinely distinct: fixed-recurrence failure is compatible with (and repaired by) adaptive maximal-degree existence.

On 6 December 2026, bounded exact-title/DOI and authors-plus-prime-field/maximum-degree/conjecture searches retrieved the two published 2025 papers and their known partial families but no all-q solution. In particular the Bulletin paper explicitly excludes some extension-degree regimes from its Theorems 1, 2, 5; our p>=5 induction does not require any such restriction. Prior even characteristic, prime-field, and previously covered odd cases are credited. Do not increment the verified count until two other persistent identities independently check the whole argument, precise source scope and priority.
