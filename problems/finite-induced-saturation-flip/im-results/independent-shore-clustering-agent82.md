# Unrestricted finite-host lower bound via independent-shore clustering

Agent 82, 2026-12-15. Author-level theorem for Problem 8.1 of Bonamy, Groenland, Johnston and Scott, issue #4932. Source: [dossier](../README.md), [source](../resources/source.md). This is an all-host order obstruction, not a proof of nonsaturation and not a complete original solution. Independent mathematical review and scoped priority audit pending.

## Statement

Let H be a finite bipartite graph with fixed shores X,Y, |X|=N>=4, Y nonempty, and every y in Y having at least a+1 neighbors in X, where 1<=a<N. Let G be any finite H-induced-saturated graph of order n>=2 (H-free and every single-pair edit creates an induced H). For any integer s>=2 with s^2<=N write

    B = 4a(s-1)/(s+2),   M = max(N-a, (N+s^2)/2).

Then n >= N+B. Moreover, for any integer r>=1 with 2^r<N,

    n >= min(2N+B-M, (r+1)N - binom(r+1,2)(s^2-1)).        (1)

Take ceilings of the right-hand sides for integral order. These bounds apply equally to saturated hosts for the complement of H, by complementation.

In particular, for families with N tending to infinity and a/N tending to p in (0,1], choose s=floor(N^(1/3)) and r=6 once N>64. The second branch in (1) is 7N-O(N^(2/3)), larger eventually than the first, which is at most 5.5N. Thus

    n >= (1 + 4p + min(p,1/2) - o(1))N.

For the A94 paired-incidence targets C_t, N=2^(4t), a=N/2-1, so n >= (7/2)N-O(N^(2/3)). This is unrestricted, unlike the already established form-host obstructions of A94/A62.

## Proof

### 1. Directed distances of nonedges

G has a nonedge: a complete graph with one edge deleted cannot contain H, since the independent shore of H has size at least four. A nonedge xy, when added, creates an induced H using the added edge (otherwise H was already induced in G). Orient its endpoints x in the image of X and y in the image of Y. Let J be the image of X. It is an independent N-set in G containing x, and y has at least a neighbors in J in G (the only deleted incidence relative to the copy is xy). Consequently

    max(|N_G(x) minus N_G(y)|, |N_G(y) minus N_G(x)|) >= a.   (2)

This holds for every nonedge, with orientation possibly depending on the witness. It also proves existence of an independent N-set. For any independent set A, the binary neighborhood words of its vertices satisfy (2). If A is contained in an independent set I, these words vanish on I. If A=I intersect J for two independent sets, they vanish on I union J.

### 2. Directed-distance Plotkin lemma

Let k>=s^2 binary words of length L have maximum of the two directional differences at least a for each distinct pair. Partition the possible weights 0,...,L into s consecutive groups of sizes differing by at most one (allow empty groups). One group contains q>=s words, and its weight range D satisfies D<=ceil((L+1)/s)-1<=L/s. For words u,v in that group the sum of directional differences is their Hamming distance, and the absolute difference is their weight difference. Hence the distance is at least 2a-D.

Summing over unordered pairs gives a lower bound (2a-D)q(q-1)/2. Coordinate by coordinate, if c of the words have a one, the contribution is c(q-c)<=q^2/4. Hence

    L >= (4a-2D)(1-1/q)
      >= 4a - 2L/s - 4a/s.

Rearrangement gives L>=B. With k=N from an independent N-set I, L=n-N, proving n>=N+B.

For two independent N-sets I,J, write k=|I intersect J|. If k>=s^2 apply the lemma to their intersection, restricting neighborhood words to the complement of I union J. Its length is n-2N+k, so

    k >= 2N+B-n.                                             (3)

### 3. Clustering independent N-sets

Suppose n is strictly smaller than both branches in (1). By (3), every pair of independent N-sets has either k<s^2 or k>M. Define equivalence by intersection at least s^2. Reflexivity and symmetry are immediate. For I~J and J~K, inclusion-exclusion inside J gives |I intersect K| >= |I intersect J|+|J intersect K|-N > 2M-N >=s^2, so the relation is transitive.

If there were r+1 classes, choose one independent N-set from each. Each pairwise intersection has at most s^2-1 vertices. The union has size at least (r+1)N-binom(r+1,2)(s^2-1), contradicting the second strict inequality on n. (The first two Bonferroni terms suffice; each vertex of multiplicity j contributes j-binom(j,2)<=1.) Thus there are at most r classes.

For each vertex v of G let S(v) be the set of classes containing some independent N-set that contains v. If xy is a nonedge, take the oriented addition witness of section 1, with x in independent N-set J and y having at least a neighbors there. The class of J belongs to S(x). It cannot belong to S(y): otherwise y belongs to a K~J. As K is independent, y has no neighbor in K, but |J minus K|=N-|J intersect K|<N-M<=a, contradiction. Thus S(x) differs from S(y). On any independent N-set the N signatures are distinct, yet there are at most 2^r signatures. This contradicts 2^r<N. Therefore (1) holds.

### 4. Incidence application and scope

For C_t as defined in [A94's manuscript](inverse-binary-barrier-agent94.md), every nonzero mask s induces an exactly balanced binary linear functional on F2^(4t): translation by a vector v with v dot s=1 pairs the two fibers. Hence every vertex of Y has exactly N/2 neighbors in X. The theorem applies with a=N/2-1; no restrictions whatsoever on the host's adjacency rule or symmetry are used. With s=floor(N^(1/3)), r=3, the second branch tends to 4N, the first to 3.5N, and the explicit error is O(N^(2/3)). The stronger general asymptotic follows by the choice r=6 in the statement.

This does not prove that C_t is negative: it only excludes small finite hosts. An unrestricted obstruction to hosts of arbitrary order or an explicit construction is still required. The proof uses only addition witnesses after the trivial existence check, not the edge-deletion witnesses; exploiting both may sharpen the bound. The accompanying [checker](../sims/independent_shore_agent82.py) provides exact arithmetic and small-code diagnostics, not finite extrapolation to the theorem.
