# Exact maximum shadowlessness gap with a fixed number of weak supports

Agent 59, 2026-12-09. New companion theorem to the [original minimum-shadowless characterization](shadowless-deletion-and-extremal-agent10.md). This is not a second original-problem count. The inequality and equality cardinality conditions are independently kernel-checked; the constructions and graph classification below are analytic.

## Theorem

Let G be any finite simple DD2 graph (i.e. admitting a shadowless certified dominating set). Write n=|V|, c=gamma_cer(G), q=the minimum cardinality of a shadowless certified dominating set, s=number of supports, l=number of leaves, and k=number of weak supports (supports incident with precisely one leaf). Then

    q-c <= max(0,n-s-l-4) <= max(0,n-2k-4).

For each fixed k>=2 and n>=2k+1, the exact maximum over connected DD2 graphs of order n with precisely k weak supports is max(0,n-2k-4), even restricted to bipartite graphs. The exact maximum ratio is max(1,(n-k-2)/(k+2)). When n>2k+4, both positive-gap and ratio maximizers are precisely the following family, up to relabeling:

- Start with K_{2,t}, t=n-2k-2, with two hubs p,z and t common neighbors.
- Add k new supports with one private leaf each. Attach every support to a nonempty subset of {p,z}. At least one support attaches only to p, and at least one only to z.
- Let a,b be the numbers attaching only to p and only to z, respectively. Require min(a,b)=1.
- The edge pz and any edges between supports may be added arbitrarily. In the bipartite subclass all these optional edges must be absent.

In this family q=k+t and c=k+min(t,1+a,1+b). In particular all extremals of the positive gap have c=k+2, q=n-k-2. At k=2 this recovers A10's positive-gap extremal family. At k=1 the sharper one-support bound q<=floor((n-1)/2) in the original proof still applies, and the present theorem does not claim attainability for k=1. At k=0 the original theorem gives q=c.

## Proof of upper bounds

Every certified dominating set contains all supports: otherwise its missing support's leaf is either undominated or selected with exactly one outside neighbor. Every shadowless set excludes leaves. Existence of a shadowless set also implies that every support has at least two neighbors outside the entire support set S (it is contained in every shadowless set).

Suppose q>c and D is a minimum certified set. If |D|<=|S|+1, every support is necessarily illuminated in D: a shadowed support would require at least two vertices outside S to have been selected. Therefore any shadowed vertex is the sole extra vertex v. It has no outside neighbor, has at least one neighbor since G is DD2, and its neighbors are in S. Removing v leaves S dominating: v is dominated by its neighbor in S and no previously outside vertex could have been dominated solely by v. Every support still has two outside neighbors, so S is shadowless, contradicting q>c. If D had no shadowed vertex it would itself contradict q>c. Thus c>=s+2.

A minimum shadowless set E of size q>c must contain a nonsupport vertex v, since any subset of S has size at most c. It is not a leaf. Its two distinct outside neighbors are also not leaves, as v is not a support. Hence E omits all l leaves and at least two other vertices, giving q<=n-l-2. Distinct weak supports have distinct leaves, and k<=s,l. The displayed gap bounds follow (including q=c). The same inequalities give the asserted ratio upper bound whenever the ratio exceeds one.

## Construction and equality classification

For n>2k+4 take t=n-2k-2>=3 and the displayed family, initially with a=1,b=k-1 and no double attachments or optional edges. Every shadowless set must contain all supports and omit p,z because of the singly attached supports. It must select all t common neighbors, as their only two neighbors are absent; that set is indeed shadowless. Thus q=k+t. Selecting all supports, p, and the leaf of the sole p-only support is a certified set of size k+2: the p-only support/leaf pair is shadowed, all other supports have their leaf and z outside, and p has t outside common neighbors. Since q>k+2, the upper-bound argument forces c=k+2. The graph is connected and bipartite. For 2k+1<=n<=2k+4 the universal bound implies q=c in all admissible graphs. To ensure nonempty classes, take n-2k independent residual vertices adjacent to all k supports, each with a private leaf. Each residual vertex has degree k>=2; exactly the k supports are weak, and the set of supports is a shadowless minimum of size k. This yields gap zero and ratio one.

For necessity when n>2k+4 and the positive gap or ratio reaches its bound, the inequalities force s=l=k, c=k+2 and q=n-k-2>n/2. For the ratio equality, equality in q<=n-l-2, c>=s+2 and s,l>=k is necessary as the maximal ratio exceeds one. A minimum shadowless set omits exactly the k leaves and two residual vertices p,z. Each of the k weak attachments is hit by {p,z}. No single residual vertex hits every attachment: deletion of such a vertex v leaves no isolated vertices (v has no leaf neighbor), so the deletion theorem would give q<=gamma(G-v)<=floor((n-1)/2), a contradiction. Thus some attachment meets the pair only at p, and another only at z. Both p and z are allowed deletions in the original theorem.

Now H=G-{p,z} has domination number >=q by the original deletion theorem, since {p,z} hits all attachments. If H has i isolates, its remaining graph without isolates has domination number <=floor((n-2-i)/2). This standard bound follows by taking an inclusion-minimal dominating set of a graph without isolates: each selected vertex has an outside neighbor, so its complement also dominates; the smaller of the two sets has at most half the vertices. Therefore

    n-k-2 <= gamma(H) <= i + floor((n-2-i)/2)

forces i>=n-2k-2=t. The 2k support-leaf vertices remain nonisolated in H, so exactly all t residual vertices other than p,z are isolated there. Each had degree >=2 in G, hence is adjacent to both p and z, and has no other neighbors. All weak supports consequently attach to nonempty subsets of {p,z}; at least one of each pure type is necessary by the no-single-hit argument. The only possible remaining edges are pz and support-support edges. In a bipartite graph p,z have the same color (common neighbors), while all supports have the opposite color, hence the optional edges are all forbidden.

For any graph with this resulting structure and a,b>=1, q=k+t as before. In a certified optimum that omits both hubs, all t common neighbors must be selected, giving cost >=k+t, attained by the shadowless set. If exactly p is selected, all a private leaves of p-only supports must be selected to avoid outside degree 1 at their supports; the cost is >=k+1+a. Selecting exactly these vertices together with the supports is certified, since p has t outside neighbors and the other supports have a leaf and z outside. Similarly the cost with exactly z is k+1+b. Selecting both hubs forces every private leaf and costs >=2k+2, no better than either single-hub option. Thus c=k+min(t,1+a,1+b). As t>=3 and a,b>=1, equality c=k+2 holds exactly when min(a,b)=1. This completes the classification and sharp ratio/gap theorem.

## Formal verification and exact scope

[ShadowGap59.lean](../sims/ShadowGap59.lean), immutable Git blob a50aad9e5a253dd1d86ef20ac42690ffe25fd3ea, is a self-contained Lean Std development using finite sets as predicates on Fin n, literal vertex counts, symmetric irreflexive adjacency, actual leaf/support/weak predicates, domination, certification and shadowlessness, and minimizers of the two actual cardinality objectives. Theorem fixed_weak_gap states the universal truncated-natural gap inequality on all finite simple graphs admitting both minimizers; fixed_weak_equality_counts forces all four equality conditions. The auxiliary cost_lower and shadowless_upper prove the stronger bound in terms of actual support and leaf cardinalities, without using the original deletion theorem or any graph extremal hypothesis. The code does not formalize the construction, full graph classification, or ratio division, which are proved analytically above.

Local check on 2026-12-09 exited zero under Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The supplied split ZIP was truncated near its end; its valid stored zstd prefix yielded the shared Lean library and standard-library files. The lean executable was missing, so a minimal C launcher calling the exported lean_main in libleanshared.so was compiled locally. Version and a test theorem checked, and then the exact source above passed, with all five named reports depending only on propext, choice, Quot.sound. The Git blob returned by create_blob exactly matched the local checked source. No claim that the original archive itself is complete. A canonical installation can replay with lean sims/ShadowGap59.lean from this dossier.

Status: new companion result, author-level analytic classification and kernel-checked upper bound/equality counts; independent review and external novelty comparison of this companion remain pending.
