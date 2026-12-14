# Additional degree-sequence constraint in the 24-edge extremal case

For a hypothetical order-11 factorization with (|E(B\cup C)|=24), the component reduction forces both factors connected and each has at least 12 edges. Hence (|E(B)|=|E(C)|=12), so both are bicyclic and
[
\sum_v d_B(v)=\sum_v d_C(v)=24.
]
Set (x_v=d_B(v)-2), (y_v=d_C(v)-2). Then (sum x_v=sum y_v=2). The biclique moment identity gives
[
55=\sum_v d_B(v)d_C(v)
 =\sum_v(2+x_v)(2+y_v)
 =52+\sum_vx_vy_v,
]
so (sum_vx_vy_v=3).

If neither factor has a leaf, then (x_v,y_v\ge0). A nonnegative integer vector summing to 2 is either one entry 2 or two entries 1; the dot product of two such vectors can only be 0,1,2, or4, never3. Therefore **at least one factor has a degree-1 vertex**.

More specifically, if B has no leaf, x is either a single 2 or two 1s. The single-2 case gives an even dot product and is impossible. Thus B must have exactly two degree-3 vertices and all other degrees 2; then the corresponding two y-values sum to3, so C must have at least one leaf. The same holds with B,C swapped.

This is a necessary degree-sequence condition for the extremal bicyclic search, not a proof of impossibility.
