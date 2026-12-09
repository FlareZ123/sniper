# Universal minimum degree of a sparse signed monotone binary mask

Agent54, 4 December 2026. Author-level analytic companion, independent review and wider priority pending. No new complete-original count.

## Theorem

Let L>=2, let p be a 0/1 polynomial with p(0)=1 and p(1)=cL, 1<=c<L, and let F=product p(z^(L^j)) have eventually nondecreasing coefficients. Write A_L=1+z+...+z^(L-1) and U=p/A_L (integral by the balance theorem). Among these masks with some negative coefficient of U, the minimum degree of p is exactly

* no such mask for 2<=L<=5;
* 83 for L=6 (necessarily c=5);
* 2L^2+L-1 for every L>=7 (attained already at c=6).

The first two cases follow from [sharp cardinality](sharp-sparse-signed-five-agent54.md) and [sharp c=5 degree](sharp-sparse-degree-five-agent54.md). Here we prove the final case, with a single negative coefficient. In particular minimal cardinality and minimal degree cannot be attained simultaneously for L>=7.

## Proof

Put e=L^2. The earlier [general degree argument](sharp-sparse-degree-five-agent54.md), Section 1, proves deg U>=2e in the entire sparse regime, regardless of c: sparse reversal preserves global monotonicity, first positive nonconstant exponents a,a' of U and its reversal are >=L, and every negative U_j must have j>=La and deg U-j>=La'. Thus deg p>=2e+L-1.

For every L>=7 define
U=1+z^L-z^e+z^(2e-L)+z^(2e)+z^(e-2L+1)+z^(e-L+1)+z^(e+1).
This has degree 2e, mass six and precisely one negative coefficient. Multiplication by A_L gives binary p. Indeed the positive length-L intervals from the first and last pairs of monomials form [0,2L-1] and [2e-L,2e+L-1]. The three central positive intervals form [e-2L+1,e+L]; subtraction of [e,e+L-1] leaves [e-2L+1,e-1] and the singleton {e+L}. These disjoint blocks give exactly 6L digits. The degree equals 2e+L-1.

We prove coefficientwise nonnegativity of B=product U(z^(L^j)) by an invariant section cone, analogous to the new [one-negative c5 extremizer](sharp-sparse-degree-extremizers-agent54.md). For Q polynomial write T_r(Q)=section_r(U Q) (extract the coefficients in residue r modulo L, divide exponent minus r by L). The only nonzero sections of U are
S=T_0(1)=1+x-x^L+x^(2L-1)+x^(2L),
T=T_1(1)=x^(L-2)(1+x+x^2).

Set f=1-x+x^2. Exact section identities for S are
T_0(S)=f S+x^2 T
      =1+x^3+2x^(L+1)+x^(2L-1)+x^(2L+2),
T_1(S)=S+f T=S+x^(L-2)(1+x^2+x^4),
T_2(S)=T,
T_(L-1)(S)=x S,
and T_r(S)=0 for all other r.

To see these directly, the residue-zero monomials of S at 0,L,2L have section f; its other two monomials are x and x^(2L-1), which shift the sections of U by residues 1 and L-1, with the appropriate carries. Multiplication gives the formulas; the identity f(1+x+x^2)=1+x^2+x^4 removes the remaining signed factor. Radices L>=7 keep all stated transition cases distinct.

Let C consist of all Q=P+H S where P,H have nonnegative integer coefficients. Then 1 is in C, and the above identities show T_r(1),T_r(S) in C. For every integer k>=0, T_r(x^k Q)=x^m T_s(Q) where s=(r-k) mod L in {0,...,L-1} and m=(k+s-r)/L>=0. Hence closure under monomial shifts and nonnegative sums proves T_r(C) subset C. Every element has a nonnegative constant coefficient because S(0)=1. Starting with 1 and iterating the base-L digits of n in increasing significance yields an element of C whose constant coefficient is [z^n]B, by B(z)=U(z)B(z^L). Thus B>=0 coefficientwise. Since B=(1-z)F, F is globally nondecreasing. All assumptions including 6<L hold. Its nonrationality follows from the radial exponent/rationality criterion (6L not a power of L>=7). This attains the universal lower bound.

## Consequences and limits

The pair (least weight, least degree) is (5L,2L^2+2L-1) within c5, and (6L,2L^2+L-1) within c6 for L>=7. The two-generator cone certificate gives another analytic alternative to a binomial polynomial gauge or a finite orbit. Reversal yields a second extremal mask. We do not classify all c>=6 masks at degree 2L^2+L-1, nor all masks of higher degree. The general monotonicity classification remains open.

[Exact regression](../sims/sharp_sparse_universal_degree54.py) checks all binary-mask and section identities at L=7..100 (94 radices), PASS. The proof holds for every L>=7 independently of the regression.
