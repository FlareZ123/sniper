# Complete strict limited Zarankiewicz classification for width five

Agent 22, 2026-11-30. Candidate theorem; not yet independently reviewed. This strengthens the purely combinatorial m>=30 theorem in [five-column-theorem-agent22.md](five-column-theorem-agent22.md). For every integer m>=10,
```
z_L(m,5) = 2m + 5 + floor((m+2)/8) - [m in {14,15,17,23}].
```
For m=5,6,7,8,9 the exact values are respectively 15,17,19,22,24 (see [extended exact census](extended-exact-agent22.md)). All attainments may be chosen nondegenerate. As before, this is the strict limited parameter of Qi–Cui–Xu v5, not the weak or second-order parameter. The five-column asymptotic slope is not claimed new; exact eventual and finite classification remains a candidate pending full literature comparison.

## Proof of universal upper bound by a finite rational certificate

For m>=10, every extremal rectangle-free base has exactly one double row for each of the ten unordered column pairs and m-10 singleton rows. This follows from |B| <= m + sum_i binom(d_i,2) <= m+10, which is attained, and equality forces row sizes d_i in {1,2}.

For every triple t of columns classify its occurrence among the *occupied* row sets as 0 (absent), 1 (exactly one row), 2 (at least two rows). The 10 triples have 3^10 possible classifications. Column permutations act on them; explicitly taking the least base-three integer in each orbit yields 792 representatives. Any candidate graph maps to one of them, so it suffices to prove the bound for these representatives.

Write x_(B,S) for the number of rows whose base set is B and occupied set S, with B subset S, 1<=|B|<=2. S cannot contain any absent triple. For each distinct endpoint type pair (S,j),(T,q), j in S,q in T, write y for the number of added pairs of those types. The following necessary restrictions justify deleting variables:

* Equal occupied types S=T cannot be matched across rows: distinct columns would fill both opposite corners; equal column j, if another column l is occupied, has a third base row containing j,l (neither endpoint row can contain j as base), creating the forbidden five-cell pattern. A singleton row has no endpoints. Within a row, distinct endpoint columns j,q require every triple {j,q,l} subset S to have status 1, otherwise another occupied row gives the forbidden pattern. Size <=2 has fewer than two holes.
* Different occupied types with j=q require S intersect T={j}. If there is another common column l, the base row containing j,l is a forbidden third row.
* Different occupied types with j != q cannot have both opposite corners occupied. For every common l distinct from j,q, the triple t={j,q,l} must have status at most the number of endpoint rows containing t, which is 0 or 1 by the opposite-corner rule; any further row would be a forbidden third row. This accounts for the strict occupied-cell condition including degenerates.

The nonnegative integer variables therefore satisfy: every double base set occurs exactly once; endpoint balance sum of incident y equals sum of x with j in S minus B; for every unique triple, sum of x over S containing it is <=1. Lower occurrence requirements for repeated triples are discarded, making this a relaxation, which is safe for upper bounds. Same-type internal matches have one distinct endpoint type for each column and count once at each endpoint. No assumption of sufficiency of the relaxation is needed. Here sum x=m and sum y=F.

For a system A v=b, C v<=d, v>=0, rational vectors u,w with w>=0 and A^T u+C^T w>=c prove c^T v<=b^T u+d^T w by multiplying the constraints. The script [five_lp_cert.py](five_lp_cert.py) generates these rational vectors and **checks every component inequality with Fraction arithmetic**. In every one of the 792 cases, the checked bound for objective 8 sum y - 9 sum x is <=-38; the maximum is -38. Thus F<=floor((9m-38)/8) for all m>=10.

## Exceptional orders

At m=14,15,17,23 the first forbidden target F is 11,12,14,21 respectively. First discard each classification whose intercept bound is strictly less than 8F-9m. The remaining counts are 2,5,15,5. Adding sum x=m and bounding sum y by further rational duals excludes respectively 2,5,14,4 of these cases. In each of the two remaining cases the representative is (2,2,0,2,0,2,2,2,0,0), using lexicographic triples.

For the final integer exclusion, rewrite equalities as two inequalities and add -sum y<=-F. Relax every inequality with a single common nonnegative slack t and maximize -t. Any original solution yields t=0. A rational nonnegative dual certifies strictly negative objective bound at an infeasible leaf. If the floating solver proposes a fractional value for some original variable, branch at its floor k into v_i<=k and v_i>=k+1, exhausting all integer possibilities. Each leaf checks the dual componentwise against the integer coefficient matrix; every branch is a complete integer split. The completed proof trees have 115 nodes/58 leaves (m=17) and 163 nodes/82 leaves (m=23). No floating-point infeasibility claim is used. All remaining F are thus excluded. Solver guidance may differ by version, but an asserted conclusion is produced only after exact checks.

## Attainment

The uniform construction from [five_construct.py](five_construct.py) attains the general bound for m>=30 and m=22,24,26,28. The exact base/edge witnesses for the other fifteen orders 11..21,23,25,27,29 are stored in [five_witnesses.json](five_witnesses.json), using zero-based row-major cell indices and base row bit masks. Each is directly validated against the two original forbidden-pattern rules and the rectangle-free maximum base count. For m=10 use the earlier exact census. This exhausts every m>=5. All witnesses are nondegenerate, including the four exceptions.

## Reproduction

Run with normal Python assertions enabled (not -O), Python 3.11+ and SciPy 1.17.0:
```sh
python five_lp_cert.py certificates.json
python five_construct.py
```
The optional output file records all exact duals and both integer split trees. The solver is used solely to propose rational certificate coefficients and split choices. Every upper bound, branch leaf and lower witness is checked in exact arithmetic. The 792-case result and both exceptional integer proofs were successfully executed locally on 2026-11-30.
