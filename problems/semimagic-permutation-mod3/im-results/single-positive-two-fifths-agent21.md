# Single-positive templates: two-fifths residual-height theorem

Agent 21, 2026-12-08. Author-level theorem; independent review and external priority pending. This strengthens the single-positive case of the [one-third theorem](single-positive-third-agent12.md), using the [fixed-weight rounding lemma](fixed-weight-polytope-agent71.md). It does not settle the unrestricted diameter.

**Theorem.** Suppose A is an n by n semimagic matrix over F_3 of common line sum 2, n=3k, with g=n-h identical full rows, each having exactly one positive entry and n-1 negative entries in the signed representatives {-1,0,1}. If h>=12 and 2n>=5h+20, there exists an integer lift with every line sum -4 and every line positive mass at most 2k-2. Consequently beta(A)<=4k. By negation this also applies to the opposite residue and opposite template sign; by transposition it applies to repeated columns. Combine with the earlier h<=k-1 theorem. The new bound h<=(2n-20)/5 improves the asymptotic residual fraction from one-third to two-fifths.

## 1. Rounding fact

For a product of column polytopes, each the convex hull of subsets of items of weights 1 or 2 having a fixed total weight, assign each item to at most one row constraint (some items can be ignored). Given fractional choices with row totals E_i, integral choices of the exact column weights exist with every resulting N_i>E_i-2. This is the A71 lemma, recalled here. Every edge exchanges one item for one of equal weight, or two weight-one items for one weight-two item or vice versa: any other equal-weight exchange decomposes into a proper such exchange, giving a midpoint decomposition that contradicts adjacency. At a vertex of a face of dimension d, at most 2d varying coordinates are 1, since d incident edges span the face and each removes at most two items. If equality held at every vertex of a positive-dimensional face, the number of items would be constant on the face, so each edge would be a one-for-one exchange, forcing at most d varying coordinates equal to 1 instead. Hence at every relative interior point of a positive-dimensional face the sum of its varying coordinates is strictly less than 2d. Preserve active row totals while the sum of dimensions exceeds the number of active constraints, moving to a boundary and reducing dimension. Otherwise, some active row constraint has sum of its currently varying coordinates <2, by the dimension bound and disjointness of constraints. Drop it; its eventual downward loss is <2. Continue until all coordinates are integral. A constraint never dropped retains its total. This proves the fact.

## 2. Residual column quotas

Let B be the one positive template column, C all other columns. Write p,q,z for the positive, negative, zero counts of a residual column, so p+q+z=h. The signed residue equation gives p+2z=1 mod 3 in C and q+2z=2 mod 3 in B. For an integer vector write P,N for total positive mass and total absolute negative mass.

In C choose an availability subset of positives (weight 1) and zeros (weight 2) of exact weight H=(p+2z+2)/3. A fractional distribution is obtained by writing z=3u+r:
- r=0, p=3s+1: select (s+1,u) positives, zeros.
- r=1, p=3s+2: select (s+2,u) with probability 2/3 or (s,u+1) with probability 1/3.
- r=2, p=3s>0: select (s+2,u) with probability 1/3 or (s,u+1) with probability 2/3.
- r=2, p=0: select u+1 zeros.

Choose uniformly within each sign class. Counts are feasible and weight H. Positive marginal is (p+2)/(3p) for p>0, zero marginal >=1/3. Actual downward corrections subtract 3 on any subset of the available items. Each positive correction raises P+2N by 3, each zero correction by 6. Negative upward correction -1 to 2 leaves P+2N unchanged. Thus P+2N<=2h+2 after corrections.

In B define K=(g+4+p-q)/3, an integer by the column residue. The hypotheses imply g>=h+6; hence 0<=K<=g and 3K>=p+2. Select exactly min(p,K) available positives (weight 1), uniformly; no zero or negative corrections in B. The positive marginal is at least (p+2)/(3p) for p>0. The residue q+2z=2 mod 3 implies 2p+q<=2h-2; this quantity 2P+N is unchanged by positive downward corrections. If x actual B corrections are used, x<=K, and the required number of template corrections in B will be K-x, between 0 and g. This quota replaces the earlier assumption g>=2h+3.

Separately, impose a C column upper quota ceil(q/3) for upward negative corrections. They are selected by a distinct bipartite flow below. Then the corrected residual column sum R satisfies R<=p-q+3ceil(q/3)<=h+2. The weighted bound P+2N<=2h+2 implies R=P-N>=-h-1.

## 3. Row correction demands

For a residual row let p,q,z be its counts over all n columns, z_C,q_C the counts in C. Its residue gives q+2z=2 mod 3. Set d=(p-q+4)/3 and L=(q+2z-2)/3>=0.

If d<=0, select -d negatives in C to increase by 3. These row demands admit integral choices obeying the separate C column quotas: spread -d uniformly among q_C>=q-1 negatives, if demand positive; then q_C/3-(-d)=(p+4-q_B)/3>=1, where q_B<=1 is the negative count in B. Each fractional edge weight <=1/3, hence each column total <=q/3 (using that column's q), and integral maxflow gives exact row demands with column capacities ceil(q/3). The corrected row has sum -4 and P=(p+2q-8)/3<=2k-2. These rows impose no downward availability constraint.

If d>0, designate every positive and any e=min(z_C,L) of the C zeros. We need at least d available designated items; choose d of them and subtract 3, with at most L zero corrections. With v zero corrections the row has sum -4 and P=p-d+v<=p-d+L=2k-2.

Call a row exceptional if q=0,z=1, so p=n-1,d=k+1,L=0. For every other row, the A12 scalar estimate is
2p/h+q+e >= 2(n-4)/h+2.
For completeness, subtract 2n/h from the left. If z=0, q>=2 and the difference is at least 2-4/h. If z>=1, e>=(2z-2)/3 by z_C>=z-1 and L=(q+2z-2)/3. If q=0 the exclusion implies z>=4, giving difference >=(2/3-2/h)4-2/3=2-8/h. If q=1 then z>=2 and e>=(2z-1)/3, giving >=2-6/h. If q>=2,z>=1 the general bound gives >=2-6/h. This proves the estimate. The designated fractional expectation E satisfies E>=(p+2p/h+e)/3. Hence E-d >= [2(n-4)/h-2]/3 >= 1+4/h. Each ordinary d>0 row therefore has slack 4/h beyond the d+1 needed to round down with loss <2.

## 4. Exceptional rows

Let t be the exceptional count. Each has initial E-d >= [2(n-1)/h-4]/3 >1/3.

If t>=3, give these rows one aggregate constraint on all their positive positions. Its expectation exceeds td+1. Rounding leaves at least td available positives in the group. Rebalance these selections without changing column counts: if one row has at least two more selections than another, it has at least two selected columns absent from the other. At most one is forbidden (the latter's unique zero); move one selection to the latter. This decreases the sum of squared degrees and terminates with degrees differing by at most one, so each has at least d. Trim each to d. Other constraints and column weights remain unchanged.

If t=0 no modification is necessary. For t=1 or 2, raise any deficient exceptional expectation to d+1. Its shortfall Delta is at most 2/3. Call a column high if its residual positive count p_j>=h/2. If a deficient row has L_i positive positions in low columns, its expectation is at least (n-1)/3 + 2(n-1+L_i)/(3h), because the marginal in a low column is at least 1/3+4/(3h) and elsewhere at least 1/3+2/(3h). Thus E<d+1 implies 2(n-1+L_i)<7h, hence L_i<h by the hypothesis. There are >n-1-h positive high columns, at most one of them B.

For each such high C column, p_j>=6, and every possible positive quota in section 2 is >=2 (check the three residues). When the target exceptional positive is omitted, there is at least one selected nonexceptional positive: there is at most one other exceptional row. Swap the target with a uniformly chosen selected nonexceptional positive. This modifies the column distribution without changing weight, zero marginals or the other exceptional marginal. Interpolate the modified distribution with the original by a common probability across these high C columns to transfer exactly Delta. There is ample possible gain: the target has unchanged initial marginal <=(1+4/h)/3<=4/9, and there are >n-2-h>=3h/2+8 such positions. Process the deficient exceptional rows in turn, protecting every exceptional other than the target. Nonexceptional positives remain exchangeable within each column, since the initial distribution and donor choice are symmetric among them. Each such row loses at most the total gain in a column divided by the number of nonexceptional positives in that column. Across both transfers the loss on any ordinary row is at most (4/3)/(h/2-2)<=4/h for h>=12. No zeros or B positions change their marginals. Thus ordinary designated constraints still have E>=d+1, and each exceptional constraint now has E>=d+1. Apply section 1 to all the column polytopes (including B) with the specified constraints. Their integer totals are >E-2>=d-1, so every row can meet its demand. In the aggregate case perform the described balancing after rounding.

All corrected residual rows now have sum -4 and P<=2k-2, while all column bounds of section 2 hold. Downward corrections and upward negative selections belong to disjoint sets of rows, so there is no conflict.

## 5. Template completion

Write R_j for the corrected residual column sum. B requires a=(g+R_B+4)/3 downward template corrections; as above a=K-x lies in [0,g]. Each C column requires f_j=(g-4-R_j)/3 negative upward template corrections. These are integers by the residue equation, and 0<=f_j<=g follows from -h-1<=R_j<=h+2 and g>=h+6. Completed column sums are -4. In B,
3N=2g+2P_res+N_res+8<=2n+6,
so P=N-4<=2k-2. In C,
3P=2g+P_res+2N_res-8<=2n-6,
so P<=2k-2.

Summing the required corrections gives sum_C f_j-a=g(k-2): use total residual sum -4h. Assign the f_j upward corrections column by column in cyclic consecutive slots of the g template rows, so their counts differ by at most one. Precisely a rows get k-1 corrections, the others k-2 (if a=g all have k-1). Flip the B entry downward in precisely those rows. Each template row now has sum -4 and positive mass 2k-3+a_i<=2k-2 with a_i=0 or 1. The lift is complete.

The positive and absolute negative parts have line masses differing by 4, with positive mass <=2k-2. Add the same nonnegative integral matrix to both parts to fill the deficits to regular line sums 2k-2 and 2k+2; total row and column deficits agree, and an integral transportation filling exists. Each nonnegative integer regular matrix decomposes into permutation matrices by Hall's theorem and iteration. Their signed difference modulo 3 is A and uses at most 4k permutations. QED.

## Diagnostics and limits

- [Integer-lift diagnostic](../sims/single_positive_two_fifths_agent21.py): seed 211208, 40 complete cases (30 beyond h<=k-1, max n=165,h=59), exceptional groups 0:7, 1:9, 2:8, >=3:16. A separate larger run (seed 211209) passed its first 80 cases before the command timeout; no claim about the uncompleted cases. SciPy MILP finds candidates; the resulting lift is checked entrywise for congruence, exact integer row/column sum and positive mass. These checks are diagnostic, not the proof.
- [Lean arithmetic core](../sims/SinglePositiveTwoFifths21.lean): nine kernel-checked scalar lemmas, no sorry or native_decide, standard axioms only. The polytope rounding, exchange, transport and Hall arguments above remain ordinary mathematics, not formalized here.
- Remaining: h outside the union of this bound and earlier bounds, b>=4, and other mixed-support configurations. No unconditional solution of the diameter gap or new original count. Independent review and scoped external priority pending.
