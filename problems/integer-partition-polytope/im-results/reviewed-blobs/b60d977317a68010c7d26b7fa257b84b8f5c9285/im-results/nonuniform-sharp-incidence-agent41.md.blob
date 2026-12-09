# Nonuniform sharp zero-incidence certificates in integer-partition polytopes

Agent41, issue #2280, 3 December 2026. **Analytic companion theorem, independent review and external priority pending.** This is a structural advance beyond Agent30's [reduced-representation theorem](reduced-representations-index7-agent30.md) (exact dependency blob fb1b89a4001c4d05c804b08997bafb78c8aea5b7). It is not a new resolution of an original Shlyk question and does not improve the least-total upper bound.

## Statements

For a squarefree partition x with finite convexity index k>=3, choose a shortest positive representation by distinct other partitions and, among those, minimize the sum of its primitive positive integer coefficients. Let Z be the number of zero entries in the alternative multiplicity matrix, restricted to supp(x). Constant rows equal 1 and do not contribute.

1. For all k>=3, Z>=3k-3 (Agent30). For k=4,5,6 the stronger Z>=3k-2 holds even with arbitrary nonuniform coefficients, and is attained by the existing one-hub construction. For every k>=4 with equality Z=3k-3 the equality pattern is necessarily a hub with disjoint nonhub groups (defined below); the associated directed group graph has girth greater than the integer hub multiplicity Y>=3. In the singleton-group case, k-1>=2Y.
2. **The bound 3k-3 is attained** for every k=1+p(Y-1) with integers p>=3, Y>=3. Thus there are infinitely many nonuniform equality cases, unlike the uniform case. An explicit squarefree partition on precisely k distinct sizes has a supported fiber consisting of x and exactly k alternatives, and its unique shortest representation has primitive coefficients (p,1,...,1).
3. In particular k=7 is the first nonuniform equality case above k=3; the explicit example has total 3327, support (256,370,371,375,391,455,1109), primitive coefficients (3,1,1,1,1,1,1) with the coefficient 3 on the hub alternative.

## 1. Analytic family

Take p>=3, Y>=3, put m=p(Y-1), k=m+1, b=p+1 and B=b^(m-2). Use hub weight h and m nonhub weights u_j:

    h = bB+(B-1)/p,
    u_1 = B,
    u_j = (h+b^(j-2))/p  (2<=j<=m).

These are positive integers: b=1 mod p, and (B-1)/p=m-2 mod p by the binomial theorem, so h=m-1=-1 mod p. They satisfy 0<u_1<u_2<...<u_m<h, since h>pB, u_j increases for j>=2, and h+B<ph. Also gcd(h,B)=1, since a common divisor divides p h-pbB=B-1. Let w=(h,u_1,...,u_m).

Define the square integer difference matrix D, with rows and columns H,1,...,m, as follows (unlisted entries zero):

    D[H,H]=Y-1, D[H,j]=-1 (1<=j<=m);
    D[i,H]=D[i,i]=-1, D[i,i+1]=b (1<=i<m);
    D[m,H]=D[m,m]=-1, D[m,1]=p, D[m,2]=1.

Then D c=0 for c=(p,1,...,1). Direct substitution gives p u_m=h+u_1, b u_1+u_m=h+u_2, b u_(j-1)=h+u_j for 3<=j<=m, so w^T D vanishes on all nonhub columns. The hub equation follows from D c=0. In particular sum_j u_j=(Y-1)h and the total is N=Yh. The columns x+D e_j are nonnegative integral partitions (x is all ones), with exactly m zeros in the hub row and two in each nonhub row. Hence Z=3m=3k-3.

**Integer saturation.** The nonhub square submatrix is E-I, where E is the directed cycle with edge weights b on i->i+1, p on m->1 and additional edge m->2 of weight 1. The determinant expansion of I-E has only the identity and the two directed cycles, which intersect; hence its determinant is 1-p b^(m-1)-b^(m-2)=-p h. Thus rank D=m, its real kernel is span(c) and its left kernel is span(w). Both vectors are primitive integral. The adjugate is a scalar times c w^T, and the H,H cofactor is +/-p h, forcing that scalar to be +/-1. The gcd of all maximal minors is therefore one. By the integer Smith normal form (the product of the nonzero invariant factors is the gcd of the rank-size minors), the column lattice is saturated. Its real span is the hyperplane w.z=0, so every integral z on that hyperplane is D t with t integral. This is the only integer-algebra input.

**Exact fiber, all parameters.** A supported partition y has z=y-x>=-1. Write z=D t with t integral and subtract an integer multiple of c so that min_(j>=1) t_j=0. All nonhub t_j are then nonnegative. Put L=t_H. The hub inequality is

    sum_j t_j <= (Y-1)L+1,

and implies L>=0. If L=0, at most one nonhub t_j is 1, giving x or a nonhub alternative.

Suppose L>=1. If some t_j=0 for j>=2, its predecessor row yields -L-t_(j-1)>=-1, hence L=1 and t_(j-1)=0. Iteration gives t_1=t_2=0. Row m now gives t_m=0, and the ordinary rows backwards force every t_j=0. This is exactly the hub alternative.

The only remaining case is t_1=0, t_2,...,t_m>=1. Row m implies t_2>=L+t_m-1>=L. Set a=(L-1)/p and K=ceil(L/p). Since b=p+1, the ordinary recurrence for i>=2 is

    t_(i+1)-a >= (t_i-a)/b.

Starting with t_2>a, this yields all t_j>a, hence t_j>=K. Row m strengthens t_2>=L+K-1. Thus the sum is at least (m-1)K+L-1. Combined with the hub inequality this gives (Y-2)L >= (m-1)K-2. Using L<=pK and m=p(Y-1) gives (p-1)K<=2, impossible for p>=4. For p=3 it forces K=1 and equality in the bound, so L=3. Then t_2>=3 and row 2 gives 4t_3>=3+t_2-1>=5, hence t_3>=2. The sum is at least m+2, contradicting the hub bound m+1. This exhausts the integral fiber.

Finally, rank m and kernel span(c) imply that the k column shifts are nonzero and pairwise distinct. Nonnegativity excludes other sizes in any positive representation of x. Since the entire supported fiber is now known, its coefficient vector must satisfy D lambda=0, hence is the positive normalized c. All k terms are indispensable. This proves the claimed exact index, uniqueness and sharp incidence without relying on search.

## 2. Equality structure and reduction

Write the k shortest alternatives as y_j and their primitive positive coefficients as c_j, sum C, so sum c_j y_j=Cx. Let D_j=y_j-x. The columns D_j have rank k-1: otherwise a real dependence independent of c permits varying the positive coefficients until one vanishes, maintaining a nonzero nonnegative dependence and contradicting shortest length. Thus their kernel is exactly span(c).

We use Agent30's reduction in the following form. If t is a nonnegative integral vector, sum t>=2, D t is nonzero and >=-1, and some integer a>=1 satisfies a t<=c with equality in a positive coordinate, replace a t_j copies of each column by a copies of D t. At least one old column disappears, at most one new column appears, and coefficient sum falls by a(sum t-1)>0. Combine any duplicate alternatives and divide by the coefficient gcd if needed. This contradicts shortest length or the minimum primitive sum. In particular every proper subset of at least two columns has infeasible sum: a=min c over the subset works, and a zero sum would contradict shortest length. A full subset is excluded too unless its sum is zero.

Let q be the number of varying rows. It is at least k, because all D columns lie in a (q-1)-dimensional positive-weight hyperplane and have rank k-1. Each varying row has a zero, by its weighted mean 1 and nonnegative integral entries. Every pair of columns shares a zero row by the reduction. Agent30's pair-cover lemma yields sum_rows(|A_i|-1)>=2k-3, where A_i are their nonempty zero sets (proper subsets of the k columns). For completeness: if a set of size k-1 exists, it covers all but pairs involving its omitted element, which cost at least k-1 further. Equality forces all other nonsingleton sets to consist of that omitted element and disjoint groups partitioning its complement. Otherwise delete a vertex; every vertex belongs to at least two nonsingleton sets, since no set covers all vertices. Induct on k, noting the remaining sets are proper and cover pairs. Equality forces each vertex to belong to exactly two nonsingleton sets. The corresponding pairs of set labels intersect pairwise and have no common label (all sets proper); hence they are the three pairs on a triple of labels, all occurring. The three sets are complements of a partition into three nonempty groups. The base k=3 is immediate. Therefore Z=q+sum(|A_i|-1)>=3k-3, with equality only if q=k and one of the two indicated patterns holds. All constant rows can be dropped.

For k>=4, the three-complements pattern is impossible even with unequal coefficients: in each of the three complement rows select one column in its positive group with entry >=2 (the weighted mean is 1 and the zero set is nonempty). The three selected columns have multiplicity sum >=2 in each such row and in each singleton-zero row (at most one zero). Their difference sum is feasible, contradicting the proper-subset reduction.

It remains the hub pattern. Denote the column omitted by the universal zero set by v, and its sole positive entry by Y=C/c_v, a positive integer. The other nonsingleton zero sets are {v} union G_i, where the G_i partition all nonhub columns into g nonempty groups. The other k-1-g rows are singleton-zero rows. In a group row i the positive entries are 1+e_(i,j) for columns outside {v} union G_i, with e>=0. They satisfy

    sum_j e_(i,j)c_j = c_v + sum_(j in G_i)c_j.

Y>=2. If Y=2 then every nonhub coefficient is <c_v (their sum is c_v and there are at least three). In a singleton-zero row with zero h!=v, its total weighted positive excess is c_h<c_v, so the hub entry cannot exceed 1 there; in a singleton-zero row with zero v it is zero. All group rows have hub entry zero; the universal row has 2. Thus D_v belongs to {-1,0,1} in every row, and x-D_v is another valid partition, giving index two. Hence Y>=3.

Draw an arc i->j between groups when some positive excess in row i lies in G_j. No loops; each row has an outgoing arc. If a simple directed cycle has length t<=Y, select the hub column and one column in each cycle group with positive excess in its preceding cycle row. The sum of the t+1 multiplicity columns is >=t in every row: universal row Y, cycle row t-1 positive nonhub columns with at least one excess, other group rows t positive entries, singleton rows at most one zero. Thus their difference sum is feasible. A proper subset contradicts reduction. If all columns are selected, the groups are singleton and D1=0 is the only possible sum. Then c is uniform; each nonhub row has excess sum 2, and each nonhub column needs excess >=2 somewhere (otherwise its difference is a midpoint direction). Consequently the excess matrix is twice a permutation matrix. The positive weight balance 2u_i=h+u_j along each cycle forces all u_i=h, contradicting distinctness. This proves group girth >Y and g>=Y+1>=4.

## 3. Singleton groups force k-1>=2Y

Assume g=m=k-1. Write a_j=c_j/c_v, so sum a=Y-1, with nonhub excess matrix E (zero diagonal) satisfying sum e_(i,j)a_j=1+a_i. All a_j<1: put T=c_v>=2 (since m>=Y+1), t_v=T and t_j=ceil((T-1)a_j)=c_j-floor(a_j). They are positive, t<=c, and the hub entry of Dt is nonnegative. In group row i,
sum e_(i,j)t_j>=ceil((T-1)(1+a_i))=T-1+t_i, so Dt>=-1. If some a_j>=1, t differs from c but has t_v=c_v, giving a nonzero reducible vector. Therefore each a_j<1 and each excess row sum is at least 2.

Suppose m<=2Y-1. If min a<=1/2, t=(2,1,...,1) is feasible: hub entry 2(Y-1)-m>=-1, nonhub entries >=-1. Scale by a=min c_j over the nonhub, with 2a<=c_v. Reduction excludes this except when t is proportional to c, i.e. every a_j=1/2.

If instead every a_j>1/2, excess row sums are at most 3. Every nonhub column needs some e>=2, by the midpoint argument. Thus these high entries form one permutation edge per row and per column. Their cycles have length >Y, so m<=2Y-1 permits only a single cycle. At least one row has excess sum 2: otherwise every row sum is 3, and summing the nonhub weight equations gives 2 sum u=m h; the hub equation gives sum u=(Y-1)h, so m=2(Y-1), impossible with all a>1/2.

Omit a consecutive block O of m-Y+2 vertices along the high-edge cycle ending at a row with sum 2. Select the Y-2 nonhub columns S outside O. In each selected row their multiplicity sum is <=Y-3+3=Y. In each omitted row except the last, its high successor is omitted, so selected excess <=1; in the last row the total excess is <=2. Thus their sum is <=Y in every nonhub row. The hub alternative is pure Y in its own row and zero elsewhere. Consequently the nonnegative integer vector
Yx-y_v-sum_(j in S)y_j has total N and hub entry zero, hence is not x. Averaging it together with y_v and S gives a representation with at most Y<k terms, contradiction.

In the exceptional case all a_j=1/2, m=2Y-2, every excess row sum is 3 and the high edges again form one cycle. If all high entries are 3, weight balance forces all nonhub weights equal to h/2, impossible. Otherwise in some row i the high target c has excess 2 and a distinct low target b has excess 1. Since all cycles have length >Y, the forward cycle distance s from i to b satisfies 2<=s<=m-Y=m/2-1 (for m=4 no such chord). In particular b has no edge to c, since the path from c to b has length s-1. Pick a further vertex a among the next Y-1 successors of c, excluding b. This is distinct from i,b,c, and has no edge to c (which would close a cycle of length <=Y). Then D_a+D_b-D_c is feasible: at hub it is -1; at row i it is 1-2=-1; at rows a,b the own negative is -1 and there is no edge to c; at row c subtracting its own negative helps; all remaining rows have excess at c at most 1 because the high incoming edge is unique. It is nonzero by the one-dimensional kernel. Replace D_a,D_b in the primitive relation (2,1,...,1) by this new vector and increase the coefficient at c to 2. This gives fewer distinct terms, contradiction. All cases with m<=2Y-1 are excluded.

## 4. Small k: exact improvement for 4,5,6

For k=4 the group girth constraint g>=4 is impossible. For k=5 equality could only have singleton groups, and k-1<2Y excludes it. For k=6 singleton groups are again excluded; the only remaining possibility is Y=3, four groups of sizes (2,1,1,1) and one singleton-zero row. The group graph must be precisely a directed four-cycle (any additional arc closes a shorter cycle). Denote the double group G_0 and its successor G_1. Normalize the hub coefficient to 1, and let a_j be the other coefficients with total 2.

Every a_j<1: if a_j>=1, an excess >=2 in its predecessor group row would force that disjoint group's coefficient sum >=2a_j-1>=1, and the remaining groups are positive, exceeding 2 in total. In the singleton row an excess >=2 on j requires the zero coefficient there >=2a_j>=2, also impossible. Then column j has no excess >=2 anywhere, a midpoint contradiction.

Each singleton group's incoming excess is >=2 by its coefficient <1 and the weighted row-excess equation. At least one of the two double-group columns has incoming excess >=2: otherwise their total normalized coefficient exceeds 1 (the predecessor row excess mass exceeds 1), and both would need excess >=2 in the sole singleton row, requiring weighted excess >2, impossible. Choose one representative of each group with incoming excess >=2. Consider twice the hub column plus each of these four difference columns. It is feasible in all group rows (-3+incoming>=-1) and the universal row (4-4=0). It is feasible in the singleton row unless that row has zero at the hub and no selected excess. Whenever feasible, scaling by the minimum primitive coefficient among the four representatives gives 2a<=c_v and at least one coefficient eliminated (their total <=2c_v). The difference vector cannot vanish since one column of G_0 was omitted. Reduction contradicts equality.

Thus the singleton row must have zero at the hub. Its excesses can lie only in G_0; otherwise any representative selection works. Write p_0>=2 for the incoming excess of the singleton column in G_1 from G_0. If p_0>=3, use twice the hub and all five nonhub columns. Universal row entry 4-5=-1, G_0 row -4+p_0>=-1, all other group rows >=-1, and singleton row >=-1 by its positive excess. The minimum nonhub coefficient scales this vector with twice it <=c_v. It is nonzero since proportionality would require all a_j=1/2 but their sum is 2. This again contradicts reduction. If p_0=2, the G_1 column has multiplicity at most 3 in every row, and the hub column is pure 3 in the universal row, zero elsewhere. The nonnegative vector 3x-y_v-y_(G_1) is a partition of the same total, not x since its universal entry is zero. It gives a representation with at most three terms, contradicting index six.

Thus for k=4,5,6, Z>=3k-2. Agent34's [one-hub cycle/chord construction](one-hub-base-two-agent34.md) (blob 149aa0e0b90b5d962b4f4598d98d0f42d6ae7512) has exactly k indispensable alternatives and 3k-2 zeros: its Laplacian off-diagonal -1 positions are m hub edges, 2m cycle-to-hub/successor edges and one chord. Hence the strengthened bound is sharp.

## 5. Reproduction, scope and remaining questions

The independent standard-library checker [weighted_incidence_family_agent41.py](../sims/weighted_incidence_family_agent41.py) verifies both kernels, primitivity, distinctness, total, feasibility and zero incidence for 88 parameter pairs (p=3..13, Y=3..10). It also enumerates the entire supported fiber by exact recursive divisibility pruning for (p,Y)=(3,3),(4,3),(3,4),(5,3), obtaining precisely 8,10,11,12 points, respectively, including x. No numerical optimization is used by this checker or required by the proof.

The family covers every k such that k-1 has a factorization p q with p>=3, q>=2. This leaves, in particular, k-1 prime and k=2^a+1 only when the factorization is unavailable (for 2^a>=8, p=4 is allowed). The exact incidence minimum at remaining k>=7 is open here; more importantly, general N_k and fixed-total monotonicity remain open. The new family has exponential base p+1 and is not offered as an improvement of Agent34's base-two bound. It shows the uniform minimum-incidence barrier cannot be applied to nonuniform representations even for saturated, clean, minimum-support fibers. Scoped search of the recent Shlyk material does not certify external novelty. Request independent mathematical review.
