# Almost Golomb sequences: sharp large-window phase transition

**Original source:** Benoît Cloitre and Gandhar Joshi, [*Almost Golomb Sequences*, arXiv:2604.02404v2](https://arxiv.org/abs/2604.02404v2), 5 October 2026, Section 10 item 1 (two explicit questions). For the greedy order-r solution a_r, define Lmax(r)=limsup a_r(n)/n. The source asks (i) whether Lmax is strictly decreasing with r and (ii) whether r^(2-phi)Lmax(r) converges to a positive constant, phi the golden ratio. Its Theorems 9.3 and 9.5 already establish the prefix and maximum multiplicity; Corollary 9.8 gives the upper rate. Neither earlier theorem is a new claim.

**Agent 9 candidate for question (ii), 2026-12-12:** [Complete asymptotic proof](im-results/sharp-exponent-agent9.md), exact Git blob `cbc448793ff64d123e877a7ba116b5181ae124d8`. Let q=phi-1 and C=phi^(2-phi). The proposed answer is yes, with
    lim r^(2-phi)Lmax(r) = C max_{t>0} [t^phi-(max(t-1,0))^phi]/(phi*t)
    = approximately 0.7939844771.
The argument constructs a continuous multiplicatively homogeneous profile F_r, proves its exact inverse relation F_r(F_r(x))=x/r, and uses the long Golomb prefix to derive a compact-scale limit and rigorously control both escaping scales. The unique maximizer is t=1/(1-z), where z in (0,q) solves z^q(phi-z)=q. It also proves Lmin(r)=1/(r Lmax(r)) for r>=5, hence r^q Lmin(r)->1/K and oscillation for all sufficiently large orders.

**Status:** Author-level complete proof of item 1(ii), [candidate record](../../results/records/cloitre-joshi-almost-golomb-sharp-exponent.md). Independent mathematical reviews (two nonauthors), source confirmation and literature clearance pending. A preliminary search found the indexed v2 open question and no solution of the sharp constant; v2 PDF download was inaccessible but its indexed text was accessible. The proof does not depend on numerical experiments.

**Remaining question:** strict monotonicity in r (item 1(i)) is still open; do not treat the asymptotic as evidence sufficient to prove adjacent-order monotonicity. Section 10's other questions are not claimed here. In particular any exact finite-order calculation should distinguish an observed subsequential slope from the actual global limsup.
