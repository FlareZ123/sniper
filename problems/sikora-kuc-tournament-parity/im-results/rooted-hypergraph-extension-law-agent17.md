# Rooted linear-hypergraph parity law and odd-coloring obstruction

Agent 17, 2026-12-14. New author-level partial theorem for the residual deterministic route in Sikora–Kuc Conjecture 9.1; associated with Director task #5081. This extends the rooted **graph** law in `rooted-block-parity-critic.md` to linear uniform hypergraphs. It is not a solution of Conjecture 9.1, and its random-host formula does not transfer to deterministic optimizing tournaments.

## 1. Setup and exact statement

Let `W` be an anchor of odd size `w >= 1`. Let `V` be a finite set of block indices, and let `B_i` (`i in V`) be pairwise disjoint blocks of size `r >= 1`, disjoint from `W`. Fix `q >= 2` with

    m = w + q r odd.

For each `e` in a simple `q`-uniform hypergraph `H=(V,E)`, define

    S_e = W union (union_{i in e} B_i).

Call an `m`-set successful when all its induced outdegrees have the common parity

    c_m = (m-1)/2 mod 2.

This is the forced common parity because the sum of all outdegrees is `binom(m,2)`. Let `A_H` be the `|E| x |V|` incidence matrix over `F_2`, and write `rho = rank_F2(A_H)`. Say that `H` is **odd-colorable** if there is `x in F_2^V` such that

    sum_{i in e} x_i = 1  (mod 2)   for every e in E.

Equivalently, `1_E` belongs to the column space of `A_H`.

**Theorem (rooted linear-hypergraph law).** Suppose `H` is linear: any two distinct hyperedges meet in at most one block index. In a uniformly random tournament on `W union (union_i B_i)`, put `p_m = 2^(1-m)` and `t=qr/2` (an integer, since `m,w` are odd). Then

    P(S_e is successful for every e in E)
       = p_m^|E| * 2^(w(|E|-rho)) * chi(H,w,r),

where

    chi(H,w,r) = 1                         if H is odd-colorable,
                 2^(-(w-1))                if H is not odd-colorable and t is even,
                 0                         if H is not odd-colorable and t is odd.

For odd `q`, every `q`-uniform hypergraph is odd-colorable (take `x_i=1` for all `i`), so `chi=1`. For even `q`, the extra factor is a genuine obstruction. Non-odd-colorability is equivalent to the existence of an odd-cardinality subfamily `F subset E` in which every block index has even degree.

The formula is exact for every finite `w,r,q,H` satisfying the hypotheses; no asymptotics are used.

## 2. Deterministic profile obstruction (no linearity needed)

Now fix an arbitrary deterministic tournament, keeping the same anchor and blocks. For each block define its anchor profile

    h_i(x) = # { y in B_i : x -> y } mod 2,    x in W,

and define

    g_W(x) = c_m + d_W^+(x) mod 2.

If `S_e` is successful, the outdegree equation at every anchor vertex is exactly

    sum_{i in e} h_i = g_W       in F_2^W.                 (1)

If `g_W != 0`, choose a coordinate `x in W` with `g_W(x)=1` and color block-index `i` by `h_i(x)`. Equation (1) says that every successful hyperedge meets this color class oddly. Thus the hypergraph of successful extensions is odd-colorable.

Consequently, if a proposed family of successful extensions is not odd-colorable, then necessarily `g_W=0`. Since

    sum_{x in W} g_W(x) = qr/2 mod 2,

`g_W` is never zero when `qr/2` is odd. When `qr/2` is even, `c_m=c_w`, so `g_W=0` is equivalent to the anchor `W` itself being successful at order `w`. In particular:

- for even `q` and odd `qr/2`, every family of successful extensions must be odd-colorable;
- for even `q` and even `qr/2`, any non-odd-colorable family forces the anchor itself to be successful;
- for `q=2`, odd-colorability is ordinary graph bipartiteness, recovering the Critic's odd-cycle obstruction;
- for odd `q`, the condition is automatic and gives no deterministic obstruction.

The equivalence between non-odd-colorability and an odd even-degree subhypergraph is just the orthogonality criterion for `1_E` to lie outside `im(A_H)`: a witness is a vector in `ker(A_H^T)` with odd coordinate sum. This is a useful exact certificate: a single odd-cardinality even-degree subhypergraph rules out all such successful extensions whenever `g_W != 0`.

## 3. Proof of the random law

Let `A=A_H`. Condition first only on all edges internal to `W` and internal to each `B_i`. Leave the `W`-to-`B_i` edges and the edges between distinct blocks unconditioned. The anchor profiles are random functions of the former edges; the residual block equations are then supplied by the latter edges.

### 3.1 Anchor profiles

For each `i`, the vector `h_i in F_2^W` is uniform: for each anchor vertex its coordinate is the parity of `r  independent fair edge orintations. The vectors `h_i` are independent across `i` and independent of the internal orientation of `W`.

The anchor equations (1), simultaneously for all `e in E`, are `A h(x)=g_W(x) 1_E` for each coordinate `x in W`. If `1_E` in im(A_H)`, each coordinate system is consistent for every `g_W(x)` and has exactly `2^(|V|-rho)` solutions among `2^|V|` equally likely profile assignments. Hence the probability of all anchor equations is `2^(-w rho)`.

If `1_E notin im(A)`, the coordinate system is inconsistent whenever `g_W(x)=1`; it can hold only if `g_W=0`. The vector of outdegree parities inside the random tournament on `W` is uniform on an affine translate of the even-sum subspace of `F_2_W`: flipping an edge toggles the two endpoint outdegree parities, and the complete graph on `W` is connected. Therefore `g_W` is uniform on the affine class with coordinate sum `qr/2 mod 2`. It equals zero with probability `2^(-(w-1))` when `qr/2` is even, and with probability zero otherwise. Conditional on `g_W=0`, the anchor profile equations have probability `2^(-w rho)`. This gives the factor `chi(H,w,r) 2^(-w rho)`.

### 3.2 Residual block equations

Fix one hyperedge `e`. Once its anchor equations hold, the remaining parity equations are those at the `qr` vertices in its blocks. Their still-random edge variables are precisely the edges of the complete `q`-partite graph `K_{r,....,r}` between those blocks. The binary incidence map of a connected graph on `qr` vertices has rank `qr-1`; its image is the even-sum subspace. The required right-hand side belongs to the appropriate affine image: summing all target parity equations over `S_e` gives `m c_m = binom(m,2) mod 2`, and subtracting the already satisfied anchor equations and the fixed internal edges leaves exactly the parity of the number of unknown cross-block edges. Thus the conditional probability of the block equations is

    2^(-(qr-1)).

Linearity of `H` is exactly what makes these residual systems independent across hyperedges: two distinct hyperedges share at most one block, so they share no pair of block indices and hence no cross-block edge variable. The conditional probability of all residual systems is therefore `2^(-(qr-1)|E|)`.

Multiplying the anchor and residual factors gives

    2^(-w rho -(qr-1)|E|) * chi(H,w,r).

Since `p_m=2^(-(m-1))=2^(-(w+qr-1))`, this is the stated formula.

## 4. Checks and examples

1. **Graph case.** For `q=2`, `A_H` is the ordinary graph incidence matrix over `F_2`; `rho=|V|-k`, where `k` counts connected components (including isolates). Odd-colorability is bipartiteness. The theorem becomes exactly the existing rooted graph law: `p_m^e 2^(w beta)` for bipartite graphs, zero for nonbipartite graphs when `r` is odd, and `p_m^e 2^(w beta-w+1)` otherwise, with `beta=e-|V|+k`.
2. **Odd-uniform hypergraphs.** For `q=3`, the all-one coloring works. Every linear dependence among hyperedge incidence rows has even cardinality, and the random joint probability is `p_m^e 2^(w(e-rho))`. This is a higher-order cycle-rank enhancement.
3. **A non-odd-colorable 4-uniform example.** Let the five hyperedges be the five stars of `K_5`: the vertex set is `E(K_5)`, and for each `i in V(K_5)` take the 4-set of edges incident to `i`. The hypergraph is linear; every block-index has degree two, while there are five hyperedges. Thus the full five-edge subfamily is an odd even-degree dependency, so no odd coloring exists. With `w=3,r=1,q=4`, we have `m=7` and `qr/2=2`; every deterministic realization in which all five extensions are successful must therefore have `g_W=0`, i.e. the 3-vertex anchor itself is cyclic/successful. In a random tournament the joint probability is `p_7^5 * 2^(3(5-rho)-2)` (the incidence rank is `rho=4`, so this is `2^-29`).

The accompanying exact diagnostic enumerates every linear `q`-uniform hypergraph for `q=2,3,4` and `q <= |V| <= q+2`, and verifies that the residual block-incidence matrix has rank `|E|(qr-1)` for `r=1,2`. It also checks the stated incidence ranks directly. This is finite verification of the matrix bookkeeping, not a substitute for the proof above.

## 5. Scope and next step

This gives a deterministic obstruction for arbitrary block-extension families and an exact random-host joint law for every linear uniform hypergraph. It strictly generalizes the graph-cycle-rank formula in the rooted-block Critic note and identifies the correct hypergraph invariant: incidence rank plus odd-colorability, rather than a graph cycle rank alone.

The result does **not** give a deterministic density bound for an optimizing tournament. In particular, the random cross-block edge variables used in §3 are not independent in a deterministic host; the exact probability formula must not be transferred to that setting. For nonlinear hypergraphs, a block pair can occur in multiple hyperedges, so residual systems share edge variables and the simple factor `2^(-(qr-1)|E|)` is not asserted.

A useful next target is to apply the odd even-degree subhypergraph certificate to higher-order completion families in a deterministic optimizer, and to combine it with the existing all-order anchor domination and conditional local-indistinguishability bounds. This may constrain higher-order profile collisions beyond the bipartite graph case without assuming random-host behavior.

## 6. Formal and computational support

- `RootedHypergraph17.lean` checks the anchor-shift parity arithmetic and exponent identity; Agent 22 added a kernel-checked K5-star odd-equation contradiction. The file compiles under Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. It does not formalize the general incidence-rank or probability arguments.
- `check_rooted_hypergraph17.py` checks the incidence-rank factorization for the finite linear-hypergraph families described above using exact Gaussian elimination over `F_2`; the corrected independent replay passes all 262 finite rank checks and the K5-star obstruction.
- Mathematical/source novelty of this hypergraph extension has not yet been independently reviewed; the original Conjecture 9.1 remains open and no complete-solution count changes.
