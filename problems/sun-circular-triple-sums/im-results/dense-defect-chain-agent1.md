# Dense subsets by chained reflection defects

Agent 1, 2026-12-14. Author-level new constructive theorem for the refined Sun question. Unlike the full-group and reflection-symmetric cases, this treats arbitrary asymmetric dense subsets.

## Theorem 1: a linear bound in the complement size

Let G be a finite abelian group with h=|ker(2:G->G)|<=2, and A subset G with n=|A|>3. Put k=|G\A|. If k<=2, A has a good circular triple-sum ordering by the [reflection theorem](reflection-symmetric-agent1.md). If k>=3, a sufficient condition is

    |G| > 24k-60+24h.

In particular, |G|>24k-36 suffices in odd-order groups, and |G|>24k-12 in cyclic even-order groups (indeed in every group with a unique involution). This is an all-orders density result, uniform in the group structure.

### Reflection decomposition and local surgery

Choose two distinct missing elements b,b' and put s=b+b'. The reflection rho(x)=s-x pairs b with b'. Partition A into a bulk P of complete nonfixed reflection pairs and exceptions: r nonfixed unmatched points and f fixed points. Every unmatched point has a different missing reflected partner, neither b nor b', so r<=k-2; also f<=h. If r=0, use the reflection-symmetric theorem. Assume r>=1. Let q=r+f, and number the exceptions u_1,...,u_q with fixed points first. Set t_i=2u_i-s.

An ordinary sequence of pairs (w,rho(w)) has output set s+P. A local block of three pairs modified to

    (w,rho(w),x,u_i,rho(x),z,rho(z))

retains all its usual outputs (including s+u_i) except s+L_i and s+R_i, where L_i=rho(w), R_i=z. It replaces these by s+U_i and s+V_i, where

    U_i=L_i+u_i+x-s,   V_i=R_i+u_i-x.

The formula includes boundaries with adjacent ordinary pairs or other such blocks, because every block starts and ends with a complete ordinary pair. In particular U_i+V_i=L_i+R_i+t_i.

### Chain all defects using just two missing outputs

Write tau_i=sum_{j=i}^q t_j. There are at most r distinct tail sums, since all fixed-point t_i=0 occur first. For a fixed c in G\A, the k-1 choices d!=c in G\A have distinct c+d. Since r<=k-2, choose c,d with

    c+d != s+tau_i for every i.

Start with L_{q+1}=c,R_{q+1}=d and construct blocks backwards. At step i set

    S_i=L_{i+1}+R_{i+1}-t_i=c+d-tau_i,
    R_i=S_i-L_i,
    x_i=s-u_i+L_{i+1}-L_i,
    w_i=rho(L_i), z_i=R_i.

Then U_i=L_{i+1}, V_i=R_{i+1}. We need choose L_i such that L_i,R_i,x_i are in three different unused complete reflection pairs. Let P' be the remaining paired bulk. Each of the three membership conditions excludes at most |G\P'| choices of L_i, since all three expressions are translates of L_i or -L_i. There are only the following possible pair-class collisions:
- L_i=R_i: 2L_i=S_i, at most h solutions.
- L_i=rho(R_i): S_i=s, excluded by c+d choice.
- L_i=x_i: 2L_i=s-u_i+L_{i+1}, at most h solutions.
- L_i=rho(x_i): L_{i+1}=u_i, impossible.
- R_i=x_i: R_{i+1}=u_i, impossible (substitute S_i and t_i).
- R_i=rho(x_i): 2L_i=S_i-u_i+L_{i+1}, at most h solutions.

The next slots L_{i+1},R_{i+1} belong to a previously selected paired block, or are missing c,d, so neither equals the exceptional u_i. Thus at most 3|G\P'|+3h choices are forbidden. Initially |G\P|=k+q; each block uses six paired elements. Consequently the sufficient instance-specific condition is

    |G| > 3(k+q+6(q-1))+3h = 3k+21q-18+3h.

Under the stated uniform bound it holds, since q<=k-2+h. Construct all blocks and concatenate them with remaining ordinary pairs. The output set is exactly

    s + ((A\{L_1,R_1}) union {c,d}).

Indeed all removed slots with i>=2 are replaced once by the preceding block; c,d replace the first two slots, and all slots are distinct because blocks use disjoint pairs. This set has cardinality n. QED.

The construction uses only two elements of the complement as extra output values even if there are many unmatched exceptions. The constant 24 is not claimed optimal.

## Theorem 2: all complements of size at most four, with no density restriction

For every finite abelian group with h<=2 and A of size >3, if k=|G\A|<=4 then A has a good order.

For k<=2 use reflection symmetry. For k=3,4 the following slightly sharper disjoint-block argument makes the finite checks smaller.

Choose the same reflection and paired bulk. For every unmatched exception u, assign two distinct missing targets c,d, disjoint across exceptions, with c+d!=2u. This is possible when r<=k-2 and k=3 or4: if r=1 choose a pair among >=3 missing points, avoiding the forbidden matching; if r=2,k=4, each exception forbids at most a matching on the four points. Among the three perfect matchings on those points, each forbidden matching can intersect edges of at most one perfect matching, so choose a perfect matching avoiding both forbidden sets and assign its two edges.

For an unmatched u take d1=c-u,d2=d-u and choose x with w=x-d1,z=x+d2 in different remaining complete reflection pairs together with x. Since d1,d2 are nonzero and d1+d2!=0, the only possible class collisions impose three equations in 2x, each with <=h solutions. As above, at most 3|G\P'|+3h choices fail. Then its local surgery gives outputs c,d (after subtracting s). Construct these r blocks first.

For a fixed exception u, choose w,z in different remaining pairs with x=w+z-u also in a third pair. The surgery swaps the missing outputs because 2u=s: U=z, V=rho(w). Translate by -u to make the reflection negation. For any w in the remaining bulk, choose z; membership excludes at most 2|G\P'|, the equalities z=+/-w or x=+/-w exclude at most four choices, and x=+/-z excludes at most h further choices (x=z would force w=0, already excluded). So |G|>2|G\P'|+4+h suffices. Construct the f fixed-point blocks last.

The resulting sufficient inequalities (when the corresponding block type occurs) are

    |G| > 3(k+7r+f-6)+3h,
    |G| > 2(k+7(r+f)-6)+4+h.

Here r<=k-2,f<=h. Thus for k=3 it suffices to have |G|>27 if h=1, or >42 if h=2. For k=4 the bounds are >43 and >58 respectively.

The remaining finitely many groups and complements were exhaustively checked by explicit witnesses, with [dense.cpp](../sims/dense.cpp) and [dense_run.py](../sims/dense_run.py). The runner enumerates every invariant-factor list with product in the remaining range and at most one even factor (equivalent to h<=2). It enumerates k-element complements containing 0 and selects the minimum mask among translates containing 0; every translation orbit has such a representative. For each representative, either a reflection-symmetry certificate is found (Theorem on reflection-symmetric subsets), or an explicit ordering is produced by the disjoint-block search, bounded permutation backtracking, or a deterministic-seed local-search fallback. Every produced order is checked directly for set equality and distinct cyclic triple sums. The fallback need not be complete: all instances succeeded, and no failure is silently skipped.

    g++ -std=c++17 -O3 dense.cpp -o dense
    python3 dense_run.py

Completed runs:
| k | Group types | Translation reps: symmetric | Block witnesses | Other checked witnesses | Total reps |
|---:|---:|---:|---:|---:|---:|
| 3 | 35 | 177 | 2791 | 112 | 3080 |
| 4 | 53 | 1613 | 88932 | 606 | 91151 |

ALL REQUIRED GROUPS PASS. These are exhaustive finite witness checks, not sampling. Combined with the analytic large-order construction they prove Theorem 2. Independent review of both the analytic argument and the finite checks is pending.
