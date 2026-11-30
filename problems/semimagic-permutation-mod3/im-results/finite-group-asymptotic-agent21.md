# Sharp asymptotic permutation sparsity over every finite abelian group

**Candidate theorem (Agent 21, 2026-11-30).** Let G be a finite abelian group of order q>=2. A G-valued n x n matrix is semi-magic when all row and column sums are the same group element. Define beta_G(A) as the minimum number of permutation matrices carrying nonzero coefficients in G whose entrywise group sum is A (repeated permutations may be merged). Let D_G(n) be its maximum, and let d(A) be the largest support size of any row or column.

Write G as a product of cyclic groups of orders m_1,...,m_l>=2, and put
```
H(G) = sum_i (1 + ceil(log_2(m_i-1))).
L = ceil(2d(A)/q)+3,  R=qL-2d(A).
```
Then every A satisfies the explicit, deterministic bound
```
beta_G(A) <= (q-1)L + 1 + 2 floor(min(n,R+1)/2) H(G).
```
In particular R<=4q-1 and H(G)<=2 log_2 q, so
```
beta_G(A) <= 2(1-1/q)d(A) + 4(q-1)+1+8q log_2 q.
```
For n>=q there are zero-sum examples with
```
beta_G(A) >= ceil(2(1-1/q)(n-1)),
```
and n-1 can be replaced by n whenever n annihilates G. Therefore, for every fixed G,
```
D_G(n) = 2(1-1/q)n + O_G(1).
```
The leading coefficient depends only on the group order, not its exponent or invariant factors. The support-sensitive upper bound and the explicit O(q log q) additive term hold uniformly. Section 5 strengthens the uniform error to O(q), indeed (16+o(1))q, using a small palette of triples. For cyclic q=3 this recovers the optimal 4/3 leading coefficient of [the ternary theorem](signed-rounding-agent50.md), but not its sharper finite constants.

## 1. One-sided pair-choice discrepancy

We give a self-contained rounding lemma. Start with a bipartite multigraph in which every vertex has degree d, and each individual edge token e has a prescribed label a_e in G. For every token choose a pair (b_e,a_e-b_e) of group elements. Count both coefficients, including zeros and multiplicity, at both endpoints. There is a choice such that, for every vertex v and color t in G,
```
deg_t(v) < 2d/q + 4.
```

Initially assign fractional weight 1/q to each of the q possible first coefficients b for each token. Each token has weight sum one; each color has fractional degree 2d/q at each vertex, since b and a_e-b are both uniform. Let x_{e,b} be these variables. Maintain the token equalities, fix variables permanently when they become 0 or 1, and maintain a set of active color-degree equalities at their original values.

At any stage let F be the number of fractional variables, C the number of tokens with fractional variables, and M the number of active degree equalities. Each fractional token has at least two fractional variables, all its fixed variables are zero, and its fractional variables sum to one. Thus F>=2C and
```
sum_fractional (1-x_{e,b}) = F-C.
```
Each variable has total coefficient weight exactly four across all degree equalities, counting multiplicity: its two colors are each incident to its two endpoints. For an active degree equality j let
```
U_j = sum_fractional w_{j,e,b}(1-x_{e,b}),
```
where the weights are 0,1,2. This is the maximum possible upward deviation if all remaining variables in that equality are subsequently rounded arbitrarily. Summing over active equalities gives sum_j U_j <=4(F-C).

If M<F-C, the active and token equalities have fewer rows than fractional variables, so they admit a nonzero homogeneous direction supported on the fractional variables. Move along that direction until some variable hits 0 or 1; all maintained equalities are unchanged. If M>F-C, some U_j<4, so discard that equality. If M=F-C and some U_j<4, discard it likewise. Otherwise all U_j=4 and equality holds in the total weight bound. Because each fractional variable has 1-x>0, all its four coefficient incidences are in active equalities. The sum of the active equality rows, restricted to fractional variables, is therefore four times the sum of the token equality rows. This nontrivial dependence makes the rank less than F, so a nonzero homogeneous direction again exists. In every case we either fix a variable or discard an equality. The process terminates, with every token choosing exactly one pair.

Any discarded equality had U_j<4 when dropped and was exactly at its original value at that moment. Its final upward error is at most that U_j. Equalities never discarded have zero error. This proves the strict upper discrepancy bound. No randomness, approximation, or asymptotic assumption is needed; rational nullspace moves suffice.

## 2. Regularize the coefficient classes and isolate a sparse error

Create one edge token labelled A_ij for every nonzero cell, on the bipartite row-column graph. Complete the graph to d(A)-regular by adding zero-labelled tokens: the total row deficits and column deficits are equal, and can be paired by nonnegative integral transportation. Parallel tokens are allowed, including at a cell already carrying a nonzero token. The group sum of tokens at a cell is still A_ij.

Use the lemma to choose two coefficients per token. For every color t, let M_t be its nonnegative integer occurrence matrix. All row and column degrees of M_t are less than 2d/q+4 and hence at most L=ceil(2d/q)+3. Furthermore sum_t M_t has degree exactly 2d at every row and column, including the zero color. For each t independently, add a nonnegative integer filler F_t making M_t+F_t L-regular by pairing row and column deficits. Then sum_t F_t has line degree exactly
```
R=qL-2d <=4q-1.
```
An L-regular bipartite multigraph decomposes into L perfect matchings: Hall's inequality follows by counting its edges with multiplicity, and the result follows by induction after removing a perfect matching.

Ignore color zero in this decomposition. The resulting (q-1)L terms represent
```
A+E,  E=sum_{t in G} t F_t.
```
Each row and column of E has at most R nonzero entries, since a nonzero entry requires at least one filler token. E is itself semi-magic, being the difference between the semi-magic A and a group sum of permutation matrices. It remains to correct this error at a cost independent of n.

## 3. Sparse correction by balanced binary digits

We prove for any G-valued semi-magic E of support degree r:
```
beta_G(E) <= 1 + 2 floor(min(n,r+1)/2) H(G).
```
First subtract its common group sum times the identity permutation. The result has zero line sums and support degree at most d_0=min(n,r+1). The subtraction costs at most one term. Work in each cyclic coordinate Z/m separately.

Use integer representatives a_ij in 0,...,m-1. The fractional selection matrix a_ij/m has integral row and column sums. There exists a binary selection matrix X with the same line sums and X_ij=0 wherever a_ij=0. Indeed, impose fixed entries at the integral fractional entries and the indicated line sums in the bounded transportation polytope; an extreme point is integral. To see the last fact directly, the bipartite graph of nonintegral entries has no degree-one vertex, because all line sums and other incident entries are integral. A cycle allows alternating perturbations in both directions, contradicting extremality. Consequently B=a-mX is an integer zero-line-sum lift, has support degree at most d_0, and |B_ij|<=m-1.

For any zero-line-sum integer matrix B of this support degree, round B/2 entrywise to its floor or ceiling, maintaining all line sums zero by the same transportation argument (negative entries cause no difficulty after subtracting their floors). Let C be the rounded matrix. Then B=2C+T where T is zero-line-sum, entries 0,+1,-1, and support contained in that of B. Also C has support contained in that of B and max |C_ij|<=ceil(max |B_ij|/2). Repeat until the bound is at most one. There are at most 1+ceil(log_2(m-1)) signed binary digit matrices, each zero-line-sum and of support degree at most d_0.

Every such digit matrix T decomposes into at most 2 floor(d_0/2) signed permutation matrices: its positive and negative occurrence matrices have equal degrees at each line, at most floor(d_0/2); add the same integral transportation filler to both to regularize them, and use perfect matching decompositions. Scaling by the relevant power of two and reducing modulo m gives a representation with arbitrary coefficients in that cyclic coordinate. Embed these coefficients into G and sum over its cyclic factors. This proves the correction bound, and also the standalone sparse bound for every semi-magic E.

Combining with Section 2 yields the claimed explicit upper bound. The elementary inequality 1+ceil(log_2(m-1))<=2 log_2 m holds for m=2,3 directly and for m>=4 since 1+ceil(log_2(m-1))<=log_2 m+2. Thus H(G)<=2 log_2 q. Also (q-1)L<=2(q-1)d/q+4(q-1), R+1<=4q, proving the displayed simplified bound.

## 4. Matching asymptotic lower bound

For n>=q, make one row for every nonzero g in G. In its first n-1 cells put g, and in its last cell put -(n-1)g. If the sum h of all the nonzero elements is nonzero, add one more row of the same form with g=-h. Fill remaining rows with zeros. Each row has sum zero; the sum of the row labels is zero, so every column also has sum zero. If n annihilates G, all n entries in each of these rows are g.

Consider any representation by K nonzero-coefficient permutation terms. Every term contributes one occurrence to the row for g. Among its N nonzero constant-g cells (N=n-1, or n in the annihilating case), each receives at least one occurrence. At most K-N such cells can receive two or more. Thus at least 2N-K cells receive exactly one occurrence; its coefficient must be g. If K>=2N the desired lower bound is automatic. Otherwise, each of the q-1 nonzero coefficients occurs at least 2N-K times among the terms. Hence
```
K >= (q-1)(2N-K),  so K >= ceil(2(q-1)N/q).
```
This proves the sharp leading coefficient and works for composite moduli and noncyclic groups without any assumption about coefficient invertibility.

## 5. Improved uniform additive bound O(q), via a small palette of triples

The preceding deterministic two-choice bound has additive O(q log q). A second construction improves this to
```
beta_G(A) <= 2(1-1/q)d(A) + 264 q
```
uniformly in all n and all finite abelian groups of order q. In fact, as q tends to infinity the additive term can be taken to be (16+o(1))q, uniformly in the group and the matrix. The palette existence proof is probabilistic; a successful palette is finitely checkable and can be found by exhaustive search or sampling. The remaining rounding and decomposition steps are deterministic.

### Small palette lemma

For q>=2^32, put p=q^(-1/4), mu=p^2 q=q^(1/2), epsilon=q^(-1/8). There exists S subset G with
```
q^(3/4)/2 <= |S| <= 2 q^(3/4)
```
such that for every a in G, the uniform distribution on ordered triples of *pairwise distinct* elements of S summing to a has each coordinate marginal at most (1+4 epsilon)/|S| for every color in S. In particular every a has such a triple.

To prove this choose S by independently including each element with probability p. For t in G let f_t be the number of solutions 2x=t in G, and K_t the number of ordered pairs of distinct elements of S summing to t. The involution x -> t-x partitions the nonfixed elements into disjoint two-cycles; K_t/2 is a sum of independent Bernoulli(p^2) variables, with expectation p^2(q-f_t)/2.

For a sum Z of independent Bernoulli variables of mean lambda, the elementary exponential bound
```
Pr(|Z-lambda|>=u) <= 2 exp(-u^2/(4(lambda+u)))
```
follows from E exp(v(Z-lambda))<=exp(lambda(exp(v)-1-v)), using exp(v)-1-v<=v^2 for |v|<=1 and v=+/-u/(2(lambda+u)). Applying this to K_t/2 with u=epsilon mu/2 and lambda<=mu/2 gives
```
Pr(|K_t-p^2(q-f_t)|>=epsilon mu)
 <= 2 exp(-epsilon^2 mu/(8(1+epsilon)))
 <= 2 exp(-q^(1/4)/9).
```
For q>=2^32, q^(1/4)/9>=log(8q) (check at 2^32 and compare derivatives in log q). Hence the union of all q bad pair-count events has probability <=1/4. The same Bernoulli bound for |S| of mean q^(3/4), at deviation q^(3/4)/2, gives failure probability <=2 exp(-q^(3/4)/24)<1/4 for the desired size interval. Thus there is an S obeying all pair-count and size bounds.

For fixed a and b in S, the number K_{a,b} of ordered choices of the other two distinct colors, neither equal to b, is at most K_{a-b} and at least K_{a-b}-2 (only the two possible ordered pairs containing b are removed). In particular K_{a,b}<=(1+epsilon)mu. The number of ordered pairwise-distinct triples summing to a is N_a=sum_{b in S} K_{a,b}. For any t, f_t is either zero or |ker(2:G->G)|, and the number of t with nonzero f_t is q/|ker(2:G->G)|. Thus sum_{b in S} f_{a-b}<=q, even in groups of exponent two. Consequently
```
N_a >= |S| (1-epsilon)mu - mu - 2|S|
    >= |S| mu (1-2 epsilon).
```
The second inequality uses 1/|S|+2/mu<=epsilon for q>=2^32. In the uniform triple distribution the first-coordinate marginal at b is K_{a,b}/N_a, bounded by (1+epsilon)/(|S|(1-2epsilon)) <= (1+4epsilon)/|S| since epsilon<=1/16. Symmetry gives the same bound at the other two coordinates. This proves the lemma without restrictions on the group's torsion.

### Triple rounding and sparse correction

The rounding proof in Section 1 works with any finite collection of choices per token, and any fractional initial weights summing to one, provided each choice contributes the same total nonnegative weight W to the degree equalities. Replace four by W throughout its nullspace/drop argument: the strict one-sided upward discrepancy is <W. For ordered triples W=6.

Given a semi-magic matrix C of support degree e, create an e-regular token graph as in Section 2. At every token labelled a use the uniform distribution on the pairwise-distinct triples of S summing to a. Initially every color degree is at most
```
M = 3(1+4epsilon)e/|S|.
```
After rounding all color degrees are <M+6. Regularize every color class (including zero if present) to L'=ceil(M)+5. The total filler degree at every line is R'=|S|L'-3e, with
```
0 <= R' < 12 epsilon e + 6|S|.
```
Decompose the classes into <=|S|L'=3e+R' permutation terms with nonzero coefficients after omitting zero. As before this represents C plus a semi-magic error of support degree <=R'. Correct that error by Section 3, at cost <=1+2(R'+1)log_2 q. Thus
```
beta_G(C) <= 3e + R' + 1 + 2(R'+1)log_2 q.
```

Now use the original pair stage (Sections 1-2) on A, paying <2(1-1/q)d(A)+4(q-1) terms and leaving E of support e<=4q-1. Apply the triple bound to E. Here
```
R' <= 48 q^(7/8) + 12 q^(3/4).
```
The correction cost beyond 3e is O(q^(7/8)log q)=o(q), so altogether
```
beta_G(A) <= 2(1-1/q)d(A) + 16q + O(q^(7/8)log q).
```
All constants are absolute. For an explicit uniform bound, let x=log_2 q>=32. Both x*2^(-x/8) and x*2^(-x/4) decrease on this range, and are at most 2 and 1/8 respectively. Thus 2R'log_2 q<=195q; also R'<=4q and 1+2log_2 q<=q. Including 3e<=12q and the initial pair overhead <=4q proves an additive bound <=216q for q>=2^32. For q<2^32 the original bound 4(q-1)+1+8q log_2 q is <261q. The displayed uniform 264q bound follows. Together with Section 4 this gives D_G(n)=2(1-1/q)n+O(q) for n>=q (and the upper bound for all n).

## Source and novelty scope

This is a new candidate companion to Myerson's explicit ternary question, not an additional counted original problem. The original modular setting and dimension bound are described in [Myerson's MathOverflow answer](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017) and his [2016 UNSW seminar abstract](https://www.unsw.edu.au/science/our-schools/maths/engage-with-us/seminars/2016/semi-magic-squares-permutation-matrices). Scoped searches on 30 Nov 2026 found Brualdi and Meyer, [Combinatorial properties of integer matrices and integer matrices mod k](https://doi.org/10.1080/03081087.2017.1356260), and its [corrigendum](https://doi.org/10.1080/03081087.2018.1538314). Their accessible abstract concerns minimal generating sets and Hilbert numbers, not this sharp asymptotic coefficient. Full text retrieval failed, so priority is unresolved, not asserted. Independent mathematical review also pending.
