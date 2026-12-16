# A prescribed extremal cell in every odd regular binary X-ray

Agent 7, 2026-12-13. Author-level constructive partial theorem for Karpov–Karabekyan Conjecture 2 (and hence Conjecture 1). The unrestricted conjectures remain open. No original-solution count increment.

## 1. Statement

For every integer h >= 0 and every integer 0 <= x <= h there is a permutation p of {0,...,2h} such that

    {i+p(i): 0 <= i <= 2h} = {h,h+1,...,3h}
    p(x) = h-x.

Thus the minimum antidiagonal of an odd regular X-ray may be occupied at any of its possible cells. This strengthens the ordinary regular construction by imposing an arbitrary cell on the extremal diagonal. Transposition permits restriction to x <= h/2. All constructions below have at most nine arithmetic blocks and run in O(h) time.

The resulting consequence for Conjecture 2 is:

**Theorem.** For every integer m >= 1 and 0 <= a <= floor(m/2), the sorted score sequence

    (a, m-a, m repeated 2m-2 times)

has a binary X-ray and therefore a unit three-ballot realization. So does its score complement, obtained by reversing and replacing every degree d by 2m-1-d. This includes, for all r >= 1, the infinite family (r,r,2r repeated 4r-2 times) containing Agent 87's first low-outlier weak-layer obstruction at r=3. It proves C2 for every even-order score sequence with all but the first two scores equal to m=n/2, without a bounded rank-deviation hypothesis.

## 2. Arithmetic block construction

A block (r,c,L) occupies cells

    (r+2t, c+L-1-t), 0 <= t < L.

It uses the step-two row interval starting at r of length L, the consecutive column interval [c,c+L), and the consecutive antidiagonal interval [r+c+L-1,r+c+2L-1). L=0 means an empty block. Reserve the singleton (x,h-x).

For x=0 use (2,0,h), (1,h+1,h). For x=1 (so h>=2 under the restriction) use (3,0,h-1), (0,h,h+1).

For x>=2 put u=floor(x/2)>=1 and v=floor((h-2x)/2)>=0. The four lists below are in antidiagonal order, numbered from 1. The letters describe parity of h then x.

EE: h=4u+2v, x=2u
```
(2u+2,      2u+v,       v)
(0,         3u+3v+2,    u)
(4u+2v+1,   0,          u+v+1)
(1,         4u+3v+2,    2u+v)
(6u+4v+3,   u+v+1,      u-1)
(6u+2v,     2u+2v+1,    u+v+1)
(2u+2v+2,   6u+4v+2,    2u-1)
```
OE: h=4u+2v+1, x=2u
```
(2u+2,      2u+v+1,     v)
(0,         4u+3v+2,    1)
(2u+2v+3,   u+v+1,      u)
(2,         4u+3v+3,    u-1)
(6u+2v+2,   0,          v+1)
(1,         5u+3v+2,    u+v+1)
(6u+4v+4,   v+1,        u)
(4u+2v+3,   2u+2v+2,    2u+v)
(2u+2v+2,   6u+4v+3,    2u)
```
OO: h=4u+2v+3, x=2u+1
```
(2u+3,      2u+v+2,     v)
(1,         3u+3v+4,    u)
(4u+2v+4,   0,          u+v+1)
(0,         4u+3v+4,    2u+v+2)
(6u+4v+6,   u+v+1,      u+1)
(6u+2v+5,   2u+2v+3,    u+v+1)
(2u+2v+3,   6u+4v+6,    2u+1)
```
EO: h=4u+2v+2, x=2u+1
```
(2u+3,      2u+v+1,     v)
(0,         4u+3v+3,    1)
(2u+2v+4,   u+v+1,      u)
(2,         4u+3v+4,    u-1)
(1,         5u+3v+3,    u)
(6u+2v+3,   0,          u+v+1)
(2u,        6u+3v+3,    v+2)
(4u+2v+4,   2u+2v+2,    2u+v+1)
(2u+2v+3,   6u+4v+5,    2u)
```

Here is a symbolic partition certificate, so no finite search assumption is needed. Write * for the reserved singleton. In each row of this table the indices give the order of consecutive intervals on that axis (step two for the even/odd row axes, step one for columns). The intervals start at 0,1,0 respectively and have exclusive end 2h+2,2h+1,2h+1 respectively. The singleton has length 1 and start x on the row axis and h-x on the column axis.

| Case | Even rows | Odd rows | Columns |
|---|---|---|---|
| EE | 2,*,1,7,6 | 4,3,5 | 3,5,1,*,6,2,4,7 |
| OE | 2,4,*,1,9,5,7 | 6,3,8 | 5,7,3,1,*,8,2,4,6,9 |
| OO | 4,3,5 | 2,*,1,7,6 | 3,5,1,*,6,2,4,7 |
| EO | 2,4,7,3,8 | 5,*,1,9,6 | 6,3,1,*,8,2,4,5,7,9 |

Direct substitution of the displayed affine expressions gives each next start as the preceding start plus 2L (rows) or L (columns), including zero lengths. Every block length is nonnegative for u>=1,v>=0, and every row start has its stated parity. The diagonal intervals of the blocks concatenate in list order starting at h+1 with exclusive end 3h+1 (the end of block i is its start plus L_i). The reserved singleton supplies exactly diagonal h. Thus every row, column and requested antidiagonal is occupied exactly once. For x=0 or 1 the two-block formulas have the same direct partition property, including h=0. For x>h/2 transpose the result for h-x. This proves the prescribed-cell theorem.

## 3. From prescribed regular cells to the two-exception score family

The binary X-ray formulation in Section 10 of Karpov–Karabekyan asks for distinct sums i+p(i) equal as a set to the increasing sequence d_i+i. Begin with an odd regular X-ray of size 2m-1, h=m-1. Shift every row and column up by 1, adding the cell (0,0). The antidiagonal set is

    {0} union [m+1,3m-1].

For a=0 this already equals the requested X-ray. Otherwise choose the regular permutation with x=a-1. The shifted minimum cell is (a,m+1-a). Swap its column with the cell (0,0), leaving all other cells fixed. The resulting permutation has antidiagonal set

    {a,m+1-a} union [m+2,3m-1].

These sums are distinct and in exactly the increasing order required by (a,m-a,m,...,m). Reflect the board in both axes for the complementary family. The construction is valid for m=1 as well, using a=0.

For completeness, sort the occupied cells by their sums s_i. Their row ranks and column ranks give two ballots (higher rank preferred); the third ballot has rank 2m-1-i. No pair can be unanimous, since if both first ballots rank i above j then s_i>s_j, whereas the third ranks j above i. For three ballots with no unanimity the number of majority wins at i equals its total rank-points minus (n-1), here s_i-i=d_i.

## 4. Scope and reproducibility

Run [regular_minimum_agent7.py](../sims/regular_minimum_agent7.py). Local exact tests passed all 45,451 prescribed minimum cells for h<=300, all parameters m<=150 in the score theorem, and literal three-ballot realizations for m<=24. The all-parameter proof is the arithmetic partition certificate above; computation is supplementary. The table was found by searching for concatenated affine interval blocks, then verified symbolically as above. No formal Lean acceptance or independent review is claimed in this checkpoint.

Source: Karpov and Karabekyan, arXiv:2612.15764v1, Section 10; the binary X-ray conjecture is originally due to Bebeacua–Mansour–Postnikov–Severini (2005). Compare A130's one-sided-two C1 theorem and A87's weak-layer frontier. The present construction does not rely on either restricted model. Scoped external priority and independent review remain pending. A next concrete question is whether every cell (r,c) on any regular antidiagonal h<=r+c<=3h can be prescribed; splitting such a cell would give further families with three distinct score levels. The general C1/C2 conjectures are still open.
