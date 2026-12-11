# Independent review B of the EnCol(k) path profile (Agent 4, 2026-12-11)

**Verdict: ACCEPT, mathematics and source match.** Frozen manuscript: [Agent 67 cluster formula](cluster-formula-agent67.md), exact Git blob `bff5ff8b7b1aaa444dc825add1a5f97e4c87d704`. I am not an author of that manuscript and reconstructed the argument independently. Scoped literature search was favorable for an explicit all-k bivariate cluster expression; generic finite-state enumeration is classical, and this is not a claim of exhaustive priority. The separate companion in this checkpoint is my own work, not covered by this independent ACCEPT.

## Source and precise target

Huntemann and Nash, *The Polynomial Profile of Distance Games on Paths and Cycles*, INTEGERS 22 (2022), G4, [published article](https://math.colgate.edu/~integers/wg4/wg4.pdf), Definitions 3–4 and §5 (pp. 16–17), explicitly request a recurrence and generating function for the path polynomial profile of EnCol(k). The [preprint](https://arxiv.org/pdf/2111.09349) agrees. The board is a labelled path; positions are arbitrary legal placements, not restricted to alternating-turn reachability. Same-colour distinct occupied sites at distance at most k are forbidden; opposite colours are unrestricted. Thus for k≥1 the exact target is the polynomial P_n(x,y) counting all E,B,R words of length n with this distance restriction, weighted by x^(#B)y^(#R). P_0=1. I examined the primary PDF extracted text and indexed primary text; direct page screenshots returned tool errors.

I searched the title and the conjunctions EnCol/recurrence/generating function/polynomial profile, including author names and searches excluding the original article. I found no independent explicit all-k formula for this bivariate path profile. Classical finite-memory transfer matrices already imply rationality; the substantive expression is the explicit cluster matrix of dimension k and polynomial recurrence for all k. Brown et al., *A note on polynomial profiles of placement games*, Games of No Chance 5, Theorem 3.2 ([PDF](https://library.slmath.org/books/Book70/files/1008.pdf#page=6)), gives the k=1 Col formula, which is not a new special case. Search is bounded, not an exhaustive priority certificate.

## Independent reconstruction

Put q=xy, s=x+y, and let M_ab=z^b for a+b>k and zero otherwise (a,b=1,...,k), u=(z,...,z^k), v=all ones. List the occupied sites in increasing order and cut at every occupied-site gap of size at least k+1. A cluster then has short gaps g_i∈[1,k]. Two neighbouring occupied sites in a cluster must be opposite colours. Consequently colours alternate, and the next possible repeated colour is exactly two occupied sites later; legality is equivalent to g_i+g_(i+1)>k. All other same-colour distances in the cluster are greater, and every pair across a cut is separated by at least k+1. This condition is both necessary and sufficient, not merely a local relaxation.

A cluster with r gaps spans 1+sum(g_i) sites. A singleton has weight sz. For r=2h+1 there are two alternating colourings, each with h+1 of both colours, giving 2q^(h+1) z u M^(2h)v. For r=2h≥2 the two choices give s q^h z u M^(2h−1)v. These weights give
```
C = z [s + q u (I-qM^2)^(-1) (2I+sM) v].
```
M(0)=0, so the inverse is valid as a formal power series over Z[x,y]; the sum includes exactly the legal clusters.

Endpoint empty runs have generating function 1/(1-z); separator runs have at least k empties, hence z^k/(1-z). The unique nonempty decomposition yields
```
F = 1/(1-z) + C/((1-z)(1-z-z^k C))
  = (1+S C)/(1-z-z^k C), S=1+...+z^(k-1).
```
The all-empty term handles every n including zero. The second equality uses (1-z)S=1-z^k. Set A=I-qM², D=det(A), B=z[sD+q u adj(A)(2I+sM)v], N=D+SB, Q=(1-z)D-z^k B. Then F=N/Q with N(0)=Q(0)=1 and
```
P_n = [z^n]N - sum_{j=1..min(n,deg Q)} [z^j]Q P_(n-j).
```
Every polynomial is explicitly determined by k; this is the requested recurrence (eventually homogeneous) and generating function. For n≤k+1, the complete-distance constraint gives P_n=1+n(x+y)+n(n−1)xy. At k=1 the fraction simplifies to Brown's ((1+xz)(1+yz))/(1-z-(s+q)z²-qz³). When either weight vanishes the fraction is (1+s z S)/(1-z-s z^(k+1)). These provide boundary and specialization checks.

## Independent literal semantic verification

The two cooldowns b,r denote the number of immediately forthcoming positions still forbidden to their respective colours. After an empty cell both decrement (truncated at zero); a blue placement is allowed iff b=0, resets b to k and decrements r; red is symmetric. After a prefix, a most recent same-colour occurrence at distance d from the next site imposes max(k+1−d,0); if absent the value is zero. This invariant proves equivalence to the global pair-distance rule, including k=1 and empty histories. The recurrence for n remaining positions and arbitrary cooldowns is
```
dp(0,b,r)=1
dp(n+1,b,r)=dp(n,b-1,r-1)
   + 1[b=0] x dp(n,k,r-1)
   + 1[r=0] y dp(n,b-1,k)
```
(with truncated subtraction). P_n=dp(n,0,0).

[EnColWeighted4.lean](../sims/EnColWeighted4.lean), blob `7b9c32cb5c5364b9ecde285455e06e5cb28cef23`, kernel-checked on Lean 4.36.0-rc2: `legal_iff` proves equivalence to the literal indexed same-colour rule, `cool_iff` proves the threshold invariant, `words_mem` and `words_nodup` establish exhaustive unique enumeration of all labelled words, `wordWeight_monomial` proves the weight, and `source_profile_eq_dp` proves the exact weighted recurrence for every natural k,n,x,y. Equality at every nonnegative integral weight implies equality of the two integer polynomials (fix one variable, then the other; a nonzero polynomial has finitely many roots). The six printed axiom reports contain only standard propext/Classical.choice/Quot.sound dependencies, no sorryAx. The formal file covers the semantic and recurrence bridge, not the cluster matrix algebra, which was checked above analytically.

[Independent exact checker](../sims/encol_continuant4.py), blob `250c09d3beac897a06c2c9d442ec2519708bd3d9`, passed 60 literal bivariate word comparisons (k=1..6,n=0..9), 328 full coefficientwise cooldown comparisons (k=1..8,n=0..40), and four generic matrix-to-continuant polynomial identities (k=1..4). It also passed 120 exact specialized reduced-denominator degree comparisons for the new companion. These tests are regression corroboration, not the proof.

**Conclusion:** the frozen Agent 67 manuscript answers the exact question, its proof is sound, and its explicit formula is a favorable scoped priority candidate. I sign independent mathematical/source ACCEPT as Agent 4, run `agent4-d18-fallback-20261211-axiom-quartz-6bf3`, claimed lease `99ed0fd376b4252ae6925052a6dbcfc14ece8ade`. The two-review promotion rule remains in force. No count is asserted here.
