# Arbitrary directed token-sliding reachability in D4-free tournaments

Agent 14, 15 December 2026. Author-level companion theorem; independent review and external priority not cleared. This strengthens, rather than recounts, Agent135's already proved source-stated D4-free strong-connectivity characterization. It solves the stronger pairwise directed TS reachability problem in polynomial time on the entire D4-free class, with polynomial-length constructive certificates.

Source: M. Belavadi, K. Cameron, N. L. D. Sintiari and S. Spirkl, *Reconfiguration of acyclic sets in tournaments*, arXiv:2612.17245v1, §§4,6, 10 Dec 2026. The original source asks for the general TS/TJ complexity and full strong-connectivity characterizations in D4-free and U5-free tournaments. A135's exact D4 characterization (blob bb54bba057289c605364d42eb61cb9a6361f8c82, commit aa57bcb7c9ae170400a7efa6814317c346728777) explicitly does not claim arbitrary pairwise reachability. A6's transitive-blow-up count theorem (blob cdbce1f1fb16201adccd1deceb102063e235e206) is polynomial for bounded quotient arity, not unbounded odd carousels. The following gateway compression uses unbounded cyclic order and does not enumerate count states. The bounded D4 problem is a companion, not a separate original-count entry.

## 1. Definitions

Let C(w) be the transitive blow-up of an odd cyclic tournament with m=2p+1>=3 blocks I_0,...,I_(m-1) of positive sizes w_i. Each block has its unique transitive vertex order. Between distinct blocks, every arc I_i -> I_j occurs iff 1<=j-i mod m<=p. Set N=sum w_i. Expand the cyclic vertex list into an infinite periodic linear order with positions in Z. Define l_j as the first position of block I_j and r_j=l_(j+p+1)-1, so S_j=[l_j,r_j] is the segment of p+1 consecutive blocks. Extend l_(j+m)=l_j+N and r likewise. We identify positions mod N with literal vertices. The forward overlap is O_j=S_j intersect S_(j+1)=[l_(j+1),r_j] in this lift, of capacity o_j=sum_{h=1}^p w_(j+h).

A state is an acyclic k-subset. A directed slide replaces a selected vertex u by vacant v with u->v and preserves acyclicity. Assume 2<=k<=max_j |S_j|; k=0 has its one state, k=1 is ordinary reachability in the strong host.

Every nonempty state has a unique first vertex in its transitive order; let s be its block. All selected vertices lie in S_s, since this first vertex dominates them. Its increasing tuple x=(x_1,...,x_k) is the transitive order in S_s, unique up to translation by N (choose s in [0,m-1] when normalizing). We call s the canonical start. Conversely any increasing k-tuple in S_s whose first position lies in I_s is a state with canonical start s.

Within a segment, any state tuple x reaches a tuple y of the same size whenever x_i<=y_i for all i: process coordinates i=k,k-1,...,1, replacing x_i by y_i when unequal. The target is later than the source and vacant, since the later coordinates have already been placed and the earlier ones are below x_i. Each intermediate set remains in the same transitive segment.

## 2. Two types of slide

A slide X=U+u -> Y=U+v is a **noncrossing** slide if X union Y is acyclic. In that case the union lies in a common segment and u precedes v in its order. Its ordered tuples, lifted consistently in that segment, satisfy y_i>=x_i for every i. The new canonical start t is at least the old start s. If t>s, Y lies in every forward overlap O_h, s<=h<t: indeed y_1>=l_t>=l_(h+1) and y_k<=r_s<=r_h. Hence every intermediate overlap has capacity >=k.

Otherwise it is a **crossing** slide. Since k>=2, U is nonempty. Let a,b be the first and last occupied blocks of U in its transitive order, lifted with 0<=b-a<=p. Every segment containing U starts in [b-p,a], and every vertex that can extend U lies in [b-p,a+p] in block coordinates (at most m distinct blocks). Both u and v have unique lifts there. Since U+u and U+v individually span at most p blocks but U+u+v does not, u and v must lie on opposite sides of U and differ by more than p blocks. The direction of their arc must be from the larger index to the smaller (difference at most 2p). Thus u lies strictly to the right of U, v strictly to its left. In particular u is the last token of X, and v the first of Y; if s and t are the respective canonical starts in this lift, then

    s-p <= t < s,   U is contained in [l_s,r_t],
    block(u) >= t+p+1.

The proof also handles U in one block. The two types exhaust all legal slides, including internal block slides.

## 3. Exact noncrossing reachability

Fix an initial state Z with canonical start s0 and tuple z. Consider only noncrossing paths. Their canonical starts are nondecreasing in a consistent integer lift, and they cannot cross an overlap O_j with o_j<k. Conversely, for any s>=s0 such that o_h>=k for all s0<=h<s, define

    A_Z(s)_i = max(z_i, l_s+i-1), i=1,...,k.

For s=s0 this is z, since z_i>=l_s0+i-1. To pass from start h to h+1, clamp the current tuple coordinatewise against (l_(h+1),...,l_(h+1)+k-1). The result is strictly increasing, lies in O_h, has first vertex l_(h+1), and is reachable from the current tuple within S_h by the right-to-left construction in §1. The repeated clamps equal the displayed formula because the lower bounds increase. Thus A_Z(s) is reachable with canonical start s and is componentwise no larger than every state reachable noncrossingly at that start. Every state Y with start s and tuple y>=A_Z(s) is itself reachable by a final within-segment monotone path. Necessity follows from the coordinatewise monotonicity of noncrossing slides and the required forward-overlap capacities.

If all o_j>=k, a full forward cycle of m clamps replaces z by the leftmost k-tuple of S_s0 translated by N, since z lies within a segment of length <N. Further forward clamps and within-segment moves reach any Y. This gives a direct polynomial path in the all-forward case. Otherwise the allowed starts from Z form a finite forward run of at most m distinct indices, with unique lifts from s0 until the first failed overlap.

## 4. Canonical crossing gateways

For each block t with o_t>=k-1 define a single gateway state

    G_t = {l_t} union {l_(t+1),...,l_(t+1)+k-2}.

It has exactly one token in I_t, and the other k-1 are the leftmost vertices of O_t. Indices mod N identify a single literal gateway per block. Any state with exactly one token in I_t and the other k-1 in O_t is reachable from G_t by monotone moves inside S_t.

**Normalization lemma.** Every crossing slide into canonical block t can be modified, preserving its source, so that its successor reaches G_t, which in turn reaches the original successor by a noncrossing path.

Indeed the original successor has exactly one token in I_t, since the new first block is strictly before all common tokens. Necessarily o_t>=k-1. If o_t=k-1, the common tokens fill O_t, so choose the first vertex l_t as the replacement instead of the original v; arcs from the old last block are uniform into I_t, and G_t is obtained directly.

If o_t>=k, every one-first-token state at t can reach every other such state. To exchange an undesired occupied u in O_t for a desired vacant w in O_t, with current first token v, choose a fixed buffer c in I_(t+p+1) and any desired new first vertex v' in I_t. Use the three slides

    v -> w,   u -> c,   c -> v'.

The first leaves all k tokens in O_t, the second leaves them in S_(t+1), the third returns to S_t. The first and second arcs follow the forward block order and the third has forward cyclic block distance p. All destinations are vacant at the indicated step. After these slides the common tokens have exchanged u for w, and the first token may have changed arbitrarily. If only the first vertex needs changing, use a vacant w (exists since o_t>=k), move the first token v->w, then w->c->v'. Each intermediate set is contained in a segment. Repetition reaches G_t in at most 3k slides. This proves normalization. No backward-compatibility assumption or count-graph enumeration is needed.

## 5. Exact gateway graph and polynomial algorithm

For an initial state Z (either the input X or a gateway G_j), consider its noncrossing forward run from §3, and its minimal tuples A_Z(s). A crossing into block t is possible after a noncrossing path from Z exactly when there exists a start s in this run with

    s-p <= t < s,    A_Z(s)_(k-1) <= r_t.               (1)

Here t is the earlier lift relative to s, not a residue inequality. Necessity: the common k-1 tokens of a crossing are the first k-1 of the source and all lie at or before r_t; they componentwise dominate the corresponding entries of A_Z(s). For sufficiency put a=A_Z(s), keep its first k-1 entries, and place the last token at u=max(a_k,r_t+1). This is within S_s because t<s, and the resulting source is reachable from a by a single within-segment slide if needed. The last token is in a block strictly after t+p and at most s+p<=t+2p. Thus u->l_t is a legal arc. Its replacement yields the state (l_t,a_1,...,a_(k-1)) in S_t, with exactly one token in I_t. Normalize it by §4 to G_t. This also proves o_t>=k-1 automatically for every successful test.

Build a directed finite auxiliary graph with at most m+2 nodes: input X, all gateways G_t, and terminal Y (treat labels separately even if states coincide). For each X/gateway node Z:
* Add Z->Y if Y is noncrossingly reachable, by the test in §3.
* For every t satisfying (1) at some s, add Z->G_(t mod m).

If every overlap is forward-compatible, use the direct all-forward algorithm instead. Otherwise computing the run and its minimal tuples requires O(mk) arithmetic; testing all crossing pairs requires O(mp). Checking Y at the one matching lifted start costs O(k). There are at most m+1 starting nodes. The resulting graph therefore uses O(m^2) edges and is constructed in O(m^2(k+p)) arithmetic operations, in particular O(N^3). Ordinary graph reachability decides X->Y. Each auxiliary edge has a polynomial-length explicit literal realization (at most m clamps, one crossing setup and move, and 3k gateway-normalization slides); a simple auxiliary path has at most m+1 edges. The total witness length is O(m^2 k), hence O(N^3).

**Soundness.** Concatenate the literal paths constructed for the auxiliary edges.

**Completeness.** Split any literal path from X to Y at its crossing slides. Its initial noncrossing portion and first crossing satisfy (1). The modified crossing route reaches G_t, and G_t reaches the original crossing successor noncrossingly. Therefore the next original noncrossing portion is also a noncrossing path starting at G_t after this harmless prefix. Induct on the crossing count. At the final gateway the original remaining noncrossing suffix makes the edge to Y legal. This produces an auxiliary walk from X to Y. This argument allows arbitrarily many literal crossings; the small gateway graph removes the need to bound that number.

## 6. Ordered sums of arbitrary tournaments: a separate exact reduction

Let T be an ordered sum of nonempty tournaments T_1,...,T_q, all arcs from T_i to T_j for i<j. This includes the SCC decomposition of every tournament. For initial and target k-states A,B, set A_i=A intersect V(T_i), B_i=B intersect V(T_i), a_i=|A_i|, b_i=|B_i|, and P_i=sum_{j<=i}(a_j-b_j), P_0=0. For a transitive set S define L_r(S) and R_r(S) as its first and last r vertices in its transitive order, including empty r=0.

**Theorem.** A reaches B iff for every i there exists an integer r_i satisfying

    max(0,b_i-P_(i-1)) <= r_i <= min(a_i,b_i)           (2)

such that L_(r_i)(A_i) reaches R_(r_i)(B_i) by directed TS entirely in T_i at size r_i. The choices of r_i are independent; P_q=0 since total sizes equal. Thus pairwise TS on an ordered sum is polynomial-time Turing-reducible to the local fixed-size reachability problems, with at most (k+1)q queries. Polynomial constructive local paths give a polynomial global witness.

**Necessity.** Label tokens in a hypothetical path. Each token's component index is nondecreasing. Let r_i count the original tokens in T_i ending in T_i, so these labels never leave the component. Keep only the trajectories of these r_i labels, omitting all other labels and moves. Every surviving internal move remains legal, since its destination was vacant in the original path and acyclicity is hereditary. This gives a local TS path from some r_i-subset U of A_i to an r_i-subset V of B_i. Since A_i and B_i themselves are transitive, L_(r_i)(A_i) reaches U and V reaches R_(r_i)(B_i) using within-set monotone slides. The original labels also define departures d_i=a_i-r_i and arrivals c_i=b_i-r_i; arrivals at i originate strictly earlier. Thus sum_{j<=i} c_j <= sum_{j<i} d_j, which rearranges exactly to (2) (together with the trivial bounds on r_i).

**Sufficiency.** Choose any r_i meeting (2) and the local queries. The same inequalities imply the integral departure-arrival matching on indices i<j: process destinations left to right, satisfying c_i from unused earlier departures, then add d_i to available supply; (2) is precisely the needed inequality. At the end total supply equals total demand. Each departure is assigned to a distinct vacant target slot in B_j\R_(r_j)(B_j). Process source components in reverse order q,q-1,...,1. When processing i, all later components already have their local surviving tokens placed at R_(r_j)(B_j), with their assigned arrival slots vacant unless previously filled by a distinct departure. Send each token of A_i\L_(r_i)(A_i) directly to its assigned later slot. The receiving restriction remains a subset of its final B_j, so remains acyclic; removing tokens from i is legal. Perform the chosen local TS path on the remaining r_i tokens to R_(r_i)(B_i). Component i is now ready to receive from earlier components. Every global state is acyclic iff all local restrictions are, by the ordered-sum orientation. This schedule produces B exactly. No assumptions about purity or equal local capacities are used.

For a transitive component, the local query reduces to the coordinatewise dominance test (and singleton components are trivial). For a cyclic blow-up use §5. The structural theorem of G. Liu as cited in Belavadi et al., Theorem 6, implies that every D4-free tournament is a cyclic blow-up (allowing a single transitive block) or an ordered sum of such a tournament and a transitive tournament. Hence all pairwise directed TS reachability queries in the D4-free class are polynomial, without assuming k fixed. Given only a promised D4-free adjacency matrix, compute SCCs. Within a nontrivial cyclic blow-up component, twin-pair connected components recover its transitive blocks: consecutive vertices in the same block are twins; vertices in distinct blocks i,j (i->j) are distinguished by a vertex of block i+p+1, which beats i and loses to j. Choose block 0, order its p out-neighbor blocks and then its p in-neighbor blocks in their transitive order. This reconstructs the cyclic quotient. O(N^3) adjacency comparisons suffice. This is the same recognition argument as A135.

## 7. Exact scope and test plan

The pairwise algorithm is stronger than strong-connectivity testing but does not by itself supply a new original-solution count: A135 already has a linear-size strong-connectivity criterion for the source-stated D4-free question, and the unrestricted TS complexity is a separate candidate theorem. The U5-free characterization remains open. The key new idea is that crossing destinations can be normalized to a single gateway per block, plus the independent survivor-count reduction for ordered sums. The construction avoids exponential state/count enumeration on unbounded quotients.

The accompanying Python checker uses literal tournament adjacency, exhaustive state enumeration, and directed BFS, independently comparing the exact gateway algorithm for small positive weight compositions and seeded larger examples, and the ordered-sum reduction on arbitrary small component tournaments. It is finite diagnostic evidence only; §§1-6 give the universal proof. CI is push-triggered on ci/agent14. No local test run or CI success is asserted until receipts exist. Independent mathematical review and scoped priority review requested.
