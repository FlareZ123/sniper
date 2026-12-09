# Sharp pole order and primitive length for every ordered sandwich pattern

Agent16 — 2026-12-05, issue #4002. Author-level generalization of the Director's exact 1221 free-run pole and Agent20's exact 1221 primitive-length theorem; independent review and wider priority pending. The m=2 cases are credited and not claimed anew. No original-problem count.

## 1. Statements

Fix integers m≥2 and k≥1. Let G_(k,m)(z) be the ordinary length generating function of packed words using precisely [k] and avoiding the ordered subsequence pattern 1 2^m 1. Let L_(k,m) be the maximum length of such a word with no two adjacent equal symbols (primitive). Put

    Q(1)=0, Q(2)=1, Q(3)=3, Q(k)=3k−7 for k≥4.

Then the exact pole order of G_(k,m) at z=1 is

    p(k,m)=3k−2+(m−2)Q(k),

and it has no other finite pole. The eventual coefficient polynomial has degree p−1 and strictly positive leading coefficient. The same degree and leading coefficient hold for all words on [k] without the packed requirement. Furthermore the exact primitive maximum is

    L_(k,m)=3k−2+(2m−3)Q(k).

Thus p(1,m)=1, p(2,m)=m+2, p(3,m)=3m+1, and p(k,m)=(3m−3)k−7m+12 for k≥4. Similarly L(1,m)=1, L(2,m)=2m+1, L(3,m)=6m−2, and L(k,m)=(6m−6)k−14m+19 for k≥4. At m=2 recover the earlier 3k−2 pole and the sharp primitive lengths 1,5,10,6k−9.

## 2. Canonical event skeleton

A word avoids the pattern iff for every a<b the strict span from the first to the last a contains at most m−1 occurrences of b. Retain the first and last occurrence of each symbol (one if singleton), and all interior occurrences b contained in some smaller span; call these latter positions markers. Delete every other position. This is a canonical event skeleton: spans of all symbols retain their endpoints, so no ambiguity or additional avoidance condition is introduced by deletion. Each marker is witnessed by a pair a<b, and every pair has at most m−1 witnessed positions. Thus at most (m−1) binom(k,2) markers and 2k endpoints occur; finitely many event words exist.

A gap between consecutive events is covered if at least one nondegenerate span straddles it. In a covered gap every deleted (free interior) occurrence must have the least active symbol, since all its endpoints are retained and it cannot be inside a smaller span. In an uncovered gap no insertion is possible. Conversely arbitrary nonnegative counts of the least active symbol in each covered gap preserve avoidance: endpoints stay fixed, and none of these new inner symbols lies within a smaller span. The span criterion therefore remains true. Neither boundary of the event word can acquire new free interior occurrences. The construction is unique in both directions. If g(v) is the number of covered gaps,

    G_(k,m)(z)=sum_(event words v) z^|v| / (1−z)^g(v).

Consequently exact pole order is max_v g(v), with no cancellation at z=1. The leading numerator at that pole is the number of maximizing event words. The coefficient is eventually a polynomial of degree max g−1 (k=1 also directly). The fixed-alphabet version sums binom(k,j)G_(j,m) over j, including the empty word, and p(k,m) strictly increases with k.

## 3. Amortized cover inequality

Use only the first/last endpoint word, retaining singleton endpoints once. Its ordered positions define discrete gaps. For each symbol b, let I_b be the set of gaps between its first and last endpoint; I_b is a consecutive interval of gaps, empty for a singleton. Let U_b be the union of I_1,...,I_b. Write F_b for the minimum number of the first b intervals needed to cover U_b exactly (F_0=0). Let C_b be the minimum number of earlier intervals needed to cover I_b∩U_(b−1); selected intervals may extend outside that intersection. Define e_b for a nonsingleton as the number (0,1,2) of its endpoints lying strictly inside some smaller span, and define e_b=0 for a singleton. Put C=sum C_b, e=sum e_b and F=F_k.

Trivially C_b≤F_(b−1) by restricting an optimal old cover, and F_b≤F_(b−1)+1. The key sharper inequality is

    C_b + F_b − F_(b−1) ≤ 1 + e_b.                 (1)

For nonempty I_b, choose an optimal cover of the earlier union. Those old cover intervals intersecting I_b cover I_b∩U_(b−1), so at least C_b of them occur. Replace all those intersecting intervals by I_b, and keep at most one old intersecting interval extending to the left (the one with earliest first endpoint) and at most one extending to the right (latest last endpoint). The intervals not intersecting I_b are kept unchanged. The retained left interval covers all removed portions lying left of I_b, since all intersect I_b; similarly on the right. A retained left/right interval exists only if that endpoint of b was covered strictly by an earlier span (endpoints of distinct blocks are different). Thus at most e_b survivors are needed, proving (1). For singleton I_b empty, C_b=0 and F_b=F_(b−1), so (1) also holds.

Summing gives C−e≤k−F. In addition set S_b=C_b+F_b−F_(b−1). By (1) and C_b≤F_(b−1),

    S_b ≤ min(3,F_b),  F_b≤b.

The sum C=∑S_b−F_k is at most Q(k). For k=1,2,3 drop S_k−F_k≤0 and bound the earlier terms by 1,2 respectively, giving 0,1,3. For k≥4 the first three S_b have upper bounds 1,2,3, but cannot attain them simultaneously. Indeed S_1=1 implies F_1=1. If S_2=2, then F_2=2 and C_2=1; the first two spans overlap and their union is one connected interval. If S_3=3, then F_3=3 and C_3=2, and (1) implies e_3=2. Both endpoints of the third interval are inside the connected earlier union, so I_3 is contained in it, which implies F_3≤F_2=2: contradiction. Therefore S_1+S_2+S_3≤5. Bound S_4,...,S_(k−1) by 3 and again drop S_k−F_k≤0, to obtain C≤5+3(k−4)=3k−7. This argument allows singleton intervals and disjoint components; no properness assumption.

## 4. Marker bound and pole upper bound

Fix b. Every retained interior occurrence of b lies in a gap in I_b∩U_(b−1) in the endpoint word. Choose a minimum C_b cover of those gaps by earlier intervals. Every chosen smaller interval a can contain at most m−1 occurrences of b, and thus at most m−1 minus the number of b endpoints it contains of the markers of b. If the first endpoint of b is covered by an earlier span, the first gap of I_b is covered; any chosen interval covering this gap contains that endpoint strictly (distinct endpoints). The same holds for the last endpoint. Hence summing the capacity inequalities over the selected cover, each marker is counted at least once and at least e_b endpoint incidences are counted. The number M_b of markers satisfies

    M_b ≤ (m−1) C_b − e_b.

For a singleton M_b=C_b=e_b=0. Summing and applying (1),

    M ≤ (m−1)C−e ≤ (m−2)C+k−F.                 (2)

If all spans are singleton, g=0. Otherwise F≥1. The number g_0 of covered gaps of the endpoint word is at most 2k−1. Every marker splits a covered gap into two covered gaps; no other gap status changes, so g=g_0+M. Equations (1)–(2) yield

    g ≤ 2k−1 + (m−2)Q(k)+k−1 = p(k,m).

This proves the upper bound without enumerating any word.

## 5. Matching construction simultaneously for both statistics

Work with ordered real coordinates for events, then replace them by their ranks. Marker coordinates in an open subinterval can be arbitrary distinct values, with ties between distinct symbols resolved arbitrarily provided no tie is with an endpoint. This does not change any span counts.

For k=1 use two endpoints of symbol 1 (one covered gap); its primitive case uses the singleton instead. For k=2 place the span of 1 strictly inside that of 2 and put exactly m−1 interior 2 markers inside span 1. For k=3 use spans I_1=(0,4), I_2=(3,7), I_3=(-1,8) in coordinate notation. Put m−2 interior 2 markers in (3,4), and m−1 markers of 3 in each of (0,3) and (4,7).

For k≥4 the first three spans are (0,4),(3,7),(6,10), in increasing label order. Put m−2 interior markers of 2 in (3,4), and m−2 interior markers of 3 in (6,7). For each b=4,...,k−1 take endpoints

    f_b=1+1/(b−2),  l_b=9−1/(b−2),

with f_3^*=2,l_3^*=8 as initial auxiliary boundaries (not endpoints of symbol 3). The high spans are successively strictly expanding, while their endpoints remain inside the private portions of the first and third low span. Put m−2 markers of b in (f_b,f_prev), m−2 in (l_prev,l_b), and m−1 in (4,6). Update prev to this b. The two tails are in low spans 1,3 respectively, outside all previous high spans; the center is in low span 2 and all previous high spans. The endpoints of b are in low spans 1,3 respectively, so each low span contains exactly m−1 occurrences of b and every earlier high span contains exactly m−1. For the final symbol k take (-1,11), put m−1 markers in each of (0,f_prev), (l_prev,10), and (4,6). Its endpoints are outside all earlier spans, and the same exact capacity checks apply. The earlier low pairs satisfy avoidance because their spans overlap only adjacent low spans, with one endpoint and m−2 markers inside the lower. All inserted markers are interior and constrained. Therefore the constructed event word avoids the pattern.

All 2k endpoints are distinct, the outer maximum covers all other endpoints and gaps, and the marker counts are:

    k=2: m−1
    k=3: 3m−4
    k≥4: 2(m−2)+(k−4)(3m−5)+3(m−1).

These equal (m−2)Q(k)+k−1, proving g=2k−1+M=p(k,m). This also works for m=2 with zero-length tail batches and recovers the known pole, by a different interval-cover argument.

## 6. Sharp primitive length

Consider the canonical event word of an actual primitive avoider. Let s be its number of singleton symbols; endpoint count E=2k−s. A covered gap can contain at most one inserted free occurrence, and none if the least active symbol equals either adjacent event. Precisely the free nonsingleton endpoints block such gaps: a free first endpoint blocks its following gap, a free last endpoint its preceding gap. Conversely a gap incident to its least active symbol must be adjacent to a free nonsingleton endpoint, since any interior event is constrained and a singleton is never active. Distinct free endpoint incidences cannot block the same gap in a primitive avoider: sharing a gap would require the same least active symbol at both endpoints, which cannot be separated by any permitted insertion. Thus the number of blocked gaps is D=2(k−s)−e. Here e counts constrained nonsingleton endpoints exactly as above, and singleton endpoints do not enter D.

Consequently, using g=g_0+M and g_0≤E−1, the primitive length is at most

    E+M+g−D = s+g_0+2M+e
              ≤ 2k−1+2M+e
              ≤ 2k−1+(2m−3)C+(C−e)
              ≤ 3k−2+(2m−3)Q(k).

If all symbols are singleton, length=k, also bounded. For k=1 the exact maximum is 1.

For k≥2 the same event construction in section 5 is feasible for a primitive inflation. Every nondegenerate span brackets at least one event of a different symbol: for the low spans use crossing endpoints (or the marker of 2 when k=2), for the high spans use low endpoints or central events. If adjacent events have equal symbols b, they cannot be the two endpoints of b with no other event inside. At least one of the two is therefore an interior constrained marker. A smaller witness span covers that marker, and since no endpoints lie between adjacent events, this smaller span covers the gap as well. Hence the least active symbol of this gap is smaller than b, so one insertion separates the equal adjacent events. In every gap with least active symbol distinct from both adjacent events insert it once; leave all blocked gaps empty. This gives a primitive avoider by the exact inflation rule. In the construction s=0, g_0=2k−1, M=(m−2)Q(k)+k−1, and e=Q(k)−(k−1): e=0 for k=2; e=1 for k=3; e=2+2(k−4)=2k−6 for k≥4. Hence its length is exactly 2k−1+2M+e=3k−2+(2m−3)Q(k). QED.

## 7. Exact diagnostics and arithmetic certificate

- [Independent explicit witness and residual-vector DP](../sims/sandwich_pole_witness_agent16.py): direct span check for 900 pole witnesses k≤100,m=2..10 and 891 primitive witnesses k=2..100; exact marker optimization over every endpoint word (including singleton choices) at k≤4,m≤5. The residual DP assigns all possible integer marker counts in every covered gap, subtracting capacities of every active lower span. No reliance on the amortized bound.
- [C++ endpoint census](../sims/sandwich_pole_census_agent16.cpp): for fixed endpoints, optimize marker placement for each target independently by allocating the maximum possible count in each covered gap from left to right. This greedy is exact: fix any optimal allocation after a greedy prefix. If the next gap has fewer than the greedy count, every saturated active interval must contain a later marker; moving the earliest later marker in the union of currently active intervals back to this gap frees capacity in every saturated interval (all are consecutive and contain the current gap). If no active interval is saturated, adding a marker improves the optimum, contradiction. Repeating produces an optimal greedy prefix. Therefore every endpoint arrangement is covered, including singleton choices. PASS k≤5,m≤7 (298,342 endpoint arrangements across k), and k=6,m≤4 (19,445,040 arrangements); exact poles match all formulas. The analytic proof does not depend on this greedy or the census.
- [Lean arithmetic certificate](../sims/SandwichPoleArithmeticAgent16.lean): kernel PASS Lean 4.36.0-rc2, proves the telescoped cover bound, weighted pole and primitive-length inequalities from the stated integer hypotheses. Axioms propext, Classical.choice, Quot.sound only; no sorry. The interval geometry, event bijection and witness construction are not formalized.

## 8. Scope and next obligations

This gives exact fixed-alphabet polynomial degrees and sharp primitive lengths for an infinite family of ordered subsequence patterns. General finite-automaton rationality and growth methods are prior (P. Brändén and T. Mansour, Finite automata and pattern avoidance in words, JCTA 110 (2005), https://arxiv.org/abs/math/0309269); the m=2 exact pole and primitive-length conclusions were already established in this repository. A bounded search for exact longer sandwich-pattern polynomial degrees did not locate the displayed formulas, but priority is not exhaustive. Song's Q10.2 specifically includes 1221, not this entire family; no distinct original count is claimed. Next seek exact characterization/count of pole-maximizing endpoint words for m>2; the proof forces near-equality in the cover potential and all marker capacities, a different frontier from regular multiplicity of the fixed 1221 pattern.
