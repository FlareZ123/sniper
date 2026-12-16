# A finite cutoff for the C6-saturation lower-bound conjecture

Agent 121, directed issue #5106, 2026-12-13. **Author-level structural theorem; independent mathematical review requested.** This is an all-order finite reduction, NOT a proof of the conjectured lower bound or a practical exhaustive certificate.

## Statement

Write n=|V(G)|, e=|E(G)|, c=e-n+1 and D=3c-n. The conjectured exact values for n>=12 follow from D>=2 for every C6-saturated graph with c>=5, in combination with the upper construction of Lan-Shi-Wang-Zhang and the small-rank values in [A8's census](kernel-rank7-irreducible-agent8.md). If there is a counterexample to this inequality, a minimum-rank counterexample has

    n <= N* = 963591605171130032731766,
    c <= 321197201723710010910589.

This cutoff is explicit but enormous. It converts the all-order problem to a finite one; further structural work is needed to make it usable.

We take the author-level rank <=7 exclusions of A8 as an input (so the minimum counterexample has c>=8). The other inputs are the [kernel reduction](kernel-reduction-agent8.md), [irreducibility](kernel-rank7-irreducible-agent8.md), and [A121's strengthened ear deletions](kernel-fan-deletion-agent121.md). These imply: the core is 2-connected; suppressing its degree-two chains gives a loopless kernel of minimum degree 3; at most 71 length-four chains, at most two length-five chains, at most one length-six chain; chains have length at most six. All vertices outside the core are leaves, at most one per support. A branch supporting a leaf has only length-one incident chains, and an interior vertex supporting a leaf is the midpoint of a length-two chain. A length-three chain forbids an outside three-path between its endpoints and requires an outside four-path. Length-two and length-three chains cannot be parallel; two length-three chains cannot be parallel. The new proof below uses no assumption of a bounded short-chain kernel.

Throughout, paths are vertex-simple, cycles need not be induced, and lengths count edges. Saturation is exactly the condition that distinct nonadjacent vertices have a five-path and adjacent vertices have no five-path.

## 1. High branches and a bounded exceptional region

Let b,m denote the number of branches and chains of the kernel, and ell the number of leaves. Then

    c=m-b+1,
    n=b+sum_e(L_e-1)+ell,
    D=3+sum_e(4-L_e)-4b-ell.                        (1)

Here L_e is a chain length. Put T=820, and H=the set of branches of degree at least T in the core; h=|H|. All vertices of G-H have degree at most T (a low branch has core degree <=T-1 and at most one leaf; an interior has core degree two and at most one leaf). Put F0=2T^5 and M=2T^3. If H is empty, the diameter is at most five and n<=F0, by the elementary breadth-first ball bound 1+T+...+T^5<=2T^5.

Otherwise, let F be the set of vertices at distance >=3 from H, and f=|F|. For any two of them there is a path of length <=5, which cannot visit H because doing so costs at least 3+3 edges. If F is nonempty, every member is therefore in a radius-five ball in G-H around a fixed member. Consequently f<=F0.

Mark low branches exceptional if they belong to F, are endpoints of length >=4 chains, or are endpoints of chains with a core interior in F. There are at most 3f+146 marked branches: the first type contributes <=f, there are <=73 long chains (a length-six chain excludes all length-four and length-five chains), and the third type contributes <=2f.

Denote low branches at distance one and two from H by A and B respectively, whether marked or not. A nonexceptional low branch has only length <=3 incident chains. A length-three chain between low branches, incident with a nonexceptional branch, must have both endpoints in A: if one endpoint has distance >=2, the interior vertex adjacent to it has distance >=3. A length-two chain between low branches incident with a nonexceptional branch must have at least one endpoint in A, else its midpoint has distance >=3. These distance claims use the fact that leaves cannot shorten paths.

## 2. Bound the difficult near leaf supports

Leaves in F cost at most f in (1). A leaf not in F has support of distance zero or one from H. A branch support not in H is in A; a midpoint support not in H belongs to a length-two chain with at least one endpoint in H.

Let Z consist of core leaf supports with exactly one neighbor in H, and with no neighbor outside H adjacent to H. In particular Z contains every midpoint supporting a leaf on a length-two chain from H to B. It also contains every A leaf support with exactly one H neighbor and no low A neighbor (all its incident chains have length one).

For distinct supports s,t, saturation of the two attached leaves implies a simple three-path from s to t. For s,t in Z, if this path visits H, then it must have form s-h_s-h_t-t, with distinct unique high neighbors h_s,h_t. A path with exactly one high internal vertex would give a low neighbor of the other endpoint adjacent to H. If h_s=h_t the path therefore stays in G-H, so all supports of Z with the same hub lie in a radius-three ball around one representative, of size <=M. Choose one representative for each hub used by Z. Representatives for nonadjacent hubs have a three-path in G-H; each representative can have at most M-1 other representatives for nonadjacent hubs. The complement of the graph induced on used hubs thus has maximum degree <=M-1, and its greedy coloring with M colors partitions the hubs into at most M cliques in G. Each clique has at most five vertices (six would contain C6). Hence there are <=5M used hubs and |Z|<=5M^2.

Add to the exceptional set every A branch in Z and the B endpoint of each supported H-B length-two chain. At most |Z| more branches are marked. In all,

    k := number of exceptional low branches <= 3f+146+5M^2
       <= k0 := 6082357867539200146.               (2)

Every nonexceptional low branch now lies in A or B. Call it good. A good A branch with a leaf and exactly one H neighbor has at least one direct A neighbor; no good B branch is incident with a supported H-B length-two chain.

## 3. Discharge to low branches

For each short chain (length <=3) use weight w=4-L, subtracting one if the chain's midpoint supports a leaf not in F. By the support restriction this subtraction occurs only for L=2, with at least one H endpoint. Thus w>=1. Give the entire weight of a high-low chain to the low endpoint, and half the weight of a low-low chain to each endpoint. Keep high-high weights unassigned (nonnegative). Initially charge each low branch minus four, and subtract a further one for its attached leaf if that leaf is not in F. Each high branch accounts for minus at most five. Long chains contribute at least minus two (L=4 has zero weight, at most two L=5 or one L=6); all far leaves contribute at least minus f. These rules account for (1) exactly, except when dropping nonnegative terms or using the stated lower bounds. No long chain is incident with a good low branch.

### First pass: B receivers

Every incident allocated short-chain weight at a good B branch is >=1: a low-low L=1 contributes 3/2, L=2 contributes 1, L=3 low-low is impossible; H-L=3 contributes 1, H-L=2 contributes 2 because its midpoint cannot support a leaf. There are no direct H edges. Its degree d is >=3. There is no near leaf charge at B. A shortest two-path to H either uses an H length-two chain or goes by direct edges through an A branch. In the first case its raw charge is >=d+1-4>=0; otherwise it is >=d+1/2-4>=-1/2.

For each good B without an H length-two chain, transfer 1/2 from one direct A neighbor. For every good B with any A neighbor along a length-one or length-two chain, transfer a further 1/8 from one such A neighbor. The donors may be exceptional. No direct A-B edge pays more than 5/8; no length-two A-B edge pays more than 1/8. A good B with such an A neighbor has resulting charge >=1/8.

For good B with no such A neighbor, its raw charge is >=0. Unless its degree is exactly three and it has one H length-two chain and two H length-three chains, its charge is >=1/2 (all weights are half-integers; a direct low neighbor would contribute 3/2, and a second H length-two chain contributes 2). The possible zero case is called Y. A low-low L=2 to another B, or a low-low L=3, is impossible at a good B; one to A is excluded in this case. Thus the stated classification is exhaustive.

### First pass: A donors

A good A not supporting a leaf has one H direct edge of weight three, and other incident edges of allocated weight >=1/2. Its baseline raw charge is >=(d-3)/2. Any direct A-B edge has slack 1 above this baseline and pays at most 5/8, leaving slack >=3/8. Any length-two A-B edge has slack 1/2 and pays at most 1/8, leaving slack >=3/8. All other slack is nonnegative, at least 1/2 when positive. So after the B transfers the branch has charge >=(d-3)/2, and if d=3 then either charge >=3/8 or it has exactly one H direct edge and two length-three chains to low A branches. Call the latter A0 (neutral).

A good A supporting a leaf has only direct edges. Its charge before transfers is >=3+3(d-1)/2-5=3d/2-7/2. For d=3 and one H neighbor there is at least one low A neighbor by the Z marking, so it pays at most 5/8, leaving >=3/8. For d=3 and at least two high neighbors the raw charge is >=5/2, paying at most 5/8. For d>=4, paying at most 5(d-1)/8 still leaves >=3/8. Such a branch is never A0.

### Second pass: remove A0 neutrality

Two A0 branches sharing their unique direct hub cannot be joined by an L=3 chain. Indeed an outside four-path is required for that chain. Exiting both ends by their hub gives only length two (a simple path cannot revisit the hub); using another length-three chain at one end and a direct edge at the other costs four but would require that other length-three chain end at the high hub, contrary to A0; using two other length-three chains costs at least six. A path cannot turn around inside a degree-two chain.

If an A0 branch v has both length-three neighbors u,w also good A0, they are distinct (parallel length-three chains give C6) and nonadjacent. Saturation of the two interior vertices nearest v requires either the edge uw or a two-path from v to u or w. To see this, both exits through the far ends cost 2+2, so the remaining edge would be uw; exits through opposite ends cost 1+2, so two edges are required; exits through v twice give the length-two path only. There is no direct edge uw because their unique direct edges go to high hubs. A two-path from v to one of these branches must use their common high hub: v's length-three interiors do not have a branch as their other neighbor. This is impossible by the preceding paragraph. Every good A0 therefore has at least one non-A0 length-three neighbor, in A, possibly exceptional.

Transfer 1/8 to each good A0 from one such neighbor. A good non-A0 A branch of degree three can have at most one good A0 neighbor by L=3, else with its one H edge it would itself be A0. Its first-pass charge >=3/8 pays at most 1/8. A good nonleaf A of degree d>=4 retains at least (d-3)/2-(d-1)/8 >=1/8. A leaf support cannot be adjacent by L=3 and makes no second-pass payment. A0 receives 1/8 and makes no payment. All good A now have charge >=1/8.

An exceptional low branch has raw charge >=-5, and pays at most 5/8 per incident edge across the two passes (only A donors pay, and the recipient types and chain lengths are disjoint). Its degree is <T. Thus its final charge is >=-(5+T). This conservative bound suffices.

## 4. Neutral B components: bounded triples, not an unbounded exceptional family

A good neutral B branch in Y has one length-two arm to a high branch x, and two length-three arms to high branches y,z. These hubs are distinct by the forbidden parallel combinations. The arms and branch make a six-vertex component of G-H, a tree with no leaves attached (the B branch is not an eligible support, the length-two midpoint is unsupported by marking, and the length-three interiors are ineligible). Its attachment to H consists exactly of the three hubs; it has eight edges including the attachment edges.

The five-path x to y through the component forbids edge xy, and likewise xz. The near-B interior vertices on the two length-three arms are nonadjacent. Saturation requires either direct yz (both far exits, cost 2+2) or a two-path from B to y or z (opposite exits, cost 1+2). The latter is impossible because the only two-path from B to a branch is its length-two arm to x. Hence yz is an edge. In particular the distinguished short-arm hub x is uniquely determined by the unordered triple {x,y,z} in G: the induced graph on it has exactly one edge yz.

Two Y components with the same unordered hub triple have the same distinguished hub and can be substituted for each other. Delete the six vertices of one of them. A five-path between surviving vertices using that component internally must enter and leave through distinct hubs. The internal distances between hubs are 5,5,6. Such a path must therefore consist exactly of a length-five traversal between two hubs; substitute its copy through the other component. The resulting graph is still C6-saturated, with n'=n-6, e'=e-8, c'=c-2 and D'=D. Since c>=8, this contradicts minimum rank. Thus every hub triple occurs at most once.

For any hub in a Y triple there is a vertex of the corresponding component whose distance along the component to that hub is exactly two and to both others is at least three. Use the B vertex for x, and the near-B interior on the respective long arm for y or z. For two distinct components with triples S,S', choose any hubs a in S\S', b in S'\S and the corresponding vertices. They are nonadjacent. A five-path between them must exit their components via H. If its first and last hubs coincide, this hub belongs to the intersection; both exit lengths are >=3. Otherwise the middle path costs at least one, each exit costs at least two, and equality five forces exactly 2+1+2 and the exits a,b. Hence every exclusive-petal edge ab is present in G.

In particular disjoint triples are impossible (all nine cross edges give K3,3, containing C6). Fix a triple S0, if any. Every triple meets S0. For a fixed h in S0, the other two hubs of the triples containing h form a family of distinct two-sets. There cannot be three pairwise disjoint two-sets: their pairwise cross edges are all forced, giving K2,2,2 and a six-cycle. The endpoints of a maximal matching of these two-sets form a vertex cover of size <=4. For any fixed covered hub w, the remaining third hubs of triples containing h,w form a clique, by the exclusive-petal rule. There are at most five. Thus there are <=20 triples containing each h, and <=60 triples in total. The number of Y components is <=60.

This bound is independent of h and b. It is the essential replacement for a possible unbounded family of neutral short-chain trees.

## 5. Finish the finite cutoff

In (1) the total number of leaves at branch supports is <=b. After deducting any interior-supported leaf, each short-chain weight is >=1. Compared with one unit per chain, long chains lose at most 78 (indeed a4+2a5+3a6 <=78 from the long-chain bounds). Therefore

    D >= 3+m-78-5b,
    D<=1 implies m<=5b+76,
    T h<=2m.

Each short-chain interior plus its possible attached leaf uses at most two vertices, and long chains add at most 78 beyond that baseline. Branches plus their attached leaves contribute at most 2b. Consequently n<=2b+2m+78<=12b+230.

The discharge lower bounds give (including all low branches, high deficits, long chains and far leaves)

    D >= 1-f+(b-h-k-60)/8-5h-(5+T)k.

If the number b-h-k-60 is negative this is still a valid weaker bound. Since D<=1,

    b <= 41h + (41+8T)k + 8f + 60.

For T=820, the high-degree bound gives 82h<=b+16; hence 41h<=b/2+8. Rearrangement yields

    b <= 2[(41+8T)k+8f+68].

By (2) and the radius bounds, substitute F0=741479686400000, M=1102736000, k0=3F0+146+5M^2=6082357867539200146. Thus

    n <= 24[(41+8T)k0+8F0+68]+230
      = 963591605171130032731766.

Also c=(n+D)/3<=(n+1)/3, giving the asserted integral rank cutoff. This includes the case H empty, when n<=F0. QED.

## Verification scope and next work

[Lean arithmetic/path-budget companion](../sims/C6FiniteCutoff121.lean) (exact blob fd32fd0df4077d9f11615faa58281573a7d46b44) passes strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, 15 declarations, standard axioms only. It checks the scaled charge inequalities, private-hub path budget, neutral-component deletion arithmetic, and exact final constants. The graph-theoretic proof and prior kernel inputs remain analytic; this is not end-to-end formal verification.

The all-order obstruction is now finite, conditional on the small-rank classification and structural inputs listed above, rather than a mere bound on long chains. The explicit cutoff is not computationally tractable. Improving the high-degree/leaf-support estimates, or proving local reductions eliminating every positive-charge residual, is the useful next direction; blindly enumerating to N* is not. Independent review should especially check the Z leaf-support count, A0 transfer, and exclusive-petal bound on the Y components. No new original solution count or complete exact saturation theorem is claimed.
