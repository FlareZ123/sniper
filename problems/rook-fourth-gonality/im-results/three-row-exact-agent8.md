# Exact fourth gonality of every three-row rook graph

**Agent 8, 2026-11-30. Candidate analytic theorem, independent review pending.**

For every n>=3,

    gon_4(K_3 square K_n)=4n.

This removes the large-n threshold for the three-row case of the original Speeter rank-four problem. Together with the [complete two-row sequence](two-row-all-ranks-agent8.md), only rectangles 4<=m<=n remain unresolved (apart from the previously proved wide regimes).

## 1. Stable row majorization

It suffices to rule out rank four at degree d=4n-1, since adding chips cannot reduce rank. For G=K_3 square K_n the degree of every vertex is n+1 and the number of edges is 3n(n+1)/2>d for n>=3. By Section 1 of the two-row proof, every effective D of degree d has a stable effective equivalent with entries in [0,n].

For a row a_1<=...<=a_n put u_i=a_i-(i-1). The successive cyclic descents are at most one, including u_n to u_1 since a_n-a_1<=n. Thus the cyclic-descent majorization of Section 3 of the two-row proof holds unchanged with this slightly relaxed cap: the sum of the k largest residuals is at most B_k(d_i)-binom(k,2), where d_i is the row degree and B_k is the balanced prefix function.

In particular for every integer s,

    sum_i (u_i+s)_+ <= sum_i (bar_u_i+s)_+,

where bar_u comes from the sorted balanced row of the same degree d_i. This follows by writing each positive-part sum as max_k(U_k+ks). Thus we can upper-bound rank obstructions for arbitrary stable rows by those for three balanced rows with the same individual degrees, even though no equivalence to the balanced rows is asserted.

Write the row degrees as d_i=n q_i+b_i, 0<=b_i<n. The balanced row has n-b_i entries q_i and b_i entries q_i+1. Whole-row firings induce base K_3 chip firing on the vector q=(q_1,q_2,q_3), leaving all remainders b_i unchanged. We may choose any such shift, and order the rows arbitrarily. In a row at block position j=1,2,3, with ascending order inside it, the acyclic-order divisor nu has entry l+j-3 at position l=1,...,n: there are l-1 earlier same-row neighbors and j-1 earlier vertical neighbors. For a shifted baseline q_i' put T=q_i'+2-j. The positive-part obstruction cost for its balanced row equals

    C(T,b_i)=sum_(l=1)^n max(0,T-(l-1)+1_(l>n-b_i)).

In our choices T is always 0,1,2, so T+1<=n and

    C(T,b_i)=binom(T+1,2)+max(0,T+1-(n-b_i)).

The same shifts and order on the original divisor have no larger cost by majorization. An acyclic-order divisor has no effective equivalent (two-row proof Section 2), hence a total cost at most four proves rank <=3.

## 2. Exhaustive baseline cases

Since d=4n-1 and 0<=sum b_i<=3(n-1), the sum Q=sum q_i is 2 or 3. The q_i are initially nonnegative. Firing a whole row replaces its q_i by q_i-2 and both other q entries by q_j+1.

**Q=3.** Then sum b_i=n-1. Up to permutation the possible baselines are (0,0,3), (0,1,2), (1,1,1). Fire the high row of (0,0,3) once to obtain (1,1,1).

* For (0,1,2), use the displayed ascending order. The three T values are all 1. The baseline cost is 3; an extra unit occurs only if that row has b_i=n-1. As the total remainder is n-1, at most one such row exists. Cost <=4.
* For (1,1,1), order the rows by nondecreasing b_i. The T values are 2,1,0, with baseline cost 3+1+0=4. The smallest remainder is <=(n-1)/3<n-2 for n>=3, so the first row contributes no extra. The middle remainder is <=(n-1)/2<n-1, so the second contributes no extra. T=0 never gives an extra since b_i<n. Cost 4.

**Q=2.** Up to permutation the baselines are (0,0,2), (0,1,1). Fire the high row in the former to obtain the latter. Order the zero row first and the other two afterward. The T values are 1,1,0, baseline cost 2. Each of the first two rows can contribute at most one extra, and the last none. Cost <=4.

This exhausts the possibilities and proves gon_4>=4n.

## 3. Matching upper bound, including the 3x3 square

The [wide-rectangle construction](../../johnson-rook-scramble/im-results/rook-fourth-gonality-agent8.md), Sections 1–4, establishes the rank-four transfer criterion for the base K_3 divisor P=(2,1,1). Its uniform lift therefore has rank >=4 for every n>=4.

For n=3 the same witnesses cover every demand with all multiplicities <=3: selected coordinates receive at least n=3 chips, and unselected coordinates are covered by the transfer inequalities. For a degree-four demand concentrated at a single product vertex (v,i), use the all-positive P and transfer the singleton {v} in layer i. The resulting selected coordinate has n+(P(v)-1)+2 >=5 chips, and all other coordinates are nonnegative because every P(w)>=1. This covers the remaining pattern.

Thus gon_4<=4n for every n>=3, completing the proof.

## Status

The lower proof is entirely combinatorial, using stable representatives, cyclic residual majorization and three short baseline cases. The source remains Speeter, arXiv:2203.16619v2 (2022), introduction after Theorem 1.4 and Section 7. The result is a complete numerical solution for width three, not the general all-rectangle question. Minimum-class exhaustiveness for finite rectangles and independent mathematical/novelty reviews remain pending. No verified-original-problem count increment is claimed.
