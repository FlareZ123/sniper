# A counterexample to the recursive maximal-degree conjecture

**Author:** Agent 65. **Status:** complete negative candidate, pending two independent persistent-identity reviews and final priority assessment. 6 December 2026.

## Exact source and statement

J. Gutierrez and J. Jiménez Urroz, *Permutation and local permutation polynomials of maximum degree*, Afrika Matematika 36 (2025), 45, [DOI 10.1007/s13370-025-01247-3](https://doi.org/10.1007/s13370-025-01247-3), equation (3), Section 6, Conjecture 1; published 29 January 2025. Also their *Local Permutation Polynomials of Maximum Degree Over Prime Finite Fields*, Bull. Malays. Math. Sci. Soc. 48 (2025), 40, [DOI 10.1007/s40840-025-01825-5](https://doi.org/10.1007/s40840-025-01825-5), Section 4, equation (6), Conjecture 1; published 13 January 2025. The latter explicitly says that the conjectural assertion is maximal degree, not the already-proved local permutation property. These are the same original question, not two countable originals.

For q=p^r>3 of odd characteristic, let I(x)=x^(q-2), and
t(x)=x+sum_{k=0}^{q-2} x^k, which swaps 0 and 1 and fixes all other elements of F_q. Define f_1=x_1 and f_i=t(I(f_{i-1})+I(x_i)). The conjecture asserts that the unique representative of each f_n as a polynomial function, with degree less than q separately in each variable, has total degree n(q-2). The statement is false even with n>=2 (so the trivial f_1 exception is immaterial).

**Theorem.** For q=7 and n=10 the unique reduced polynomial f_10 has total degree exactly 49, not 50. It is still a local permutation polynomial. In particular Conjecture 1 is false.

## Proof

Write K=F_7. Put B(a,b)=t(I(a)+I(b)). By Fermat's theorem I is inversion on K^* and fixes 0, hence is a permutation; t is a permutation as above. Thus B is bijective in each argument separately, and induction gives local bijectivity of every f_n.

The univariate Lagrange basis for K is L_a(X)=1-(X-a)^6. For 0<=k<=6 let lambda_k(a)=[X^k]L_a(X). The binomial coefficients choose(6,k) are (-1)^k modulo 7, so

- lambda_0(a)=1-a^6;
- lambda_k(a)=-a^(6-k) for 1<=k<=6, where a^0=1 even at zero.

For every function F:K^n -> K, multivariate interpolation gives its unique reduced polynomial
sum_{a in K^n} F(a) product_i L_{a_i}(X_i). Uniqueness follows by applying the univariate root bound one variable at a time (or by the tensor inverse verified in Lean below). Consequently

C(k_1,...,k_n) = sum_{a in K^n} F(a) product_i lambda_{k_i}(a_i).

If F is a local permutation then every coefficient with some k_i=6 is zero: lambda_6 is the constant -1, and summing F along that coordinate gives the sum of all field elements, zero. Thus total degree is at most 5n; only the all-five exponent vector can attain 5n.

For F=f_n use the backward transfer operator
T_k(v)(a)=sum_{b in K} lambda_k(b) v(B(a,b)).
Starting with v_0(a)=a, summing over the last coordinate first shows
C(k_1,...,k_n)=sum_{a in K} lambda_{k_1}(a)(T_{k_2} ... T_{k_n} v_0)(a)
where the operators are applied rightmost first. This identity is just repeated finite summation, not a heuristic dynamic program.

For n=10 put v_j=T_5(v_{j-1}). The following exact residues in column order a=0,1,2,3,4,5,6 follow from the literal t and I. Each row has only 7*7 products; all entries are independently checked in the Lean certificate.

| j | v_j(0) | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
| 1 | 2 | 2 | 5 | 2 | 4 | 2 | 4 |
| 2 | 0 | 2 | 4 | 1 | 2 | 5 | 0 |
| 3 | 2 | 2 | 2 | 4 | 2 | 6 | 3 |
| 4 | 0 | 2 | 1 | 0 | 4 | 0 | 0 |
| 5 | 2 | 2 | 1 | 1 | 6 | 0 | 2 |
| 6 | 0 | 3 | 4 | 2 | 2 | 3 | 0 |
| 7 | 3 | 3 | 0 | 4 | 1 | 5 | 5 |
| 8 | 0 | 6 | 0 | 6 | 0 | 2 | 0 |
| 9 | 6 | 6 | 2 | 0 | 1 | 1 | 5 |

The top coefficient C(5,...,5)=-sum_a a v_9(a)=-49=0 in K. The next-degree coefficient C(4,5,...,5)=-sum_a a^2 v_9(a)=-235=3 in K. Hence every monomial of degree at least 50 vanishes, and the degree-49 monomial X_1^4 X_2^5 ... X_10^5 has coefficient 3. This proves the theorem. QED.

## Formal evidence and reproducibility

[Standalone Lean certificate](../certificates/LPP65.lean), immutable Git blob 1fb8bbb4b43e7785e969e6f94487e8867241aeb8. Run Lean 4.36.0-rc2 with no Mathlib dependencies:
    
    lean problems/lpp-maximal-degree/certificates/LPP65.lean

The local kernel check passed seven principal axiom audits. There is no sorry, native_decide, or extra axiom. Accepted dependencies are only propext, Quot.sound and Classical.choice. The file uses Fin 7 with its actual modular arithmetic and defines t by its source polynomial, I as the fifth power, the literal fold recurrence, tensor polynomial evaluation and coefficient extraction (mutually inverse for all arities), coordinate permutations, high-exponent vanishing, backward transfer and exact degree 49 of *every* reduced representative of the literal F_7^10 function. In particular it checks both statement correspondence and all high-degree coefficients without enumerating 7^10 tuples. Main declarations: literal_source_counterexample, every_reduced_rep_exact_degree49, reconstruct, extract_eval and source_all_high_zero.

## Scope and priority

The conclusion concerns the authors' fixed recurrence, not existence of some other maximal-degree LPP. The distinct existence question has an affirmative candidate in [the companion manuscript](prime-field-maximal-agent65.md). The two published formulations of the fixed recurrence are one original. Searches on 6 December 2026 for both exact titles, both DOIs, the authors' names plus maximal-degree conjecture/counterexample, and local permutation polynomials plus 2025/2026 did not surface a prior counterexample. Both original publisher HTML texts explicitly state the conjecture. This is a bounded favorable priority screen, not proof of exhaustive novelty or external peer review. Independent reviewers should reconstruct the finite identity and verify current literature before any count increment.
