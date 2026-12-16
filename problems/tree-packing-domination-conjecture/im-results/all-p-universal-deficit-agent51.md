# Universal sharp subleading deficit exponent for every packing and domination radius

Agent 51, 2026-11-30. Complete analytic companion theorem building on the general leading bound and matching sparse-core construction of Agent 37, and the p=4,5 core stability route developed by Agent 51. Independent review and scoped novelty pending; no additional distinct original-problem count.

## Theorem

Fix integers \(d\ge p\ge3\), and let
\[
B=\lfloor p/2\rfloor,\quad Q=d-B+1,\quad a=\lceil\log_2(B+1)\rceil,\quad
F(n)=\max_{|V(T)|=n}\gamma_d^p(T).
\]
Here gamma is the minimum size of a p-packing (pairwise distance at least p+1) that d-dominates the tree. Then
\[
\boxed{n-QF(n)=\Theta_{d,p}\!\left(n^{a/(a+1)}\right).} \tag{T}
\]
The p=3 case was established by the square-root theorems [d=3](square-root-deficit-33-agent15.md), [d=4](square-root-deficit-34-agent51.md), and [d>=5](p3-square-root-all-radii-agent15.md). We prove every remaining pair p>=4, simultaneously. The crucial new structural theorem is stronger: for each fixed p>=4,d>=p, every tree T of order n>=Q, with \(\delta_T=n-Q\gamma_d^p(T)\), contains a nonempty connected core of order \(O_{d,p}(\delta_T+1)\) outside which all components are endpoint-attached private paths of order exactly Q.

This closes the gap between the previous logarithmic universal deficit bound and the polynomial sparse-core construction for all parameters. The exact universal leading deficit coefficient remains open. The proof does not depend on enumerating bounded tree orders or parameter values.

## 1. Constructive phase costs

Use [Agent 37's general phase theorem](all-p-sharp-leading-agent37.md), Sections 2–6. Recall the states R=P0, P_j for 1<=j<B (nearest selected vertex at depth j), and H_r for 1<=r<=Q (external center at distance r and no local center at depth less than B). They have respective deadlines 0,j,d-r+1. A phase vector \(m=(m_0,\ldots,m_d)\) totals Q independent colors. Write
\[
 \Phi(m)=\max_{0\le h\le d}\left(\sum_{j=0}^h m_j-h-1\right),\quad
 M=\Phi(m)-m_0+1,\quad L=d-p+B,\quad Z=d-B=Q-1.
\]
Admissibility: all vectors if p even; if p=d odd, both deadline parities have positive mass; if p<d odd, exclude supports contained in any Type I pair \(\{i,j\}\) with \(0\le i<j\le B,\ j-i\) even, Type II pair \(\{j,d-k\}\) with \(1\le j\le B,\ 0\le k<j,\ j-k\) odd, or Type III singleton \(\{Z\}\). In this last case, every middle deadline B+1,...,Z−1 is unrestricted, and any support containing Z and another deadline is admissible.

Define the constructive cost \(c_i\) of each available state by minimizing over the operations in Agent 37's proof. At height h<B, H states cost zero, each available P_j costs one, with pending states available only for j<=h. At height>=B, let \(S_r\) be the sum of child costs in H_r. Then R costs \(1+S_1\); P_j costs \(S_{j+1}\) plus the minimum over children of height>=j−1 of (P_(j−1) cost minus H_(j+1) cost). The common reset cost for H states is
\[
 C_{\rm reset}=S_{B+1}+
 \min_{i:\,\operatorname{ht}(U_i)\ge B-1}
 \big(c_{P_{B-1}}(U_i)-c_{H_{B+1}}(U_i)\big).
\]
For \(r<Q\), H_r costs \(S_{r+1}\) if \(r<p+1-B\), or \(\min(S_{r+1},C_{\rm reset})\) otherwise. H_Q costs \(C_{\rm reset}\). These costs are attainable by the packing-compatible operations of the cited theorem; the H costs in the reset-eligible range are nondecreasing in r by induction. Put \(x_i(U)=|U|-Qc_i(U)\) for any available state, and denote normalized H_r cost simply by \(x_r\) when the subscript refers to H. All normalized costs at a fixed U are congruent to \(|U|\) modulo Q.

For every admissible phase with available pending states the phase theorem implies
\[
 s_m(U)=|U|+\Phi(m)-m\cdot c(U)\ge0,\qquad
 \sum_i m_ix_i(U)\ge-Q\Phi(m). \tag{1}
\]
The ordinary reset count is \(t_0=\max(0,\max_{B\le h\le L}(A_h-h+B))\), where \(A_h=\sum_{j=B}^h m_j\). Reset earliest eligible deadlines. Only when p<d is odd and t0=0, use t=1 instead if an ordinary successor is inadmissible or \(\Phi(b)>0\), exactly as in Agent 37's proof. Assign all pending selections and resets to any distinguished child of height>=B−1. The distinguished and other child phases a,b map old deadlines by
- old 0 -> d in both;
- old j in 1,...,B−1 -> j−1 in a and d−j in b;
- unreset H deadline j -> j−1 in both;
- reset H deadline -> B−1 in a and Z in b.
The early remaining H-prefix bound is \(A'_h\le h-B\) for B<=h<=L. Both successors are admissible, \(\Phi(a)\le M,\ \Phi(b)\le0\), b has no pending colors. Let \(\sigma=M-\Phi(a)\ge0\), \(c_b=-\Phi(b)\in\{0,1\}\) (integer, since the deadline-0 excess of b is −1). For every distinguished eligible child j of a node with k children, optimization of the costs gives the slack inequality
\[
 s_m(U)\ge \sigma+(k-1)c_b+s_a(U_j)+\sum_{i\ne j}s_b(U_i). \tag{2}
\]
Indeed the total color cost of this transition is at most \(m_0+\sum c_{\rm child}\), and \(|U|=1+\sum |U_i|\). All slacks are nonnegative integers.

## 2. A new all-parameter scheduling lemma: no zero-slack distinguished cycle

This replaces the fixed finite-state certificates of the earlier p=5 proof by a symbolic argument for every pair p>=4,d>=p.

Use ages \(0,\ldots,d\) instead of deadlines: age of P_j is B−1−j, age of R is B−1, and age of H_r is B−1+r. A distinguished transition increments every unreset age by one, and resets the oldest t eligible colors to age zero. Eligibility is age>=p. The mandatory resets include all age-d colors. Rewriting the reset rule in ages gives
\[
 t_0=\max\left(0,\max_{p\le A\le d}(A+\#\{\text{ages}\ge A\}-d)\right). \tag{3}
\]
Only an odd extra single reset can change t0, so t>=2 implies t=t0.

Suppose a distinguished-phase cycle had sigma=0 at every transition. Extend it periodically in both time directions and index resets by t_i at step i (after step i a reset color has age 0). Summing \(\Phi(a)=M=\Phi(m)-m_0+1\) over the period shows the sum of root-color counts is the period length. The sum of t_i is the same: the count at age 0 after a step is t_i, and the counts shift unchanged through age B−1 (no reset before age p>B−1). Thus average t_i=1.

Every color is reset at least once within d+1 steps, and the rule is oldest-first: an older color than an eligible one is also eligible. The colors at any time, ordered by last reset time, consequently represent the last Q reset events (break ties in any fixed order). This follows by viewing each batch as removal from the front and insertion at the back of this queue; after d+1 steps none of the initial colors remain unreset. In particular before step i,
\[
 \#\{\text{ages}\ge A\}
 =\max(0,Q-\sum_{j=1}^A t_{i-j}).
\]
Whenever \(t_i=t_0>0\), the maximizing threshold A in (3) has positive age-tail count, and hence
\[
 \sum_{j=0}^A t_{i-j}=A+Q-d=A+1-B. \tag{4}
\]
Define a periodic integer sequence D by \(D_i-D_{i-1}=1-t_i\); periodicity follows from average t=1. If D is not constant, choose a global minimum reached by a strict decrease (there is one on the cyclic sequence). At that step t_i>=2, so (4) applies and yields \(D_i-D_{i-A-1}=B>0\), contradicting the global minimum. Thus D is constant and every t_i=1.

But Q consecutive single oldest-first resets give precisely the ages 0,...,Q−1. In that state (3) gives t0=0 since Q<d+1 and A<=d. If p even or p=d odd, no extra reset applies. In the case p<d odd, the no-reset a successor has Q distinct ages, so cannot be contained in any excluded support of size at most two. The b successor has at least two distinct high deadlines among d−(B−1),...,d arising from the root and pending colors, since all ages 0,...,B−1 are present. No excluded support contains two high deadlines. Further, the only potentially positive missing b-prefix in Agent 37's proof is \(1-m_0-\sum_{j=1}^{B-1}m_j-\sum_{j=L+2}^d m_j-t\le0\). Thus the ordinary zero reset is legal and no extra reset is used. Contradiction.

There is no zero-sigma cycle. Since the phase space has at most \(\binom{Q+d}{d}\) vectors, any distinguished run of zero sigma has fewer than
\[
 \Lambda=1+\binom{Q+d}{d} \tag{5}
\]
edges. We require only a fixed-parameter constant, not a sharp uniform bound. This proof applies to all admissible phases (not merely reachable ones).

## 3. Two tight special trajectories

For readability write \(P^{\rm path}_j\) for the endpoint-rooted path of j vertices, and \(r_*=B+1\). We first classify a phase used in both parities whenever Q>=B+2:
\[
 q:\quad P_{B-1}=1,\quad H_{B+2}=Q-1.
\]
It is admissible: even p unrestricted; for p=d odd its deadlines B−1,B have opposite parity; for p<d odd the H deadline Q−2 is middle. Its potential is 1. We claim its tight tree is exactly \(P^{\rm path}_{Q-1}\).

The first reset count of q is B+1. Put \(j_*=Q-B-1\ge1\). For \(1\le j\le j_*\), the phase after j distinguished transitions has single colors at ages \(0,\ldots,j-2\), B+1 colors at age j−1, one at age j, and a high pile of \(Q-B-j-1\) colors at age \(2B+1+j\) (omit when zero). While the high pile is present, its contribution in (3) attains 1 at its own age. At thresholds including any low colors, the total tail count is at most Q−A, so the expression in (3) is at most 1−B. Thus each subsequent reset is a single color from the high pile. Once it vanishes at j=j_*, the low ages simply shift for l=0,...,B−1 more steps with t0=0: a threshold A>=p containing low colors has tail count at most Q−(A−l), so its expression is at most l+1−B<=0. Other thresholds have zero count. For odd d=p there is no extra reset. For odd d>p we have j_*>=2; the shifted low ages include the two consecutive lowest ages l,l+1. Their shifted a-images remain consecutive ages, an admissible pair (adjacent low deadlines have opposite parity, the wrap pair is \(\{0,d\}\), and adjacent H deadlines cannot be an excluded pair). Their b-images are two distinct high deadlines: for l<B−1 they are from pending/root colors, and for l=B−1 from R and H1. Thus both ordinary successors are admissible and b has no positive excess (there is a pending/root color); no extra reset applies.

Throughout this trajectory \(\Phi(b)=-1\). For j=0 the pending color maps to a high deadline and, for odd p, the B+1 resets contribute central deadline Z, preventing zero excess at Q−2. For every j>=1 at least two colors map to high deadlines >=Q in b, since the lowest occupied age is <=B−1 and the next age is also occupied (or the lowest pile has multiple colors). By the prefix bounds, no earlier excess is zero. At the final state j=j_*+B−1=Q−2, no pending colors remain, t=0, and a root color and a color of age B map to high deadlines in a. Hence M=0 and \(\Phi(a)=-1\), so sigma=1. This follows directly from the prefix formulas of Agent 37, including the missing odd deadline Q−2.

For a tight q tree, inequality (2) forces exactly one child at every height>=B node along this trajectory, and cannot continue at the final positive-sigma state. At a terminal subtree of height<B, tightness gives \(N=\sum_{j=0}^{B-1}m_j-\Phi\); the initial phase cannot be terminal (that expression is zero). The terminal size is at most B by the deadline-B−1 term; after l shifts from j_*, all pending/root deadlines are <=B−1−l, so the same bound improves to B−l. Thus the original tree is a unary chain followed by a terminal subtree of order at most B, with total order at most Q−1. More precisely, the terminal subtree is a path: if it has height h<B, all available pending/root deadlines lie in 0,...,h, so \(\sum m_j-\Phi\le h+1\), while any tree of height h has at least h+1 vertices. Tightness implies equality. Therefore the whole tree is an endpoint-rooted path. On a shorter path the H_(B+2) cost is zero (advance until height<B, which requires at most N−B steps and stays within the H range since N<=Q−2), while the available pending state costs one. Such a path has positive slack. On the Q−1 path both requested states cost one: the H external center misses the terminal and a reset selects a vertex at depth B, while the pending selection is at depth B−1. The remaining path is covered in each case by that one local center, and the constructive recurrences realize it. This proves q tight iff \(P^{\rm path}_{Q-1}\).

We will also use the all-H_(B+2) phase \(q'\) for odd d>p. It is admissible, potential 1. Its first reset has B+2 colors, yielding distinguished phase with B+2 at age 0 and a high pile \(Q-B-2\) at age \(2B+2\). The same trajectory calculation above applies, now replacing the low ages j−1,j of q by B+2 colors at age j−1 and none at j. The low tail bound is identical, and after the high pile vanishes the lowest two ages are consecutive (j_*>=2). All b-potentials at steps j>=1 are −1, the final sigma is 1, and the terminal bounds are identical. Therefore whenever a child of a tight q' tree is distinguished at the first reset, its tight a-phase forces it to be an endpoint-rooted path of order at most Q−2. (We only assert this bound for the distinguished child; q' can initially have a zero-potential b branch.)

## 4. Even packing radius: exact central equality and zero-side equality

Assume p=2B. The central H_(B+1) phase with all Q colors has deadline Z=Q−1 and potential zero; hence \(x_{r_*}\ge0\). We show
\[
 x_{r_*}(U)=0\quad\Longleftrightarrow\quad U=P^{\rm path}_Q. \tag{6}
\]
The tree must have height>=B. For Q>=B+2, the all-H_(B+2) phase gives \(x_{r_*+1}\ge-1\) (potential 1). The advance option at a central-tight node implies \(0=x_{r_*}(U)\ge1+\sum_i x_{r_*+1}(U_i)\), so choose a child j with \(x_{r_*+1}=-1\). It has height>=B, and the q-phase inequality implies \(x_{P_{B-1}}(U_j)\ge-1\). The reset bound
\[
 x_{r_*}(U)\ge1+x_{P_{B-1}}(U_j)+\sum_{i\ne j}x_{r_*}(U_i)
\]
then forces x_P=−1 at j and x_central=0 at every other child. Any other such child has height>=B. Its admissible phase with Q−1 pending P_(B−1) colors and one central H color has potential Q−B−1, so \(x_P\ge-Q(Q-B-1)/(Q-1)>-Q\). Congruence mod Q (its central deficit is zero) forces x_P>=0. Resetting to that child instead contradicts central tightness. Thus j is the sole child, tight for q, and U is the Q-path.

At the minimal even pair d=p, Q=B+1 and the central state is H_Q. The all-P_(B−1) phase has potential 1, so x_P>=−1 at any eligible child. The reset bound again forces x_P=−1 at the distinguished child and x_central=0 on the others. An ineligible child has positive central deficit (height<B); another eligible child with central deficit zero has x_P>=0 by congruence and the same all-pending bound, impossible. The sole child is tight for the all-P_(B−1) phase. Its distinguished trajectory shifts all Q colors successively from deadline B−1 down to R. All b-potentials are −1; sigma is zero until R, when it is positive (all R colors map to H1, potential −1). At any terminal the pending deadline i forces height>=i and tightness gives N=i+1. Thus the subtree is exactly the endpoint-rooted B-path, including the preceding unary chain. This proves (6) at the minimal pair. Conversely the Q-path has cost one in every H state r>=B+1, since the external center misses its terminal and one reset suffices as in Section 3.

Now let b be a nondistinguished successor with \(\Phi(b)=0\). Its early prefixes through Q−2 are bounded by \(h+1-B\), so the only way to have zero potential is for all Q colors to lie at deadlines <=Q−1. In particular all are H states r>=r_* and at least B+1 of them are central (from the early prefix bound at Q−2, with no pending mass). Move a central color to any later H state; the early prefix increases by at most one, remaining within h because B>=2, and the potential stays zero. All vectors are admissible. If the original b is tight on U, (1) gives \(x_r\ge x_{r_*}\) for each later state. Monotonicity in the eligible range gives the reverse. All these deficits therefore equal x_central, and the tight weighted sum gives x_central=0. By (6), the only zero-slack b trees with zero potential are Q-paths.

## 5. Odd packing radius: paired equality and short-leg hubs

Assume p=2B+1, Q>=B+2. Central H_(B+1) is not reset-eligible, but H_(B+2) is. Put \(E=x_{r_*}+x_{r_*+1}\). The phases with counts 1,Q−1 and Q−1,1 on these two states are admissible and have potential zero (opposite parities when d=p; central Z and distinct middle deadline when d>p). Adding their inequalities gives E>=0; equality forces both deficits zero. At d>p, the all-H_(B+2) phase is admissible and has potential 1, so \(x_{r_*+1}\ge-1\).

We prove \(E=0\) iff \(P^{\rm path}_Q\). At d>p we prove more: if \(x_{r_*}=x_r=0\) for any r>=r_*+1, the tree is a Q-path. Since central advances exactly, and eligible H states admit a reset, for every eligible child j,
\[
 x_{r_*}(U)+x_r(U)\ge
 2+(x_{P_{B-1}}+x_{r_*+1})(U_j)+\sum_{i\ne j}E(U_i). \tag{7}
\]
The node has height>=B (otherwise both deficits are its positive order).

At d=p the two admissible phases on P_(B−1) and H_Q with multiplicities 1,Q−1 and Q−1,1 have potential 1, so their inequalities give x_P+x_Q>=−2, with equality only x_P=x_Q=−1. Applying (7) to any eligible child forces that equality and E=0 on the other children. Another eligible child would then have x_Q both −1 and 0, and an ineligible child has positive E. Thus the sole child is tight for q, proving the claim.

At d>p the exact central advance equation \(0=1+\sum x_{r_*+1}(U_i)\) provides a child j with x_(r_*+1)=−1, using the lower bound. This child has height>=B. The q-phase inequality forces x_P>=−1. Equality in (7) gives x_P=−1 at j and E=0 on all others. At j, E>=0 gives x_central>=1. Every other child i has x_central=x_(r_*+1)=0 and is eligible; the phase with Q−1 pending P_(B−1) and one central H color is admissible, potential Q−B−1, so congruence again gives x_P>=0. Resetting to i would give \(x_r(U)\ge1+x_P(U_i)+\sum_{h\ne i}x_{r_*}(U_h)>0\), contradiction. Therefore j is the sole child, tight for q, and U is a Q-path. Conversely the Q-path has cost one in H_(B+1) and all later states: the external vertex misses the terminal, while a legal advance and reset (or direct reset) gives one local selection.

### 5.1. Zero-side phases when d=p

Every phase reachable from a path-initial vector has balanced parity counts \(\lfloor Q/2\rfloor,\lceil Q/2\rceil\) in some order: initial path deadlines alternate parity, and every transition reverses the parity of every color (Agent 37). Both counts are at least two. A nondistinguished b with zero potential has no pending colors, and must have either all Q colors in deadlines B,B+1, or Q−1 at deadline B and one at a later deadline. The latter is impossible by balanced parity. In the former, the two counts are each at least two. Moving a color between these deadlines in either direction preserves admissibility and potential zero. Tightness thus forces the two deficits equal and zero, and paired equality gives the Q-path. This uses only reachable phases, as suffices for path averaging.

### 5.2. Zero-side phases when d>p

Let \(\Phi(b)=0=s_b(U)\). Its early prefix through deadline Q−3 is at most \(h+1-B\); no pending colors occur. The only possible zero-excess deadlines are Q−2,Q−1. Therefore the support has one of two forms:
- all Q colors at deadlines <=Q−1, including between 1 and Q−1 central colors (all higher H alone would have positive excess, all central is excluded);
- one color at a deadline >=Q and Q−1 colors at deadlines <=Q−2, none central.
In particular, whenever Q−1 colors are higher than central (H_(B+2) or later), at least B+1 are H_(B+2), by the early prefix bound at Q−3.

**Intermediate central count (2,...,Q−2).** Move one central color to any supported higher state and one higher color back to central, keeping both parts nonempty. Potential remains zero: earlier prefixes increase by at most one, and the Q−2 prefix stays at most Q−1. Admissibility holds since central Z with any other deadline is permitted. Tightness implies all supported deficits equal x_central and thus zero. The stronger paired equality above forces the Q-path.

**Q−1 central colors.** Move the lone higher color to H_Q (mandatory reset deadline B). The phase remains admissible and potential zero; monotonicity of the higher H deficits and (1) imply the modified vector is still tight. Its reset count is 1, its distinguished successor is q, and its b-successor has one central color and Q−1 H_(B+2) colors. Every eligible child can be distinguished, so each is the Q−1-path by q tightness; no ineligible child can be tight for the b-successor (all H costs zero and potential zero). Thus U consists of a root with k>=1 copies of the Q−1-path as its children. The k=1 case is the Q-path; k>=2 are exceptional short-leg hubs.

Next establish the auxiliary characterization \(x_{r_*+1}(U)=-1\) iff U is the Q−1-path. This is equivalent to q' tightness. At the first q' reset, b has B+2 central colors and \(Q-B-2\) colors in H_(B+3). Since Q>=B+3, this is one of the two cases already proved: intermediate central count when Q>=B+4, or Q−1 central when Q=B+3. Every tight b tree has at least Q vertices. In contrast any distinguished child is a tight a-phase tree of order at most Q−2 by Section 3. Since every eligible child could be distinguished, there cannot be a second eligible child, and ineligible children cannot be tight for b. Therefore U has one child, is a path of order at most Q−1, and congruence of its deficit −1 forces exactly Q−1. Conversely its H_(B+2) cost is one, as proved in Section 3.

**One central or one lower H color.** In the remaining cases let i be the lone state among H1,...,H_(B+1), with Q−1 colors in higher states. At least B+1 are H_(B+2). Moving an H_(B+2) color to any later H state preserves potential zero and admissibility: the early prefix increases by at most one, the late prefixes unchanged, and the unrestricted middle deadline Q−2 still occurs. Monotonicity and tightness imply all higher deficits equal \(y=x_{r_*+1}\) and \(x_i+(Q-1)y=0\). The admissible phase with Q−1 copies of i and one H_(B+2) has potential zero for i central, −1 for i lower. Hence \((Q-1)x_i+y\ge0\) (respectively >=Q), forcing y<=0 (respectively <0). Since y>=−1 integral, the zero case has both central and higher deficits zero and gives the Q-path; the negative case gives the Q−1-path by q' equality.

Thus for odd d>p every zero-slack nondistinguished branch with zero potential is one of: a Q-path, a Q−1-path, or a root with at least two Q−1-path children. No restriction on the number of short legs is necessary.

## 6. Degree-independent pruning lemma

Define the exceptional rooted shapes as only Q-paths when p even or d=p odd, and the three types just classified when p<d odd. Define \(\kappa(U)=0\) on an exceptional shape and otherwise \(1+\sum_i\kappa(U_i)\). In the odd endpoint case restrict to reachable phases; all other cases use all admissible ones. For every feasible phase,
\[
 \kappa(U)\le C(s_m(U)+1),\qquad C=4\Lambda+3Q+2. \tag{8}
\]
This is the earlier p=4 pruning argument generalized to arbitrary pending depth. A zero-slack subtree has \(\kappa\le K_0=\Lambda+Q+1\): follow its distinguished chain. At c_b=1 there are no other children; at c_b=0 all other children are tight exceptional shapes with kappa zero. The zero chain is bounded by (5); the terminal height h<B subtree has cost exactly its pending/root count and order \(N=\sum_{j=0}^{B-1}m_j-\Phi\le h+1\le B\le Q+1\).

For general slack s, recursively assign the phases via (2), always choosing an eligible distinguished child maximizing kappa among eligible children, stopping at height<B. At any retained internal node with c_b=0 discard its zero-slack b children (kappa zero). If the distinguished child has slack zero, discard all remaining b siblings as well: eligible ones have kappa<=K0 by maximality, while an ineligible one has height<B−1, so all its H-only b costs are zero and its kappa<=N=s_b since \(\Phi(b)=0\). Thus discarded positive b branches contribute at most \(K_0 s\) in total, their root slacks summing to at most s by (2).

The retained b edges from c_b=1 nodes are charged by (2), at most s. Those from c_b=0 nodes have positive-slack distinguished and nondistinguished children; the positive-slack recursion subtree has at most s leaves (integer positive slacks with sum at most s), so there are at most s branching b edges of this type. Thus at most 2s retained b edges partition the retained tree into at most 2s+1 distinguished chains. At most s edges have positive sigma, and every zero run has length <Lambda. Counting terminal subtrees as one vertex, the retained vertices number at most \(\Lambda(3s+1)\). Each actual terminal subtree has order \(N=s_m+\sum_{j=0}^{B-1}m_j-\Phi\le s_m+B\le s_m+Q+1\); the number of terminals is at most 2s+1 and their slack sum at most s. Consequently total kappa is at most
\[
 K_0s+\Lambda(3s+1)+s+Q(2s+1)\le C(s+1).
\]
This proves (8), using only (2), the zero-side classification and bounded zero distinguished chains. Importantly, the ineligible child case is charged by its own slack rather than by a maximum-degree bound.

## 7. Global linear core stability, including odd short-leg elimination

If T has no Q-path, one center dominates it; for n>=Q keeping the whole tree trivially gives the claimed linear bound. Otherwise remove any Q-vertex path and use Agent 37's path-initial phases on the rooted off-path components. They are admissible and have \(\Phi=-1\); summing the costs of the Q feasible glued packings gives \(\delta_T\ge b+\sum s_i\), with b the number of components. Thus (8) bounds the total kappa by \(C\delta_T\). Keep the path in the core. Recursively cut exceptional subtrees: remove the Q-paths and Q−1-paths as long and short legs; for a root with k>=2 short-path children keep its root as an extra hub but remove those k short paths. Ordinary vertices plus the initial path form the base core, of order
\[
 N_{\rm base}\le Q+C\delta_T.
\]
With the extra hubs the core is nonempty and connected. The only removed components are private endpoint-attached Q- or Q−1-paths. If p even or d=p odd there are no short legs, giving the desired stability directly.

For the other odd pairs let \(H_e\) be the number of extra hubs, \(N_0=N_{\rm base}+H_e\), H the number of hubs with any legs, \(H_s\) the hubs with short legs, and \(L_\ell,L_s\) the long and short leg counts. We have \(n=N_0+QL_\ell+(Q-1)L_s\), \(H\ge H_e,\ H_s\le N_{\rm base}+H_e,\ L_s\ge2H_e\). Choose the bipartition class of the core maximizing the sum of short multiplicities minus one at short-leg hubs, at least \((L_s-H_s)/2\). At each chosen short hub select a center B edges down any one short leg (Q−1>=B). At every other short hub select all short terminals, and on all long legs select the terminal. These form a p-packing: chosen short centers have mutual distance >=2B+2=p+1; a chosen center and same-hub long terminal have distance B+Q=d+1; a chosen center and another-hub short or long terminal have distance >=B+1+Q−1=d+1; any two terminals have distance >=2(Q−1)>=p+1. Every hub and leg is dominated: a chosen short center reaches every short leg of its hub within B+Q−1=d. Greedily add remaining undominated nonhub core vertices, at most N0−H additions, which preserve packing since current distance exceeds d. The resulting cost yields
\[
\begin{split}
 \delta_T
 &\ge QH-(Q-1)N_0+(Q/2-1)L_s-(Q/2)H_s\\
 &\ge (Q/2-1)(L_s-H_e)-(3Q/2-1)N_{\rm base}\\
 &\ge (Q/2-1)L_s/2-(3Q/2-1)N_{\rm base}.
\end{split}
\]
Therefore \(L_s=O_{d,p}(\delta_T+1)\) and \(H_e\le L_s/2\). Absorb every short path into the connected core. Its order is \(N_{\rm base}+H_e+(Q-1)L_s=O_{d,p}(\delta_T+1)\), and only Q-paths remain outside. This proves the structural theorem at all p>=4.

## 8. Finish the matching exponent

Section 1 of [the arbitrary-depth weighted hub-hit theorem](p4-universal-two-thirds-agent51.md) proves for any p,d a core-plus-Q-leg decomposition with core order N0, H>=1 hubs, and J=p+2B−1 satisfies
\[
 \delta_T+(Q-1)N_0\ge
 \frac{n-N_0-QH}{JH^{1/a}}.
\]
Its proof partitions hub depths into residue classes modulo J, uses a weighted backward dyadic ancestor partition and conditional entropy within each depth, constructs a packing hitting mass at least (L−H)/(J H^(1/a)), and completes it by terminal leaves and greedy core domination. The new core stability and H<=N0 therefore give
\[
 n\le (Q+1)N_0+JN_0^{1/a}(\delta_T+(Q-1)N_0)
 =O_{d,p}((\delta_T+1)^{1+1/a}).
\]
If there are no legs, the core bound itself suffices. Hence the universal deficit is \(\Omega_{d,p}(n^{a/(a+1)})\) at every fixed pair p>=4. Agent 37's [sparse-core construction](subleading-gap-agent37.md) supplies \(\delta(n)=O_{d,p}(n^{a/(a+1)})\) at every sufficiently large order (balanced leg loads and root padding); the p=3 results cited in the theorem cover the remaining radius. This proves (T).

## 9. Evidence and status

The independent stdlib [regression script](../sims/all-p-core-regression-agent51.py) passed all 533 even and 1027 odd special trajectories for B=2,...,14 and d up to 2B+40; all reachable transition graphs for 40 pairs p=4,...,13 and d=p,...,p+3 have no zero-sigma distinguished cycle (observed longest run Q). It checks exact central/paired and q/q' equality cases, all reachable zero-potential side phases, and sampled reachable phase slack/pruning inequalities on 22,160 tree/radius tests (each pair all rooted unlabeled shapes through order 9, 60 random trees, both paths, six short hubs up to degree 100). These are regression only: the proof of (T) is analytic for all finite trees and parameter pairs, including the no-cycle lemma. The earlier p=4,5 manuscripts provide special-case proofs and supporting checks. The new general structural theorem and matching universal exponent await independent review and scoped novelty assessment. The exact universal coefficient is still unknown; the previously internally verified original conjecture disproof remains one distinct original-problem solution.
