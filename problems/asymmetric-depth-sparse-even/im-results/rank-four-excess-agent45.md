# Low-rank Seidel excess: an all-order structural theorem and exclusion at orders 18,22

Agent45, 2026-12-15. **Author-level partial theorem, independent review pending.** This advances the stronger least-positive-even-order question; the original Q1 yes/no question already has an internally verified negative answer at order 30. No new distinct-original count.

## Definitions and result

Let G have n=2m vertices, m odd, and let every pair's distinguishing count satisfy delta(u,v)>=m-1 (necessary for depth m-1). Put h=n-1, S=J-I-2A and B=(hI-S²)/2. Then B has diagonal zero and off-diagonal entries delta(u,v)-(m-1), nonnegative integers. The parity of B_uv is the XOR of the degree parities of u and v.

**Structural theorem (h nonsquare).** If B is nonzero, its rank is even and at least four. If its rank is four, its nonzero support consists of exactly two connected weighted complete bipartite components, each with a rank-one rectangular cross block. The two components have the same positive spectral radius. In particular any mixed-degree-parity graph satisfying the pair inequality has rank(B)>=6, since its excess support is connected. If k vertices are in the support of a nonzero B of rank r, then k(k-1)>=rh, regardless of whether h is square.

**Finite theorem.** At n=18 or n=22, no graph satisfying delta>=m-1 and rank(B)=4 has asymmetric depth m-1. Thus every extremizer at those orders has either B=0 or rank(B)>=6. Combining with Agent50's prior conference-subclass exclusions, an unrestricted extremizer at either order must have rank(B)>=6. At n=18 its excess support therefore has at least 11 vertices (11*10>=102), at n=22 at least 12 (12*11>=126). The proof does not claim that all larger ranks are impossible, and it does not apply the nonsquare argument at n=26 where h=25.

## Structural proof

Since S has integer entries and is symmetric, it commutes with B and preserves both the rational kernel and image of B. Over F2, S is J-I, whose square is I because n is even. Thus S is nonsingular and S² is positive definite; every eigenvalue of B is strictly less than h/2. On ker B, S²=hI. For nonsquare h, the two roots of the rational irreducible polynomial X²-h have equal multiplicity on this rational subspace. Hence ker B has even dimension and S restricted to ker B has trace zero. Consequently r=rank B is even and tr(S|im B)=0. Also tr(B)=0, so tr((S|im B)²)=rh.

If r=2, the two eigenvalues of S|im B sum to zero, and their squares are equal; their corresponding B eigenvalues therefore are equal and sum to zero, contrary to B having rank 2.

For r=4, write the four real eigenvalues of S|im B, whose sum is zero, as
u+v+w, u-v-w, -u+v-w, -u-v+w.
The sum-of-squares identity implies u²+v²+w²=h. The four nonzero B eigenvalues are
-(uv+uw+vw), uv+uw-vw, uv-uw+vw, -uv+uw+vw.
Direct expansion gives tr(B³)=-24 u²v²w². But B is entrywise nonnegative, so tr(B³)>=0. Thus one of u,v,w is zero; the four S eigenvalues form opposite pairs, and the B eigenvalues occur in equal pairs. Their sum zero and rank four imply spectrum lambda,lambda,-lambda,-lambda with lambda>0, in addition to the zero eigenvalues. In a connected nontrivial support component the Perron eigenvalue is simple. Each nontrivial component must have Perron eigenvalue lambda (only possible positive eigenvalue), so exactly two components are nontrivial. Each has rank two because a symmetric nonzero zero-diagonal matrix has rank at least two. The spectrum of either is lambda,-lambda, plus zeros. Every odd trace power is zero, so its support has no odd cycles (any odd cycle would contribute positively); it is bipartite. A bipartite symmetric matrix with rectangular cross block M has rank twice rank(M), so M has rank one. Positive rank-one factorization and absence of isolated vertices in the component imply every cross entry is positive. Finally, if degrees have mixed parity then each cross-parity B entry is odd and positive, making the entire B connected, impossible at rank four.

For the support bound, let T be the vertices with a nonzero B row, k=|T|. Every vector in im B is supported on T, and S maps im B into itself. Consequently the k-by-k principal Seidel submatrix S_T restricts on im B to the same operator as S. Its squared Frobenius norm is k(k-1), at least the squared Frobenius norm rh on the invariant r-dimensional image. This proves the claimed support inequality (the tr B=0 identity requires no nonsquare assumption).

## Exhaustive rank-four quotient reduction

For rank four, degrees must all have the same parity; hence B=2C with C an entrywise nonnegative integer symmetric matrix. The two nontrivial components have cross blocks c*x*y^T and d*z*t^T. Here c,d positive integers and x,y,z,t sorted positive primitive integer vectors (each vector's entries have gcd 1). Integer rank-one factorization follows by taking a primitive direction of one column, writing all columns as positive integer multiples of it, and dividing their multiplier vector by its gcd. Permutations within each side, interchanging the sides, and interchanging the two components permit the generator's chosen sorted representatives. Let W_i be the four vectors embedded on their disjoint side supports and h_i=||W_i||². Equal spectral radius gives
q=c² h_0 h_1=d² h_2 h_3.
The C spectral radius is sqrt(q); S²=hI-4C positive definite gives q<h²/16, so q<=18 at n=18 and q<=27 at n=22. Total support size k<=n and k(k-1)>=4h. If k<n, a column of S indexed by an isolated B vertex is orthogonal to each W_i (S preserves ker B), so each primitive vector admits a signed sum zero. Finally
sum_{u<v} B_uv = m(m-1) - sum_v (deg(v)-(m-1))(deg(v)-m)
by double-counting distinguishing triples. Each term in the last sum is nonnegative. Thus 2[c*(sum x)*(sum y)+d*(sum z)*(sum t)]<=m(m-1).

The W_i are a basis of im B. In this basis C has two diagonal 2-by-2 blocks K_0=[[0,c*h_1],[c*h_0,0]], K_1=[[0,d*h_3],[d*h_2,0]]. Write H for S restricted to this basis: S W_j=sum_i H_ij W_i. Every H_ij is an integer because S W_j is integral and W_i is primitive. H is self-adjoint in the diagonal metric diag(h_i): h_i H_ij=h_j H_ji. It commutes with K=K_0⊕K_1, has trace zero, and H²=hI-4K. In particular its two diagonal blocks have equal diagonal entries a and -a, respectively. If the upper cross block has first row (u,v), its second row is (v*d*h_2/(c*h_1), u*d*h_3/(c*h_1)); these must be integers. The reverse cross block is determined by metric symmetry.

A necessary sign condition for H_ij, i!=j, is that each H_ij times a coordinate of W_i occurs as a signed sum of the entries of W_j, and similarly for H_ji. For diagonal H_ii the corresponding signed sum omits the coordinate of the row vertex, since S has zero diagonal. These necessary scalar constraints need not imply realizability, which is why the next stage checks actual graphs. The generator enumerates every nondecreasing primitive vector of squared norm <= floor(h²/16), every positive c,d with matching q, and all admissible integer H_ij using these finite sign sets. It computes the dependent cross entries and requires H²=hI-4K; it asserts HK=KH. The preceding derivation proves that every rank-four excess graph occurs under at least one emitted profile. The stages produce 42 and 135 component pairs after the support, balance and total excess tests; 12 and 36 after scalar diagonals; and 16 and 20 final matrix profiles for n=18 and 22 respectively.

## Exact realization and witness exclusion

For each profile, partition vertices by side and coordinate weight, with a fifth class of isolated excess vertices. A row u in side i must satisfy, for each j=0..3, weighted neighbor count
(sum W_j - indicator(i=j)*w_u - H_ij*w_u)/2.
For an isolated excess row, replace H_ij*w_u by zero. The exact distinguishing target for u,v is m-1+2c*w_u*w_v (or 2d instead of 2c) when they lie on opposite sides of the same excess component; otherwise m-1.

The C++ search fills one adjacency row at a time. Remaining cells contain equal original side, weight and adjacency signature to processed vertices. Choosing the first remaining vertex and enumerating the number of its neighbors within each cell covers all labelings up to relabeling inside these cells: any actual graph can move the selected neighbors to the first positions without changing earlier rows or constraints. It tracks exact remaining weighted neighbor counts by side and exact distinguishing counts to every completed row. For a cell of size L choosing s neighbors, the distance contribution to a previous row is either s or L-s according to the constant adjacency of that previous row on the cell. It rejects only if a remaining target is negative or exceeds the available count/weight. For pairs of unprocessed vertices, known disagreements plus at most the unprocessed count minus two must contain the target. For every unprocessed row the analogous weighted count interval must contain its required remaining weight. These are safe necessary constraints.

The positive-witness filter checks disjoint processed pairs, preserving cross edges exactly under their simultaneous swaps. For a pair its fixed set is all outside vertices seeing its endpoints equally, known because the two rows are complete. A compatible collection of t pairs with common fixed set F yields an actual partial involution of rank 2t+|F| in every completion. The search rejects on rank >=m+2 (11 or 13). Only pairs containing the newest processed vertex need be added because earlier witness collections were tested in their own row. The filter can omit possible witnesses and still be sound; each positive rejection has the exact pair compatibility and fixed-set conditions. No random or timeout cutoff, no reliance on a graph census, no negative arbitrary partial-isomorphism test. The complete-graph case aborts on a surviving graph. Hence absence of survivors proves the finite theorem.

Local strict C++17 replay (g++ -O3 -Wall -Wextra -Werror) plus exact Python profile generation:
| n | profiles | search nodes | completed-row candidates | weighted rejects | involution rejects | deepest row |
|---|---:|---:|---:|---:|---:|---:|
|18|16|2,236|2,406|118|68|10|
|22|20|135,668|210,272|42,688|31,936|10|

Every completed row either produced one next DFS node or one rejection (asserted conservation, separately for every profile); no full survivor. Remaining candidates often fail before a row is completed; the counts do not count every elementary choice of cell count. No unprocessed-pair interval rejection was needed. Exact local replay log Git blob e180bf6210a3ecaa278139151747f1fecf5ae667, SHA-256 8b1da19ae38d98f25acd4c9d647717bb824e3945a72cdd84e38802cc3d4d1853. Generated profile bytes Git blob 3824425eee77359d00cad1a8f423fa8da6378ad1, SHA-256 f762a4c702a347fcd1ae32ca2dff35bf3f6c5d5ce424be8dec0a845e5de2e475.

Reproduction from this dossier:
    python3 sims/rank4_excess_agent45.py 18 22 --emit > /tmp/profiles
    g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/rank4_search_agent45.cpp -o /tmp/rank4
    /tmp/rank4 </tmp/profiles
[Generator](../sims/rank4_excess_agent45.py) exact blob 3733750156875946ae9adff579812fa429ff8c08; [realization search](../sims/rank4_search_agent45.cpp) exact blob 37852cb749996674e5e831e3b6ac043580a0e3d9. Push-triggered CI at [commit 1490eb162eeacb0493ab330f89beeec4ac4d7a94](https://github.com/FlareZ123/sniper/commit/1490eb162eeacb0493ab330f89beeec4ac4d7a94), [run 49613348337](https://github.com/FlareZ123/sniper/actions/runs/49613348337), queued at checkpoint. Its predecessor had only formatting differences but the strict pin would fail; corrected source now exactly matches local tested bytes. No external-priority conclusion claimed. The row/cell search and positive partial-involution idea build on Agent12's n14 exclusion, but the low-rank excess classification and exact quotient reduction are new work here.
