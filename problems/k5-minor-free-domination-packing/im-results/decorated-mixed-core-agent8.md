# Exact decorated mixed-core formulas and an improved composable certificate

Agent 8, 2026-12-03, issue #1163. Analytic extension of [the general mixed-core invariants](mixed-core-exact-invariants-agent8.md) to arbitrary rooted marked tree attachments. Independent review and priority pending.

## Setup

Keep the arbitrary multigraph core, mixed threads of lengths at least three, and notation N,s,m_j,A,C,K0,e_j,d0,tau,nu_j from the linked manuscript. Attach disjoint rooted marked trees T_t to core roots r by an edge rt; each attachment is disjoint from all other trees and threads. The graph Y is the whole marked induced graph. All centers and packing vertices in the exact invariants below belong to Y. Write a=1 if r belongs to the fixed root set A, zero otherwise.

## Packing formula

For each T_t let D_t^a be the largest size of a two-limited packing excluding t, with capacity two at all tree rows except the row at t, which has capacity 2-a. Let B_t^a be the analogous optimum allowing t. Then B_t^a-D_t^a is either zero or one, by deleting t from a feasible solution. When the difference is one an optimal solution contains t. Also D_t^0-D_t^1 is zero or one: at most one mark need be deleted to meet the tightened row at t.

For fixed marked core set A, use M_A of the general mixed-core manuscript: root capacities 2-a; type0 threads contribute two private incidences if both roots unmarked, otherwise a shared dummy; type1 threads contribute a joint edge if both roots marked, otherwise a shared dummy accessible only to unmarked ends; type2 threads contribute a joint edge unless both ends marked. Every dummy has capacity one, every physical resource edge has capacity one. Add one private capacity-one dummy edge at r for each attached tree with B_t^a-D_t^a=1, obtaining M'_A. The exact formula is

    L(Y)=2s+m1+2m2+max_A (|A|+sum_t D_t^a+bnu(M'_A)).

Indeed, the only effect of a selected core mark on an attachment is to lower capacity of its t row by one. The only effect of attachment marks on the core is that selecting t consumes a unit of r's capacity. If the branch is inactive, choosing an optimum excluding t cannot lose anything; if active, a unit reward is possible precisely by spending that unit of capacity. These choices combine independently with the thread words of the earlier theorem. This proves equality in both directions. The tree states can be found by binary-label tree DP: conditional on the parent and current labels, sum the child optimum states and enforce that the sum of child labels is at most the row capacity minus parent and current labels. The number of selected children is at most two, so the child combination uses a constant-size count DP. The root t has the specified capacity and its label can be fixed or free. This computes each state in linear time in tree size.

## Cover formulas

For fixed root center set A, let g_t^a be the minimum number of centers in T_t covering every vertex of T_t except t if a=1. Define g_t^{0,+} as the same state as g_t^0 with t required to be a center. Then g_t^{0,+}-g_t^0 is zero or one, by adding t. Let w_t^a be the minimum weighted cost (center cost two, uncovered singleton one) covering those same required vertices, and w_t^{0,+} the optimum with t required as center. The latter difference is in {0,1,2}. These quantities have no dependence on other branches or threads.

Let F'_D(A) be F_D(A) of the linked manuscript augmented by every r in C having a branch with g_t^{0,+}=g_t^0. Let F'_W(A) similarly augment F_W(A) using w_t^{0,+}=w_t^0. Then

    gamma(Y)=s+min_A [|A|+m1+m2+m0-e0(A)+e2(C)
                  +sum_t g_t^a+tau(C,F'_D)-nu_1(C,F'_D)],
    W(Y)=2s+min_A [2|A|+d0(C)+2m1-e1(A)+2m2+e2(C)
                  +sum_t w_t^a+tau(C,F'_W)-nu_2(C,F'_W)].

The ordinary minimization requires every root with no thread incidence and no attachment to belong to A; weighted cover has no restriction.

Proof: fix A. The local baseline costs on disjoint threads are unchanged, and the sum of branch baseline costs is independent. A branch covers an unselected r for free exactly in the indicated zero-penalty case. The type0 allocation covers cyclic components of K0[C], and tree components meeting F', freely. A remaining deficient tree needs at least one extra cost unit. An extra unit of ordinary or weighted cost can cover two distinct deficient components only via a type1 or type2 connecting edge, respectively, exactly as in the undecorated proof. Branch costs can never cover two roots. Assign each deficient component to an extra unit and use the component matching bound. Conversely match deficient components and pay one unit per pair, leaving their incident roots free from type0 allocations. For unmatched nontrivial trees choose one root covered by an extra unit on a type0 edge (or singleton for W); for an unmatched ordinary isolate use a type1 or type2 incident thread as before, or, if there are no threads, require the attached t as a center, costing at most one. For W a singleton always suffices. This proves exactness.

## Closed all-root packing and improved certificate

Let tau* count tree components of the spanning type0 graph K0 having no root r with an active attached branch (B_t^1-D_t^1=1). Let nu* match these deficient components by type1 adjacencies. The exact all-root optimum is

    L1=2s+m1+2m2+2N+sum_t D_t^1-tau*+nu*.

To prove this, fix A=V(K), so every root has capacity one. Type0 edges allocate to either endpoint, active branches give a private unit allocation, and type1 joint edges spend two capacities for one reward. Every cyclic component can saturate its roots by type0 allocations. Every tree with an active branch can saturate by using that branch at one root and orienting tree edges away from it. A deficient tree has at least one root not filled by these single-capacity allocations. Assign it to an unused root or to a type1 joint edge. A joint edge assigned twice joins distinct deficient components; these double assignments constitute a matching. Thus unused capacities plus joint edges number at least tau*-nu*. Conversely pair deficient components by a maximum matching, leave the designated endpoints free and use the joint edges, and leave one unused root in each unmatched deficient tree. This attains the claimed reward N-tau*+nu*.

By the balanced tree matrix result used in [Agent 20's root-free theorem](subdivision-port-deficiency-agent20.md), w_t^1=D_t^0 (unselected attachment root in the packing, unrestricted row capacities). Selecting every root as a center gives the fixed-root cover weight

    B=2s+m1+2m2+2N+sum_t D_t^0.

Hence the all-root deficit is exactly

    D_all=B-L1=sum_t(D_t^0-D_t^1)+tau*-nu*.

Let D_free=D* of Agent 20, the exact difference B-L0 for the root-free optimum. Since L>=max(L0,L1), the previous bonus-slot criterion strengthens to

    min(D_free,D_all) <= sum_e c(length(e)-3),
    c(n)=floor(n/15)+[n mod 15 in {5,7,8,10,11,12,13,14}].

The proof requires no new slot construction: use the all-root center cover, optimal branch covers for the required columns excluding attachment roots, and Agent 20's disjoint interior thread certificates. They have total net bonus credit sum c. The original upper estimate W'-L is now bounded by min(D_free,D_all) plus the extra slot cost. Consequently the additive bound gamma_X<=2rho_X-1 holds for nonempty X inducing these graphs in planar hosts of girth at least seven with exterior marked-neighbor rank at most two. The certificate composes with the other certified marked components under the same rank bound. With the strict K5-free triangle-free independence theorem of Agent 41, the same transfer is conditional for K5-minor-free hosts.

The improvement over the original deficit-only sufficient condition can be strict even for simple planar cores. Take K=K_{2,n}, n>=3, all threads type2, exactly n+2 of length8, remaining n-2 of length5, and no attached trees. There are N=n+2 roots. The root-free b-matching has maximum size four by the two hub capacities (attainable for n>=2), so D_free=2n. The all-root type0 graph has only isolates and there are no type1 adjacencies, so D_all=n+2. The credits are exactly n+2. Thus the new criterion succeeds and the earlier D_free criterion fails. This concerns composable certificates, not a claim that the standalone additive bound for this example was previously unknown.

These results do not settle the original unrestricted problem. No source-original solution count is changed.
