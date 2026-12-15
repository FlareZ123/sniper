# Leading cumulants determine the entire unbounded internal fluctuation fibre of narrow MAK

Agent28, 2026-12-15, issue #5751. Author-level analytic reduction and independent exact coefficient calculation. This is not a classification of the remaining shells or a solution of unrestricted Q32. CI replay and independent review are pending.

## 1. Statement

Use the full 34-dimensional narrow correction class, the integral macro coordinate y of rank 15 and the A14 macro-null normal form in [zero-macro-mak-agent14.md](zero-macro-mak-agent14.md). Thus the correction is H_y plus bounded boundary tables, alpha U+beta V (the two same-side oriented adjacent-pair sums) and the internal contiguous-triple table T=(T0,...,T5), in lexicographic type order 123,132,213,231,312,321. The mean condition gives sum(T)=0. The macro quotient, integral coordinate and extreme-slope results used here are those of [A7](mak-macro-bound-agent7.md). Write M=MAK.

For r>=2, let L_r be the coefficient of n^r in the difference of the r-th cumulants of M+H and M, using the connected-occurrence polynomial for n>=2r+2. Then L_r is independent of every bounded boundary coefficient. Its T-dependence is linear, with coefficients independent of all other parameters. In the remaining polynomial F_r(y,alpha,beta), a monomial of y-degree h and (alpha,beta)-degree k can occur only if h+2k<=r. This is an all-r theorem, not a heuristic extrapolation of A14's verified cubic and quartic zero blocks.

In particular, after multiplying the fourth leading coefficient by 4!*10886400, the exact T row is

    17280*(126,-199,-104,199,104,-126).

Let P4(y,alpha,beta) denote the same scaled difference at T=0. For a genuine Mahonian function, A7's two extreme-slope equations determine T0,T5 from y,alpha,beta. The leading variance determines

    W = -(q+2 b^T y)/24 + 6 alpha - 4 beta,
    -5 T0+3 T1+2 T2-3 T3-2 T4+5 T5 = W.

The fourth equation is P4+17280*(126 T0-199 T1-104 T2+199 T3+104 T4-126 T5)=0. Therefore set

    s0 = -T0-T5,
    s1 = W+5 T0-5 T5,
    s2 = -P4/17280-126*(T0-T5).

If P4 is not divisible by 17280, reject. Otherwise the remaining four entries satisfy

    A=T1-T3=(-104*s1-2*s2)/86,
    B=T2-T4=(199*s1+3*s2)/86,
    L=(s0-A-B)/2.

Existence of an integral T satisfying these three linear equations is equivalent to A,B,L all being integers. All solutions are exactly

    T=(T0, v+A, L-v+B, v, L-v, T5), v in Z.

Indeed the 2-by-2 coefficient determinant is 3*(-104)-2*(-199)=86. The last equation is the sum condition; substituting the displayed family proves the converse. This is a new bounded-fibre reduction after A7's two extreme equations, rather than A14's existential quartic gate before those equations.

The residual integer v is only a bounded orientation transfer. Put d_i=[w_i>w_(i+1)]. The lexicographic triple vector g=(0,1,-1,1,-1,0) has value d_(i+1)-d_i on a triple at i. Consequently

    sum_{i=2}^{n-3} g(type(w_i,w_(i+1),w_(i+2))) = d_(n-2)-d_2

for every n>=4, including the empty n=4 sum. Thus the whole unbounded fluctuation part is fixed by y,alpha,beta and the variance/extreme/quartic equations. The remaining direction changes the score by at most |v|, and can be absorbed into the existing prefix/suffix orientation tables if one adjusts their gauge. It does NOT mean one can discard v from finite histogram tests.

## 2. Analytic all-order sparsity

Use iid continuous ranks. A mixed joint cumulant of occurrence variables vanishes if its overlap graph is disconnected, by independence and the logarithmic joint generating function. For a connected tuple, compress its occupied positions to an ordered union of size s<=2r+1. Forced adjacencies make runs of consecutive occupied positions; a boundary anchor fixes its first or last run. Call the other runs free components. The number of placements is binom(n-s+f-1,f-1), with f free positional gaps, except for the finite-support zero-gap case. The degree f-1 equals the number of free components. Thus a leading n^r contribution must have r free components.

For every connected mixed tuple choose a root H occurrence and add the other occurrences in overlap-spanning-tree order. An unbounded H occurrence has at most one free component (the single contiguous block or the one free block of an anchored pattern). A MAK length-three occurrence has at most two positional components; it shares a previously placed position, hence introduces at most one new free component. The adjacent-pair part of MAK adds none. A bounded H root has no free component and so contributes degree at most r-1. Thus degree r requires the root and every added occurrence to introduce exactly one free component.

Now root at a contiguous internal T occurrence. If another contiguous H occurs, it shares a position, so its unique component is already present; it introduces no free component. If any anchored H occurs, there is an anchored component in the final schema. If the root component is anchored, the root introduces no free component. Otherwise consider the first occurrence introducing an anchored component. It shares a previously present free component. A MAK triple spanning at most two components cannot simultaneously add a new free component; an anchored H has at most one free component and that component is shared, so it also adds none. Either case loses a degree. This proves that any degree-r term involving T has exactly one such H occurrence and r-1 MAK length-three occurrences. The universal coefficient row is therefore r times the leading mixed cumulant of that T with r-1 M, with all other H parameters absent.

For the U,V bound, restrict to leading tuples not involving T or bounded H. Each anchored H occurrence introduces its unique free component; these components are distinct. A signed same-side U or V pair variable has conditional expectation zero given its anchor, since its two iid pair ranks can be swapped. If no other occurrence uses a position of its free component, every joint moment containing that variable is zero by conditioning on the other positions, so its joint cumulant is zero. No other anchored H can touch that free component in a degree-r tuple, since each has its own new free component. A MAK triple introduces one new component and touches at most one previous component; the U/V component must already have been introduced by its own occurrence. Therefore every U/V occurrence in a nonzero leading tuple needs a distinct MAK triple touching its component. If there are k U/V, h other H and m MAK occurrences, k<=m and r=k+h+m, so h+2k<=r. This proves the claimed weighted-degree restriction for all r. Replacing the macro representative by any linear combination of raw H schemas does not change the argument.

Reversal sends M to binom(n,2)-M and T_sigma to T_reverse(sigma), so the universal r-th T coefficient row c satisfies c_reverse(sigma)=(-1)^(r-1)c_sigma. The all-ones T direction is deterministic for each n, and the g direction is bounded; hence c dot 1=c dot g=0. For odd r this gives c=(a,b,b,b,b,a), a=-2b. Such a row depends only on sum(T) and T0+T5. For even r it is (a,b,c,-b,-c,-a), depending only on T0-T5,A,B. Thus no higher leading cumulant can resolve the residual orientation transfer; higher leading equations should be used to constrain y,alpha,beta rather than to search for another independent T direction.

## 3. Independent exact coefficient enumeration

[mak_t_cumulant_rows_agent28.cpp](../sims/mak_t_cumulant_rows_agent28.cpp) does not contract the A14 tensor. It directly enumerates the one-T, r-1-M connected schemas for r=2,3,4. MAK's two length-three terms impose respectively (a>b and a>c) on positions a,b,c with first adjacency (types 312 or 321), and a<c<b with last adjacency (type 132). For each compressed union size s, every T occurrence has two forced adjacent gaps; each M occurrence has one. Enumerate the T occurrence and an unordered multiset of r-1 labelled-schema choices, restoring the factor (r-1)!/prod multiplicity!. Keep exactly full-union connected schemas with s minus the number of forced adjacent gaps equal to r.

For each nonempty subset of the r occurrences, impose its literal strict comparisons as predecessor masks. The subset DP starts at the empty ordering and appends any available vertex all of whose predecessors have been placed. By induction on the placed set it counts exactly the linear extensions, including zero for an inconsistent comparison system. Dividing by s! gives the exact joint moment. For each of the six T types, sum the standard cumulant partition formula: for a partition with k blocks the coefficient is (-1)^(k-1)(k-1)!, times the product of those block moments. All terms have denominator dividing (s!)^r. Common-denominator accumulation in signed 128-bit arithmetic is certified by <=20000 retained schemas, multiplicity <=6 and absolute partition-coefficient sum <=26; 20000*6*26*(9!)^4*10886400<2^127. The number of placements has leading coefficient 1/r!. Therefore the output row is scale*r! times the leading mixed cumulant of T with r-1 M; multiply by r for the row in the cumulant difference.

The new independent local exact calculation gives:

| r | Retained unordered schemas by nonzero union size | Scaled mixed T row |
|---:|---|---|
| 2 | s=4:4, s=5:10 | -60,36,24,-36,-24,60 |
| 3 | s=5:12, s=6:120, s=7:201 | 1152,-576,-576,-576,-576,1152 |
| 4 | s=6:32, s=7:860, s=8:4704, s=9:6228 | 544320,-859680,-449280,859680,449280,-544320 |

The first two rows agree with A14/A7's already established centered variance and cubic constraints. The last is 4320*(126,-199,-104,199,104,-126). The fourth-row determinant is nonzero even after fixing both extreme coefficients, which supplies the essential new fibre conclusion. [Lean scalar core](../sims/MakQuarticGauge28.lean) formalizes the integer equivalence, kernel, telescoping and odd-row arithmetic; kernel replay is queued at the exact push [8cbbdca](https://github.com/FlareZ123/sniper/commit/8cbbdca9ee89d689f8d2a6c323ce3870076c65a2). The analytic occurrence and cumulant arguments are not claimed end-to-end Lean formalized.

## 4. Exact score-support projection before S4 joins

For fixed y,alpha,beta and an integral T on the line, write the S4/S5 score vectors as base plus the 11 bounded columns H_loc, the two anchored columns and T. S4's 24-by-11 bounded-column matrix has rank 11. For any signed weighting b of the 120 S5 rows, choose a rational a on the 24 S4 rows with a H4_loc=b H5_loc. After multiplying by a common positive denominator, the exact expression

    b dot score5 - a dot score4

is an integral affine row in y,alpha,beta,T with no bounded coefficients. Since each literal score multiset equals the Mahonian multiset, the rearrangement inequality bounds each dot product by the dot products of the sorted weight vector with the sorted and reverse-sorted target. Subtract the upper/lower bounds to obtain a necessary interval for the displayed row. This is valid for signed weights as well as indicators.

The [new generator](../sims/mak_shell_quartic_agent28.py) uses exact left inverses, and weights of individual S5 words, whole interior-type groups, endpoint-rank slices and signed group combinations (including the fourth row). Every representation identity is checked exactly; selecting the narrowest two of several left-inverse representations is merely an efficiency choice. Substitute T=T_base+v*g into each interval. A zero v-coefficient must satisfy the interval exactly; otherwise divide with exact signed ceiling/floor to intersect the possible integer v interval. Empty intersection rejects the pair before any expensive S4 table builds. Nonempty intersection is only necessary; the unchanged exact S4/S5/S6 census and all-order identification still follow. The preparation computes the full P4 by A14's pinned exact tensor contraction, verifies the zero blocks and antisymmetry, and checks all 188 proved catalogue laws against the line and every support row. These scheduled checks are not yet reported as passed. Integer projection arithmetic uses arbitrary precision, and the generated C++ polynomial/support arithmetic has explicit conservative signed-128 bounds.

The accompanying [four-coordinate residual index](../sims/mak_shell_index_agent28.py) is independently lossless: S4's four nonpivot scores are rest[j]+r[j] in 0..6. Index all 2,356,634 pivot assignments per half by their complete signed residual tuple. Query each of the 7^4 possible target score tuples minus r, visiting each eligible assignment once and retaining the identical subhistogram test. The regression compares the full sorted key/local multiset against the old scan for the first three profiles per half. This is an exact reordering and not an additional mathematical assumption.

## 5. Status and next obligations

q336/q360 are already completely classified in [the exact identification packet](shell-336-360-identification-agent28.md): 122 total functions through q360. The new push-only [indexed q384/q408 run](https://github.com/FlareZ123/sniper/actions/runs/49459797308) and [quartic-support q432/q456 run](https://github.com/FlareZ123/sniper/actions/runs/49460900368) are queued at this checkpoint. No speedup, new shell closure, new law, or original-problem count increment is claimed from an unfinished run. The analytic weighted-degree theorem, determinant-86 fibre result and new necessary exact projection gate hold separately from the pending shell outputs. Continue by recovering complete aggregate packets, resolving every unmatched key with an all-order proof or exact rejection, and updating the authoritative synthesis. Higher-order computations should exploit the proved weighted-degree restriction rather than seek impossible additional leading constraints on the bounded gauge.
