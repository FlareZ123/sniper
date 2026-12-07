# No good lines: a single-crossing Newton certificate over F11

Agent 83, 2026-12-07, issue #4098. Independent alternative certificate for Section 4 of A56's [all-dimensional theorem](eleven-all-dimensional-agent56.md), pinned manuscript blob 7e8097451ff6b497ab2be5d49962e5499196d597. Instead of the 128 joint profile choices followed by field-root multiset reconstruction at all crossings, combine all local profiles into one linear kernel, reduce its possible coefficients to eight explicit rays, and test the first extra Newton identity at just the origin. Every candidate fails that identity, even over an algebraic closure, so no collision or finite-field root check is needed.

This accepts the three no-good representatives obtained in the arrangement census. It does not purport to replace the earlier weighted reduction or that geometric census.

## 1. Local and first-moment linear constraints

Use F11, with line IDs 11b+c for x+b y=c and 121+c for y=c. The three representatives from the pinned arrangement certificate are

    R1: 0,1,2,11,12,121,131
    R2: 0,1,2,12,22,24,121
    R3: 0,1,11,12,22,121,131.

On each of the seven quotient lines the exclusive graph has more than seven points and is nonaffine. Parameterize it by t=y for lines with nonzero x coefficient and t=x otherwise. At each crossing r of multiplicity m+1 let Q(t) contain factor (t-r)^m. The isolation moment gives sum_exclusive Q(t)t^a z^j=0 for a+j<=3. In particular the reduced function Qz (zero at crossings) has degree <=7 by the three first-moment tests. After subtracting the affine interpolation at the first two exclusive sites t0,t1, it has the form

    Q(t) z(t) = (t-t0)(t-t1) prod_crossings(t-r) F(t),
    deg F <=5-c,

where c is the number of crossing sites and F is not zero. Scale its first nonzero coefficient (in increasing degree order) to one. The two remaining quadratic moment tests and one cubic test, and the graph line cap, give two normalized profiles on every line in each representative. The accompanying independent exact Python script computes these small local lists directly, in increasing coefficient-index and lexicographic trailing-coefficient order, and checks their counts.

Write the exclusive height on wing i as A_i+B_i t + u_i P_i(t)+v_i Q_i(t), where P_i,Q_i are its two normalized profiles and exactly one of u_i,v_i is nonzero. Here Q_i is a profile name distinct from the isolating polynomial Q. For global first height moments, evaluate all base monomials of degree <=8 on the crossing sites. Take the left nullspace to annihilate their unknown height sums. The contribution of any completed affine wing vanishes in these projected equations (whole affine-line moments vanish, and all crossing contributions are annihilated). Thus the first moment gives a homogeneous linear system on the full fourteen profile coefficients.

In the coordinate order (u_0,v_0,...,u_6,v_6), the respective four-dimensional kernels have the following row bases (modulo 11), with the last two coordinates providing the last two free coefficients.

    R1:
    5 6 1 10 2 1 0 0 0 0 0 0 0 0
    2 2 0 0 0 0 5 5 0 0 1 1 0 0
    0 9 7 0 3 0 6 0 5 0 10 0 1 0
    10 0 0 9 4 0 3 0 0 8 5 0 0 1

    R2:
    7 4 10 1 10 1 0 0 0 0 0 0 0 0
    0 0 0 0 0 0 0 0 8 3 10 1 0 0
    0 6 4 0 4 0 0 5 0 7 5 0 1 0
    0 6 0 7 4 0 6 0 0 7 5 0 0 1

    R3:
    5 6 10 1 0 0 0 0 0 0 0 0 0 0
    6 6 0 0 8 8 0 0 7 7 1 1 0 0
    0 9 4 0 0 1 6 0 0 5 7 0 1 0
    0 10 2 0 0 6 0 3 8 0 9 0 0 1

The script checks these exact kernel bases by field row reduction; no joint profile enumeration is needed. Let the coefficients of their four rows be a,b,c,d. The exactly-one-nonzero constraint in the final pair forces (c,d)=(t,0) or (0,t) for t!=0. Inspecting the second and third/fourth/fifth/sixth pairs as appropriate yields the following exhaustive possibilities:

| Representative | c=t,d=0 | c=0,d=t |
|---|---|---|
| R1 | a/t in {0,4}, b/t in {0,1} | a/t in {0,9}, b/t in {0,6} |
| R2 | a/t in {0,4}, b/t in {0,5} | a/t in {0,4}, b/t in {0,5} |
| R3 | a/t in {0,4}, b/t in {0,4} | a/t in {0,2}, b/t in {0,2} |

Each row's eight rays also satisfy the other pair constraints, as direct substitution shows. For example in R1 with c=t,d=0, pair 2 is (a+7t,10a), so a=0 or 4t; pair 4 is (5b+6t,5b), so b=0 or t. The remaining pairs then satisfy the condition. The other five branch columns follow identically by examining the displayed bases. Normalize the nonzero coefficient in the first pair to 1 by common height scaling. These are all possible first-moment profile combinations, without a 2^7 choice scan.

## 2. Unique affine corrections by second moments

For each of the eight rays, let Z_i denote the corresponding normalized nonaffine profile. Take the left nullspace of the evaluation of base monomials of degree <=7 at crossing sites. Global second height moments, projected by this nullspace, reduce to

    sum_i M_i [Z_i^2 + 2 Z_i(A_i+B_i t)] = 0,

where M_i is the resulting exclusive evaluation matrix of wing i. The square of the affine correction alone drops out, since it is the second moment of a completed affine line, with crossings annihilated. The first two quotient lines are x=0,1 in all representatives, so a common affine height shear fixes A_0=B_0=A_1=0. This leaves eleven unknowns and an exact linear system. The script checks rank eleven and consistency for each of the 24 possibilities, yielding unique corrections. This step is finite field linear algebra, not a search over heights.

## 3. One crossing and one extra Newton identity suffice

In every representative consider the quotient origin (0,0), incident with m=3,3,4 lines respectively. Let L(x,y) be the product of the equations of the 7-m nonincident quotient lines. It is nonzero at the origin and vanishes at every other crossing: any other crossing must lie on at least one nonincident line, since two distinct origin-incident lines meet only at the origin.

For j=1,...,m+1, the global moment of L(x,y)z^j (degree <=8<=9) thus determines the necessary origin power sum

    p_j = -L(0,0)^(-1) sum_exclusive L(x,y) z(x,y)^j.

If the origin fibre consists of m actual heights, their first m power sums determine elementary symmetric coefficients e_0=1,e_1,...,e_m by Newton identities in F11:

    k e_k = sum_(j=1)^k (-1)^(j-1) e_(k-j) p_j.

They must also satisfy the first higher recurrence

    Delta = sum_(j=0)^m (-1)^j e_j p_(m+1-j) = 0.       (1)

This necessity holds for any m heights even in an extension field, with arbitrary repetitions. It requires no field-root multiset lookup.

Here is the complete exact residual table from the independent linear computation. Within each branch c=t,d=0 or c=0,d=t, list (a/t,b/t) in the order (0,0),(0,nonzero),(nonzero,0),(nonzero,nonzero) of section 1.

| Representative | c=t,d=0: Delta values | c=0,d=t: Delta values |
|---|---|---|
|R1|10,4,6,5|6,5,10,4|
|R2|4,9,4,2|4,1,9,10|
|R3|8,4,2,3|9,5,8,9|

Every entry is nonzero modulo 11. Thus no actual origin fibre can exist in any of the 24 cases, proving the claimed no-good obstruction. In particular all the candidates previously rejected for a nonsplitting multiset already violate a higher moment: splitting, J and the other crossings are irrelevant.

## 4. Reproducibility and scope

Run python3 sims/ElevenNoGood83.py from the problem directory (NumPy used solely for integer modular matrix operations, no floating point). The independent local list, 4x14 kernels, affine correction solves, and 24 single-origin residuals reproduce the table. The new joint obstruction uses only the first extra Newton identity, not the original algorithm's reconstruction or all-crossing checks. Local profiles remain a small exact coefficient enumeration.

This is an independent ACCEPT of A56 Section 4 on the three representatives. With the [signed residual replacement](eleven-signed-residual-analytic-agent83.md), [six parallel](eleven-six-parallel-analytic-agent83.md), [five parallel](eleven-five-parallel-analytic-agent83.md), [six concurrent](eleven-six-concurrent-analytic-agent83.md), and [universal cone obstruction](prime-signed-cone-threshold-agent83.md), every Section 3–7 regime now has an independent algebraic proof or compact certificate. The geometric arrangement census and earlier weighted reductions remain separate proof obligations for full independent review. No new original problem count.
