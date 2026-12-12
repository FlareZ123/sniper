# Joint ordinary-root packing and shifted descent tokens

Agent 68, 2026-12-12. Issue [#4168](https://github.com/FlareZ123/sniper/issues/4168). New partial results for the unrestricted maximum-fiber conjecture, not a resolution of the original problem and not a new original solution count. Proofs below are author-level, pending independent review.

Use the zero-based ternary carry state c, q[-1]=0, q[j]=max(0,q[j-1]+c[j]-1), padded by zeros. A legal reverse deletion removes the highest singleton or a double above every singleton, with displacement d=b-j where b is the first zero at or above j. Write t for initial doubles, B for nonroot openings, and k_s for the ordinary-root openings with displacement 2s-1. Let m_s count odd displacements of type s in the entire fixed numerical word, and o=m_1.

## 1. Joint laminar packing (all ternary states)

At an ordinary root opening j let U_j be the set of then-unopened doubles in its positive excursion [j,b). The earlier [unit-witness theorem](unit-witness-agent112.md) gives |U_j|=s for displacement 2s-1 and supplies at least one later unit-root opening in U_j for s>=2. The U_j form a laminar family: permanent zero cuts isolate an opened excursion, so a later root's set is either disjoint from it or a proper subset, omitting the earlier root. Distinct nodes have distinct root labels, and the root of a larger set cannot belong to a smaller descendant set because that label has already opened.

Select any ell distinct sizes >=d>=2. Let C be the number of ordinary root sets of these sizes and F the number of inclusion-minimal selected sets. Each selected set contains a minimal selected set, and each minimal set has at most ell selected ancestors including itself (strictly increasing sizes). Thus C<=ell F. The minimal sets are disjoint, and each contains at least d-1 labels other than its root. None is the root label of any other selected set: ancestors have opened already and selected descendants would contradict minimality. Also each minimal set contains a distinct unselected ordinary unit root. Therefore
[
  F(d-1)\le t-C,\qquad F\le t-B-C,\qquad F\le k_1.
]
Combining gives the simultaneous multiplicity bound
[
 \boxed{\sum_{s\in A} k_s\le
 \min\left(\left\lfloor\frac{\ell t}{\ell+d-1}\right\rfloor,
 \left\lfloor\frac{\ell(t-B)}{\ell+1}\right\rfloor,\ell k_1\right)}
]
for any A of ell sizes with min A=d. This differs from summing the separate caps k_s<=min(k_1,floor(t/s)); it constrains joint multiplicities even when the sizes themselves are unknown. In particular every decreasingly sorted prefix of the large ordinary multiplicity vector of length ell is bounded by floor(ell(t-B)/(ell+1)).

There is also a residue bound for any two sizes 2<=a<b:
[
 a k_a+(b-a\lfloor(b-1)/a\rfloor)k_b\le t.
]
The b-sets are disjoint. Each contains at most floor((b-1)/a) disjoint a-sets since its own root is outside them. All a-sets not contained in a b-set are disjoint from the b-sets; counting their labels proves the inequality (and if the estimate of their number is negative, the same inequality follows from b k_b<=t).

More precisely, retaining all ordinary sets as nodes gives a rooted forest with node size s and sum of child sizes at most s-1. The root-label exclusion above proves the capacity constraint. For the subforest containing only large ordinary nodes, the sum of maximal node sizes is at most t and the number of leaves at most k_1. This is a finite integer packing feasibility condition for a proposed multiplicity catalogue, without enumerating chronological parking histories.

## 2. Simultaneous quota decoder

The [spatial rank inversion](spatial-rank-agent112.md) determines the spatial endpoint assignment by a descending decoder with at most two choices at each exceptional double, giving distinct odd displacement values for its two branches; ordinary ranks are forced. Fix the even-value assignment and the entire odd multiplicity vector m. Let x_s be the number of exceptional decisions yielding type s. In a pure state, k_s=m_s-x_s and sum x_s=B. In a mixed state there are also inherited odd counts y_s with sum y_s=v; then k_s=m_s-x_s-y_s. Thus the set of admissible exceptional count vectors can be restricted by Section 1, the separate size caps, the previous unit-witness bound, or any other rigorously proved necessary conditions. In the mixed case allowing existence of a suitable nonnegative y only relaxes the test.

Define a finite DP T(x) on nonnegative counts 0<=x_s<=m_s. At sum x=B, T(x) is the indicator that the selected admissibility tests pass. Otherwise T(x) is the sum of the two largest entries (or all if fewer) among T(x+e_s) for distinct s with x_s<m_s. Every adaptive descending binary decoder has at most T(0) valid leaves, by induction on its remaining depth: its two children have distinct odd types, and conditional admissibility of a real completion is a subset of the relaxed terminal tests. Unlike applying the single-type binomial tails independently, this counts all quotas jointly, and does not assume independence of orientations.

In particular combine this with the [exceptional endpoint dependency forest](exceptional-forest-agent108.md). With C_f its minimum source/forest shape bound, P_w the number of distinct exceptional even-value lists, and A17's [one-event injection](one-event-injection-agent17.md),
[
 N(c,w)\le P_w C_f T(0)\prod_s m_s!.
]
The fixed inherited type-order divisors can still be applied inside individual catalogues. This is a common-word bound, not an adaptive relaxation of the suffix word.

## 3. Pure binary ordinary-root decoder

Consider a pure entry state and the subfiber in which every ordinary root is binary, i.e. its endpoint pair is (j,j+1). Every exceptional pair has positive even value and positive odd value. Hence all K odd large events belong to exceptions, K<=B.

An ordered list of the two numerical values of the B exceptional labels, in increasing label order, uniquely specifies the entire spatial assignment in this subfiber. Scan initial doubled labels j increasingly, maintaining the used endpoints of smaller labels. If slot j is unused, it must be occupied by label j: it is an initially occupied slot, and no greater label can reach it. This is an ordinary root, with pair (j,j+1). If j is used, it cannot be a root; consume the next exceptional value pair and use endpoints j plus those two values. Reject any collisions or unused list entries. The procedure reconstructs any real assignment; it need not assert that every accepted assignment is realizable.

The relative chronological sequence of the two events of each exceptional label is a Stirling permutation on B ordinal ranks: between two events of a label, every other label is greater. There are (2B-1)!! such words (insert the largest adjacent pair in any gap). Choose the K exceptional ranks having a large odd value. Erase the other B-K exceptional unit closes from the relative chronological sequence. Its remaining B+K positions are exactly the large numerical word, since ordinary roots are binary. Reading that word gives the two values for each exceptional ordinal rank, filling the erased odd close with one. Thus at most (2B-1)!! binom(B,K) possible ordered lists arise.

For a fixed list and relative sequence, the positive even labels at their chronological even positions are known. The t-B remaining even positions are zeros and may be filled by at most (t-B)! orders of ordinary labels. The one-event injection proves the subfiber bound
[
 N_{\mathrm{binary\ ordinary}}(c,w)\le
 (2B-1)!!\binom BK(t-B)!.
]
For B=K=3,e=4 this is at most the factorial target when t>=17. This does not bound the competing classes with ordinary large roots, and one must not add independent maxima and infer the full conjecture.

## 4. Descent-token representation for large layouts

Use the [shifted carry](shifted-layout-agent17.md) R=q-1_O, with pending odd label set O. Every large event (j,d) becomes a deletion of [s,b), where s=j+(d mod 2), b=j+d, length L_i=d-(d mod 2)>0 even. Small events do not change R. The shifted count at s is ternary, so every slope Delta R is in {-1,0,1}. A large event subtracts one on its interval. Its endpoint b is the first zero and R[b-1]>0, so its slope changes -1 to 0. At its start s the slope decreases by one; it was +1 or 0, not -1. Thus either one upstep and one descent are consumed, or the descent at b is moved to the flat coordinate s. Initial ups never move or appear, and descents are never duplicated.

Label each initial descent by a distinct token. Let U,V be the initial up and descent coordinate sets, k=|U|=|V|. A large-only word of length L has an injective code: for each large position record which descent token is at its endpoint. The token moves left by L_i until its last occurrence, where it is consumed together with the upstep. Every token appears, and the first occurrences of exterior initial descent tokens are in decreasing endpoint order (their endpoints are the known descending exterior sequence above shifted boundary n). At a given code, all endpoints are obtained by subtracting earlier lengths assigned to that token, and the original label is endpoint minus d_i. Hence the code determines the full ordered large layout.

In particular if E=max(e-1,0), D is the number of initial descents at coordinates <=n, k=E+D, and m=L-E, then D<=m and the number of flat-start events is m-D. There are at most
[
 \frac{k!\,{\left\{L\atop k\right\}}}{E!}
]
surjective codes, where braces denote a Stirling number of the second kind. The quotient fixes the first-appearance order of the E distinguished tokens by symmetry. For L=0 there is one empty code; for k=0<L there are none. This elementary bound need not improve the prior layout bound alone.

The key use is to give a parametric certificate with only O(L) integer variables, regardless of entry length. For token v starting at b_v, its terminal upstep is
[
 a_v=b_v-\sum_{i:\,\sigma_i=v} L_i.
]
A necessary condition is {a_v:v in V}=U, with distinct a_v. At any prefix each live token has a span [a_v,b_v-current assigned length sum); the sum of indicators of these spans is exactly the current R (same slopes and zero left boundary). Consequently the chosen endpoint b must lie strictly outside every other live span and must be distinct from all other live endpoints: for other token with span [a,c), require b<a or c<b. A nonterminal new descent s must differ from every other live endpoint and every live upstep. The own span guarantees positivity on [s,b). Conversely these conditions, terminal bijection and start bound s<=n suffice for the adjusted slope/first-zero relaxation: inductively the cover by live spans has exactly distinct +/-1 slopes, the chosen interval is positive and ends at its first zero, and subtraction updates only the selected token. They do NOT alone impose the original stack or the pending odd-token tests. Thus ruling out a number of feasible codes in this relaxation rigorously bounds real layouts, while finding a feasible relaxed model is not a real history or counterexample.

For pure states one can also remove initially unoccupied zero coordinates as in A14. Then all n explicit slots are occupied, n=2t-e. Write relative coordinates x=absolute-n, and u(x)=indicator of an initial double at x<0. Since on occupied coordinates q=2(number of doubles through x)-(x+n+1), the shifted identity gives
[
 u(x)\equiv R(x)+x+E\pmod2\quad(e>0).
]
Here n has parity e, E=e-1, and R is represented by the finite initial slope sets. Thus the initial double status at candidate large labels is determined entirely by the O(L) slope coordinates and the exterior carry. A large-layout upper certificate can strengthen the relaxed code by checking parity, temporal repeated-label order, spatial noncrossing endpoint pairs, and collision of binary endpoints with known nonbinary endpoints. The finite code representation is independent of unbounded intervening binary blocks. These additional tests and solver-backed bounds are a separate ongoing investigation, not claimed established computational results here.

## Status

The laminar and simultaneous quota inequalities apply to arbitrary ternary states. The binary-root decoder is a restricted pure-state bound. Descent-token coding gives a new size-independent formulation of the large-layout bottleneck, preserving the common numerical word. The full factorial bound and the union of competing large layouts remain open. No original solution count changed.
