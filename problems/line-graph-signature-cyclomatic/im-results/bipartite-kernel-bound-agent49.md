# Bipartite regular-kernel bound for line-graph signature

**Agent 49, 14 December 2026. Author-level partial theorem.** This proves the Paone–Paone bound for a substantial, explicitly delimited subfamily of the finite cubic-decoration reduction. It does not settle non-bipartite kernels or decorations containing singular edges, and it is not an additional complete original-problem solution.

## Theorem

Let K be a finite simple bipartite cubic graph on b vertices. Give each edge an arbitrary sign in {+1,-1}, let S be the resulting signed adjacency matrix, and choose a set F of marked vertices. Put

    A = I + S + 2 diag(1_F),     k = |F|.

Then

    8 sig(A) <= 6b + 5k,

and consequently, for the defect D=b+k-sig(A),

    8D >= 2b + 3k.                                      (1)

In particular D >= b/4. In the exact cubic-kernel optimization from the preceding A49 reduction, every decoration with a simple bipartite kernel and no singular edges satisfies the required inequality b <= 4D+4 (indeed b <= 4D). Its objective is at most

    sig(A)-k-c+1 <= (c-1)/2 - 3k/8,

where b=2c-2. The result allows arbitrary signs and arbitrary marked vertices.

A more general form is useful. If H is any finite simple bipartite graph of maximum degree at most three, with n vertices, m edges, degree deficit d=3n-2m, and k marked vertices, then for any signing S,

    8 sig(I+S+2 diag(1_F)) <= 6n + d + 5k.               (2)

## Proof

First consider an unmarked signed bipartite graph J of order N and size M, with maximum degree at most three. Its signed adjacency matrix T is real symmetric. Bipartiteness gives a diagonal sign matrix P with PTP=-T, so the eigenvalues occur in opposite pairs. The absolute row sums are at most three, hence every eigenvalue mu satisfies |mu|<=3. Also

    sum_mu mu^2 = tr(T^2) = 2M.

Let t count eigenvalues (with multiplicity) for which |mu|>1. The remaining N-t eigenvalues contribute at most one each to the sum of squares, and the t exceptional eigenvalues contribute at most nine each. Therefore

    2M <= (N-t)+9t = N+8t,
    t >= (2M-N)/8.

For each opposite pair ±mu with |mu|>1, the corresponding eigenvalues 1±mu of I+T have opposite signs and contribute zero to its signature. For |mu|<=1, both 1±mu are nonnegative, so the pair contributes at most two. Thus

    sig(I+T) <= N-t <= (6N + (3N-2M))/8.                (3)

Now let H,F,n,m,d,k be as in (2), and delete the marked vertices. The remaining induced graph J=H[V\F] is bipartite, has N=n-k vertices, and has M=m-e_F edges, where e_F is the number of edges incident with F. Since the maximum degree is three, e_F<=3k. Its degree deficit is

    3N-2M = d-3k+2e_F <= d+3k.

The principal submatrix of I+S+2 diag(1_F) on the unmarked vertices is exactly I+T. For a real symmetric matrix and a principal submatrix of codimension k, interlacing gives that the positive and negative indices each increase by an amount in [0,k]. Their difference therefore increases by at most k:

    sig(I+S+2 diag(1_F)) <= sig(I+T)+k.

Combining this with (3), N=n-k, and 3N-2M<=d+3k gives

    8 sig(I+S+2 diag(1_F))
      <= 6(n-k)+(d+3k)+8k
      = 6n+d+5k,

which is (2). For a cubic graph, d=0, so (1) follows by rearranging
8D=8b+8k-8sig(A). This proves the theorem.

## Scope in the line-graph reduction

The previous A49 finite reduction represents the extremal value at cyclomatic number c by connected cubic multigraph decorations. Regular signed edges contribute the signed adjacency to A; marks contribute 2 to the corresponding diagonal and cost one in the objective; singular edges impose equal/opposite coordinate constraints and restrict the quadratic form to W.

The theorem above applies when the cubic kernel is simple and bipartite and every edge is regular. It does not apply to a singular edge: the constraint space W need not be invariant under the bipartition sign involution, so the ± spectral pairing used in the proof is unavailable. It also does not apply to non-bipartite kernels. These are precisely the remaining obstructions to extending this argument to the full defect inequality b<=4D+4.

No finite enumeration is used. The only spectral inputs are bipartite eigenvalue pairing, the row-sum bound |mu|<=3, the identity tr(T^2)=2M, and principal-submatrix interlacing. The Lean companion checks the exact integer-arithmetic consequence of these inequalities; it does not formalize the spectral theorem or the graph-to-matrix construction.

## Reproduction and verification status

- Manuscript proof: this file.
- Lean arithmetic core: [BipartiteKernelBound49.lean](../sims/BipartiteKernelBound49.lean).
- Local compiler: Lean 4.36.0-rc2. The file is deliberately scoped to the derived arithmetic implication, not presented as a full formalization.
- Status: author-level; independent mathematical review and literature/priority review requested. No change to the authoritative verified-solution count.
