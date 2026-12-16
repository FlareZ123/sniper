# Complete distribution-equivalence classification for two-point mesh patterns on separable permutations

**Status:** exact computer-assisted candidate theorem (independent review pending), 1 December 2026. All series below count nonempty separable permutations, and the empty permutation is restored by adding 1. This is separate from the paper's narrower same-shading question.

## Theorem

There are exactly **103** distinct occurrence-distribution series among the 1024 length-two mesh patterns (512 shadings, two orientations). Of these, 59 are algebraic and 44 are non-D-finite in the size variable at every real occurrence weight t>1. Two inequivalent patterns already have different occurrence histograms at some length at most five. In particular, precisely 124 shading masks have equal distributions for their increasing and decreasing underlying patterns. These 124 pairs fall into 31 distinct distribution classes, 20 algebraic and 11 non-D-finite. These last counts reproduce the same-shading classification of Gao–Kitaev–Li–Li, arXiv:2610.08865, and refine it by algebraic type; the 103-class theorem concerns all shadings simultaneously.

A mask m is the sum of 2^(3i+j) over shaded cells (i,j), where i is the horizontal position gap and j the vertical value gap, each 0,1,2. Reduce a decreasing pattern to increasing by vertical reflection (i,j)->(i,2-j). For increasing patterns, transpose and rotation by 180 degrees, and their composition, preserve the distribution. Write o(m) for the least integer in the orbit under these four operations. The exact equivalence rule: two masks (after vertical reflection for a decreasing pattern) have equal distributions iff their orbit minima belong to the same group in the table below.

## Proof and reproducible certificate

The universal catalytic recurrence in `catalytic-distribution-agent14.md` is an exact recurrence for the occurrence histogram at each n. The algebraicity dichotomy in `algebraic-dichotomy-agent14.md` supplies the exact proper polynomial system for each algebraic mask. There are 168 four-symmetry orbits (including 122 algebraic ones). Compute the histograms for all representatives through n=5. This partitions them into 103 groups. Thus inequivalence of distinct groups is an exact finite integer test; no conjectural inference of equality is made from histogram agreement.

Of the 34 groups containing more than one representative, 32 are algebraic and two non-D-finite. The latter are proved directly below. For the algebraic groups, the following reduction and elimination provides an all-length proof. Scripts: `../sims/reduce_system.py`, `../sims/equivalence.py`; requirements Python 3, SymPy, NetworkX, and `mesh_dp.py`, `mesh_algebraic.py`. From the finite proper system:

1. Delete state variables with no finite tree by the least Boolean fixed point of the grammar (start at leaf states and close under binary rules).
2. Iteratively identify state variables with identical leaf terms and identical multisets of unordered child-class pairs carrying each t-shift. Refine starting with the leaf term; the successive partitions are nested because replacing child classes by finer classes cannot merge distinct signatures. At stability the corresponding series are identical by induction on x-degree, and the resulting system still has the unique solution with every unknown of zero constant term. Delete variables unreachable from the output. The entire reduced systems for masks 22 and 28, including the output, are literally identical.
3. For each member of each of the other 31 algebraic multi-orbit groups, adjoin z=the output series. Eliminate linear unknowns when their linear coefficient is a nonzero element of Q(x,t); clearing denominators preserves polynomial identities at the formal solution over Q(t)((x)). Compute the elimination ideal over Q(x,t) by exact Groebner bases, using grevlex and FGLM to lex if zero-dimensional and lex otherwise. Extract a nonzero polynomial in z, squarefree and monic over Q(x,t). Factor it over Q(x,t). Exactly one irreducible factor remains after testing the exact histogram coefficients through n=9 at t=2 against the denominator-cleared factor. Any factor failing this test cannot vanish identically as a formal series in x,t. The product vanishes in the integral domain Q(t)((x)), so the sole surviving factor is an annihilating polynomial. This does not assume uniqueness of a root based only on the prefix.
4. In all 31 groups the normalized surviving polynomials are identical within the group. Their x-valuation of P_z(x,t,f(x,t)) (for the denominator-cleared P) is at most 4, as witnessed by the first nonzero coefficient at t=2. To see why this proves equality, suppose f != g are two formal series with the same P. In Q(t)[[x]][z], monic division by z-f gives P=(z-f)A; evaluating at g and using the domain property gives A(g)=0, hence P=(z-f)(z-g)B. Differentiating gives P_z(x,t,f)=(f-g)B(x,t,f). The valuation of the right side is at least ord_x(f-g), because B has formal power series coefficients, no negative x-powers. But f and g agree through n=9 (and already through n=5), so ord_x(f-g)>=10, a contradiction. This is an exact certificate for the entire formal series, not only the first nine terms.

The reproducible command `python equivalence.py --run algebraic-certificates.jsonl --timeout 120 --workers 4` computes only the elimination certificates needed for the theorem. Then `python equivalence.py --compare algebraic-certificates.jsonl` checks all counts, system identity, common annihilating polynomials and derivative bounds, and the full 124-pair classification. The initial wider run produced 118 successful certificates for 122 algebraic symmetry representatives; four timed out (19,22,28,30), but 19 and 30 are singleton groups and 22/28 use exact reduced-system identity instead. No timeout is used as evidence of equality. The run of the final comparison returned:

```
103 classes, 59 algebraic, 44 non-D-finite; 31 elimination equalities, one exact system identity, two direct identities
124 same-shade pairs in 31 classes (20 algebraic, 11 non-D-finite)
```

### Two non-D-finite identities

Use the canonical alternating n-ary tree (maximal direct or skew decomposition into at least two indecomposable children); equivalently iterate the first-cut binary recurrence. The coordinates U,V below are the one-point window counts from the universal recurrence, and K the two-point count. All leaf values are U=V=1, K=0.

* Masks 37 and 97: both have A=SW and B=NW, with the same U,V. At a direct root with children indexed left to right, U=U_1, V=sum V_i and K=K_1+U_1 sum_{i>1} V_i. At a skew root, U=sum U_i, V=V_1, and K=K_1 for 37 versus K=K_r for 97 (r children). Induct jointly on (U,K), separately for direct and skew root classes including a singleton. At a direct root the first child's joint (U,K) has the same distribution by induction, while the other children's V marginals are identical even pointwise (same masks); summing over independent choices of children yields equality. At a skew root reverse the list of child sizes and use the same (U,K) distribution for the distinguished child and same U distribution for all others. Thus both joint laws agree for every size and root type. The U,V,K joint law need not agree.
* Masks 101 and 325: both have K=0 at a skew root; thus K=0 in the direct-indecomposable left child of every canonical direct cut. Both have K=U_left V_right at a direct cut (the potential K_left term for 101 vanishes). The same U=SW count is used in each, and V is NW for 101 and NE for 325. For arbitrary separable right children the NW and NE marginal counts are equal in distribution, e.g. by vertical/horizontal reflection exchanging the corners and preserving separability. Independent choices of the two children prove the identity.

All remaining non-D-finite groups consist of one symmetry orbit. The algebraicity count follows from the earlier dichotomy. This completes the proof of the theorem.

## Full table of distribution classes

Each row lists the orbit minima of an increasing-pattern distribution class. A=algebraic, N=non-D-finite. All decreasing masks use vertical reflection first.

| Type | Orbit minima |
|---|---|
| N | 0 |
| N | 1 |
| N | 2 |
| A | 3, 18 |
| N | 4 |
| N | 5 |
| N | 6 |
| A | 7, 13 |
| N | 10 |
| A | 11 |
| N | 12 |
| N | 14 |
| A | 15, 71 |
| N | 16 |
| N | 17 |
| A | 19 |
| N | 20 |
| N | 21 |
| A | 22, 28 |
| A | 23, 263, 269 |
| A | 26 |
| A | 27, 43 |
| A | 29 |
| A | 30 |
| A | 31, 47, 103, 107, 109, 327 |
| N | 33 |
| N | 34 |
| A | 35, 41 |
| N | 37, 97 |
| N | 38 |
| A | 39, 45, 54, 60, 99, 105, 114 |
| N | 40 |
| N | 42 |
| N | 44 |
| N | 46 |
| A | 49, 259 |
| A | 50, 56 |
| A | 51, 57 |
| A | 53, 113 |
| A | 55, 121, 295, 301, 355 |
| A | 58 |
| A | 59 |
| A | 61, 115 |
| A | 62, 122 |
| A | 63, 123, 359, 365 |
| N | 68 |
| N | 69 |
| N | 70 |
| N | 78 |
| A | 79 |
| N | 84 |
| N | 85 |
| A | 86 |
| A | 87, 271 |
| A | 94 |
| A | 95, 111, 335 |
| N | 98 |
| N | 101, 325 |
| N | 102 |
| N | 106 |
| N | 108 |
| N | 110 |
| A | 117 |
| A | 118, 124, 167, 173 |
| A | 119, 125, 183, 303, 363 |
| A | 126, 175, 231 |
| A | 127, 191, 367 |
| N | 161 |
| A | 163 |
| N | 165 |
| N | 170 |
| A | 171 |
| N | 174 |
| A | 177 |
| A | 179 |
| A | 181 |
| A | 186 |
| A | 187 |
| A | 189 |
| A | 190 |
| N | 229 |
| N | 238 |
| A | 239, 351 |
| A | 245, 287, 343 |
| A | 247, 319, 375, 379, 381, 431 |
| A | 254 |
| A | 255, 383, 447, 495 |
| N | 257 |
| N | 261 |
| A | 267 |
| N | 273 |
| A | 275 |
| N | 277 |
| A | 279, 285 |
| A | 283 |
| A | 291, 297 |
| A | 299 |
| A | 307, 313 |
| A | 311, 317, 371 |
| A | 315, 427 |
| N | 341 |
| A | 443 |
| A | 511 |

## Same-shading pairs

The table below gives the 31 classes of masks m for which 12 with mask m and 21 with mask m are equidistributed. Each row is a full list of such masks with this distribution, not merely symmetry representatives.

| Type | Masks |
|---|---|
| N | 0 |
| N | 2, 8, 32, 128 |
| N | 5, 65, 260, 320 |
| A | 7, 73, 292, 448 |
| N | 16 |
| A | 18, 24, 48, 144 |
| N | 21, 81, 276, 336 |
| A | 23, 89, 308, 464 |
| N | 40, 130 |
| N | 42, 138, 162, 168 |
| A | 45, 105, 135, 195, 300, 360, 390, 450 |
| A | 47, 203, 327, 333, 357, 422, 453, 488 |
| A | 56, 146 |
| A | 58, 154, 178, 184 |
| A | 61, 211, 376, 406 |
| A | 63, 219, 365, 438, 455, 504 |
| N | 97, 133, 268, 322 |
| A | 113, 149, 284, 338 |
| A | 121, 151, 316, 466 |
| N | 170 |
| A | 173, 227, 362, 398 |
| A | 175, 235, 430, 490 |
| A | 186 |
| A | 189, 243, 378, 414 |
| A | 191, 251, 367, 446, 463, 487, 493, 506 |
| A | 247, 253, 379, 381, 382, 415, 445, 471, 478, 499 |
| A | 255, 383, 447, 479, 495, 503, 507, 509, 510 |
| N | 325 |
| N | 341 |
| A | 343, 349, 373, 469 |
| A | 511 |

## Explicit expressions for the four algebraic same-shading classes not matched to published displayed expressions

Let F=F(x) be the unique zero-constant-term root of F^2+(x-1)F+x=0, L=(F+x)/2=F/(1+F), I=(F-x)/2. Write Z for the desired nonempty distribution series.

* Mask 18: put B=F(xt). Then Z is the unique zero-constant-term root of `B Z^2 + (x(1+B)-1) Z + x(1+B)=0`. Derivation from the reduced system: B=2Y5+xt, A=Y2+x, Y3=AB, Y2=(Y3+x)Z, Z=A(1+B). Substitute and obtain the displayed quadratic.
* Mask 23: let G be the unique zero-constant-term root of `L G^2+(L+xt-1)G+xt=0`. Then `Z=x(1+F)(1+G/(1-F))`. In the reduced system, the unweighted variables Y1+x+Y3+Y6 sum to F and Y6=xF. Put G=xt+Y5+Y7+Y9. Y5=F(G-Y5)=LG, Y7=Y5 G, Y9=xt G, yielding the G quadratic. The remaining variables satisfy Y0=F Y2, Y2=F Y0+(x+Y6)G, and Z=Y0+x+Y2+Y6. Solve the linear pair to obtain the expression.
* Mask 58: Z is the unique zero-constant-term root of `Z^2+(xt-1)Z+x=0`. In the reduced system D=Y0+Y2=Z(Y1+xt), Y1=(D+x)Z, Z=x+D+Y1, hence Z=x+Z(Z+xt).
* Mask 113: put `T=xt/(1-(I+xt)(1+F))`. Then `Z=(1+F)(x+FT)`. The unweighted Y4=I. Set T=Y1+xt; equations Y2=FT and Y1=(I+xt)(Y1+Y2+xt) give T. Also Y0=L(Y0+Y2+x), Z=Y0+Y2+x=(1+F)(Y2+x).

Variable names correspond to the explicit equations output by `python reduce_system.py MASK`. The four formulas prove all-size enumeration. They are not inferred from matching coefficients.

## Comparison with source paper and remaining review

Gao, Kitaev, Li and Li, *Distributions of mesh patterns of short lengths on separable permutations*, arXiv:2610.08865 (5 Oct 2026), DOI 10.1016/j.dam.2026.10.006, §5, report 124 same-shade pairs in 31 classes, 17 classes enumerated, and 14 classes whose distributions remain to be enumerated. The exact same-shade counts agree with the independent all-mask proof above. The non-D-finite theorem proves that 11 of the 31 cannot have the kind of algebraic generating function displayed in the source; all 11 have the exact universal catalytic recurrence, and a coefficient-extraction formula is provided separately in the moment theorem. The 20 algebraic classes have effective proper polynomial systems, including the four compact formulas above.

The source PDF text is available but attempts to retrieve table/diagram images returned cache misses. Hence the diagram-label crosswalk is **not** certified. As a secondary check, the script `../sims/source_crosswalk.py` evaluated the printed expressions at t=2, to size 8, and compared to the 20 algebraic same-shading classes; 16 distinct expressions matched. The matches (least mask of the row in the same-shading table) are: Theorems 8/11/14→255, 9/13→247, 10→511, 12→63, 15→191, 16→121, 17→56, 18 eq. (32)→343, 19 eq. (37)→7, 20/25/26→45, 21→186, 22→189, 23/24→47, 27 eq. (61)→175, 28→61, 29→173. The four unmatched algebraic masks are 18,23,58,113. Printed equation interpretations and missing diagram labels prevent treating this as a rigorous one-to-one mapping of the 17 classes (or claiming an error in the paper); these are finite-prefix comparisons only. Nevertheless the theorem classifies every pattern, gives exact formulas or recurrences for every original unresolved case, and separates the intrinsic nonalgebraic obstruction from the algebraic enumeration task. Independent review, exact label crosswalk, and literature priority are still required before counting the original problem as solved.
