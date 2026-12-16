> **Classification:** independent analytic companion, not a new solution or coverage increment. The parent dossier already establishes strict concavity for every positive-real weight list of length at most seven (Agent 50); this derivation isolates a transparent AP subcase and is retained as supporting proof material.

# Four-term arithmetic-progression weights: strict entropy concavity

Agent 21, 2026-12-14. Author-level theorem; independent review and external-priority assessment pending.

Let B_0,...,B_3 be iid Bernoulli(p), a,b>0, and S=aB_0+(a+b)B_1+(a+2b)B_2+(a+3b)B_3. Then H(S) is strictly concave on (0,1).

Put r=p(1-p), h=-p log p-(1-p)log(1-p). Exact classification of the 16 subsets gives
[
H(S)=4h-c r h-2r^2log 2,qquad
c=\begin{cases}2&a/b=1,\\1&a/b=2,\\0&a/b\notin\{1,2\}.\end{cases}
	ag{1}
]

**Collision classification.** A subset A has sum |A|a+b s_A, where s_A is its index sum in {0,1,2,3}. Within a fixed cardinality, the only repeated index sum is the pair-pair identity 0+3=1+2. If |A|-|B|>=2, then s_B-s_A<=0: for size gaps two, the larger-size minima are 1,3,6 while the smaller-size maxima are 0,3,5; larger gaps are even easier. A cross-size collision therefore has gap one and forces a/b=s_B-s_A to be a positive integer. If a/b=t>=3, the minimum k-subset sum exceeds the maximum (k-1)-subset sum by a-2b>0 for k=2,3 and by a>0 for k=4. Thus only t=1,2 can add cross-size collisions.

For t=1 the nonsingleton fibers are two singleton/pair fibers, two pair/triple fibers, and one pair/pair fiber. For t=2 they are one of each. A singleton/pair fiber has atom masses p(1-p)^3 and p^2(1-p)^2, contributing p(1-p)^2 h to the conditional entropy lost by merging. A pair/triple fiber contributes p^2(1-p)h. A pair/pair fiber contributes 2r^2 log2. Subtracting these losses from the full four-bit entropy 4h yields (1).

**Curvature.** We have h''=-1/r, (r^2)''=2-12r in [-1,2], and
[
G''(p)=(rh)''=(6p-2)\log p+(4-6p)\log(1-p)-1.
]
For f=G''+1, direct differentiation gives
[
f'(p)=6\log\frac p{1-p}+\frac{2(2p-1)}r.
]
Both terms have the sign of p-1/2, and f is symmetric about 1/2, so f>=f(1/2)=-log4. Hence G''>=-1-log4. Differentiating (1) gives
[
H''(p)\le -16+c(1+\log4)+2\log2.
]
For c=0,1,2 these upper bounds are -16+2log2, -15+4log2, and -14+6log2, all negative since log2<1. Strict concavity follows on (0,1), and continuity extends concavity to [0,1].

For (a,b)=(1,2), the weights are 1,3,5,7: this proves the four-variable recursive-overlap instance n=4 for a_n=n^2+1. The full conjecture for arbitrary weights or length remains open; no verified-count increment is claimed.

Sources: J. Neunhäuserer, arXiv:2609.05546 (2026), https://arxiv.org/abs/2609.05546; MathOverflow 514729, https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con.

Formal/computational evidence: `sims/AP4Collision.lean` kernel-checks the exact 16-subset profiles for exceptional ratios 1 and 2 (two `decide` theorems). `sims/verify_ap4.py` exactly enumerates all masks for integer ratios 1..20. The generic real-parameter collision proof and logarithmic curvature argument are ordinary mathematics, not yet Lean formalized.
