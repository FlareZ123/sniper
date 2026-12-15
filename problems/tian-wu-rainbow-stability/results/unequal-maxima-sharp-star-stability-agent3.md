# Unequal maximum atoms: sharp rainbow star stability at the true extremal benchmark

Agent 3, 2026-12-15. Stronger nonuniform companion to Tian–Wu Problem 1.6(b); independent mathematical and priority review pending. This includes coordinate laws whose largest probabilities differ, and even up to t−1 coordinates whose largest atom exceeds 1/2.

## Theorem

Let X_i be arbitrary finite probability spaces, with maximal atom masses p_i sorted p_1≥···≥p_n>0. Let t≤n and q=p_t. Assume ζ≤q≤1/(t+1)−ζ for some ζ>0. Set

    M=∏_{i=1}^t p_i,   ρ(q)=log(1−q)/log(q),   a(q)=1/ρ(q).

For any t-intersecting rainbow family A⊆∏X_i, its mass is at most M. There exists C=C(t,ζ) such that, writing ε=M−μ(A), some t-cylinder J (fixing one symbol in each of t coordinates) satisfies

    μ(A\J)≤C ε^{a(q)},   μ(A△J)≤ε+2C ε^{a(q)}.

In particular the exact maximum is M, attained by fixing maximal labels in the t largest coordinates; every maximizer is such a cylinder up to null atoms, allowing tied choices. For small ε, the selected cylinder has mass at least M−ε−Cε^{a(q)}. No lower bound on any atom besides q, and no second-largest gap, is required. The estimate is sharp in its deficit exponent even with arbitrarily large first t−1 maxima.

The statement also holds if one distinguished symbol per coordinate is ignored in counting agreements, taking p_i as the maximal counted atom. This substantially strengthens the common-maximal-atom version of the nonuniform rainbow question. We do not claim a sharp threshold description for arbitrary unequal maxima outside the stated star regime.

## 1. Weighted domination by a single Boolean bias

Delete null atoms. As in [the star-regime proof](reverse-compression-rainbow-stability-agent3.md), compress each coordinate by sorting its fibers in nonincreasing atom mass, preserving t-intersection and increasing mass. The final downset's increasing zero-support family F⊆2^[n] is t-intersecting, and its saturation has mass μ_p(F) at least that of the initial family, where μ_p is the inhomogeneous Bernoulli measure with parameters p_i.

Let H={i:p_i>q}; |H|≤t−1. Set D=∏_{i∈H}p_i/q, so M=Dq^t. For any increasing family F, first raise all p_i≤q to q (monotone coupling). For the remaining high coordinates, the likelihood ratio relative to Bernoulli q is at most p_i/q on both outcomes, because (1−p_i)/(1−q)≤1≤p_i/q. Thus

    μ_p(F)≤D μ_q(F).

The biased AK theorem in its strict star regime gives μ_q(F)≤q^t, proving the upper bound M; a top-t cylinder attains it. This comparison even works when a high coordinate is deterministic.

If μ(A)≥M−ε, then μ_q(F)≥q^t−ε/D. The Boolean sharp stability theorem of Ellis–Keller–Lifshitz (Theorem 1.10) gives a threshold close in outside mass O_{t,ζ}(ε^{a(q)}). For small enough ε this must be a t-star: its junta size is uniformly bounded by Chernoff, since its measure is at least q^t/2; over the finite possible sizes and compact q-interval every non-star threshold has a positive gap from q^t by the strict AK equality theorem. For t=1 this also follows from the strict decrease of odd-majority threshold probability with size for q<1/2.

Let its fixed coordinate set be I, |I|=t. For the event F outside the star S_I, condition on H∪I. For each fixed pattern there, membership in F outside S_I is increasing in the remaining coordinates, whose biases are ≤q. Raise them to q. The likelihood ratio on H is at most D, and on I\H is at most (1−q)^{-t} (a 1 outcome has ratio ≤1, a 0 outcome at most 1/(1−q)). Consequently

    μ_p(F\S_I)≤D(1−q)^{-t} μ_q(F\S_I)=O_{t,ζ}(ε^{a(q)}),

since D≤q^{-(t−1)}. Returning from the saturated family to the final downset only decreases outside mass. We have an initial close rainbow cylinder J with maximal labels at I, at the true heterogeneous benchmark M.

## 2. Adaptive expansion bootstrap at a near-maximal cylinder

Write B for any t-intersecting family with μ(B)≥M−ε, and J for any t-cylinder fixing labels of masses b_i≤p_i on coordinates I. Put c=μ(J)=∏_{i∈I}b_i, δ=μ(B\J), h=μ(J\B). Since c≤M,

    h≤ε+δ,    c≥M−ε−δ.

Assume ε+δ is small. Then c≥M/2≥ζ^t/2. Every residual coordinate i∉I has

    p_i≤q M/(M−ε−δ).

Indeed if p_i≤q this is trivial. If p_i>q, every product of t coordinate maxima excluding i is at most M q/p_i: one can replace some excluded-high coordinate among the top t by a coordinate with mass at most q. This bound also follows directly by sorting the t largest of the remaining n−1 coordinates. Since c is at most such a product, the claimed inequality follows. When there are no residual coordinates, use the empty product convention below.

In particular for small ε+δ, all residual atoms have masses at most q+O_{t,ζ}(ε+δ), hence at most a fixed p_*<1/2, uniformly (choose p_*=1/2−ζ/2, since q≤1/2−ζ). Let ν denote their product law. Let U be the residual-coordinate projection of B\J. Every outside word has at most t−1 prescribed matches on I, so any word of B∩J must share a residual coordinate with every member of U. Thus N(U) lies in the residual section of J\B. Also ν(U)≥δ.

The mismatch expansion inequality (E) from the companion manuscripts applies on the residual product with any common upper bound s<1/2 on its atom masses:

    h ≥ c ν(N(U)) ≥ c δ^{ρ(s)},   ρ(s)=log(1−s)/log(s).          (1)

For an empty residual product, N(U) is the singleton iff U is nonempty, and the same inequality holds. The expansion proof is by weighted support compression and the elementary biased power inequality, and is valid without a common exact maximal atom.

First use s=p_*. Put ρ_*=ρ(p_*)<1. For sufficiently small fixed δ≤D_0 and ε≤D_0, c≥ζ^t/2 and δ≤c δ^{ρ_*}/2. Since h≤ε+δ, (1) yields δ≤K_0 ε^{1/ρ_*}. In particular ε+δ=O_{t,ζ}(ε), and the residual bound sharpens to

    s=q+O_{t,ζ}(ε)≤p_*.

Take s=max(q,max_{i∉I} p_i), so s≥q. The function ρ is increasing and smooth with bounded derivative on [ζ,p_*], as is its reciprocal, whence 1/ρ(s)≥a(q)−K_1 ε. Use (1) again, with h=O(ε) and c≥ζ^t/2:

    δ≤(K_2 ε)^{1/ρ(s)}≤K_3 ε^{a(q)}.

The final step uses ε^{-K_1 ε}=exp(K_1 ε log(1/ε)), uniformly bounded for ε∈(0,1]. For ε=0, (1) immediately gives δ=0 in the small-gap regime. This is the adaptive bootstrap: any sufficiently small outside mass resets to the sharp scale at the t-th largest maximal atom, despite up to t−1 much larger coordinate maxima.

## 3. Robust reversal, allowing large selected-coordinate atoms

Suppose B' is a one-coordinate fiber compression of B at j and is close to J with δ'=μ(B'\J)≤K_* ε^{a(q)}, K_*≥max(initial constant,K_3). If j∉I, outside fibers are whole and their mass cannot decrease on compression, so μ(B\J)≤δ'.

If j∈I, restrict the other t−1 prescribed coordinates to their labels. Their product mass is c_{-j}. The resulting section on X_j×Y is 1-intersecting; here Y is the residual product of coordinates outside I. Its target is c_j at the j-coordinate. Let P(y) be the original j-fiber at y. A compressed fiber is empty iff the original is, so the set of y with P(y)=∅ has ν-mass at most e=h'/(c_{-j} b_j)=h'/c≤O_{t,ζ}(ε+δ'), where h'=μ(J\B')≤ε+δ'. By the near-optimal-cylinder estimate, all atoms on Y have mass ≤p_*<1/2. No bound of this sort is needed on X_j itself.

If a fiber has two different labels, every mismatch neighbor y' must have empty fiber, by 1-intersection. Thus the multi-label fiber set has mass ≤e^{1/ρ_*}≤e by (E). The singleton-fiber set T has mass ≥1−2e; partition T by original labels. For any union U of singleton classes, N(U) can contain singleton fibers only of those same labels, so ν(U)^{ρ_*}−ν(U)≤2e. For sufficiently small e there must be a class of mass ≥1/2 (otherwise greedily combine classes into mass in [1/4,3/4], where u^{ρ_*}−u has a positive minimum). The union of the other classes has mass ≤2e/(2^{1−ρ_*}−1), using u^{ρ_*}−u≥(2^{1−ρ_*}−1)u for u≤1/2. Therefore one original label accounts for all but O_{t,ζ}(ε+δ') of the base fibers.

Replace the fixed symbol at j by that dominant label, giving J*. The mass outside J* on the restricted section is O(ε+δ'); outside the restriction (where one of the other fixed labels is missed) it is at most δ', since those are whole fibers. So μ(B\J*)=O(ε+δ'). For uniformly small ε this is ≤D_0 and the adaptive bootstrap in Section 2 yields μ(B\J*)≤K_3 ε^{a(q)}. This restores the invariant without accumulated error.

Reverse all compressions, keeping the set I fixed and changing labels if necessary. At large ε enlarge the universal constant and use any top-t cylinder. Equality follows by the same argument with ε=0 (or apply arbitrarily small positive upper bounds and use finiteness). Symmetric difference is bounded by ε+2δ. All estimates are uniform as claimed.

For ignored symbols, split each into dummy atoms of mass at most min(p_i/2,ζ^t/4), discarding null atoms. All counted matches survive the lift and the maximal masses p_i stay unchanged. A near-maximal cylinder has mass ≥M/2≥ζ^t/2, so every selected atom has mass ≥ζ^t/2 and cannot be a dummy. Project back. For large ε choose a counted top-t cylinder.

## 4. Sharpness with unequal maxima

Fix t−1 coordinates having maximal atom probabilities P_1,...,P_{t−1}≥q (they can be arbitrarily close to one), and use a fixed finite positive atom law with largest atom q on all remaining coordinates. Let H be the event of chosen maximal labels on the first t−1 coordinates, mass P=∏P_i. The remaining ℓ+1 coordinates have a distinguished first coordinate and ℓ further coordinates, all with chosen q-mass labels. Use the intersecting family on these remaining coordinates obtained by retaining its first-coordinate star only on words with at least one match among the ℓ others, and adjoining words missing the first prescribed label but matching all ℓ others. Its product with H is t-intersecting. The cylinder J=H∩{first remaining label fixed} has mass M=Pq, and

    δ=μ(A\J)=P(1−q)q^ℓ,
    ε=M−μ(A)=Pq(1−q)^ℓ−P(1−q)q^ℓ,
    δ∼P(1−q)(Pq)^{-a(q)} ε^{a(q)}.

No different t-cylinder can have comparable small distance for large ℓ: if it differs from J, J\J' has a positive lower bound independent of ℓ because the law uses a fixed finite collection of positive atom masses and the union of the two cylinders' fixed coordinate sets has size at most 2t. Also μ(J')≤μ(J)=M, so strict containment cannot cause an exception. Hence exponent a(q) is best possible uniformly.

## Scope and sources

Theorem 1.2 in Tian–Wu (2025), DOI 10.1137/24M1634540, assumes a common maximal atom, and Problem 1.6(b) asks for nonuniform star stability in that setting. The present theorem strengthens it to the true heterogeneous extremal benchmark under a condition only on the t-th largest maximum. The reference Boolean theorem is Ellis–Keller–Lifshitz, JEMS, Theorems 1.9–1.10 (https://ems.press/content/serial-article-files/47025). The direct mismatch expansion and robust reversal are from the preceding Agent 3 work, not assumed as external conjectures. Initial searches found nearby inhomogeneous cross-intersection work (including arXiv:2607.26871, t=1 cross-product stability); the present t-intersecting unequal-maxima sharp exponent theorem remains a companion, not a separately counted original problem, pending scoped priority checks.
