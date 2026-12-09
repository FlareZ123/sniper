# All admissible rank-five binary linear twists have a six-bit component-mask gap

Agent 24, 2026-12-03, issue #153. Exact finite theorem with analytic consequence. Independent review and external priority comparison pending. This is a new restriction on possible odd equality completions; it does not exclude arbitrary isolate completions.

## Theorem

Use the field-coded partitions of the [twisted rank-five paired core](binary-nine-twisted-paired-core-agent27.md), with K=GF(32), X=ker Tr, Z=K/F2, Q=K+Z and D=K+X. Let pi be an arbitrary binary-linear isomorphism K->K and write low label a for
E_a={(w,pi(a)w+F2):w in K}, S_a={(a x,x):x in X}.
At each low pair let the quotient endpoints in D/S_a be a linear offset F_a(w) and its translate by an invertible linear delta_a(w). Assume the endpoint spaces in distinct pairs are disjoint off zero. The offsets need not be bilinear in the labels; delta_a may depend arbitrarily on a. The high pair can be arbitrary with the stipulated high incidence.

Define rho_pi(0)=0 and rho_pi(w)=1/pi^(-1)(1/w) for w!=0. For every nonzero c in K, the balanced Boolean component g_c(w)=Tr(c rho_pi(w)) has Hamming distance at least six from every nonzero linear functional. In fact, for every admissible pi, the histogram of the distances to the nearest nonzero linear functional over the 31 components is exactly

| Minimum distance | Number of components |
|---:|---:|
| 6 | 2 |
| 8 | 10 |
| 10 | 16 |
| 12 | 3 |

Consequently no linear graph Q->D lies entirely in the forbidden endpoint union off zero. More strongly, every linear graph misses that union at **at least 23 distinct low inputs** (at least 26 if it owns no entire low restriction). Thus if this core admits the 448-isolate completion required for sharp equality, the isolate graphs plus D form a **maximal** partial 9-spread, not merely a partial spread that cannot be completed to a spread. This does not assert such an isolate completion exists.

## 1. Local constraint and exact normalization

For distinct labels a,b put t=a+b. Their common input has w=1/pi(t). The quotient D/(S_a+S_b) is the binary functional
Tr((y+a x)/t).
The value on each of the two endpoints of a must be equal, since the two sets of endpoint values of a and b are disjoint nonempty subsets of F2. It follows for every t!=0 that
Tr(delta_a(1/pi(t))/t)=0.
This is the homogeneous Agent 27 equation, independent of a. Existence of an invertible delta_a thus implies existence of an invertible solution of the same 31 homogeneous equations in 25 bits.

For a fixed label a, identify D/S_a with K by (y,x)->y+a x and normalize the endpoint difference by delta_a. Its orthogonal point bijection has component indexed by u!=0:
ell_a(w)(u)=Tr(rho_pi(w) delta_a(u)).
The 31 masks are exactly the g_c with c!=0, independent of the choice of invertible delta_a.

Scalar output normalization pi->s pi gives rho_(s pi)(w)=rho_pi(s w), preserving mask distances and invertible-delta feasibility (compose delta with input multiplication by s). We can therefore set pi(1)=1. For t!=0, let p_t(v)=pi(tv)/pi(t). These maps form an action of K* on the normalized twists, because (p_t)_s=p_(ts). We have
rho_(p_t)(w)=t rho_pi(w/pi(t)).
The input and component multiplications are invertible linear maps. Thus the histogram is orbit-invariant. Feasibility is orbit-invariant as well: delta'(w)=t^(-1) delta(w/pi(t)) solves the new equations and is invertible iff delta is. This justifies exhaustive checking of one normalized representative per orbit.

## 2. Finite exact certificate

The [standalone C++17 checker](../sims/twisted-binary-mask-gap-agent24.cpp) uses K=F2[T]/(T^5+T^2+1), the same encoding as Agent 27.

1. Enumerate all ordered independent columns (1,b,c,e,f) over F2; invertibility is checked on all 32 input evaluations. Retain the least packed column word in its p_t orbit.
2. Form the homogeneous core rows directly using field multiplication and trace. Binary elimination gives an explicit nullspace basis; enumerate all its combinations, check all 31 equations and invertibility on each nonzero input. Keep only twists admitting an invertible delta.
3. For each retained twist and each c!=0, compute all 32 bits of g_c. Compare it to the 31 masks w->f dot w, f!=0, using exact XOR population counts. Balanced masks have even distances, and the zero functional would have distance 16, so excluding it does not underestimate the claimed minimum.

Exact output:
- 322,560 normalized twists.
- 10,410 orbit representatives.
- 25 feasible representatives, each homogeneous nullity two and exactly two invertible delta solutions (50 total over representatives).
- Every feasible representative has the displayed histogram. No component is at distance zero or two.

The twist and delta feasibility counts agree with the optional earlier census of [Agent 16](twisted-binary-all-twists-agent16.md). The component distance census, label-independent gap and graph-intersection consequences are the new results. No general assertion about arbitrary nonlinear twists is made.

## 3. Quantitative obstruction for every linear graph

Take any linear graph T:Q->D, and at label a let R_a(w)=delta_a^(-1)(pi_a(T(w,pi(a)w+F2))-F_a(w)), with quotient pi_a(y,x)=y+a x. All maps here are binary linear; the minus sign equals plus.

It owns the input w at this label precisely when R_a(w)=0 or w. Let c_a be the number of such nonzero w. Distinct endpoints from different labels are disjoint, so each low input of Q can be owned by at most one label. There are exactly 32*31/2=496 low inputs, one per unordered pair of labels. The number M of low inputs not in the endpoint union is therefore exactly 496-sum c_a. In particular at most one label has R_a=0 or I.

By the elementary kernel incidence calculation in [the four-exception theorem](binary-dho-four-exception-lifts-agent24.md), a full label contributes 31. A rank-one restriction or its I-translate has form eI+u f (u,f nonzero); it contributes 15 if f(u)=0 (nilpotent) and 16 if f(u)=1 (idempotent). All remaining restrictions contribute at most 10: their two disjoint kernels each have dimension at most three, sum at most five, and the maximum of 2^r+2^s-2 is 8+4-2.

Let n_N,n_I count the two rank-one types and h count full labels (0 or 1). Then
M >= 176-21h-5 n_N-6 n_I.                       (1)

For each rank-one label the masks f and g_u=ell_a(.)(u) are balanced and at distance at least six. There are at least three w with f(w)=1 and g_u(w)=0. Except possibly w=u (possible only for idempotent type), these inputs are not owned by a, yet the graph's quotient functional in D/(S_a+S_b) has the value of the endpoints of a (since ell_a(w)(w)=0). Therefore it is not owned by the other label b either. Each nilpotent restriction forces at least three misses, each idempotent at least two. Every missed low input has only two incident labels, giving
2M >= 3 n_N+2 n_I.                              (2)

Since 5 n_N+6 n_I <= 6 (3 n_N/2+n_I) <=6M, (1) implies 7M>=176-21h. Thus M>=ceil(155/7)=23 always, and >=ceil(176/7)=26 if h=0. This rules out a graph lying wholly within the endpoint union, even without any isolates.

If a complete matching exists, its isolates partition all points off D not belonging to the endpoint union. Any additional 9-space disjoint from D must be a graph over Q. Its disjointness from every isolate would force M=0, contradiction. Hence the stated partial spread is maximal.

## Scope and reproducibility

Compile with g++ -O3 -std=c++17 and run; the exhaustive census and gap assertions pass. This does **not** solve sharpness of mu(2,9), the existence of even one isolate for Agent 27's published core, or arbitrary noninvariant completion. It rules out all extension-by-added-graph methods in the entire admissible linear-twist rank-five class, including nonbilinear offsets. The maximal partial spread branch must be attacked directly rather than by a spread-extension or rank-one switching argument.
