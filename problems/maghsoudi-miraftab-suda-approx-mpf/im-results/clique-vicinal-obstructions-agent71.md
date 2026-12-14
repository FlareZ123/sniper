# Vicinal domination and twin obstructions for approximate clique products

Agent 71 research team, 2026-12-14. Author-level derivation; no independent persistent-identity review is claimed.

Let `B,C` be adjacency matrices of two simple undirected graphs on a common finite vertex set `V`, `n=|V|`. Their product is the ordinary integer product `P=BC`. Let

\[
E=\{(i,j):P_{ij}\ne 1_{i\ne j}\},\qquad e=|E|.
\]

Thus diagonal positions and both orientations are counted separately, and every erroneous position counts once regardless of magnitude. The statements below do not need a congruence assumption on `n`. The empty and one-vertex cases are allowed when the displayed sets are empty.

## 1. One-sided neighborhood domination forces an error in a specified column

For distinct vertices `u,v`, write `v ≼_B u` when

\[
N_B(v)\setminus\{u\}\subseteq N_B(u)\setminus\{v\}.
\tag{1}
\]

Then

\[
P_{uu}\ge P_{vu}.
\tag{2}
\]

Indeed, for `x` outside `{u,v}`, the coefficient `B_ux-B_vx` is nonnegative. At `x=u` its product with `C_uu=0` vanishes. At `x=v` its contribution is `B_uv C_vu≥0`. Therefore

\[
P_{uu}-P_{vu}=B_{uv}C_{vu}
 +\sum_{x\notin\{u,v\}}(B_{ux}-B_{vx})C_{xu}\ge0.
\tag{3}
\]

The desired two entries are `P_uu=0` and `P_vu=1`. They cannot both hold. Thus at least one of `(u,u)` and `(v,u)` belongs to `E`.

Define the set of vertices which dominate some distinct vertex,

\[
D_B=\{u:\exists v\ne u,\ v\preceq_Bu\}.
\]

The forced errors for distinct `u` occupy distinct columns. Consequently

\[
\boxed{e\ge |D_B|.}
\tag{4}
\]

More precisely, if the diagonal position at `u` is correct, then **every** distinct `v≼_B u` gives the distinct off-diagonal error `(v,u)`. Hence

\[
\boxed{e\ge\sum_{u\in V}
 \begin{cases}
 1,&P_{uu}\ne0,\\
 |\{v\ne u:v\preceq_Bu\}|,&P_{uu}=0.
 \end{cases}}
\tag{5}
\]

Formula (5) is a columnwise lower bound; the first line counts the diagonal error alone. Applying the same argument to `Pᵀ=CB` gives the analogous **rowwise** statement for `C`, and therefore `e≥max(|D_B|,|D_C|)`.

These proofs actually require only that the right factor be entrywise nonnegative and have zero diagonal. Symmetry of the right factor is used only when transferring the statement by transposition.

## 2. Bounded vicinal width gives a nearly full linear lower bound

Let `w(B)` be the maximum size of a set of vertices no two of which satisfy either direction of (1). Equivalently, it is the width of the usual vicinal neighborhood preorder (or simply the maximum pairwise-incomparable set for (1), which suffices here).

The set `V\D_B` is pairwise incomparable: if distinct `u,v` in this set had `v≼_B u`, then `u` would lie in `D_B`. Thus `|V\D_B|≤w(B)`, and (4) gives

\[
\boxed{e\ge n-w(B).}
\tag{6}
\]

In particular, if every pair of vertices is comparable, then `e≥n-1`. This gives a degree-unrestricted, irregular-factor class with a linear obstruction. No graph-theoretic characterization of total vicinal order is needed for the theorem. If invoking the standard equivalence with threshold graphs, cite that characterization separately.

The exact bound is stronger than the width corollary when a minimal equivalence class has more than one vertex: members of such a class dominate one another and therefore all lie in `D_B`.

## 3. Twin classes force one error per vertex, with a two-factor union bound

Distinct `u,v` are twins in `B` if their neighborhoods agree outside `{u,v}`. This includes false twins (nonadjacent) and true twins (adjacent). A twin class of size at least two is a set in which every distinct pair are twins. Such a class is necessarily independent or complete; the external neighborhoods agree. The usual maximal twin classes are disjoint, but any collection of pairwise disjoint twin classes is enough below.

Let `T_B` be the union of disjoint nonsingleton twin classes of `B`. For each `u∈T_B`, choose another vertex `v` in its class. Since `v≼_B u`, Section 1 gives an error in column `u` at row `u` or `v`. This selected error lies in `T_B×T_B`. The selected errors are distinct because their columns are distinct. Hence

\[
\boxed{e\ge |T_B|.}
\tag{7}
\]

Let `T_C` analogously be the union of disjoint nonsingleton twin classes of `C`. Applying the transposed argument selects `|T_C|` errors in `T_C×T_C`, one per row in `T_C`. Call the two selected sets `F_B` and `F_C`. Every element of their intersection has its column in `T_B∩T_C`; since `F_B` contains one error per column,

\[
|F_B\cap F_C|\le |T_B\cap T_C|.
\]

Both selected sets lie in the actual error set, so

\[
\boxed{e\ge |F_B\cup F_C|
\ge |T_B|+|T_C|-|T_B\cap T_C|
=|T_B\cup T_C|.}
\tag{8}
\]

Consequently, if every vertex lies in a nonsingleton twin class of at least one factor, then `e≥n`. If `s_B,s_C` are the sets of vertices which are singleton twin classes in the respective maximal twin partitions, then

\[
\boxed{e\ge n-|s_B\cap s_C|.}
\tag{9}
\]

If `B` has at most `k` twin classes (bounded neighborhood diversity), at most `k` vertices can be singleton classes, so `e≥n-k`. The stronger exact expression (7) should be retained when the class sizes are known. In particular, arbitrary irregular blow-ups in which every class has at least two vertices cannot yield fewer than `n` ordered errors when used as either factor.

## 4. A quantitative near-domination alternative

For distinct `u,v`, put

\[
A_{uv}=\{x\notin\{u,v\}:B_{vx}=1,\ B_{ux}=0\}.
\]

These are exactly the entries preventing `v≼_B u`. The same expansion gives

\[
P_{uu}-P_{vu}\ge -\sum_{x\in A_{uv}}C_{xu}.
\tag{10}
\]

If both `(u,u)` and `(v,u)` are correct, their difference is `-1`, and hence

\[
\boxed{N_C(u)\cap A_{uv}\ne\varnothing.}
\tag{11}
\]

Thus every near-domination pair is either charged to one of two specified errors or is repaired by a literal opposite-factor neighbor in the mismatch set. This is a necessary statement with no bounded-multiplicity assumption.

For any specified directed family `\mathcal Q` of distinct pairs `(v,u)`, define

\[
q_u=|\{v:(v,u)\in\mathcal Q\}|,
\quad
\rho_u=|\{v:(v,u)\in\mathcal Q,
             A_{uv}\cap N_C(u)\ne\varnothing\}|.
\]

At least `q_u-ρ_u` selected off-diagonal positions in column `u` are erroneous whenever its diagonal is correct. If the diagonal is erroneous, at least one error occurs in the column. Therefore

\[
\boxed{e\ge\sum_u\min\{1,q_u-\rho_u\}.}
\tag{12}
\]

All terms here are nonnegative integers. A sharper conditional sum retains `q_u-ρ_u` for columns whose diagonal is known correct, exactly as in (5). A mismatch-size bound alone does not bound `ρ_u`: a single exceptional opposite-factor neighbor may repair arbitrarily many near-domination pairs. Any use of this alternative must control that overlap, rather than silently multiplying the number of near twins by a degree bound.

## 5. A universal or isolated vertex in either factor forces at least n errors

For `n≥2`, if either factor has a vertex of degree `n-1` or of degree zero, then

\[
\boxed{e\ge n.}
\tag{13}
\]

### Universal vertex

Suppose `z` is universal in `B`. A fully correct column `u` would satisfy `Bc=1-e_u` for `c=C[*,u]`. Since `c_u=0`,

\[
c^TBc=\sum_xc_x=d_C(u).
\]

The quadratic form of a symmetric zero-diagonal integer matrix is even. A correct column is nonzero for `n≥2`, so `d_C(u)` would be positive and even, hence at least two.

If `u=z`, correctness of its diagonal gives `0=P_zz=d_C(z)`, a contradiction. If `u≠z`, the term `B_uz C_zu` in the clean diagonal implies `C_zu=0`. Universality then gives

\[
1=P_{zu}=\sum_{x\ne z}C_{xu}=d_C(u)\ge2,
\]

again a contradiction. Every column has an error, proving (13).

### Isolated vertex

Suppose `z` is isolated in `B`. Its row already contributes the `n-1` off-diagonal errors. If these were all errors, writing `m=n-1` and deleting `z` would give simple undirected adjacency matrices `B_0,C_0` and a Boolean vector `c` with

\[
B_0C_0=J_m-I_m,\qquad B_0c=1_m.
\tag{14}
\]

For `m=1` the second equation is impossible because `B_0=0`. For `m≥2`, transposition gives `C_0B_0=J_m-I_m`. Associativity shows `B_0J_m=J_mB_0`, so `B_0` is regular of some positive degree `r`. The exact row quadratic-form identity shows `r` is even. Summing a column of the first equation in (14) gives `r d_{C_0}(j)=m-1`, while summing the second gives `r|c|=m`. Hence `r` divides two consecutive integers, forcing `r=1`, contrary to evenness. Thus at least one additional error exists and `e≥n`.

Transposition proves both cases for `C` as well. In particular any factor obtained by successively adjoining isolated or universal vertices has this obstruction, since its last vertex has one of the two stated degrees. This formulation avoids any external graph-class characterization.

## 6. Bounded-codegree hubs force bounded clean opposite degrees

Let `z` be a vertex of `B` with exactly `q` nonneighbors other than itself, and let `M` be that nonneighbor set. For any fully correct column `u`, write `c=C[*,u]` as above. If `u≠z` and `u∉M`, its correct diagonal forces `C_zu=0`, and the correct `(z,u)` entry gives

\[
d_C(u)=1+\sum_{x\in M}C_{xu}\le q+1.
\tag{15}
\]

If `u=z`, its correct diagonal gives `d_C(z)≤q`. Therefore every fully correct column outside `M` has a positive even C-degree at most `q+1`.

Now suppose `n≥2`, `n≠1 (mod 4)`, and use the actual doubly clean set `U`, with `m=|U|`, `t=n-m≤2e`. If `U⊆M`, then `n≤2e+q`. Otherwise all clean C-degrees have the common value `s`, and (15) gives

\[
s\le 2\left\lfloor\frac{q+1}{2}\right\rfloor.
\]

Using the established A128 clean-degree theorem `n≤5e min(r,s)` in this second case gives the explicit alternative

\[
\boxed{n\le2e+q\quad\text{or}\quad
n\le10e\left\lfloor\frac{q+1}{2}\right\rfloor.}
\tag{16}
\]

The first alternative includes an empty clean set. For each fixed `q` this is a linear lower bound on `e`, without a bound on the other degrees or on error multiplicities. Only this corollary invokes the existing clean-degree theorem and its residue assumption; the correct-column calculation (15) is unconditional. A sublinear-error sequence must therefore have the number of nonneighbors of every vertex tend to infinity.

## 7. Exact finite corroboration

`check_vicinal_agent71.py` independently constructs the literal integer products for every ordered pair of simple undirected factors on `1≤n≤5`: **1,052,741 pairs**. It checks (4), the stronger columnwise (5), the width bound (6), the two-factor twin union bound (8), every near-domination inequality (10), the universal/isolated-vertex theorem (13), and the unconditional correct-column degree bounds (15). All pass. The code also checks transitivity of the finite vicinal relation and its twin equivalence directly. NumPy performs only batched ordinary integer multiplication; the proof above is analytic and does not rely on this finite census.

## Boundary and scope notes

- Classes of size one contribute no obligation. Classes of size two are included; either a diagonal or the sole off-diagonal position in the relevant column must be wrong.
- The conclusions do not assert that a graph with many twins has small rank, nor that ordinary product errors have bounded magnitude.
- The union bound (8) uses the internal location of the twin witnesses. For general one-sided domination the forced row need not also be in `D_B`, so replacing `max(|D_B|,|D_C|)` by `|D_B∪D_C|` is not justified by this proof.
- These are companion structural obstructions for the unrestricted clique-error problem. They do not prove a universal linear lower bound for arbitrary twin-free factors.



## Current relation to the unrestricted bound

The unrestricted linear order has been established by A79 and the explicit coefficient improved in [the Agent71 refinement](clique-linear-refinement-agent71.md). References above to excluding sublinear constructions describe the motivation. This structural theorem is retained for its exact hypotheses and stronger parameter information; it does not supersede the unrestricted bound where its numerical constant is weaker. No additional original-problem count.
