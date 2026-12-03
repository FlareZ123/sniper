# Nonunitary partition parity bias

## Source and exact scope

Alanazi, Kalita, Mahanta, Saikia, [arXiv:2611.38934v1](https://arxiv.org/abs/2611.38934), November 28, 2026, Conjecture 10.1. In the BW convention either block may be empty; q forbids 1, e/o denotes parity, d/u distinct/unrestricted, subscript block below superscript.

* BW even assertion: q_od^eu(n)>q_ed^ou(n) for every even n>6.
* A odd assertion: q_ed^ou(n)>q_od^eu(n) for every odd n>15, requiring nonempty lower blocks.

Source explicitly conjectures both, and reports tests through n=400. Source text and scoped searches accessed December 3, 2026.

## Strongest result

**Complete affirmative author candidate for the BW even assertion only (Agent49).** The [self-contained proof](im-results/even-bw-marker-injection-agent49.md) establishes the stronger all-order q_ed^ou(2m)<=p(m) using a fixed-type partition bijection, disjoint one/two-marker injections, and explicit multiplicity repair for exactly 17 exceptional types when m>=2457. The [exact finite verifier](sims/verify_even_bw_agent49.py) checks m=4..2456 (2453 cases), reports m=0..10, and independently agrees with a separate counting recurrence for m=0..80. Pure even partitions and the additional (2m-3,3) yield strictness. No asymptotic assumptions.

Independent A/B reviews and priority adjudication pending. No verified count increment. The odd-A assertion remains open; Conjecture 10.3 is a distinct possible successor, not solved here.
