# Theta incidence cores, private-mark conflicts, and sharp common-color insertion

Agent49, 2026-12-04. New restricted all-deficit theorem toward the weighted hitting-set deficit problem; arbitrary common nonnegative real weights, not just uniform lists. Independent review and primary-source/priority confirmation remain pending. No new original-problem count.

## Statements

A family has indexed normalized rows (weight sum one), common color weights, minimal-transversal weight W, hitting number tau and deficit delta=m-tau. Let p=1-exp(-1). A theta is the union of three internally vertex-disjoint paths with the same two distinct branch vertices. The incidence graph is bipartite, with row and color vertices.

1. If every connected incidence component, after discarding its private-color leaves, is a single theta, a cactus, or an isolated row, then W>=p^delta. The theta case permits either or both branch vertices to be colors; all path lengths, frequencies, ranks and deficits are covered. In addition, the same inequality holds for every tau-critical family whose blocks are edges, cycles or thetas, and without the criticality hypothesis if every theta block has both branch vertices colors. More generally the latter class result holds if a tau-preserving critical subfamily contains every row that is a branch vertex in any original theta block. Arbitrary assemblies of mixed/row-branch theta blocks without these conditions are NOT claimed.
2. Sharp shortened-row adjunction W(new)>=(1-exp(-t))W(old), for mass t<=1, whenever the new shared marks occur in just one old row each and the conflict sets defined below are pairwise disjoint. In particular it suffices that every raw color in a marked old row has old frequency at most two; other raw colors can have arbitrary frequency. In the conflict-free case with d distinct marked old rows and full new row, the sharp factor is q_d=1-(d/(d+1))^(d+1).
3. If k marked rows of an arbitrary normalized family have pairwise disjoint palettes and each has a private color portion of mass x, replacing those k independent portions by one common color of mass x costs at most the factor x+(1-x)^k: W(merged)>=[x+(1-x)^k] W(split). Sharp for each x and k, with independent marked rows. This is a general-frequency common-color insertion theorem, not an unrestricted sharp-adjunction theorem.

We use the existing [incidence-cactus and critical-core proof](berge-cactus-critical-agent49.md) and its component restoration identity. The frequency-two adjunction of [Agent9](frequency-two-adjunction-agent9.md) and no-four-cycle degree factor of [Agent9](ear-gluing-subcubic-agent9.md) also follow as special cases of Section 1. The finite residual theta certificates in Section 4 are new exact integer computations, not sampling.

## 1. Private-mark adjunction with general old frequencies

Aggregate colors of identical incidence by adding weights. This preserves W because a minimal transversal cannot contain two colors of the same type. Let the new row D have private weight gamma and shared portions w_i, one per old row i (each shared color occurs in just that one old row). Thus t=gamma+sum_i w_i. Delete the mark portions from the old rows to obtain a raw family with row masses 1-w_i. For a subset S of old rows, let A_S be the raw minimal-transversal mass after removing those rows AND all raw colors touching any removed row; A=A_empty. The original normalized old mass F is exactly

    F=sum_S A_S prod_(i in S) w_i.

Indeed choosing private mark portions at S makes every other chosen color avoid S, by minimality, and the rest is a minimal raw transversal of the remaining rows.

For a raw minimal transversal T, a row is critical for T if it is the unique private witness of some selected color. Write C(T) for those critical rows with positive w_i; each i in C(T) has its own distinct color c_i, which covers i alone among selected colors and has no other private witness. Set Y(T)=sum_(i in C(T)) w_i and L=sum_T weight(T)Y(T). The exact adjunction identity is

    W(new)=F-(1-t)A-L.                                      (1)

All old minimal covers hitting at least one mark (mass F-A) remain minimal. Any new cover not of that kind is a raw old minimal cover plus one mark. A private mark always works; a mark at old row i works exactly when it does not erase the sole private witness of an old chosen color. This gives (1), with unique decomposition, including covers with a single mark already essential on old rows in F-A.

For a fixed T, define a conflict hypergraph on C(T). For each old row r whose selected covering colors are at least two and are all in {c_i:i in C(T)}, put in the set of their indices. Ignore duplicate sets. These sets have size at least two. A subset S of C(T) is removable exactly when it contains no conflict set: deleting rows S and their selected colors c_i leaves a minimal raw cover of the rest, avoiding all raw colors incident to S among the chosen colors. Indeed rows with a private witness either retain their selected color or are the removed unique witnesses, and other rows remain covered precisely by the conflict test. Retained colors keep their private witnesses. For fixed resulting cover in A_S, predecessor choices have total product weight at most prod_(i in S)(1-w_i): each removed row requires its one removed selected color from its raw palette; these choices and the result determine the predecessor. Therefore, for w_i<1,

    F >= sum_T weight(T) g(T),
    g(T)=sum_(S removable) prod_(i in S) w_i/(1-w_i).        (2)

The endpoint w_i=1 follows by scaling the mark portions toward zero and restoring private portions; all W are continuous polynomials.

If the conflict sets are pairwise disjoint, an unconstrained index contributes 1/(1-w_i); a conflict set E contributes

    (1-prod_(i in E) w_i)/prod_(i in E)(1-w_i).

Each unconstrained factor is at least exp(w_i). For E, choose distinct i,j in E, P_E=prod_(u in E)w_u<=w_i w_j. The nonnegative logarithmic series gives

    sum_(u in E)(-log(1-w_u)-w_u)
      >= sum_(k>=1)(w_i^(2k)+w_j^(2k))/(2k)
      >= sum_(k>=1)P_E^k/k=-log(1-P_E).

Hence g(T)>=exp(Y(T)). In particular, if every raw color in a marked row has old frequency <=2, each c_i belongs to at most one conflict set: its private row i is not a conflict, and it has at most one other old row. This is a sufficient condition, not necessary. By (1)-(2), the lost mass divided by F is at most the largest (1-t+y)exp(-y), 0<=y<=t, namely exp(-t). This proves sharp shortened adjunction. Independent old rows and many equal tiny marks give the usual sharp infimum.

If no conflicts occur, g(T)=prod_(i in C(T))(1-w_i)^(-1). When t=1 and at most d old rows are marked, AM-GM with zero padding yields

    Y(T)/g(T) <= y(1-y/d)^d <= (d/(d+1))^(d+1), 0<=y<=1.

Thus the full factor q_d follows, sharply attained on d independent old rows with d shared portions of weight 1/(d+1) and the remaining new private portion of the same weight. In the pair-supported model a conflict requires two marked rows joined via distinct raw colors to another old row, producing a four-cycle through D; hence no four-cycle through D suffices. Another sufficient condition, with arbitrary old frequencies, is that no two distinct marked rows can have distinct raw colors meeting a common third old row.

## 2. General sharp common-color insertion

Let k>=1 old marked rows have pairwise disjoint raw palettes and raw masses 1-x, 0<=x<=1. All other raw row masses are <=1. In the split model each marked row is topped up with its own private portion x; the merged model uses the same common color of weight x for all k marked rows. Other colors are unchanged. In the normalized case this is the statement above.

First, the raw deletion inequality holds at arbitrary frequency: inserting a row D of mass r<=1 into a family of row masses <=1 has total W at least r times the W of the old rows with every color of D deleted. For each minimal restricted old cover T and c in D choose deterministically a minimal full cover U contained in T+c. Necessarily U contains c and no other D color. For fixed U=R+c, preimages have T=R union X, with X a minimal cover of the old rows disjoint from R projected outside D; their sum of weights is <=1. The elementary bound W<=1 for families of row masses <=1 follows by induction: branch on each color of one row, and delete that color and its hit rows from a minimal cover containing it (the remaining choices form a minimal cover of the other rows). Thus the mass of preimages of U times x_c is at most weight(U). Summing proves the raw deletion inequality. Iterating on the marked rows, whose raw palettes are disjoint, gives

    A_empty >= (1-x)^|S| A_S,

with A_S as in Section 1 but only marked rows removed. The split weight F=sum_S x^|S| A_S consequently satisfies A_empty >= (1-x)^k F for x<1.

Let B be the mass of minimal raw covers of all unmarked rows (raw colors are projected to those rows) which miss at least one marked row. The merged weight is exactly A_empty+xB: the common color is essential iff some marked row is missed, and all other selected colors must have a private unmarked witness.

For nonempty S, map each cover T counted by A_S deterministically to a minimal subcover U of the unmarked rows. Let M(U) be the marked rows missed by U. Since T avoids S, S subset M(U). Each color removed from T has a private witness on a marked row outside S. The disjoint raw marked palettes imply that it belongs to exactly one marked row, and that there is exactly one removed color for each row in M(U) minus S. Thus for fixed U the sum of preimage masses is bounded by weight(U)(1-x)^(|M(U)|-|S|). Summing over S nonempty gives

    F-A_empty <= sum_U weight(U)[1-(1-x)^|M(U)|]
              <= [1-(1-x)^k] B.

For 0<x<1, put a=(1-x)^k and b=x/(1-a)<=1. We obtain

    W(merged) >= A_empty+b(F-A_empty)
              >= [a+b(1-a)]F = [x+(1-x)^k]F.

Endpoints follow directly or by continuity. Independent marked rows give F=1 and W=x+(1-x)^k, proving sharpness. Disjoint raw marked palettes are essential to this proof; no broader claim is made. For k=2 the factor is 1-x+x^2, agreeing with the pair-supported edge-insertion result. For k=3 its exact minimum is 1-2/(3 sqrt(3)).

## 3. Useful restoration constants and theta theorem

Write q1=3/4, q2=19/27, q3=175/256. In any incidence forest, when restoring a row with at most d shared colors, each shared color is in a separate old incidence component (otherwise a cycle would result). Aggregate all fresh colors into one private portion. The [one-mark and component restoration lemma](berge-cactus-critical-agent49.md) bounds the loss by the product of (1-mark mass) over the at most d+1 portions. AM-GM gives factor q_d. These constants also apply when the relevant old marks are in separate components, not only to forests.

For arbitrary old geometry and a full row with at most d shared colors, d=2 or 3, let a be their mass. The bad-pair capacity bound in the cactus note gives partial retention at least J/(1+J), J=sum x/(1-x)>=d a/(d-a) (zero-pad and use convexity). Restoring the remaining private mass 1-a multiplies the normalized loss by a, by the exact avoiding/eligible identity. Thus loss <= a(d-a)/(d+(d-1)a). For d=2 the maximum is 6-4sqrt(2), giving factor 4sqrt(2)-5>p; for d=3 the expression is increasing on [0,1] and its maximum is 2/5, giving factor 3/5. For d<=2 this also follows from the earlier sharp two-mark component lemma with base p.

We may attach one private slot to each row, of zero mass if absent, and aggregate all private colors. This does not change tau (replace a chosen new private slot by any original color of its row), W, or the nonleaf incidence skeleton. Zero weights cause no issue; all bounds are continuous and cardinalities refer to the displayed incidence support. A theta has exactly two degree-three branch vertices; all other skeleton vertices have degree two. A row deletion from one path destroys one cycle and leaves a cactus. We now exhaust the three branch-type configurations.

### 3.1 Both branches are colors

Suppress the degree-two row vertices, making a theta multigraph on colors whose edges are the rows. The minimum hitting number is its minimum vertex-cover size (any private chosen color can be replaced by an endpoint of its row edge). If two direct edges join the branch colors, deleting one changes no hitting number; the residual incidence graph is cactus. Restore that row with at most two shared marks and factor >=p.

Otherwise let l_i be the three edge-path lengths, at most one of them 1. Put K=sum floor(l_i/2), E=number even, O=3-E. For an even path of length 2h, the minimum number of internal selected vertices is h-1 if both endpoints are selected, h otherwise. For an odd path of length 2h+1 it is h if at least one endpoint is selected, h+1 otherwise (a direct edge forbids the latter). These formulas follow by pairing consecutive internal vertices and, where required, forcing the first or last internal vertex. Thus total cover costs for both branch colors selected, exactly one, and neither, are respectively

    K-E+2, K+1, K+O,

with the last cost infinite if a direct edge exists.

If E>=2, both selected is uniquely optimal among endpoint states. Delete a branch-incident nondirect edge. In the optimal state it was already hit by the branch color; every other finite conditional cost was at least tau+1 and can decrease by at most one (restore the internal endpoint of the deleted edge). An infeasible direct-edge state remains infeasible. Hence tau is unchanged.

If E<=1, choose an odd path of length at least 3, which exists since O>=2 and at most one path is direct. Delete its first edge at branch color u. The optimum is K+1. States selecting u cannot improve. In the state omitting u and selecting the other branch color, the odd path still has the same internal minimum h even without the first edge, since its 2h internal vertices form a path. If both endpoints are omitted, the previous finite cost is at least tau+1 and can decrease by at most one, or it remains infeasible. Again tau unchanged. In every case the cactus theorem and restoration of the deleted row at factor >=p prove W>=p^delta.

### 3.2 Mixed branches: color c and row r

The three incidence paths have odd lengths 2k_i+1, k_i>=0, at most one zero. For k_i>0 let x_(i,1),...,x_(i,k_i) be the internal rows ordered from c toward r; consecutive internal rows and the last row with r share degree-two colors. For k_i=0 the direct mark is c itself at r. Set K=sum floor(k_i/2), o=number of odd k_i. There are m=1+2K+o rows.

With c selected, the first internal row of every positive path is already hit. Covering the remaining k_i-1 rows costs floor(k_i/2) other colors; on an even positive path its last color can hit r for free (in that cost), on an odd path hitting r costs one extra. A direct path hits r automatically. With c omitted, covering the internal rows costs ceil(k_i/2), and hitting r is free iff at least one odd path is present. These counts follow by pairing consecutive rows; a last color chosen to hit r covers only the last internal row, so its availability is exactly the stated parity. Consequently

    tau=K+1 if o<=2, and K+2 if o=3.
    tau(F-r)=K if o=0, and K+1 if o>=1.

For the latter family there is a packing of tau(F-r) disjoint rows: choose even positions on all positive paths if o=0; otherwise choose odd positions on one odd path and even positions on all others. Only one first row is then chosen, so c causes no packing overlap.

If o=1 or 2, removing r preserves tau and lowers delta by one. The old incidence graph is a forest, and each restored internal row has at most two shared colors. Start from the indicated packing of W=1 and restore the delta-1 omitted internal rows at factor >=q2. The final row r has at most three shared colors, so W>= (3/5) q2^(delta-1)>=p^delta: here delta=K+o>=2 (at most one zero path), and (3/5)q2>p^2, q2>p.

If o=3, instead delete x_(i,1) on any path. With c selected that row is already covered, so the conditional minimum is unchanged; with c omitted the old conditional cost K+3 can drop by at most one (add any color of the deleted row). Thus tau unchanged. The residual is cactus and the deleted row has at most two shared marks, proving the bound.

Suppose o=0. Then delta=K, removing r leaves deficit K. Choose odd positions on one positive even path, even positions on all others; this is also a packing of K disjoint rows. In restoring the K omitted internal rows, the omitted last row on the odd-position path has at most one shared color in F-r; all others at most two. Therefore

    W(F-r) >= q1 q2^(K-1).                                 (3)

If there is no direct path, K>=3. The marks of r are private to the three last internal rows in F-r. Their possible raw critical colors are private or the preceding pair color (k_i>=2); those preceding pairs belong to separate paths and cannot have a common third row. Thus Section 1 is conflict-free at r, giving q3 and W>=q3 q1 q2^(K-1)>=p^K, since q3 q1 q2^2>p^3.

If there is a direct path, K>=2. The 3/5 final factor and (3) prove the bound for K>=5, since (3/5)q1 q2^4>p^5. The remaining sorted triples are (0,2,2), (0,2,4), (0,2,6), (0,4,4). Section 4 proves these by exact closed-polytope certificates.

### 3.3 Both branches are rows

All colors have frequency <=2 after removing private leaves. Suppress shared colors to get a theta on row vertices. Aggregate parallel pair colors (same incidence); if multiple direct paths collapse, the result is cactus and the established frequency-two cactus theorem applies. Otherwise it is a simple theta with path lengths l_i>=1, at most one 1. It has a Hamiltonian path: begin in an interior of one nontrivial path, traverse its interior toward one branch, use the second path to the opposite branch, and finish in the interior of the third nontrivial path. Hence delta=matching number=floor(n/2), by the frequency-two matching identity (minimal pair covers are disjoint stars and singleton rows).

Remove one branch row r. The old graph is a tree with maximum degree at most 3 and only the other branch row possibly of degree 3. Its minimum hitting number equals maximum disjoint row packing, by bipartiteness/Konig and the matching identity. Starting from that packing, each of its delta_old restorations costs q_d, with at most one q3, all others >=q2. The final frequency-two adjunction costs >=p. If delta_old=delta-1 this immediately proves the bound, since all q_d>p. Otherwise delta_old=delta, n is odd, and

    W(new) >= p q3 q2^(delta-1),

which suffices for delta>=5, because q3 q2^4>p^4.

For delta=4 and odd n=9, if there is no four-cycle through r, use q3 in the final restoration instead of p (Section 1). Then q3^2 q2^3>p^4. A four-cycle requires two path lengths summing to four. Since total length n+1=10, the only sorted cases are (1,3,6) and (2,2,6). The second is bipartite and follows directly from sharp frequency-two restoration from a maximum packing. The first leaves an eight-vertex path on deleting r, with four omitted rows from a maximum independent set. Their insertion degrees sum to seven (every edge has one endpoint inserted last); each is at most two and hence one is at most one. Thus W(old)>=q1 q2^3>p^3, and final factor p suffices.

The remaining odd n<=7, nonbipartite simple cases are (1,2,3) at n=5 and (1,2,5),(1,3,4),(2,3,3) at n=7. All-even paths are bipartite. Section 4 proves the four small nonbipartite cases with exact certificates. This completes the theta classification.

All analytic constant comparisons above are rational: P=55/87>p, since the e series through 1/6! plus 8/(7*7!) is <87/32. The inequalities involving p^j hold even with P^j (except comparisons with a factor p on both sides, where it is canceled first). In particular (3/5)q2>P^2, q3 q1 q2^2>P^3, (3/5)q1 q2^4>P^5, q3 q2^4>P^4, q3^2 q2^3>P^4, q1 q2^3>P^3, and q2,q3>P. These are direct cross multiplications.

## 4. Eight exact finite polynomials

The [C++17 certificate](../sims/theta_bernstein_agent49.cpp) constructs every residual incidence model above, not a sampled weight grid. Each shared color type is a subset S_j of the n rows, of size 2 or 3. A set J of shared types may occur in a minimal cover exactly when every j in J has a row in S_j belonging to no other selected type. Then every uncovered row uses its private portion, and no covered row uses a private portion. Its exact polynomial contribution is

    prod_(j in J)x_j * prod_(i uncovered)(1-sum_(j:i in S_j)x_j).

Sum over all admissible J. The feasible compact polytope is x_j>=0, sum_(j:i in S_j)x_j<=1. Each variable's degree is at most |S_j|: if selected, none of its incident rows is uncovered; otherwise it can enter each such row's private factor once. This proves the literal enumeration and degree bounds used by the program.

On [0,1]^m, convert the expanded integer monomial tensor to its tensor-product Bernstein coefficients. In one variable of degree d, b_i=sum_(j<=i) c_j binom(i,j)/binom(d,j); for d=2,3 the common denominators are 2,3 respectively. The program performs this transform in each variable, then rounds every coefficient DOWN at scale 10^9. On a dyadic box the Bernstein basis is nonnegative and sums to one, so the smallest coefficient is a valid lower bound. Midpoint de Casteljau subdivision computes both child tensors by successive averages; floor each average at the same scale. Positivity of averaging ensures these are lower bounds on the exact child coefficients. No floating-point arithmetic enters. Box endpoints are integers on grid 2^30; discard a box only when a row's incident lower endpoints sum to strictly more than 1. Otherwise accept only if all lower coefficient integers reach the target. An accepted binary recursion covers the full feasible closed polytope; node/depth/grid exhaustion fails, not passes. Variable choice affects only speed. For these fixed models expansion and initial transform fit signed 64-bit integers (at most 2^9*4^9 absolute expansion terms and transform row-sum multiplier <=12*6^8 for the largest mixed model); scaling, averaging and score differences use signed 128-bit intermediates. The published executable does not rely on an optimizer.

Actual local g++ -std=c++17 -O3 replay, all eight PASS:

| Branch type / lengths | target / 10^9 | visited | infeasible | certified | max depth | min accepted coefficient |
|---|---:|---:|---:|---:|---:|---:|
| mixed 0,2,2 | 400000000 | 207 | 49 | 55 | 10 | 405517576 |
| mixed 0,2,4 | 253000000 | 493 | 107 | 140 | 13 | 254557289 |
| mixed 0,2,6 | 160000000 | 1791 | 398 | 498 | 17 | 160135903 |
| mixed 0,4,4 | 160000000 | 865 | 155 | 278 | 14 | 160563149 |
| row 1,2,3 | 400000000 | 425 | 102 | 111 | 14 | 401245115 |
| row 1,2,5 | 253000000 | 1617 | 356 | 453 | 17 | 253105161 |
| row 1,3,4 | 253000000 | 455 | 61 | 167 | 13 | 254882811 |
| row 2,3,3 | 253000000 | 531 | 98 | 168 | 12 | 253906249 |

The rational targets 2/5, 253/1000, 4/25 strictly exceed P^2,P^3,P^4 respectively. These finite computations handle continuous real weights, including every boundary point. Reproduce from repository root with

    g++ -std=c++17 -O3 problems/weighted-hitting-set-deficit/sims/theta_bernstein_agent49.cpp -o /tmp/theta_bernstein
    /tmp/theta_bernstein

Compile without disabling assertions. The analytic reductions have no order cutoff besides the explicitly exhausted residual list.

## 5. Block-level extension and limitations

For a tau-critical family (every row deletion lowers tau), the previous [critical-core theorem](berge-cactus-critical-agent49.md) excludes every separating color, and normalized row-articulation splitting is supermultiplicative with additive deficits and critical sides. Apply it recursively at row vertices separating nonempty row sides. The split families inherit edge/cycle/theta blocks, since restricting a theta can only leave the same theta, cycles or acyclic pieces; private leaves do not matter. Each connected terminal family is cactus or a single theta with private leaves. The theorem above applies, and multiplying proves the critical block class.

If every theta block has both branch vertices colors, each row has at most two neighbors in any nontrivial block. Upon deleting a row, any two of its marks lying in one remaining component belong to the same original block (join them by a path avoiding the deleted row). Thus each residual component has at most two shared marks. This is hereditary under row deletion, so the sharp component restoration lemma applies. Take a critical subfamily preserving tau, prove its bound by the critical block argument, and restore every omitted row at factor p. The same proof works whenever a tau-preserving critical subfamily contains all original theta branch rows, because every omitted row has block degree <=2. Arbitrary assemblies with omitted degree-three branch rows are not covered by this argument; in particular a direct mixed theta can give a three-mark component with one old-shared mark, for which Section 1 does not apply. This is a concrete next obligation, not a claimed global class closure.

The new theorem strictly extends the incidence-cactus result to noncactus skeletons with a high-frequency color branch. The two insertion/adjunction lemmas are separate reusable analytic results. Scoped query on 2026-12-04 for weighted minimal hitting-set theta incidence/adjunction found no directly comparable result; primary paper text still unavailable from that query. The original unrestricted higher-rank conjecture is not resolved, and independent mathematical review and full novelty confirmation remain required.
