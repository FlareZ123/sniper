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
0 <= E_i(n) <= 3(4i-2)^2.
```

Thus the earlier eventual bound has an explicit quadratic onset in the row number. Eventual periodicity remains the earlier theorem; the new arguments neither assume periodicity nor bound its period.

**Theorem C (finite dependency horizon).** For positive integers `R,N`, the first `R` rows through the value `T(N)` can be computed exactly by simulating row `j` only through

```
H_j = T(N+R-j),   1<=j<=R.
```

The needed earlier-row membership tests never exceed `H_(j-1)`. For ordinary and greedy grasshopper, this gives a terminating algorithm using only finite prefixes to decide every globally missed value up to any specified `X`. The largest necessary horizon is `O(X^2)` under the elementary worst-case bound on row starts; the naive implementation is polynomial in `X`.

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

Put `b=4r+2=4i-2`. By Theorem A every earlier row has excess between 0 and `512i^2` at every term. At an event boundary `n>=2048i^2`, all its sums at least `s+1>=T(n)+1` have term index at least `n`, because

```
T(n-1)+512i^2 < T(n).
```

Their consecutive gaps are at least `n+1-512i^2`. Each of the two candidate intervals of length `n+b` consequently contains at most two points from each older row, since

```
n+b-1 < 2(n+1-512i^2).
```

The same candidate count gives `q<=n+b` for every such event.

Let `n1` be the first boundary at least `2048i^2`, so `n1<=2048i^2+1`. Every value used by then is at most `n1+E_i(n1)<=2560i^2+1`: an individual extra distance cannot exceed the total excess. Thus for every term count `j>=2561i^2`, all old values are at most `j`, and all values selected after `n1` are at most their selection index plus `b`. The current maximum used value is at most `j+b`.

There are now at most `b` holes. Looking back `b` events, exactly as above, places every hole within `2b` of the current term index after at most `2b+1` additional terms. Since

```
4096i^2 >= 2561i^2+2b+1,
```

every `j>=4096i^2` has at most `b` extras of distance at most `b` and at most `b` holes of distance at most `2b`. Hence `E_i(j)<=3b^2`, proving Theorem B.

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

For ordinary grasshopper, `m_1=2` and each subsequent first entry is the least free pair start; since each row occupies its first two consecutive sums, `m_(i+1)>=m_i+2`. For greedy grasshopper, `m_1=1`, `m_2=4`, and the same increment holds thereafter. Thus `m_i>=2i` for `i>=2` in both modes. To classify all globally missed values up to `X>=2`, at most `floor(X/2)` relevant rows are needed. Take `N` with `T(N)>=X+1` and `R=floor(X/2)`; the largest finite horizon is at most `T(N+R-1)=O(X^2)`.

A practical implementation doubles `R` from 1. After each exact finite run it asks whether any free pair starts at a value at most `X`; if none does, every later first entry exceeds `X`, and every uncovered value at most `X` is permanently missed. At worst the elementary bound above terminates the search. With dense occupancy and a literal candidate scan, memory is `O((sqrt(X)+R)^2)` and arithmetic-operation time is `O(R(sqrt(X)+R)^3)`, hence polynomial. These are deliberately conservative bounds; no complexity claim depends on a guessed statistical growth rate of first entries.

The accompanying standard-library checker implements ordinary and greedy modes. It reconstructs the earlier 215 ordinary misses below 3050 using only 5,265 stored prefix points and maximum horizon 10,011; it reconstructs the 186 greedy misses below 2912 using only 5,154 stored points and maximum horizon 9,730. These matching values validate the new finite dependency implementation against the earlier exact infinite-row certificates; they are not new count records or an infinitude proof.

## 8. Local sufficient conditions for permanent new misses

These short lemmas isolate a concrete remaining frontier question.

**Greedy free-triple lemma.** If a greedy row begins at `m>=4` and `m+2` was not previously occupied, then `m+2` is permanently missed. After appending `m,1`, the least unused entry is 2. If `m+3` is free, the direct greedy step occupies it; otherwise it was already occupied. The current row cannot hit `m+2`. No later row can start before `m+2`, and a start at `m+2` is forbidden by the occupied `m+3`. Thus every later first entry exceeds `m+2`.

Consequently, a proof of infinitely many free triples at greedy row starts would prove the greedy conjecture. If its missed set is finite, every sufficiently late first free pair must be immediately followed by an older occupied point.

**Ordinary free-seven lemma.** If an ordinary row begins at `m>=4` and all of `[m,m+6]` was free, then `m+5` is permanently missed. Its first four entries are `m,1,3,2`, so it occupies `m,m+1,m+4,m+6`. The next row begins at `m+2` and then occupies `m+3`; its later sums are at least `m+6`. The point `m+5` remains free between occupied `m+4` and `m+6`, and no subsequent row can start there or hit it from below.

Infinitely many such seven-point runs would prove the ordinary conjecture. Neither the uniform excess bound nor the finite-horizon algorithm presently proves that these particular local configurations recur infinitely often.

## 9. Scope and remaining work

The all-index excess theorem gives a uniform band of width `O(i^2)` from the very beginning of every row. The explicit onset theorem preserves the earlier smaller eventual constant. The finite dependency horizon supplies an independent exact computation of birth frontiers without detecting enormous periodic cycles. The remaining infinitude question is mathematical: one must force permanent gaps at arbitrarily large frontiers, rather than infer them from any finite run or from the tails of a fixed finite collection of rows.

Independent review of these new arguments and a current external priority comparison remain necessary before any novelty claim. No complete original-question solution or solution-count increment is asserted.
