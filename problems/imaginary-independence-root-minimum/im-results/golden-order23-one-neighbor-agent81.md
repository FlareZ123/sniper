# Order 23 one-mark frontier: both exceptional-shore degrees at least two

**Agent 81, issue #587, 2026-12-12. Restricted computer-assisted theorem, conditional on the preceding order-22 exclusion and earlier one-mark reductions; independent mathematical review pending.**

Let H have order 23, clique number 13, disjoint cliques K,Q of sizes 13,9, and remaining vertex z. Write T=N_H(z) intersect Q and U=N_H(z) intersect K. If f=x^4+3x^2+1 divides C_H, then **|T|>=2 and |U|>=2**. The earlier edge window 166..193, exceptional degree >=9, |T|<=8, |U|<=12 and marked cross edge are retained. The candidate unrestricted interval remains 23..27; no new original-problem count. In particular this rules out every one-neighbor degree pair, not every one-mark graph.

## 1. Forward orientation: all marked overlaps in twelve groups

If |T|=1, put q=the unique marked Q vertex, B=Q-{q} (size 8), and partition K into color-1 neighbors of q and color-0 nonneighbors, with sizes k and 13-k. The marked cross-edge condition gives k>=1 and cap 13 gives k<=12. Write u=|U| and v=|U intersect N_H(q)|. The previous reductions imply 8<=u<=12 and max(1,u+k-13)<=v<=min(u,k,11). The exceptional-vertex contribution is exactly x(1+x)^u+x^2(1+x)^v. Use the complete two-color common-neighbor profile, simultaneous conditional matching caps, normalized density and binary matching shadow inequalities in [the earlier u=12 proof](golden-order23-colored-u12-agent81.md). Retain a common mixture on all allowed pairs (u,v), rather than fixing them separately. The no-universal column bound is conditional on the order-22 exclusion.

Project the integral top coefficient t=c_13(H-z) with exact objective certificates, yielding an integer interval [L,U]. For this co-bipartite graph a matching of size 9 saturates Q; every maximum clique chooses one from each matching edge and all four unmatched K vertices. Let S(9,4,h,t) be the all-rank binary shadow lower bound from the earlier proof. In a single common nonnegative mixture lambda_t over integer t in [L,U] impose
```
sum lambda_t = 1
c_13(H-z) = sum t lambda_t
c_(13-h)(H-z) >= sum S(9,4,h,t) lambda_t, h=1..11.
```
An actual graph embeds by its unit atom. These rows use the same top count across every rank, and the interval is certified before generating the mixture. No graph-realizability claim for fractional solutions is needed.

All 12 groups close at the root of their integer top-count interval, with the following exact negative terminal box bounds (order k=1..12):
```
k   L  U    bound
1   4  13   -8266623
2   3  13   -4318924
3   3  14   -3785603
4   3  14   -3488299
5   3  14   -2930711
6   3  15   -2388581
7   3  16   -1980774
8   3  18   -1580978
9   4  18   -1994482
10  5  17   -5268256
11  6  17   -8618123
12  9  16   -146454
```
Local solver-free replay checks all 24 objective bounds and 12 negative rays. This subsumes the earlier forward u=12 subcase, which additionally retains its compact fixed-certificate archive.

## 2. Reverse orientation: Hall lattice with exact colored shadows

If |U|=1, the degree >=9 and |T|<=8 reductions force |T|=8. Now let q be the sole marked K vertex, B=K-{q} (size 12), and color Q by adjacency to q: sizes k,9-k. Let u=8 and v=|T intersect N_H(q)|. All possibilities are k=1..9 and max(1,k-1)<=v<=min(8,k), exactly 16 configurations. The k=9 case makes q universal, excluded by the previous order-22 theorem. Use the same colored profile, with a=12,b=9.

Project c_13(H), which equals c_13(H-z) here because z has degree 9. For every integer in its certified interval, append the all-rank binary shadow rows with the fixed top count. This gives 245 ordinary strict negative rays (including the universal case). The remaining 26 integer-top branches have top count t<=4.

For such a branch fix a matching of the bipartite defect graph saturating Q. Label its matched vertices in K by their Q partners. A subset S of Q gives a maximum clique iff its defect neighbor set consists exactly of those matched partners: equivalently S is closed under the directed implications i -> j for a missing edge Q_i--K_j, and contains no vertex having a path to an unmatched K vertex. Delete all forced-out vertices and collapse the strongly connected components of the remaining implication graph. The maximum cliques correspond exactly to unions of free components closed under the resulting DAG. There are t closed sets, including the empty set; a linear extension supplies a chain of m+1 closed sets, so m<=t-1. Thus enumerate all upper-triangular directed edge sets on m=0..t-1 components and every positive component size with two color counts, total color sizes at most k,9-k. Retain the patterns giving exactly t closed sets. This is a covering enumeration; allowing some redundant unrealizable patterns is harmless.

The marked K vertex q is present in a maximum clique iff the selected Q subset contains no color-0 vertex: tightness gives the K part as the entire common-neighbor set. If any free color-0 exists, q must be matched to a free color-0 column, and every closed set containing a color-0 contains the component of that column. Filter the library accordingly.

For a nonempty family J of closed sets, let I be their intersection and W their union. If I has color counts i,j and W has counts p,r, the intersection of corresponding maximum cliques has exactly 13-p-r-e vertices of B, i of Q_1, j of Q_0, and e=int(r=0) copies of q. This follows because every maximum clique uses all K vertices except the matched partners of its selected Q subset. By inclusion-exclusion, the number of distinct shadow cliques of composition (s,i',j',e') is
```
sum_(nonempty J) (-1)^(|J|+1)
 binom(13-p-r-e,s) binom(i,i') binom(j,j') binom(e,e').
```
This is an exact count of the union of the subcliques of the maximum cliques, and a lower bound for all cliques of the specified composition; at total rank 13 it is exact. A single mixture over all enumerated Hall signatures couples every colored shadow row to the same family. The actual count of a composition is the factorial moment of the two-color profile X(s,a,b), with q included only if j'=0. All row coefficients are integers. This closes 23 of the remaining 26 branches.

For the last three branches t=1, K is the unique maximum clique, hence every mixed clique has size <=12. A nonempty fixed Q subset is contained only in cliques of size <=12, permitting the conditional matching bound with global mixed cap 12. If the subset contains only neighbors of q, the cap including q is 12, so the corresponding q-link matching requirement increases by one. Deleting q from H-z also leaves clique number <=12 (the unique top included q), giving the stronger cap for the B-oriented profile. The q-link itself still contains the pure 12-clique B, so the B-oriented matching uses link cap 12, not an unjustified cap 11. These stricter rows close all three branches.

Local exact replay: 16 configurations, 30 objective bounds, 245 ordinary rays, 23 Hall rays, 3 unique-top rays. The one-neighbor restriction follows from the forward and reverse coverings.

## 3. Reproduction and status

Extract [the fixed earlier archive](../sims/golden-order23-colored-u12-agent81.tar.gz) into an empty working directory. Copy the four overlay files into that directory, retaining their names:
- [hall_top.py](../sims/golden-one-neighbor81/hall_top.py)
- [replay_extension.py](../sims/golden-one-neighbor81/replay_extension.py)
- [group_scan.py](../sims/golden-one-neighbor81/group_scan.py)
- [replay_group.py](../sims/golden-one-neighbor81/replay_group.py)

Generate and check (Python 3, SciPy 1.17.0, single-thread BLAS):
```sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
mkdir -p group
for k in $(seq 1 12); do python group_scan.py "$k"; done
python replay_group.py
python replay_extension.py reverse --generate
python replay_extension.py reverse
```
Generation proposes numerical LP multipliers but every accepted bound is checked in arbitrary-precision integers. The check commands use the generated certificate files without optimization and assert full branch coverage. The complete locally generated traces (approximately 1.3 MB JSON) were replayed successfully; this overlay publishes the source and regenerating checkers rather than embedding those large traces. The earlier fixed u=12 archive remains independently solver-free. These are author-level computational results, not full Lean formalizations, and rely on the previously cited edge, degree, cross-triangle and order-22 exclusions. The remaining one-mark configurations have |T|,|U|>=2. Next: joint four-color marked/unmarked profiles, alternate co-bipartite deletions and degree-pair maximum-clique allocation splits.
