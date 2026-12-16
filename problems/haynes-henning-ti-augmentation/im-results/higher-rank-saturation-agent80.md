# Higher-rank complementary saturation: asymmetric degrees and minimum degrees four and five

Agent 80. Author-level analytic partial results for Haynes–Henning's TI-augmentation conjectures. Independent review and comprehensive priority assessment pending. No new complete-original count.

## Statements

Let G be a finite simple graph on n vertices. As before ti(G) is the TI-augmentation number.

* If G is bipartite with one part of minimum degree d >= 3 and the other part of minimum degree at least 3, then ti(G) <= floor(d n/(7d-6)). The part of higher minimum degree need not be larger. In particular, degree at least six on just one side suffices for the one-sixth bound.
* For bipartite graphs of minimum degree at least 4, ti(G)<=floor(5n/31); for minimum degree at least 5, ti(G)<=floor(13n/94). If the larger side has minimum degree at least six and the other side minimum degree at least five, ti(G)<=floor(3n/23).
* For arbitrary graphs of minimum degree at least four, ti(G)<=ceil(floor(22n/57)/2); for minimum degree at least five, ti(G)<=ceil(floor(21n/58)/2). Thus c_4<=3/13 and c_5<=3/14, with asymptotic upper bounds 11/57 and 21/116 respectively. These last bounds are useful for irregular graphs, but do not reach the one-sixth conjecture on all minimum-degree-four or five graphs.

The first two assertions give exact integral one-sixth bounds on new unrestricted-bipartite classes; in particular, all bipartite graphs of minimum degree at least four are now covered. The original unrestricted minimum-degree-three conjecture remains open.

## Inputs and notation

For an independent nonempty J in an isolate-free graph let D be the outside vertices with no J-neighbor, and F the outside vertices having no outside neighbor. Then the exact repair cost of J is |D|+ceil(|F|/2)=ceil(L(J)/2), where L(J)=2|D|+|F|. See [rank-three saturation](rank-three-saturation-agent80.md) for proof. The two sets are disjoint, and the complement of any nonempty independent set here contains at least three vertices.

We use the classical Chvatal–McDiarmid theorem (V. Chvatal and C. McDiarmid, *Small transversals in hypergraphs*, Combinatorica 12 (1992), 19–26):
   tau(H) <= (v+floor(k/2)m)/floor(3k/2)
for k-uniform hypergraphs on v vertices and m edges. Also the Lai–Chang theorem for 4-uniform H: tau(H)<=2(v+m)/9. The statements are reproduced in the abstract of Henning–Lowenstein, *A characterization of hypergraphs that achieve equality in the Chvatal–McDiarmid Theorem*, Discrete Math. 323 (2014), 69–75, DOI 10.1016/j.disc.2014.01.014, and the known-results section of Henning–Lowenstein, *A characterization of hypergraphs with large domination number*, respectively. See [Lai–Chang formula and CM formula](https://bibliotekanauki.pl/articles/31340924.pdf#page=5) and [Alon, Transversal numbers of uniform hypergraphs](https://www.tau.ac.il/~nogaa/PDFS/Publications/Transversal%20numbers%20of%20uniform%20hypergraphs.pdf#page=1). Both apply to indexed edges of size at least k by trimming each to k and discarding repeated trimmed edges (the original m is an upper bound on the remaining count). The k=2,3 cases were also proved self-contained in the prior manuscript. The external transversal theorems are established results; no novelty claim is made for them.

## Bipartite setup: repair the smaller crossing family

Let the bipartition be A,B, where the minimum degrees of A and B are d_A,d_B>=3. Regard the neighborhoods E_y=N(y), y in B, as indexed hyperedges on A. Let S be a maximal strong independent set of this hypergraph (no hyperedge contains two S vertices). Let B0 be the internal edges avoiding S, U their union, W=A minus (S union U). Partition the crossing B vertices into F, those having no U-neighbor, and G', those having a U-neighbor. Write s,u,w,b0,f,g for the six sizes. Then
    a=s+u+w, b=b0+f+g, n=a+b, f+g>=d_A s.
Every vertex of U has an internal and a crossing neighbor, and every vertex of W has only crossing neighbors. Each vertex of F has precisely one S-neighbor and at least d_B-1 neighbors in W.

The first independent side is S union B0 union W, before repairs. Omit a transversal R of the hypergraph on W with edges N(y) intersect W for y in F. Then the independent side J=(S union B0 union W) minus R has no complement isolates. Indeed every vertex of U sees B0 and a crossing neighbor, every crossing B-vertex sees S and either U or R, and every omitted R-vertex has only crossing neighbors. Its only undominated vertices are R, so its exact cost is |R|. Taking all of W also works. Write t=ti(G). Consequently t<=w, and
    floor(3(d_B-1)/2) t <= w+floor((d_B-1)/2) f.
We may use any smaller rank threshold at least two in the same inequality, and if d_B>=5 the Lai–Chang bound gives 9t<=2(w+f).

For the second side take P=S union a transversal of the B0 edges on U. This hits every B-neighborhood. Retain A minus P and absorb every B-vertex whose entire neighborhood is in P. Each unabsorbed B-vertex sees both a retained and omitted A-vertex. Only P vertices can cost anything, and each costs at most one because the two defect types are disjoint. Thus
    t<=s+b0,
    floor(3k/2) t <= floor(3k/2)s+u+floor(k/2)b0 (3<=k<=d_B).
All constructions have nonempty independent sides: the first includes S, and in the second, if A minus P is empty then all of B is absorbed.

### Asymmetric degrees

Take d_A=d>=3, d_B>=3. Use t<=w, 3t<=w+f, and 4t<=4s+u+b0. Multiply the first by 3, the second by d-3, and the third by d:
    (7d-6)t <= d(w+u+b0+4s)+(d-3)f
              = dn-3(f+g-ds)-(d-3)g <= dn.
Since t is an integer this proves the first assertion.

### Higher minimum degrees

For these bounds choose the larger side as A, so h=a-b>=0.

If d_A,d_B>=4, use t<=s+b0, 4t<=w+f, and 6t<=6s+u+2b0. Their weighted sum (multipliers 1,3,3) is
    31t <= 19s+3u+3w+7b0+3f
         = 5n-2h-4(f+g-4s)-3g <= 5n.

If d_A,d_B>=5, use t<=s+b0, 7t<=7s+u+2b0, and 9t<=2(w+f). Multipliers 2,8,4 give
    94t <= 58s+8u+8w+18b0+8f
         = 13n-5h-10(f+g-5s)-8g <= 13n.

If d_A>=6,d_B>=5, add 9t<=2(w+f) to twice 7t<=7s+u+2b0:
    23t <= 14s+2u+2w+4b0+2f
         = 3n-h-2(f+g-6s)-2g <= 3n.
Again integer floors are exact, with no additive rounding loss. This proof also provides explicit choices of independent sides, though a minimum transversal need not be efficiently computable at arbitrary rank.

## General graph construction

Choose a maximum independent set I. Let B be the complement isolates of I and C the other outside vertices. They have sizes i,b,c. The set B is independent and anticomplete to C, so h=i-b>=alpha(G[C])>=0. If b=0 there is nothing to repair. Use a maximal strong independent set S of the full outside-neighborhood hypergraph on I, with indexed edges N(y) intersect I for all y in B union C. Let B0,C0 be the respective internal vertices whose neighborhoods avoid S. Let C1=C minus C0, and U the union of N(y) for y in B0. Let W=I minus (S union U). Write s,u,w,b0,c0,c1 for sizes and z0=min(c0,h), z1=min(c1,h). Any vertex in I minus S has a crossing outside neighbor; each U-vertex also sees B0. If the graph has minimum degree d, then b-b0+c1>=ds.

Three repair scores extend the bipartite argument.

1. The original I has score b.
2. Choose any maximal independent K of G[C0]. The independent set S union B0 union K has score at most 2w+z1: U and crossing B are both dominated and complement-nonisolate, C0 outside K sees K and a neighbor in I minus S, and C1 sees S but might have at most z1 complement isolates. Only W can cost further.
3. Enlarge that independent set by retaining W'= {x in W : N(x) avoids K}. Call the enlarged independent set M. All outside W minus W' see K and a crossing outside neighbor. Every outside C0 sees K, and every C1 sees S. Every U sees B0 and a crossing outside neighbor. Let F be the crossing B-vertices whose entire neighborhood lies in M, and let G' be the other crossing B-vertices. Write f=|F|, g=|G'|, so b=b0+f+g and f+g+c1>=ds. Each y in F has its unique S-neighbor and at least d-1 other neighbors, all in W'. Choose R subset W' hitting every set N(y) intersect W', y in F, and remove R from M. The resulting independent side J is still nonempty. Every crossing B-vertex now has an outside neighbor and an S-neighbor. All C0 outside K keep a K-neighbor, C1 keep an S-neighbor, U keeps a B0-neighbor and a crossing outside neighbor, and W minus W' keeps K and crossing neighbors. Hence the only new costs beyond the at most h complement isolates in C are from the removed R vertices, at most two each in doubled units. Thus L(J)<=2|R|+h. In particular, for d>=4 this is at most (w+f)/2+h, and for d>=5 it is at most 4(w+f)/9+h, by the rank-three and Lai–Chang bounds respectively. This is the new mixed-side repair: it works with arbitrary C-edges and without any linearity assumption.
4. Take P=S union a transversal of the B0 neighborhoods. Absorb into I minus P all B whose neighborhoods lie in P, and a maximal independent set of the C-vertices whose I-neighborhoods lie in P. The same proof as in [rank-three saturation](rank-three-saturation-agent80.md) gives doubled score at most 2|P|+z0. In particular, for d>=4, this is at most 2s+(u+2b0)/3+z0; for d>=5, at most 2s+2(u+2b0)/7+z0.

Let ell be the smallest of the four actual integral scores. Use the bounds just proved; all four sides are nonempty (if I minus P is empty, the nonempty B is absorbed). The following are exact nonnegative-slack algebraic certificates.

At minimum degree four, multiply the four bounds respectively by 20,1,12,24. This yields
   57 ell <= X4 := 20b+(2w+z1)+12((w+f)/2+h)+24(2s+(u+2b0)/3+z0).
Direct expansion using h=i-b and n=i+b+c0+c1 gives
   22n-X4 = 10(f+g+c1-4s)+2(h-z0)+22(c0-z0)+12(c1-z1)+6g+11z1 >=0.

At minimum degree five, use multipliers 66,2,36,70:
   174 ell <= X5 := 66b+2(2w+z1)+36(4(w+f)/9+h)+70(2s+2(u+2b0)/7+z0).
Then
   63n-X5 = 24(f+g+c1-5s)+7(h-z0)+63(c0-z0)+39(c1-z1)+16g+37z1 >=0.
It follows that ell<=floor(22n/57) or floor(21n/58) respectively. Repair the corresponding side with ceil(ell/2) edges. This proves the claimed all-order integral bounds.

## Uniform constants

The degree-four bound is at most 11n/57+1/2, which divided by n is <=3/13 for n>=14. If n<8, the defect set of a maximum independent set is empty: a nonempty B would require i>=4 and its complement would also have size>=4. At n=8, if b>=3 and C nonempty, then c>=2 and i>=b+1, so n>=2b+3>=9, impossible. Otherwise either b<=2 or C empty; the latter is bipartite and the one-sixth result applies. Thus ti<=1 at n=8. Direct evaluation of ceil(floor(22n/57)/2) for 9<=n<=13 gives 2,2,2,2,3, so c_4<=3/13.

Similarly the degree-five bound divided by n is <=21/116+1/(2n)<=3/14 for n>=16. At n<10 there are no defects of a maximum independent set by the same reasoning. For n=10..15 direct evaluation of ceil(floor(21n/58)/2) gives 2,2,2,2,3,3. Hence c_5<=3/14. These are upper bounds, not asserted sharp; the original general lower bounds from K_{d,d} remain applicable.

## Diagnostic and status

The literal diagnostic uses exact minimum-transversal branching for finite test inputs and counts both repair defect types on the constructed independent sides. It passed 34 atlas graphs of minimum degree four, five atlas graphs of minimum degree five, 960 seeded random degree-four graphs, 900 seeded random degree-five graphs, and 3,000 random bipartite graphs in both orientations (6,000 tests) with asymmetric lower degree thresholds. It checks all asserted score and budget inequalities. The proof is analytic at all orders; finite diagnostics are not completeness evidence.

No Lean checking is claimed (provided split archive remains unextractable). The classical hypergraph inputs are cited rather than reproved for ranks four and five. Priority is pending beyond the scoped original-source and theorem search. The unrestricted Haynes–Henning one-sixth conjecture still needs the minimum-degree-three bipartite case and irregular nonbipartite cases not covered by the earlier results. No promotion or count increment.
