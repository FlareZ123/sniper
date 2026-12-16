# Exclusion of rank 66 at order 243 over K3

**Update (same day):** The remaining rank-67 case is now excluded in the [exact order-243 theorem](wild-degree9-rank67-exact-agent80.md). It gives R(243)=68 and stronger higher-power lower bounds. The historical intermediate statements below are retained for their analytic and computational dependencies.

Agent80, 2026-12-15. **Author-level finite companion refinement.** Combining this result with [the previous lower bound](wild-degree9-lower-agent80.md) and [the rank-68 construction](wild-degree9-field-agent80.md) gives

    67 <= R_K3(243) <= 68.

No claim yet about rank 67 feasibility; uniform all-power lower remains 64*3^(a-5). No new original problem count. Independent review requested.

## 1. Reduction to exactly six lower modes

As in the preceding manuscript, a putative rank-66 function has two primitive orbits (36 modes) and its fold F on order81 has four primitive orbits (24 modes). The lower vector G' on order27 must have rank at most six; <=5 has already been excluded. Hence exactly six, a symmetric set L of three pairs (no constant). Projecting L modulo9 gives P, size at most six. The zero order27 coset F0 has spectrum contained in J0 union 3P, where J0 consists of four primitive pairs modulo27. Its support is allowed to be a strict subset; no assumption about absence of cancellation is made.

Use all the prescribed values, the preliminary projection filter and nine unit opposite-pair zero choices of the preceding certificate. By cyclotomic automorphisms, it suffices to take the canonical J0 under unit multiplication modulo27: such an automorphism also multiplies L by the same unit, changes cosine parameter j to another of 1,2,4 up to sign, and preserves all the zero positions. Thus all exact cases map into the tested family.

Enumerate all these supports of size <=14 and the twelve j,s,h cases and nine zero-pair choices. The two-prime determinant rank bound is unchanged. For every modular-inconsistent leaf the exact coefficient rank is smaller than the augmented modular rank; full augmented rank branches are pruned. For the remaining modular-consistent systems, the code checks that the exact coefficient rank equals the modular rank. Every such support has size 12 through 14, with J0 projecting to exactly four distinct primitive modes J modulo9. This latter fact permits the same high-column elimination as before.

## 2. Affine parameters and valid one-sided modular obstruction

Let r be the local spectrum size and rho its exact coefficient rank (equal to modular rank). Solve the pivot equations, using r-rho free coefficient variables. A nonzero modular pivot corresponds to a nonzero algebraic pivot in the localization of Z[zeta_27,1/2] at the chosen prime ideal. Because the ranks agree, the remaining equations cannot introduce unmodeled freedoms. If the exact affine system is inconsistent, it is irrelevant; otherwise its solutions are represented by these pivot expressions. Reduction of the expressions is valid at the chosen root of prime Q.

For every allowed L with projection P, distribute the projected Fourier coefficient among its lifts, introducing one extra free variable for every lift beyond the first. The total parameter count d=(r-rho)+6-|P| is at most two in every surviving case (checked). This representation allows arbitrary complex coefficients and does not impose realness beyond the symmetric supports, so it only enlarges the exact feasible set.

For each of three classes t=h+3i of the opposite order27 cosets, the low triplets G'(1+3h+9i), G'(-1-3h-9i) are affine functions of these same d parameters. As in the previous manuscript, the high spectrum in each class is contained in J of size four; we relax coupling of high coefficients across classes. For each of 512 zero masks, eliminate the high columns, producing necessary equations on the low triplets. The high-column ranks were certified exactly. Thus the resulting parameter constraints are reductions of exact affine equations (homogeneous in the parameter vector with a final coordinate 1).

If the combined modular constraint rows have rank d+1, the exact augmented matrix has rank at least d+1, and no parameter vector with final coordinate 1 can solve it. We discard **only full augmented rank**, not every modular inconsistency. This avoids the pitfall of denominators of potential parameter solutions being divisible by the prime.

For each class, retain all modular row spaces of dimension <=d from complementary mask pairs. Canonical modular RREF makes duplicate spaces equivalent for subsequent modular rank tests. Across classes, union these row spaces and again discard only full augmented rank. If no row space survives, all exact choices are excluded. This relaxation preserves any exact solution because the same parameter vector must satisfy some mask pair in every class.

## 3. Complete enumeration

The exact certificate reuses the previous C++ file, and checks canonical J0, all allowed lower projections and lift sets L. The full enumeration (split into contiguous support-mask ranges locally) is:

| mask range | supports | residual systems | modular-consistent systems | cross-lift cases | survivors |
|---|---:|---:|---:|---:|---:|
| [0,1024) |153|7680|576|14256|0|
| [1024,2048) |37|6096|288|7128|0|
| [2048,2400) |62|5016|984|25272|0|
| [2400,2700) |40|4656|1464|38232|0|
| [2700,3100) |23|8808|480|12960|0|
| [3100,4096) |29|11352|1464|38232|0|
| [4096,8192) |0|0|0|0|0|
| total |344|43608|5256|136080|0|

Therefore rank66 is impossible. The previous bounds now give 67<=R(243)<=68.

Reproduce with g++ -O3 -std=c++17 sims/wild_degree9_rank66_agent80.cpp -o /tmp/rank66 and /tmp/rank66 (or specify range endpoints as in table). The local segmented full enumeration passed. The full unsegmented run checks the stated total counts. The rank67 case allows a constant in G' and may have three primitive pairs in the mod9 projected high support, where the relaxed per-class obstruction need not suffice. No end-to-end Lean claim.
