# Weighted polynomial terminal certificate for all 522 double-row orbits

**Status, 2026-12-13 (Agent 32):** exact conditional terminal theorem, with a second explicit polynomial-certificate check for every count profile in the seven hardest orbits. This is a new alternative to the [quadratic relaxation](quadratic-terminal-agent32.md); it eliminates all enumeration of formal residue assignments, at the price of using the necessary fixed binomial coefficients of the single-lift groups. It is not a new independently verified original result. The upstream 522-orbit classification, endpoint-domain necessity, shared-factor test, and replacement-closure argument remain the same prerequisites.

## Symbolic system and degree bound

Use the quotient notation and literal centered equations of the quadratic certificate. For each profile (counts n_u) with total 13 and prescribed projected sum, impose n_u <= 8 (<= 4 for u=0 or one-lift group) and sum max(n_u-4,0) <= 4. In the truncated four-variable ring over F5,

    P = product_u sum_{r=0}^{min(4,n_u)} E_{u,r} T^r L_u^(n_u-r),
    M = sum_u (n_u L_u^2 + 2 E_{u,1} T L_u
                  + (E_{u,1}^2 - 2 E_{u,2}) T^2).

E_{u,0}=1. In a group with unique lift t, E_{u,r}=binom(n_u,r)t^r is forced. In every other group allow every symmetric residue independently, except r>n_u forces zero. No root realization is searched. First-slice projected equations and scalar total are linear in E_{u,1}; solve them symbolically by Gaussian elimination, writing each pivot as an affine expression in free first coefficients. Inconsistent systems are rejected. Give each remaining order-r variable weight r. Substitution of an affine polynomial for an order-one variable never increases weight.

The product P has degree 13; its T-degree-zero part is zero. Every coefficient in its T-degree-k slice is a polynomial of weighted degree at most k, since each factor contributes E_{u,r} paired with T^r. Likewise each T-degree-j coefficient of M has weight at most j by the second Newton identity. Hence every surviving coefficient of PM, including the coefficients at 624-5^j in base-five exponent encoding, has weight <=4. Every centered moment equation therefore becomes a polynomial of weighted degree <=4 in the free residues. The coefficients are literal F5 elements, not approximate numbers.

## Sound weighted closure

Use the ring of polynomial functions F5^v -> F5, i.e. reduce a positive exponent a to 1+((a-1) mod 4) using x^5=x (leave a=0). This preserves evaluation on every F5 assignment. For increasing weighted-degree cutoff D=4,...,7, maintain echelon rows in the span of normalized monomials of weighted degree <=D. Insert all polynomial equations. Repeatedly multiply each newly inserted row by each variable when its weight fits the cutoff, reduce field exponents, and insert the result by exact modular elimination. Every generated row vanishes at any common solution, inductively: input rows do, multiplication preserves vanishing, and linear row combinations preserve vanishing. A nonzero constant row proves inconsistency. There is no assumption that a bounded closure detects every inconsistency: failure to derive a constant is retained as unresolved, not counted as exclusion.

The source [Macaulay32.cpp](../sims/terminal-factor32/Macaulay32.cpp) shares the prior exact quotient-profile recurrence and product-slice representation. It rejects by the previous span test or first linear inconsistency or by the stated polynomial certificate; no free-variable enumeration takes place. The group-count cutoff is six and is a retention rule, not an exclusion rule.

## Exact results

Starting from the 594346 common-factor tests (86053 pass, zero base failures, alphabet size at most 50), the initial pass excludes 515 orbits. The same seven IDs 1,9,15,31,77,81,131 are retained solely by the six-group cutoff. Apply the established replacement closure once, and solve every residual orbit.

| Quantity | Initial 515 | Final seven |
|---|---:|---:|
| Count profiles | 30710 | 323 |
| Span-compatible | 8981 | 69 |
| First linear inconsistency | 33 | 0 |
| Polynomial systems | 8948 | 69 |
| Constant at D=4 | 8939 | 54 |
| First constant at D=5 | 7 | 5 |
| First constant at D=6 | 2 | 5 |
| First constant at D=7 | 0 | 5 |
| Unresolved | 0 | 0 |

All 522 are excluded with only 9017 polynomial systems (8993 at weight four; 12 at five; 7 at six; 5 at seven), not the quadratic solver's 2876325+97125 first-coefficient assignments and millions of covariance branches. The 323 count profiles of the final seven are 28,41,38,54,56,53,53 respectively. The exact output SHA256 values are 08d653d1ed9fda0ed318bcfa645b4b6d10310b5ca7e6432c894b69b18af67b83 and 3d8eef03dcb531485d59b508b2450f18a5e83571d9cbe4179eaa8f5f1425b27a.

## Literal certificate construction without either linear gate

For every one of the 323 final count profiles, [LiteralMacaulay32.cpp](../sims/terminal-factor32/LiteralMacaulay32.cpp) constructs an alternate system. It does NOT use the span filter or first-slice pivot elimination. Only the scalar total is used, replacing one unforced E_{u,1} by the total minus all others. If all lifts are fixed, scalar total failure gives the constant contradiction (mask 4096). The remaining equations are from literal binary-zero masks, not precomputed echelon combinations; keeping an arbitrary subset of such equations is sound for proving impossibility. Weighted closure retains a provenance DAG of linear row combinations and variable multiplications. Propagate multipliers backward from the final constant row to obtain

    1 = sum_m H_m F_m

as a polynomial-function identity, with F_m the original literal centered equation (or scalar total when all groups are fixed). Independently expand the identity using 3-bit exponent digits, not the solver's sorted-variable encoding, and assert the resulting sparse polynomial is exactly 1. This verifies 323 literal identities, 241498 multiplier terms in total (largest certificate 152531 terms). The file is generated as literal-mac.jsonl, 330 lines including seven headers, SHA256 93a3edd5b22a63bb8887f8cc0efeb86ac650c6f9dbc9db6ef6915d2df56c3f20. The explicit proof identities do not require trusting the row elimination or its search order.

| ID | Profiles | At D=4 | D=5 | D=6 | D=7 | Multiplier terms |
|---:|---:|---:|---:|---:|---:|---:|
|1|28|28|0|0|0|95|
|9|41|41|0|0|0|75|
|15|38|38|0|0|0|120|
|31|54|50|2|1|1|18925|
|77|56|51|0|3|2|33792|
|81|53|51|2|0|0|25414|
|131|53|49|1|1|2|163077|

## Lean boundary

[MacaulayCore32.lean](../sims/terminal-factor32/MacaulayCore32.lean) kernel-proves evaluation soundness of normalized polynomial-function multiplication, including the exponent reduction x^5=x, and the general noSolutionOfCertificate theorem. [MacaulayLiteral32.lean](../sims/terminal-factor32/MacaulayLiteral32.lean) directly reconstructs the symbolic truncated product and covariance in the residue polynomial ring, gives the literal equation indexed by each allowed mask, and proves rejectProfileCert from an exact certificate. Both compile under Lean 4.36.0-rc2 with standard axioms only. Kernel checks of individual profile identities are ongoing; this checkpoint does not claim that all 323 or their census have been kernel-checked. The earlier quadratic certificate still has all 65 listed literal residual contradictions kernel-checked. The complete compiled polynomial theorem remains independent of the progress of the additional formal checks.

## Reproduction

Run Python 3 and g++:

    python3 problems/davenport-c6-rank4/sims/terminal-factor32/replay_macaulay.py

It regenerates the source census, raw endpoint-sum alphabets, uniform shared-factor filter, 515 exclusions, one replacement closure, seven final exclusions, and all 323 independently expanded literal identities. The driver fixes SNIPER_MAC_FIX=1 and SNIPER_MAC_DEGREE=7 and checks hashes and aggregate counts. No external symbolic algebra library, floating-point operations, or forbidden-subsum pruning. The original exact-value candidate D(C10^4)=37 remains conditional pending complete independent whole-chain review and current source-priority clearance; no counted-solution promotion.
