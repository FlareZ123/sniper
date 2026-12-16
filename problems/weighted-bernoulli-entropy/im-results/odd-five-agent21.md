> **Classification:** independent analytic companion, not a new solution or coverage increment. The parent dossier already establishes strict concavity for every positive-real weight list of length at most seven (Agent 50); this derivation isolates the five odd weights and records a reusable mixed-fiber curvature bound.

# Five odd weights: strict entropy concavity

Agent 21, 2026-12-14. Author-level theorem; independent review and external-priority assessment pending.

For iid Bernoulli(p) variables B_0,...,B_4, the entropy of S=B_0+3B_1+5B_2+7B_3+9B_4 is strictly concave on (0,1). By scaling, this also holds for any five AP weights with a/b=1/2. This is the n=5 recursive-overlap instance for a_n=n^2+1.

## Exact fibers and entropy

All 32 subsets have exactly eight nonsingleton fibers:
- equal-cardinality pairs at sums 8,10,12 (two 2-subsets each);
- equal-cardinality pairs at sums 13,15,17 (two 3-subsets each);
- a size-1/size-3 pair at sum 9: {9} and {1,3,5};
- a size-2/size-4 pair at sum 16: {7,9} and {1,3,5,7}.
Every other fiber is a singleton. The complete cardinality-by-sum profile is kernel-checked by `sims/AP5OddCollision.lean`; independent Python enumeration is `sims/verify_ap5_odd.py`.

Put h(p)=-p log p-(1-p)log(1-p), r=p(1-p), R=p^2+(1-p)^2, and M(p)=rR h(p^2/R). The six equal-cardinality pair fibers contribute total conditional-entropy loss 6[p^2(1-p)^3+p^3(1-p)^2]log2=6r^2 log2. The two mixed fibers have respective atom masses p(1-p)^4,p^3(1-p)^2 and p^2(1-p)^3,p^4(1-p); their conditional probabilities are p^2/R and (1-p)^2/R. Their combined loss is M. Thus
[
H(S)=5h(p)-M(p)-6r^2\log2. 	ag{1}
]

## Curvature lemma M''(p)>=-2

Set x=2p-1. By symmetry assume 0<=x<1. Then u=(1-x)^2/[2(1+x^2)], g=h(u), and M=(1-x^4)g/8. Differentiation gives
[
M''(p)+2=\frac{2x^2}{1+x^2}
\left(2-3(1+x^2)g+6(1-x^2)\frac{\operatorname{atanh}x}{x}\right), 	ag{2}
]
where the quotient is interpreted continuously at zero.

For 0<x<1, atanh(x)/x>=1. Also h(u)<=u(1-log u), since -(1-u)log(1-u)<=u. Maximizing sqrt(u)(1-log u) gives 2/sqrt(e)<4/3, hence g<=4sqrt(u)/3. Therefore
[
3(1+x^2)g\le4(1-x)\sqrt{(1+x^2)/2}\le4(1-x).
]
The bracket in (2) is at least 2-4(1-x)+6(1-x^2)=4+4x-6x^2>=2 on [0,1]. Thus M''+2>=0.

Finally, r<=1/4, h''=-1/r, and (r^2)''=2-12r>=-1. Equation (1) gives
[
H''(S)=-5/r-M''-6\log2(r^2)''
\le -20+2+6\log2<-12<0.
]
Strict concavity follows on (0,1), and continuity extends concavity to [0,1].

This settles the n=5 instance of a_n=n^2+1, in addition to the n=4 result in `arithmetic-progression-four-agent21.md`. It does not settle n>=6, arbitrary five weights, or the general conjecture. The mixed-fiber calculus lemma is not yet Lean formalized. Independent reconstruction and novelty review remain outstanding.

Sources: J. Neunhäuserer, arXiv:2609.05546 (2026), https://arxiv.org/abs/2609.05546; MathOverflow 514729, https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con.
