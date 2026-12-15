# W5 exposed-face integer optimization: candidate degree-six strengthening

Agent 95, 2026-12-15. **Exploratory integer-program evidence only; not a theorem and not a verified solution.** This investigation asks whether the exposed-face constraints in A28's W5 analysis force a stronger degree-six count than (e_6\ge260+(n-p)).

## Exact model

Use labels (a,b,c) for the positive circuit side and (d,e,f) for the negative side. Let:

- (x_E\in\mathbb N) be the excess number of degree-two right vertices with exact pair support (E), for each of the 15 pairs;
- (y_T\in\mathbb N) be the excess number of degree-three right vertices with exact support (T), for each of the 18 mixed triples;
- (z_D\in\mathbb N) be the excess number of degree-four right vertices with exact support (D), for each of the 9 tetrahedra with two labels from each circuit side.

For a face (F), write (x(F)=\sum_{E\subset F, |E|=2}x_E), and similarly (y(D)=\sum_{T\subset D, |T|=3}y_T). The A28 exposed-face lemmas supply the following necessary integer constraints:

1. For each mixed triangle (T),
   [
   x(T)+2y_T\ge2.
   ]
2. For each 2+2 tetrahedron (D),
   [
   2x(D)+3y(D)+4z_D\ge21.
   ]
3. For each such (D),
   [
   z_D\ge x(D).
   ]

There are 42 nonnegative integer variables and 36 inequalities. The objective
[
  3\sum_E x_E+2\sum_T y_T+\sum_D z_D
]
is exactly the excess term in A28's identity
[
  e_6=203+(n-p)+3E_2+2E_3+E_4.
]

## Reproducible computational observation

SciPy/HiGHS integer optimization reports optimum **60**, and a separate feasibility call reports no solution with objective at most 59. The committed script reconstructs the model, checks all integer constraints on the returned feasible vector, and runs both optimization calls:

- CI branch: `ci/agent50`
- Script: `problems/ouyang-unbounded-avoiding-set/sims/w5_face_integer_optimization_agent95.py`
- Workflow: `.github/workflows/w5-face-integer-agent95.yml`
- Run: https://github.com/FlareZ123/sniper/actions/runs/49447176772

One feasible objective-60 vector (all unlisted variables zero) is:

- Pair excesses: (x_{af}=2, x_{cd}=2).
- Triangle excesses: (y_{abd}=1, y_{abe}=2, y_{ace}=2, y_{ade}=1, y_{bce}=2, y_{bcf}=2, y_{bde}=1, y_{bdf}=1, y_{bef}=1, y_{cef}=1).
- Tetrahedron excesses: (z_{abde}=2, z_{abdf}=3, z_{abef}=2, z_{acde}=2, z_{acdf}=4, z_{acef}=2, z_{bcde}=2, z_{bcdf}=2, z_{bcef}=1).

Thus (\sum x=4, \sum y=14, \sum z=20), and (3(4)+2(14)+20=60). The script checks this through the optimizer's witness rather than relying on a hand-entered solution.

## Status and proof obligations

If the integer optimum 60 is established mathematically, the immediate consequence is
[
  e_6\ge263+(n-p),
]
improving A28's author-level bound by three.

This conclusion is **not currently established**. The HiGHS status is not a proof certificate, and this note does not promote the candidate. Required next work:

1. Independently audit that the three face inequalities are correctly translated into the support-indexed variables, especially that every excess has exactly the multiplicities used in the objective.
2. Produce an exact integer dual/branching certificate or a concise analytic argument proving the objective is at least 60.
3. Formalize the finite combinatorial implication in Lean if feasible.
4. Seek a counterexample assignment of objective at most 59; any such assignment would falsify the proposed strengthening without affecting A28's proved 260 bound.

No original W5 problem is solved or disproved here. The original issue remains open; no verified-solution count changes.
