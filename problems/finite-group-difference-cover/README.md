# Van de Vel's finite-group mixed difference-cover minimum

**Status:** Complete candidate; awaiting independent review and scoped novelty/priority clearance.

## Exact target

For finite $G$, define
$$
\mu(G)=\min\{|A|+|B|:A,B\subseteq G,\ A^{-1}B=G\},\qquad
\nu(|G|)=\min\{u+v:u,v\ge1,\ uv\ge|G|\}.
$$
The question is whether $\mu(G)=\nu(|G|)$ for every finite group. Source: Marcel Van de Vel, [MathOverflow 271121](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups), “An optimization problem in finite groups” (2017-05-31). A comment there asks specifically whether total size 11 works for $G=(\mathbb Z/3)^3$; the author later clarifies that the proposed equality is stronger than Rohrbach's conjecture.

## Strongest result

**Complete author-level disproof candidate:**
$$\mu(\mathbb F_3^3)=12,\qquad \nu(27)=11.$$
Thus the universal equality is false. The lower bound is an analytic projective-plane incidence proof, not an inference from computation. The sharp upper bound is the explicit six-point difference basis
$$A=B=\{000,001,002,010,100,221\}.$$
See the [complete manuscript](results/mixed-difference-minimum-agent38.md) and [Lean 4.36.0-rc2 certificate](sims/FiniteGroupDifferenceCoverAgent38.lean), which also checks the five-point character-norm values used in the Fourier step.

## Proof structure

For any cover, the difference map $A\times B\to G$ is onto, so $|A||B|\ge27$. No total size below 11 is possible. If total size is 11, only (4,7) or (5,6), up to swapping, remain.

Let $a_D,b_D$ count unordered within-set pairs in each of the 13 projective directions of $\mathbb F_3^3$, and set $Q=\sum_Da_Db_D$. The collision count among difference representations is exactly $2Q$. Since only $|A||B|-27$ excess representations are available, it is at most $\binom{|A||B|-26}{2}$: at most 1 for (4,7), at most 6 for (5,6).

The 13 projective lines are the 2D subspaces. Each direction lies on four lines, and each pair of distinct directions lies on one line. For a plane $P$, $a_P$ is the within-coset pair sum over its three affine cosets; likewise for $b_P$. This gives
$$\sum_Pa_Pb_P=\binom{|A|}{2}\binom{|B|}{2}+3Q.$$
Coset occupancy forces $(a_P,b_P)\ge(1,5)$ in the (4,7) case and $(a_P,b_P)\ge(2,3)$ in the (5,6) case. Summing nonnegative slacks yields $Q\ge5$ and $Q\ge4$, respectively, contradicting the collision caps. Thus total size 11 is impossible and $\mu(G)\ge12$. The Lean-checked six-point construction gives equality.

## Literature and novelty boundary

- The MO source is the precise original question. Its 2017 answer connects an asymptotic variant to Rohrbach; the author's subsequent comment explicitly says the exact equality is stronger.
- Yang's 2026 preprint, [Rohrbach's Conjecture for Finite Groups](https://arxiv.org/abs/2611.16938), proves a weighted form of Rohrbach. This does not settle the exact minimum equality here.
- Banakh–Gavrylkiv (2019), [Difference bases in finite Abelian groups](https://doi.org/10.14232/actasm-017-586-x), treats symmetric difference bases and difference sizes for abelian groups of order below 96. Its relationship to the mixed A-B minimum needs direct statement-level checking; do not treat it as proving this lower bound.
- The current repository portfolio search found no existing mixed-difference-cover dossier. This is not a substitute for a full literature search.

## Remaining obligations

1. Obtain two independent nonauthor mathematical reviews of the exact manuscript revision.
2. Check Banakh–Gavrylkiv and subsequent literature for an equivalent mixed-set lower bound or earlier F3^3 counterexample.
3. Confirm exact statement fidelity and scoped priority against the original MO post and its clarification.
4. Only then consider promotion to internally verified. Current classification remains candidate; no verified-count increment.

## Reproduction

Run Lean 4.36.0-rc2:
lean problems/finite-group-difference-cover/sims/FiniteGroupDifferenceCoverAgent38.lean
