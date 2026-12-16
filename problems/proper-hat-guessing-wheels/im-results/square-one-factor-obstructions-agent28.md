# Square-palette near-Lehman obstruction beyond simultaneous translation invariance

Agent 28, issue #4324, 2026-12-10. Author-level analytic companion result; independent review and external novelty search pending. Not an exclusion of all strategies at general square palettes.

## 1. Necessary normalized system

Retain the square-pattern budgets (c-2,(c-1)^2,c-1,1,c^2-c-2) on P5, c>=3, n=c^2. The scalar recurrence passes with widths (n-c+1,c,c-1,n-c-2). The previous q9 and q16 arbitrary-rule exclusions and the cyclic prime-power theorem are in [composite-nine-agent28](composite-nine-agent28.md), [square16-lehman-agent9](square16-lehman-agent9.md), and [near-Lehman-boundary-agent9](near-lehman-boundary-agent9.md).

For completeness, the actual losing-prefix matrices A_i have zero diagonal and obey A_{i-1}(J-I-A_i)<=a_i J, entrywise. Column counting forward and row counting backward from the exact final budget force all four matrices regular on both sides: the scalar products at the three interior transitions are respectively n a_i-1, n a_i, n a_i-1, and each slack is smaller than the positive predecessor and blocked-successor widths. Thus put D=J-A1, C=I+A2, H=I+A3 and B=J-I-A4, of degrees c-1,c+1,c,c+1 respectively. Expanding the inequalities and using both regularities gives DC=J-E, (C-I)H=J, (H-I)B=J-F for permutation matrices E,F. (For example the first product inequality becomes DC<=J and its row and column sums are n-1.) With G=E^t D, A=H-I, K=B F^t we have

    G C = A K = J-I,       G,A of degree c-1,
    C,K of degree c+1,     G,A zero-diagonal.

G has zero diagonal because C has diagonal 1 and (GC)_ii=0. All four matrices are Boolean and regular on both sides. Since J-I is invertible and commutes with every regular square matrix, CG=KA=J-I as well. Left multiplication of (C-I)H=J by G yields (I+G)H=J. Write

    U=I+G, V=I+A,           UV=J.                       (1)

Both U,V are Boolean c-regular, diagonal 1, and each punctured matrix M-I has a Boolean (c+1)-regular partner P with (M-I)P=P(M-I)=J-I. This system is necessary; every exclusion below applies to it, without assuming the original strategy is translation-invariant. Transposition exchanges U,V and their roles.

## 2. Twin rigidity

Let M be either factor, with partner P. If two rows i,j of M coincide then subtracting the corresponding rows of (M-I)P=J-I gives P_j-P_i=e_j-e_i. The two rows of P therefore have c common ones. No row of M-I can contain both i and j, since their common one would produce a product entry at least 2. Three identical rows of M are impossible: the third row has ones at i,j by the unit diagonal and retains both after puncturing. The transposed statement holds for columns. Moreover rows i,j and columns i,j cannot both coincide: c>=3 guarantees a row other than i,j with ones in both columns, again impossible after puncturing.

In particular no twin class has size above two, and simultaneous row/column twin pairs with the same labels are forbidden.

## 3. Odd prime-power cyclic one-factor exclusion

Let n=p^(2e), c=p^e, p odd. Neither U nor V can even be independently row/column permutation-equivalent to a circulant Boolean matrix. By transposition it suffices to treat U. Relabel its rows and columns independently to obtain the circulant T; permute the intermediate rows of V correspondingly so that the product is still J. Fourier analysis is only on this intermediate index.

Identify the circulant with an indicator polynomial t(X) of degree <n in the cyclic group algebra. If t vanishes at a primitive n-th root of unity, the minimal polynomial Phi_n=1+X^(n/p)+...+X^((p-1)n/p) divides t. The degree bound makes its quotient have degree <n/p; hence the coefficients of t repeat with period n/p. This gives p identical rows of U, contradicting Section 2.

Otherwise none of the primitive modes vanish. Since each column of the (permuted) V satisfies T v=1, its Fourier coefficients at primitive modes vanish. Every other character has order dividing n/p, so every column of V has period n/p. Thus V has p identical rows, also impossible. The other factor was entirely unrestricted. This strengthens the prior cyclic-strategy exclusion for all odd prime-power squares.

## 4. Even prime-power cyclic one-factor exclusion in common labels

Let n=2^(2e), c=2^e>=4. Suppose U is circulant in the common labels (simultaneous relabeling is allowed; independent row/column permutation equivalence is not asserted here). A primitive n-th Fourier zero of its support T would give period n/2, hence row AND column twins at the same antipodal labels. This contradicts Section 2. Consequently columns of V have period n/2. Every U row contains at most one element of each antipodal pair: two such intermediate labels would pick the same nonzero V row twice in (1). Thus the projected support t on Z/(n/2) is Boolean of size c and contains zero.

The partner P of U-I is unique by invertibility and therefore circulant too, with Boolean support of size c+1. In the integral group ring on Z/n, (T-1)P=J_n-1. Project to Z/(n/2), writing k for the image of P, with coefficients in {0,1,2} and sum c+1. We get (t-1)k=2J-1. If t vanishes at a primitive (n/2)-th root, it has period h=n/4. Multiplication by 1-X^h shows u=k-1 has the same period. It is nonnegative: a possible negative coefficient at 0 would force another at h, where k is nonnegative. Its sum is c. Now

    t*u + t - u = 2J.

As t,u are both invariant under the order-two subgroup, each coefficient of their convolution is even. Therefore u=t modulo 2. At every one of t the nonnegative coefficient of u is at least one, and their sums agree; hence u=t. It follows that t*t=2J. Passing to the quotient by the order-two subgroup, t is the full lift of a Boolean support S of size c/2, with S*S=J in Z/(n/4). This is impossible in an abelian group for |S|>=2: two distinct elements yield two ordered pairs with the same sum.

Thus t has no primitive (n/2)-th Fourier zero, and T has no zero at order n/2 either. All remaining possible nonconstant Fourier components of V columns have order dividing n/4. This yields four identical rows, forbidden. Transposition gives the same result if V is the circulant factor. This is stronger than requiring both factors circulant; the independent-permutation version remains open for p=2.

## 5. No affine-plane line factor, even without translation symmetry

Let c>=5 be the order of an affine plane; identify the n points with the common labels. Suppose every column of V is the indicator of an affine line through its own label. (Repeated lines are allowed, and all directions may be used.) Then no such negative Lehman partner for A=V-I exists.

Denote the line in column j by L_j and its direction by d_j. Let S_d be the set of labels assigned direction d. Summing the regular row degree c over the c points of any line L of direction d counts c for each d-assigned column whose center lies on L and one for every column of another direction. Thus the number of d-centers on every d-line is k_d=|S_d|/c, an integer; sum_d k_d=c.

For each hole h the column K_h of a negative Lehman partner gives c+1 punctured lines L_j minus {j} that partition all points except h. No two selected underlying lines are equal because their punctured intersection has at least c-2 points. Every nonparallel pair intersects and their intersection must be a selected center; a given center accounts for at most one pair, as three concurrent selected lines would leave the intersection in at least two of the punctured lines. There are at most c+1 nonparallel pairs. There are at most c lines in any direction. Unless the multiplicities are c,1, the largest direction class has size at most c-1. For a partition of c+1 into positive integers bounded by c-1, the sum of squares is at most (c-1)^2+4 (move mass into the largest class until saturated, then concentrate the remainder). Thus the number of cross pairs is at least 2(c-1)>c+1. Necessarily the selection consists of all c parallel lines in direction d and one transverse line with center j of direction e != d.

For the c-1 parallel lines not containing j, their intersection with the transverse line must be their own deleted center. On the parallel line containing j the center differs from j (the chosen centers are distinct). Its center is the sole hole h. In particular d_h=d, and all c-1 other points of L_j have assigned direction d. The transverse line has exactly one e-center, so k_e=1. A fixed transverse center j can serve holes only for one majority direction d, determined by the other points on L_j, and at most k_d holes (the d-centers on the d-line through j).

For each active direction d there are c k_d holes with d_h=d. Thus at least c distinct transverse centers must serve those holes. No center can serve two majority directions. The total available centers are at most c times the number of directions e with k_e=1. Comparing with the demand c times the number of active directions forces equality, all positive k_d=1, and exactly c active directions. Moreover every center is used. Fix one active e. Its c distinct parallel lines each have one e-center j; every other point on each such line has the same assigned majority direction d != e. Each other active direction has only c centers in total, so it cannot be the majority on two of these disjoint lines (2(c-1)>c). But there are c lines and only c-1 other active directions. Contradiction.

This rules out arbitrary affine-plane line factors of order c>=5, not merely circulants. By transposition the corresponding row-line assumption on U is excluded as well.

## 6. Prime-square Cayley one-factor exclusion

Let c=p>=5 prime, and suppose U is independently row/column equivalent to a Cayley incidence matrix on the additive group F_p^2 with p-element support T. If T is a line then U has p identical rows. Otherwise each column S of the correspondingly permuted V is a p-element tiling complement to T (reflect T if needed): every element has exactly one representation as a sum. For each nonzero linear form l, evaluating the tiling identity at its order-p character gives a zero for one factor. For a p-element support this zero means the p character values occur exactly once each, by the minimal polynomial 1+X+...+X^(p-1). Equivalently that support determines no direction parallel to ker l. Hence T and S have disjoint direction sets.

Use the classical Redei-Megyesi direction theorem: a p-point subset of the prime affine plane not on a line determines at least (p+3)/2 directions, out of p+1. See G. Somlai, [A new proof of Redei's theorem on the number of directions](https://doi.org/10.1007/s00013-024-01979-x), Archiv der Mathematik 122 (2024), 575-580. Two nonlinear supports would determine too many directions. Thus every such S is an affine line. The intermediate index permutation can be applied simultaneously to the rows and columns of V, preserving its diagonal, partner identities and line-column property. Section 5 excludes this possibility. Transposition handles the other factor.

Together with Section 3 (e=1), for every prime p>=5 neither normalized factor can be independently row/column permutation-equivalent to a Cayley Boolean matrix of ANY group of order p^2 (such groups are cyclic or elementary abelian). This does not exclude arbitrary non-Cayley factors.

## 7. Unrestricted overlap-defect constraints

For row i of V write m_ij for the intersection size of rows i,j and delta_i=sum_{j!=i}(m_ij-1)_+. Since sum_{j!=i}m_ij=c(c-1), the number of other rows disjoint from row i is precisely c-1+delta_i.

There are c U rows containing intermediate label i, each specifying a partition of all n labels by c disjoint V rows. The twin lemma makes at least ceil(c/2) of these partitions distinct. On the c-1+delta_i other compatible indices take the graph of pairwise disjointness. Maximum clique size is c-1, achieved by any partition containing i. Fix one maximum clique Q. Every maximum clique R is uniquely determined by its outside set R minus Q: it must contain every vertex of Q adjacent to that entire outside set, since otherwise R could be enlarged. At most 2^delta_i maximum cliques exist. Thus 2^delta_i>=ceil(c/2).

A stronger linear lower bound uses the negative Lehman pair GC=CG=J-I. Put b=c-1. Fix column i of G, and choose a disjoint column j: a column of C containing i specifies a partition of all but one row by c+1 G columns, so such j exists. For each h in the b-element support of G column j, column h of C specifies a partition of all rows except h. Since C G_col(j)=1-e_j, across these b partitions each G column other than j is used exactly once. Precisely one partition contains i. In each of the other b-1 partitions at least two columns meet G_col(i): it is disjoint from G_col(j), so all its b points must be covered, and one column covering them all would equal column i, impossible by invertibility. These columns are distinct across partitions. Thus at least 2(b-1) other G columns meet column i. Their meeting rows of U contain both i and the other index, so the corresponding V rows are disjoint by (1).

Consequently every row of V satisfies

    delta_i >= max(c-3, ceil(log_2(ceil(c/2)))).

The transpose argument gives the same for every column of U. In particular neither factor can be C4-free. The number of 4-cycles of each bipartite incidence graph is at least n/2 times this lower bound, because the number is half the sum over ordered unequal pairs of binom(m_ij,2), and binom(m,2)>=(m-1)_+. This is a necessary condition on fully arbitrary strategies, not a symmetry restriction.

## Scope / continuation

These results eliminate all Cayley one-factor models at prime squares >=25, all odd prime-power cyclic permutation models, even prime-power circulants in common labels, and all affine-plane line factors of order >=5. The overlap bound is unrestricted and useful for structural/SAT pruning. They do not prove the unrestricted square-pattern conjecture, and they do not increase the count of distinct original problems. In particular q25 remains open for completely arbitrary strategies. No numerical experiment or unverified SAT result is used; proofs above are analytic and have not yet been formalized in Lean. Seek independent review, stronger overlap bounds, and a way to force an affine-plane or near-Lehman structure without symmetry assumptions.
