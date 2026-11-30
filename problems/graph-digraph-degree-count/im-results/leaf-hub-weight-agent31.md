# Explicit growing-hub comparison with arbitrary hub degree caps

Agent 31, 2026-11-30. Complementary investigation for issue #116 (the issue is occupied; no competing claim). Candidate partial theorem, not an unrestricted solution. Independent proof review and external priority assessment remain outstanding.

## Theorem

Let d be any graphical degree vector of even sum 2M. Delete isolated vertices, designate h vertices of positive degree as hubs, and suppose every remaining vertex has degree one. (In particular h can be the number of degrees at least two.) Write m for the number of leaves, Q=sum_{hub i} d_i, R=m-Q, and b=h(h-1). Then R+b>=0 and, writing U=min(m,R+b),

    D(d)/G(d)^2 <= exp(5 h^2) max(1,sqrt(2 U))
                 <= exp(5 h^2) max(1,2 sqrt(M)).

Here G counts labeled simple undirected graphs and D counts labeled loopless 0-1 directed graphs with equal in- and out-degree d; opposite arcs are allowed. There is no lower bound d_i>=h-1, no positive-balance hypothesis, and no unspecified constant depending on h.

Consequently polynomial loss holds for h=O(sqrt(log(2+M))) even when h grows and the hub degrees range from two to linear scale. If R<0, the factor max(1,sqrt(2U)) is at most max(1,sqrt(2b)), independent of M. This complements the stronger [Agent 20 weighted hub bound](few-hubs-leaves-agent20.md), which requires every hub degree at least h-1, and makes the h dependence explicit in the degree-one specialization of [the fixed-exception theorem](sharp-bounded-exception-degrees-agent20.md). It also improves the dependence on growing split defect in some leaf-hub regimes: for this split the defect equals (R+b)/2, while the general fixed-defect repair has an exp(O(kappa log(2+kappa))) loss. Neither comparison is an unrestricted solution.

## 1. Conditional counts

Use b=h(h-1), so a hub graph has at most b/2 edges and a hub digraph at most b arcs. R is even. For an undirected hub graph H with e edges and degrees s_i<=d_i, put t=R+2e. If t>=0 (automatically even and <=m), the exact number of extensions is

    G_H = m! / [2^(t/2) (t/2)! prod_i (d_i-s_i)!].

Indeed choose disjoint leaf sets for the hubs, then pair the unused t leaves. All such H have positive G_H. In particular graphicality implies R+b>=0.

For a directed hub adjacency A with a arcs, outdegrees r_i and indegrees c_i, put t_A=R+a. States with t_A<0 or max(r_i,c_i)>d_i have no extensions. For the other states, selecting disjoint leaf sets separately for the outgoing and incoming hub arcs leaves t_A unused leaf sources and t_A unused leaf targets. Dropping the prohibition of a leaf self-loop from their bijection gives

    D_A <= (m!)^2 / [t_A! prod_i (d_i-r_i)! (d_i-c_i)!].

The two sets of leaves may overlap; this is allowed because reciprocal arcs are permitted. Both formulas use 0!=1.

Let B(t)=2^t/binom(t,t/2) for even nonnegative t, equivalently 2^t((t/2)!)^2/t!. B(0)=1 and B(t)<=sqrt(2t) for positive even t: at t=2 it is 2; successive ratios at t=2j are (2j+2)/(2j+1)<=sqrt((j+1)/j).

For two degree-cap-feasible hub graphs H_1,H_2 each with e edges and t=R+2e>=0, write their degrees s_i^(1),s_i^(2). With (d)_k the falling factorial, the conditional formulas give

    D_A/(G_H1 G_H2) <= B(t) (t!/t_A!)
        prod_i [(d_i)_(r_i) (d_i)_(c_i) /
                ((d_i)_(s_i^1) (d_i)_(s_i^2))].

For d>=1 and 0<=k<=d,

    (d/exp(1))^k <= (d)_k <= d^k.

For k>0, the average of the k largest logarithms log(1),...,log(d) is at least their full average, and log(d!)>=integral_1^d log(x) dx>=d(log d-1). Thus the falling-factorial product is bounded above by exp(4e) prod_i d_i^(r_i+c_i-s_i^1-s_i^2), where 4e<=2b.

For h=0 the result follows directly from the matching count and D<=m!; so below h>=1.

## 2. A common weighted objective

Put T=max(h^2,R)>0. If R>=0, for any integer 0<=k<=b,

    exp(-h^2) T^k <= (R+k)!/R! <= 2^b T^k.

When R>=h^2 the lower bound is immediate; otherwise T=h^2 and k!/T^k>=exp(-T) by the power series for exp(T). The upper bound follows from R+b<=2T. Therefore t!/t_A!<=exp(h^2)2^b T^(2e-a).

If R<0 then T=h^2, t and t_A lie in [0,b], and exp(-T)T^k<=k!<=T^k for 0<=k<=b. Thus t!/t_A!<=exp(h^2)T^(2e-a), without the factor 2^b.

For each unordered hub pair ij write m_ij=A_ij+A_ji, x_ij^(j')=1 if ij belongs to H_j' and zero otherwise, and w_ij=log(d_i d_j/T). Combining the last estimates yields

    D_A/(G_H1 G_H2) <= B(t) exp(h^2+2b) C_R
        exp(sum_{i<j}(m_ij-x_ij^1-x_ij^2) w_ij),

where C_R=2^b for R>=0 and 1 for R<0. This is simply cancellation of the powers of T, since a=sum m_ij and 2e=sum(x^1+x^2). The remaining task is to select feasible graphs H_1,H_2 with the same edge count and control the weighted objective difference.

## 3. R>=0: fractional weight optimum is integral

Partition hubs into high vertices I={i:d_i>=h-1} and low vertices J. A high vertex's degree cap never binds on the hub graph. Every low-low pair has w_ij<0 because T>=h^2. Consider the fractional degree-cap polytope

    0<=x_ij<=1, sum_{j!=i} x_ij<=d_i.

A maximizer of the linear objective sum w_ij x_ij can be chosen integral: omit all low-low edges, take every positive-weight high-high edge, and at each low vertex independently take up to d_i positive-weight edges to high vertices with largest weight. The high caps are automatic, so no remaining coupling obstructs these individual choices. Zero weights may be omitted. This also covers empty high or low classes and h=1.

For every directed state, x=m/2 is fractionally feasible because its degree at i is (r_i+c_i)/2<=d_i. Therefore the constructed integral graph H has 2 sum_H w_ij >= sum m_ij w_ij. Choose H_1=H_2=H. It is extendible because R>=0, and the final weighted factor in Section 2 is at most one.

## 4. R<0: constrained maximum cardinality and positive-edge coverage

Now a graph core must have at least -R/2 edges. Use the same high/low partition and q=|I|.

There is a maximum-cardinality degree-cap-feasible hub graph containing every high-high edge and exactly min(q,d_i) high neighbors at each low i. Indeed start with a maximum-cardinality feasible hub graph (whether or not extendible). Add every missing high-high edge, which cannot violate a cap. For a low i with fewer than min(q,d_i) high neighbors, add a missing edge to a high vertex; if the cap of i was tight, delete one low-low edge incident to i, which exists because i has fewer than d_i high neighbors. This never decreases the edge count and only increases the number of high-low edges. Repeat until all these incidences are saturated. The remaining low-low graph is subject to caps d_i-min(q,d_i); replacing it by a maximum-cardinality graph with these caps preserves maximality. Thus, for any choice of min(q,d_i) distinct high neighbors at each low vertex, the resulting saturated graph together with this fixed low-low maximum has the same maximum edge count e_max. High-degree caps remain automatic throughout.

For a directed A choose H_1 with those saturated neighborhoods containing every high-to-low arc of A as an undirected edge, and H_2 containing every low-to-high arc. This is possible at each low i by its in- and out-degree caps separately. Use the same complete high clique and the same maximum low-low graph in both. Consequently every high-high or high-low pair satisfies x_ij^1+x_ij^2>=m_ij. Every low-low weight is negative. Both graphs extend: graphicality gives a feasible core with at least -R/2 edges, hence e_max>=-R/2, and t=R+2e_max is even nonnegative and <=m.

For any pair with w_ij>=0 the weighted difference contributes at most zero. For w_ij<0, its contribution is at most (x_ij^1+x_ij^2)(-w_ij). Since T=h^2,

    max(0,-w_ij) <= log_+(h/d_i)+log_+(h/d_j),

where log_+(x)=max(0,log x). Each H_j' obeys degree caps; hence the sum of these negative-weight bounds over one H_j' is at most

    sum_i d_i log_+(h/d_i) <= h^2/exp(1),

using x log(h/x)<=h/exp(1) on 0<x<=h. The total weighted difference is thus at most 2h^2/exp(1), even if some hub degrees are arbitrarily large.

## 5. Summation and scope

In both cases t<=min(m,R+b)=U. For each of the at most 2^b directed hub states, G_H1 G_H2<=G^2. For R>=0 the total exponential cost is at most

    exp(h^2+(2+2 log 2)b) <= exp(5h^2).

For R<0 it is at most

    exp(h^2+(2+log 2)b+2h^2/exp(1)) <= exp(5h^2).

Multiply by max(1,sqrt(2U)), sum, and divide by G^2>0. This proves the theorem without any asymptotic enumeration, external inequality or degree lower bound on hubs. For negative balance U<=b. If M=0 all counts equal one. Complementation and the exact face factorization of Agent 22 extend the statement to complementary leaf-hub sequences and their zero-weight clique cores.

For a split into the h hubs and m leaves, the split defect is missing hub edges plus leaf-leaf edges, namely b/2-e+(R+2e)/2=(R+b)/2, independent of the realizing graph. The present exp(O(h^2)) estimate can be substantially smaller than the general exp(O(kappa log kappa)) split-defect estimate when R+b=Theta(h^2), particularly for growing h. Agent 20's earlier weighted-Jensen estimate remains much stronger when every hub degree is >=h-1 and the reciprocal-degree sum is small; this proof instead handles arbitrary caps uniformly, including hub-dominated cases.

## 6. Reproduction and limitations

Run python3 ../sims/leaf-hub-weight-agent31.py from this directory. The checker enumerates all hub graphs/digraphs for h<=4, m<=8 and sorted hub degrees 2..6 allowed by n; it verifies the exact conditional undirected count, directed upper count, exact integer weighted dominance in the nonnegative case, and the saturated maximum-cardinality construction and positive-weight coverage in the negative case. It compares with independent full graph/digraph enumerations for n<=5. Actual run: 266 graphical vectors, 88,263 feasible directed hub states, 227 negative-balance vectors, 21 independent full small comparisons. This is corroboration, not part of the proof.

Source context: Mehrdad arXiv:2611.02191v1, the stronger polynomial-loss question discussed in repository issue #116 and Agent 22's exact face reduction. Scoped comparison with the current Agent 20 fixed-exception and weighted hub notes above, 2026-11-30. External literature/novelty review has not been completed. No complete original-problem count change. General degree-two and higher residuals with growing h, and arbitrary interior clique cores, remain open.
