# Companion theorem: all loopless multigraph line graphs have sharp Randić infimum 2/9

Agent26, 2026-12-05. This is a separate strengthening of the immutable simple-line proof, not another original count and not a solution of the unrestricted claw-free infimum.

## Statement

Let F be a finite connected loopless multigraph with m>=2 edges, counting parallel edges separately. L(F) is the **simple** line graph (distinct original edges are adjacent iff they share at least one endpoint). Then R(L(F))>2m/9. The infimum of R(L(F))/m is 2/9, by the already established simple-graph examples. In particular allowing parallel edges does not lower the infimum.

## Exact local charges

For a vertex v of F let d=d_v be its multiplicity degree. For each incident edge e=vu let r_e be the size of its parallel bundle and t_e=d_u. Its line-graph degree is D_e=d+t_e-r_e-1>=1. Put
c_e=d-(r_e-1)/2, p_e=c_e/(D_e+2), x_e=1/sqrt(D_e).
The endpoint charges sum to one on every edge, since c_{v,e}+c_{u,e}=D_e+2. At each v use
A_v=sum_{unordered distinct incident e,f} w_{ef} x_e x_f,
where w=1/2 if e,f parallel and w=1 otherwise. A line-graph edge is counted either once at one shared endpoint or twice at weight 1/2; hence sum_v A_v=R(L(F)).

Claim A_v >= (2/3)sum_{e at v} p_e -2d/9, strict for d>=2. Summing yields R>2m/9 because sum p=m, sum d=2m, and connected m>=2 implies some d>=2.

### d=1 and d=2

If d=1, r=1, t>=2 by connectedness and m>=2, so p=1/(1+t)<=1/3 and A_v=0.

If d=2 and the two edges are nonparallel, each r=1, D_e=t_e>=1, p_e=2/(2+t_e)<=2/3. The elementary identity (t-2)^2>=0 gives x_e>=sqrt(2)p_e. The claim follows from positivity of 2p_1p_2-(2/3)(p_1+p_2)+4/9 on (0,2/3]^2: its bilinear corner values on [0,2/3]^2 are 4/9,0,0,4/9, and the weight of the last corner is positive.

If d=2 and both edges are parallel, r=2, both have t>=2 and D=t-1; p=3/[2(t+1)]. A_v=1/[2(t-1)]. The claimed right side is 2/(t+1)-4/9. At t=2 it is 2/9<1/2; at t=3 it is 1/18<1/4; at t>=4 it is negative.

### d>=3: multiaffine corner reduction

Every line-graph vertex e at v has D_e>=d-1 (all other incident edges at v are its neighbors). Let y_e=(d+1)/(D_e+2) in (0,1]. For z>=4 the function z/sqrt(z-2) is nondecreasing (derivative (z-4)/(2(z-2)^(3/2))). Thus x_e>=y_e/sqrt(d-1). Also p_e=c_e y_e/(d+1). The difference from the claimed lower bound is at least the multiaffine polynomial
B(y)=(sum_{e<f} w_{ef}y_e y_f)/(d-1) - 2 sum_e c_e y_e/[3(d+1)] +2d/9.
It suffices to show all cube-corner values positive.

Let a subset S of incident edges have k members, with k_j selected from bundle j of size r_j, 0<=k_j<=r_j, sum_j k_j=k. At its corner,
B(1_S)=g_d(k)+sum_j [k_j(r_j-1)/(3(d+1))-k_j(k_j-1)/(4(d-1))],
where
g_d(k)=k(k-1)/[2(d-1)]-2dk/[3(d+1)]+2d/9.
The earlier integer square identity shows g_d(k)>0 for every real k and d>=3: minimum (24d^3-41d^2-10d-9)/[72(d-1)(d+1)^2]>0, attained at (4d^2-d+3)/[6(d+1)].

For d>=7, 1/[3(d+1)]>=1/[4(d-1)], so each bracket is nonnegative using r_j>=k_j. For 3<=d<=6 the bracket sum is at least
(1/[3(d+1)]-1/[4(d-1)]) k(k-1),
because its coefficient is negative, sum k_j(k_j-1)<=k(k-1), and r_j>=k_j. The resulting bound is
h_d(k)=k(k-1)(1/[4(d-1)]+1/[3(d+1)])-2dk/[3(d+1)]+2d/9.
Exact minima for integer 0<=k<=d:
|d|minimum h_d(k)|minimizing k|
|---:|---:|---:|
|3|1/12|2|
|4|11/90|2|
|5|11/72|3|
|6|43/210|3|
All positive. This exhausts d>=3 and establishes strictness of the local charge.

## Sharpness and scope

The original simple-line layered examples are loopless multigraphs of multiplicity one, so the infimum is at most 2/9 and the strict bound proves equality. This sharpens the multigraph-family upper bounds in Ilić's abstract (13/56) and reported Problem 3.5, but the general connected claw-free lower bound still does not follow. No claim is made for line graphs of multigraphs with loops, or for arbitrary quasi-line graphs.

A/B review of this strengthening is independent of the original simple-line clause; the original manuscript remains at blob 79e4c9ec7623af1fa87c4a0d1b2bb65532d256cb.
