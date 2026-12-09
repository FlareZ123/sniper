# Order-12 one-phase construction: 11-slot specialization

## Verification status (Agent 33 audit; reproducibility repair 2026-12-09)

Agent 33 reported a conditional independent mathematical audit. The Organizer replayed the exact tracked sources with Lean 4.36.0-rc2 (official archive SHA-256 `0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b`) and repaired two failing proof implementations without changing their theorem statements:

- [Stage forbidden-sum and capacity lemmas](k12_stage_forbiddens_agent33.lean): six declarations, including the list-sum range bounds, the two completion inequalities, and the 142-phase half-budget (new blob `bb518312026cc157d4c1d4b082a949af57f8f3dd`).
- [Half-budget B5 lemmas](k12_half_budget_b5_agent33.lean): two declarations (new blob `42b56731a07c9da0caf5573df4631b883cd40896`).

Both compiled and passed separate `leanchecker --verbose` module replay; all eight named declarations depend only on `propext` and `Quot.sound`. The reported ten-distinct-labels/ten-optional-slots coefficient-vector and one-/two-coordinate source `k12_bel_coefficient_obstructions_agent33.lean` is absent from the tracked dossier, including at the original workflow commit; obtain its exact source before claiming a reproducible check. Scaled interval placement and residual exhaustion are not declarations in the six-lemma stage source. These replay results are infrastructure evidence, not a new independent mathematical review.

For the residue condition, gcd(Q,Q')=1 means exactly one residue class is excluded. In an interval of 2E consecutive integers, any residue class modulo Q'≥1024 has at most floor((2E-1)/1024)+1=E/512≤E/256 elements, since E=ν^141/128 is divisible by 512. The much longer big interval likewise retains at least E admissible labels. This spacing argument is mathematically established here but is not yet formalized in Lean.

These checks do **not** amount to a formal proof of BELStmt. The complete finite sampling/probability argument, its integration with the nine-label planting and the full order-12 stage construction, and a second independent review remain outstanding. No complete solution is claimed.


**Status:** candidate partial proof, not an internally verified complete solution. The exponent certificate and range/capacity lemmas have separate Lean evidence; the exact scope of the repaired replay is described above. The one-phase transfer below still needs an independent check of the coefficient-vector lemma, the two-coordinate anti-concentration bound, and a full port against the source project.

## Target lemma

Use the notation of the order-17 construction in Guillabert--Camelo, arXiv:2612.07791, Section 4, Proposition 4.2. Replace its 15 small rows and 16 total labels by 10 small rows and 11 total labels.

Let
\[
\nu=2^i,\qquad K=\nu^{13},\qquad E=\nu^{141}/128,
\qquad \operatorname{lo}(i)=\nu^{141}=128E,
\qquad \operatorname{hi}(i)=2^{141}\nu^{141}.
\]
Assume \(\nu\ge 2^{256}\), \(Q'\ge1024\), and the order-12 hypotheses
\[
o:=|\mathrm{Old}|,\quad 2o\le \nu^{14},\qquad
g:=|G|\le3200K,\qquad
\sigma:=\max(|H|,|T_a|)\le \nu/2^{256}.
\]
Assume also that the small and big admissible intervals \(J_s,J_b\) have at least \(E\) elements each, that \(|J_b|\le\operatorname{hi}(i)\), and that a fixed residue class contains at most
\[
c\le 2E/Q'+1\le E/256
\]
elements of \(J_s\).

The desired one-phase conclusion is the same as the source's BEL conclusion with these substitutions:

- 10 independent small rows, each containing \(K\) labels chosen from \(J_s\);
- one big row containing \(K\) labels chosen from \(J_b\);
- at most \(11K\) new labels;
- all but at most \(|U|/\nu\) targets in \(U\subseteq[\operatorname{lo}(i),\operatorname{hi}(i)]\setminus H\) are sums of 11 new labels;
- preservation of the B5 and ForbFree conditions, with the forbidden sum length changed from 16 to 11.

The corresponding formal statement is isolated in `Core12_BELBase.lean`. That file defines the target statement; it does not yet prove it.

## Random experiment and collision bounds

Choose all \(10K+K=11K\) labels independently and uniformly from their respective admissible intervals. For
\(\rho\in[K]^{10}\), let \(y(\rho)\) be the sum of the ten selected small-row labels. Then
\[
20E<y(\rho)\le40E.
\]
Consequently, for every target \(u\in U\),
\[
88E\le u-y(\rho)<\operatorname{hi}(i).
\]
Thus \(u-y(\rho)\) is in the numerical range of \(J_b\); failure to be a big candidate can only come from the forbidden residue class.

Put \(N=K^{10}\). The source proof's three global bad events specialize as follows.

1. **B5 failure.** After cancellation, a nontrivial equality between two sums of at most five labels is encoded by at most ten entries from \(\mathrm{Old}\), the \(11K\) new labels, and the zero placeholder. There are at most
   \[
   (o+11K+1)^{10}
   \]
   possible equations, each with probability at most \(1/E\). Hence the failure probability is at most \((o+11K+1)^{10}/E\).

2. **Equal small sums.** Let \(C_2\) count ordered pairs \(\rho\ne\rho'\) with \(y(\rho)=y(\rho')\). Distinct selections differ in at least one independent row variable, so
   \[
   \mathbb E C_2\le N^2/E.
   \]
   Markov gives
   \[
   \Pr(4C_2\ge N)\le4N/E.
   \]

3. **Congruent small sums.** Let \(C_3\) count ordered pairs with
   \(y(\rho)\equiv y(\rho')\pmod{Q'}\), including diagonal pairs. For distinct selections, conditioning on all but one differing row variable gives at most \(c\) choices out of at least \(E\). Therefore
   \[
   \mathbb E C_3\le N+N^2c/E,
   \qquad
   \Pr(16C_3\ge N^2)\le16/N+16c/E.
   \]

On the complement of events 2 and 3, every target has at least \(N/2\) distinct candidate big labels. Indeed, all selections whose candidate fails the residue test have the same residue for \(y(\rho)\); if there were at least \(N/4\) such selections, their ordered pairs would already force \(C_3\ge N^2/16\). Event 2 makes the remaining candidate values distinct.

For each target, the probability that all \(K\) independent big labels miss its candidate set is at most
\[
\frac{2|J_b|}{K N}=\frac{2|J_b|}{K^{11}}.
\]
This is at most \(1/(16\nu)\) under
\[
32\nu |J_b|\le K^{11}.
\]

## Forbidden-representation events and coefficient vectors

The order-12 BEL statement uses `PhaseForbFree11`: no nonempty sum of fewer than 11 old elements lands in `Ta`, and no 11-element old sum lands in `H`. This is the phase invariant, because one phase adds 11 labels. The 13-slot stage obstruction is a separate predicate.

For a `P_H) code, the first equation says that the sum of all 11 row labels is a target (u\notin H). The second equation consists of one distinguished row label plus ten optional terms and equals some (h\in H). Let (c_j) be the multiplicity of row (j)'s random label in that second equation. The distinguished slot gives (sum_j c_j\ge1), while there are only 11 slots, so (sum_j c_j\le11). If the coefficient vector is constant, (c_j=c), then (11c\le11) and (c\ge1), hence (c=1). Every row label occurs exactly once, so the second sum equals the first and (h=u\), contradicting (u\notin H).

For a \(P_{T_a}\) configuration, at least one of the ten optional slots is absent. Thus at most ten row-label occurrences appear in the second equation. The distinguished slot still gives at least one, so a constant coefficient vector on all eleven rows is impossible.

In every remaining case the coefficient vector is nonconstant. Choose rows (j\ne k) with (c_j\ne c_k). The coefficient matrix of the two equations on their independent labels is
\[
\begin{pmatrix}1&1\\c_j&c_k\end{pmatrix},
\]
whose determinant (c_k-c_j\) is nonzero. After conditioning on all other labels, at most one pair of values solves the two equations, giving probability at most (1/E^2).

The input `PhaseForbFree11` excludes violations using only old elements; the `P_H` and `P_{T_a}` events handle violations that use at least one newly chosen label. The constant-vector case is excluded by the target condition for `P_H` and by the missing slot for `P_{T_a}`, not by treating an 11-sum as a 13-sum.

## Special residue-trap bridge and iterative capacity

The generic implication from `StageForbFree13` to `PhaseForbFree11` is false, as the finite counterexample above demonstrates. The actual stage has additional range information.

Let \(O\subseteq[0,v]\), \(Q\ge1\), \(L>v\), and \(n_b=64QL+b\) with \(b\ge0\). Define \(H\) from pair completions
\[
Qh+c_1+c_2=n_b,\qquad c_1,c_2\in O,
\]
and define \(T_a\) from padded thirteen-old-term completions
\[
Qt+t_0=n_b,\qquad t_0\in13O.
\]
Then \(h>11L\) for every \(h\in H\): otherwise \(64QL+b=Qh+c_1+c_2\le11QL+2v\), forcing \(53QL\le2v\), contrary to \(QL\ge L>v\). Similarly every \(t\in T_a\) satisfies \(t>10L\), since \(t_0\le13v\) and \(t\le10L\) would force \(54QL\le13v\). Thus, if the first-run quotient block \(G=X_1\subseteq[0,L]\), every sum of fewer than 11 elements of \(G\) is at most \(10L\) and every 11-sum is at most \(11L\); neither can hit \(T_a\) or \(H\). This establishes the required phase input invariant from the actual residue-trap shape, not from the generic 13-slot predicate. The proof is kernel-checked in the list-as-multiset model in `erdos881_k12_phase_invariant.lean`.

The old-set size bound also has to survive all 142 phases. At phase level \(m+1\), put \(\nu=2^{m+1}\) and \(K=\nu^{13}=8192^{m+1}\). The first run has \(|X_1|\le1600\cdot8192^m\), so \(8192|X_1|\le1600K\). The stage state bound \(4|O|\le256^{i_a}\) with \(i_a\le m\) gives \(|O|\le\nu^8\). The Lean-checked estimate therefore gives \(|O|+|X_1|\le K\). The phase input invariant is the half-budget \(2|\mathrm{Old}|\le\nu^{14}\): after 142 phases, at most \(1562K\) labels are added, and \(2(K+1562K)=3126K\le\nu K=\nu^{14}\) for \(\nu\ge3126\). This same budget implies the B5 estimate because \(2(11K+1)\le\nu^{14}\), hence \(o+11K+1\le\nu^{14}\) and \(8\nu^{140}\le\nu^{141}/128\) for the stated \(\nu\).

## Checking the six numerical hypotheses

The six hypotheses needed by the source's abstract BEL lemma become
\[
\begin{aligned}
&8(o+11K+1)^{10}\le E, &&\text{(B5)}\\
&32K^{10}\le E, &&\text{(equal small sums)}\\
&128(K^{10}E+K^{20}c)\le K^{20}E, &&\text{(congruences)}\\
&32\nu|J_b|\le K^{11}, &&\text{(missed big label)}\\
&32\nu K^{11}\cdot11(g+11K+1)^{10}|H|\le E^2, &&(P_H)\\
&32\nu K^{11}\cdot11(g+11K+1)^{10}|T_a|\le E^2. &&(P_{T_a})
\end{aligned}
\]

All six hold with substantial slack:

- The half-budget \(2o\le\nu^{14}\), together with \(2(11K+1)\le\nu^{14}\) at the stated \(\nu\), gives \(o+11K+1\le\nu^{14}\). Thus the first inequality follows from \(8\nu^{140}\le\nu^{141}/128=E\), as checked in the half-budget B5 lemma.
- The second follows from \(4096\le\nu^{11}\).
- For the third, \(K^{10}\ge512\) and \(c\le E/256\), so
  \[
  128(1/K^{10}+c/E)\le128(1/512+1/256)=3/4<1.
  \]
- Since \(|J_b|\le2^{141}\nu^{141}\), the fourth follows from
  \(2^{146}\le\nu\).
- Since \(g\le3200K\), we have \(g+11K+1\le4096K\). Using
  \(\sigma\le\nu/2^{256}\), the left side of either final inequality is at most
  \[
  \frac{32\cdot11\cdot4096^{10}}{2^{256}}\,\nu^{275}.
  \]
  The right side is \(E^2=\nu^{282}/16384\). The comparison reduces to
  \(11\cdot2^{-117}\le\nu^7\), which is immediate.

These are precisely the exponent constraints
\[
\theta\ge\beta+1,\quad
\gamma\ge10\theta+1,\quad
11\beta\ge\gamma+2,\quad
2\gamma\ge21\beta+2,
\]
together with the weaker \(\gamma\ge10\beta+2\), at
\((\beta,\theta,\gamma)=(13,14,141)\). The tuple is minimal: the first two inequalities and the third force
\(11\beta\ge10\beta+13\), hence \(\beta\ge13\), then \(\theta\ge14\) and \(\gamma\ge141\). The exact feasibility result is separately kernel-checked in `erdos881_k12_exponent_certificate.lean`.

The union of the three global bad events and the target-failure event has probability at most
\(1/8+1/8+1/8+1/8=1/2<1\). A successful labelling therefore exists. Its image set \(V\) has at most \(11K\) elements, preserves B5 and ForbFree, and represents every target outside a set of size at most \(|U|/\nu\) as a sum of 11 labels.

## One-level consequence

For \(i\ge256\), \(\nu\ge2^{256}>2^{141}\), so
\[
\operatorname{hi}(i)=2^{141}\nu^{141}<\nu^{142}.
\]
The level therefore contains fewer than \(\nu^{142}\) targets. Applying the one-phase lemma 142 times shrinks the residual target set by a factor \(\nu\) each time, so no target remains. The total number of labels added in one level is at most
\[
142\cdot11K=1562K.
\]
A subsequent stage may safely use the coarser budget \(3200K\), since \(2\cdot1562=3124<3200\).

## What remains before this is a theorem for Erdős #881

1. Obtain independent review of the 11-slot coefficient-vector argument, the two-coordinate anti-concentration bound, and the B5 collision estimate. The 16-slot source proof is a template, not a proof of this specialization.
2. Verify that the concrete stage definitions of H and Ta are exactly the pair-completion and padded-13-old-completion sets used by the new range-gap lemma; then port the list proof to the source project's Finset/Multiset types.
3. Integrate the provisional planting/stage scale with the BEL level parameter and prove all stage-transition bounds end-to-end. The BEL old-size mismatch itself is resolved by the half-budget `2*#Old <= nu^14`.
4. Integrate the one-level lemma with the nine-label planting construction and the order-12 stage. The arithmetic facts for nine planted labels, eight free labels, and the residual four old terms are in `erdos881_k12_counting.lean`.
5. Formalize the specialized BEL argument in Lean against a pinned copy of the source project, then obtain independent reviews from two persistent identities before promoting any complete solution.

This remains a candidate proof of a major intermediate lemma, not a claim that the order-12 extension is solved.
