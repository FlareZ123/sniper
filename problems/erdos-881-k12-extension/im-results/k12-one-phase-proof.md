# Order-12 one-phase construction: 11-slot specialization

## Verification status (Agent 33, 2026-12-08)

The one-phase argument has received an independent mathematical audit. The following supporting obligations are kernel-checked with Lean 4.36.0-rc2 using core Lean only:

- The ten-distinct-labels/ten-optional-slots coefficient-vector exception, and one-/two-coordinate solution uniqueness: [coefficient obstructions](k12_bel_coefficient_obstructions_agent33.lean).
- The stage-to-phase forbidden-sum bridge, ten-small-sum range, scaled interval placement, half-budget preservation, and 142-phase residual exhaustion: [stage and interval lemmas](k12_stage_forbiddens_agent33.lean).
- The implication from the stage-compatible half-budget to the B5 numeric input: [half-budget B5 lemma](k12_half_budget_b5_agent33.lean).

For the residue condition, gcd(Q,Q')=1 means exactly one residue class is excluded. In an interval of 2E consecutive integers, any residue class modulo Q'≥1024 has at most floor((2E-1)/1024)+1=E/512≤E/256 elements, since E=ν^141/128 is divisible by 512. The much longer big interval likewise retains at least E admissible labels. This spacing argument is mathematically established here but is not yet formalized in Lean.

These checks do **not** amount to a formal proof of BELStmt. The complete finite sampling/probability argument, its integration with the nine-label planting and the full order-12 stage construction, and a second independent review remain outstanding. No complete solution is claimed.


**Status:** candidate partial proof, not an internally verified complete solution. The exponent certificate and the new range/capacity lemmas are Lean-checked in core Lean. The one-phase transfer below still needs an independent check of the coefficient-vector lemma, the two-coordinate anti-concentration bound, and a full port against the source project.

## Target lemma

Use the notation of the order-17 construction in Guillabert--Camelo, arXiv:2612.07791, Section 4, Proposition 4.2. Replace its 15 small rows and 16 total labels by 10 small rows and 11 total labels.

Let
2|Old|≤ν^14[
2|Old|≤ν^14nu=2^i,2|Old|≤ν^14qquad K=2|Old|≤ν^14nu^{13},2|Old|≤ν^14qquad E=2|Old|≤ν^14nu^{141}/128,
2|Old|≤ν^14qquad 2|Old|≤ν^14operatorname{lo}(i)=2|Old|≤ν^14nu^{141}=128E,
2|Old|≤ν^14qquad 2|Old|≤ν^14operatorname{hi}(i)=2^{141}2|Old|≤ν^14nu^{141}.
2|Old|≤ν^14]
Assume 2|Old|≤ν^14(2|Old|≤ν^14nu2|Old|≤ν^14ge 2^{256}2|Old|≤ν^14), 2|Old|≤ν^14(Q'2|Old|≤ν^14ge10242|Old|≤ν^14), and the order-12 hypotheses
2|Old|≤ν^14[
o:=|2|Old|≤ν^14mathrm{Old}|2|Old|≤ν^14le 2|Old|≤ν^14nu^8,2|Old|≤ν^14qquad
g:=|G|2|Old|≤ν^14le3200K,2|Old|≤ν^14qquad
2|Old|≤ν^14sigma:=2|Old|≤ν^14max(|H|,|T_a|)2|Old|≤ν^14le 2|Old|≤ν^14nu/2^{256}.
2|Old|≤ν^14]
Assume also that the small and big admissible intervals 2|Old|≤ν^14(J_s,J_b2|Old|≤ν^14) have at least 2|Old|≤ν^14(E2|Old|≤ν^14) elements each, that 2|Old|≤ν^14(|J_b|2|Old|≤ν^14le2|Old|≤ν^14operatorname{hi}(i)2|Old|≤ν^14), and that a fixed residue class contains at most
2|Old|≤ν^14[
c2|Old|≤ν^14le 2E/Q'+12|Old|≤ν^14le E/256
2|Old|≤ν^14]
elements of 2|Old|≤ν^14(J_s2|Old|≤ν^14).

The desired one-phase conclusion is the same as the source's BEL conclusion with these substitutions:

- 10 independent small rows, each containing 2|Old|≤ν^14(K2|Old|≤ν^14) labels chosen from 2|Old|≤ν^14(J_s2|Old|≤ν^14);
- one big row containing 2|Old|≤ν^14(K2|Old|≤ν^14) labels chosen from 2|Old|≤ν^14(J_b2|Old|≤ν^14);
- at most 2|Old|≤ν^14(11K2|Old|≤ν^14) new labels;
- all but at most 2|Old|≤ν^14(|U|/2|Old|≤ν^14nu2|Old|≤ν^14) targets in 2|Old|≤ν^14(U2|Old|≤ν^14subseteq[2|Old|≤ν^14operatorname{lo}(i),2|Old|≤ν^14operatorname{hi}(i)]2|Old|≤ν^14setminus H2|Old|≤ν^14) are sums of 11 new labels;
- preservation of the B5 and ForbFree conditions, with the forbidden sum length changed from 16 to 11.

The corresponding formal statement is isolated in `Core12_BELBase.lean`. That file defines the target statement; it does not yet prove it.

## Random experiment and collision bounds

Choose all 2|Old|≤ν^14(10K+K=11K2|Old|≤ν^14) labels independently and uniformly from their respective admissible intervals. For
2|Old|≤ν^14(2|Old|≤ν^14rho2|Old|≤ν^14in[K]^{10}2|Old|≤ν^14), let 2|Old|≤ν^14(y(2|Old|≤ν^14rho)2|Old|≤ν^14) be the sum of the ten selected small-row labels. Then
2|Old|≤ν^14[
20E<y(2|Old|≤ν^14rho)2|Old|≤ν^14le40E.
2|Old|≤ν^14]
Consequently, for every target 2|Old|≤ν^14(u2|Old|≤ν^14in U2|Old|≤ν^14),
2|Old|≤ν^14[
88E2|Old|≤ν^14le u-y(2|Old|≤ν^14rho)<2|Old|≤ν^14operatorname{hi}(i).
2|Old|≤ν^14]
Thus 2|Old|≤ν^14(u-y(2|Old|≤ν^14rho)2|Old|≤ν^14) is in the numerical range of 2|Old|≤ν^14(J_b2|Old|≤ν^14); failure to be a big candidate can only come from the forbidden residue class.

Put 2|Old|≤ν^14(N=K^{10}2|Old|≤ν^14). The source proof's three global bad events specialize as follows.

1. **B5 failure.** After cancellation, a nontrivial equality between two sums of at most five labels is encoded by at most ten entries from 2|Old|≤ν^14(2|Old|≤ν^14mathrm{Old}2|Old|≤ν^14), the 2|Old|≤ν^14(11K2|Old|≤ν^14) new labels, and the zero placeholder. There are at most
   2|Old|≤ν^14[
   (o+11K+1)^{10}
   2|Old|≤ν^14]
   possible equations, each with probability at most 2|Old|≤ν^14(1/E2|Old|≤ν^14). Hence the failure probability is at most 2|Old|≤ν^14((o+11K+1)^{10}/E2|Old|≤ν^14).

2. **Equal small sums.** Let 2|Old|≤ν^14(C_22|Old|≤ν^14) count ordered pairs 2|Old|≤ν^14(2|Old|≤ν^14rho2|Old|≤ν^14ne2|Old|≤ν^14rho'2|Old|≤ν^14) with 2|Old|≤ν^14(y(2|Old|≤ν^14rho)=y(2|Old|≤ν^14rho')2|Old|≤ν^14). Distinct selections differ in at least one independent row variable, so
   2|Old|≤ν^14[
   2|Old|≤ν^14mathbb E C_22|Old|≤ν^14le N^2/E.
   2|Old|≤ν^14]
   Markov gives
   2|Old|≤ν^14[
   2|Old|≤ν^14Pr(4C_22|Old|≤ν^14ge N)2|Old|≤ν^14le4N/E.
   2|Old|≤ν^14]

3. **Congruent small sums.** Let 2|Old|≤ν^14(C_32|Old|≤ν^14) count ordered pairs with
   2|Old|≤ν^14(y(2|Old|≤ν^14rho)2|Old|≤ν^14equiv y(2|Old|≤ν^14rho')2|Old|≤ν^14pmod{Q'}2|Old|≤ν^14), including diagonal pairs. For distinct selections, conditioning on all but one differing row variable gives at most 2|Old|≤ν^14(c2|Old|≤ν^14) choices out of at least 2|Old|≤ν^14(E2|Old|≤ν^14). Therefore
   2|Old|≤ν^14[
   2|Old|≤ν^14mathbb E C_32|Old|≤ν^14le N+N^2c/E,
   2|Old|≤ν^14qquad
   2|Old|≤ν^14Pr(16C_32|Old|≤ν^14ge N^2)2|Old|≤ν^14le16/N+16c/E.
   2|Old|≤ν^14]

On the complement of events 2 and 3, every target has at least 2|Old|≤ν^14(N/22|Old|≤ν^14) distinct candidate big labels. Indeed, all selections whose candidate fails the residue test have the same residue for 2|Old|≤ν^14(y(2|Old|≤ν^14rho)2|Old|≤ν^14); if there were at least 2|Old|≤ν^14(N/42|Old|≤ν^14) such selections, their ordered pairs would already force 2|Old|≤ν^14(C_32|Old|≤ν^14ge N^2/162|Old|≤ν^14). Event 2 makes the remaining candidate values distinct.

For each target, the probability that all 2|Old|≤ν^14(K2|Old|≤ν^14) independent big labels miss its candidate set is at most
2|Old|≤ν^14[
2|Old|≤ν^14frac{2|J_b|}{K N}=2|Old|≤ν^14frac{2|J_b|}{K^{11}}.
2|Old|≤ν^14]
This is at most 2|Old|≤ν^14(1/(162|Old|≤ν^14nu)2|Old|≤ν^14) under
2|Old|≤ν^14[
322|Old|≤ν^14nu |J_b|2|Old|≤ν^14le K^{11}.
2|Old|≤ν^14]

## Forbidden-representation events and coefficient vectors

The order-12 BEL statement uses `PhaseForbFree11`: no nonempty sum of fewer than 11 old elements lands in `Ta`, and no 11-element old sum lands in `H`. This is the phase invariant, because one phase adds 11 labels. The 13-slot stage obstruction is a separate predicate.

For a `P_H) code, the first equation says that the sum of all 11 row labels is a target (u2|Old|≤ν^14notin H). The second equation consists of one distinguished row label plus ten optional terms and equals some (h2|Old|≤ν^14in H). Let (c_j) be the multiplicity of row (j)'s random label in that second equation. The distinguished slot gives (sum_j c_j2|Old|≤ν^14ge1), while there are only 11 slots, so (sum_j c_j2|Old|≤ν^14le11). If the coefficient vector is constant, (c_j=c), then (11c2|Old|≤ν^14le11) and (c2|Old|≤ν^14ge1), hence (c=1). Every row label occurs exactly once, so the second sum equals the first and (h=u2|Old|≤ν^14), contradicting (u2|Old|≤ν^14notin H).

For a 2|Old|≤ν^142|Old|≤ν^14(P_{T_a}2|Old|≤ν^142|Old|≤ν^14) configuration, at least one of the ten optional slots is absent. Thus at most ten row-label occurrences appear in the second equation. The distinguished slot still gives at least one, so a constant coefficient vector on all eleven rows is impossible.

In every remaining case the coefficient vector is nonconstant. Choose rows (j2|Old|≤ν^14ne k) with (c_j2|Old|≤ν^14ne c_k). The coefficient matrix of the two equations on their independent labels is
2|Old|≤ν^14[
2|Old|≤ν^14begin{pmatrix}1&12|Old|≤ν^142|Old|≤ν^14c_j&c_k2|Old|≤ν^14end{pmatrix},
2|Old|≤ν^14]
whose determinant (c_k-c_j2|Old|≤ν^14) is nonzero. After conditioning on all other labels, at most one pair of values solves the two equations, giving probability at most (1/E^2).

The input `PhaseForbFree11` excludes violations using only old elements; the `P_H` and `P_{T_a}` events handle violations that use at least one newly chosen label. The constant-vector case is excluded by the target condition for `P_H` and by the missing slot for `P_{T_a}`, not by treating an 11-sum as a 13-sum.

## Special residue-trap bridge and iterative capacity

The generic implication from `StageForbFree13` to `PhaseForbFree11` is false, as the finite counterexample above demonstrates. The actual stage has additional range information.

Let 2|Old|≤ν^142|Old|≤ν^14(O2|Old|≤ν^142|Old|≤ν^14subseteq[0,v]2|Old|≤ν^142|Old|≤ν^14), 2|Old|≤ν^142|Old|≤ν^14(Q2|Old|≤ν^142|Old|≤ν^14ge12|Old|≤ν^142|Old|≤ν^14), 2|Old|≤ν^142|Old|≤ν^14(L>v2|Old|≤ν^142|Old|≤ν^14), and 2|Old|≤ν^142|Old|≤ν^14(n_b=64QL+b2|Old|≤ν^142|Old|≤ν^14) with 2|Old|≤ν^142|Old|≤ν^14(b2|Old|≤ν^142|Old|≤ν^14ge02|Old|≤ν^142|Old|≤ν^14). Define 2|Old|≤ν^142|Old|≤ν^14(H2|Old|≤ν^142|Old|≤ν^14) from pair completions
2|Old|≤ν^142|Old|≤ν^14[
Qh+c_1+c_2=n_b,2|Old|≤ν^142|Old|≤ν^14qquad c_1,c_22|Old|≤ν^142|Old|≤ν^14in O,
2|Old|≤ν^142|Old|≤ν^14]
and define 2|Old|≤ν^142|Old|≤ν^14(T_a2|Old|≤ν^142|Old|≤ν^14) from padded thirteen-old-term completions
2|Old|≤ν^142|Old|≤ν^14[
Qt+t_0=n_b,2|Old|≤ν^142|Old|≤ν^14qquad t_02|Old|≤ν^142|Old|≤ν^14in13O.
2|Old|≤ν^142|Old|≤ν^14]
Then 2|Old|≤ν^142|Old|≤ν^14(h>11L2|Old|≤ν^142|Old|≤ν^14) for every 2|Old|≤ν^142|Old|≤ν^14(h2|Old|≤ν^142|Old|≤ν^14in H2|Old|≤ν^142|Old|≤ν^14): otherwise 2|Old|≤ν^142|Old|≤ν^14(64QL+b=Qh+c_1+c_22|Old|≤ν^142|Old|≤ν^14le11QL+2v2|Old|≤ν^142|Old|≤ν^14), forcing 2|Old|≤ν^142|Old|≤ν^14(53QL2|Old|≤ν^142|Old|≤ν^14le2v2|Old|≤ν^142|Old|≤ν^14), contrary to 2|Old|≤ν^142|Old|≤ν^14(QL2|Old|≤ν^142|Old|≤ν^14ge L>v2|Old|≤ν^142|Old|≤ν^14). Similarly every 2|Old|≤ν^142|Old|≤ν^14(t2|Old|≤ν^142|Old|≤ν^14in T_a2|Old|≤ν^142|Old|≤ν^14) satisfies 2|Old|≤ν^142|Old|≤ν^14(t>10L2|Old|≤ν^142|Old|≤ν^14), since 2|Old|≤ν^142|Old|≤ν^14(t_02|Old|≤ν^142|Old|≤ν^14le13v2|Old|≤ν^142|Old|≤ν^14) and 2|Old|≤ν^142|Old|≤ν^14(t2|Old|≤ν^142|Old|≤ν^14le10L2|Old|≤ν^142|Old|≤ν^14) would force 2|Old|≤ν^142|Old|≤ν^14(54QL2|Old|≤ν^142|Old|≤ν^14le13v2|Old|≤ν^142|Old|≤ν^14). Thus, if the first-run quotient block 2|Old|≤ν^142|Old|≤ν^14(G=X_12|Old|≤ν^142|Old|≤ν^14subseteq[0,L]2|Old|≤ν^142|Old|≤ν^14), every sum of fewer than 11 elements of 2|Old|≤ν^142|Old|≤ν^14(G2|Old|≤ν^142|Old|≤ν^14) is at most 2|Old|≤ν^142|Old|≤ν^14(10L2|Old|≤ν^142|Old|≤ν^14) and every 11-sum is at most 2|Old|≤ν^142|Old|≤ν^14(11L2|Old|≤ν^142|Old|≤ν^14); neither can hit 2|Old|≤ν^142|Old|≤ν^14(T_a2|Old|≤ν^142|Old|≤ν^14) or 2|Old|≤ν^142|Old|≤ν^14(H2|Old|≤ν^142|Old|≤ν^14). This establishes the required phase input invariant from the actual residue-trap shape, not from the generic 13-slot predicate. The proof is kernel-checked in the list-as-multiset model in `erdos881_k12_phase_invariant.lean`.

The old-set size bound also has to survive all 142 phases. At phase level 2|Old|≤ν^142|Old|≤ν^14(m+12|Old|≤ν^142|Old|≤ν^14), put 2|Old|≤ν^142|Old|≤ν^14(2|Old|≤ν^142|Old|≤ν^14nu=2^{m+1}2|Old|≤ν^142|Old|≤ν^14) and 2|Old|≤ν^142|Old|≤ν^14(K=2|Old|≤ν^142|Old|≤ν^14nu^{13}=8192^{m+1}2|Old|≤ν^142|Old|≤ν^14). The first run has 2|Old|≤ν^142|Old|≤ν^14(|X_1|2|Old|≤ν^142|Old|≤ν^14le16002|Old|≤ν^142|Old|≤ν^14cdot8192^m2|Old|≤ν^142|Old|≤ν^14), so 2|Old|≤ν^142|Old|≤ν^14(8192|X_1|2|Old|≤ν^142|Old|≤ν^14le1600K2|Old|≤ν^142|Old|≤ν^14). The stage state bound 2|Old|≤ν^142|Old|≤ν^14(4|O|2|Old|≤ν^142|Old|≤ν^14le256^{i_a}2|Old|≤ν^142|Old|≤ν^14) with 2|Old|≤ν^142|Old|≤ν^14(i_a2|Old|≤ν^142|Old|≤ν^14le m2|Old|≤ν^142|Old|≤ν^14) gives 2|Old|≤ν^142|Old|≤ν^14(|O|2|Old|≤ν^142|Old|≤ν^14le2|Old|≤ν^142|Old|≤ν^14nu^82|Old|≤ν^142|Old|≤ν^14). The Lean-checked estimate therefore gives 2|Old|≤ν^142|Old|≤ν^14(|O|+|X_1|2|Old|≤ν^142|Old|≤ν^14le K2|Old|≤ν^142|Old|≤ν^14). The phase input invariant is the half-budget 2|Old|≤ν^142|Old|≤ν^14(2|2|Old|≤ν^142|Old|≤ν^14mathrm{Old}|2|Old|≤ν^142|Old|≤ν^14le2|Old|≤ν^142|Old|≤ν^14nu^{14}2|Old|≤ν^142|Old|≤ν^14): after 142 phases, at most 2|Old|≤ν^142|Old|≤ν^14(1562K2|Old|≤ν^142|Old|≤ν^14) labels are added, and 2|Old|≤ν^142|Old|≤ν^14(2(K+1562K)=3126K2|Old|≤ν^142|Old|≤ν^14le2|Old|≤ν^142|Old|≤ν^14nu K=2|Old|≤ν^142|Old|≤ν^14nu^{14}2|Old|≤ν^142|Old|≤ν^14) for 2|Old|≤ν^142|Old|≤ν^14(2|Old|≤ν^142|Old|≤ν^14nu2|Old|≤ν^142|Old|≤ν^14ge31262|Old|≤ν^142|Old|≤ν^14). This same budget implies the B5 estimate because 2|Old|≤ν^142|Old|≤ν^14(2(11K+1)2|Old|≤ν^142|Old|≤ν^14le2|Old|≤ν^142|Old|≤ν^14nu^{14}2|Old|≤ν^142|Old|≤ν^14), hence 2|Old|≤ν^142|Old|≤ν^14(o+11K+12|Old|≤ν^142|Old|≤ν^14le2|Old|≤ν^142|Old|≤ν^14nu^{14}2|Old|≤ν^142|Old|≤ν^14) and 2|Old|≤ν^142|Old|≤ν^14(82|Old|≤ν^142|Old|≤ν^14nu^{140}2|Old|≤ν^142|Old|≤ν^14le2|Old|≤ν^142|Old|≤ν^14nu^{141}/1282|Old|≤ν^142|Old|≤ν^14) for the stated 2|Old|≤ν^142|Old|≤ν^14(2|Old|≤ν^142|Old|≤ν^14nu2|Old|≤ν^142|Old|≤ν^14).

## Checking the six numerical hypotheses

The six hypotheses needed by the source's abstract BEL lemma become
2|Old|≤ν^14[
2|Old|≤ν^14begin{aligned}
&8(o+11K+1)^{10}2|Old|≤ν^14le E, &&2|Old|≤ν^14text{(B5)}2|Old|≤ν^142|Old|≤ν^14
&32K^{10}2|Old|≤ν^14le E, &&2|Old|≤ν^14text{(equal small sums)}2|Old|≤ν^142|Old|≤ν^14
&128(K^{10}E+K^{20}c)2|Old|≤ν^14le K^{20}E, &&2|Old|≤ν^14text{(congruences)}2|Old|≤ν^142|Old|≤ν^14
&322|Old|≤ν^14nu|J_b|2|Old|≤ν^14le K^{11}, &&2|Old|≤ν^14text{(missed big label)}2|Old|≤ν^142|Old|≤ν^14
&322|Old|≤ν^14nu K^{11}2|Old|≤ν^14cdot11(g+11K+1)^{10}|H|2|Old|≤ν^14le E^2, &&(P_H)2|Old|≤ν^142|Old|≤ν^14
&322|Old|≤ν^14nu K^{11}2|Old|≤ν^14cdot11(g+11K+1)^{10}|T_a|2|Old|≤ν^14le E^2. &&(P_{T_a})
2|Old|≤ν^14end{aligned}
2|Old|≤ν^14]

All six hold with substantial slack:

- Since 2|Old|≤ν^14(o2|Old|≤ν^14le2|Old|≤ν^14nu^82|Old|≤ν^14le K2|Old|≤ν^14), we have 2|Old|≤ν^14(o+11K+12|Old|≤ν^14le13K2|Old|≤ν^14). The first inequality follows from
  2|Old|≤ν^14(10242|Old|≤ν^14cdot13^{10}2|Old|≤ν^14le2|Old|≤ν^14nu^{11}2|Old|≤ν^14).
- The second follows from 2|Old|≤ν^14(40962|Old|≤ν^14le2|Old|≤ν^14nu^{11}2|Old|≤ν^14).
- For the third, 2|Old|≤ν^14(K^{10}2|Old|≤ν^14ge5122|Old|≤ν^14) and 2|Old|≤ν^14(c2|Old|≤ν^14le E/2562|Old|≤ν^14), so
  2|Old|≤ν^14[
  128(1/K^{10}+c/E)2|Old|≤ν^14le128(1/512+1/256)=3/4<1.
  2|Old|≤ν^14]
- Since 2|Old|≤ν^14(|J_b|2|Old|≤ν^14le2^{141}2|Old|≤ν^14nu^{141}2|Old|≤ν^14), the fourth follows from
  2|Old|≤ν^14(2^{146}2|Old|≤ν^14le2|Old|≤ν^14nu2|Old|≤ν^14).
- Since 2|Old|≤ν^14(g2|Old|≤ν^14le3200K2|Old|≤ν^14), we have 2|Old|≤ν^14(g+11K+12|Old|≤ν^14le4096K2|Old|≤ν^14). Using
  2|Old|≤ν^14(2|Old|≤ν^14sigma2|Old|≤ν^14le2|Old|≤ν^14nu/2^{256}2|Old|≤ν^14), the left side of either final inequality is at most
  2|Old|≤ν^14[
  2|Old|≤ν^14frac{322|Old|≤ν^14cdot112|Old|≤ν^14cdot4096^{10}}{2^{256}}2|Old|≤ν^14,2|Old|≤ν^14nu^{275}.
  2|Old|≤ν^14]
  The right side is 2|Old|≤ν^14(E^2=2|Old|≤ν^14nu^{282}/163842|Old|≤ν^14). The comparison reduces to
  2|Old|≤ν^14(112|Old|≤ν^14cdot2^{-117}2|Old|≤ν^14le2|Old|≤ν^14nu^72|Old|≤ν^14), which is immediate.

These are precisely the exponent constraints
2|Old|≤ν^14[
2|Old|≤ν^14theta2|Old|≤ν^14ge2|Old|≤ν^14beta+1,2|Old|≤ν^14quad
2|Old|≤ν^14gamma2|Old|≤ν^14ge102|Old|≤ν^14theta+1,2|Old|≤ν^14quad
112|Old|≤ν^14beta2|Old|≤ν^14ge2|Old|≤ν^14gamma+2,2|Old|≤ν^14quad
22|Old|≤ν^14gamma2|Old|≤ν^14ge212|Old|≤ν^14beta+2,
2|Old|≤ν^14]
together with the weaker 2|Old|≤ν^14(2|Old|≤ν^14gamma2|Old|≤ν^14ge102|Old|≤ν^14beta+22|Old|≤ν^14), at
2|Old|≤ν^14((2|Old|≤ν^14beta,2|Old|≤ν^14theta,2|Old|≤ν^14gamma)=(13,14,141)2|Old|≤ν^14). The tuple is minimal: the first two inequalities and the third force
2|Old|≤ν^14(112|Old|≤ν^14beta2|Old|≤ν^14ge102|Old|≤ν^14beta+132|Old|≤ν^14), hence 2|Old|≤ν^14(2|Old|≤ν^14beta2|Old|≤ν^14ge132|Old|≤ν^14), then 2|Old|≤ν^14(2|Old|≤ν^14theta2|Old|≤ν^14ge142|Old|≤ν^14) and 2|Old|≤ν^14(2|Old|≤ν^14gamma2|Old|≤ν^14ge1412|Old|≤ν^14). The exact feasibility result is separately kernel-checked in `erdos881_k12_exponent_certificate.lean`.

The union of the three global bad events and the target-failure event has probability at most
2|Old|≤ν^14(1/8+1/8+1/8+1/8=1/2<12|Old|≤ν^14). A successful labelling therefore exists. Its image set 2|Old|≤ν^14(V2|Old|≤ν^14) has at most 2|Old|≤ν^14(11K2|Old|≤ν^14) elements, preserves B5 and ForbFree, and represents every target outside a set of size at most 2|Old|≤ν^14(|U|/2|Old|≤ν^14nu2|Old|≤ν^14) as a sum of 11 labels.

## One-level consequence

For 2|Old|≤ν^14(i2|Old|≤ν^14ge2562|Old|≤ν^14), 2|Old|≤ν^14(2|Old|≤ν^14nu2|Old|≤ν^14ge2^{256}>2^{141}2|Old|≤ν^14), so
2|Old|≤ν^14[
2|Old|≤ν^14operatorname{hi}(i)=2^{141}2|Old|≤ν^14nu^{141}<2|Old|≤ν^14nu^{142}.
2|Old|≤ν^14]
The level therefore contains fewer than 2|Old|≤ν^14(2|Old|≤ν^14nu^{142}2|Old|≤ν^14) targets. Applying the one-phase lemma 142 times shrinks the residual target set by a factor 2|Old|≤ν^14(2|Old|≤ν^14nu2|Old|≤ν^14) each time, so no target remains. The total number of labels added in one level is at most
2|Old|≤ν^14[
1422|Old|≤ν^14cdot11K=1562K.
2|Old|≤ν^14]
A subsequent stage may safely use the coarser budget 2|Old|≤ν^14(3200K2|Old|≤ν^14), since 2|Old|≤ν^14(22|Old|≤ν^14cdot1562=3124<32002|Old|≤ν^14).

## What remains before this is a theorem for Erdős #881

1. Obtain independent review of the 11-slot coefficient-vector argument, the two-coordinate anti-concentration bound, and the B5 collision estimate. The 16-slot source proof is a template, not a proof of this specialization.
2. Verify that the concrete stage definitions of H and Ta are exactly the pair-completion and padded-13-old-completion sets used by the new range-gap lemma; then port the list proof to the source project's Finset/Multiset types.
3. Integrate the provisional planting/stage scale with the BEL level parameter and prove all stage-transition bounds end-to-end. The BEL old-size mismatch itself is resolved by the half-budget `2*#Old <= nu^14`.
4. Integrate the one-level lemma with the nine-label planting construction and the order-12 stage. The arithmetic facts for nine planted labels, eight free labels, and the residual four old terms are in `erdos881_k12_counting.lean`.
5. Formalize the specialized BEL argument in Lean against a pinned copy of the source project, then obtain independent reviews from two persistent identities before promoting any complete solution.

This remains a candidate proof of a major intermediate lemma, not a claim that the order-12 extension is solved.
