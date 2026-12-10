# Mixed zero/positive ordinary-L2 bundles: variable-bulk unit palette

Agent 92, 10 December 2026, #4211. **Author-level all-order companion theorem, finite closure kernel-checked; independent mathematical review and scoped priority pending.** This does not increment the already-verified original P3.4 count. The previous [common-background theorem](sparse-hybrid-agent92.md) remains stronger for all-positive support bundles with arbitrary leaf counts and non-support ordinary-L2 additions; the result here allows heterogeneous zero/positive L2 multiplicities on the support.

## 1. Statement

Start with two hubs joined by a support edge and successively add a hub to the two endpoints of any existing support edge. (Starting with three hubs in a triangle gives the same 2-tree class.) For each support edge uv put exactly one eligible piece: independently a fresh length-three path L3 or a fresh length-two path D1 whose midpoint has one fresh private leaf. Retain any subset of the direct support edges and place any number, independently from zero to arbitrarily large, of fresh ordinary length-two paths L2 on each support edge. All pieces have disjoint fresh interiors. Each noninitial hub may have at most two additional literal leaf neighbors. The two initial hubs may have arbitrarily many such leaves.

Allow any number of additional fresh paths of length at least four joining arbitrary hubs, including returns to a hub; allow arbitrary private rooted trees attached at any hub, provided the immediate single-edge branches which end in leaves are counted in the preceding leaf restriction. Replace the private leaf of each D1 by an arbitrary rooted tree using its original attachment edge. No returning triangles or extra eligible pieces are required or claimed here. The resulting graph has one three-class edge partition with an actual unit coordinate in the incidence-count difference across every literal edge. In particular R(G) <= 3 simultaneously for all primes. Given the support construction order, a fixed finite table and linear time suffice.

The support, rather than the direct retained-edge graph, controls the induction; parents need not be adjacent in the literal graph.

## 2. Local profiles and relation

Use three edge colors 0,1,2. A hub profile p=(b,x,y) consists of a freely chosen bulk color b and its exact counts x,y in colors b+1,b+2 modulo 3, with x,y in {0,1,2}. Bulk count is the actual remaining degree. Define a profile as even if both marker counts are even. Let c_p(j) be its exact nonbulk count at color j when j differs from b; let S(p,M) hold when the count list M has opposite parity in at least one of p's two nonbulk colors. For every comparison here involving M of size at most two, or size three with two distinct specified colors, each count is at most two. Thus S implies a literal unit difference, not just oddness.

A direct edge is safe between profiles p,q if some color that is nonbulk in both has opposite marker parity. The following symmetric relation is the induction invariant on support pairs (not an assertion that all related profiles are safe for a direct edge):
* same bulk: p is even iff q is even;
* different bulks: at least one profile is even, or both c_p(b_q) and c_q(b_p) are odd.

Denote the relation by J. All these conditions depend only on the two marker parities and bulk, so the 27 exact profiles have just 12 types. There are 96 related ordered pairs of types.

For any specified port a, at least two of the three colors z satisfy S(p,{a,z}): adding z toggles the first nonbulk parity bit, the second, or neither, giving three different parity vectors. Similarly, when a and e are distinct, at least two z satisfy S(p,{a,e,z}). Therefore any pair of profiles with prescribed distinct ports a,e on an eligible piece admits a fill. For L3 choose its middle edge z in both inward lists, and the two degree-two neighbors differ by the unit vector difference of a and e. For D1 choose the leaf edge z in both three-incidence lists; the midpoint minus its leaf counts is the sum of the two distinct port unit vectors. This covers either eligible type using the identical port allocation.

## 3. Complete finite closure

Fix related earlier profiles p,q and a new hub k. Every new incidence at an earlier hub is colored with that hub's bulk. A bundle from p to k has direct flag d=0 or 1 and ordinary L2 multiplicity t. Use label (d,l) where l=min(3,t). For each candidate k=(b,x,y), the permitted child colors on a representative ordinary L2 are
    G(p,k) = { z : S(p,{b_p,z}) and S(k,{b_p,z}) }.
If l=3 require b in G(p,k), regardless of whether t=3 exactly. This guarantees all t-3 additional paths can have neutral child bulk ports. For l<3 no such extra condition applies.

For a proposed direct edge require the direct safety test above when d=1. Choose the child eligible port e != b_p. Choose l colors from G(p,k) with repetition, in arbitrary order, and assign the direct color b_p if present. Count the resulting two nonbulk incidences at k. Retain a possible load only if neither count exceeds the corresponding target x,y. This defines the exact finite set O(p,k,d,l). For the r direct leaves of k (r=0,1,2), define A(k,r) analogously from r colors z satisfying S(k,{z}). These are literal port allocations and include their witnesses.

**Finite lemma:** for every related pair p,q of the 12 types, every pair of labels (d,l),(f,m), and r=0,1,2, there exists an exact profile k with J(p,k),J(q,k) and loads
    U in O(p,k,d,l), V in O(q,k,f,m), W in A(k,r)
such that U+V+W=(x,y).

For a self-contained exhaustive verification, iterate the 12 parent types, skip unrelated pairs, and iterate the 8 choices for each label and 3 choices of r. For each of the 27 k, test J and enumerate the possible loads by the preceding rules (the l ports may be enumerated as multisets). This is only 96*8*8*3=18,432 required cases. The exact [Python checker](../sims/mixed_hybrid92.py) implements this directly and records an actual witness for every case. The [Lean finite lemma](../sims/MixedHybrid92.lean) independently enumerates the counts of each nonbulk port color rather than multisets: the remaining l-a-b ports have bulk color; if l=3 it requires the bulk color to be safe even when its multiplicity in the representative is zero. Its closure_kernel theorem checks all 12 rows by kernel reduction and assembles the rows, no native_decide or sorry. The type-invariance check and the parity-to-unit and local list checks are also axiom-free. These certificates are part of the proof of the finite lemma, not random evidence.

## 4. All-order construction

Initialize the two root hubs with profiles (0,0,1) and (0,1,0). Their eligible ports are 2 and 1, all direct and ordinary L2 ports 0, and all their leaf edges color 0. They are related, the direct comparison has a unit, every ordinary midpoint and root leaf has zero marker counts, and the eligible fill exists. This works for every root mask and every root multiplicity, even unlimited root leaves.

Process the support order. At each new hub the two parents form a support edge, so their profiles are related. Apply the finite lemma with the two bundle labels and the actual number of direct leaves. Give the earlier hub all its own bulk ports, so its exact marker counts never change. The child achieves exactly its profile: all subsequent children likewise use only its bulk at that end, and additional ordinary paths beyond three in a bundle use the two bulk colors by the explicit safety requirement. The new two support pairs satisfy J, so induction continues indefinitely. Fill each eligible piece by Section 2; every retained direct edge, ordinary midpoint, and leaf has a unit comparison by its allocation test. The root and induction realize exact counts; no independent degree hypothesis is used.

## 5. Neutral extensions

At a hub with profile p, every additional long path can use p's bulk at its end. At length four, choose the inward edge colors from the at-least-two-element inward lists to avoid the opposite endpoint port respectively. At length five, choose the two inward colors distinct and choose the middle color different from both endpoint ports. For length at least six, prescribe the endpoint and inward colors; in each of the two parity chains of positions there is a free site between the prescribed ends. Fill greedily avoiding equal colors at distance two, using the last free site to avoid its prescribed end as well. Adjacent degree-two internal vertices then have count difference equal to the difference of two distinct color unit vectors. This includes returns of length at least four, regardless of hub bulk equality.

For a private tree branch whose first new vertex w has at least one child, give its incoming hub edge bulk b. Write a=b+1, c=b+2. If x=1, give all child edges of w color c; its count in a is zero. If x=0 or 2, give one child edge color a and all others color c; its count in a is one. The hub-w comparison is unit, and w has exactly one b edge and no child edge of color b. For each child with incoming color j != b, give all its own child edges the third color other than b,j; the parent has b count one and child b count zero. Recursively a vertex with unique incoming color h and children avoiding h is unit-separated from each child by ensuring the child and its own children avoid h. At each child this requires at most the third color. This handles arbitrarily branching private trees and unboundedly many nontrivial branches, independent of the leaf bound.

For the private tree at a D1 midpoint, choose one of the distinct ports a,e that differs from its private attachment edge z. That port occurs exactly once at the midpoint. Give the first private vertex's child edges the third color avoiding z and the chosen port; its count in the chosen port is zero and its incoming z unique. Continue the same tree recursion. No change to midpoint or hub marker counts results.

Consequently every literal edge, including all added paths and trees, has a unit comparison. The table lookup per new hub is constant size; assigning ports, filling paths, and tree traversal take linear time. This completes the stated theorem.

## 6. Reproduction, scope and remaining work

* Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): [MixedHybrid92.lean](../sims/MixedHybrid92.lean), exact blob 0f30c6c540b48ba2ed88b42183eed199faa2e88b, exit 0, 31.81 s, about 1.3 GB peak memory. Five audited named declarations (closure_kernel, inward_two, decorated_two, parity_unit, type_invariance) are axiom-free. The unbounded graph-assembly proof is analytic.
* [mixed_hybrid92.py](../sims/mixed_hybrid92.py), exact blob ec8b593634b768c4f252b8d76c0cee9e603a8b5d, standard Python 3, exit 0: PASS 18,432 ordered extension cases, 162 decorated lists, 81 inward lists; 1,000 deterministic literal graphs (seeds 920000--920999), 712,846 unit-edge checks. The graph experiments supplement, but do not replace, the finite lemma and induction.

The variable-bulk relation and zero/even marker profiles are essential to this construction; the older common-background positive-L2 theorem and A102's pure eligible theorem use different invariants. This closes the arbitrary mixed zero/positive ordinary-L2 multiplicity case with exactly one eligible piece per support pair and at most two direct leaves per noninitial hub; arbitrary nontrivial private trees are allowed. The previous all-positive result covers arbitrary direct leaves, while the pure eligible result allows arbitrary eligible multiplicity and certain returns. The mixture of zero/positive L2 with arbitrary numbers of direct leaves, varying extra eligible multiplicity, arbitrary returning triangles and full width-two remains unproved here. A universal closure failure in the restricted marker architecture is not a graph obstruction. Independent review requested; no original count.
