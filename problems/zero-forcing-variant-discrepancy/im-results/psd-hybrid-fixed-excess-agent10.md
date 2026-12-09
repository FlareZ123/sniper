# Fixed-excess high-overlap PSD capacity: hybrid construction and first-round pool depletion

Agent10, 2026-12-03. Analytic companion to the internally verified original McKay–Ray–Valliere Q5.6. Author-level theorem; independent mathematical review and scoped external priority pending. No new original-problem count.

Use N_t(k,c;E) and N_t^conn(k,c;E) from [near-serial overlap](psd-near-serial-overlap-agent10.md), pinned d92032a34086408483e48a6706bce372ebf9aaa5: maximum order admitting minimum PSD seeds S,T of size k, intersection c, fast synchronous time from S at most t and slow time L from T at least n-k-E. Let e=n-k-L be actual excess. The earlier [linear-excess theorem](psd-linear-excess-profile-agent10.md), pinned 65cdca314ae69f53769ca9cac8c538f79d65885d, resolves positive E/k and exact t=1 in its stated range; the O_t(k^t) error is of leading order when E is bounded.

## Theorem

For every fixed integer t>=2 and fixed integer E>=0, put A_t=1/[t(t-1)^(t-1)]. Then as k tends to infinity,

    [(E+1)/t^t + A_t] k^t - O_(t,E)(k^(t-1))
      <= N_t^conn(k,k-1;E) <= N_t(k,k-1;E)
      <= (E+2) A_t k^t + O_t((E+1)k^(t-1)).                (1)

The upper error is uniform for 0<=E<=k. For t=2 there is the explicit finite upper bound

    N_2(k,k-1;E) <= (E+2) binom(k+1,2) + (3E+4)k + 1.    (2)

The lower construction below has an exact order for every k>=E+5, not merely an asymptotic guarantee. In particular at E=0 and t=2, the leading coefficient is narrowed to [3/4,1], improving the previous connected lower 1/2 and the previous coarse upper 3. At general t the serial lower coefficient improves from A_t to A_t+1/t^t; the earlier separate lower families cannot simply be counted together, because their gate chronologies must be compatible. The new hybrid establishes that compatibility and minimum seed size. The exact limiting constant in (1) is still open.

## 1. Ordinary replay and the number of original fast components

For clarity these two inherited reductions are reconstructed. Every nonempty white component in a successful synchronous PSD process has a target in the current round: if not, no outside white component has an edge to it, and its own blue-boundary incidence cannot change, so it remains white forever. Thus in a singleton round the white graph is connected and any chosen force is an ordinary force (a blue vertex with exactly one white neighbor in the entire graph).

Let X be the union of nonsingleton-round targets of the slow process. There are at most e such rounds, so h=|X|<=2e. Precolor X in addition to T, and replay the selected singleton forces in their original order as ordinary forces. Each remains legal because its original unique white neighbor is still white, and all previously blue vertices remain blue. This gives an ordinary forcing chronology from R=T union X and at most k+h disjoint induced paths (lanes), including singleton lanes. Each vertex is used at most once as an ordinary source.

Write S-T={s}, T-S={x}. Let r be the slow round in which s colors. For an original component C of G-S containing at least one initially slow-white vertex, classify it by the round i in which its last white vertices color.

* If i<r-1, none of those final targets can be adjacent to s: otherwise after round i that target's only remaining white neighbor would be s, and s would color by round i+1. Thus the remaining white vertices of C in round i are detached from the s-component. Charge one extra target to C in that round.
* At i=r-1, charge all but at most one finishing C.
* At i=r, charge every finishing C, because s is another target.
* If any C survive r, charge all but at most one of them in round r+1: each supplies a target in its own white component.

All these charges fit inside the actual excess (sum over rounds of number of targets minus one). Consequently the number q of such original components is at most e+2. The only possible other original component is the singleton x. We count that separately.

## 2. First-round source replacement and entry depletion

Fix one of the q original components C. Let F_C be its actual targets in the first fast round from S. Choose a witness for each target, forming a set U_C of |F_C| distinct S vertices: a blue source has at most one possible target in the same white component. Every such source has exactly one neighbor in C, its chosen target. Therefore for each component D of C-F_C, its external boundary B_D is contained in the replacement pool

    P_C = (S-U_C) union F_C,   |P_C|=k.                  (3)

In particular none of the spent witnesses U_C has a neighbor in D. From its actual boundary B_D initially blue, D finishes in at most t-1 further fast rounds. This is the original fast chronology restricted to D; all external neighbors are initially blue, and there are no edges between different such D.

Call D exceptional if it intersects the replay root set R. There are at most 1+h<=1+2e exceptional D across all C, since R-S is contained in {x} union X. For the other D in a fixed C, order them by the birth of their first vertex in the ordinary replay. The first target of each D must be forced by an outside source u in B_D, hence in P_C. Those entry sources are distinct. Furthermore an earlier entry source has no neighbor in any later-entered D, since that entire D was white when the earlier ordinary force was made, and the earlier target lies elsewhere. Thus for the j-th nonexceptional D,

    K_D=|B_D| <= k-j+1,                                  (4)

and there are at most k such D. The argument does not assume that the fast first-round targets were blue early in the slow chronology, or that different D are visited consecutively.

This is the new depletion principle. It differs from the earlier depletion of original G-S components: here fast first-round sources are replaced by their fast targets before imposing the ordinary slow entry ordering. In particular (4) applies even when many slow lanes lie inside a single original fast component.

## 3. Component capacity with few fast rounds

We give the local estimate used to sum (4), reconstructing the interval and fragment argument of [Agent8 fixed-time capacity](psd-fixed-time-capacity-agent8.md) and [Agent10 near-serial overlap](psd-near-serial-overlap-agent10.md).

Suppose an initially white connected set W has external boundary of size K<=k, finishes in at most a>=1 fast rounds, and intersects the ordinary replay lanes in l nonempty path fragments. Define

    F_a(m)=max product_(i=1)^a(1+f_i), sum f_i<=m,
    F_0(m)=1,   g_a(m)=F_a(m)-1.

The maximum is over nonnegative integers; balancing gives F_a(m)=(b+1)^(a-d)(b+2)^d for m=ab+d, 0<=d<a. In particular F_a(m)=m^a/a^a+O_a((m+1)^(a-1)).

At a descendant white component with L lane fragments, M remaining external (initial-boundary) sources, and f targets assigned to such sources and d targets assigned to newly blue W vertices, each child has external-source budget at most M-f. The sum of child fragment counts is at most L+f+d (deleting one vertex from a path increases fragment count by at most one). The recurrence for g gives

    f+d+(L+f+d)g_(b-1)(M-f)
       <= L g_b(M)+d F_(b-1)(k).

Here b is the remaining number of fast rounds; the inequality follows from g_b(M)>=f+(1+f)g_(b-1)(M-f), L>=1. At the first round, d=0 and the stronger upper g_a(K)+(l-1)g_(a-1)(K) holds, by splitting the fragment term as (1+f)+(l-1). Telescoping the component potentials bounds |W| by this first-round term plus sum_(i=2)^a D_i F_(a-i)(k), where D_i counts new-source targets in round i.

For the latter count, give each ordinary replay vertex the closed interval from its birth to its use as source (or an endpoint after the entire replay if unused). Adjacent vertices have intersecting intervals: an earlier vertex cannot force a different target while its later neighbor is still white. Along each lane, intervals have depth at most two, and this remains true on each fragment. The projection of a connected white component (union of its vertex intervals) is an interval. At any point at most 2l projections of white components or individual newly blue W vertices can be present in total, since each has an active vertex on a lane fragment. An adjacent new source and white component have intersecting projections. Counting intersecting pairs at their later left endpoint, with a fixed tie ordering, gives at most 2l times the sum of the number of such components and the number of newly blue vertices. Each new source has at most one target per white component.

Write B_j for total W births by fast round j. The number of white components at round i is at most l+B_(i-1). Moreover every descendant component has boundary size at most K: at each split replace its chosen distinct sources by their targets as in (3), which maintains a pool of the same size containing every child boundary. Therefore B_1<=K and B_j+l<=(K+1)(B_(j-1)+l), so B_(i-1)+l<=(K+l)(K+1)^(i-2). The preceding interval charge gives

    D_i <= 2l(l+2B_(i-1)) <= 4l(K+l)(K+1)^(i-2).

Since F_(a-i)(k)<=(k+1)^(a-i), we obtain for a>=2

    |W| <= g_a(K)+(l-1)g_(a-1)(K)
              +4(a-1)l(K+l)(k+1)^(a-2).                 (5)

For a=1 simply |W|<=K. In particular, if l=O(k), (5) yields uniformly K<=k

    |W| <= K^a/a^a + O_a(l k^(a-1)).                    (6)

The constants are absolute for a fixed uniform bound on l/k. All these estimates concern actual successful fast schedules, not arbitrary independently optimized local processes.

## 4. Summing the upper bound

For W=D in Section 2 put a=t-1. For 0<=E<=k the ordinary replay has at most k+2e<=3k lanes. Deleting S and the first fast-round targets in a single C (at most k vertices) shows l_D=O(k) uniformly. Across all D in the q original components, deleting S and all their first-round target vertices from the replay lanes gives

    sum_D l_D <= k+h+k+sum_C |F_C| <= (q+4)k.            (7)

Every remaining lane fragment belongs to one D. Dropping the optional singleton x can only decrease the fragment sum.

For each C the nonexceptional D contribute, by (4) and (6),

    sum_D K_D^(t-1)/(t-1)^(t-1)
       <= sum_(j=1)^k j^(t-1)/(t-1)^(t-1)
       = A_t k^t + O_t(k^(t-1)).

The total leading contribution from exceptional D is O_t((e+1)k^(t-1)), since each K_D<=k and there are at most 1+2e. The total error of (6), by (7), is O_t((e+1)k^(t-1)). Finally the k core vertices, optional x singleton and at most qk first-round targets cost O((e+1)k), absorbed for t>=2. Since q<=e+2<=E+2, this proves the upper in (1). For t=2 there is no local error: each nonexceptional D has size at most k-j+1 and each exceptional D at most k. Hence

    n <= k+1+qk+q binom(k+1,2)+(1+2e)k
      <= (e+2) binom(k+1,2)+(3e+4)k+1,

proving (2). The upper argument only uses successful size-k seeds, not minimum cardinality, so it also holds for nonminimum seeds of the given overlap.

## 5. Connected hybrid family for the lower bound

Let t>=2, e>=0, k>=e+5. Set q=k-e-3>=2. The fast core S consists of s,w, gates g_1,...,g_(e+1), and main roots h_1,...,h_q. Inside S the only edge incident to s is sw. All other core edges will be set by the Gram completion.

For an ordered set H, let P_a(H) be the balanced recursive pivot list of length F_a(|H|)-1: divide H into a balanced sequence of groups, use the first group as distinct pivots separating copies of the recursive list on the remaining groups. A path with these attachments has its pivots colored in at most a fast rounds, because each pivot hub is private within its current interval. The empty list at depth zero has length zero.

First form e+1 disjoint prefix paths Q_i, i=0,...,e. Write p_i,a_i,b_i for the first and last two vertices of Q_i. Give p_0 the single attachment h_1; for i>=1 give p_i attachment g_i. After p_i insert the list P_t(H_i), where H_i comprises all main roots and the future gates g_(i+2),...,g_(e+1), excluding h_1 if i=0. Finish with a_i attached to g_(i+1),s, and b_i attached to w,s. No other outside edges occur on these paths.

Next form one outside tree C with connector v adjacent to w,s and the last vertex of each of q+1 disjoint branches B_0,...,B_q. The branch attachment lists are:

* B_0: first vertex attached to h_2 and g_(e+1), then P_(t-1)({h_3,...,h_q}), then terminal attached to h_1,s.
* B_i for 1<=i<=q-1: first attachment h_i, then P_(t-1)({h_(i+2),...,h_q}), then terminal attached to h_(i+1),s.
* B_q: singleton attached to h_q (not s), also adjacent to v.

There are no other outside edges. All outside components meet s, and every root has an outside attachment. Take T=(S-{s}) union {p_0}.

### Fast schedule

From S, each prefix's first and last two vertices have distinct private fast witnesses (the first attachment, its last gate, and w), while its balanced pivot list clears in at most t rounds. In the outside tree, w uniquely forces v in round one, splitting the branches. Each branch's two endpoints have private main witnesses (a singleton needs just one), and its balanced depth-(t-1) list clears in at most t-1 more rounds. The extra attachment of g_(e+1) to the first vertex of B_0 does not inhibit any force. Extra eligible forces can only accelerate completion: shrinking a white set preserves a legal force whose target is still white in its refined component. Thus time from S is at most t.

### Slow synchronous schedule

All shared core roots are blue, s white, and p_0 blue. Each h_j initially has at least two white attachments in the outside tree (the designated gate endpoints), so cannot interfere during the prefix. Each gate g_j has its two designated white neighbors a_(j-1) and the first vertex of the next path (p_j if j<=e, the first vertex of B_0 otherwise), except when the former has just colored. Its extra pivot occurrences lie only in earlier prefix paths Q_i with i<=j-2. It therefore becomes eligible precisely when a_(j-1) colors and has no later white neighbor after its force. Root w is blocked by s,v and the b_i.

Traverse each Q_i from its first vertex through a_i, leaving b_i white: the active path frontier has just one white neighbor, while the finished a_i is blocked by its two white neighbors b_i,s. Each unfinished path and delayed b_i is connected to the white component through s. After a_e colors, the last gate forces the first vertex of B_0.

Now the outside-tree chronology of the [serial gated connector](psd-fixed-time-overlap-agent10.md), Section 6, runs unchanged. Explicitly, traverse B_0 to its terminal, releasing h_1 to force the start of B_1; then traverse B_1 releasing h_2, and so on. Each h_j's extra pivot occurrences in the tree are in branches earlier than the one whose start it will force; h_2's additional first attachment in B_0 is blue before its gate event. Before its gate event it sees the terminal of the preceding branch and the next start, afterwards it sees no further white neighbor. Earlier branch terminals are blocked by v and s, which remain white and adjacent. After the last singleton B_q colors, it forces v. The resulting blue v has exactly one remaining white neighbor s, so s colors next. At that point all e+1 delayed b_i are white isolated vertices, each with a blue neighbor, and color in the following round. No other target is legal before this last round by the preceding exhaustive vertex-type checks. Every round is singleton except the last, giving actual excess exactly e. The graph is connected, and the overlap is k-1.

### Exact minimum cardinality

The outside graph is a forest. Take A=lambda I-adj(G-S) for an integer lambda greater than its maximum degree. This matrix is positive definite, and its inverse is strictly positive within each connected outside component (Neumann series). Let B_s be the column with value one exactly at the s attachments and zero elsewhere. Then u=A^(-1)B_s is strictly positive on every outside vertex because each component meets the support. Every gate and main root has at least two distinct outside attachments. On its attachment support choose weights one except for the last, with the last equal to minus the sum of the other u-values divided by that last u-value. All are nonzero and the column has dot product zero with u. Give w positive weights on its support. The resulting B^T A^(-1) B has zero s-gate and s-main entries, and a positive sw entry. Define all other core edges by its actual off-diagonal support; these edges join vertices blue in both schedules and do not affect either.

The block matrix with A,B,B^T,B^T A^(-1) B is PSD with nullity k and exactly the required off-diagonal graph. For a PSD matrix of graph G, restriction of its kernel to a successful PSD forcing seed is injective: a kernel vector zero on the blue vertices decomposes over the current white components, and the quadratic forms of those component restrictions are nonnegative and sum to zero. Each restriction is therefore in the kernel. A legal force zeros the unique white-neighbor coordinate by the source row of that restriction. Iteration makes the whole vector zero. Thus every PSD forcing seed has size at least k. Both S and T are minimum.

### Order and limiting constant

Write m_0=k-4 and m_i=k-i-3 for 1<=i<=e. The prefix Q_i has F_t(m_i)+2 vertices. The outside tree has

    q+2 + F_(t-1)(q-2) + sum_(j=0)^(q-2) F_(t-1)(j)

vertices. Therefore the exact connected order is

    k + q+2 + F_(t-1)(q-2) + sum_(j=0)^(q-2) F_(t-1)(j)
      + sum_(i=0)^e [F_t(m_i)+2].                        (8)

For fixed e and t, balance and sum-integral comparison yield [(e+1)/t^t+A_t]k^t+O_(t,e)(k^(t-1)). Choosing e=E proves the lower in (1). Formula (8) remains valid when e grows subject to k>=e+5; the earlier sharp linear-excess profile is not superseded in its asymptotic regime.

## Evidence and remaining obligation

[Exact Python diagnostic](../sims/psd_hybrid_fixed_excess_agent10.py), blob ef035e4b905e0cb72c5449bf7fa673468c00aa91; Python 3, NetworkX 3.6.1. Local PASS: 78 hybrid schedules (k=5..12, e<=3, t=2,3,4), 12 exact rational Schur-completion and schedule rechecks, 1,014 family first-entry checks; 8,483 ordered minimum-seed Atlas pairs on connected orders 2..6 and 1,298 Atlas first-entry checks. Tests verify actual synchronous schedules, replacement-pool boundary containment and entry depletion; for t<=2 they also verify the exact per-child bound. Gram checks use exact tree elimination; the analytic argument certifies all parameter values. No Lean formalization is claimed.

The new work is the first-fast-round replacement pool and ordinary first-entry depletion, combined with the fragment budget to improve the upper constant, and the prefix-to-gated-connector hybrid with exact Gram nullity. The earlier delayed-tail and gated-connector constructions and local interval potential are credited above. The exact fixed-excess constant, possible improvement of the upper using joint depletion across original components, and independent review/priority remain open. No original Q5.6 count changes.
