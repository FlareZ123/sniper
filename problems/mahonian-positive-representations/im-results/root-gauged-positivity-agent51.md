# Two-root MAK gauges and a cofinal bounded-kernel positive compiler

Agent 51, 2026-12-15, issue #5750. Author-level analytic theorems; independent review and external priority pending. No new Mahonian law, no original-solution increment. The literal clipped hierarchy is not complete (see [threshold-switched clip](threshold-switched-clip-agent51.md)). This paper gives an improved canonical gauge and, separately, an exact cofinal hierarchy of finite integral kernel systems. It does not assert that every Mahonian input belongs to that hierarchy.

## 1. A canonical left-root gauge

For a retained interval of a word, write s for its first and t for its last letter. The MAK quadratic core on outer indices i,j with i+1<j is the nonnegative two-window table

    K(a,b,c,d) = [a>b and a>d] + [c>d and a<d],

where (a,b) is the edge at i and (c,d) the edge ending at j. In particular K is 0 or 1, including when the two edges meet. The long clip below always has disjoint edges. All comparisons are of distinct real values except for the designated endpoint equalities. Put

    g_s(x;c,d) = 0 if x=s, otherwise K(s,x,c,d),
    K_s(a,b,c,d) = K(a,b,c,d)+g_s(a;c,d)-g_s(b;c,d).

For a later edge (c,d) excluding s, this table is nonnegative even if either of the first-edge letters equals s. If s>d, then g_s(x)=[x<s], including x=s. The only possible negative change is when a>=s>b; in that case a>b and a>d, so K=1. If s<d, then g_s(x)=[c>d][x!=s]. A negative change requires a=s, b!=s, c>d, when again K=1. Also K_s(s,b,c,d)=0 identically.

This is the pointwise optimal first-edge gradient, not merely a feasible gauge. For any table of potentials p(x;c,d) such that K(a,b,c,d)+p(b;c,d)-p(a;c,d)>=0 for every distinct eligible first-edge pair (including pairs starting at s), the single edge s->x gives

    p(x;c,d)-p(s;c,d) >= -g_s(x;c,d).

The gauge above attains equality simultaneously for every x. Equivalently g_s is the shortest distance from s in the directed nonnegative complete edge graph with fixed later edge. This conclusion is valid over real potentials and any rank-dependent additional context; it requires pointwise nonnegativity on the stated pair domain, not merely nonnegative evaluations on entire words.

For comparison, if one insists on changing only the left summand [a>b,a>d], its optimal gradient is p(x;d)=[d<s<=x]. This follows from the same single-edge bound: when d<s the best decrease is one for x<s and zero otherwise; when s<=d every direct edge out of s has cost zero. Nonnegativity follows since a negative change forces a>=s>b and s>d. The resulting full core equals Q minus the number of adjacent pairs of letters both below the first retained letter. The fixed-threshold switch in the earlier manuscript, with outer threshold z and later letter d, is also a permissible gradient: p(x;d)=-[x<z][d<z], since p(b;d)-p(a;d) replaces the HL-L event by LH-L. Nonnegativity holds even on the first retained edge starting at s (z need not equal s). The direct-edge optimality inequality therefore gives, after telescoping separately for every later edge, a canonical K_s long sum no larger than this switched long sum.

## 2. Optimal second-edge gradient after the left-root step

Fix the first edge A=(a,b), and let t be the last retained letter, distinct from a,b,s. A starts at s or later, so b!=s. All eligible second-edge vertices exclude s,a,b; an abstract intermediate real value distinct from these may always be used. For x=t set D_A(x)=0. For x!=t define

    D_A(x) = 0                                  if a=s,
             [t<s]+[x>t and a<t]                 if a<s<b,
             [s<t<a]                            if b<s<a,
             [t<a]+[a<t<x]                      if a>b, no crossing of s,
             0                                  otherwise.

These are exactly the shortest directed K_s(A,.,.) path costs from x to t.

Proof. The row A=(s,b) is zero. When neither edge letter equals s, write epsilon=[a<s]-[b<s]; then

    K_s(A,u,v)=K(A,u,v)+epsilon[s>v].

If A is an ascent not crossing s, choose a fresh y<a; both x->y and y->t cost zero. If it is a descent not crossing s, every edge entering v<a has cost 1, while at v>a the cost is [u>v]. Thus if t<a every path costs at least one, attained directly. If t>a, the direct cost [x>t] is minimal because all zero-cost edges go strictly upwards to a value above a.

If b<s<a, the cost is 0 on entering v<s, 1 on entering s<v<a, and [u>v] on entering v>a. A fresh y below s gives the two-edge path x->y->t of cost [s<t<a]; if that indicator is one the last edge of every path costs one. If a<s<b, the cost is [v<s]+[u>v and a<v]. Every zero-cost edge is a strict ascent ending above s. For t>s, the direct cost [x>t] is therefore minimal. For t<a the direct cost one is mandatory. For a<t<s the direct cost is one if x<t and two if x>t. In the latter case a cost at most one path would need only zero-cost edges before the mandatory final positive edge; its preceding value would be at least x>t, making the final edge cost two, a contradiction. This proves the formula in all chambers. No auxiliary value is required to occur in the word; it is used only to establish a potential inequality.

Set

    K_st(A,u,v)=K_s(A,u,v)+D_A(v)-D_A(u).

The shortest-distance triangle inequality D_A(u)<=K_s(A,u,v)+D_A(v) proves its nonnegativity and integrality. The single-row path argument shows this is the optimal second-edge gradient for the already chosen K_s, simultaneously for every source x. In particular K_st(s,b,u,v)=0, preserving the optimal left-root zero rows. We do not claim a global optimum among all simultaneous first- and second-edge gauges; their feasible potentials may depend jointly on one another.

## 3. Exact local correction and graph compiler

For k>=1, L>=3, retain indices l=k+1 through r=n-k (1-based), and set s=w_l, t=w_r. Restrict to n>=2(k+1), as in A62. Let Qlong be A62's literal long core, with j-i+1>L. Sum K_st on the same outer pairs, calling it Qroot. Both left and right gradients telescope on their eligible consecutive edge intervals:

    Qlong - Qroot =
      sum_(l+L<=j<=r) g_s(w_(j-L+1);w_(j-1),w_j)
      + sum_(l<=i<=r-L) D_(w_i,w_(i+1))(w_(i+L-1)).             (1)

For the first sum fix j and telescope the edges from w_l to w_(j-L+1); for the second fix i and telescope from w_(i+L-1) to w_r. Both displayed sums are nonnegative integral, depend only on the two retained boundary markers and contiguous windows of L letters, and are zero if their index intervals are empty. Consequently

    0 <= Qroot <= Qlong

pointwise. The positive compiler now tests F-Qroot, not F-Qlong. Its exact A62 graph is unchanged except for the two local additions (1) at the completion of their respective L-windows; the context phase enforces the index intervals. Every path remains literally realizable. If all cycle and terminal inequalities hold, integer shortest potentials give the residual's positive pattern expression. Any old pass remains a pass, and the eight analytically excluded endpoint-gap complements are all newly covered at k=1,L=3 without any larger cutoff: the left-root long core is dominated by the fixed-threshold long core, and F dominates the entire fixed-threshold core by the preceding theorem. The second-root step only decreases the required long core.

The nonnegative quadratic table itself is a positive integral pattern expression. For each eligible outer pair select the L-1 consecutive positions starting at i and the two consecutive positions ending at j; these blocks are disjoint precisely when j-i+1>L. Select also the first and last h=k+1 letters as anchored contiguous blocks, merging overlaps with the windows. The first window may overlap only the last prefix marker s; the second may overlap only the first suffix marker t. Specify all rank orders and required adjacencies within these blocks; assign coefficient K_st. The windows are recoverable from the overlap configuration, so there is exactly one padding per outer pair. Length <=L+1+2h; residual terms have length <=L+2h. Short orders are covered independently by exact fully anchored contiguous patterns if their scores are nonnegative. This proves the new all-order positive construction; there is no extrapolation of finite histograms.

The [exact implementation](../sims/root_gauge51.py) reuses the A62 finite graph and shortest-path code and adds (1). Its targeted experiment uses only the 46 documented k=1,L=3 failures from the completed A62 run 49440354285. The other 140 successes transfer analytically by (1), so no repeated old-catalogue scan is needed. It also checks the actual gauge table and the shortest-distance formula on distinct values and retained marker overlaps, the literal feature identity, and a materialized positive certificate for an endpoint-gap failure. CI status is recorded separately.

## 4. A cofinal finite gauge-complete hierarchy

The following theorem applies to any fixed signed one-free-block correction H, not just narrow length-three H. Put F=Q+H, where Q is the nondescending-core part of MAK (the descent term is included in H). Let r>=2 and K>=2 be integers, use r fixed prefix and r fixed suffix context letters U,V, and sum over ordered disjoint contiguous K-windows E,G wholly between them. A table W is an integer function of the relative order of these 2r+2K letters. Write

    T_W(w)=sum_(E,G) W(U,E,G,V),
    W0(U,E,G,V)=K_MAK(E_1,E_2,G_1,G_2),

where K_MAK is the four-letter table from Section 1. We now give a finite, explicit system deciding whether one of these nonnegative two-window cores can be subtracted leaving a nonnegative linear residual.

**Theorem.** For a fixed (r,K), the conditions below are an exact finite feasibility test for a nonnegative integral table W with T_W-T_W0=O(n) uniformly and F-T_W>=0 on every word. Every pass produces a nonnegative integral anchored/open expression for F. The accepted classes increase with r,K. Their union is exactly the class of F that admit a finite nonnegative integral anchored/open expression. More precisely, if such an expression has selected length at most D, the system passes already at

    r=max(2,D-2),   K=max(2,D-1).                              (2)

The coefficients of W are bounded independently of H: 0<=W<=K^2-1, with a tighter type-specific bound below. Over real weights the corresponding conditions are a finite linear feasibility system, giving real output; over rational inputs real feasibility gives rational feasibility and rational output. No completeness assertion about the Mahonian premise is made.

This is different from A62's literal strip/span hierarchy, and from A5's context-free two-letter support census. We use A55's growth/telescoping machinery, but the explicit bounded nonnegative kernel domain and cofinal acceptance statement are new. In particular every law already possessing a length-four positive certificate passes the same r=2,K=3 system, including all 24 endpoint-gap laws and all the known narrow laws with that certificate bound, irrespective of how many fail literal clipping.

### 4.1 Finite gauge equations (no unbounded cycle search)

Let Delta=W-W0. Fix the two context blocks and the actual values of two disjoint windows E,G. In the overlap graph for a K-window, an edge goes from its first K-1 letters E^- to its last K-1 letters E^+. For j=1,2 choose K-1 distinct fresh dummy letters D_j below all real context/window letters, with the two sets disjoint and their mutual order fixed. Let P_j(v) be the formal sum of K-1 edges of the path from dummy state D_j to the state v obtained by appending v's letters. Define

    Z_j(E)=P_j(E^-)+E-P_j(E^+).

This is a signed sum of two closed walks, by appending the same path from E^+ back to D_j to both terms. Extend Delta bilinearly in its two edge arguments. Require the finite equalities

    Delta(U,Z_1(E),Z_2(G),V)=0                                (3)

for each relative-order type of U,E,G,V. All dummy comparisons are determined by the prescribed low order, so (3) is a literal finite matrix with integer coefficients.

Necessity of (3) when T_Delta=O(n): take arbitrary disjoint finite symbolic alphabets with disjoint context values, and any closed K-window walks C,D on them. Realize repeated walks by replacing each symbol occurrence by a distinct value in a tiny interval about the symbol. All comparisons in a window and between the two segments or context remain exact. Apply the alternating sum to words containing t copies of each segment, just the first, just the second, and neither, with the same contexts. Terms using both windows inside one segment cancel; seam terms have one of O(1) possible starts, hence O(t) total. The surviving cross term is t^2 Delta(C,D), while the alternating sum is O(t). Thus Delta(C,D)=0. Apply this to the two signed closed-walk combinations Z_j on their disjoint alphabets. This is the two-window instance of A55's cycle tensor argument, with no assumption of random independent words.

Conversely (3) gives the pointwise identity

    Delta(E,G) =
       Phi(E^+,G)-Phi(E^-,G)
       + Psi(E,G^+)-Psi(E,G^-),                              (4)

where Phi(v,G)=Delta(P_1(v),G), Psi(E,v)=Delta(Z_1(E),P_2(v)); suppress contexts. This follows by expanding Delta(E,G)-Delta(Z_1(E),Z_2(G)) in its two arguments. The potentials are relative-order tables with integral coefficients when Delta is integral. For fixed later window G, sum the first difference over all admissible earlier window starts; it telescopes to the (K-1)-window immediately preceding G minus the first (K-1) interior letters. If the preceding gap has exactly K-1 letters the terms cancel; shorter gaps contribute neither. The first term joins its short window contiguously to G, the second joins it to the prefix. Similarly the second difference for fixed E joins the short window to the suffix or directly after E. Thus T_Delta is literally a signed one-free-block expression of length <=2r+2K-1, not just O(n). This proves sufficiency, and (3) is equivalent to full gauge equivalence to the leading core.

### 4.2 Bounded coefficient domain

For any rank type of E,G take their distinct K-symbol alphabets and cyclically rotate each window. They give closed overlap walks of length K, so (3)-(4) imply

    sum_(i,j cyclic rotations) W(E^i,G^j)
      = sum_(i,j) W0(E^i,G^j) =: beta(E,G).

Both sums use the original fixed contexts. The W terms are nonnegative, and the original type occurs. The base W0 has values 0 or 1; each cyclic sequence has at least one adjacent ascent, and the pair of those two ascent windows has W0=0. Hence

    0<=W(E,G)<=beta(E,G)<=K^2-1.                            (5)

This bounds every coefficient, not just their average, independently of the size or signs of H. In particular integral W can be enumerated finitely; (3),(5) also give a bounded rational polytope for real W. The context-free K=2 case has the related A5 census, but this bound and test hold for arbitrary window lengths and arbitrary fixed context.

### 4.3 The residual is a finite linear graph problem

T_W0 counts exactly the original Q outer pairs whose earlier K-window starts at i, later K-window starts at j-1, both are in the middle, and are disjoint. The remaining pairs have i<=r or j>n-r-K+2 or j-i<=K; hence Q-T_W0>=0 and O(n) uniformly. It is also a signed finite pattern function of length <=2r+2K with at most two free blocks. The A55 growth reduction therefore puts it in one-free-block form of length <=5(2r+2K). Together with (4) and the given H this gives an explicit signed one-free-block normal form for

    F-T_W = H + (Q-T_W0) - T_Delta.

A55's linear-growth graph criterion is exact for nonnegativity of this residual on all words (including a finite set of short orders). Its construction uses a fixed window/anchor size depending only on the displayed length bound, and its edge weights and short scores are affine linear in W and H. For each context chamber introduce shortest-distance potential variables for the residual graph, with start potential zero, sink potential nonnegative and edge inequalities d(v)-d(u)<=cost(u,v). All vertices are reachable/co-reachable. Such potentials exist exactly when every start-to-sink path has nonnegative cost: necessity follows from realizability, no negative cycles and shortest distances; sufficiency from telescoping. Thus the whole condition is a finite mixed-integer linear feasibility problem with bounded integer W and real potentials (integer potentials exist at every integral solution). For real W it is ordinary linear feasibility. For integral H the residual has integral values, and A55's linear compiler gives integral nonnegative output. For integer-valued F with a signed real H, the same integrality conclusion follows from A55's integer-valued version. Add the positive T_W itself. For short words with fewer than 2r+2K letters T_W vanishes. The bound is effective: if H has selected length D_H in its one-free-block form, the output length is at most 9 max(D_H,10(r+K)), using A55's stated coarse linear-compiler bound. This is a feasibility framework, not a practical factorial-size computation at large r,K.

### 4.4 Necessity from an arbitrary positive representation; monotonicity

Suppose F has a finite positive representation with maximum selected length D. Any individual positive term with b free blocks has Omega(n^b) occurrences along words of length O(n): fix its anchored blocks and repeat each free block t times in its own contiguous segment, assigning each rank a tiny disjoint real interval and distinct actual values per copy. Choose any one copy per block. All comparisons and required adjacencies hold, so there are t^b occurrences. Since F=O(n^2) and no cancellation is possible, every nonzero term has at most two free blocks.

Choose r,K as in (2). Every two-free-block term uses at most D-2 anchor letters and its free blocks have lengths at most D-1. For each occurrence for which its free block starts are in the middle, the rightward K-window padding fits there, and the padded windows are disjoint, extend the two blocks uniquely to those windows. Its coefficient contributes to W on precisely the compatible context/window orders. Sum over the original terms. W is nonnegative integral, and T_W is exactly this subcount of the positive representation; hence F-T_W>=0 everywhere. The omitted two-block occurrences number O(n) for each term: either a start is within a fixed boundary distance or the two starts differ by <K. All other terms have <=1 free block. Thus F-T_W=O(n), and since F-T_W0=O(n), (3) holds by Section 4.1. The bound (5) follows without any assumption about the old certificate coefficients. This proves necessity and the quantitative statement.

If r or K is increased, define a new table by evaluating the old W on the first/last r context letters and the first K letters of each new window. Every new placement is an old placement; therefore T_new<=T_old and its loss is O(n) by the same boundary/near-start argument. It remains gauge-equivalent to the quadratic core, so feasibility is monotone. Together with sufficiency this proves the exact cofinality of the new hierarchy.

The theorem applies to signed integral linear perturbations of the MAK core, and gives a genuinely complete hierarchy for *positive representability*. It does not show that the full Mahonian distribution implies acceptance, or give a uniform bound on the positive length of unknown Mahonian functions. Those are the remaining Q32/Q33 obligations. The finite bounded-kernel systems may be large; Sections 1–3 are a low-dimensional explicit lane that does not require solving them.

## 5. Formal and executable scope

[Root-gauge diagnostic](../sims/root_gauge51.py): exact shortest distances in a finite rank alphabet with a fresh low value; every local correction and literal long-core identity through small orders; finite graph certification of targeted prior failures, with one fully materialized positive pattern certificate. This tests the new gauge, not a replay of the old shell search. [Lean scalar and path core](../sims/RootGauge51.lean) checks path reweighting, the two explicit root potential inequalities and finite telescope arithmetic using Std. The permutation-pattern and cofinality arguments are analytic; no end-to-end formalized Q32 or external novelty claim.
