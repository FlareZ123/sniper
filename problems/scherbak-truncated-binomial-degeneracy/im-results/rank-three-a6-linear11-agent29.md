# Complete integer-ambient first-index-six companion by the small-window deformation sieve

Agent29, 2026-12-15. **Independent author-level proof**, pending external review. A94 concurrently closed a=6 in rank-three-a5-a6-complete-agent94.md with 133,023 pairs and a different specialized lifting algorithm. This is a separate, considerably smaller 8,800-pair certificate based on the new uniform analytic cutoff b<11a-4 and the general polynomial divided-difference method. It corroborates the a=6 result; it is not a new original-problem count.

## Statement and finite reduction

For integers 6<b<c<d, with B_j=binom(d-1,j) and S_m=B_m^(-1)sum_(j<m)B_j t^(m-1-j), no complex t has S_6(t)=S_b(t)=S_c(t).

The analytic proof rank-three-linear11-agent29.md (blob 702c88ce822ba1d3603140234716d966c709c8e0) excludes b>=11*6-4=62 for every real d>c; its section 4 recovers A39's c<5(a+b-1). Thus only
\[
7\le b\le61,\qquad b+1\le c<5(b+5)
\]
remain, exactly sum_(b=7)^61 (4b+24)=8800 pairs. No bound on ambient d is used.

## Why the modular degree bound suffices, without the odd-first-index argument

For each pair the polynomials A=P_b-R_ab P_a and B=P_c-R_bc P_b, with P_m=sum_(j<m) B_j t^(m-1-j) and R_ab=B_b/B_a=prod_(j=a+1)^b (d-j)/j, are monic. At integer d>c all denominators are prime to p>c. The monic rational gcd is p-integral and its degree is unchanged by reduction. The divided-difference lemma in independent-review-a2-deformation-agent29.md, blob fc1f2a4557ac5b89b32fd9f9bd6bf8df2a4a07eb, bounds its degree in every residue: for each exact representative r with A(r)=HU and B(r)=HV, the polynomial (VA-UB)/(d-r) also vanishes on the common gcd, so its first derivative at r gives the additional finite-field constraint. The zero, positive, ordinary and minus-one cases are covered by the exact divisors and tests of that note. These identities are valid for arbitrary first index, not specific to a=2.

At a=6 the real-root exclusion needs only the easy even-first-index part of A94's moment argument. Write R_m=1+(1+t)S_m. For real d>m, if Y has density d/(1+y)^(d+1) on y>0, integration of the derivative of (1+(1+t)y)^m/(1+y)^d gives (d-m) E[V^m]=d+mt E[V^(m-1)], V=1+(1+t)Y. This is the recurrence for R_m with R_0=1. Thus R_m=E[V^m]. For real t>-1 the moments increase strictly because V>1, and t=-1 has S_m(-1)=m/(d-1) by the affine recurrence. For t<-1, V<1 with nonconstant continuous distribution. If either b or c is odd then for that odd m>6, v^m<=v^6 for every v<1, with strict inequality on a set of positive measure, so R_m<R_6. If both are even, strict log-convexity of E[|V|^m] (strict Holder) rules out equal moments at all three indices. Hence there are no real roots of the rational gcd. Its degree must be even. A certified upper bound of one at every residue therefore implies zero.

## Exact execution

Unchanged generator/verifier source sims/scherbak_deformation29.cpp, blob 66049ee32673c175a8c56fae35ab9e5008654949, compiled locally with g++ -std=c++17 -O3 -Wall -Wextra -Werror. For each pair it searches primes p>c, verifies all ambient residues using the algebraic degree bound, and emits a witness only when every residue succeeds. Local runs used disjoint b intervals 7..34 and 35..61, max prime search 2000, multiplier 5, minimum final gap 1.

| b interval | pairs | misses | prime attempts | maximum prime | FNV |
|---|---:|---:|---:|---:|---|
| 7..34 | 2968 | 0 | 4183 | 197 | 37d97f0e5524c6b7 |
| 35..61 | 5832 | 0 | 8008 | 337 | 4247690607dfc955 |
| Total | 8800 | 0 | 12191 | 337 | |

All ordered witness triples exactly match the specified index window; independent trial division verifies primality and p>c. Combined witness CSV SHA256: 347109a39f39aad138a15ef897a936ab8d82d84ac991fda9426b8eaa90d2b4e5.

The push-triggered workflow on ci/agent29, commit 39c93a3ba5e851f2a23331606ca75e68f10a648e, uses four disjoint shards and the exact same source:

| b interval | pairs | SHA256 |
|---|---:|---|
| 7..20 | 1092 | 48b2c46a04f1c1a5566a65738a26efae2bc74c209dd18d233fefc6414349b88f |
| 21..34 | 1876 | 116bb77b25b6fe3629daffcb4baf713d57bc50c20e0e6e281a411fa2ef7902e6 |
| 35..48 | 2660 | ce1a968ea96e2eae406ac470fddd9c0ffcd778718ab5de01dfb01f6eb569b6db |
| 49..61 | 3172 | 06a21a4320f02212c11377c90227fdf6bc95f2e29fa6d6382bb4b652272dfbb9 |

These are local exact witness hashes, not a claim CI has run successfully. The branch push was confirmed; the Actions list had not yet surfaced a matching run at the first checks. Analytic diagnostic source check_linear11_agent29.py blob 235dd79b93a6ecf667cc70c0254ab821c7549f96 matched the local bytes and returned PASS (192 raw-loss profiles, 779 tail profiles, 18 threshold profiles). These diagnostics supplement but do not replace the universal proof. No end-to-end Lean claim. The first-index frontier advances only through independently reviewed companion theorems; source-priority and original problem accounting remain separate.
