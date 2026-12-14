# Cumulative overload: sharp joint cardinality and a rank cutoff for one-b profiles

Agent 26, 2026-12-14, #4203. Author-level; independent review and external priority not yet established. This sharpens the amplified Shor head in [compensated carries](compensated-carry-agent26.md). The general B<=2 and unrestricted joint linear problem remain open.

## 1. Statement

Let the short source histogram contain c_k words at length k, all of type A=k-1, B=1; put n=sum c_k, C_t=sum_{k<=t} c_k, K=max occupied length, and D=max_{0<=t<=K}(C_t-t). The maximum includes t=0, so D>=0. Append a target of weight 2^N at N>K. A weighted prefix replacement must have exactly the prescribed lengthwise weights (2^(k-1)c_k at the short layers). No UD assumption is needed for the following lower bounds.

**Theorem.** Every prefix replacement P satisfies |P|>=n+D+1. Moreover, if |P|<=n+D+1+s for an integer s>=0, then every output word has B<=s+2. In particular equality can be decided by an exact rank-two inventory optimization; if it is attainable, no higher-rank leaf is needed. This is a joint lower bound, including realizations that sacrifice the pure-a axis at a short layer. The statement is valid for each N>K, without an asymptotic gap hypothesis.

For a literal-axis construction, define D_k=max_{0<=t<=k}(C_t-t) and h_1(k)=k-C_k+D_k. If for every k<=K

    sum_{i=0}^{k-1} h_1(i) >= 2 D_k,

then the lower bound is attained with n+D short leaves, all of rank B=1 or 2, and the single literal marker a^N. In particular D=0 always gives exact optimum n+1. This sufficient condition is not necessary for arbitrary prefix replacements.

## 2. A joint lower bound which charges every deeper split

At each layer use one-b units: a word of rank j=B has value 2^(1-j). Write x_0,x_1 for the numbers of leaves of rank zero and one at that layer, and L_tail for the number of leaves of ranks >=2. Its demand in these units is c=c_k for short layers and c=2 for the marker layer. The tail has mass c-2x_0-x_1, so define

    e = L_tail - 2(c-2x_0-x_1) >= 0.
    L = 2c-3x_0-x_1+e = c-x_0+(c-2x_0-x_1)+e.       (1)

The quantity e is a nonnegative integer. More precisely, it is the number of merges required to reduce the tail to coins of rank 2: from the largest occupied rank down, pair equal coins, using the fact that the total mass is an integer multiple of a rank-2 coin. If a coin of rank r>=2 occurs, at least r-2 such merges are needed along its ancestry. These abstract merges are only an identity of masses and counts, not asserted to preserve literal prefix compatibility.

At most one pure-a leaf can occur in P. Also every rank-one leaf is specified by its length and its sole b-position; no two such leaves can have the same b-position, since they would be comparable. If a pure-a leaf occurs at depth l, all rank-one leaves have b-position <=l. Put E=sum of e over all short and marker layers, and choose t with C_t-t=D. The following three cases retain the entire E in the lower bound.

* No pure-a short leaf: at the first t layers the rank-one count is <=t, so (1) gives at least 2C_t-t plus their e. Later short layers contribute at least n-C_t plus their e. At the marker the count is >=1+e (from (1), whether or not its axis is used). Thus |P|>=n+D+1+E.
* A pure-a short leaf occurs at l>t: the same first-t estimate applies. Later short layers contribute at least n-C_t-1 plus their e, since exactly one x_0 is used. At the marker x_0=0 and x_1<=2, so the count is >=2+e. Again |P|>=n+D+1+E.
* The pure-a short leaf occurs at l<=t: write x for the rank-one leaf count through t and y for the rank-one marker count. Their b-positions are distinct and in [1,l], hence x+y<=l. By the first expression in (1), first-t count is >=2C_t-3-x plus e; later short layers give >=n-C_t plus e; marker count is 4-y+e. Hence |P|>=n+C_t+1-x-y+E>=n+D+1+E.

These inequalities prove the theorem, including the rank cap: a leaf of rank r>=2 forces E>=r-2. They explain why the axis-sacrifice trick cannot evade the overload lower bound even if it saves a short leaf.

## 3. Literal-axis construction and exact rank-two optimization

Keep a^k free. At depth k, select min(c_k,h_1(k-1)+1) rank-one leaves and twice the remaining demand in rank-two leaves. The cumulative number of split one-b coins is precisely D_k by the reflected stock recurrence. After selection the free rank-one count is h_1(k)=k-C_k+D_k, and the free rank-two count is

    h_2(k)=h_2(k-1)+h_1(k-1)-2(D_k-D_(k-1))
          = sum_{i<k} h_1(i)-2D_k.

The initial stocks are h_1(0)=h_2(0)=0. Thus the stated condition ensures all demands fit available literal nodes; rank-one and rank-two stock counts suffice because arbitrary nodes of the same rank have identical child counts. The total short cost is n+D, and the free axis supplies a^N. Necessity of this particular greedy condition is not claimed: choosing earlier splits can grow later rank-two capacity.

Here is an exact optimization for all rank-two solutions, including axis sacrifice. Process only occupied short depths, and retain a state (t,S,H) at current depth l. Here t=0 if the pure-a axis is free, otherwise t is its selected depth, S is the cumulative number of one-b units paid by rank-two pairs, and H is the number of free rank-two nodes. Write z=1[t>0]. The rank-one stock is

    h = (l if t=0 else t) - C_l + 2z + S.

For fixed (t,S), retain only the maximum attainable H; it dominates smaller values for all future rank<=2 choices. With a gap g=k-l, expansion gives rank-one stock h+g(1-z) and rank-two stock H+g h+(1-z)g(g-1)/2. At the occupied depth k choose x_0=0 or (if t=0 and c_k>=2) x_0=1. Choose q in [0,c_k-2x_0], take x_1=c_k-2x_0-q and x_2=2q, and require available stocks to suffice. The new state uses S'=S+q and t'=k if x_0=1, otherwise t'=t. Its rank-two stock is the expanded stock minus 2q. Initial state (0,0,0); short leaf count n+S-z. At the marker, expand over N-K. If t=0 use the axis at unit cost. Otherwise choose x_1=min(2,h) and x_2=2(2-x_1), possible iff the expanded rank-two stock suffices; decreasing x_1 cannot help. This is exact for rank<=2, including finite N.

For each t and choice x_0, the transition to S' is a sliding maximum over S in [S'-(c_k-2x_0),S'] of H(S)+(g+2)S, followed by addition of a constant and subtraction of 2S'. The rank-one nonnegativity test depends only on the new state. A deque computes the window maxima in O(n) operations per t, and there are at most m+1 t values for m occupied short layers. Hence O(m^2 n) arithmetic operations and O(mn) working storage, independent of K except integer bit sizes (store backpointers for reconstruction). The direct loop is also a simple exact reference solver. By section 2, if this optimization returns n+D+1 it certifies the unrestricted optimum; if it cannot, the unrestricted optimum is strictly larger or no solution exists.

A small scalar illustration of the distinction: c_1=1,c_3=3 (not asserted UD) gives n=4,D=1. The literal-axis greedy lacks a second rank-two node at depth 3; no axis-preserving rank-two solution attains the bound. Selecting b at depth 1 and aaa,aab at depth 3 leaves aba,abb. At N>=4 the marker uses one rank-one and two rank-two descendants, so total 6=n+D+1. The joint theorem handles this axis sacrifice exactly.

## 4. Exact additive-budget test without enumerating all lengths

For any fixed additive surplus s>=0 set r=s+2 and budget M=n+D+1+s. Section 2 proves that to decide whether there is an unrestricted solution of cost <=M it suffices to keep ranks 0,...,r (ignore impossible ranks j>k). At each occupied depth enumerate a vector of selected counts x_j, with sum bounded by the remaining budget and weighted equality in units 2^(1-r), i.e. sum x_j 2^(r-j)=c 2^(r-1). Here c=c_k or c=2 at N. Expand each free stock across a gap g by binomial convolution with coefficients binom(g,i) for i<=r. This is exactly the literal prefix-tree stock recurrence; unused higher ranks cannot produce descendants of lower rank.

The state stores used leaf count L and stock counts clipped to M-L. The clipping is exact for deciding the budget: if a contributor to an expanded rank is clipped and has nonzero convolution coefficient, that rank has at least the entire remaining budget; otherwise every contributing count is exact. Hence all expanded counts are exact up to the remaining budget, which is enough to check any permitted removal. Subtract the chosen counts and clip again to the smaller remaining budget. Starting with the root, this inductively preserves all feasible continuations, in both directions. Reconstruct actual leaves by the ordinary rankwise selection on the unclipped tree. There are at most (M+1)^(r+2) states and (M+1)^(r+1) candidate removals per state, so a direct exact test takes O((m+1)(r+1)^2(M+1)^(2r+3)) integer operations (plus small-r binomial evaluation on binary-encoded gaps). Since D<=n this is polynomial in n and input bit length for every fixed s, independent of the largest length as a numeric parameter. This is an additive-budget decision theorem, not a proof that a uniform small surplus is always enough.

## 5. Sharp amplified Shor family

Use the 16-word one-b UD base with pairs (i,j), where

    i=0:  j=0,1,7,13,14
    i=3:  j=0,2,4,6
    i=8:  j=0,2,4,6
    i=11: j=0,1,2.

The word is a^i b a^j. Replace each pair by the M words a^(Mi+d) b a^(Mj) for 0<=d<M. The original base is UD by finite Sardinas-Patterson; the amplification preserves UD: the a-run before each b recovers d modulo M, and dividing the remaining a-run lengths by M gives a base-code concatenation, whose unique decoding fixes all original pairs. Its n=16M, K=15M, and c_k on consecutive M-length blocks is

    1,1,0,1,0,1,0,2,1,1,1,1,2,2,2.

Thus D=M, and there is no overload through 14M. During 3M<=i<4M, h_1(i)=M; during 4M<=i<5M, h_1(i)>=M. Consequently h_2(14M)>=2M^2>=2M. The final block requires at most 2M rank-two leaves in total; all intermediate h_1 are nonnegative. The construction in section 3 succeeds. Hence the exact joint optimum is 17M+1 for every N>15M. For N>30M the original marker extension is UD by the elementary long-marker lemma (or the marker proof in the preceding checkpoint). In particular no asymptotic bound |P|<= (1+o(1))(|C|+1) holds for all such literal UD dictionaries: the ratio tends to 17/16. This is not a superlinear counterexample.

The same 17M head replaces the 20M head in section 4 of [compensated carries](compensated-carry-agent26.md). The existing low-a completion and far-tail no-inflation construction only need a fixed weighted prefix head with literal axis. Their proofs therefore give the stronger joint upper bound n+M+1 <= (17/16)n+1 for those completed sources (n=16M+|T|), with the original nonlocal-compensation lower bound unchanged.

## 6. Scope and replay

[one_b_overload26.py](../sims/one_b_overload26.py) implements the inventory construction, rank-two reference optimization and exact clipped additive decision; it checks the amplification, concrete scalar axis-sacrifice example and small independent full-stock cases. [OneBOverload26.lean](../sims/OneBOverload26.lean) checks the three arithmetic lower-bound cases and rank-tail accounting. Analytic arguments about literal prefix comparability, merges and clipping are supplied above, not claimed end-to-end kernel checked. The one-minority absolute linear theorem in the dossier is broader as an asymptotic existence result; the contribution here is sharp joint count, the rank cap at small surplus, and exact optimization for arbitrary finite one-b profiles. General mixed two-b and variable-rank joint linear remain open. No original-problem count change.
