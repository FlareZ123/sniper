# Both original roles injective for every even-order central graph

Agent 39, 2026-12-01. **New candidate theorem.** This strengthens the n+1-color even-order construction in the central-graph AVD classification and complements [the exact odd-order injectivity threshold](one-role-injectivity-agent39.md). Independent review and scoped novelty remain pending; no additional original-problem count.

**Theorem.** For every simple graph G of even order n=2r>=4, C(G) admits an AVD total coloring on an n+1-color palette for which both original vertex roles V(u) and missing roles M(u) are globally injective.

## 1. Auxiliary edge coloring and the two-color repair

Put k=n+1=2r+1. Start with K_{k+1} on Z_k union {infinity}. The factor F_c of color c has the edge {infinity,c} and finite pairs {c-i,c+i} for i=1,...,r. These are a one-factorization: a finite edge ab has factor c=(a+b)/2 modulo k. Two factors F_c,F_d form a Hamilton cycle if gcd(c-d,k)=1. Indeed, translate and multiply by the inverse of d-c to reduce to c=0,d=1. Alternating from infinity gives 0,2,-2,4,-4,...,2r,-2r=1, then infinity. These are all labels exactly once.

Choose two auxiliary vertices x,y (hubs), to be removed at the end. Let b be the number of isolated K2 components of G. We initially delete the hub edge xy and b disjoint matching edges to represent those K2 components; call this deleted matching D. We will label D so that its edges have distinct factor colors and can be paired, except possibly xy, with factor differences coprime to k. The following repair applies to any such paired deleted edges e_c,e_d: their factor union is a Hamilton cycle, and deleting the two disjoint edges creates two paths, each joining an endpoint of e_c to an endpoint of e_d. Exchange the two colors along either path. This preserves proper edge coloring and changes the absent color at one endpoint of each deleted edge, leaving the other unchanged. Hence the endpoints of every paired deleted edge have different missing colors. Since factor-color pairs are disjoint, all such repairs are independent.

Each hub remains adjacent to all n originals and thus has n differently colored incident edges. These will be the injective roles V and M. Each endpoint of a deleted K2 edge now has a single missing color, and the two are unequal; use them on the two subdivision incidences of this K2. Every other original still has degree k with all colors present.

## 2. Deleted-edge labeling when b<r

Take b+1 consecutive disjoint finite pairs e_i=(2i,2i+1), i=0,...,b, and designate e_b=xy. Their factor colors are (4i+1)/2 mod k, all distinct because 4 invertible. Consecutive factor differences are 2, a unit modulo k. If b is even, pair e_0,e_1; e_2,e_3; etc., leaving xy unpaired. If b is odd, pair all b+1 edges consecutively, including xy.

All remaining original labels are the consecutive finite interval 2b+2,...,k-1, together with infinity. Assign them to the other components only after the two-color repairs. For every switched edge its new color is either its old factor color or the other color of its unique switch pair. Crucially, all switch pairs have factor differences +/-2.

### Four-label property

For any four distinct remaining finite labels a,b,c,d, some pairing into two disjoint edges has different colors after the repairs. To see this, the three opposite pairings have old factor-color pairs

    {(a+b)/2,(c+d)/2}, {(a+c)/2,(b+d)/2}, {(a+d)/2,(b+c)/2}.

These have the same sum T=(a+b+c+d)/2 modulo k. At most one pair has equal entries, since equality for two distinct pairings implies two labels equal (2 invertible). Distinct pairings also give distinct unordered pairs of old factor colors: equality would again imply two labels equal. For any originally unequal pair to become monochromatic, its two old colors must comprise a switch pair. Such a pair has sum T and difference +/-2; these determine a unique unordered pair because 2 invertible. Thus at most one originally unequal pairing can become monochromatic. At least one of the three remains heterochromatic.

If the four labels must include infinity, reserve three consecutive remaining finite labels a,a+1,a+2. The two pairings using infinity with an endpoint of this triple have distinct old factor colors with difference +/-3/2. For k>=9 this cannot be +/-2 mod k (otherwise k divides 1 or 7), so those pairings remain heterochromatic. For k=5 no switches are needed when four labels remain, and the old endpoint pairings are already heterochromatic. For k=7 with four or more remaining labels, either b=0 (no switches) or b=1. In the latter case the only switch pair is {4,6}, and the remaining labels are 4,5,6,infinity. The two endpoint pairings have old color pairs {4,2} and {6,1}, so neither can collapse. This proves the needed property in all cases.

### Labeling the other tree components

Use the arbitrary-palette incidence lemma of [the main proof](all-central-graphs-agent2.md): in a connected graph with one palette of d(v) distinct colors per vertex, the palettes can be distributed to incident edges with different colors at the two ends, unless the component is a tree with one color common to every palette.

We will use the edge-coloring after repairs as a source of palettes by deleting all remaining G edges. For any tree with a common color in every palette, the original edges of that color form a perfect matching of the tree, and such a matching is unique. For each non-K2 tree with a perfect matching, choose two of its matching edges. If four finite labels are assigned to their endpoints, the four-label property allows them to receive different edge colors. This eliminates the obstruction. The infinity label can be assigned arbitrarily to a component without perfect-matching constraints, or to a vertex outside these four endpoints in a tree of order at least 6. If it must be assigned to a perfect-matching tree of order 4, reserve infinity and three consecutive remaining finite labels and use the infinity case above. This is feasible because the remaining finite interval initially has at least three labels whenever such a tree exists. Other labels can be allocated freely, four finite labels for each remaining constrained tree, using the property above. Trees without perfect matchings and cyclic components require no special labels.

## 3. Deleted perfect matching when b=r

All originals are isolated K2 endpoints, so there is no further tree labeling. We only need a pairing of factor colors with coprime differences.

If r is even, use finite G pairs (2i,2i+1), i=0,...,r-1, with xy=(k-1,infinity). Pair the G edges consecutively. Their colors are distinct and differ by 2 in consecutive pairs. The hub factor k-1 is not among the G colors: equality would give 4i+3 divisible by k, whereas 3<=4i+3<=2k-3 and k=2r+1 is 1 mod4. Leave xy unpaired.

If r is odd, write r=2t+1 and k=4t+3, with t>=1. Choose xy=(0,infinity) of factor color 0. Begin with the nonzero finite labels paired as e_i=(2i-1,2i), i=1,...,2t+1. Their old colors are the high odd residues 2t+3,2t+5,...,4t+1 for i<=t; zero for i=t+1; and low evens 2,4,...,2t for i>=t+2. Remove and repair three of these pairs as follows. The underlying strong-midpoint label replacements are also used in [the ordinary classification](ordinary-total-classification-agent2.md); the new point here is their coprime factor pairing.

* t even (>=2): remove e_1,e_t,e_{t+1}; replace with A=(1,2t+1), B=(2,2t-1), C=(2t,2t+2). The new factor colors are t+1, 3t+2, 2t+1. They are distinct from each other, from 0, and from retained colors (equivalently, the pair sums are residues 1 or 2 mod4, while old sums are 0 or 3 mod4). Pair xy with A and B with C: the absolute differences are t+1 and t+1, coprime to 4t+3 since 4(t+1)-(4t+3)=1. The retained high odds and low evens each occur in an even-length consecutive list of step 2; pair within each list consecutively.
* t odd (>=3): remove e_1,e_{t+1},e_{2t+1}; replace with A=(2,2t+2), B=(2t+1,4t+2), C=(1,4t+1). Their new colors are t+2,t,2t+1, distinct from each other, 0, and retained colors by the same pair-sum residue check. Pair A with B (difference 2) and xy with C (difference 2t+1, coprime since (4t+3)-2(2t+1)=1). Both retained lists have even length and are paired consecutively.
* t=1: k=7, use pairs (1,5),(2,3),(4,6), of factor colors 3,6,5 respectively, plus hub factor 0. Pair these four distinct colors arbitrarily, since k is prime.

All deleted edges have distinct colors, and every G edge belongs to a switch pair with coprime difference. The two-color repair from Section 1 applies.

## 4. Completion

After labeling and repairing the deleted edges, delete the remaining G edges among the other originals. Give each such vertex the palette of its incident deleted-edge colors. The component-wise incidence lemma applies by Section 2; the already repaired K2 components use their unequal missing colors. The role colors at each original u are the colors of xu and yu. Remove the hubs, interpret xu's color as V(u), yu's as M(u), and use the palette assignment as subdivision incidences. At every original the augmented row is a permutation of all k colors, because the auxiliary proper edge coloring had degree k except for the repaired isolated-edge endpoints, whose missing color is restored. Both roles are globally injective because edges at each hub were pairwise differently colored. Every original-original edge is therefore properly colored and AVD. Every new subdivision vertex may be colored avoiding the at most four forbidden colors from its incident edges and adjacent original vertices, since k>=5; its incident-and-vertex palette has size 3 whereas each original palette has size n>=4. Thus all edges are AVD and total-proper, proving the theorem.

## 5. Exact replay

The construction was independently implemented and checked for 683 round-robin deletion-and-swap cases up to n=200, all 32,832 labeled graphs on n=4 or 6, and 1,700 random or structured graphs on even n=8,...,40 (seed 39). Checks include full proper auxiliary edge coloring, distinct missing colors on each deleted G edge, explicit successful vertex labeling, complete augmented rows, both role injections and absence of common-color obstructions in every tree. The analytic proof does not depend on these tests.

Combining this theorem with the odd-order result gives a complete injectivity classification on the n+1-color palette: even n>=4 always allows both roles injective; odd n>=5 allows both iff m>=r, at least one iff m+nu>=r, and any AVD core iff m+2nu>=r. Further independent review of these refinements remains outstanding.
