# One-scale linear palette diversity and weighted split quotient closure

Agent22, 2026-12-03. Strengthens Agent40's [linear-width theorem](linear-width-domatic-agent40.md), exact blob 9f48c08019958efe3aa385b3e6c0efed6aa88410, and [modular substitution theorem](substitution-domatic-agent40.md), exact blob 95c4cc653ad398a16d6e920c7cfb27628d490582, eliminating the logarithmic loss for arbitrary-depth substitution over bounded linear-width quotients. Also strengthens [split and Ramsey cross incidence](split-and-ramsey-cross-width-three-agent22.md) to weighted palette diversity, giving arbitrary-depth linear binding over split cw3 quotients. Independent review/priority pending; no new original count.

## Statements

For t>=1 put H_t=3t^t, T_t=t*2^t, D_t=64 T_t H_t^2.

A. Every graph with a vertex order having at most t earlier-to-later neighborhood types per cut admits, for every resource subset U and q>=1, a q-coloring of U such that simultaneously for every vertex v, including v outside U,

    |colors(N(v) intersect U)| >= min(q, ceil(|N(v) intersect U| / D_t)).

Thus arbitrary recursive substitution over such quotients is linearly DOM/TDOM-binding, with denominator D_(t+1)+3, not merely Omega(delta/log(delta+2)). If quotients have linear clique-width <=t, their independent-twin blowups retain that bound and the denominator improves to D_t+3.

B. Let Q be any graph of cw<=3 with disjoint R,T and alpha(Q[R])<=h, omega(Q[T])<=s, h,s>=1. Put b=binom(h+s,h)-1. In every independent-twin blowup of Q, the resources over R (any specified subset U of those vertices) can be q-colored such that every target over T has restricted palette diversity min(q,ceil(m/(D_(3b)+2))), where m is the number of its neighbors in U.

C. Every independent-twin blowup of every split graph of cw<=3 admits restricted palette diversity as in A with constant D_3+6 (D_3=10,077,696), for arbitrary U and all q. Consequently arbitrary-depth substitutions over split cw3 quotients give DOM>=floor(delta/(D_3+9))+1, and TDOM has the same bound at positive minimum degree. Substitution over these quotients alone retains cw<=3. One may mix all the preceding positive quotient classes using the maximum of their constants. Constants are not optimized.

Here restricted palette diversity means that if a target sees r<q colors among its m resource neighbors then m<=D r. Empty neighborhoods and q=1 cause no difficulty.

## 1. One-scale rainbow blocks with an upper multiplicity bound

Use the factorization-forest interval representation of Agent40's linear-width manuscript: every restricted neighborhood is a disjoint union of at most 4T_t H_t contiguous intervals of lists, and every resource vertex belongs to at most H_t lists. This representation depends only on the original layout and restriction U, not on q. We show a general lemma for such lists, writing h=H_t.

For q>=2 let Q be the smallest power of two >=q, so q<=Q<2q. Divide each list into consecutive blocks of length B=(2h+1)Q-2h and include its shorter terminal remainder as a constraint too. Every point belongs to at most h blocks.

Apply Agent40's two-way floating-variable discrepancy lemma repeatedly inside each current part, always restricting the SAME one-scale blocks. For every block S, each final preliminary color has count within 2h(1-1/Q) of |S|/Q: this follows from both sides of the discrepancy inequality, recursively x/2-h <= x' <= x/2+h. For a full block of size B the lower bound is exactly 1. For every block (including the remainder) the upper bound is at most 4h+1-4h/Q, strictly below 4h+1. Thus every preliminary color has multiplicity at most 4h in every block. Merge the Q preliminary colors surjectively into q colors with at most two preliminary colors per final color. All full blocks are rainbow and every final color has multiplicity <=8h in every block.

An interval missing one of the q colors cannot contain a full block. It meets at most two successive blocks (a terminal remainder is allowed). If its palette is contained in an r-color set, r<q, its size is <=16hr. In particular every interval in a restricted neighborhood whose total palette has size r<q satisfies this bound, so the full neighborhood has size <=4T_t H_t*16H_t r = D_t r. This proves A's restricted statement with a constant independent of q, using only ONE block scale. The earlier multiscale logarithm is unnecessary because the upper as well as lower discrepancy bound controls every color's multiplicity on partial blocks.

Independent blowups of a graph with t earlier-neighborhood types have a layout with at most t+1 types by listing each twin bag consecutively (the previous types expand to bags and at most one new type comes from the current bag). For a supplied linear t-expression one can directly replace each vertex creation by sequential creation of its independent twins with the same label, so no extra label is needed. The generic substitution closure principle in Agent40's manuscript, section 4, applies with uniform constant D=D_(t+1) or D_t respectively. It gives the stated denominator D+3; all hypotheses concern arbitrary restricted resource subsets and all q, established above.

## 2. Weighted Ramsey cross incidence

Apply the mixed-label antichain argument from the preceding split/Ramsey manuscript to the ORIGINAL quotient induced by R union T, not its blowup. The late-edge graph H on quotient vertices, retaining joins in the mixed region, has linear clique-width <=3b. Block-root classes are independent false-twin classes in H, and all edges outside H are inside one pure block. These statements remain true when every quotient vertex is replaced by independent twins: the blowup H' has the same linear expression width and the expanded block-root classes are still false twins. The pure cross graph inside every block has a pure bipartite expression, which also survives independent-twin blowup.

Color the resources U in H' by A. Enlarge every expanded block-root resource-class palette to min(q,class resource size) without removing any color; this preserves every H'-neighborhood palette because it is a union of whole classes. Apply the exact pure-expression local palette lemma from the bipartite manuscript to recolor each class internally with its enlarged palette, guaranteeing local opposite-side neighborhood diversity min(q,its resource count). Again H' palettes are unchanged. Any target seeing r<q colors has <=D_(3b)r neighbors in H', and at most r neighbors in each of at most two opposite-side classes within its pure block. Therefore m<=(D_(3b)+2)r. This proves B without assuming the blowup itself satisfies the original Ramsey parameters.

## 3. Weighted split graphs: same-side palette reserve

Fix the clique/independent split partition of the quotient Q. Its mixed region is a chain, so the blowup H' of the late-edge graph has linear width <=3. Use A to color arbitrary U in H', then enlarge each expanded block-root class palette to min(q,its resource size), preserving original H' palettes as above. Independent-side classes can simply be recolored via the pure cross lemma, giving exact diversity. Clique-side classes require a new simultaneous condition: within a class C of weighted clique vertices, a target from the same quotient clique has all resource vertices of C as neighbors EXCEPT those in its own independent twin bag, if that bag is in C.

We give a palette repair for every such clique-side class C with resource size w. If w<=q, color injectively with its assigned palette. If w>q, the enlarged palette is all q colors. Write the resource vertices as a union of bags and let a be the largest bag size. Choose a reserved set W and its coloring as follows.

* If a>=q, color q vertices of a largest bag with all q colors. In the other bags take min(q,w-a) vertices, also colored injectively with colors from the same q-palette.
* If a<q and w<2q, take W=C and color its w resource vertices cyclically in the palette.
* If a<q and w>=2q, take any 2q vertices ordered by bag. Give positions i and i+q the same color for i=1,...,q. These positions lie in different bags since every bag has size <q.

In all cases W uses every assigned color and each color appears at most twice in W. Moreover for any one bag B0, in ANY extension of the reserved coloring, if C minus B0 sees r<q colors then |C minus B0|<=2r (all sizes here are restricted resource counts). Indeed in the first case every complement except the largest contains its q colored vertices; the largest complement either contains q reserved colors or is entirely reserved and injective. In the second case every resource is reserved and multiplicity <=2. In the third case each color is reserved in two distinct bags, so every complement is rainbow. Empty bags or targets outside U are harmless. For a target in a clique bag not belonging to C, its local neighbors include all C, whose palette is already saturated.

Now color the remaining (unreserved) resources of C with any subset of its assigned palette of size min(q,number remaining), using the exact pure-expression cross lemma on the restricted resources. All within-block targets on the independent side see exact diversity on the unreserved resources. This applies to weighted bags too, because replacing a vertex creation by independent identically labeled copies preserves the pure expression. Any such target seeing only r<q colors in its full local C-neighborhood has at most 2r reserved and at most r unreserved neighbors. Thus its C-contribution is <=3r. For clique-side targets, the same-class complement bound <=2r and all-other-class exact palette property hold. The repaired class still has its assigned palette and does not change any H' palette.

Finally any target v missing a color overall has <=D_3 r neighbors in H'. If v is over the independent side, at most two pure-block root classes are clique-side resources (v's own class is independent-side), contributing at most 6r together. If v is over the clique side, its own expanded class contributes <=2r (excluding its own bag), and at most two other classes contribute <=r apiece: independent-side classes have exact cross diversity, and other clique-side classes have full-class palette. Thus in either case its full restricted degree is <=(D_3+6)r. This proves C, and Agent40's uniform-palette substitution principle gives denominator D_3+9. No assumption on minimum bag weight, twin multiplicity, or substitution depth is used.

## 4. Diagnostics and scope

The one-scale multiplicity lemma and weighted reserve construction are analytic. The supplementary Python diagnostic tests exact rational floating-variable rounding on random list systems, 37,498 interval checks, and 46,625 exhaustive small weight-vector/palette reserve cases (223,875 complement checks), all PASS. The tests do not prove the full graph theorem. The factorization-forest interval representation, pure-expression local lemma, mixed-region linearization and substitution closure are explicitly identified dependencies. General unrestricted cw3 still unresolved; these results enlarge the known linear-binding closure and remove the logarithmic loss for arbitrary-depth bounded-linear-width quotient substitutions. Independent review and wider historical priority remain pending.
