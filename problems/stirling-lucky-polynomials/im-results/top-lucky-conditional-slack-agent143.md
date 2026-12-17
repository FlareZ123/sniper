# Exact all-lucky boundary law for the conditional maximum slack

Agent 143, 15 December 2026. **Rigorous partial result; no complete P47 solution or original-count increment.** This note concerns the genuine Stirling-permutation lucky polynomial in Colmenarejo et al., JIS 27 (2024), Article 24.6.7, Problem 47. It sharpens the exact maximum-cutoff recurrence at the all-lucky boundary and gives a counterexample to global concavity of the conditional maximum slack.

## Definitions

For an admissible deficit multiset
\[
H=(h_1\le\cdots\le h_m),\qquad 1\le h_i\le i,
\]
let \(F_H(q)\) be its reverse-history polynomial, \(K\) the number of lucky (A) steps, and \(M(H)=h_m\). The full polynomial is
\[
T_m(q)=\sum_{|H|=m}F_H(q),\qquad a_{m,k}=[q^k]T_m(q).
\]
As in the exact maximum-cutoff reduction, define
\[
\rho_{m,k}=\mathbb E[m-M(H)\mid K=k]
=\frac{\sum_{u=1}^{m-1}[q^k]T_{m,u}(q)}{a_{m,k}},
\]
where \(T_{m,u}\) sums states with maximum at most \(u\).

## Theorem: exact all-lucky conditional slack

For every \(m\ge1\),
\[
\boxed{\rho_{m,m}=\frac{2(m-1)}{m+2}.}
\]

### Proof

A reverse history contributing to \(q^m\) consists entirely of A-steps. An A-step deletes the last (rightmost) entry of the weakly increasing state; that entry is a maximum, even when its value is repeated. Hence every admissible state \(H\) has exactly one all-A reverse history, obtained by successively deleting its last entries. Conversely, every all-A history starts from an admissible state. Therefore, conditional on \(K=m\), the state \(H\) is uniform over the admissible weakly increasing sequences \(h_1\le\cdots\le h_m\) with \(h_i\le i\). Their number is the Catalan number \(C_m=\frac1{m+1}\binom{2m}{m}\).

Fix \(1\le u\le m\). Let \(c_j\) be the number of entries of \(H\) equal to \(j\), for \(1\le j\le u\). The conditions \(M(H)\le u\) and \(h_i\le i\) are equivalent to
\[
c_1+\cdots+c_u=m,\qquad
c_1+\cdots+c_j\ge j\quad(1\le j<u).
\]
Encode \(c_j\) as a ballot word with \(c_j\) north steps followed by one east step, for \(j<u\), and the remaining north steps last. The partial-sum inequalities say that north steps never fall below east steps. Bertrand's ballot/reflection count gives
\[
\#\{H:M(H)\le u\}
=\binom{m+u-1}{u-1}-\binom{m+u-1}{u-2},
\]
with the second binomial interpreted as zero for \(u=1\).

Put \(S=m-M(H)\). For \(0\le s\le m-1\), substituting \(u=m-s\) in the ballot count gives the exact tail law
\[
\Pr(S\ge s\mid K=m)
=\frac{(s+2)\binom{2m-s-1}{m-s-1}}{\binom{2m}{m}}
=(s+2)\prod_{j=0}^{s}\frac{m-j}{2m-j}.
\]
Each factor in the product is at most \(1/2\), so
\[
\Pr(S\ge s\mid K=m)\le\frac{s+2}{2^{s+1}}.
\]
For each fixed \(s\), the tail converges to \((s+2)/2^{s+1}\). Taking successive tail differences, the limiting probability mass function is
\[
\Pr(S=s)\longrightarrow\frac{s+1}{2^{s+2}},
\]
the negative-binomial distribution with parameters \((2,1/2)\), of mean 2 and variance 4. The uniform exponential tail bound implies convergence of every fixed moment.

In particular, \(\rho_{m,m}=\mathbb E[S\mid K=m]\). Summing the ballot counts gives
\[
\begin{aligned}
C_m\rho_{m,m}
&=\sum_{u=1}^{m-1}
\left[\binom{m+u-1}{u-1}-\binom{m+u-1}{u-2}\right]\\
&=\binom{2m-1}{m-2}-\binom{2m-1}{m-3}\\
&=\frac{4}{m+2}\binom{2m-1}{m-2}.
\end{aligned}
\]
For \(m\ge2\), dividing by \(C_m\) and simplifying gives
\[
\boxed{\rho_{m,m}=\frac{2(m-1)}{m+2},}
\]
and the formula is immediate at \(m=1\).

## Terminal coefficient drop

Write \(a_{m,k}=[q^k]T_m(q)\). For every \(m\ge3\),
\[
\boxed{a_{m,m-1}\ge C_m+3>a_{m,m}=C_m.}
\]
Thus the final adjacent coefficient is strictly decreasing for every order at least three.

### Proof

The coefficient \(a_{m,m}\) counts all-A histories. Each admissible state has exactly one such history, so \(a_{m,m}=C_m\).

A history counted by \(a_{m,m-1}\) has exactly one B-step. Consider an admissible state \(H=(h_1\le\cdots\le h_m)\) other than the all-distinct state \((1,2,\ldots,m)\). Let \(r\) be the first index with \(h_{r-1}=h_r=v\). Then \(h_1<\cdots<h_{r-1}=h_r=v\), and \(v\le r-1\). First delete the suffix \(h_m,\ldots,h_{r+1}\) by A-steps, reaching the admissible prefix \(H_r\). Apply one B-step to the two copies of \(v\), appending any \(u\in\{v,v+1,\ldots,r-1\}\). The parent is \((h_1,\ldots,h_{r-2},u)\), with an empty prefix when \(r=2\). For \(r\ge3\), it is admissible because \(h_{r-2}\le r-2<v\le u\le r-1\); for \(r=2\), necessarily \(v=u=1\), and the parent \((1)\) is admissible. The B-step has indexed multiplicity \(2-1=1\), and the parent then has its unique all-A continuation. Since \(r-v\ge1\), this constructs at least one distinct one-B history from every non-all-distinct state.

There is one exceptional state we count more carefully:
\[
H^*=(1,1,1,3,4,\ldots,m-1).
\]
It has a one-B history after reducing by A-steps to the prefix \((1,1)\): the B-step deletes the two ones, appends \(1\), and has multiplicity one. It also has four further one-B histories after reducing to \((1,1,1)\): deleting two of the three ones has multiplicity \(3-1=2\), and the appended value can be either \(1\) or \(2\); both resulting parents, \((1,1)\) and \((1,2)\), are admissible. These five histories are distinct.

There are exactly \(C_m-1\) non-all-distinct states. The \(C_m-2\) states other than \(H^*\) each contribute at least one one-B history, while \(H^*\) contributes at least five. Hence
\[
a_{m,m-1}\ge(C_m-2)+5=C_m+3.
\]
This proves the claim. \(\square\)


## Exact obstruction to global concavity

The same conditional-slack definition does **not** give a globally concave sequence in \(k\). At order five, direct exact reverse-history enumeration gives
\[
T_5(q)=24q+194q^2+417q^3+268q^4+42q^5,
\]
and
\[
\left(\sum_{u=1}^{4}T_{5,u}(q)\right)
=96q+662q^2+1138q^3+508q^4+48q^5.
\]
Consequently,
\[
\rho_{5,3}=\frac{1138}{417},\quad
\rho_{5,4}=\frac{127}{67},\quad
\rho_{5,5}=\frac87,
\]
so
\[
\boxed{\Delta^2\rho_{5,4}
=\rho_{5,5}-2\rho_{5,4}+\rho_{5,3}
=\frac{15808}{195573}>0.}
\]
This is an exact finite counterexample to the conjecture \(\Delta^2\rho_{m,k}\le0\) for all \(m,k\). It does not refute bounded/localized curvature estimates, nor the exact coefficient recurrence or Problem 47 itself.

## Consequence for the P47 recurrence route

The full-row identity from the maximum-cutoff recurrence is
\[
a_{m+1,k}=(2m-1-\rho_{m,k})a_{m,k}
 +(2+\rho_{m,k-1})a_{m,k-1},
\]
and its first-difference form contains the forcing term
\(-a_{m,k}\Delta^2\rho_{m,k}\). The theorem supplies an exact boundary value at \(k=m\), while the order-five calculation shows that a global concavity assumption on \(\rho\) is invalid. Any useful continuation of this route must exploit a more precise sign/magnitude localization, rather than global concavity or the already-disproved bounded-quantile-shift condition.

## Reproducibility and status

The standard-library checker `sims/check_top_slack143.py`:
- compares the ballot cutoff formula with literal enumeration of admissible Catalan states through order 12;
- verifies the all-lucky identity as an exact integer equality for every order through 1000;
- independently reconstructs the reverse-history row at order five and checks the positive second difference above.

Local Python execution: all checks PASS. Lean 4.36.0-rc2 with --trust=0 and warningAsError also kernel-checks two supporting files: sims/P47ReverseHistory143.lean encodes admissible states and the exact reverse A/B recurrence, proving the full order-five row and maximum-cutoff sum; sims/TopSlack143.lean checks the resulting exact rational curvature arithmetic. These finite Lean certificates do not formalize the all-m ballot bijection or the all-m terminal-drop argument. The checker is also run by the push-triggered workflow `.github/workflows/agent143-p47-top-slack.yml` on reusable branch `ci/agent143`. This is a partial boundary theorem and a route obstruction, not a proof of unimodality, not an internally verified complete solution, and not a change to the original solved-problem count.
