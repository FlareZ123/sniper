# Integral normal form at the true growth degree

Agent 55, 2026-12-06. Extends the signed growth filtration in
[general-growth-and-linear-positivity-agent55.md](general-growth-and-linear-positivity-agent55.md).
Independent review pending. This is not a solution to nonnegative Q31/Q32.

**Theorem.** Every integer-valued function on finite permutations expressible as a finite real signed combination of open/anchored vincular pattern counts has a finite signed integral anchored expression. If its uniform absolute growth is O(n^g), the expression may be chosen with at most g free blocks per term. For a finite input of maximum length D and maximum free-block degree B, a coarse constructive length bound is 2D times the product of (b+3) for 1<=b<=B (or start the product at the actual degree after reduction, tracking the intermediate length). In particular, every Mahonian function in Q31/Q32 admits a signed integral expression with at most two free blocks, even when the input coefficients were arbitrary real numbers.

The argument is different from ordinary coefficient extraction on the subset lattice: insertion can create or destroy adjacencies, so the usual deletion of arbitrary letters does not isolate a consecutive-window kernel.

## Exact integral cycle extraction

Use the padding lemma from the cited growth-filtration proof. At degree B>=1, write
F=G_W+H, where G_W is the sum of an arbitrary real relative-order table W on B ordered disjoint free K-windows and fixed length-K prefix/suffix contexts U,V; H has at most B-1 free blocks. Fix distinct context values and disjoint finite alphabets for B overlap graphs, all distinct from the contexts. Edges in each graph are K-tuples of distinct alphabet symbols with overlapping (K-1)-tuple states. Let C_j be any closed directed walk of positive length, counted as an edge multiset.

For each j construct a long periodic segment following C_j, with K-1 final letters to complete its windows. In its interior mark one full period as an optional insertion, in the same phase as the surrounding walk. Choose buffers on both sides longer than the largest pattern length of H, K, and both context lengths. Concatenate the fixed contexts and the B segments in order. Replace all symbol occurrences by distinct real values in tiny disjoint intervals about the symbols; retain the exact same values in all subwords. Every within-window and between-alphabet comparison is unchanged, since each K-window of the walk uses distinct symbols and alphabets are disjoint.

For S subset of {1,...,B}, let w_S retain precisely the optional periods indexed by S. Take the mixed difference

    D F = sum_S (-1)^(B-|S|) F(w_S).

This is an integer when F is integer-valued.

For a fixed prospective occurrence (selected indices in the master word), its indicator can depend on an insertion bit only if the corresponding period contains a selected letter or a letter in a required gap, or lies between an anchored selected letter and its boundary. To give a nonzero mixed difference the indicator must depend on every bit. A contiguous free block cannot touch two optional regions in a nonzero occurrence: the fixed buffer between them has more letters than the maximum pattern length and cannot be deleted. Nor can an anchored block touch any region, by the same fixed-buffer argument. Thus every occurrence from H depends on at most B-1 bits in its nonzero indicator. Its B-fold difference vanishes. More formally, discard prospective tuples whose indicator is identically zero; for any remaining tuple each forced contiguous block has a selected index interval containing at most its own length of fixed letters, which excludes spanning two optional regions, and the same holds from the boundary for anchored blocks. The required-gap constraints decompose over blocks. Therefore at least one insertion bit is irrelevant to the entire indicator. No probability or limiting integrality is needed.

For G_W the same argument shows that only tuples of windows touching all B optional regions can survive; these have one window inside each corresponding segment, in the fixed segment order. Each such window stays in its own segment because of the buffers. The contribution may therefore be computed by summing over all choices of one internal window per segment: the other internal-window choices cancel too. The mixed difference factors by multilinearity into the product of the B local signed window multisets (insertion present minus absent). Inserting one full period of a closed walk in the same phase adds exactly its edge multiset. Hence

    D F = W(U,C_1,...,C_B,V) ∈ Z.                    (1)

Here W is extended multilinearly over the edge multisets. This identity is exact, with arbitrary context values, arbitrary closed walks, and any signed linear combination of such walks in each coordinate.

## Integral top tensor and induction

For each actual edge e_j choose its own alphabet of fresh dummy symbols below all actual context/window values. The alphabets for different windows are disjoint. Let P_j(v) be the path from its dummy root to the state v by appending the K-1 letters of v, as in the preceding filtration theorem. The signed edge multiset

    Z_j(e)=P_j(tail(e))+e-P_j(head(e))

is a difference of two closed walks (append the same return path from head(e) to the dummy root). By (1),

    W_int(U,e_1,...,e_B,V) = W(U,Z_1(e_1),...,Z_B(e_B),V)

is integer-valued on every table cell. The dummy symbols have a fixed joint relative order below the real letters, so the resulting table depends only on the relative order of the actual contexts and windows, not the alphabet realization.

The telescoping coordinate replacement identity gives W-W_int as a sum of differences in a single overlap-state coordinate, with the other coordinates fixed as in the preceding proof. Summing each difference over the allowed free-window starts telescopes to boundary vertices adjacent to a neighboring window or context, hence G_W-G_{W_int} has a signed expression of degree at most B-1. Thus F-G_{W_int} is simultaneously integer-valued and representable at degree at most B-1. Induct. At degree zero, for n>=2D all contributing patterns depend only on the fixed prefix and suffix of length D; their combined integer value is the coefficient of the corresponding doubly anchored two-context pattern. For shorter n use exact-length fully consecutive doubly anchored terms with the actual integer value. The empty permutation, if included, has its separate constant coefficient.

The padding and merging at each step obey the previous length bound (b+3)D, and the final zero-degree conversion costs a factor of at most 2. First use the growth filtration, if necessary, to remove terms of degree greater than g, then perform integral extraction. This proves the claimed bound and degree preservation.

If an open-only signed expression is desired, remove each endpoint anchor by subtracting the finite sum of patterns with an extra immediately adjacent predecessor or successor, ranging over its possible ranks. Removing both costs at most two extra selected letters. This need not preserve free-block degree in that open-only syntax; the anchored conclusion above does.

## Scope and reproducibility

This proves integral signed representability, not nonnegative representability. In particular it does not contradict the quadratic nonpositive-representability obstruction in the preceding paper. The integral leading coefficients can be extracted from exact mixed insertions rather than integer programming or an assumption of rational input. The Python diagnostic tests 12 mixed differences for B=1,2,3 and K=2,3, with arbitrary signed relative-order weights and a degree-(B-1) contaminant. The proof, not this finite test, establishes the general result.

The earlier local growth filtration and independent A13 work on the classical anchored subclass remain distinct. The singleton-block classification is not claimed here as a new original. The unresolved task is positive representability at quadratic growth with the additional Mahonian distribution constraint.
