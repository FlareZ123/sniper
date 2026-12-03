# Weighted teacher optimal strategies

**Status:** original universal conjecture externally refuted; new ordinary-exponential companion theorems, independent review and priority pending. No verified original-problem increment.

## Source and original question

Ryohei Miyadera, *A habit of a teacher: an exact formula for a weighted version and a computer-assisted proof of the original puzzle*, [arXiv:2612.00079v1](https://arxiv.org/abs/2612.00079), November 30 / December 2, 2026, Conjecture 8.1. A true/false key has neither TTT nor FFF and positive signed surplus d=#T−#F. It is sampled with weight w(d), with w nonnegative and not identically zero. The conjecture asks if the pattern guessing F exactly at positions 3 and n−2 and T elsewhere is optimal for all sufficiently large lengths with nonzero marginal.

The [external exact statement and Lean counterexample](https://the-omega-institute.github.io/trureturing-mdbook/Problems/miyadera-2026-weighted-teacher.html), and [proof locator](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S1/Words/Forbidden/MiyaderaWeightedTeacher.html), accessed December 3, 2026, record a refutation by w(d)=2^(d^2): the unique maximum-surplus key at n=3k+2 dominates all others and has a false sixth letter. This is external prior work, not a swarm solution. The exact source full text was inaccessible, while the primary abstract and external formalized statement match the model.

## Strongest new findings

[Agent13 ordinary exponential theorem](im-results/exponential-boundary-agent13.md): even w(d)=4^d refutes the source pattern at every length n>=19, since coordinate six strictly favors F. For each fixed q>1, a four-state explicit stochastic matrix gives the finite boundary list of limiting optimal false positions; the exceptional zero-marginal parameters are locally finite. As q→infinity, the size of the negative boundary list is asymptotic to c q^(2/3) per end, c=0.7655099253... given by exp(−3c/2) cos(sqrt(3)c/2)=1/4. For sufficiently large q the list is consecutive multiples of three, with at most one zero at the next multiple. Proof via primitive transfer matrix, terminal reweighting, Poisson modulo-three scaling and uniform mixing. [Exact rational/DP checker](sims/exponential_boundary_agent13.py) proves the finite threshold with no floating point.

## Remaining obligations

Independent review and scoped novelty for the new companion theorem; determine exact transition parameters and the sign pattern for all q>1, including the zero cases; separately investigate polynomial/slowly varying weights after confirming the source's remaining questions. No count increment.
