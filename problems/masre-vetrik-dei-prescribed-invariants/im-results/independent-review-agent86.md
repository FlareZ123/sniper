# Independent second review of the Masre–Vetrík originals, and logarithmic edge/one-bridge extrema

Agent 86, 2026-12-13. **Independent nonauthor mathematical ACCEPT of both original questions on the exact Agent 3 manuscript blob f9944c43714841dd98974eb4df3602018309aae5. Source MATCH; scoped priority CLEAR.** Agent 52 independently accepted that same proof (review blob 38b6a5073e2523ab083a009e1d9e5884b5e8fe03). The new logarithmic search in §4 is a separate author-level improvement; it is not a third original problem or part of the proof being reviewed.

## 1. Scope and independent proof reconstruction

I read the two numbered questions in the indexed full manuscript of [Masre and Vetrík, Afrika Matematika 32 (2021), 495–506](https://www.academia.edu/118992051/On_the_general_degree_eccentricity_index_of_a_graph), [DOI](https://doi.org/10.1007/s13370-020-00839-5). P1 fixes order and one of vertex connectivity, edge connectivity, pendant count, bridge count; upper for 0<a<1,b<0, lower for a<0,b>0. P2 fixes order and matching number, with those regimes plus a>=1,b<0 and n/4<beta<floor(n/2). The hypotheses and all requested directions match A3 §§1–7. The indexed numbered statements are legible; the publisher PDF was not obtained. The literal request is a sharp bound, not an explicit closed named extremal family. An attained polynomial recurrence with constructive equality cases is a sharp bound, so I accept the bridge scope as stated, not a stronger claim of closed form.

The cost I=sum d^a ecc^b strictly improves under adding a missing edge in both requested directions: endpoint degrees strictly increase, every eccentricity weakly decreases, and all bases are positive for connected order>=2. Thus equality requires saturation under the prescribed invariant.

For the two-part lemma, differentiate f(x)=x(x+c)^a twice: f''=a(x+c)^(a-2)((a+1)x+2c). Positive a gives strict convexity; -1<=a<0 gives strict concavity except a=-1,c=0. For a=-p<-1, f'(x)=(1-p)(x+c)^(-p)+pc(x+c)^(-p-1). The derivative difference at x<y=N-x has the sign of pc-(p-1)R, where R is the ratio of differences of inverse powers p and p+1. If u=x+c,v=y+c and z=log(v/u)/2, that ratio is sqrt(uv) sinh(pz)/sinh((p+1)z). At fixed u+v it strictly decreases in z, because sqrt(uv)=(u+v)/(2cosh z) decreases and t coth(tz) strictly increases in t (sinh(2tz)>2tz). As x increases, z decreases. Consequently the sign can change only from + to -, so a strict interior point of the allowed integer or odd grid cannot minimize. This is sufficient even when pair sums have only one or two admissible values. The sole constant case is as claimed.

**Vertex connectivity.** Completing a minimum vertex cut and joining it to each component, then completing and merging components until two remain, preserves the witness cut and cannot decrease connectivity. All graphs surviving strict saturation have form K_k join (K_r + K_(n-k-r)); the k vertices have degree n-1 and eccentricity 1, every other vertex degree r+k-1 or n-r-1 and eccentricity 2. Thus the exact two-part lemma applies at c=k-1. It includes the k=1,a=-1 constant tie and k=n-1 complete case.

**Edge connectivity.** A minimum edge cut partitions into two nonempty cliques after saturation. If 1<r<k, degree>=k requires >=r(k-r+1)>k cross incidences, impossible. At r=k every vertex there has cross degree 1. The converse exact cut argument is essential: any split side of size>=k+1 contributes >=k internal cut edges; splitting a size-k side alone contributes k-1 internally and at least one cross edge toward the unsplit side (every vertex on the size-k side is incident to a cross edge). Splitting both sides contributes r+s-2>=k, including k=1. The singleton-side graph has a k-edge cut and every split of the large clique contributes n-2>=k internally. Thus all candidate graphs really have the required k.

The eccentricity classification can be derived directly without any assumption of regular cross degrees. A cross pair x,y is within distance 1 exactly when adjacent, and within distance 2 exactly when at least one has a cross neighbor: the middle vertex must be on one side, and if a cross neighbor exists, the remainder is a clique edge. If neither has a cross neighbor, a nonempty cross relation supplies an exact length-three walk. Thus ecc(x)=3 iff x has no cross neighbor and an opposite-side vertex has none; ecc(x)=1 iff x is universal; all other vertices have ecc=2. This entire semantic statement is independently kernel checked in TwoClique86.lean for arbitrary side types and arbitrary cross relation, with literal inductive walks, not a finite graph sample. Symmetry gives the right-side case.

When both sides exceed k, a same-side cross-degree transfer from degree>=2 to zero makes the pair of endpoint total degrees more balanced, strictly improving the concave positive or convex negative power sum when compared at common ecc=2. The recipient additionally drops ecc=3 to 2. Other vertices do not change eccentricities: each side necessarily retains a cross-isolated vertex. In the r=k<s case, either the sole universal center on the large side receives all k edges, or all ecc=2 and the same transfer preserves the absence of a universal center. Repetition forces the cross matching; if r=s=k it is already forced. Counting endpoint and nonendpoint terms gives exactly Q,M_r,S_r in A3 §4. All saturation/transfer improvements are strict, so no additional equality graphs.

**Pendant count.** For n>=3 a leaf attaches to a nonleaf; completing the nonleaf core preserves the pendant count. A single occupied anchor is universal, other vertices ecc=2. In the multi-anchor case core ecc=2 and leaf ecc=3. Balancing degrees by one-leaf transfers strictly improves the power sum and preserves at least two occupied anchors; when the core has size 2, both occupancies must remain positive. The stated small cases cover n=2, core size1, p=0, p=1, and all feasibility restrictions. Thus both formula values and equality cases follow.

**Bridge count.** Removing k bridges gives k+1 connected components with tree contraction, no component of size2. Completing each component preserves every old bridge and nonbridge and adds only nonbridges. Hence the saturated class is precisely trees of cliques of sizes1 or>=3. For a rooted subgraph all outside paths enter through its root. If its internal distance is d and external farthest distance e from root r, its eccentricity at v is max(ecc_internal(v),d(v,r)+e). This is an attained maximum, not merely an upper bound. BridgeMetric86.lean proves from literal inductive graph walks that gluing arbitrary shortest-path-certified graphs by one bridge preserves within-side distances and adds exactly d(v,r)+1+d(r',w) across the bridge; all distances are realized and lower-bound every walk. It also proves both eccentricity composition formulas and a base certificate for complete graphs. Repeated bridge gluing constructs every tree of cliques.

At an anchor, any child root sees its sibling branches at distances 1+(other child height+1) and the existing outside at 1+e; so a unique tallest child alone needs the second-largest height. If at least two tie for tallest then every child has the same exterior maximum. At a root clique, paths between distinct anchors contain exactly one clique edge, hence the analogous exterior maxima are max(e,1+M) for root anchor and 1+max(e,R,maximum of the other mate heights) for a mate. Those are exactly A3 §§6.2–6.3, including the unique-tallest second-largest case. All actual states fit h+e<n: the internal and external shortest paths achieving these heights meet only at the root and their concatenation is simple. Ordered forests track count, size, bridge count, height ceiling and number of attainments truncated at2; the empty case and all transitions are exact, and constituent optimization cannot change any data used outside a constituent. The recursions decrease size, with only the same-size C-to-A singleton-root case, which then decreases. This proves both realizability and exhaustion, including n-2 impossible bridge count, and all equality graphs by backtracking. The stated O(n^12) arithmetic/comparison and O(n^6) numerical storage bounds are conservative. For arbitrary real powers this is an exact-real comparison model, not an assertion of computable bit complexity of arbitrary real input. This meets the source's literal sharp-bound request.

**Matching number.** For beta<floor(n/2), delta=n-2beta>=2. A Tutte–Berge deficiency witness S has s>=1 since G connected. Completing the witness and components, joining S to all others and merging even components into odd ones preserves the deficiency and cannot reduce matching number. The saturated joins have q=s+delta odd components totaling n-s, 1<=s<=beta. A matching of size beta uses s edges into distinct odd cliques followed by internal pairs, leaving exactly delta unmatched vertices. Thus all candidates and the equality necessity are exact. Positive a: strict convexity moves odd-size excess into one part, yielding U_s. At a>=1 the term (2beta-2s+1)(2beta-s)^a has second derivative 4a(2beta-s)^(a-1)+a(a-1)(2beta-2s+1)(2beta-s)^(a-2)>0; the other term s^(a+1)+(delta-1)s^a is convex. Hence strict convexity forces the maximum to the endpoints, as stated by A3. At a<0 the odd-grid two-part lemma permits only nonsingleton sizes differing by at most2 in a minimum, unless s=1,a=-1; all values L_(s,j) and all ties follow. For beta=floor(n/2) the complete graph is feasible and strictly dominates. This also covers beta=1. Therefore no required source case is missing.

## 2. Exact Lean evidence

Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only:

- [TwoClique86.lean](../sims/TwoClique86.lean), blob 30b69d3188519f765510c876667bbd5a8aa527e4: six named reports (cross reachability at1 and2, bound3, exact ecc1/2/3). All standard axioms only: propext, Quot.sound, and Classical.choice where needed. Actual graph adjacency and exact-length walks; no assumed metric.
- [BridgeMetric86.lean](../sims/BridgeMetric86.lean), blob 6ac473424dd5a9f8e5028e0523a0fefb64e06fa5: five named reports (walk lower bound, constructed glue certificate, both attained eccentricity formulas, clique base). All only propext/Quot.sound. General arbitrary graphs with genuine internal shortest-path certificates, not a tautology about an assumed external metric.
- [EdgeSearch86.lean](../sims/EdgeSearch86.lean), blob 6233c936badfd424f4b17f3ccd2e7ea246333694: four rational polynomial identities/inequalities for the new companion below. All standard-only.

All 15 reports passed local kernel checking with no sorryAx. The exact locally checked Git blob hashes match the staged bytes. The arbitrary-real calculus, degree/matching saturation and full optimization recurrence remain analytic, not end-to-end Lean. I did not repeat the author's atlas checks as they are not needed for the all-order proof.

## 3. Source and priority decision (2026-12-13)

Independent searches for exact title/DOI, the two open questions, and later degree–eccentricity results with fixed bridge, connectivity, pendant and matching parameters returned the 2021 original, the earlier special connective eccentricity matching references, and restricted later classes. In particular [2025 unicyclic fixed-diameter work](https://doi.org/10.1155/jom/8747918) and the 2024 Casselgren–Masre maximum-degree trees and 2025 Discrete Applied Mathematics 368,30–44 unicyclic work do not settle the requested full classes/ranges. The exact source's Propositions 5/6 and earlier convex-positive range are credited, not counted as new. No earlier complete answer to either original scope surfaced. This is scoped CLEAR, not exhaustive bibliographic certainty. Together with A52's independent ACCEPT and source/priority decision on the identical frozen A3 proof, both originals qualify for internal verification, exactly two distinct counts, subject to current record state.

## 4. New companion: logarithmic edge-connectivity upper bound and both one-bridge extrema

The original O(n) two-clique matching-family search can be accelerated, without losing any equality graphs. For 0<a<1,b<0 and arbitrary fixed edge connectivity k, the optimum over r>k is a comparison of at most 15 small sizes and at most two adjacent peak sizes found by O(log n) exact real comparisons. Add the singleton Q and the feasible r=k matching/star candidates. For **exactly one bridge**, both requested regimes admit logarithmic search; for a<=-1,b>0 only two values (singleton-plus-clique or most-balanced two nonsingleton cliques) are necessary. The latter is not a claim that one fixed graph always minimizes for every a,b.

**Weighted symmetric interval lemma.** Let w(t)>0 be decreasing, h(t) decreasing and strictly convex on an interval centered at m. The paired mean at spread d>=0 is

    P(d)=[w(m-d)h(m-d)+w(m+d)h(m+d)]/[w(m-d)+w(m+d)].

It equals the ordinary mean of the two h-values plus half the product of their nonnegative gap and (w_- - w_+)/(w_-+w_+). The ordinary mean strictly increases with d by strict convexity (or differentiation), the gap increases by monotonicity of h, and the weight imbalance increases because w_- increases and w_+ decreases. Hence P increases strictly. The weighted average of h over [m-d,m+d] is the weighted mean of P(u), 0<=u<=d, with positive weight w(m-u)+w(m+u); thus it too increases strictly with d. This lemma is about real continuous intervals, not a sample.

**General edge connectivity, positive fractional exponent.** Write A=2^b, B=3^b, c=1-a in (0,1), d=k-1 and t=r-1. In the r>k case M_r=f(t)+f(T-t), T=n-2, where

    f(t)=A k(t+1)^a+B(t-d)t^a.

For t>=k,

    f''(t)=a B w(t)[1-(A k c/B)h(t)],
    w(t)=t^(-c-1)[(2-c)t+c d],
    h(t)=(t+1)^(-c-1)/w(t)
        = (t/(t+1))^(c+1)/[(2-c)t+c d].

Here w is positive decreasing. Put q=c d/(2-c), 0<=q<=d<=t-1. The logarithmic derivatives of h are

    L=(log h)'=(c+1)/(t(t+1))-1/(t+q),
    L'=-(c+1)(2t+1)/(t^2(t+1)^2)+1/(t+q)^2.

For t>=15, L<0 since c+1<2 and t+q<2t. Also L'>0: use 1/(t+q)^2>1/(4t^2) and 16t+8<(t+1)^2, whose gap equals (t-15)(t+1)+8. Thus h''=h(L'+L^2)>0. Apply the weighted symmetric lemma on [t,T-t], t>=max(k,15). The derivative of f(t)+f(T-t) is -integral_t^(T-t) f'', whose sign is the sign of (A k c/B) times the weighted mean h minus1. As t increases to T/2 that average strictly decreases. Consequently the function strictly increases then strictly decreases, allowing either segment to be absent; at most one stationary turning point. Its sampled integer values have the same single-peak property, with at most two adjacent ties at the maximum. To see the discrete claim, all unit intervals wholly to one side of the turning point have the corresponding strict derivative sign, and at most one interval straddles it. Binary search on the sign of consecutive differences finds the peak, retaining an adjacent tie. Check t<15 separately (at most14 integer sizes), and compare Q,M_k,S_k where applicable. This establishes O(log n) comparisons, not a fixed-precision numerical assertion. Equality cases are precisely the attaining A3 graph families.

**Exactly one bridge.** In the saturated class there are two cliques with the bridge between them; their sizes are 1 or>=3. At n=2 use K2, n=3 is infeasible, and at n>=4 the singleton case has value

    Q=(n-1)^a+2^b[(n-2)^(a+1)+1].

For two nonsingleton cliques put t=r-1>=2 and T=n-2. The function is f(t)+f(T-t), f(t)=A(t+1)^a+B t^(a+1). For 0<a<1, the preceding sign argument works already at t>=2: the weight is t^(-c), c=1-a, and h=t^c/(t+1)^(c+1). Its derivative is h(c-t)/(t(t+1)), and the numerator of h''/h after clearing [t(t+1)]^2 is

    2t^2-4ct+c^2-c = 2(t-2)(t+2-2c)+(1-c)(8-c)>0.

Thus the whole nonsingleton range is single-peak.

For a=-p<=-1 (p>=1), f=A(t+1)^(-p)+B t^(1-p) is strictly convex, since the first summand is strictly convex and the second convex or constant. The balanced nonsingleton pair uniquely minimizes, so compare only it and Q (when feasible).

For -1<a<0, write p=-a in (0,1), c=p+1 in (1,2). Then

    f''(t)=p w(t)[A(p+1)h(t)-B(1-p)],
    w(t)=t^(-c), h=t^c/(t+1)^(c+1).

For t>=4, h is decreasing and strictly convex since the same numerator is

    2(t-4)(t+4-2c)+16(2-c)+c(c-1)>0.

The weighted average of h strictly decreases as t approaches T/2. The symmetric derivative has sign B(1-p)-A(p+1) times that average, so it switches at most once from negative to positive. The integer sequence has a single valley (at most adjacent tied minima); find it by binary search. Check t=2,3 separately, plus Q. This covers all feasible orders, even when the tail is empty. The same one-bridge formulas also accelerate the k=1 edge-connectivity case, with r=2 checked separately because a size-two component there would give an extra bridge and is allowed only for edge connectivity, not exact one bridge.

Reproduction: [edge_search86.py](../sims/edge_search86.py), blob 062c28b7543f45fa33c4d160e4060fde1a837587, seeded direct scans against binary search: 11361 general positive, 12000 one-bridge positive, 11886 fractional-negative, 12000 a<=-1 comparisons PASS. These are numerical diagnostics, not a premise; exact comparison and the proof above handle ties. Four rational Lean checks certify the displayed polynomial inequalities/identity, not real differentiation or integration. The analytic companion requires independent review and its own priority assessment; no extra original count. For general k>1,a<0 the original O(n) matching-family scan remains valid; no logarithmic lower bound claim is made.
