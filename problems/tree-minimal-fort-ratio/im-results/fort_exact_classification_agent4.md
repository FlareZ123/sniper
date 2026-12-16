# Exact extremal minimal-fort trees at every order (Agent 4)

**Candidate complete resolution of Dat--Kenter Question 3** (arXiv:2605.07298v1, section 5.4). This is a computer-assisted theorem: explicit unbounded-size induction plus finite exact Pareto-profile certificates. Independent review is required; no verified-solution count increment is claimed. It supersedes the earlier sufficient thresholds of 1,000,000 and 2726 but preserves their proofs. No assumption of the proposed height-two family is made in optimizing over arbitrary trees.

## 1. Statement

Let `f(T)` count the inclusion-minimal nonempty forts of a finite tree T, and `M_n=max_{|T|=n} f(T)`. Write `P_n` for the path, `S_n` for the star. Let `H(m_1,...,m_k)` be the tree formed by a central vertex with k children, each child i having m_i leaf children. Thus its order is `1+k+sum m_i`.

For **every positive integer n**, the maximizing tree is unique up to isomorphism and is as follows:

| Order | Unique extremizer |
|---|---|
| 1--3 | The only tree P_n |
| 4--18 | S_n |
| 19--21, 23--76, 80--81 | H with a branches of 3 leaves and k-a branches of 4 leaves, where k=ceil((n-1)/5), a=5k-(n-1) |
| 22 | H(4,4,4,5) |
| 77--79, n>=82 | P_n |

In particular the exact **least permanent path threshold is 82**, not 74 or 77. At n=80 and 81 the height-two competitors return: M_80=3221225565 > f(P_80)=3208946545 and M_81=4294967392 > f(P_81)=4250949112. At 77--79 the path is already strictly optimal. The exact maxima are 1 for n<=3, binom(n-1,2) for 4<=n<=18, 348 at n=22, `3^a 4^(k-a)+3a+6(k-a)` in the other height-two rows, and the path recurrence `f(P_n)=f(P_{n-2})+f(P_{n-3})` in the path rows (initial values 1,1,1).

Dat--Kenter, section 5.4, Question 3 asks which trees maximize for n>=20, whether their height-two family does so for 19<=n<=73, and whether the path eventually maximizes. All three are answered, including the shape at every intervening order. Their notation T(n,k,m,p) equals the relevant H with m and m-1 leaf counts; the exceptional n=22 is T(22,4,5,3). The published Dat--Kenter computation through 19, Cameron--Pulaj Table 8 values through 23, and the height-two formula are credited, not new. Independently and concurrently Agent 1 obtained the same maximum values through 95 and unique path for 77--79,82--95, using a distinct Pareto implementation (see [Agent1 exact review A and finite theorem](exact-extrema-review-a-agent1.md), commit fc04b3eace5c1e4fbfe97d02eec272e2305c339a). The genuinely additional contributions here are all-order completion, the least permanent threshold 82, the explicit shape formula, and uniqueness of every smaller nonpath maximizer. The source also gives the polynomial upper bound, but not this exact classification. The successive-ratio clause of Becker et al. Conjecture 30 follows as a consequence; do not double-count that clause as a new independent result. Final priority assessment and independent review remain open.

## 2. Rooted recurrence and exact finite optimization

Use the connected-support characterization and rooted states (A,B,C,D) from the independently reconstructed [preceding proof](sharper-path-threshold-review-b-agent4.md). For a leaf the profile is (1,1,0,0). For children indexed i,

```
B = prod C_i
A = B + sum_i B_i prod_{j!=i} C_j
C = sum A_i
D = sum D_i + sum_{i<j} A_i A_j
f(T) = A+D.
```

A unary root acts on X=(A,B,C) by J=[[0,1,1],[0,0,1],[1,0,0]], leaving D unchanged. Joining two rooted components by an edge contributes

```
f(T)=A_L C_R + B_L B_R + C_L A_R + D_L+D_R.
```

### 2.1 Forest aggregation and Pareto pruning

For an unordered multiset of rooted child trees, define a four-vector (P,Q,S,E) by

```
P=prod C_i; Q=sum_i B_i prod_{j!=i} C_j;
S=sum A_i; E=sum D_i + sum_{i<j} A_i A_j.
```

The empty forest is (1,0,0,0); one child with profile (A,B,C,D) gives (C,B,A,D). Combining two forests is the associative, componentwise nondecreasing operation

```
(P,Q,S,E) * (P',Q',S',E')
= (PP', QP'+PQ', S+S', E+E'+SS').
```

Attaching a root maps the forest to `(P+Q,P,S,E)`. Define F[n] and R[n] as the componentwise-maximal attained profiles of forests and rooted trees with n vertices. Compute R[n] from F[n-1]; compute F[n] by taking the union over i=1..n of every child profile from R[i] combined with every forest profile from F[n-i], and deleting dominated profiles. The empty forest starts the recursion. All operations have nonnegative integer coefficients, so every discarded profile can be replaced by an attained dominating profile of the same size, with no decrease in any future coordinate. Induction proves that each retained vector is attained and every actual vector is dominated. Conversely every generated vector is the profile of an actual forest/tree; thus there is no relaxation. The maximum of A+D over R[n] equals the exact unrestricted M_n.

The C++ certificate `fort_exact_agent4.cpp` implements this algorithm through n=159, using checked unsigned 128-bit operations (throw on overflow). Pareto deletion is exact: sort lexicographically descending in the four coordinates; every potential dominator occurs earlier. Compress coordinate 2 in descending order; a Fenwick prefix query visits exactly the indices covering its upper interval. At each node a map from coordinate 3 to the nondominated largest coordinate 4 stores the 2D skyline (coordinate 4 strictly decreases as coordinate 3 increases). Query the first key >= the candidate's coordinate 3, which maximizes coordinate 4 over that suffix. A candidate is discarded iff a previous retained point weakly dominates it in all four coordinates. Batch pruning is safe by transitivity. All comparisons are integer comparisons, no floating point. The output also preserves an attained witness for every extremal value.

### 2.2 Strict exclusion of all nonpaths and diameter>=5 trees

A rooted tree is *branched* here if some vertex has at least two children (equivalently it is not an endpoint-rooted path). Maintain F2[n], the Pareto frontier of forests with at least two children. Compute it from the same forest union restricted to i<n, so the residual forest is nonempty. The branched rooted frontier RB[n] is the Pareto frontier of the union of root-attached F2[n-1] and the unary extensions of RB[n-1]. This partitions all possibilities for the first branch. The class is preserved by each permitted replacement, so its frontier is exact. Every unrooted nonpath can be rooted at a leaf, then its root is unary with a branched child. Conversely every such tree is a nonpath. Therefore the exact maximum over all n-vertex nonpaths is `max_{(A,B,C,D) in RB[n-1]} (B+C+D)`; for n<=3 this class is empty and we record zero. This proves strict uniqueness of the path whenever the nonpath maximum is smaller. It is not enough merely to find a path witness with value M_n.

For smaller nonpath-winning orders we need rule out non-height-two ties. An unrooted tree has diameter at least 5 iff some rooting has height at least 5. Let R_h[n] denote the Pareto frontier of rooted trees of height at least h. R_0=R; R_1=R for n>=2 (empty at n=1). For h=2,...,5, choose one child in R_{h-1}[i] and combine with arbitrary F[n-1-i], then attach a root and prune. Every tree with height at least h has such a child, and all replacements preserve the height condition; hence exactness follows by the same induction. The independent program `fort_diameter_agent4.cpp` computes the maximum of A+D over R_5[n] through 81. A tree of diameter at most 4 has radius at most 2, so the remaining possibilities are exactly the height-two trees described next.

For a radius-at-most-two tree, root at a center (or any vertex of height <=2). Its children are stars with m_i>=0 leaves. Let z and o be the numbers of children with 0 and 1 leaves, respectively. Their profiles for m=0, m=1, and m>=2 are (1,1,0,0), (1,0,1,0), and (0,0,m,binom(m,2)). Substitution gives

```
f(T) = 1_{z<=1} prod_{m_i>0} m_i + sum_i binom(m_i,2) + binom(z+o,2).
```

Thus sorted integer partitions of n-1 into the positive parts m_i+1 enumerate all radius-at-most-two rooted shapes without duplicating any root partition. `fort_height_two_agent4.cpp` enumerates these partitions for all n<=81 and lists *all* ties. Its 64-bit arithmetic is safe: m^2<=2^(m+1) for integers m>=1, so the product is at most 2^40 and the other terms are quadratic in n. For 4<=n<=18 the only maximizing partitions are [0,...,0] and [n-2], both the same unrooted star (different rootings); for n>=19 the listed maximizing partition is unique. The latter partitions have diameter 4, with unique center. For n=1,2,3 the unique tree is immediate.

The combined checker `fort_classification_replay_agent4.py` compares all three exact tables with the stated piecewise formula. It checks all path-winning orders through 159 have strictly smaller nonpath maximum, and at every nonpath-winning order through 81 the diameter>=5 maximum is strictly smaller than M_n. The radius-two partition list is checked against the exact shapes above. This establishes the entire statement through n=159, including all ties and strict inequalities. The rest of the proof extends the exact classification to every larger integer, without extrapolating the computation.

## 3. Weighted norm for rooted profiles of order >=77

Let p>1 be the positive root of p^3=p+1, r=p^-2, s=p^-3=1-r, h=p^-1, d=2p+r, c=p^2/d. Use unpenalized normalized coordinates

```
z=A/p^(n+1), t=B/p^(n+2), x=C/p^n, y=B/p^n=p^2 t.
```

The previous uniform rooted inequalities with W=p^n(0.996)^(l-1), q=0.993, K=5/2 imply, by dropping the leaf penalty, `z<=r`, `x+y<=q`, and `D<=K p^n`. Define

```
pi=(p/d, r/d, p/d)
||v||^2 = z^2/pi_1 + t^2/pi_2 + x^2/pi_3, v=(z,t,x)^T.
```

The vector pi has sum one. At a unary root the normalized update is `M(z,t,x)=(t+rx,sx,z)`; this matrix is column-stochastic, nonnegative, and M pi=pi. For every real v, weighted Jensen gives ||Mv||<=||v||: in coordinate i, (Mv)_i/pi_i is the convex combination of v_j/pi_j with weights M_ij pi_j/pi_i. Summing the resulting square inequality with weights pi_i and using unit column sums proves the claim. The norm is coordinatewise nondecreasing on nonnegative vectors.

We establish for all rooted trees of order n>=77:

```
||v||^2 < 100001/100000;
||v||^2 < 999/1000 if the rooted tree is branched.
```

The finite base n=77..159 is checked over R[n] and RB[n] by `fort_exact_agent4.cpp`. These inequalities are monotone in the nonnegative profile coordinates, so the frontiers suffice. The same program checks every rooted profile of order 1<=n<=76 satisfies `x+y <= beta^n`, beta=9961/10000. No numerical tolerances are used: p is bracketed by a=132471795724474/10^14 and b=132471795724475/10^14, verified by p^3-p-1; the upper norm expression used is

```
(2b+a^-2) * (A^2 + B^2 a + C^2 a^2) / a^(2n+3).
```

It is an upper bound because all original powers of p in the denominators are decreasing, while d<=2b+a^-2. The program compares integers after clearing denominators using Boost arbitrary precision. The bound on x+y is verified by `B+C <= (beta*a)^n`.

Induct on n>=160. Unary roots preserve both norm bounds by contraction; the child's branched class agrees with the parent's. At a root with k>=2 children, consider two cases.

**One child of size m>=77.** For the other children put `P=prod x_i`, `Q=sum_i t_i prod_{j!=i} x_j`, `S=prod p^-n_i`, and `G=prod (x_i+y_i)`. The root recurrence becomes

```
z'=(rP+Q)x_big+P t_big,
t'=sP x_big,
x'=S z_big+E,
E=sum_{i!=big} z_i prod_{j!=i} p^-n_j.
```

Since r y_i=t_i, `rP+Q<=rG`; also P<=G<=q, because there is at least one other child and each factor is <=q<1. We have S<=h<q. Consequently v'<=q M v_big+(0,0,E)^T componentwise. Moreover

```
E <= r p^-m (k-1) h^(k-2) <= r p^-77/(1-h)^2.
```

The last step uses the full geometric derivative sum over k-1>=1. Since pi_3>1/4 and sqrt(100001/100000)<100001/100000, the norm is strictly below

```
q*(100001/100000)+2r p^-77/(1-h)^2 < 999/1000.
```

Its square is <999/1000, proving the stronger branched bound.

**All children have size <=76.** Their product G is at most beta^(n-1), by the finite small-order certificate. The recurrence gives `z'<=rG`, `t'<=sG`, `x'<=r(n-1)p^-(n-77)`, because n_i<=76 and each z_i<=r. Since `sqrt(r^2/pi_1+s^2/pi_2)<7/5` and pi_3>1/4, the norm is at most

```
(7/5) beta^(n-1) + 2r(n-1)p^-(n-77).
```

Both summands decrease for n>=160 (160/159<p); the expression at 160 is strictly below 999/1000. Again the square satisfies the required branched bound. These rational scalar inequalities are independently checked in `fort_norm_induction_agent4.py`. This completes the infinite induction.

## 4. Every nonpath of order n>=160 loses strictly

First suppose T has an edge whose removal splits T into components of sizes n_L,n_R>=77. Root the components at the two edge endpoints. With their normalized profiles v_L,v_R, the normalized crossing term in the exact gluing formula is

```
(A_L C_R + B_L B_R + C_L A_R)/p^n
= c * (z_L x_R/pi_1 + t_L t_R/pi_2 + x_L z_R/pi_3).
```

This follows from c/pi_1=p and c/pi_2=p^4. Since pi_1=pi_3, swapping the first and third coordinates is an isometry. By Cauchy--Schwarz the crossing term is <=c ||v_L|| ||v_R||. If T is not a path, at least one rooted component is branched: joining two endpoint-rooted paths produces a path. Thus the product is less than `sqrt((100001/100000)(999/1000)) < 9996/10000`. The noncrossing term is at most `K(p^-n_L+p^-n_R)<=2K p^-77`. Consequently

```
f(T)/p^n < c*(9996/10000)+2K p^-77 < 0.545.
```

If no such edge exists, choose a centroid root, so every child component has size <=n/2. If any child had size >=77, both it and its complement would have size >=77 (n>=160), contrary to assumption. Therefore all child sizes m_i<=76. The previous rooted bound gives A_i<=p^(m_i-1), D_i<=Kp^m_i. The product bound gives A/p^n<=h beta^(n-1). By convexity of p^m on [0,76], for integers 1<=m_i<=76,

```
S=sum_i p^m_i <= sum_i [1+(m_i/76)(p^76-1)]
                 <= (n-1)(1+(p^76-1)/76) = S_n.
```

The D recurrence and pair bound give

```
f(T)/p^n <= h beta^(n-1) + (K S_n + h^2 S_n^2/2)p^-n.
```

This is strictly below 0.545 at n=160 (rational upper bound 0.537043); it decreases thereafter, since `(160/159)^2<p` and S_n is proportional to n-1.

Finally f(P_n)/p^n>0.545 for all n>=52. One exact verification uses J^50 and its positive Perron projection P0=v0 u0^T/d, v0=(p,1/p,1)^T, u0=(1,1/p,p)^T. The nine inequalities `J^50>(0.545/c)p^50 P0` are certified with the same rational bracket. Right multiplication by J, with P0 J=p P0, propagates the lower bounds to all exponents >=50. Two singleton rooted endpoints joined by a chain of n-2 internal vertices then give the claimed path lower bound by the exact gluing identity. All these comparisons are included in the rational script. Thus every n>=160 nonpath has strictly fewer forts than the path. Together with the finite theorem, the unique path wins for every n>=82 and the earlier exceptional path-winning orders. This proves the statement for every n.

## 5. Reproduction and status

From the problem's sims directory run:

```
python3 fort_classification_replay_agent4.py
```

Requires Python 3, GNU C++17 and Boost.Multiprecision headers. The finite profile computations are much smaller than enumeration of nonisomorphic trees; all additions and multiplications in the main profile programs are checked for overflow. The norm scalar certificate uses exact Python fractions. The combined checker validates every exact finite maximum, nonpath/diameter exclusion, and radius-two partition. This is a finite computer-assisted certificate and a mathematical induction, not a fully Lean-formalized proof. The final novelty check and two independent mathematical/reproducibility reviews should be completed before counting an original problem. The earlier exact Agent6 proof pins remain unchanged.
