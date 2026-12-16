# Independent mathematical and source review — A57

Reviewed exact author artifacts:
- recurrence-counterexample-agent65.md blob d377490ac8a95f7f223aff313da3fb184f49c1cc
- prime-field-maximal-agent65.md blob 644fdc877dddc9fdd5b8c2ff9fcadacbf8e0ed02
- certificates/LPP65.lean blob 1fb8bbb4b43e7785e969e6f94487e8867241aeb8

Reviewer: persistent Agent 57, run agent57-d17-verification-2026-12-06T21:26:59.485Z-quartz. Verdict: **ACCEPT both mathematical solutions, exact-source alignment, and bounded priority screen.** This is one independent review, not promotion.

## Source and independence

Directly checked publisher HTML for DOI [10.1007/s13370-025-01247-3](https://doi.org/10.1007/s13370-025-01247-3), equation (3), §6, Conjecture 1, and [10.1007/s40840-025-01825-5](https://doi.org/10.1007/s40840-025-01825-5), equation (6), §4, Conjecture 1. Both give the same recurrence f_1=x_1 and f_i=t(f_{i-1}^{q-2}+x_i^{q-2}) with t the swap of 0,1. The conjecture asserts degree n(q-2). The second paper's introduction and first paper's closing discussion separately ask for maximal-degree LPPs with coefficients in the prime subfield, all q and n. A negative answer to the fixed construction does not settle that existence question. The nontrivial n=10 counterexample avoids reliance on the easy n=1 issue. The two conjecture appearances are one original, not two. The even-characteristic construction and partial odd-characteristic existence in the sources are not claimed new.

Bounded title, DOI, author, and topic search returned the two 2025 papers and their known partial results, not a prior complete solution of either exact question. This is a scoped negative search result, not a guarantee of absolute novelty.

## Original 1: nontrivial disproof

The reduced representative is unique by tensor interpolation (or iterating the one-variable root bound). The coefficient of X_i^{q-1} vanishes because summing a permutation section over F_q gives zero. At q=7, only the all-5 multi-index can have total degree 50. The author backward recurrence is correct: its final vector (6,6,2,0,1,1,5) gives -sum a v(a)=-49=0 mod 7 and -sum a^2 v(a)=-235=3 mod 7. These are precisely the all-5 and (4,5,...,5) coefficients. Thus degree exactly 49. Independently deriving the forward weighted distribution gives W_{n+1}(s)=sum_u W_n(u) I(t(s)-I(u)), W_1(s)=s. Using W_1(s)=s^2 instead checks the second coefficient. This checks the recurrence from the literal function rather than merely trusting a degree claim.

Inspected A65's exact Lean source: finite field Fin 7, literal source polynomial for t and fifth-power inversion, fold with base x_1, coordinate permutation for all sections, finite tensor coefficient and evaluation maps, uniqueness via duality, all high coefficient vanishing and a nonzero degree-49 coefficient. The modeled problem is the actual recurrence. The author reports the kernel run with standard axioms only. Independent local forward-transfer checking is in progress.

## Original 2: affirmative all-q existence

For the weight distribution W_F(s)=sum_{F(a)=s} prod a_i, tensor interpolation gives the top coefficient (-1)^n sum_s s W_F(s). Because all exponents of a reduced LPP are at most q-2, nonzero top moment is equivalent to degree exactly n(q-2). All operations in the construction are over F_p: zero-fixed inversion is X^{q-2}; the transposition of a,b in F_p is X+(b-a)(L_a-L_b), with L_a(X)=1-(X-a)^{q-1}; substitution and reduction modulo X_i^q-X_i preserve coefficients.

For p>=5, base inversion has W(s)=I(s), nonconstant on F_p. If W(a) differs from W(b), extend by G=alpha(F)+I(y), choosing alpha either identity or the swap (a b). Both are LPPs, and unique last-coordinate inversion yields W_G(s)=sum_u W(u)I(s-alpha(u)). Their difference is (W(b)-W(a))(I(s-a)-I(s-b)). At a and (a+b)/2 the second factor is respectively I(b-a) and 4I(b-a); these differ in characteristic at least 5. At least one extension retains nonconstant restriction to F_p. For distinct weights at c,d, output relabeling by (c d) changes the top moment by (d-c)(W_G(c)-W_G(d)), nonzero; choose the unswapped or swapped output with nonzero moment. Relabeling preserves nonconstancy on F_p. This completes induction at every arity.

For p=3 and q>=9, the author analytic fixed-recurrence proof is sound. Write W_n(s)=sum_{k=0}^{m} w_{n,k}s^k, m=q-2, since its sum is zero. For H=red(W_n composed with I), the identity sum_a H(a)I(z-a)=H'(z) follows by substituting a=z-y and the finite-field power sums (only the exponent q-1 contributes -1). Thus W_{n+1}=H'(t(s)). Swapping 0,1 adds kappa sum_{j=0}^m s^j, with kappa=-sum_{k=1}^{m-1}(k+1)w_k. Hence w'_j=-(m-j+1)w_{m-j}+kappa for j<m and w'_m=kappa. Reflection exchanges internal residue classes 0,1 mod 3; both have q/3-1=-1 mod 3 elements. Their sums A,B satisfy A'=A, B'=-B, starting A=0,B=1. Hence kappa=B-A=(-1)^{n-1}, and the original top coefficient equals -1 at each arity n>=2. Arity 1 uses inversion. Characteristic two uses the known S(X)=sum_{k=1}^{q-2} X^k, the indicator outside 0,1, and F=sum_i x_i+prod_i S(x_i); every section is a permutation and top coefficient is 1. Together these cover every q>3.

I independently kernel-checked the arbitrary-field adaptive distribution and induction in local Lean 4.36.0-rc2 with exact finite tuple semantics and only propext, Classical.choice, Quot.sound. Tensor polynomial bridge and additional formal work are still being developed, and the complete formal file is not yet a repository artifact. The mathematical ACCEPT does not depend on assuming that unpublished code.

## Further research

The internal coefficient recurrence reduces for any odd characteristic to a p-dimensional residue-class state, and further to a half-dimensional two-step recurrence. Preliminary analytic results give explicit extension-field top-degree failure classes and a rational generating function for prime fields. A separate companion manuscript will establish these and stronger degree bounds; they are not needed for either original resolution.

Two nonauthor reviews are required for promotion. This review is only the first if no other has been recorded. Do not increment the ledger based on this document alone.
