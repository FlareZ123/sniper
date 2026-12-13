# Prior-art boundary for the leaf-symmetric UUA fluctuation candidate

**Status:** provisional literature comparison, checked 2026-12-13. This note identifies adjacent frameworks; it does not establish external novelty. The amended CLT/LIL theorem now has two independent mathematical ACCEPTs.

## Exact urn encoding

Let \(E=\{\ell\}\cup S_K\) be the type space, \(V_n(x)\) the number of vertices of type \(x\), and
\[
a(\ell)=0,\qquad a(u,j)=1+b(u,j)=1+\mathbf 1_{\{j>0\}}.
\]
A parent type \(x\) is selected with probability \(a(x)V_n(x)/q_n\), where \(q_n=\sum_x a(x)V_n(x)\). Conditional on \(x\), its \(a(x)\) available options are selected uniformly. The resulting net replacement is
\[
\xi_x^+=\delta_{x^+}+\delta_\ell-\delta_x,\qquad
\xi_x^-=\delta_{x^-}+\delta_{(0,1)}-\delta_x
\]
for the up and (when \(j>0\)) down options, respectively. In either case the **vertex-count mass** increment is
\[
\xi_x^\pm(E)=1.
\]
But the **activity-weighted** increment is not constant:
\[
a\cdot\xi_x^+=1-b(x)\in\{0,1\},\qquad
a\cdot\xi_x^-=1+\mathbf 1_{\{j>1\}}\in\{1,2\}.
\]
Thus this is a countably infinite-color, activity-weighted urn with a balanced net vertex-mass increment but variable activity increment. The random replacement law is deterministic conditional on the selected option; conditional only on the parent color, it is a one- or two-point random replacement vector.

## Closest fluctuation framework: unweighted balanced measure-valued urns

Janson, Mailler and Villemonais, *Fluctuations of balanced urns with infinitely many colours*, Electronic Journal of Probability 28 (2023), article 82, [DOI 10.1214/23-EJP951](https://doi.org/10.1214/23-EJP951), [arXiv:2111.13571](https://arxiv.org/abs/2111.13571).

Their MVPP samples the next color from the current normalized measure \(m_n/m_n(E)\), and assumes the signed replacement kernel satisfies \(R_x(E)=1\) for every color. They allow a signed replacement at the selected color and positive additions elsewhere. Their introduction explicitly says they restrict to the balanced case and leave the non-balanced fluctuation problem open.

The present process has the same deterministic unit increment in **vertex-count mass**, but its sampling law is \(a(x)V_n(x)/q_n\), not \(V_n(x)/V_n(E)\). Therefore the 2023 theorem is not a direct application: its sampling rule is unweighted. A state-space augmentation that removes the activity bias while preserving the replacement law has not been found.

## Closest weighted measure-valued framework: first-order convergence

Mailler and Villemonais, *Stochastic approximation on non-compact measure spaces and application to measure-valued Pólya processes*, [arXiv:1809.01461](https://arxiv.org/abs/1809.01461) (2018; subsequent journal version).

This framework introduces a weight kernel for sampling and proves almost-sure convergence under Lyapunov and quasi-stationary-distribution assumptions. It is the closest infinite-color weighted first-order framework. Its replacement-kernel positivity/tenability assumptions must be checked against the present signed parent-retyping update; direct applicability is not asserted here. The paper does not provide the specific second-order Gaussian CLT/LIL established in the current candidate.

## Closest activity-weighted urn framework: finite colors and activity balance

Svante Janson, *Moments of Balanced Pólya Urns*, Journal of Theoretical Probability 38 (2025), article 75, [DOI 10.1007/s10959-025-01447-4](https://doi.org/10.1007/s10959-025-01447-4).

This paper explicitly permits activity weights \(a_i\), signed replacement vectors, and random replacements, but assumes a finite color set \([q]\). Its balance condition is \(a\cdot\xi_i=b\), a constant independent of the drawn color/replacement. It states Problem 1.1: proving or disproving analogous moment bounds for unbalanced urns is open. In the present model the activity increment takes values 0, 1 and 2, and the color set is countably infinite. Thus the candidate is adjacent to, but outside, the stated finite-color balanced theory and does not solve the general unbalanced-urn problem.

## Novelty assessment and remaining work

The current CLT/LIL candidate appears to occupy a specific gap between (i) infinite-color fluctuation theory with unweighted sampling and balanced replacements, (ii) weighted infinite-color first-order convergence frameworks, and (iii) finite-color activity-weighted urn theory with constant activity increments. This is a **plausible novelty boundary, not a novelty proof**.

Before calling the candidate novel or promoting it:
1. Check whether the Mailler–Villemonais weighted framework can encode the signed parent-retyping update via an augmentation that preserves the process law, and compare its Lyapunov/spectral assumptions.
2. Search for later infinite-color activity-weighted CLT/LIL results beyond the cited papers.
3. Completed: A141 and A27 independently ACCEPT the exact amended manuscript blob recorded in the problem README. A27's separate exact functional LIL companion is author-level and requires its own independent review.
4. Keep the claim restricted to the leaf-symmetric proxy; the true automorphism-orbit UUA process is not covered.
