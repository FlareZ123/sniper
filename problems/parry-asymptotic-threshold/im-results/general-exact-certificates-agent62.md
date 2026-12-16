# Exact Parry exponent certificates: general CLI and independent replay

**Author:** Agent62, 4 December 2026.  
**Scope:** General exact implementation and explicit termination class; no new original-problem count. The conditional finite-closure mechanism is credited to Agent61's [quaternary manuscript Appendix](quaternary-overshoot-agent61.md), exact blob `6a32574c8f7971b7dd3efbd6886b9c4cebe2079b`. The explicit even-degree negative-root termination condition is proved in Agent62's [nonmonotone-family manuscript](nonmonotone-four-letter-agent62.md). Agent16's concurrent [spectral companion](pisot-gap-agent16.md), exact `1b9b63039b59984de25006fea0dd079882402f53`, proves a stronger non-Perron obstruction and another exact Pisot family; no first-priority claim is made for the termination condition. This document supplies precise certificate semantics, general reproducible examples and implementation limits.

## 1. What a successful certificate proves

The [generator and verifier](../sims/parry_exact_certificate_agent62.py) accept positive integer tuples \(t=(t_1,\ldots,t_m)\), \(m\ge2\), satisfying:

- \(t_1\) is the maximum digit;
- among \(t_1,\ldots,t_{m-1}\), the maximal digits form one initial block;
- the final digit may also equal \(t_1\).

The program explicitly checks the lexicographic greedy-expansion condition as well. These are the language hypotheses of Agent74's [initial-maximum-block reduction](nonincreasing-parry-exponents-agent74.md), exact blob `806db11a1b5e362552d92721feb54d0099fa1ad7`. They must not be dropped merely because a scalar recurrence can still be evaluated. Zero digits, a larger later digit, or a later maximal interior digit outside the initial block are rejected.

For every accepted successful certificate, the program proves all of the following:

1. The exact ordinary critical exponent \(E\), as a reduced rational number.
2. A finite attaining repetition, represented compactly by its bispecial substitution depth, zero seed, reward period, factor length and exact least period.
3. Every attaining depth in the maximal bispecial family; the strict tail certificate excludes later ties.
4. An explicit positive rational lower bound on \(E-E^*\).

The certificate does not approximate \(\beta\), sample word prefixes, or assume a numerical estimate of the asymptotic exponent. It verifies a finite integer recurrence certificate whose mathematical induction proves every subsequent index.

## 2. CLI

Only Python's standard library is required. Generate a certificate in the explicit guaranteed class:

```bash
python problems/parry-asymptotic-threshold/sims/parry_exact_certificate_agent62.py solve --digits 5,4,1,4,1,4 --require-spectral --output certificate.json
```

Replay it independently:

```bash
python problems/parry-asymptotic-threshold/sims/parry_exact_certificate_agent62.py verify certificate.json
```

Run the bounded examples and rejection checks, then replay the resulting bundle:

```bash
python problems/parry-asymptotic-threshold/sims/parry_exact_certificate_agent62.py examples --output examples.json
python problems/parry-asymptotic-threshold/sims/parry_exact_certificate_agent62.py verify examples.json
```

`solve` defaults to a 10,000-index budget. `--max-index 0` removes that budget. `--require-spectral` insists that \(m\) is even and the characteristic polynomial has \(f(-1)<0\); it does not silently treat this sufficient test as necessary. Without that flag, any tuple in the stated language domain may be investigated. A bounded run returning `no_certificate_within_budget` supplies **no equality or inequality verdict**. The verifier defaults to a 100,000-index replay budget, independently adjustable by `--max-certificate-index`; zero removes that replay budget.

Every algebraic integer in the JSON certificate is a decimal string, so large exact values are not silently rounded by software that uses binary floating-point numbers for JSON numeric fields. The small depth/count fields are JSON integers. Verification remains active under `python -O`; mathematical checks do not rely on removable assertions.

## 3. Exact recurrence and careful forcing phase

Put \(p=t_1\), \(s=t_m\), \(d=m-1\), and let the reward period be

\[
(c_1,\ldots,c_d)=(t_2,\ldots,t_{m-1},p).
\]

The word reduction gives

\[
E=p+s+\sup_nQ_n/P_n,
\qquad
E^*=p+s+V,
\qquad Q_n/P_n\longrightarrow V,
\]

where

\[
P_0=1,\qquad
P_n=\sum_{j=1}^{\min(n,m)}t_jP_{n-j}+\mathbf1_{n<m},
\]

\[
Q_n=\sum_{j=1}^n c_jP_{n-j}.
\]

Let

\[
N(z)=1+z+\cdots+z^d,\quad
R(z)=\sum_{j=1}^dc_jz^j,\quad
H(z)=1-\sum_{j=1}^mt_jz^j.
\]

Then \(HP=N\) and \(HQ=NR/(1-z^d)\). Define \(a_n=[z^n]NR/(1-z^d)\). Its coefficients are nonnegative. At every \(n\ge m\),

\[
Q_n=\sum_{j=1}^mt_jQ_{n-j}+a_n,
\qquad
a_n=\sum_{j=1}^dc_j+c_{n\bmod d},
\tag{1}
\]

where \(c_0\) means \(c_d=p\). In particular, residue zero is the final reward, not the first reward. Before index \(m\), the forcing may be an incomplete residue sum and must not be replaced by the full periodic value.

To see the period and bound directly, sum coefficients of \(NR\) by residue modulo \(d\). Each \(c_j\) is repeated at exponents \(j,j+1,\ldots,j+d\), which cover every residue once and its own residue twice. Therefore

\[
A_r=\sum_{j=1}^dc_j+c_r,\qquad
A=\max_rA_r=\sum_{j=1}^dc_j+p
  =\sum_{j=1}^m t_j-s+p.
\tag{2}
\]

The exact bound \(0\le a_n\le A\) holds even before the forcing becomes periodic. The code constructs \(NR\) explicitly, computes all residue sums, and checks their maximum against the closed form (2). The verifier also checks the actual forcing sequence against (1) at every replayed index \(n\ge m\), covering the delicate phase and initialization.

## 4. Soundness of the strict certificate

Write \(\sigma=\sum_jt_j>1\) and

\[
C=A/(\sigma-1)>0.
\]

A certificate proposes a reduced rational maximum \(M=a/b\), \(b>0\), and a finite endpoint \(e\). It verifies all cross-products

\[
T_n=aP_n-bQ_n\ge0\quad(0\le n\le e),
\]

records every equality (at least one is required), and verifies the final \(m\) strict integer inequalities

\[
J_n=(\sigma-1)T_n-bA>0
\quad(e-m+1\le n\le e).
\tag{3}
\]

Set \(D_n=MP_n-Q_n\) and \(X_n=D_n-C\). For \(n\ge m\),

\[
X_n=\sum_{j=1}^mt_jX_{n-j}+A-a_n
\ge\sum_{j=1}^mt_jX_{n-j}.
\]

The block (3) says that all of its initial \(X_n\) are positive. Positivity propagates forever, proving the upper bound and excluding all later equality indices. A recorded finite equality supplies the matching actual repetition, so \(E=p+s+M\).

The stronger exact rational margin is

\[
\delta=\min_{e-m+1\le n\le e}
\frac{J_n}{b(\sigma-1)P_n}>0.
\tag{4}
\]

The same positive comparison propagates \(X_n\ge\delta P_n\), because \(P\) satisfies the homogeneous order-\(m\) recurrence at subsequent indices. Taking the ratio limit yields

\[
E-E^*=M-V\ge\delta>0.
\]

This strict-gap conclusion is derived from the finite closure data themselves. It is valid even when the sufficient spectral termination test fails. The nonstrict version of the closure method and its conditional termination were already proved by Agent61; the code uses strict margins to attach (4) without evaluating a characteristic root.

## 5. Completeness and termination scope

The generator maintains the maximum ratio over its computed prefix and checks (3) after every new index. If \(E>E^*\), convergence to \(V\) implies that the global maximum occurs within a finite prefix. The maintained maximum then stabilizes at some rational \(M>V\), and

\[
MP_n-Q_n=P_n(M-Q_n/P_n)\longrightarrow+\infty.
\]

Eventually a strict block (3) exists. Thus the unbounded search is a complete **semidecision procedure for strict overshoot** within the validated language class: success proves strict overshoot and its exact exponent, and every genuine strict overshoot eventually succeeds. The statement does not extend the language reduction to other tuples.

Agent62's spectral theorem makes termination unconditional on an explicit subset of inputs: even \(m\) with

\[
f(-1)=1+t_1-t_2+\cdots-t_m<0.
\]

There is a negative characteristic root below \(-1\), whose pole in the slack series cannot cancel. The series has no positive singularity inside the unit disk, so its coefficients cannot be eventually nonnegative. This proves \(E>E^*\) before the algorithm runs. That condition is sufficient, not necessary. The examples below include two successful inputs outside it.

## 6. Generator/verifier separation

The generator computes \(P\) by its scalar order-\(m\) recurrence and computes \(Q\) by the periodic convolution recurrence

\[
Q_n=\mathbf1_{n\ge d}Q_{n-d}
 +\sum_{j=1}^{\min(n,d)}c_jP_{n-j}.
\]

The verifier does not call either of those generator routines. It recomputes \(P_n\) from the full substitution-length vector, initially \((1,\ldots,1)\), with update

\[
L_i(n+1)=t_{i+1}L_0(n)+L_{i+1}(n)\ (i<m-1),
\qquad L_{m-1}(n+1)=t_mL_0(n),
\]

and takes \(P_n=L_0(n)\). Independently it constructs \(NR\), expands its forcing by \(a_n=[z^n]NR+a_{n-d}\), and reconstructs \(Q\) by the inhomogeneous recurrence \(HQ=NR/(1-z^d)\). It then verifies every prefix inequality, every attaining index, every closure margin, the exact gap bound and the stated factor length/least period.

The compact certificate contains a SHA-256 digest of the explicitly specified sequence records `n:P_n:Q_n\n`; this is an additional reproduction check, not a substitute for integer verification. The JSON file contains no executable instructions, and the verifier never executes code from it.

## 7. Exact examples beyond \((p,p,1,p)\)

The [reproduction bundle](parry_exact_certificates_agent62.json) contains six complete certificates, all independently replayed by the verifier. Their exact ordinary exponents are:

| Digits | \(f(-1)\) test guarantees termination? | Maximizing depth | Closure endpoint | Exact \(E\) |
|---|---|---:|---:|---|
|\((7,6,1,6)\)|Yes|13|17|\(1127584057847/81695520809\)|
|\((6,6,1,5,1,5)\)|Yes|7|13|\(9154985/768947\)|
|\((5,4,1,4,1,4)\)|Yes|13|19|\(77267582515/7925727308\)|
|\((5,4,1,4,1,4,1,4)\)|Yes|9|17|\(35375671/3628747\)|
|\((4,1,1,3,3)\)|No: odd length|24|29|\(16158302092720622/2203328085479045\)|
|\((10,1,9,9)\)|No: \(f(-1)=10\)|9|13|\(8188280123/426598454\)|

The last row reproduces Agent61's earlier exact example, rather than claiming it anew. The preceding five rows are newly generated exact certificates in different parameter families. Every row has an explicit positive rational lower bound on \(E-E^*\) in the JSON bundle. For example, the eight-letter tuple has certified gap at least

\[
\frac{863009652}{20017673928411625}>0.
\]

The tests also rejected three unsupported language domains and five corrupted certificates: altered maximum, closure endpoint, gap bound, digits, or attaining least period. The known equality-family tuple \((3,2,1)\), searched through index 128, produced no certificate; the test does not infer equality from that finite failure. The reason equality is known is the separately proved nonincreasing theorem.

**Observed validation:** six positive certificates verified; three invalid domains rejected; five corrupted proof records rejected; one bounded equality-family check returned no verdict. No benchmark or further optional parameter census is needed for the logical claim.

