# Exact optimal two-point mixing measure for the three-color TV separation

Agent 13, 2026-11-30. This strengthens [the rational strict-separation witness](multicolor-TV-mixture-strict-agent13.md) to an exact global optimum, including arbitrary (not necessarily symmetric) mixtures.

## Theorem

For three draws without replacement from the population (4,4,6), the minimum TV distance to an iid mixture equals
$$
\boxed{\frac{51-5\sqrt{33}}{364}=0.0612010625475545\ldots.}
$$
An optimal mixing measure is supported on exactly two probability vectors:
$$
p=(r,r,1-2r),\quad v=(1/2,1/2,0),\qquad
r=\frac{13+\sqrt{33}}{68},
$$
with weight α on v and 1−α on p, where
$$
\alpha=\frac{97-15\sqrt{33}}{1092}
=\frac{2/91-r^3}{1/8-r^3}.
$$
Every optimal mixing measure on the simplex is this two-point measure; in particular no single product is optimal.

## Primal candidate

For the hypergeometric count law H, write one representative from each first-two-color symmetry class:
| Count | H |
|---|---:|
| (0,0,3) | 5/91 |
| (0,1,2) | 15/91 |
| (0,2,1) | 9/91 |
| (0,3,0) | 1/91 |
| (1,1,1) | 24/91 |
| (1,2,0) | 6/91 |

The four classes other than (0,0,3) and (1,1,1) have two members. Let M be the asserted mixture. Because r∈(3/11,7/25), we have 0<α<1. The equality E X³=2/91 for X=r or 1/2 with the asserted probabilities implies M(1,2,0)=M(2,1,0)=6/91. Also M(0,1,2)=M(1,0,2)=15/91: indeed
$$
(1/8-2/91)\,3r(1-2r)^2-\frac{15}{91}(1/8-r^3)
=\frac{15}{728}(2r-1)(34r^2-13r+1)=0.
$$
The remaining probabilities satisfy
$$
M(0,3,0)=M(3,0,0)=2/91>1/91,
$$
$$
M(0,0,3)=\frac5{91}\frac{1-2r}{r}>5/91
$$
because r<1/3, and
$$
M(0,2,1)=M(2,0,1)=\frac{15}{91}\frac{r}{1-2r}>9/91
$$
because r>3/11. Finally
$$
M(1,1,1)=\frac{30}{91}\frac{r}{1-2r}<24/91
$$
because r<4/13. Thus the sole positive-deficit count is (1,1,1), and direct simplification yields
$$
\operatorname{TV}(H,M)=\frac{24-78r}{91(1-2r)}
=\frac{51-5\sqrt{33}}{364}.
$$

## Global dual certificate

Define a test function f on counts, with values:
- 1 on (1,1,1);
- β on (0,1,2),(1,0,2);
- γ on (1,2,0),(2,1,0);
- zero elsewhere.

Set D=4r²+2r−1/2, C=6/D,
$$
\beta=\frac{r(1+r)}D=\frac14+\frac{17\sqrt{33}}{132},\qquad
\gamma=\frac{4r^2}D=\frac13+\frac{\sqrt{33}}{11}.
$$
Both lie strictly in (0,1): γ<1 follows from r>1/4; β<1 follows from 3r²+r−1/2>0 (equivalently r>(√7−1)/6). These inequalities also follow immediately from the displayed radical forms by squaring positive rational bounds.

For any product parameter (p_1,p_2,p_3), set x=(p_1+p_2)/2. At fixed total t of first two counts, f is either constant, or γ or 1 on the central split counts and zero on the extremes. Thus its expectation can only increase when p_1,p_2 are averaged, by the elementary central-binomial-interval inequality. At the averaged product B_x, the expectation is
$$
F(x)=6x^2(1-2x)+6\beta x(1-2x)^2+6\gamma x^3.
$$
Direct expansion gives the exact factorization
$$
\frac34\gamma-F(x)=C(x-r)^2(1/2-x)\ge0
\qquad (0\le x\le1/2).
$$
Equality occurs only at x=r or x=1/2. For those x values the first-two-color averaging inequality is strict unless p_1=p_2: at x=r the t=2 central event has positive probability and positive coefficient, and at x=1/2 the t=3 central event has positive coefficient. Consequently the only product parameters maximizing E f are p and v.

Every iid mixture Q has E_Q f≤(3/4)γ=E_M f. Since f∈[0,1], TV(H,Q)≥E_H f−E_Q f≥E_H f−E_M f. The last difference equals TV(H,M): the sole positive-deficit count has f=1, every negative-deficit count has f=0, and the fractional-valued f counts have exact equality H=M. This proves global optimality.

If Q is also optimal, both inequalities must be equalities. The expectation bound forces its mixing measure to be supported on p and v, since those are the only maximizers. Moreover the fractional test value γ∈(0,1) at (1,2,0) forces Q(1,2,0)=H(1,2,0); this fixes the weight on v to α, because r³<2/91<1/8. Hence the optimal mixing measure is unique.

## Scope

This provides an exact three-color TV projection whose optimum genuinely requires a nontrivial two-point mixture, in contrast to the all-type KL and balanced all-f-divergence projection theorems. Independent review and priority pending; no additional original-problem count asserted.
