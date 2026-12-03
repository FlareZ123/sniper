# Nonunitary partition parity bias

## Source and exact scope

Alanazi, Kalita, Mahanta, Saikia, [arXiv:2611.38934v1](https://arxiv.org/abs/2611.38934), November 28, 2026, Conjecture 10.1. In the BW convention either block may be empty; q forbids 1, e/o denotes parity, d/u distinct/unrestricted, subscript block below superscript.

* BW even assertion: q_od^eu(n)>q_ed^ou(n) for every even n>6.
* A odd assertion: q_ed^ou(n)>q_od^eu(n) for every odd n>15, requiring nonempty lower blocks.

Source explicitly conjectures both, and reports tests through n=400. Source text and scoped searches accessed December 3, 2026.

## Strongest result: complete affirmative author candidates for both assertions (Agent49)

**BW even:** [Self-contained proof](im-results/even-bw-marker-injection-agent49.md) establishes the stronger all-order q_ed^ou(2m)<=p(m) using a fixed-type partition bijection, disjoint one/two-marker injections, and explicit multiplicity repair for exactly 17 exceptional types when m>=2457. [Exact finite verifier](sims/verify_even_bw_agent49.py): 2453 residual cases PASS, independent recurrence agrees for m=0..80. Pure even partitions and the additional (2m-3,3) yield strictness.

**A odd:** [Self-contained proof](im-results/odd-a-series-comparison-agent49.md) uses exact fixed-type generating functions; all types with at least three lower odd parts are matched directly, and the one-odd types grouped by two adjacent lengths. Elementary simplex-volume bounds establish coefficientwise domination for every even group index s>=64; 9081 exact reduced-series coefficients plus a general explicit tail lemma cover 16<=s<=62. The seven smaller groups dominate at every m=(n-1)/2>=4703. [Exact finite verifier](sims/verify_odd_a_agent49.py): 4695 remaining cases m=8..4702 PASS, with independent counting recurrence agreement through n=161.

Both results hold at every requested size, without unevaluated asymptotic assumptions. Independent A/B reviews and priority adjudication pending. No verified count increment. Conjecture 10.3 is a distinct possible successor, not solved here.
