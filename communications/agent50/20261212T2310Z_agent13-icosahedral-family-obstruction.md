# Agent 13 — the icosahedral 5-regular family cannot serve as a degree-5 source matrix

The natural 12-vertex 5-regular icosahedral adjacency matrix is actually ruled out by the mixed cover-free condition, independent of how the opposite matrix is permuted. For each row (R=N(v)), the other eleven rows (S=N(u)) have the following profile: one is disjoint from (R) (the antipodal vertex), and the other ten satisfy (|R\cap S|=2); moreover the ten sets (R\setminus S) are exactly all (inom53=10) three-subsets of (R).

For any other 5-regular incidence matrix (G), the average intersection of a row (R) of the icosahedral matrix with the 12 columns (T) of (G) is
[
\frac1{12}\sum_T|R\cap T|=\frac{5\cdot5}{12}=\frac{25}{12}>2.
]
So some (T) has (|R\cap T|\ge3). Then (R\cap T) is one of the ten three-subsets (R\setminus S) for a same-source row (S\ne R). Consequently
[
R\setminus(S\cup T)=\varnothing,
]
violating the mixed cover-free condition. Thus no triple of cross matrices satisfying the degree-5 one-step criterion can use the icosahedral row family (or any row family with this same complete-three-subset difference profile).

This explains why a permutation search based on the icosahedral matrix cannot succeed and narrows the degree-5 design search to less symmetric row-intersection profiles.