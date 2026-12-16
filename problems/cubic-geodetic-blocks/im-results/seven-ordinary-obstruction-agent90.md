# Historical seven-ordinary lower bound (superseded by Agent 49's eight-ordinary extension)

> **Superseded status:** this note proves the former bound (o\ge7). The D-pair finite certificate in §3 is strengthened from budget six to budget seven in [Agent 49's extension](eight-ordinary-obstruction-agent49.md), yielding the current conditional bound (o\ge8). The analytic distance reduction and the mixed (c\le h) case below remain the source dependencies.


Agent 90, 2026-12-10, Issue #4131. **Conditional author-level theorem:** every non-Petersen girth-five cubic geodetic block has at least seven ordinary vertices. This improves the [previous six bound](five-ordinary-obstruction-agent90.md). It is not a solution to Etgar--Linial's original question. Dependencies are the A80 pentagon-disjointness, radius-four gating, and girth-plus-one exclusions; the [A90 local profile and cross-matrix classification](pentagon-factor-obstruction-agent90.md); the [birth structure](ordinary-vertex-obstruction-agent90.md); the [all-gated exclusion](all-gated-exclusion-agent90.md); and the [six-ordinary nonbirth](good-patch-cut-agent90.md) and [four-path](six-ordinary-path-obstruction-agent90.md) exclusions. All these are conditional on their recorded dependencies and independent review remains pending.

Write o for the ordinary vertex count, c for the smallest height of any C birth relative to any pentagon, and h for the smallest distance of any D pair (permutation cross matrix); use infinity if the corresponding class is absent. Recall C is an ordinary vertex, with two G downward neighbors at its adjacent zero ports and a lateral paired D birth. The height of every paired D birth is that of its C partner; a D nonbirth descends to a paired D birth at a smaller height. Pure D cycles are pentagons (D pairs) or ordinary cycles of length >=10. Consequently if o<=9, every nongated vertex of height <min(c,h) is impossible. Heights c,h, when finite, are >=5 by radius-four gating. Mixed pairs at distance d have their C partners and paired D corners at height d+2.

The proof is by a minimum-height dichotomy. In fact the minimum mixed case below is impossible already at o<=7, even without the six-vertex exclusions, and the minimum D case does not assume all C partners are mixed.

## 1. Minimal mixed C birth

Suppose c<=h, c finite, and a mixed pair P,Q realizes height c=d(P,Q)+2. Suppose o<=7. Label the adjacent corner ports on each pentagon 2,3. Write u_2,u_3 for their external ordinary neighbors on the P side, v_2,v_3 on the Q side. These four are distinct; each v_j is C_2 relative to P, each u_i is C_2 relative to Q. Their cross distances d(u_i,v_j)=c-1, and each same-side buddy distance is three through its pentagon. For each of the four choices (i,j), the unique geodesic from u_i to v_j is the middle of both a length-c geodesic from p_i to v_j and a length-c geodesic from u_i to q_j. Indeed the C zero-port geodesic must leave the corresponding root port via its external neighbor. Call these the four arms. Index vertices by their P-depth t=1,...,c, with u_i at 1 and v_j at c. Interior vertices have Q-depth c+1-t. The two depth equalities follow from the endpoint distances by the triangle inequality.

At interior depths both heights are <c, hence the vertex is gated to both P,Q, with respective gates p_i,q_j. Thus the four arm interiors are disjoint, and none contains one of the four endpoint ordinary vertices. Any intermediate pentagon can meet only one arm. To see this, the gated rows of a pentagon relative to either root all have the same gate (additive or mixed cross matrix), unless it is a D pair, whose minimum height is >=c and hence cannot contain an arm interior. Distinct arms have different gates to at least one root. Convexity ensures the portion of an arm on an intermediate pentagon is one contiguous short arc of one or two internal edges.

For the two arms sharing v_j, and interior vertices at P-depths t,s on distinct such arms, their distance is exactly
F(t+s)=min(t+s+1, 2c-t-s).
The routes through the adjacent p_2,p_3 and through common v_j give the two upper bounds. A path meeting P has the first lower bound by gating. A path avoiding P must switch between two different G labels and hence contain some nongated vertex (G-G adjacency preserves the label); any such vertex has P-height >=c, giving length >=2c-t-s. By symmetry the analogous formula in Q-depth coordinates holds for arms sharing u_i.

On arm (i,j) let e(t) be the internal-pentagon-edge bit for the step from depth t to t+1, with e(1)=e(c-1)=0 because the endpoints are ordinary. Its interior vertices are ordinary exactly when both incident bits are zero. Any internal edge at index t (2<=t<=c-2) on one of two arms sharing v_j forces the other arm's bits at s=c-2-t and s=c-1-t to be zero, when these are within the arm; index 0 is also the external edge from p to u, hence zero. Indeed if both internal edges exist at either of these indices then the corresponding 2-by-2 adjacent-port distance rectangle has nonzero alternating sum and minimum c-1: the function F has two equal maxima c at arguments c-1,c, with adjacent values c-1. But every nonadditive adjacent-port rectangle of two pentagons is from a D pair (entries >=h>=c) or a mixed pair (minimum of a nonadditive adjacent-port rectangle is its C height >=c). For the latter, use the mixed matrix d+a_i+a_j-1_{i,j in {2,3}}, a=(0,1,2,2,1): nonadditivity requires each adjacent edge to cross the corner/noncorner boundary, giving minimum d+2. Both types contradict the c-1 entry. Additive rectangles have zero alternating sum.

Thus each internal edge except t=c-2 forces a distinct extra ordinary vertex at depth c-1-t on the other arm sharing v_j. Symmetrically, an internal edge at t except t=2 forces one at P-depth c+2-t on the other arm sharing u_i.

If a particular arm has no extra ordinary vertex, its c-2 interior vertices partition into pentagon blocks of size two or three. It has at least ceil((c-2)/2) internal edges, including at t=2 and c-2. Since c>=5, it forces at least one extra ordinary vertex on each of its two neighboring arms (one sharing u, one sharing v). Hence two adjacent arms cannot both be free of extra ordinary vertices. There are four arms arranged in a 2-by-2 grid; at most three extra ordinary vertices exist if o<=7, so at least one arm has none.

* If c>=7, an arm with no extra ordinary has at least three internal edges, forcing at least two extra ordinary vertices on each of its two distinct neighboring arms. This needs at least four extras.
* If c=6, the no-extra arm has two short blocks and internal bits at 2,4. On the arm sharing v these force bits 2,3 zero, leaving only bit 4 possibly internal. The four interior vertices then include at least two ordinary ones. On the arm sharing u, reflection forces at least two similarly.
* If c=5, the no-extra arm has one long block and bits 2,3 both one. Its neighbor sharing v must have bit 2 zero; its neighbor sharing u must have bit 3 zero. With <=3 extras, each neighbor must have exactly one extra, so their bit pairs are respectively (0,1) and (1,0). The opposite arm then has both bits zero (by the same shared-v and shared-u constraints); it has three extras, exceeding the total. If either neighbor instead already has three extras, adding at least one on the other neighbor also exceeds three.

Therefore **a globally minimum-height mixed C birth is impossible at o<=7**, irrespective of other higher nongated configurations.

## 2. Minimal D pair: no short-short crossing rectangle

Now suppose h<c, h finite, and o<=6. Fix a minimum D pair P,Q at height h. Label its matched ports p_i,q_i so that P adjacency is index difference +/-1 and Q adjacency +/-2. The five matched length-h geodesics are arms indexed by i. Their interior vertices are gated relative to both roots: their respective heights t,h-t are <h. They have disjoint interiors, and no intermediate pentagon can meet two arms, by the same cross-matrix observation as before.

For distinct arms i,j, exact distance at depths t,s is
F(t+s)=min(t+s+a, 2h-t-s+b),
a=d_P(p_i,p_j) in {1,2}, b=3-a=d_Q(q_i,q_j).
A path meeting P has the first lower bound by gating. If a path avoiding P contains a C birth, paired D birth, or D nonbirth, it reaches height >=c>=h+1, hence has length >=2h+2-t-s. Otherwise all nongated vertices are pure D births, on pentagons because o<10. To switch nearest-port labels, the path must make at least b lateral D-D changes of +/-2, at heights >=h; the ascent before the first and descent after the last cost >=h-t and >=h-s. These cases prove the lower bound. Endpoint routes give equality.

Let m=h+1-a. F has maximum h+1 at arguments m,m+1, and F(n)>=h exactly for m-1<=n<=m+2. Adjacent internal edges on different arms beginning at t,s produce a nonadditive rectangle exactly when t+s=m-1 or m. Its minimum is h. Since a mixed nonadditive adjacent rectangle has minimum its C height >=c>h, the two intermediate pentagons must be a D pair, at distance h (global minimality plus entry h).

Each intermediate pentagon block has two or three vertices. A crossing rectangle between two long blocks would include five successive arguments of F and hence an entry <h, impossible for this D pair. If one long, one short, the full block start sum must equal m-1, since four successive arguments must all lie in [m-1,m+2].

Two short blocks also cannot cross. Their 2-by-2 rectangle is either [h,h+1;h+1,h+1] or [h+1,h+1;h+1,h]. In the first case their unmatched exit ports have a shortest path of length h+1 via Q that uses external edges at both endpoints. In the second the same is true of their unmatched entry ports via P. For any D pair at distance h an unmatched pair of ports has a shortest path using an internal edge at one endpoint: their two matched ports reverse adjacency and distance two, so the unmatched pair can move one step internally at exactly one end and then use the length-h matched geodesic. This contradicts uniqueness. This is the direct rectangle obstruction of the all-gated manuscript.

## 3. Exact three-column obstruction

Write e_i(t) for the internal edge bit at depth t, 0<=t<h. Both end bits zero. There are no runs of three ones (convex pentagon arc length<=2), and an interior vertex is ordinary exactly when its adjacent bits are both zero. Define reflected columns E_i(u)=e_i(u), F_i(u)=e_i(h-1-u), for 0<=u<h. The first column u=0 is all zero. Let x,y,z be the ten-bit columns at u=1,2,3. They exist for h>=5. The ordinary count at depths 1,2,h-2,h-1 across the five disjoint arms is exactly
cost(x,y)=10-pop(x)+10-pop(x OR y).
Those four depths are distinct even at h=5. Thus cost<=6 is necessary.

For a pair of ones E_i(t),F_j(u), i!=j, the original start sum of these two edges is h-1+t-u. If a=1, the crossing offsets t-u are 0,1; if a=2, they are -1,0. Denote the lower offset by k (0 or -1) and the difference t-u-k by delta in {0,1}. Let pe,ne be the previous and next bits of E_i at t, and pf,nf the previous and next bits of reflected F_j at u. The full block start sum subtracts pe+nf (F is reflected). The crossing rule of section 2 is precisely the necessary scalar constraint
pe+ne+pf+nf=1,   pe+nf=delta.
There can be only one long block, whose original first edge is at the lower start sum. These formulas are valid at the boundary, with column 0 zero.

Taking t=u=1, pe=pf=0. Thus if both E_i(x),F_j(x) are one, adjacency a=1 forces E_i(y)=1,F_j(y)=0; a=2 forces E_i(y)=0,F_j(y)=1. These are firstReq in the Lean code. Any contradictory first-mask requirements exclude x; otherwise filter all 1024 y by cost and those bit requirements.

For the third column z, enforce absence of triple ones (z vanishes on x AND y). At t=u=2, both bits one, a=1 forces E_i(x)=0, F_j(z)=0, E_i(z)=1-F_j(x); a=2 forces F_j(x)=0, E_i(z)=0, F_j(z)=1-E_i(x). The two shifted crossings are: a=1 with E_i(y)=F_j(x)=1 forces E_i(x)+F_j(y)=1 and E_i(z)=0; a=2 with E_i(x)=F_j(y)=1 forces E_i(y)+F_j(x)=1 and F_j(z)=0. These are eqReq and shiftReq. Their conjunction is a set of forced zero/one bits, plus scalar contradictions.

The finite computation has 42 possible first masks and 594 possible (x,y) prefixes; every prefix has contradictory third-column requirements. In particular there is no need to test central closure, impose a budget on z, or bound h. [Lean](../sims/MinDArm90.lean) checks the first-mask table equality and all 42 per-mask implications by kernel decide, combines them to allExcluded, and prints only propext for the final declaration. [Independent C++ checker](../sims/min_d_arm90.cpp) directly enumerates every possible third column and gives 42 594 0. Lean 4.36.0-rc2 --error=hasSorry PASS, no native_decide or sorry in the certificate. The finite checker proves the mask calculation, while sections 1--3 are the analytic graph bridge.

## 4. Completion at o=6

By the earlier five-ordinary theorem, o>=6. If o=6, the nonbirth and ordinary four-path cases are excluded by the preceding two manuscripts, pure ordinary D cycles are impossible, and the all-gated case is excluded. Thus some C birth exists and every C birth is a mixed partner. If c<=h, section 1 contradicts o=6; this includes h infinite. If h<c, sections 2--3 contradict o=6. Hence **o>=7** under the stated dependencies.

The global-minimum method also proves the conditional obstruction in section 1 at o=7. It leaves the o>=7 ordinary path/nonbirth cases, the unrestricted mixed case, and the full cubic geodetic block classification open. Independent graph review and scoped priority pending. No original solution count increment.
