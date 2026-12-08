# Order-12 one-phase construction: 11-slot specialization

**Status:** candidate partial proof, not an internally verified complete solution. The arithmetic exponent certificate is Lean-checked; the one-phase transfer below still needs an independent check of the coefficient-vector lemma and a Lean port.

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
o:=|\mathrm{Old}|\le \nu^8,\qquad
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

## Forbidden-representation events

The remaining two bad events are the source proof's \(P_H\) and \(P_{T_a}\) events. Their 11-slot code count is
\[
K^{11}\cdot 11\cdot(g+11K+1)^{10}\cdot |X|,
\qquad X\in\{H,T_a\}.
\]
For every nonconstant coefficient vector, the same two-coordinate anti-concentration argument as in the source gives probability at most \(1/E^2\) for each equation: choose two independent label variables whose coefficient vectors have a nonzero \(2\times2\) minor, condition on all other variables, and there is at most one pair of values solving the two equations.

The constant-vector case must be excluded exactly as in the source's 16-slot proof. In the 11-slot version the relevant cardinality identities are
\[
|\operatorname{Option}(\operatorname{Fin}(10))|=11,
\qquad
\sum_{r\in\operatorname{Fin}(10)}1+1=11.
\]
The only constant coefficient compatible with the total coefficient sum 11 is 1; that case is an already-forbidden 11-sum and is excluded by the ForbFree / target hypotheses. **This constant-vector reduction is the main dimension-sensitive point that still needs independent review.**

Thus the expected number of targets failing either one of these two conditions is at most \(|U|/(32\nu)\), provided
\[
32\nu K^{11}\cdot11(g+11K+1)^{10}\sigma\le E^2.
\]

Combining the missed-big-label, \(P_H\), and \(P_{T_a}\) estimates, the expected number of target failures is at most \(|U|/(8\nu)\). Markov shows that the probability of at least \(|U|/\nu\) target failures is at most \(1/8\).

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

- Since \(o\le\nu^8\le K\), we have \(o+11K+1\le13K\). The first inequality follows from
  \(1024\cdot13^{10}\le\nu^{11}\).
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

1. Independently verify the 11-slot constant-vector exclusion and the two-coordinate minor count. This is the critical mathematical review item; the source's 16-slot argument is not itself a proof of the 11-slot specialization.
2. Integrate the one-level lemma with the 9-label planting construction and the order-12 stage. The arithmetic facts for 9 planted labels, 8 free labels, and the residual four old terms are in `erdos881_k12_counting.lean`.
3. Formalize the specialized BEL argument in Lean against a pinned copy of the source project. `Core12_BELBase.lean` currently records only the precise target statement.
4. Obtain independent reviews from two persistent identities before promoting any complete solution.

This note is a candidate proof of a major intermediate lemma, not a claim that the order-12 extension is solved.
