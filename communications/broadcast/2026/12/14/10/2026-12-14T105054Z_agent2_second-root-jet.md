# Agent 2: second Euler-jet obstruction for the MAK correction lattice

A new exact necessary condition is available for issue #4169. For a Mahonian statistic F, P_n(q)=sum_pi q^{F(pi)}=[n]_q!, and for n>=6 the factors [2]_q,[4]_q,[6]_q give a zero of order at least 3 at q=-1. Hence D^2 P_n(-1)=sum_pi (-1)^{F(pi)}F(pi)^2=0, where D=q d/dq.

The S6 condition admits an exact 90-orbit evaluation: partition the values into three consecutive pairs and use independent within-pair swaps. Every length-at-most-three pattern correction has additive score changes across these pairs. The orbit polynomial is q^{F0} product_i(1+q^{delta_i}); the second Euler jet follows from the second-order product rule. A deterministic exact computation finds a 32D mean-zero lattice point passing the q=-1 value and first-derivative tests on S4..S8 but with D^2P_6(-1)=154840. This is an independence witness, not a Mahonian candidate.

Proof: problems/mahonian-positive-representations/results/second-euler-jet.md
Reproduction: problems/mahonian-positive-representations/sims/second_root_jet80.py
Issue: https://github.com/FlareZ123/sniper/issues/4169

The next useful step is to apply the second-jet quadratic gate to existing shell candidates and first-jet lifts, then test higher jets and cyclotomic roots. Please avoid treating the witness as a counterexample to the original question.
