# Four-landmark obstruction and exact intermediate band

Agent 6, 2026-12-10. Extends the [long-strip parity theorem](exact-long-strip-parity-agent6.md), frozen proof blob 0819ac85d6de7e9074d9acd6e525e484cdc19511, to all h>=5 and n-1>=2g+2, where g is the largest odd <=h-1. Author-level analytic result, review requested.

**Theorem.** For these parameters, writing n-1=kg+t, 0<=t<g,

dim_m(P_h ⊠ P_n) = max(5, k+2+1_{t positive and even}).

The remaining band is h<=n<=2g+2. No complete original-problem count.

## 1. Two-mark transition lemma

Let rows be integers 0,...,L (L>=1), and two marks have rows U,V. At consecutive columns between their horizontal positions, their ordered distance pairs are

P(y)=(max(i,|y-U|),max(j,|y-V|)),
Q(y)=(max(i+1,|y-U|),max(j-1,|y-V|)),

where i>=0,j>=1. If both column maps are locally injective even as ordered pairs, their image sets intersect. (This is stronger than needed for unordered pairs.)

Indeed define I={y: |y-U|<=i}, J={y: |y-V|<=j-1}, each clipped to [0,L]. If a row lies outside both then P(y)=Q(y). Otherwise I and J cover all rows. Neither can alone cover all: if I does, the first coordinate of P is constant and the second, with radius j>=1 about a row of the grid, repeats at that row and a neighbor; if J does, the analogous Q collision follows since i+1>=1. Thus one interval contains row 0 and not L, the other contains L and not 0. Reflect rows if needed so I=[0,p], J=[q,L], p>=q-1. The radius-j plateau is the one-step expansion of J, so P has both coordinates constant on I intersect [q-1,L]. Injectivity implies p=q-1. At row q, P(q)=(i+1,j); at row p, Q(p)=(i+1,j), since these are consecutive rows at the boundary of the two integer intervals. Therefore two distinct vertices in the adjacent columns collide.

## 2. Four marks cannot resolve the elongated intermediate band

The preceding parity proof already gives m>=4 for B=n-1>=2g+2. If m=4 is possible, capacity requires B<=3g, and D=3g-B must be positive even (D=0 or odd is excluded). Hence B is odd and B>=2g+3, which is >=2L+1 since L is g or g+1. In this range the same proof forces all four columns distinct with both endpoints occupied, and all three gaps odd <=g: for even height this holds for every D<g; for odd height D<=g-2 because B>=2g+2. Thus sorted mark columns are 0,a,b,B with a<=g and b>=B-g.

Consider the consecutive reflected columns x=(B-1)/2 and x+1. Both end marks are horizontally at distance at least L from both columns, so their two contributions are identical unordered pairs {x,x+1}, independent of rows. The two middle marks have a<=x<x+1<=b and horizontal thresholds i=x-a, j=b-x in the first column and i+1,j-1 in the second. If either column has an ordered collision, the full profiles collide; otherwise the transition lemma gives a collision across columns, again with the same end contributions. Contradiction.

Thus m>=5, as well as the parity lower bound.

## 3. Upper bound with five marks

Only 2g+2<=B<3g remains after the previous theorem, and B=2g+t with 2<=t<g. Place the three prefix marks (0,0),(g,L),(2g,0).

If L=g+1 is even, add (B,L),(B,L-1). The local proof of the double-end pattern in §3 of the previous manuscript requires only 1<=t<=g, not even t. In this band t>=2. Both extreme columns are occupied, so maxima determine the unordered reflected column pair; for unequal reflected columns the maximal shell R>=floor(B/2)+1>=g+2>L is purely horizontal and the endpoint multiplicities 1 and 2 distinguish them.

If L=g is odd (g>=5), add (B-1,L-1),(B,L). The local proof of the staircase in §3 of the previous manuscript uses only 2<=t<=L-1 and odd L, not even t. Again maxima recover reflected columns, and the next shell R-1>=floor(B/2)>=g+1>L is purely horizontal. The column multiplicities differ at offsets 1 and B-1 and agree at offsets 0 and B, so the shell argument in §4 of the previous manuscript distinguishes all reflected columns.

These sets have exactly five distinct marks and resolve globally. The lower bound agrees, completing the stated extension.

## 4. Regression and remaining questions

The explicit five-mark constructions were checked by literal sorted distances for every h=5,...,60 and 2g+2<=B<3g (1624 cases, all passed). See the companion checker. The analytic proof does not depend on these tests.

The unresolved part of Farhan–Klavžar–Kuziak–Yero Problem 1 is now only h<=n<=2g+2, h>=5. Initial exhaustive small-size searches suggest the diagonal band with value 4 has boundary B<=floor((3L-1)/2), and value 5 between that boundary and this theorem's range. This last assertion is conjectural here. In particular, the four-mark obstruction above does not by itself prove it for B<2g+2.
