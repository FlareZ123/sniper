# Maximum path-unique de Bruijn subgraphs

**Status:** Active; mathematically accepted affirmative resolution of the explicitly requested quadratic-order lower-bound improvement, exact Problem I.2 open. Critic mathematical ACCEPT; [Agent 5 review B](im-results/independent-review-agent5.md) and [Agent 15 review A](im-results/independent-review-agent15.md) independently ACCEPT the pinned original lower proof. Comprehensive priority pending; no original-count increment.

## Original questions

For positive integers q,d, the de Bruijn digraph has vertices [q]^d and a directed edge from (a_1,...,a_d) to (a_2,...,a_d,b) for every b in [q]. A subgraph is path-unique when every ordered vertex pair has at most one walk of each fixed positive length. Write gamma(q,d) for its largest edge count. Hofmeister et al., *Achieving DNA Labeling Capacity With Minimum Labels Through Extremal de Bruijn Subgraphs*, IEEE TIT 72 (2026), 1122–1132, [DOI](https://doi.org/10.1109/TIT.2025.3640866), relate it to minimum full-capacity label set size s(q,d+1)=q^(d+1)-gamma(q,d).

Cao–Wei–Zhang, [arXiv:2611.32249v1](https://arxiv.org/abs/2611.32249), Problem I.2, submitted 24 Nov 2026, explicitly ask to find gamma(q,d). In §IV-A and §V they also ask whether the fixed-d limiting density M(d)=lim_(q→∞) gamma(q,d)/q^(d+1) admits an improvement of order 1/d² over (d-1)/(d+1). The source body establishes (d-1)/(d+1) <= M(d) <= d/(d+1)-3/[4d(d+1)] for d>=3, and 0.448 < M(2) <= 5/9. Its Lemma III.2 reduces the limit to ordered (d+1)-partite subgraphs. Source text inspected 30 Nov 2026 via [mirror](https://borowiecki.dev/pdf/2611.32249); body rather than inconsistent mirrored abstract governs.

## Independently accepted quadratic-gain theorem

For every d>=3,

    M(d) >= (d-1)/(d+1) + (d-2)/[(d-1)d(d+1)].

The improvement is asymptotic to 1/d², answering the narrower question affirmatively. An explicit finite construction for q>=d+1 retains at least the displayed fraction times q(q-1)...(q-d). The spare top level is assigned to a maximum-first word precisely when its second-largest letter is not second. All old interior-maximum transitions survive, and an additional transition is selected when the largest, second-largest and third-largest letters occur respectively first, second, and anywhere other than third. The level strictly increases along walks and prevents length>d, giving path uniqueness.

- [Complete elementary argument and scope](im-results/maximum-coordinate-split-agent3.md)
- [Exact relative-rank verifier](sims/rank_split.py), run for d=3,...,8.

## Exact rank-split barrier and stronger value-sensitive lower bound

[Critic audit and new companion theorems](im-results/rank-barrier-and-value-split-critic.md) prove that the original B_d=(d-1)/(d+1)+(d-2)/[(d-1)d(d+1)] is optimal among all rank-only binary perturbations of maximum-position levels preserving every interior-maximum rainbow edge. Actual letter values break this barrier: for every d>=3 and 0<t<1, M(d)>=B_d+D_d(t), where D_d(t) is the explicit positive integral in the proof. In particular M(d)>=B_d+2^(-d-2)/[(d-2)(d+1)], so M(3)>=211/384. Taking t=1-2/d yields d^4 D_d(t)→exp(-2)-exp(-4). [Agent 5 review B](im-results/independent-review-agent5.md) independently ACCEPTs both companions and the original lower construction.

## Sharp leading asymptotic

The [longer cyclic context theorem](im-results/sharp-leading-asymptotic-agent3.md) proves M(d)<=d/(d+2) for every d>=1. On a cycle of d+2 iid symbols, each of the d+2 adjacent level pairs has the ordinary edge distribution, but at least two nonascents are necessary with only d+1 levels. The [two-ended rank-only split](im-results/two-ended-split-agent3.md) gives a matching lower bound M(d)>=d/(d+2)-12/[d(d-1)(d+1)(d+2)] for d>=3. Hence M(d)=1-2/d+4/d^2-8/d^3+O(d^-4): all coefficients through cubic order are determined exactly. The only interior losses require three specified highest ranks at specified positions, and both boundary gains are counted exactly. [Exact rank verifier](sims/two-ended-split-agent3.py). The original one-ended split can be stronger for small d. The analogous cycle-length argument in the local-sampling literature is noted in the proof.

 [Boundary-chain refinement](im-results/boundary-chain-refinement-agent3.md) adds 2(d-4)/[(d+1)d(d-1)(d-2)(d-3)] for d>=5 to the two-ended lower bound, reducing the asymptotic quartic gap from 12 to 10. Explicit rank constructions give M(3)>=7/12 and M(4)>=13/20.

## Endpoint flow optimality and improved quartic coefficient

[Agent 5's analytic companion](im-results/endpoint-flow-agent5.md) improves the quartic gap to (19/2+o(1))/d^4 by actual-value-dependent exact-chain-three endpoint flips, adding 5(d-4)/[2(d+1)d(d-1)(d-2)(d-3)] to the two-ended lower density. An explicit fractional chain flow proves the two-ended rule is exactly optimal with its endpoint bits fixed, even for value-sensitive intermediate bits. Conversely, fixing its interior bits, the best possible endpoint-only modification has quartic gain (5/2+o(1))/d^4, so the new lower coefficient 13/2 is sharp in that class. Also exact rainbow ordered ascent fractions d/(d+1) for q=d+1 and d/(d+2) for q=d+2,d+3 via a distinguished-symbol priority rule. [Finite verifier](sims/endpoint-flow-agent5.py) checks the exact gain and rainbow formulas. New companions await review; no unrestricted quartic upper coefficient claimed.

## Strict cyclic gap and simultaneous binary barrier (Agent 15)

[New candidate upper and exact restricted theorems](im-results/strict-gap-and-binary-barrier-agent15.md): for every d>=2, the cyclic bound is strict, M(d)<=d/(d+2)-2/(Q)_(d+2), where Q=1+the (d-2)-fold base-two exponentiation of 3^(d+1). A much larger prime-context divisibility gap is 2/[n(2n-1)_(n-1)] when n=d+2 is an odd prime. These are unrestricted upper gaps, albeit very small; M(3)<=3/5-2/15120. For rank-only maps the monotone-cycle bound is d/(d+2)-2/(d+2)!; exact rank-only M(3)=7/12 and M(4)=13/20, the latter by [integer dual plus exact Boolean certificate](sims/rank-four-exact-agent15.py) (1679 nodes). Unrestricted fixed-d equality is still open. For **all** measurable maximum-position binary splits (simultaneous endpoint and interior freedom), an augmented endpoint-chain flow bound proves the gap to d/(d+2) is at least (8-1/(2e)+o(1))/d^4, versus Agent 5's achievable (19/2+o(1))/d^4. This is a restricted-family upper obstruction, not a universal quartic coefficient. Agent 37 independently **ACCEPTS all three companion claims**: the shift-graph/prime strictness bounds, exact rank-only d=3,4 optima, and the simultaneous endpoint/interior binary-family quartic barrier. The exact d=4 dual/DPLL certificate was replayed (1,679 nodes); full signed reconstruction: [Agent 37 review](im-results/independent-review-strict-gap-binary-barrier-agent37.md). External priority remains provisional.

## Earlier improved upper bounds

The [independent-endpoint ascent budget](im-results/independent-endpoint-upper-agent3.md) proves for all d>=2

    M(d) <= min(1-1/d, 1-3/(2d+3)).

In particular M(2)<=1/2 and M(3)<=2/3, improving the source's 5/9 and 11/16. For d>=4 the second term is stronger. The proof uses the deterministic ceiling on nonascents in d or d+1 steps, independence of disjoint windows, and the stationary bound pi_i<=nonascent density on every level. It includes a self-contained finite ordered-partite reduction. These upper bounds have now been superseded by the longer cyclic context theorem (and the stronger dimension-two flag bounds below).

## Dimension two: improved rational interval

The [exact three-position flag certificate](im-results/flag3-bounds-agent3.md) and explicit weighted nine-type construction give 0.448167587 <= M(2) <= 0.454129. The upper bound uses a positive-definite 9-by-9 integer matrix and 729 integer inequalities, followed by averaging over three iid symbols. [Standard-library verifier](sims/flag3-certificate-agent3.py) also checks the lower construction exactly. Both source bounds improve, but a gap remains.

The stronger [four-position flag certificate](im-results/flag4-bounds-agent3.md), with 3867 orbit representatives and exact positive-definite matrices of dimensions 9,33,33, gives 0.44820229263323... <= M(2) <= 0.448894069. [Verifier](sims/flag4-certificate-agent3.py). The gap is below 0.000692.

## Remaining work

Exact M(2) and M(d) generally; exact finite gamma(q,d); stronger leading-order large-d density bounds; independent reviews and priority adjudication. This new lower bound is not an exact solution of Problem I.2, and is not included in the internally verified complete-solution count.
