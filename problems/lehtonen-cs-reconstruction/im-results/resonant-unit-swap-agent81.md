# Sharp finite binary resonance for a full unit-class exchange

Agent81, 2026-12-07; companion to Lehtonen P7.4 (already counted), not another original. Author-level analytic result; independent mathematical review and scoped external priority pending. Builds on A91's [incidence components](mixed-block-multiplicity-agent91.md) and [eventual modular theorem](modular-cycle-core-agent91.md), but replaces its very large sufficient ordinary multiplicity in a resonant family by an exact pointwise criterion, including nonmodular finite failures.

## 1. Statement

Let a,b >= 2 be distinct, s,p >= 1. On a binary alphabet consider weight multiset consisting of s copies of 1, s copies of a and p copies of b; total arity N=(a+1)s+bp. Compare two symmetric functions F,G on counts 0,...,N. In the full unit exchange the weight-1 and weight-a classes exchange, and all b slots remain fixed. Its exact equality is

    F(i+a*j+b*l) = G(a*i+j+b*l)
    (0<=i,j<=s, 0<=l<=p).

The equality forces F=G for every common codomain iff the two copies of every count are connected in the literal bipartite graph. Our main theorem:

* For p=1, **exactly** when gcd(a+1,b)=1 and s>=a-1+floor(b/(a+1)).
* For arbitrary p>=1 and b>a, the same exact criterion holds.
* For arbitrary p>=1 and b<a, that criterion is sufficient; for s=1, alignment holds exactly when b=2, a even, p>=a-1. Other small s and multiple smaller fixed weights are not classified here.
* For the actual entire block deck (not just one chosen presentation), if p is neither s nor 2s, the full-exchange criterion is necessary and sufficient. In particular the p=1 assertion gives an exact universal symmetric binary reconstruction theorem for every a,b,s above (s=1 fails independently). For b>a it also gives a sharp whole-deck classification for every p outside those two multiplicity resonances. No assertion about arbitrary nonsymmetric competitors.

The bound is linear in a+b/(a+1), not an asymptotic large-m assertion. Finite obstructions occur even when the modular obstruction is absent, e.g. a=4,b=7,s=3,p=1.

## 2. Undirected graph and modular obstruction

Make an undirected graph on every integer 0,...,N, allowing loops, with an edge between the two displayed counts for each assignment. Swapping i,j reverses any edge, so the literal bipartite graph is its bipartite double cover. A component aligns precisely when it contains an odd closed walk (in particular a loop). Indeed walking an odd length identifies F and G at its base and alignment propagates over all its edges. A component with no odd closed walk is bipartite (isolated vertices included); assign opposite Boolean indicators of the two parts to F,G on that component and zero elsewhere. This is an exact Boolean counterexample and proves necessity.

Write h=a+1, d=a-1, L=dh=a^2-1, n0=hs. Every edge satisfies

    y-a*x = -L*j-d*b*l.

If g=gcd(h,b)>1, D=dg divides L and db, and a is a unit modulo D. The symmetric functions F(x)=[x=1 mod D], G(x)=[x=a mod D] satisfy every equality and disagree at x=1 because D does not divide d. This works for every s,p. Hence assume gcd(h,b)=1.

## 3. Exact reduction of one translated digit-swap window

Fix l and set c=bl. Both endpoints of its edges lie in the closed interval I_l=[c,c+n0]. Assume s>=a-1. All counts in this interval are represented: the base intervals [aj,aj+s] for j=0,...,s concatenate since s+1>=a.

For a fixed window, subtract c. Every edge x--y has y=a*x mod L, and every even walk preserves x modulo L since a^2=1 mod L. The interior integers x in [1,n0-1] with the same residue modulo L are all connected by even walks. If s=a-1, n0=L and this statement is trivial. Otherwise s>=a: whenever 1<=x and x+L<=n0-1, we have x<=a(s-a)+s. The intervals [aj+1,aj+s], j=0,...,s-a, concatenate; represent x=i+aj with 1<=i<=s, 0<=j<=s-a. The assignments (i,j) and (i-1,j+a) have the same right count, and their left counts differ by L. Both are legal, giving a literal even walk. Iterating proves the assertion.

The endpoints 0,n0 each have a loop and are isolated within the window; both residues are fixed by multiplication by a, since d*n0=L*s. It is harmless for the alignment decision to identify these endpoints with the interior class of the same residue (if any), or each other if they have the same residue. Indeed every such interior class is already aligned within this window: any edge from it ends in the same residue and is followed by an even return path, giving an odd walk. The identified components therefore all already contain an odd walk. Identifying already aligned components cannot cause a previously unaligned component to become aligned, since any component touching an identified vertex was already aligned; nor does it remove any original odd walk. This extra identification is for the yes/no alignment decision only, not a claim that two arbitrary output values at the endpoints must coincide.

After even contractions of the interior and these harmless fixed-residue identifications, each window has one node for each residue u modulo L, every residue being present since n0>=L. Its odd edges are exactly the involution

    T_l(u)=a*u-d*b*l (mod L).

All actual shared counts between different windows induce even identifications of the corresponding residue nodes. Any odd closed walk in the contracted parity graph lifts to an odd closed walk in the original graph except for the harmless merges of already aligned components, which preserve the yes/no decision as just proved. Conversely any original odd walk remains an odd walk under even contraction. One can equivalently keep the shared-count identifications as even edges. No finite search is involved.

## 4. Two-window path lemma: upper bound

Take p=1 and assume s>=a-1. The two closed windows cover all counts when b<=n0+1. If they overlap, shared residues form the cyclic interval of residues represented by [b,n0]; if n0-b+1>=L all residues are shared. Let M=max(0,L-(n0-b+1)) when b<=n0.

First pretend all residues are shared. Fix a residue r modulo d. The parity graph on the two layers has h nodes per layer, vertical edges between identical residues (even), and odd horizontal involution edges T_0,T_1 including fixed-point loops. It is connected: after identifying vertical edges, the composition T_1 T_0 sends u to u-db modulo L, a cyclic shift by b on the h residues in the class. Coprimality gcd(h,b)=1 makes this transitive.

Exactly two horizontal fixed points occur across the two layers in this d-class. T_l(u)=u iff u=bl mod h. If d,h are odd (a even), they are coprime and each layer has one fixed point by CRT. If d,h are even (a odd), gcd(d,h)=2 and b is odd; one layer has two solutions of the two congruences, the other none. Thus deleting loops from the full parity graph gives a connected ordinary graph with 2h nodes, two degree-one nodes and all others degree two (one vertical and one horizontal), hence a path. Its endpoints each have an odd loop. Removing at most one vertical edge leaves every component incident to an endpoint loop.

In the actual graph delete precisely the vertical edges at residues absent from the closed overlap. If M<=d, the missing cyclic interval has at most one residue per class modulo d (because d divides L). Each of the paths loses at most one vertical edge. Every resulting component is aligned. This yields F=G on every count by the reduction above.

Write b=hq+r with 1<=r<=a (coprimality). If s>=a-1+q, n0>=L+hq=L+b-r, so b<=n0 and M<=r-1<=d. The path lemma applies. For p>1 append each additional fixed b-slot by diagonal padding: if the previous arity is n>=b and a new equality holds at n+b, fix the extra slot to 0 or to 1. The previous theorem aligns the new functions on the intervals [0,n] and [b,n+b], respectively. These cover every integer count at n+b. Here n=n0+b>=b from the first extension onward. Thus the same upper bound works for every p.

## 5. Strict lower bound for all s>=a-1, every p

Assume s<a-1+q. If b>n0 then the first window is disjoint from every later window and the residue classes 1 and a modulo L are exchanged by T_0, distinct and nonfixed. Their actual vertices lie in a bipartite component (partition by residues). If b<=n0, the missing residue interval of the first/second overlap is

    n0+1,...,n0+M (mod L),   M=L-(n0-b+1)>=h+r-1>=h.

Indeed n0<=L+h(q-1). In particular the residues n0+1 and n0+a modulo L are both absent from the overlap. They are distinct, and T_0 interchanges them since a*n0=n0 mod L and a^2=1 mod L. Every representative of either residue in the first window has actual count <b; no later window reaches it. Every edge out of these vertices therefore goes to the other residue in the first window. Both residue sets are nonempty because n0>=L. The union is closed under all edges and bipartite, so the complementary Boolean indicators give an explicit counterexample. This lower proof does not depend on p and is not merely the failure of a sufficient overlap estimate.

## 6. Small s and one-pair boundary

If 1<=s<=a-2 and p=1, the graph has n0+b+1 vertices, but at most (s+1)(s+2) undirected edges including loops: each of the two windows contributes at most (s+1)(s+2)/2 pairs with i<=j. Every connected graph containing an odd closed walk has at least as many edges (loops included) as vertices. Yet

    (s+1)(s+2)-(n0+b+1)=s*(s-(a-2))+1-b<0.

Thus at least one component fails, giving the Boolean counterexample from Section 2. For p arbitrary and b>a, x=s+1<a<b is invisible (i<=s and both j,l must vanish). This completes the sharp assertions.

For s=1 and arbitrary p, if a,b>=3 then count 2 is invisible. If a=2 and b!=a, then either b>=3 and gcd(3,b)>1 (already excluded), or b>=4, in which case the strict bound of Section 5 excludes s=1. The only possibility is b=2 and a even (a>=4; odd a is modularly excluded). Then the only nonloop edges are 1+2l -- a+2l, 0<=l<=p. Their endpoints are disjoint across l (one odd, one even). The loop sets are 2l and a+1+2l. An edge has a loop on an endpoint iff l<=p-a/2 or l>=a/2. All edges have a loop iff p>=a-1; otherwise choose an uncovered l, a bipartite component. When p>=a-1, every count in [0,a+1+2p] is either a loop or an edge endpoint: the even intervals from 0 to 2p and from a to a+2p, and the odd intervals from 1 to 1+2p and from a+1 to a+1+2p, each concatenate in their own parity. This proves the claimed one-pair classification.

## 7. Transfer to actual symmetric decks

Use the A91 incidence-component argument, reproduced here in its exact needed form. Equal symmetric decks have one common weighted minor H (every packing of a fixed shape gives the same card up to permutation). Make a bipartite incidence multigraph whose row and column vertices are the weight types 1,a,b and whose edges are quotient slots with their two presentation weights. H is invariant under every permutation of the slots incident to a vertex, since those slots have equal weight in one of its two presentations. In each connected incidence component, such transpositions generate all slot permutations (the line graph is connected), so any permutation within it preserves H.

Degrees of the weight vertices on either side are s,s,p. In any component the sum of its row degrees equals the sum of its column degrees. If p is neither s nor 2s, inclusion of the weight-b vertex on one side forces inclusion on the other: otherwise the difference in the two numbers of s-degree types would have to be p/s in {1,2}. Consequently the same number of s-degree types occurs on each side. In each component choose a pairing of these weight classes; a slot permutation within the component realizes that pairing, preserving H. Across the whole presentation, the only possible resulting class permutation is identity or the full unit/a swap with b fixed. If the swap aligns, visibility also holds (an invisible count would already prevent swap alignment). Hence the identity presentation aligns as well. Conversely any failed full swap is an actual equal-deck pair, since every symmetric card of the shape has that same similarity type. This gives the entire-deck criterion.

For p=1,s>=2 the degree condition holds; for s=1 the single-fixed full swap always fails for distinct a,b>=2 (Sections 2,5,6). Thus the first assertion gives the exact whole-deck classification without exception. For general p=s or 2s other class permutations must still be analyzed; the full swap remains a necessary condition.

## 8. Evidence and limits

[Lean arithmetic and literal equality bridge](../sims/ResonantSwap81.lean), Lean 4.36.0-rc2, Std only: ten declarations kernel checked with axioms among propext, Classical.choice, Quot.sound; no sorry/native reflection. It checks the residue formula, legal algebraic two-step and reversal, shifted matching pair, contiguous bounded row coverage, both overlap bounds and the strict small-edge inequality. The parity graph contraction, CRT path lemma, padding and actual deck group argument are analytic and not claimed as fully kernel formalized.

[Exact diagnostic](../sims/check_resonant_swap81.py): standard-library Python literal equality graph, 44,080 single-fixed swaps, 11,400 larger-fixed multiple swaps, 45,760 one-pair cases, plus 126 small full-deck tests enumerating distinct presentations and all binary quotient assignments; all PASS. The proof does not infer general results from that finite evidence.

This is a finite-resonance companion to the already verified Lehtonen P7.4; source scope is the generalized weighted-deck model used by A91, not an extra original from the 2019 paper. Independent review, comparison with external literature, the smaller-fixed multiple-block range 2<=s<a-1, and other resonant class permutations remain open. No original count change.
