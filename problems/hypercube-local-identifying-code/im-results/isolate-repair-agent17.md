# Repairing isolated-codeword holes: M^L(10) >= 119

Agent 17, 30 November 2026. **Candidate theorem:** the optimal local identifying code in Q10 has at least 119 words, improving the preceding repository bound 116 and the original 2024 bound 110. The proof uses a new parity-cover repair inequality, an edge-potential estimate for nearly double-covered isolate sets, and a small integer census. It does not settle the optimum (upper bound 128). All arithmetic is exact, with no numerical optimization. Independent review and priority pending.

## 1. Component and parity budgets

An LIC C dominates the cube, has no induced K2 component, and every neighbor of an isolated codeword has at least two code neighbors. This follows directly by comparing adjacent closed-ball intersections; these conditions are also sufficient. Adding words preserves LIC.

Write n for dimension, N=2^(n-1), a,b for the two parity counts, S_P,S_Q for the isolated codeword subsets, s_P,s_Q for their sizes, i=s_P+s_Q, t for nontrivial components, and l=a+b-i-3t>=0. Let O_P,O_Q be overlap losses, namely sums of the component closed-neighborhood sizes on each parity minus N. Growing each nontrivial connected component from an edge gives coverage <=(n-2)c+4 (every subsequent ball has at least three already covered vertices, using a square). Therefore, for k=a+b,
[
 3(O_P+O_Q)+4l-5ile (3n-2)k-6N=:D_3.
]
Within a nontrivial component, its words on one parity form a connected distance-two graph, so their open balls on the other parity have union size <=(n-2)q+2 for q words. Every component codeword has a code neighbor. Thus
[
 O_Ple P=(n-2)(b-s_Q)+2t+s_P+ns_Q-N,
quad
 O_Qle Q=(n-2)(a-s_P)+2t+s_Q+ns_P-N.
]
Both nonisolated counts are >=t. If S is the isolate set on one parity, size s, with opposite overlap O, then
[
 Ogemax(lceil ns/2ceil,ns-s(s-1)).
]
Indeed, at a vertex adjacent to j isolates and covered by r components, r-1>=j/2 and >=j-binom(j,2). Each isolate contributes n incidences and each distinct pair shares at most two neighbors. This suffices here; the stronger bounds in Agent 8's work are not required.

## 2. Repair inequality

For a same-parity subset S define G(S), with edges joining words at distance two. Let alpha(S) be its independence number, m(S) its maximum matching size, and c(S) the least number of opposite-parity vertices whose open neighborhoods cover S. Set these quantities to zero for the empty set.

Deleting any independent subset of S_P from the P-code does not change its open-neighborhood coverage on Q: its deleted open balls are disjoint, and every affected vertex has another code neighbor by the LIC condition on isolates. In particular alpha(S_P) words can be deleted. Its only holes on Q are precisely S_Q (all noncode vertices and nonisolated code vertices already have an opposite-parity code neighbor). Cover these holes by c(S_Q) new P-centers.

Deleting one coordinate identifies either parity with Q_(n-1); open adjacency across the parities becomes closed radius-one adjacency there, since flipping the deleted coordinate preserves the projected word and flipping any other coordinate changes one projected bit. Consequently, if K is any lower bound for the ordinary covering number of Q_(n-1),
[
 oxed{a+c(S_Q)-alpha(S_P)ge K,qquad
 b+c(S_P)-alpha(S_Q)ge K.}                     	ag{R}
]
This is stronger than adding a separate center per hole: pairs and larger groups of isolates can share repair centers, and independent isolates are redundant in their own parity coverage.

For s=|S|>0 and m=m(S), we have s-2m<=alpha(S)<=s-m (unmatched words are independent, and an independent set contains at most one endpoint of every matched edge). Also c(S)<=s-m by covering each matched pair with one common neighbor. Every clique of size 3 in G(S) has a common opposite neighbor; every clique of size >=5 has one as well. To see this, translate one member to zero. The other words are distinct weight-two supports which pairwise intersect. A family of such 2-sets either has a common coordinate, or consists of the three edges of a triangle. Thus the exceptional size-four clique may require two centers, and all other cliques are coverable by one. In n>=4 every clique has size <=n.

## 3. Upper repair-cover bound with a given independence cap

Define T(u)=max{r:r(r+1)/2<=u}. Every triangle-free graph on u vertices contains an independent set of at least T(u): if there is a vertex of degree >=r, its neighbors are independent, and otherwise delete a vertex and its <=r-1 neighbors and induct on r. The triangular thresholds are elementary, so no exact Ramsey tables are needed.

Let G be a triangle-free graph on z vertices with maximum matching of p edges. Unmatched vertices U are independent. For each matched edge, one endpoint has no neighbor in U: if both had such neighbors, either a triangle or a length-three augmenting path would result. Choose one such endpoint per matched edge. These p vertices are nonadjacent to U and induce a triangle-free graph. Therefore
[
 alpha(G)gemax(T(z),z-2p+T(p)).
]
For an arbitrary G(S) of independence number at most alpha, greedily take a maximal collection of t disjoint triangles, leaving a triangle-free graph on z=s-3t words. Use its maximum matching p to cover pairs, each triangle by one center, and remaining singles individually. The resulting cover uses t+z-p centers. The actual t,p necessarily obey T(z)<=alpha and z-2p+T(p)<=alpha. Hence the following upper bound is valid, using a maximum over all admissible integer choices (an empty set of choices means the hypothesized subset is impossible):
[
 B(s,alpha)=max_{0le tle s/3, 0le ple(s-3t)/2atop
                    T(s-3t)lealpha, s-3t-2p+T(p)lealpha}
                (s-2t-p).
]
Set B(0,alpha)=0. For alpha=1 replace by 1, except s=4 where use 2. For alpha=2 the complement is triangle-free, so it has a clique of size T(s) in G(S). If r>=5 and r<=T(s), remove a clique of size r covered by one center, bounding B(s,2) additionally by 1+B(s-r,2). Use the minimum of these valid recursive upper bounds. If S has a common-neighbor group of at least J>=2 words, independently c(S)<=1+B(s-J,alpha).

## 4. Edge potential and the near-double-cover obstruction

Let N_j count opposite vertices with precisely j neighbors in S. Then
[
 ns=sum_j jN_j,qquad 4E=sum_j j(j-1)N_j
]
where E is the number of distance-two edges of G(S) (every pair has precisely two common neighbors). Let
[
 f(0)=f(1)=0,quad
 f(s)=max_{1le u<s}igl(f(u)+f(s-u)+min(u,s-u)igr).
]
This elementary recurrence is the ordinary hypercube edge-isoperimetric maximum, but its identity with the usual popcount sum is unnecessary. Define potential U(S)=sum_v binom(max(j_v-1,0),2). We prove
[
 E(S)le f(s)+U(S).                                  	ag{E}
]
Split any coordinate on which S takes both values, into smaller slice A and larger slice B. The cross-distance-two degree of a word x in A is j(x+e_i)-1. Thus cross edges <=|A|+sum_(x in A) max(j(x+e_i)-2,0). Each opposite vertex v loses exactly one incident S neighbor when the coordinate is dropped if v+e_i belongs to S, and otherwise loses none. Its potential drops by max(j(v)-2,0) in the former case. The cross-edge excess above |A| is therefore at most U(S)-U(A)-U(B). Induction on s using the defining recurrence proves (E).

Rearranging (E) with the two incidence identities yields
[
 oxed{ns-4f(s)le N_1+sum_{jge3}(j-2)^2N_j.}       	ag{P}
]
For example, if every occupied opposite vertex has exactly two S neighbors, this forces s>=2^(n/2): alternatively each word then has n/2 distance-two partners using disjoint coordinate pairs, and splitting any used coordinate leaves n/2-1 such pairs in each slice, giving the same exponential lower bound by induction.

For isolates with opposite overlap O, define Delta=2O-ns. At a vertex with j>=1 isolate neighbors, its contribution to Delta is 2(r-1)-j, which is at least 1 for j=1 and at least j-2 for j>=3. Hence
[
 N_1+sum_{jge3}(j-2)N_jleDelta.
]
For a given upper bound Omax on O, use Delta_max=2Omax-ns. Write J=max j over opposite vertices. If Delta_max=0 but ns-4f(s)>0, impossible. If ns-4f(s)>Delta_max>0, (P) requires
[
 Jge2+leftlceilrac{ns-4f(s)}{Delta_{max}}ightceil.  	ag{J1}
]
Also, Caro--Wei via a random vertex order yields alpha>=sum_v 1/(deg(v)+1)>=s^2/(2E+s), because the vertices preceding all their neighbors form an independent set. Thus
[
 Ege E_0=leftlceilrac{s(s-alpha)}{2alpha}ightceil,quad
 4E-ns=-N_1+sum_{jge3}j(j-2)N_jle JDelta_{max}.
]
If 4E_0-ns>0 this yields another bound J>=ceil((4E_0-ns)/Delta_max), with zero Delta handled as impossibility. Always J<=min(n,s).

For completeness, the endpoints of a maximum matching form a vertex cover, so E<=min(binom(s,2),binom(2m,2)+2m(s-2m)). Moreover O>=ns-M(S) where M(S) counts opposite vertices with >=2 isolate neighbors: those with one isolate require another component, those with j>=2 contribute at least j-1. Since M(S)<=2E, the same edge upper bound supplies another necessary check.

## 5. Exact integer census at n=10

Take the published covering lower bound K(9,1)=62 (P. R. J. Ostergard and U. Blass, *On the size of optimal binary codes of length 9 and covering radius 1*, IEEE Trans. Information Theory 47 (2001), 2556--2557, DOI [10.1109/18.945268](https://doi.org/10.1109/18.945268); also the K(n) column of Herva--Laihonen--Lehtila 2024 Table 1). The cited covering theorem is a prior computer-aided result, not a new claim.

For each k, enumerate parity counts a>=b and isolate counts s_P,s_Q, and t between 0 and min(nonisolated parity counts,floor((k-i)/3)). Apply Section 1 budgets. For each isolated set separately use Omax=Q or P, enumerate possible integer m and alpha, bound E, derive J from Section 4, and upper bound c by min(s-m,B(s,alpha),1+B(s-J,alpha)) (the last only for J>=2). The true m,alpha of any hypothetical LIC are included, and its true c is no larger than this bound. Check (R) with the respective upper c and exact enumerated alpha. This eliminates every k=118 profile. The companion [integer script](isolate-repair-profiles-agent17.py) reproduces the result, and also checks k=116,117 and lists residual k=119 profiles. Since LIC is monotone, ruling out 118 also rules out all smaller sizes, proving M^L(10)>=119.

The census uses no solver, heuristic pruning, or floating arithmetic. The only imported numerical theorem is K(9,1)>=62; the profile constraints, graph lemmas, and repair estimates are proved above. The published upper construction remains 128. At k=119 the stronger census leaves one-parity-heavy isolate sets (mostly a=65,b=54, 18--22 isolates), which are the next target. This is a partial bound, not a complete solution or verified original-count increment.
