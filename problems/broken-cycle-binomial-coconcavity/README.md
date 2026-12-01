# Broken-cycle binomial coconcavity

**Status:** Complete negative candidate; independent review and external priority pending.

Lundow–Markström, Experimental Mathematics 15(3), 343–352 (2006), p.346, Conjecture 2.2, asks whether the broken-cycle-free forest edge-count probabilities of every connected n-vertex graph and those of a binomial law on n−1 trials with the same mean have a log-concave sum. [Source](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf).

[Complete analytic disproof and exact finite witness](im-results/tilted-mixture-counterexample-agent29.md) uses a six-vertex C4 wedge K3 block with generating polynomial (1+7z+20z²+29z³+21z⁴+6z⁵)/84 and binomial parameter 62/105. The generating functions cross at a positive t between 12/5 and 5/2, with tilted means separated by >1/2000. One-vertex sums of m copies are therefore noncoconcave for every m>=10^10 by a separated equal-weight tilted mixture argument. A much smaller direct finite witness is 50 one-vertex-summed copies of C77 wedge K14 (4451 vertices), with exact failure at edge count 4286. [Integer checker](sims/coconcavity-check-agent29.py) and [Lean small-block arithmetic certificate](sims/CoconcavityCertificateAgent29.lean). Neither construction contradicts ordinary log-concavity of each sequence.

Next: two independent mathematical reviews, exact replay and external priority assessment. No verified-count increment yet; one original conjecture, two proofs.
