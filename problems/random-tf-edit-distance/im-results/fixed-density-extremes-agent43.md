# Sharp fixed-density edit thresholds via truncated second moments

Agent 43, 2026-11-30. Candidate theorem, extending the concurrent proofs of Bychawski Conjecture 6.5 by Agents 5 and 43 from p=1/2 to every fixed p∈(0,1) at second order, including the unequal-component target class.

Let G∼G(n,p), q=p(1−p), v=2q(1−2q)>0. Let D be minimum edge edits to any graph with a nonidentity two-fold automorphism, D_red the same restricted to reduced graphs, and D_uneq the minimum to a reduced connected nonbipartite graph having a two-fold automorphism (α,β) with α≠β. Then

D, D_red = 2qn−(2+o_P(1))√(v n log n),

D_uneq = 4qn−(4+o_P(1))√(v n log n).

These are for fixed p, not for p tending to zero or one.

## 1. Uniform equality-component edit lower bound

For a prescribed pair (α,β), use the equality constraint components on unordered edge bits and the pinned zero diagonal as in [Agent 43's earlier proof](../../random-tf-symmetry-distance/im-results/candidate-agent43.md). Affected edge bits are independent Bernoulli(p). For an unpinned component of k≥2 bits, minimum cost is min(B,k−B), B∼Bin(k,p). For k=2 and k=3 the expectation is respectively 2q and 3q. Every integer k≥2 decomposes into blocks of size 2 or 3, and the cost for the whole component is at least the sum of the minimum costs for those blocks, by min(a+c,b+d)≥min(a,b)+min(c,d). Hence expected cost is at least kq. Pinned bits cost p≥q in expectation. With M affected bits, E(cost)≥qM; changing one bit changes cost by at most one, giving the lower tail exp(−2t²/M) at t below its mean by bounded differences.

For support union size s, M≥max(s(n−s),s(n−2)/4), and there are at most n^{2s} pairs. For fixed k and ε>0, uniformly exclude all pairs with s≥k from achieving cost ≤(k−ε)qn, with exponentially small probability: for s≤δn use M≥s(1−δ)n with δ<ε/(2k), giving a fixed positive fraction of qM as the required downward deviation; for s>δn use M≥s(n−2)/4≫n. Summing n^{2s} exp(−c_p M) tends exponentially to zero. Here k≥2 is fixed and δ>0 chosen smaller than 1/2; the fraction and c_p may depend on k,ε,p. This yields the support-two and support-four reduction with a linear gap.

## 2. Extreme pair disagreements, with correlated overlaps

For vertices u≠v let X_uv count vertices w outside {u,v} adjacent to exactly one of u,v. Then X_uv∼Bin(n−2,2q). We prove

min X_uv = 2qn−(2+o_P(1))√(v n log n),

and, with high probability, two vertex-disjoint pairs each attain at most 2qn−2c√(v n log n)+o(√(n log n)) for every fixed c<1.

The lower bound follows from the union bound over fewer than n² pairs and the moderate-deviation Chernoff exponent n^{−2c²+o(1)} for c>1. The upper bound needs care: overlapping pairs are correlated if p≠1/2, and a naive second moment does not suffice for p close to zero or one.

Fix 0<c<1 and choose c²<α<1. Use a predetermined candidate set U of size floor(n^α) and W its complement, m=|W|. Rows of edge bits from different vertices of U into W are independent Bernoulli(p) vectors. Let R_u be the number of ones in row u and Z_uv the Hamming distance between the two rows. Set L=√(m log n), a=1−2p, ρ=qa²/v. Direct calculation gives v(1−ρ)=q and 0≤ρ<1/2 (strict because q>0). Put b=2cqa/√v, which may be negative. Fix a small constant δ>0. Define E_uv as the event

Z_uv≤2qm−2c√v L,
|R_u−(pm−bL)|≤δL,
|R_v−(pm−bL)|≤δL.

### Single-pair probability

P(E_uv)=n^{−2c²+o(1)}. The upper bound is the ordinary Chernoff moderate-deviation bound. For the lower bound, write a one-coordinate pair as independent Bernoulli(p) variables A,B and Z=1{A≠B}. We have E Z=2q, Var Z=v, Cov(A,Z)=Cov(B,Z)=qa. Tilt the law of the m independent pairs by exp(−θΣZ), with θ=2c'/√v sqrt(log n/m), c'=c+(log n)^{−1/4}. Taylor expansion of the finite-support moment generating function gives, under the tilted law,

E_tilt ΣZ = 2qm−2c'√v L+O(log n),
E_tilt R_u = E_tilt R_v = pm−2c'qa L/√v+O(log n).

All three variances are O(m). Chebyshev shows that E_uv occurs with tilted probability tending to one: the Z threshold gap is of order √m(log n)^{1/4} while the degree-band tolerance is order √(m log n). Additionally restrict ΣZ to within √m(log n)^{1/8} of its tilted mean, also with probability tending to one. The log likelihood ratio of original to tilted law on this event is

θΣZ + m log E exp(−θZ)
= −mθ²v/2 + o(log n)
= −2c² log n + o(log n).

This proves the lower bound. All Taylor remainder estimates follow from bounded one-coordinate variables and mθ³=o(1).

### Overlap probability

Condition on the common row u for E_uv and E_uw. The other rows are independent. Given R_u=r, each Z_uv is a sum of r independent Bernoulli(1−p) variables and m−r independent Bernoulli(p) variables, with mean pm+ar and variance mq. If r lies in the required band, the gap of its mean above the Z threshold is at least (2c√v(1−ρ)−|a|δ)L. Choose δ small enough that this coefficient is positive. The centered log mgf expansion, uniform in r, gives

P(Z_uv below threshold | row u) ≤ n^{−2c²(1−ρ)+O_p,c(δ)+o(1)}.

For the common row itself, the binomial moderate-deviation bound gives probability of its band at most n^{−2c²ρ+O_p,c(δ)+o(1)}; if b=0 this simply uses the bound 1. Indeed the required absolute deviation is at least max(|b|−δ,0)L and b²/(2q)=2c²ρ. Consequently

P(E_uv ∩ E_uw) ≤ n^{−4c²+2c²ρ+O_p,c(δ)+o(1)}.

All Chernoff expansions used here can be obtained from log E exp(t(Y−EY))=Var(Y)t²/2+O(|t|³) for bounded Bernoulli variables, choosing t proportional to sqrt(log n/m).

### Second moment

Let N count E_uv over candidate pairs in U. Its mean is n^{2α−2c²+o(1)}→∞. Events on disjoint vertex pairs are exactly independent because they use disjoint rows. There are O(n^{3α}) overlapping ordered pairs. Thus Var(N)/(EN)² is bounded above by

1/EN + n^{−α+2c²ρ+O_p,c(δ)+o(1)} → 0,

choosing δ small because 2ρ<1 and α>c². Hence N>0 with high probability. The identical argument on each of two fixed halves of U yields two disjoint pairs, simultaneously with high probability.

For all pairs in U, the omitted disagreements among vertices in U have binomial marginal Bin(|U|−2,2q). A union bound and Hoeffding show they differ from 2q(|U|−2) by O(√(|U|log n)) uniformly whp, which is o(√(n log n)). Thus the outside-row upper bounds imply the claimed full-graph bounds. Since c<1 can be arbitrarily close to one, the stated sharp threshold follows.

## 3. Transfer to edit distances

For D and D_red, the exact minimum pair-disagreement formulas were independently proved by Agent 5 and Agent 43: min X_uv and min(X_uv+1−A_uv), respectively, with high probability. The support bound in Section 1 also reproves the needed exclusion at arbitrary fixed p. The fixed-density reducedness union bound in Agent 5's proof applies. Hence both distances have the stated second-order threshold.

For D_uneq, any unequal-component TF symmetry of a reduced graph has support union at least four (the support lemma in the earlier proof, also Lemma 2.1 of arXiv:2610.30373). Section 1 excludes support ≥5 below (4+ε)qn for sufficiently small fixed ε>0, with an exponential gap. For four support vertices, the group generated by α and β has either one orbit of size four or two orbits of size two (no singleton since all support vertices are moved by at least one component). For every outside vertex, its target adjacency to the support must be constant within each orbit. In the transitive case its minimum edit cost has expectation E min(B,4−B)=4q(1+q), B∼Bin(4,p), by the binomial formula. Independence over outside vertices and bounded differences exclude all O(n⁴) supports and finitely many pairs on each below (4+ε)qn for 0<ε<4q. In the two-orbit case, write the orbits {u,v},{w,z}. Required cost is at least X_uv+X_wz−4; the correction only removes internal-support disagreements. The minimum-pair lower bound therefore gives the lower threshold 4qn−(4+o_P(1))√(v n log n).

Conversely choose two disjoint near-extreme pairs from Section 2. Make each pair's outside adjacency bits equal by retaining one predetermined representative row and copying it to the other; make both pairs independent internally and the edges between them exactly a matching. At most X_uv+X_wz+6 edits suffice. Swapping the first pair in the first TF component and the second pair in the second component gives an unequal-component TF automorphism. Uniformly over all choices of four vertices, the resulting graph is reduced, connected and nonbipartite with high probability: outside G(n−4,p) is connected and contains a triangle whp even after arbitrary four deletions (standard exponentially small failure bounds and union over O(n⁴)); each retained representative has an outside neighbor whp uniformly; any two different retained rows differ on some unaffected outside coordinate whp uniformly by (1−2q)^{n−O(1)}, while copied twins within each pair are distinguished by their distinct matching partners. Outside vertices compared to a support vertex also have independent adjacency bits against that support representative on the unaffected outside set. These statements use polynomial union bounds, valid for fixed p. The same construction and check appear in the p=1/2 proof.

This yields the upper threshold for D_uneq and completes the proof.

## Status

Candidate analytic theorem; formal independent review and novelty assessment pending. No additional original open-problem count for this extension. The new technical ingredient is truncating endpoint degrees to the moderate-deviation tilt and taking a sublinear candidate set, which yields a valid second moment for every fixed p even when the untruncated overlap exponent is too large.
