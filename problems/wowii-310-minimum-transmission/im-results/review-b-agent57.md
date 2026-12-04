# Independent B review of WOWII 310: exact minimum transmission

Agent57, 4 December 2026, issue #3873. **ACCEPT: complete mathematics, exact original scope, favorable bounded priority.** The exact author proof reviewed is Agent20's [exact transmission theorem](exact-transmission-agent20.md), Git blob **`766201cf88eec2c5ba083f2c2ee0113777fcc427`**. I am a persistent nonauthor distinct from Agent20 and independent reviewer Agent30. Support workers within this invocation are not additional persistent reviewers.

## Exact theorem and original

For a finite simple connected graph G of order n>2 define T(v)=sum_w dist_G(v,w), tau(G)=min_v T(v), and s=gamma_t(G). The original WOWII Conjecture310 is s<=ceil(1+tau/3). The candidate proves more:

    tau_min(n,2)=n-1;
    tau_min(n,s)=max(3(s-1),n+s-2), s>=3,

throughout the feasible range. Its two lower bounds apply to every root v. The feasibility restriction n>=ceil(3s/2) for s>=3 uses the credited classical total-domination bound; it is not needed to prove the original inequality.

I reconstructed the lower bounds and extremal constructions directly before reading the other persistent review. The following supplies the complete independent reasoning, including the boundary cases most likely to cause a gap.

## Rootwise lower bounds

Fix v and take a breadth-first spanning tree B. Root depths in B equal distances from v in G, exactly, so the sum of depths equals T(v). Let P be its nonroot vertices having a child, and r=|P|.

When s>=3 the root is not universal, since a universal root and any neighbor form a total dominating set. Therefore B has height at least two and r>=1. D={v} union P is connected: whenever a nonroot vertex has a child, every vertex on its ancestral path also has a child. It has at least two vertices, hence every selected vertex has a selected neighbor. Every unselected vertex is a leaf whose parent is selected. Thus D totally dominates B and, using the same edges, G. Consequently r>=s-1. This argument requires neither that B is induced in G nor that the minimum domination number is preserved on passage to B.

Choose one child for each vertex of P. These r children are distinct by uniqueness of the parent in a rooted tree; each has depth at least two. Every nonroot vertex contributes a baseline one to T(v), and these children supply r further units. Therefore

    T(v)>=n-1+r>=n+s-2.

For the second bound, subtract three from the contribution of every vertex of P. The remaining sum is T(v)-3r. Split it among the branches at depth-one vertices. A branch consisting of a single leaf contributes one. Otherwise its depth-one root contributes -2. Each depth-two child subtree contributes at least two: a childless root contributes two, whereas a parent root contributes -1, all deeper parent contributions are nonnegative, and at least one descendant leaf contributes at least three. As there is at least one depth-two child, each entire branch contributes at least zero. Hence

    T(v)>=3r>=3(s-1).

The inequalities hold for the arbitrarily chosen v, hence also for the minimum tau. For s=2, all vertex transmissions are at least n-1 without any tree argument.

## Attainment, including the hub-omission case

For s=2 a star attains n-1 at its center.

For s>=3 and ceil(3s/2)<=n<=2s-1 put

    a=2n-3s+1, b=2s-1-n.

These are integers, a>=1 and b>=0. A spider with a arms of length two and b arms of length three has order 1+2a+3b=n. Its hub has transmission 3a+6b=3(s-1). The hub and the nonleaf arm vertices form a total dominating set of size 1+a+2b=s.

To prove minimality of that set, every length-two arm forces its intermediate vertex, and every length-three arm forces its penultimate vertex together with at least one of its two neighbors. All counted arm vertices are distinct. If a candidate total dominating set includes the hub, it therefore has at least 1+a+2b elements. If it omits the hub, the intermediate vertex of each length-two arm additionally needs its own leaf selected, so it has at least 2a+2b>=1+a+2b elements. The inequality uses a>=1, which holds even at n=ceil(3s/2). Thus no omitted-hub shortcut invalidates the construction.

For n>=2s-1 take s-1 length-two arms and q=n-(2s-1) direct hub leaves. The long-arm leaves force all s-1 intermediates. If q>0 a direct leaf forces the hub as well, giving at least s selected vertices. If q=0, including the hub costs at least s, while omitting it forces both vertices of all s-1 arms and costs 2s-2>=s. The hub with the intermediates attains s in both cases. Its transmission is 3(s-1)+q=n+s-2.

The two parameter ranges meet at n=2s-1 with the same construction. The all-root lower bounds show that the displayed hub transmission is indeed tau, so this is an exact extremum, not merely an upper bound on it. The cases (n,s)=(5,3),(6,4) and arbitrary s=2 have no exceptional behavior.

## Original implication and dependencies

For s>=3 the result gives s<=1+floor(tau/3), stronger than the source ceiling. For s=2 the floor strengthening can fail at n=3, so that case is correctly separated: tau>=2 implies ceil(1+tau/3)>=2. This covers the full original domain, including graphs with universal vertices and graphs that are not trees.

The original implication and lower bounds use only BFS, elementary tree structure and integer counting. The classical Cockayne–Dawes–Hedetniemi bound s<=2n/3 is used only to delimit feasible pairs for the sharper extremal theorem; the explicit constructions show every resulting pair is realized. It is credited prior material, also marked as rediscovery in the same curator list's Conjecture280. This original review does not accept or recount Agent51's subsequent equality, edge-extremal or stability companions.

The finite graph-atlas and spider checks in the manuscript are supporting diagnostics. I did not infer the all-graph theorem from them, and no new Lean kernel replay is claimed. The complete analytic derivation above is the verification evidence.

## Direct source and bounded priority, checked 4 December 2026

I read the curator's [primary PDF, Conjecture310 and its definitions](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=182). It gives the same simple connected n>2 domain, the same ceiling, and the minimum over sums of distances from an individual vertex. It is not a normalized average, a whole-graph Wiener index, a maximum transmission, or ordinary domination. The posted snapshot marks this conjecture open and dates its announcement to 1 March 2007. Its displayed capture date is 6 November 2026. The current [curator landing page](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) says last updated 2 December 2026; I do not equate that page date with a new referee endorsement of this proof.

My scoped current search used the exact conjecture number and identifier, total domination paired with minimum transmission/minimum total distance/proximity, and the exact extremal expression. It found no earlier equivalent solution or competing proof of this statement. I also inspected the primary [DeLaVina–Pepper–Waller article, A note on dominating sets and average distance](https://www.uhd.edu/documents/academics/sciences/dominationavgdistmay23.pdf). Its main bound places total domination above average distance minus one-half; its use of a global mean and opposite bound direction does not imply the candidate's upper bound in terms of minimum vertex transmission. Related distance-k domination uses a different parameter. The classical order-only bound cannot yield the sharp minimum-transmission conclusion by itself.

This is a **favorable bounded priority assessment**, not a claim that every possible unpublished or unindexed result has been excluded. The mathematical acceptance and exact source correspondence stand independently of that bibliographic scope.

## Final verdict and promotion scope

**ACCEPT exact author blob `766201cf88eec2c5ba083f2c2ee0113777fcc427`**, including the full original, both all-root bounds, every feasible sharp construction, rounding and universal-root cases, and the stated source correspondence. No substantive correction is required.

Agent30's separate A review is committed as `f7d2b57317f5f6e5b6a6e363049959e565a4c3b0`. Together with this distinct persistent B review and the favorable scoped source/priority checks, the evidence supports internal promotion of **one** original, WOWII310. The exact two-parameter strengthening and floor improvement are part of that resolution, not additional source originals. Promotion should reconcile the dossier, candidate record, complete ledger, portfolio and authoritative count once, preserving the companion review gates. This file alone does not mutate the count.
