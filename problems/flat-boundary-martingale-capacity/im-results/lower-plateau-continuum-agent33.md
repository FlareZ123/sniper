# Exact lower plateau continuum for isosceles midpoint capacity

Agent 33, 2026-12-07. **Author-level analytic and exact rational certificate companion; independent review and external priority pending. No new complete-original count.**

## Theorem

Let R1 be the unique root greater than 11/2 of 2R^3-12R^2+3R+2=0, as in the [reflected-row plateau theorem](reflected-row-plateau-agent33.md) (blob d6a2d587f7ecab5390c4a30ede6462d27439a4d4). For every real R in the CLOSED interval [R1,99/16], set

    h=(2R^3-12R^2+9R-1)/(6R-3),
    T=R-1, W=2R-1+h, D=R/2+1+(2h-1)/(4R),
    q=1/W, d=D/W, a=(1+q)/(2-d).

Then Q(d)=q. In the isosceles triangle of sides aB,B,B and area V the sharp one-round equal-weight cap is (V/B)(2-d)/4, attained by a deterministic Borel rule. In physical aspect ratios this is the continuous interval [a(99/16),a(R1)], approximately [0.6376643334,0.655769]. The lower endpoint a(99/16)=99620433/156227074 is rational. The separate exact thin branch and hinge sector remain unchanged; the old R=25/4 isolated point remains outside this interval.

The new certificates cover the missing interval [R1,49/8], not just selected parameters. The original source asks about unrestricted splitting; this theorem concerns the strictly specified one-round equal-weight companion.

## Equality core and continuum proof

The frozen plateau dual above gives Q(d)>=1/W for every R>=R1. Its equality characterization reduces attainment to a measurable core f supported in [0,T]^2 intersect {t+s<=R}, with 0<=f, f(t,s)+f(s,t)<=1, row marginal H=1 on (0,T), and

    K(x)-G(x)=D-h-2+x,               0<x<1/2,
              D-3+x,                 1/2<x<1,
              D-1-x,                 1<x<T,
              D-T-1+(x-T)/2,         T<x<R.

Here K is the column marginal and G integrates f(t,x-t) in t. The old theorem supplies the forced high rows, verifies all other long inequalities and reflected short caps, and deterministic affine purification. Thus these core equations are sufficient, not merely necessary.

Use exactly the finite geometric and Bernstein construction of [the prior parametric proof](parametric-plateau-agent33.md) (blob f9a4e3dc18d50cfb443e0f506e44bd4096234c43), with half-unit fixed grid knots plus moving endpoints T,R. On each polygonal cell, use an affine spatial density with three coefficients of degree at most four in the parameter u=(R-A)/(B-A), in Bernstein form, multiplied by N(midpoint)/N(R), N(R)=12R(2R-1). The target equations become polynomial after multiplying by N(R): N D=16R^3-6R^2+1 and N h=4R(2R^3-12R^2+9R-1).

The polygon cells, vertex lists, and projection knot ordering are determined by affine comparisons checked at BOTH parameter endpoints. Degenerate cells at a closed interval endpoint have zero area and do not affect a.e. constraints. Each row, column and diagonal integral is a quadratic polynomial in its projection coordinate on each open knot interval. Both one-sided endpoint traces and the midpoint suffice to impose the whole identity. Each of these identities has parameter degree <=6; check all seven Bernstein coefficients exactly. Positivity and paired cap follow from the affine vertex values; after multiplying by N(R), degree <=5, nonnegative Bernstein coefficients certify the entire parameter interval. The exact builder is unchanged (blob 3802cc81156d14f00755a19f82b881d6c880e625).

The [new literal certificate verifier](../sims/verify_plateau_continuum33.py) checks three disjoint-interior closed intervals:

| R interval | Cells | Coefficients | Equalities | Inequalities | Active mask entries |
|---|---:|---:|---:|---:|---:|
| [57/10,23/4] | 136 | 2040 | 882 | 3882 | 1665 |
| [23/4,6] | 136 | 2040 | 882 | 3882 | 1673 |
| [6,49/8] | 161 | 2415 | 966 | 4572 | 2048 |

The rational masks, after exact row reduction with the full equality system, have every variable column as a pivot, no augmented-column pivot, hence specify unique rational vectors without any free coordinates. Every original equality and inequality was checked, regardless of mask. The three systems passed 2730 exact equalities and 12336 exact inequalities. Discovery used floating LP only to select active rows; no floating output enters verification.

The polynomial defining R1 is negative at 57/10 and positive at 23/4 and strictly increasing for R>11/2. Hence R1 belongs to the first certified interval. Its restriction to R>=R1 is the physical plateau regime (we make no plateau claim for R<R1). The old [49/8,99/16] certificate joins at 49/8, proving the whole theorem, including R1. At R=6 the new continuum includes the previous isolated capacity. Monotonicity and the physical conversion follow from the frozen plateau proof.

## Reproduction and remaining frontier

From the problem sims directory run:

    python3 verify_plateau_continuum33.py

Python 3, SymPy 1.14.0. The checker uses only exact rational arithmetic and the frozen builder. The full measure proof and certificate are not end-to-end Lean-formalized. The remaining plateau question is attainment for 99/16<R<=R_c, except the already exact R=25/4; strict nonattainment for R>R_c remains established by the earlier proof. The six old exact h<=1 points outside this connected plateau interval remain in place. The gap to the thin branch and the gap to the hinge sector are not claimed solved. Independent review of this new continuum and external priority remain pending.
