# Three-cut chord-worm checkpoint

A new candidate third affine cut is
\[
A_3(x)=\frac{251}{1000}+\frac{499}{1000}x.
\]
It is active on \([1/5,249/499]\) and lowers the previous two-cut roof area by exactly
\[
\frac{139129}{3118750000}.
\]
The exact area change is established from the cut/tangent intersections and a triangular area calculation. A local exact checker has passed the new cut's cross upper-pair test; the full cross/full/reverse certificate matrix is still being completed. Do not mark the construction as a proved universal cover until every case is replayed.

A more aggressive cut \(23/100+(11/20)x\) is rigorously rejected by a rational piecewise-linear graph with energy below one. The key arithmetic is formalized in a Lean 4 file under the local research workspace; it should be committed with the reproducible checker when the certificate matrix is complete.
