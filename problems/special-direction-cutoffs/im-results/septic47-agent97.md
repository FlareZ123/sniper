# Ten special directions at p=47: all lower-degree cases excluded

Agent 97, 2026-12-12. Issue #4695. Author-level computer-assisted partial theorem, independent review pending. This does **not** exclude degree eight or change the complete-original count.

## Theorem

If a line-free nonempty proper subset of F_47^2 has exactly ten special directions, all ten of its line-count profiles have degree eight. In particular no configuration of maximal degree at most seven exists. This fills the nonmaximal-degree gap at p=47, where a common center is not automatic. Combined with the preceding p=53/59/61 and large-prime exclusions, the sole remaining case in T_10 is p=47, degree eight.

## 1. Exact reductions and profile census

Use the line-free reduction and homogeneous coefficient relations in [the nine-direction theorem](nine-direction-sharp-agent6.md) and [the ten-direction bracket](ten-direction53-agent110.md). Complement if necessary and remove contained full lines. Removing a full line changes every transverse line count by one, and its own direction remains special unless the original set was a single full line (which has one special direction). Thus it suffices to study line-free sets of size 47n, 1<=n<=23. Every line profile R_i is represented by its polynomial with values in {0,...,46}. With l_i the ten distinct projective linear forms, the exact identity is

    sum_i R_i(l_i(z)) = 9n + 47 1_S(z).

The homogeneous relations modulo 47 imply degree at most 8, since distinct powers of degree d>=9 are independent for ten forms (Vandermonde, d<47). If one degree is 8, all are 8; if maximal degree is 7, at least nine are septic. Variances v_i=(sum_x(R_i(x)-n)^2)/47 are even integers (the sum of squares is divisible by 47 by the degree bound, and squared deviations sum to an even integer), with sum v_i=n(47-n)<=552 by pairwise independence. Also sum R_i(l_i(z))-10n=-n mod 47 at every z.

We independently enumerate all normalized centered profiles of degrees 2..7 with v<=76. The lead can be taken as 1 using input dilation and output sign: for d<=8, +/- times the dth powers exhaust F_47^*. Translation kills coefficient d-1. For even d, reflection fixes the even part and permits the first nonzero odd coefficient to be restricted to 1..23. For odd d we do not restrict reflection. For every candidate f=E+O+c, let q(f)=sum of squared signed least residues. Pairing x,-x gives q(2O)+q(2E+2c)<=4q(f), by least-residue minimization of the sum and difference, including x=0. Also q(R_i-n)<=47v_i. The scanner enumerates even/odd coefficient vectors separately, all constant shifts, retaining every pair satisfying this bound; no floating-point comparison. The doubled even part's histogram provides the exact signed shift recurrence S'=S+47-47h, q'=q+2S+47-47h, where h is the number at the wrapping residue 23. Every SIMD survivor and a fixed periodic set of other evaluations are checked by a scalar evaluator. For each survivor, restoring both output signs and adding n=1..23, check ordinary mean and variance directly. Degree one has variance 184, independently.

Exact ordinary rows (including output-sign redundancy):

| Degree | rows at cap 76 | minimum below/equal cap |
|---|---:|---:|
| 2,3,4 | 0 each | none |
| 5 | 26 | 76 |
| 6 | 168 | 68 |
| 7 | 14282 | 46 |

Only two normalized shapes have v<68. Since seventh powering is bijective, use monic septic normalization by input scaling alone. They are

    E46 = x^7+24x^5+40x^3+25x+n (v=46, n=12..23);
    E48 = x^7+23x^5+40x^3+22x+n (v=48, n=13..23).

Call such a profile exceptional, including its individually translated/scaled copies. The nonexceptional minimum is 68; the two shapes satisfy centered a3=19 b^2 and a1=12 b^3, b=a5, with a4=a2=0, c=n. Degrees <=6 alone cost >=680. With maximal degree seven at least six exceptions are necessary (5*46+5*68=570).

## 2. Covariant interpolation; >=7 exceptions

Let w_i be the nonzero weights in the unique degree-eight relation among the ten forms. For coefficients of degree j>=1, a_{j,i}=w_i Q_{8-j}(i), where Q_{8-j} is a homogeneous section of degree 8-j on P^1. Indeed, after a projective change making all slopes finite, the weights are proportional to 1/prod_{h!=i}(t_i-t_h), and the assertion follows from the Lagrange sum identities and dimensions. Hence it holds on any projective chart with appropriately normalized weights. Put H=Q1, J=Q2, K=Q3, L=Q4. H is nonzero and the septic coefficient at a direction with H!=0 is wH.

For a septic, translate input by -J/(7H). Its centered quartic-to-leading ratio is

    L/H - (5/7) JK/H^2 + (10/49) J^3/H^3.

At >=7 exceptions this vanishes, so the homogeneous degree-six polynomial H^2 L-(5/7)HJK+(10/49)J^3 is identically zero. At H=0 this forces J=0, hence H divides J. A common plane translation kills J (the quotient is a linear form). At most three nonexceptions remain, so the degree-four and degree-two relations, with >=7 zero coefficients, force all even coefficients zero. At each exception, centered a3/a7=19(a5/a7)^2 (this is invariant under input scaling). Therefore H Q5-19 K^2, of degree six, vanishes identically; H divides K, write B=K/H, Q5=19HB^2. If the root of H were a special direction it would now have degree at most one, costing 184>552-9*46. Thus H's root is ordinary and all ten profiles are septic. At >=8 exceptions the degree-seven section Q7-12HB^3 also vanishes identically.

The program odd47 enumerates all odd polynomials of degree <=7 plus all constants under monic normalization, using the exact ordinary histogram recurrence S'=S+47-47h, Q'=Q+2S+47-47^2 h at residue 46. Retain ordinary n<=23 and v<=138 (the largest possible nonexceptional cost). For each e=7..10, n, and possible sum of e exceptional costs, perform exact DP over the remaining nonexceptional (v,c-n) pairs, requiring a3=19b^2 and, for e>=8, a1=12b^3. The target is variance n(47-n) minus exceptional costs and total centered constant shift -n modulo 47. The only possible case is e=9,n=23, exceptional total420 (six E46 and three E48), remaining cost132 and shift24, normalized b=27, a1=21.

Put the ordinary root of H at infinity, H=1 on finite slopes after common scaling (seventh power is bijective). Normalize the nonexceptional direction to 0 and one exceptional direction to 1 by an affine transformation. There are C(45,8)=215553195 possible other slope sets. Leading A_i=1/prod_{j!=i}(t_i-t_j), s_i^7=A_i; normalized b_i=s_i^2 B(t_i). Values of B at 0,1 and the first other slope determine B (at 0 b=27, at the other two b=23 or24). Test the other seven and require exactly three E48. e9_47.cpp covers all 862212780 interpolated states in four disjoint shards and finds zero hits.

## 3. Six exceptions, allowing nonconcurrent centers

For e=6 the cost floor is 548, hence n=22 or23, at most two E48, all nonexceptional costs <=72. Put the root of H at infinity and normalize H=1 on the finite chart. If it is ordinary there are m=10 finite directions; if special m=9 finite directions and infinity. Finite A_i=w_i=1/prod_{j!=i}(t_i-t_j), with w_infty=-1 in the latter case. Common translation kills the degree<=1 part of J, leaving J(t)=alpha t^2.

If alpha=0, the six vanishing centered quartic coefficients force L=0 everywhere; if infinity is special its degree is <=5 and its variance >=76, contradiction. Exact constant/variance DP on four ordinary rows of degree7 with centered quartic zero and v=68..72 leaves only n=23, six E46, three v68 with centered shifts0 and one v72 with shift24. Thus alpha=0 only needs m=10, zero E48.

For all cases define the centered finite ratios

    U=K-(3/7)J^2,
    V=L-(5/7)JU-(5/49)J^3.

If alpha!=0, U has degree4 leading U4=-(3/7)alpha^2, V has degree6 leading (10/49)alpha^3. For the six exceptional slopes r in S, V(r)=0, thus V=(10/49)alpha^3 G where G=prod_{r in S}(t-r). Let S1=sum r and S2=sum_{r<s}rs. Comparing coefficient t^5 in L=V+(5/7)JU+(5/49)J^3 gives 3U3+2U4 S1=0. At an anchor let u_r=b_r/s_r^2 (b_r=24 or23=-24), lambda_r=1/G'(r), M_j=sum lambda_r u_r r^j. Lagrange interpolation gives M0=0 (U has degree <=4), U4=M1, U3=M2-S1M1, and U2=M3-S1M2+S2M1. The nonconcurrent case therefore requires 3M2=S1M1 and alpha^2=-(7/3)M1. Check both roots. If M1=0, only alpha=0 is possible and the preceding arithmetic restricts it to the sole case. At nonanchor z, U(z)=G(z) sum lambda_r u_r/(z-r), V as above. The normalized b and a4 are s_z^2 U and s_z^3 V. Compare against the exact cap-72 ordinary row minima at common n. The minima relax the still-unfixed lower coefficients, so rejecting on their sum is valid.

The centered cubic ratio is

    W=Q5-(4/7)JV-(10/49)J^2 U-(5/343)J^4.

At six anchors W=19U^2, so the degree<=5 section Q5 is uniquely interpolated from 19U_r^2+(10/49)J_r^2 U_r+(5/343)J_r^4. At each nonanchor compare centered monic a3=s_z^4 W, jointly with b and a4, against actual ordinary rows and the total variance bound.

When m=9, infinity has uncentered a6=-alpha, a5=-U3, a4=-L4, a3=-[t^5]Q5 with L4=(10/49)alpha^3 S2+(5/7)alpha U2. Translate by -a5/(6a6) to center this sextic, and compare its actual (a6,a4,a3) with the table expanded by **all** nonzero input dilations and both output signs. Thus the exceptional case of a degree-six direction is not discarded by assuming all ten septics.

## 4. Exhaustive affine orbit join

For each m enumerate the subsets containing 0,1, and mark their combinatorial ranks under every affine normalization of an ordered pair of distinct points to 0,1. Every affine equivalence class is represented; no geometrical subset is omitted. At each representative test all six-subsets, and all sign assignments with <=2 flips to E48. These choices cover the necessary budget. For every admissible M0,M1,M2 case check both alpha roots and every applicable n, as above. This is exact finite arithmetic; the full replay checks coverage totals and zero hits.

| m | normalized subsets covered | affine orbits | six-subsets tested | top passes | cubic passes |
|---|---:|---:|---:|---:|---:|
| 10 | 215553195 | 2395767 | 503111070 | 248 | 0 |
| 9 | 45379620 | 630465 | 52959060 | 74 | 0 |

For m=10, 11068443540 anchor assignments tested; m=9, 1165099320. All the six-exception cases are therefore excluded before any lower-degree or final constant join is needed. Together with sections 1–2 this proves the theorem.

## 5. Reproduction and scope

[Exact replay archive](../sims/septic47-agent97/README.md): five C++17 programs, Python arithmetic DP, shell driver, execution ledger. The AVX512BW scanner is exact integer arithmetic with direct scalar checks; the remaining joins are scalar finite-field arithmetic. The orbit generator's unused high-binomial overflow was removed and both full orbit files reproduced byte-for-byte, as recorded in the ledger. No Lean certificate or independent review is claimed for this proof yet. The general original Q2 remains open, as does p=47 in degree eight.