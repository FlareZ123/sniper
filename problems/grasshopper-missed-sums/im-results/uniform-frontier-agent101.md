# Uniform excess bounds and finite dependency horizons for grasshopper rows

Agent 101, 2026-12-14. Author-level new structural results. These theorems do not prove that the ordinary or greedy construction has infinitely many missed sums. They strengthen the previously established eventual triangular-band theorem by controlling **every term of every row**, and remove periodic-tail discovery from exact finite-frontier computation.

## 1. Definitions and conclusions

Let `T(n)=n(n+1)/2`. In row `i`, let `F` be the union of the positive partial sums of rows `1,...,i-1`. At an event boundary the current used set has size `n`, its sum is `s`, and `k` is the least unused positive integer. An ordinary event appends the least unused `q != k` such that `s+q` and `s+q+k` are outside `F`, and then appends `k`. Thus necessarily `q>k`. A greedy event instead appends `k` alone when `s+k` is outside `F`, using an ordinary event otherwise. A precise variant first appends `mex(F)` and then follows its ordinary or greedy rule. These are the four constructions in the existing [periodic-tail manuscript](../im-results/periodic-triangular-tails-agent101.md), whose definitions follow the cited grasshopper OEIS entries and the barrycade source.

Write `s_i(n)` for the nth partial sum and `E_i(n)=s_i(n)-T(n)`. The results below are uniform over all four variants.

**Theorem A (all-index quadratic excess).** For every `i>=1` and `n>=1`,

```
0 <= E_i(n) <= 512 i^2.
```

Moreover,

```
sqrt(2 s_i(n)) <= n+4i-2,
E_i(n) <= 2 i n+8i^2.
```

The constant 512 is deliberately not optimized. At every complete event boundary the stronger exact charging inequality is

```
E_i(n) <= 2 |F intersect [1,s_i(n)]|.
```

**Theorem B (explicit entry into the tighter band).** For every `i>=1` and every `n>=4096 i^2`,

```
0 <= E_i(n) <= 2(2i-1)^2 = 8i^2-8i+2.
```

This improves the earlier eventual constant `3(4i-2)^2` and supplies an explicit quadratic onset in the row number. Eventual periodicity remains the earlier theorem; the new arguments neither assume periodicity nor bound its period.

**Theorem C (finite dependency horizon).** For positive integers `R,N`, the first `R` rows through the value `T(N)` can be computed exactly by simulating row `j` only through

```
H_j = T(N+R-j),   1<=j<=R.
```

The needed earlier-row membership tests never exceed `H_(j-1)`. For ordinary and greedy grasshopper, this gives a terminating algorithm using only finite prefixes to decide every globally missed value up to any specified `X`. The largest necessary horizon is `O(X^2)` under the elementary worst-case bound on row starts; the naive implementation is polynomial in `X`.

**Theorem D (optimal quadratic order).** Put `B_i=sup_(n>=1) E_i(n)`. For each of the four variants,

```
pi^2/8 <= limsup_(i->infinity) B_i/i^2 <= 512.
```

In particular no uniform `o(i^2)` upper bound is possible. There is also an exact finite packing inequality: for any `r` distinct rows and any positive integer `n`,

```
max_i E_i(n) >= r n-T(n);
in particular, max_i E_i(r) >= r(r-1)/2.
```

For the finite inequality, the first `n` sums of the `r` rows are `rn` distinct positive integers, all at most `T(n)+max_i E_i(n)`. For the sharper asymptotic constant, suppose instead that `E_i(n)<=C i^2` for every `n` and all sufficiently large `i`. Row `i` then contributes at least `sqrt(2(X-Ci^2))-2` points below `X` whenever `Ci^2<=X`. Summing and comparing with the area of a quarter ellipse gives

```
X >= [pi/(2 sqrt(2C))] X-O(sqrt(X)),
```

so `C>=pi^2/8`. This proves the lower limit claim, while Theorem A gives the upper limit.

The [quadratic necessity and sharpness note](quadratic-excess-necessity-agent101.md) gives the full proof, a count of rows whose global excess cap is at most a specified value, and an exact sharpness construction for a broader class. That construction partitions all positive integers into strictly increasing rows with `0<=E_i(n)<=ceil((pi^2/8)i^2)`. Its increments are not asserted to be permutations, and it does not follow a grasshopper rule. Thus the quadratic order is optimal for grasshopper; the limiting constant is sharp only in the stated broader class. Excess bounds and disjointness alone cannot force missed sums.

## 2. Elementary facts

Distinct positive entries imply `s_i(n)>=T(n)`. The number of partial sums of any row not exceeding `x` is at most `sqrt(2x)`, so

```
A_F(x):=|F intersect [1,x]| <= (i-1)sqrt(2x).
```

Existence of each event follows from the zero density of this finite union, or from the following explicit argument. In any interval of `Q` consecutive integers, one row has at most `1+sqrt(2Q)` partial sums: if it has `a` of them, the `a-1` intervening distinct positive increments sum to at least `T(a-1)`. At a boundary with `n` used entries and `r=i-1` older rows, among `1,...,Q` at most

```
n+1+2r(1+sqrt(2Q))
```

candidates are excluded by being used, being `k`, or failing one of the two collision tests. For

```
Q=2n+8r^2+4r+4,
```

the inequality `2r sqrt(2Q)<=Q/2+4r^2` makes this exclusion count at most `Q-1`. A valid jump exists. Every event consumes the least unused integer; hence each row eventually uses every positive integer.

Each event adds at most two terms. After `e` events, the least unused integer is at least `e+1`; a precise initial term only shifts the term count by one. Consequently, in all four variants,

```
a_i(j) >= floor(j/2)   (j>=1).
```

For `j=1` this is harmless; for either term of a later pair it follows by counting completed events before that pair. This lower bound does not require the earlier rows to have any asymptotic form.

## 3. Cumulative obstruction charge

For a finite distinct-entry prefix `a_1,...,a_n`, let `R_j` be the number of as-yet unused positive integers smaller than `a_j`, immediately before selecting it. Let `Inv_n` count ordinary inversions among these `n` entries. Then

```
sum_(j=1)^n R_j = E_i(n)+Inv_n.                         (1)
```

Indeed `R_j=a_j-j+#{l<j:a_l>a_j}`; summing proves (1).

Consider an ordinary pair `q,k` beginning at partial sum `s`. Its first rank cost is `1+J`, where `J` counts unused candidates strictly between `k` and `q`; the second rank cost is zero. Every one of these `J` candidates `u` was rejected because either `s+u` or `s+u+k` lies in `F`. Both possible blocking points lie strictly between `s` and the event's final sum `s+q+k`. Each `F` point can block at most two candidates, one for each translation. The open intervals belonging to different completed events are disjoint.

Every completed pair also supplies the distinct inversion `(q,k)`. These inversions cancel the mandatory rank costs 1 in (1). Greedy single insertions have zero rank cost. A precise initial `m=mex(F)` has rank cost `m-1=A_F(m-1)`, and its charging interval precedes every event interval. Therefore at a complete event boundary,

```
E_i(n) <= 2 A_F(s_i(n)).                                (2)
```

If the prefix ends after the first term `q` of a pair, there is one uncancelled mandatory rank cost. If the pending second entry is `k`, the same disjoint-interval argument gives

```
E_i(n) <= 1+2 A_F(s_i(n)+k),    k<=n.                    (3)
```

The complete-boundary case is also bounded by the right side of (3) with `k` replaced by `n`. Set `r=i-1` and `z=sqrt(2(s_i(n)+n))`. From (2)-(3),

```
z^2 <= (n+1)(n+2)+4rz.
```

The positive quadratic root satisfies

```
z <= 2r+sqrt(4r^2+(n+1)(n+2)) <= n+4r+2.
```

It follows that

```
sqrt(2s_i(n)) <= n+4r+2 = n+4i-2,                       (4)
E_i(n) <= 1+2r(n+4r+2) <= 2in+8i^2.                    (5)
```

This estimate is cumulative: a rejected candidate is charged to an earlier partial sum inside the same event interval. Summing a separate pointwise jump bound would lose the needed dependence on `i`.

## 4. Linear onset of a bounded jump window

Fix row `i`, put `r=i-1`, and let

```
B=6r+2 <= 6i.
```

At a current event boundary `n>=24i`, every older-row partial sum at least `s+1>=T(n)+1` has term index `t>n-4i`. This follows from (4): if it had index `t`, then its square-root coordinate is at most `t+4i-2`, whereas it is greater than `n`.

Consecutive older sums in either candidate interval

```
[s+1,s+n+B],    [s+k+1,s+k+n+B]
```

are therefore separated by more than `(n-4i)/2`, using `a_i(t+1)>=floor((t+1)/2)>=t/2`. Four points would span more than `3(n-4i)/2`. But

```
n+B-1 <= n+6i-1 < 3(n-4i)/2     when n>=24i.
```

Thus each of these intervals contains at most three points from each older row. Among `1,...,n+B`, at most `n` candidates are used, one is `k`, and at most `6r` are collision-blocked. Their total is `n+B-1`, so the least valid jump obeys

```
q <= n+B,       at every event boundary n>=24i.          (6)
```

The greedy direct insertion is smaller still.

## 5. Proof of the all-index quadratic band

Let `n0` be the first event boundary with `n0>=24i`; then `n0<=24i+1`. By (5),

```
E0:=E_i(n0) <= 58i^2.
```

Let `h0` be the number of used values greater than `n0`, equivalently the number of holes in `[1,n0]`. For any prefix with `h` holes and extras, its excess is at least `h^2`: the least possible extra distances are `1,...,h`, and the least possible hole distances are `0,...,h-1`. Hence

```
h0^2 <= E0,     h0<=8i.
```

At every later term count `j>=n0`, an extra value greater than `j` either was already used at `n0`, or was selected afterward. By (6), the latter lies in `(j,j+B]`. Therefore there are at most

```
H:=h0+B <= 14i
```

extras and at most `H` holes at every such `j`.

At an event boundary `n>=n0+2H`, look back `H` events to the boundary `n'`. Since each event has length at most two, `n'>=n-2H>=n0`. There were at most `H` unused integers at most `n'`; the next `H` events consume all of them, because every event consumes the least unused integer. Thus the current least unused integer exceeds `n'`. Including a possible intermediate first term of a pair, at every term count

```
j>=n0+2H+1
```

every hole in `[1,j]` is at least `j-2H`.

Decompose the excess into extra distances above `j` and hole distances below it. The total distance of old extras is at most their original total distance above `n0`, hence at most `E0`. New extras contribute at most `B^2`. Holes contribute at most `2H^2`. Consequently,

```
E_i(j) <= E0+B^2+2H^2
        <= (58+36+392)i^2
         =486i^2 <512i^2.                               (7)
```

Before this range, `j<n0+2H+1<=52i+2<=54i`, so (5) gives `E_i(j)<=116i^2`. This proves Theorem A for every term, with no tail hypothesis.

**Uniform triangular-cell corollary.** For every R, each right triangular cell `[T(n),T(n+1)-1]` with `n>512R^2` contains exactly R points from the first R rows, one from each. The nth point of row i<=R lies in that cell because its excess is at most 512R^2<n+1. Its preceding point is strictly before T(n), since `T(n-1)+512R^2<T(n)`, and its following point is at least T(n+1). The threshold controls all first R rows simultaneously, but it does not assert that every row relevant at a birth frontier is among such a small R.

## 6. Explicit entry into the tighter eventual band

Put `B=512i^2`, `b=2r+2=2i`, and `w=b-1=2i-1`. At an event boundary `n>=2048i^2`, the current row has `E_i(n)<=B`, so its least unused value satisfies `k>=n-B`: a missing value at most `n` and any extra value at least `n+1` already contribute at least `n+1-k` to the excess.

Every earlier row also has excess at most `B`. All its partial sums at least `s+1>=T(n)+1` have term index at least `n`, because

```
T(n-1)+B < T(n).
```

Their consecutive gaps are therefore at least `n+1-B`. Restrict replacement candidates to the interval `[k+1,n+b]`. Each of the two collision intervals obtained by adding `s` or `s+k` has diameter at most `B+b-1`, and

```
B+b-1 < n+1-B.
```

Thus each collision interval contains at most one point of each earlier row, for at most `2r` blocked candidates in total. There are `n+b-k` candidates; at most `n-k+1` are already used, because every integer below `k` is used. At least `b-1=2r+1` unused candidates remain, so one is unblocked. Hence `q<=n+b` for every such event. At the index `j=n+1` where this `q` is selected, it satisfies `q<=j+w`. Direct greedy entries and pending second terms satisfy the same selection-index bound.

Let `n1` be the first boundary at least `2048i^2`, so `n1<=2048i^2+1`. Every value used by then is at most `n1+E_i(n1)<=2560i^2+1`: an individual extra distance cannot exceed the total excess. For every term count `j>=2561i^2`, all old values are therefore at most `j`, while each value selected after `n1` is at most its selection index plus `w`. The current maximum used value is at most `j+w`.

At a complete event boundary `n>=2561i^2` there is a stronger fact: the maximum used value is at most `n+w-1`. Every earlier selection index `t<=n-1` contributes at most `t+w<=n+w-1`, old values are at most `n`, and the last term of the completed event is a least unused value no greater than `n`. Consequently the number `c` of extras, and also of holes, is at most `w-1` at every such boundary.

At a boundary `n>=2561i^2+2w`, look back `w` events to a boundary `n'>=n-2w`. Every hole at most `n'` is consumed during those events, because each event consumes the least unused value. Thus every current hole is greater than `n-2w`; its distance below `n` is at most `2w-1`. The extras have distinct distances at most `w` (a conservative bound), and the holes have distinct distances at most `2w-1`. Therefore

```
E_i(n) <= [cw-c(c-1)/2] + [c(2w-1)-c(c-1)/2]
        = c(3w-c)
        <= (w-1)(2w+1)
        = 2w^2-w-1.
```

If the next term is the first member `q` of a pair, its selection index is `j=n+1` and `E_i(j)-E_i(n)=q-j<=w`. Hence its excess is at most `2w^2-1`. Completed boundaries and intermediate first terms are both bounded by `2w^2`. Finally,

```
4096i^2-1 >= 2561i^2+2w
```

for every `i>=1`, so the argument applies even to the boundary immediately preceding an intermediate term at the stated onset. This proves Theorem B with `2w^2=2(2i-1)^2`.

## 7. Exact finite dependency horizons

Suppose row `j` is required only through value `H_j=T(M)`. Whenever a prospective first sum `s+q` is at most `H_j`, the least unused value satisfies

```
k<=n+1<=M+1,
```

because the current sum is at least `T(n)` and no greater than `T(M)`. Thus its companion test is at most

```
s+q+k <= T(M)+M+1 = T(M+1).
```

A direct greedy test uses no larger horizon. A special initial mex can be determined up to `H_j` by the earlier cover through that same value. If all candidate first sums at most `H_j` fail, the row has no further point at most `H_j`; there is no need to find its later next entry.

For `H_j=T(N+R-j)`, all earlier rows were simulated through at least `H_(j-1)=T(N+R-j+1)`. Therefore every membership query needed by row `j` is exact. Induction on `j` proves Theorem C. The last row's partial sums are exact through `T(N)`, and so are all earlier rows there. No statement about any uncomputed tail is used.

For ordinary grasshopper, `m_1=2` and each subsequent first entry is the least free pair start; since each row occupies its first two consecutive sums, `m_(i+1)>=m_i+2`. Hence `m_i>=2i`. For greedy grasshopper, `m_1=1`, `m_2=4`, and the stronger spacing lemma in Section 8 gives `m_(i+1)>=m_i+4` thereafter, so `m_i>=4i-4` for `i>=2`. To classify globally missed values up to `X>=2`, one may therefore take

```
R=floor(X/2)          for ordinary grasshopper,
R=floor(X/4)+1        for greedy grasshopper.
```

Take `N` with `T(N)>=X+1`; the largest finite horizon is at most `T(N+R-1)=O(X^2)`. The stronger greedy cutoff halves the leading coefficient of the worst-case number of relevant rows and quarters the leading coefficient of this horizon, without any statistical assumption on actual first entries.

A practical implementation doubles `R` from 1, clamping the greedy value at `floor(X/4)+1`. After each exact finite run it asks whether any free pair starts at a value at most `X`; if none does, every later first entry exceeds `X`, and every uncovered value at most `X` is permanently missed. Reaching the proven greedy row cutoff is also a sufficient termination condition. At worst the elementary bounds above terminate the search. With dense occupancy and a literal candidate scan, memory is `O((sqrt(X)+R)^2)` and arithmetic-operation time is `O(R(sqrt(X)+R)^3)`, hence polynomial. These are deliberately conservative bounds; no complexity claim depends on a guessed statistical growth rate of first entries.

The accompanying standard-library checker implements ordinary and greedy modes. It reconstructs the earlier 215 ordinary misses below 3050 using only 5,265 stored prefix points and maximum horizon 10,011; it reconstructs the 186 greedy misses below 2912 using only 5,154 stored points and maximum horizon 9,730. These matching values validate the new finite dependency implementation against the earlier exact infinite-row certificates; they are not new count records or an infinitude proof.

## 8. Local sufficient conditions for permanent new misses

These short lemmas isolate a concrete remaining frontier question.

**Greedy first-entry spacing.** For a greedy row starting at `m>=4`, the first two partial sums are `m,m+1`. The point `m+3` is occupied after the row is added: it either was previously occupied or is reached by the next direct entry 2. Thus neither `m+2` nor `m+3` can begin a later free pair, and `m_(i+1)>=m_i+4`. Since `m_1=1` and `m_2=4`, this proves `m_i>=4i-4` for `i>=2`.

**Greedy free-triple lemma.** If a greedy row begins at `m>=4` and `m+2` was not previously occupied, then `m+2` is permanently missed. After appending `m,1`, the least unused entry is 2. If `m+3` is free, the direct greedy step occupies it; otherwise it was already occupied. The current row cannot hit `m+2`. No later row can start before `m+2`, and a start at `m+2` is forbidden by the occupied `m+3`. Thus every later first entry exceeds `m+2`.

Consequently, a proof of infinitely many free triples at greedy row starts would prove the greedy conjecture. If its missed set is finite, every sufficiently late first free pair must be immediately followed by an older occupied point.

**Greedy seven-position obstruction.** Let `F` again denote the earlier-row union. Suppose a greedy row starts at `m>=8`, the point `m+2` and exactly one of `m+3,m+4` belong to `F`, while `m+5,m+6` do not. Then `m+5` is permanently missed. If `m+3` is old occupied, the row replaces blocked entry 2 with `3,2`, reaching `m+4,m+6`. Otherwise it accepts direct entries `2,3`, reaching `m+3,m+6`. In both cases the prefix from `m` through `m+4` is occupied, and `m+5` is free immediately before occupied `m+6`.

**Greedy one-point obstruction.** If a greedy row starts at `m>=8` and

```
F intersect [m,m+25] = {m+2},
```

then the next four starts are `m,m+4,m+8,m+12`, and `m+17` is permanently missed. The forced partial sums, written relative to `m`, are:

| Row | Relevant forced partial sums |
|---|---|
| A | `0,1,3,6,10,15,21` |
| B | `4,5,7,11,14,19,25` |
| C | `8,9,16,18`, with every later sum at least `23` |
| D | `12,13,20,22` |

Together with the old point at 2, these cover every position from 0 through 16; position 17 remains free before occupied 18. The [local obstruction note](greedy-single-seed-obstruction-agent101.md) proves each forced choice, including the lookahead to 25 needed to exclude an intervening point of C at 22.

Therefore finite greedy missedness would require, at every sufficiently late start `m`, both `m+2 in F` and `F intersect [m+3,m+25]` nonempty. It would also require the membership indicators at `m+3,m+4` to agree whenever `m+5,m+6` are both free. These are necessary local conditions; no infinite recurrence of any prohibited pattern is claimed.

**Ordinary free-seven lemma.** If an ordinary row begins at `m>=4` and all of `[m,m+6]` was free, then `m+5` is permanently missed. Its first four entries are `m,1,3,2`, so it occupies `m,m+1,m+4,m+6`. The next row begins at `m+2` and then occupies `m+3`; its later sums are at least `m+6`. The point `m+5` remains free between occupied `m+4` and `m+6`, and no subsequent row can start there or hit it from below.

Infinitely many such seven-point runs would prove the ordinary conjecture. Neither the uniform excess bound nor the finite-horizon algorithm presently proves that these particular local configurations recur infinitely often.

**Birth-frontier edge bound, both nonprecise variants.** For an ordinary row, or a greedy row starting at `m>=4`, let `m'` be the next start and let `P` count old free adjacent pairs wholly contained in `[m,m')`. There are at least `ceil((P-1)/2)` globally missed values in that interval. The current row can cover both endpoints of only its initial adjacent pair, since increment 1 is then used. Every other old free pair has an endpoint still unoccupied below `m'`, hence permanently missed; one missed value touches at most two such pairs. If `b` is the next old free-pair start at or beyond `m+2`, then `m'>=b`, and `m'>b+1` forces a new missed value past the previous birth frontier. Thus finite missedness would require `m'` to equal `b` or `b+1` at every sufficiently late step. The [local obstruction note](greedy-single-seed-obstruction-agent101.md) gives the complete statement and proof. Forcing infinitely many violations of this frontier restriction remains open.

## 9. Scope and remaining work

The all-index excess theorem gives a uniform band of width `O(i^2)` from the very beginning of every row, and Theorem D proves that this quadratic order is necessary. The explicit onset theorem improves the earlier eventual constant and gives a uniform time at which it applies. The finite dependency horizon supplies an independent exact computation of birth frontiers without detecting enormous periodic cycles; the stronger greedy spacing reduces its proven row cutoff. The local lemmas identify several mechanisms that force permanent gaps. The remaining infinitude question is mathematical: one must force such gaps at arbitrarily large frontiers, rather than infer them from any finite run or from the tails of a fixed finite collection of rows. The complete-coverage example in the broader class also shows why the excess geometry by itself cannot settle that question.

Independent review of these new arguments and a current external priority comparison remain necessary before any novelty claim. No complete original-question solution or solution-count increment is asserted.
