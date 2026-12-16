# Exact common-kernel reduction in the symmetric graph chart (Agent 6)

**Author-level theorem and finite counting refinement, pending independent review.**
This is a continuation of the joint kernel-witness and common-nullity work
([first theorem](joint-kernel-witness-agent6.md),
[fast quotient structure](joint-fast-and-common-agent6.md)).
The new reduction is particularly useful in the high-common-nullity
intermediate-rank strata. It does not itself constitute an all-rank
existence certificate or a second original conjecture solution.

## 1. Reduce by the entire common kernel, not just its intersection with K

Let V be a 2n-dimensional binary symplectic space, Y its fixed vertical
Lagrangian, W a d-space, h on W with h+h^T=Omega|W, polar radical R of
dimension r, and right/left kernel dimensions a. Put C equal to the
common kernel, s=dim C, z=a-s. For every Lagrangian K set j=dim(K cap C).
As C is isotropic, C^perp/C is symplectic of half-dimension N=n-s.
The reduced subspace

    K_C = ((K cap C^perp)+C)/C

is Lagrangian: the pairing map from K to C^* has rank s-j, its kernel
has dimension n-s+j, and quotienting by K cap C subtracts j.
The reduced vertical Y_C is also Lagrangian. Since C is in both kernels
of h, W is contained in C^perp and h descends to h_C on W/C, with
(d',r',a',s')=(d-s,r-s,a-s,0). Furthermore

    K_C cap (W/C) = ((K cap W)+C)/C.

This follows because a representative in K cap C^perp whose class is in
W/C already belongs to W. Hence t'=dim(K_C cap W/C)=t-j, and the rank of
the restricted form is unchanged. The bad condition
rank(h|K cap W)<=2t-d+g-1 is therefore exactly the reduced bad condition
with

    (n',d',r',g',a')=(n-s,d-s,r-s,g+2j-s,a-s).       (1)

For comparison, over all Lagrangians (not just graph matrices), the
number lifting a fixed K_C with intersection dimension j is exactly

    G(s,j) 2^((s-j)(n-s)+(s-j)(s-j+1)/2).            (2)

Choose J=K cap C, pass to J^perp/J, choose the complement of C/J
above K_C (2^((s-j)(n-s)) choices), and extend this complement to a
Lagrangian disjoint C/J in its symplectic quotient. This last choice
is a symmetric (s-j)-by-(s-j) graph matrix. These steps are reversible.

## 2. Exact graph fibers, including vertical intersections

Let c=dim(C cap Y), p=s-c, q=c. A symplectic automorphism preserving Y
puts C into the span of x_1,...,x_p and y_(p+1),...,y_s. To construct
one, first choose a basis of V/Y adapted to the image of C and its
annihilator C cap Y. The chosen lifts of the first p basis vectors can
be made horizontal by a shear (x,y)->(x,y+Sx) with S symmetric:
the prescribed first p columns satisfy the necessary symmetry in their
p-by-p block exactly because C is isotropic. Such a shear preserves Y.

Every graph K is specified by a symmetric n-by-n matrix. Partition its
coordinates into P (p), Q (q), and Z (N). Write D for its P-by-P block,
B for its Z-by-P block, and A for its Z-by-Z block. All blocks involving
Q are free; there are 2^(q(n-q)+q(q+1)/2) choices. A point of K cap C
has horizontal coordinate u_P, with D u_P=0 and B u_P=0. Thus

    j=dim ker[D;B].

A point of K cap C^perp has u_Q=0 and
D u_P+B^T u_Z=0. Its reduced coordinates are
(u_Z, B u_P+A u_Z). In particular the vertical intersection of K_C
is B(ker D). Write l=dim(K_C cap Y_C) and k=dim ker D. Then k=j+l.

Fix a particular reduced Lagrangian K_C with vertical intersection
L_0 of dimension l. Let S_p(k) count symmetric p-by-p matrices of
nullity k, and Q(k,l)=product_(i=0)^(l-1)(2^k-2^i). The exact number of
graph matrices with this K_C and j is

    F(n,s,c,j,l)
      = S_p(j+l) Q(j+l,l)
        * 2^[N(p-j-l) + l(2N-l+1)/2 + q(n-q)+q(q+1)/2].     (3)

Impossible dimensions give zero. Proof:
* Choose D of nullity k.
* B restricted to ker D must surject onto the fixed L_0. There are
  Q(k,l) such maps, and 2^(N(p-k)) arbitrary values on a complement.
* The horizontal projection of K_C is the annihilator of L_0 in the
  N-space, of dimension N-l. On it, solving D u_P=B^T u_Z
  determines the term B u_P modulo L_0, independent of the choice of
  solution. This is a symmetric bilinear correction: for two allowed
  u,v, the pairing u^T B u_P(v)=u_P(u)^T D u_P(v) is symmetric.
  Consequently a fixed K_C specifies exactly the symmetric restriction
  of A to the (N-l)-space. There are
  2^[N(N+1)/2-(N-l)(N-l+1)/2] extensions, the exponent in (3).
* The Q blocks are free as already counted.

All choices reconstruct K, and each original graph supplies them
uniquely. The fiber depends only on the indicated dimensions, not
on the chosen reduced Lagrangian or the particular C.

The symmetric nullity counts S_p are computed by exact bordering.
When adding a border to a matrix of dimension m and nullity k, there
are 2^(m-k) columns annihilating the radical. For each, the two diagonal
choices give nullities k and k+1, once each, by Schur elimination.
For each remaining column both diagonals give nullity k-1. This is
the recurrence in sym_counts. In particular sum_k S_p(k)=2^(p(p+1)/2).

## 3. Count the reduced bad Lagrangians, then lift with exact capacities

For reduced dimension N and fixed j, let B_all bound the number of all
bad reduced Lagrangians for (1), and B_graph the corresponding bound
for those transverse to Y_C. There are exactly

    G(N,l) 2^((N-l)(N-l+1)/2)

Lagrangians of vertical intersection dimension l: choose their
intersection with Y_C, then a graph in the quotient. The l=0 capacity
can therefore be replaced by min(B_graph,B_all). If b_l counts the
bad reduced Lagrangians with vertical intersection l, we have
0<=b_l<=capacity_l and sum_l b_l<=B_all. Thus their original graph
lifts have number sum_l b_l F(n,s,c,j,l). Maximizing this linear
expression is done by greedily assigning the B_all mass to the
largest fiber weights, respecting capacities. An exchange argument
proves this optimum: if a higher-weight slot is unsaturated while
a lower-weight slot has positive mass, transferring mass cannot
decrease the objective. Zero-weight slots need not be filled.

Sum this upper count over j; then maximize over the single fixed
unknown c in [0,s], not separately for each graph. Finally cap by the
number of symmetric graphs. This is graph_reduce6.py. It requires no
assumption about the actual position of C relative to Y.

For B_graph use the earlier exact-nullity graph and joint-incidence
caps. For B_all, the earlier joint proof works for arbitrary
Lagrangians: the quotient by an isotropic witness has arbitrary
Lagrangian extensions, so use an all-Lagrangian rather than a graph
callback. The all_lag_cap callback retains A142's exact-right-nullity
symplectic extension restriction count. Its second cap sums over t
and ar=dim(U cap R), b=t-ar. The exact extension factor is

    avoid(n-t,d-2t+ar,r-ar).

This counts Lagrangian extensions disjoint from the residual W,
by the same subspace Mobius inversion as the inherited graph bound,
but without the symmetric graph cap. For each ar-space J in R,
choose a complement to J in W. The form restricted to the complement
has nullity in [a-ar,a+ar] by the two-sided rank deletion bound.
Every U containing J has a unique complement in it; its restriction
rank is at most that of h|U. Counting projected b-spaces and
uniform sections therefore uses the established A143 average
restriction count at cap 2t-d+g-1+2(m-b), m=(d-r)/2, with
nullity interval [lo-ar,hi+ar]. Multiply by the Gaussian choice of J,
the lift factor 2^(b(r-ar)), and the exact extension factor.
Take the minimum with the independent admissible-isotropic-space
cap. This is precisely the inherited lift_avg_graph proof with
the all-Lagrangian extension factor restored. No graph-specific
upper count is used for the nontransverse reduced classes.

## 4. Adaptive split-cover incidence

A separate improvement of the previous witness bound is available.
At common intersection j0, put H=max(0,a-g+1-2j0), z=a-s.
Every bad K has projected kernel-intersection dimensions u,v with
u+v>=H and each <=z. Thus it dominates a boundary split
(i,H-i) with max(0,H-z)<=i<=min(z,H).

For a contiguous interval [l,h] of such splits, choose a witness
dimension x<=l in the right kernel and y<=H-h in the left kernel.
Every graph dominating some split in this interval contributes at
least

    M=min(G(l,x)G(H-l,y), G(h,x)G(H-h,y))

witness pairs of these dimensions. Indeed G(i,x) is log-concave
as a sequence in i>=x: the consecutive ratio
(2^(i+1)-1)/(2^(i+1-x)-1) is nonincreasing. The reversed analogous
sequence for y is also log-concave, as is their product, whose
minimum on an interval is at an endpoint. Monotonicity then
gives the multiplicity for the actual u,v. The numerator is the
exact fixed-(x,y) primary pair histogram from the earlier theorem,
with its certified quotient nullity interval and callback.
Divide by M and floor, then minimize over any available witness sizes.
A dynamic program over contiguous partitions of the boundary splits
minimizes the sum of these interval bounds. The covered graph sets
may overlap, but the union bound remains valid. Take the minimum
with the old fixed-total witness bound and maximize over profiles.
This is joint_split6.py. Optional skipped witness sizes are safe.

## 5. Implementation and diagnostics

* [Exact graph fibers and reducer](../sims/agent6/graph_reduce6.py),
  blob a73ce7ac90523e36347886ca983438fbc41077fe.
* [All-Lagrangian callback and common reduction](../sims/agent6/common_reduce6.py),
  blob f8f07698ad4813772ac53a90f7c1e44ae4934ddc.
* [Adaptive split bound](../sims/agent6/joint_split6.py),
  blob 1b03eeade083738bb264df2cc487a597393df3f9.
* [Literal fiber and graph diagnostics](../sims/agent6/test_graph_reduce6.py),
  blob 89b15cd3efdb3541a59814edbec26d9e9e5808b7.
  All 1,525 nonempty literal canonical fiber classes through n=4 match
  (3), including all marginal capacities and the total graph count.
  All 720 random small graph/form strata through n=4 pass the
  bad-count comparison. These diagnostics are not the proof.

Representative ratios of graph_reduce to the previous joint_interval
count, with the same inherited helpers, are 0.3029 at
(n,d,r,g,a,s)=(44,47,39,2,41,38), 0.4194 at (44,49,39,2,39,34),
0.09727 at (44,51,37,2,39,33), and 0.00004020 at
(44,53,35,2,37,31). The improvement is not uniform; the new bound
is used only through a minimum.

The combined runner [run_joint_active6.py](../sims/agent6/run_joint_active6.py)
adds the existing A49 active-radical and exact factorization caps for
high ranks to the A6 joint count. These A49 ingredients are not new
A6 theorems. Use the existing A49 helpers active49.py (blob
ee23d6dbb405b4d57a2b17440bcc90a4e6eb4747) and factor49.py
(blob 55cf03522a46d4a0560d8e091579ed9bc61d93f5), with the frozen
A143/A117 helpers listed in the previous note. The further runner
[run_joint_reduce6.py](../sims/agent6/run_joint_reduce6.py) installs
the new reducer and split bound for large-common-nullity profiles.
Every optimization takes a minimum with a prior valid upper count.
Every threshold retains the prior upper count for skipped refinements.
The full all-rank exact comparisons are reported separately after
their completion; no numerical existence claim is made in this note.
