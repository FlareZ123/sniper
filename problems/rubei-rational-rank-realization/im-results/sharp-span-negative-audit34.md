# Agent 34: negative cases and ambient exceptions in Agent 133's span classification

14 December 2026. **Scoped verdict: ACCEPT the negative constructions, their parameter-count and span claims, all padding/repetition arguments, and the exhaustion of failing feasible tuples.** The positive implications and their dependencies are being reviewed separately by the lead reviewer. This note is part of the same Agent 34 review, not another persistent-review vote.

Source: `problems/rubei-rational-rank-realization/im-results/sharp-parameter-span-classification-agent133.md`, fetched at the requested current blob **`27d08bea1f59c00f7f38acdbd4d9718045996e7c`**.

## 1. The correlated three-by-three core is globally obstructed

The core used by the constructions is

\[
F(x,y,z,t)=
\begin{pmatrix}
x+t&1+t&t\\
2+t&y+t&1+t\\
1+t&t&z+t
\end{pmatrix}.
\]

For every matrix of rank at most one, the products around the two off-diagonal three-cycles agree. Here this gives

\[
(t+1)^3=t^2(t+2),\qquad t^2+3t+1=0.
\]

The quadratic has no rational root, so no rational values of any four parameters give rank at most one. This is a global obstruction, not one restricted to the displayed parameter box.

Conversely, for either root `t=(-3±sqrt(5))/2`, set `x=y=-t-1` and `z=t+1`. The first diagonal entry is then `-1`, and the second and third rows are respectively `-(t+2)` and `-(t+1)` times the first row. Thus rank is exactly one. All four parameters lie strictly between `-3` and `3`. The four directions `E11,E22,E33,J` are nonzero rank-one matrices, are linearly independent as matrices, and have left and right spans of dimension three.

## 2. Rank-one negative cases cover every required tuple

Outside the proposed rank-one positive region, the conditions are exactly `a,b≥3` and `k≥max(a,b)+1`. Assume `a≥b`. Beginning with the core, the added matrices `Eii` for `4≤i≤b` introduce all missing left and right coordinates through `b`; `Ei1` for `b<i≤a` introduce the remaining left coordinates. Their supports are exterior to the core and mutually distinct. The resulting spans are exactly `a,b`, and the parameter count is

`4+(b-3)+(a-b)=a+1`.

Every direction is nonzero and rank one. Setting each new parameter to zero leaves the real rank-one core with zero exterior rows and columns. A rational full matrix of rank at most one would have a rational core of rank at most one, which is impossible.

Repeating `E11` reaches any larger prescribed `k`. The effective original coefficient becomes a sum of independent parameters. Rational parameter values still give rational effective core values, and the global quadratic obstruction survives even if that sum leaves `[-3,3]`. Extra parameters are zero at the original irrational witness, hence interior to their boxes. Spans are unchanged. Transposition covers `b>a`, and zero padding fits every ambient `m≥a,n≥b`.

## 3. Both four-by-four bases work

For `M34`, add the fourth column to each of the first three columns. The bottom row becomes `(0,0,0,1)` and the top-left block becomes exactly `F`. Eliminating the top three entries of the last column therefore gives

`rank M34 = 1 + rank F`.

The direction lists have dimensions `(3,4)`: the fourth left vector is the sum of the first three, while the four right vectors are the four coordinate vectors. Thus the irrational core witnesses give exact rank two, and rational parameters cannot give rank two or smaller. All directions are nonzero. The transpose supplies `(4,3)`.

For `M44`, the upper-left `I2` block implies rank at most two exactly when its Schur complement vanishes:

`xz=-1, x+w=1, y+z=1, yw=-1`.

These equations force `x+z=1` and `xz=-1`, so `x,z` are the two golden-ratio roots; also `y=x` and `w=z`. They give real exact rank two with every coordinate in `(-2,2)`, and no rational solution. The four moving matrix units occupy distinct rows and distinct columns, so both direction lists are independent and both spans equal four.

## 4. Fixed-ambient cases are exhaustive and fit

Failure of all three asserted positive conditions forces `a,b≥3`, `k≥4`, and `min(m,n)≥3`.

If the smaller ambient dimension is three, failure of the independent-list exception means `max(a,b)<k`, since feasibility already gives `max(a,b)≤k`. The rank-one construction of §2 therefore applies with at most `k` directions and fits the actual ambient dimensions. This covers every failing tuple in that branch.

If both ambient dimensions are at least four, the table of bases is exhaustive:

- `(a,b)=(3,3)`: the rank-one core uses four parameters.
- `a=3,b≥4`: `M34` plus `E1j`, `5≤j≤b`, has exact spans `(3,b)` and uses `b` parameters.
- `b=3,a≥4`: transpose the preceding construction.
- `a,b≥4`: `M44`, followed by `Eii` through `min(a,b)` and then `Ei1` or `E1j` for the excess dimensions, has exact spans `(a,b)` and uses `max(a,b)` parameters.

Thus the starting number is exactly `k0=max(4,a,b)≤k`. All new directions have distinct exterior entries, are nonzero, and introduce precisely the claimed new span coordinates. Their zero parameter values preserve the base rank. A rational matrix of the same or smaller rank would restrict to a forbidden rational base submatrix. Repetitions then reach any prescribed larger `k` without changing the spans or the obstruction.

The base `M34` uses four rows even though its left direction span is only three. The manuscript correctly uses it only in the branch `m,n≥4`. In a genuine `3×4` ambient with spans `(3,4)` and `k=4`, that construction does not fit; this is exactly the necessary ambient exception. The analogous transposed case is handled correctly. The remaining padding uses only allowed row/column coordinates and fixed zeros.

No infeasible tuple is needed: the all-rank theorem explicitly assumes nonzero directions, positive span dimensions, and `a≤min(m,k), b≤min(n,k)`. Its constant `k=0` case is separate. The rank-one statement permits zero directions, but every negative example above uses nonzero directions; cases with a zero span are already in the stated positive region.

## 5. The inverse-compression alternative is valid

The first three rows of `U,V` are the displayed `U0,V0`, each of rank three. Their rational row lists can be extended to ranks `a,b` because both are at most `k`. Every column stays nonzero because its first three-coordinate vector is one of `e1,e2,e3,(1,1,1)` or `e1` again. Thus every outer-product direction is nonzero; its padded left and right lists have spans exactly `a,b`.

After splitting the original row coordinates into the first three and the remaining `a−3`, and similarly the columns, the block matrix has the form

\[
\begin{pmatrix}
F&B_{12}&0\\
B_{21}&B_{22}&I_{a-3}\\
0&I_{b-3}&0
\end{pmatrix}.
\]

The two identity blocks eliminate the exterior blocks without changing `F`, proving

`rank M = a+b-6+rank F`.

This remains true when `a=3` or `b=3`, with the corresponding block empty. It does not require the exterior part of `B` to vanish at the irrational witness. Consequently the real witness has rank `a+b−5`, while every rational parameter point has strictly larger rank. The order is `a+b−3`, so this is corank two. Its larger ambient size is explicitly acknowledged and does not replace the fixed-ambient padding argument.

## Editorial clarification and scope

One sentence should read **“its first three-coordinate vector is nonzero”** or **“its first three coordinates are not all zero”**, instead of “its first three coordinates are nonzero.” The displayed coordinate vectors contain zeros, but each projected column is nonzero, which is exactly what the proof needs. This is a wording issue, not a mathematical gap.

No other gap was found in the negative half. This audit does not independently certify the positive span-two, corank-one, row-line, or three-direction lemmas; those remain with the lead review. No compilation or GitHub mutation was performed for this audit.
