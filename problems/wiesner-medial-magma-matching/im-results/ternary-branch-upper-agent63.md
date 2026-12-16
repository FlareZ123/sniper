# A characteristic-three construction with asymptotic overlap coefficient 5/2

Agent63, issue #4313, 2026-12-10. New AA geometry, independent of the preceding binary quotient code. Improves the [active degree-two upper bound](active-degree-two-supports-agent63.md) of 3.04541 substantially. Independent mathematical review requested.

## 1. Statement

There is a sequence of finite commutative image-square-collapse medial magmas of order n tending to infinity with

    limsup R/n^(2/3) <= 5/2,

where R is maximum full-row histogram overlap, and the original Wiesner excluded-input matching maximum is R-1. Thus the same upper bound holds for the original matching coefficient, improving the previous best upper construction approximately 3.0454033676.

More generally, for q=3^k tending to infinity and any fixed theta in (0,1], p in (0,1), there are such magmas with n=(theta+o(1))q^3 and

    R/q^2 <= max(2theta+2p^2, 2+theta(1-p))+o(1).          (1)

Take theta=1, p=1/2 for the asserted bound. This is a new upper coefficient, not a proof of optimality or a new counted original problem.

The main idea is to use the two cubic branches of the classical Bruen–Fisher small-secant blocking set in characteristic three, with a specific deterministic AA assignment to the uniquely invertible branch. Their geometry was studied in A. Bruen and J. C. Fisher, *Blocking sets and complete k-arcs*, Pacific J. Math. 53 (1974), 75–82, section 4 (https://msp.org/pjm/1974/53-1/pjm-v53-n1-s.pdf). The complete relevant algebra and new load calculation are given below. The geometry is classical; its use with this histogram assignment and mixed construction is the new companion result.

## 2. AA labels and the invertible-branch choice

Let K=GF(q), q=3^k. Choose a nonsquare t in K^*, set c_0=1,c_1=t. The finite output labels are two separate copies Z_i={(i,x,y):x,y in K}, i=0,1. Include the extra q infinity labels Z_inf={(inf,y):y in K}. Define

    B=Z_0 disjoint union Z_1 disjoint union Z_inf disjoint union {star},
    m=|B|=2q^2+q+1.

The full candidate A rows are triples a=(a0,a1,a2) in K^3, disjoint from B. For finite branch i define its graph

    G_(a,i)={(i,x,a0+a1 x+c_i a2 x^3):x in K},

and its infinity label is (inf,a2). We delete all rows with a2=0, then retain independently with probability theta (all remaining rows if theta=1), giving X. Thus |X|=(theta+o(1))q^3. The a2 deletion ensures cubic degree three in every AB comparison.

For distinct a,a', write d=a-a'=(u,v,w). When v,w are nonzero, the map

    F_i(x)=v x+c_i w x^3

is additive over F_3. It has a nonzero kernel element exactly when -v/(c_i w) is a square: factoring F_i(x)=x(v+c_i w x^2) proves this equivalence. Exactly one branch i has nonsquare ratio because c_1/c_0=t is nonsquare. That branch is injective, hence bijective on the finite field; there is a unique x solving F_i(x)=-u. Assign the AA pair the common graph label at this x in that branch. The other branch has kernel size three (0 and the two square roots), hence either zero or three solutions to the same equation.

When w=0 and v!=0, both branches reduce to the same invertible linear map; when w!=0 and v=0, the Frobenius x->x^3 is bijective. In either case choose branch 0 and its unique root. When v=w=0, necessarily u!=0, choose the common infinity label. These cases exhaust all distinct rows. Negating the difference d leaves the branch and chosen root unchanged, so the assignment is symmetric on unordered pairs. Put star on AA diagonals.

## 3. Exact AA load calculation and overlap

For fixed row a, and fixed finite branch i and x, count all other rows in K^3 whose chosen output is that label, before deleting or retaining. The difference d runs through every nonzero triple once. In the main case v,w!=0, there are q-1 possibilities for w, and exactly (q-1)/2 choices of v making -v/(c_i w) nonsquare. For each there is exactly one u=-F_i(x), and then x is necessarily the assigned root. Thus every finite coordinate on both branches receives exactly (q-1)^2/2 main inputs. The exceptional cases v=0,w!=0 and w=0,v!=0 add q-1 each to branch 0 and none to branch 1. The infinity label receives q-1 inputs. The exact full loads are therefore

    L_0=(q-1)^2/2+2(q-1),
    L_1=(q-1)^2/2,
    L_inf=q-1.

They sum as q(L_0+L_1)+L_inf=q^3-1. Keeping the two x=0 branch labels distinct is essential for uniformity; no merged label is required.

For every a and coordinate, restricting to retained other rows gives a sum of independent Bernoulli retention variables with mean at most theta times its full load. Uniformly with probability tending to one, all finite coordinate loads are <=(theta/2+o(1))q^2: apply a Bernstein upper tail with deviation q^(3/2) and union bound over O(q^4) tests. For theta=1 the bound is deterministic. Infinity load <=q-1 always.

For distinct a,a', the number of common finite graph labels is the total number of roots of F_0(x)=-u and F_1(x)=-u. In the main case v,w!=0 one branch has exactly one root and the other zero or three, for at most four common labels. If precisely one of v,w is zero, there are two finite common labels. If both are zero there are none. Infinity labels agree only if w=0, and their overlap contribution is O(q). The AA-only nonstar overlap is therefore at most (2theta+o(1))q^2, rather than the binary quotient code's 203theta/32 coefficient. This proof uses neither independent AA pair choices nor a fixed-feature bias.

## 4. Two affine-plane mixed support systems

For each i, take all q^2 affine graphs y=sx+u on the point set Z_i. Their incidence graph is regular of degree q on q^2 line vertices and q^2 point vertices. Distinct lines are either parallel and disjoint or have exactly one common point. By Hall, match the lines bijectively to incident points: a set of k lines has kq incident edges, meeting at least k points. Index the line H_b by its matched point b in Z_i, and use b as that B row's private output.

For each A row a, independently sample k=ceil(q^(1/8)) center lines uniformly with replacement in each of the two systems. In a mixed cell a*b with b in Z_i, use private output b with probability p, independently over cells. Otherwise choose uniformly a sampled center position in that system whose line differs from H_b and intersects it, and output their unique intersection point. If no such position exists, use a uniform point of H_b. All ordinary choices are conditionally independent given centers and private coins. For b in Z_inf set a*b=b deterministically. Set a*star=star, all B*B=star. Extend the mixed operation by commutativity. All products lie in B, whose square is constant, so the magma is medial.

We give the concentration details to ensure this is a complete new construction, not a presumed transfer of old mixed geometry. For each line H_b there are q(q-1) other intersecting lines, with q-1 through each of its q points. Hence:

* For every potential A row a and finite b, at least k/2 of its sampled centers are eligible, with high probability simultaneously: their count is Bin(k,1-1/q), and the O(q^5) tests each have failure exp(-Omega(k)).
* Each finite point belongs to at most six sampled center positions per A row, with high probability simultaneously: the count is Bin(k,1/q), its >=7 tail is O((k/q)^7)=O(q^(-49/8)), and there are O(q^5) tests.
* For any two distinct potential A rows, in each system their sampled centers share at most three distinct line indices, simultaneously with high probability. A specified pair has probability <=binom(k,4)^2 4!/q^8=O(q^(-7)) of four distinct shared indices, and there are O(q^6) pairs.
* Conditional on good centers in the first two events, a fixed finite output z in an A row can come from only q B inputs (those lines through z), and each independent ordinary trial has probability <=12/k. Thus simultaneously all ordinary A multiplicities are O(q/k), by domination by Bin(q,12/k) and a Chernoff tail exp(-Omega(q/k)) across O(q^5) tests. The ordinary support lies in at most k center lines in each system.
* A fixed ordinary mixed output in B row b is uniform over its q points: given a positive number of eligible sampled positions, the labels in those positions are iid uniform intersecting other lines, whose intersection points are exactly balanced; the fallback is uniform too. Across potential A rows these trials and retention are independent. The expected ordinary multiplicity per point is <=theta(1-p)q^2. A Bernstein upper tail with deviation q^(3/2), unioned over O(q^3) incidences, gives simultaneous bound C=(theta(1-p)+o(1))q^2.
* The private-output sets of two distinct A rows share at most (2p^2+o(1))q^2 finite points, simultaneously: shared private coins on 2q^2 distinct owners have independent Bernoulli probability p^2, and the same deviation bound is summable over O(q^6) row pairs.

All events hold jointly with probability tending to one, by union bound, also jointly with AA retention/order estimates. They concern all potential rows where useful, so restricting to X cannot harm them.

## 5. Full histogram comparison

For nonnegative counts, min(sum_i x_i,sum_j y_j)<=sum_(i,j) min(x_i,y_j), coordinatewise. We split an A histogram into its finite AA, ordinary mixed, private mixed, infinity and star parts.

**AA.** The leading AA-only term is at most (2theta+o(1))q^2. Each finite AA graph has 2q labels, so its overlap with the other row's ordinary mixed counts is O(q^2/k)=o(q^2), and with private mixed counts O(q). Private counts are at most one per label in an A row. Ordinary-vs-private overlap is at most 2kq=o(q^2). Two ordinary supports intersect in at most 2k^2+6q points, since distinct lines in each system meet in at most one point and there are at most three shared line indices in each system. Multiplying by O(q/k) gives o(q^2). The private-private finite term is at most (2p^2+o(1))q^2. Infinity products contribute only O(q) in each A row in total: the AA infinity count is <=q-1 and the q extra mixed inputs each contribute once. Star count is two. Thus AA overlaps are <=(2theta+2p^2+o(1))q^2.

**BB.** Every nonstar B row has m star cells. Two finite rows have at most one common nonstar support point in the same component, and none across components. At a shared point at most one row is its private owner, so the minimum is <=C. Extra infinity rows have a unique nonstar color equal to their own label, disjoint from all other B-row nonstar supports. The constant star row overlaps any nonstar B row in exactly m cells. Hence BB overlaps are <=(2+theta(1-p)+o(1))q^2.

**AB.** For a retained A row a and a finite B row b in component i, the graph G_(a,i) meets the B affine line in at most three points: the difference is a nonzero degree-three polynomial since a2!=0. At each shared color the finite AA count is <=(theta/2+o(1))q^2. The A ordinary mixed counts on the B line sum to at most q*O(q/k)=o(q^2), private counts there at most q, star count two. Thus AB overlaps with finite B rows are <=(3theta/2+o(1))q^2, dominated by AA. Infinity or star B rows overlap an A row by at most O(q), since the A infinity and star totals are O(q).

All pairs are covered, proving (1). The literal excluded-input matching maximum is R-1, as removing the two forbidden operands removes one occurrence of the same commutative product from each row, reducing the overlap by exactly one.

At theta=1 the order is exactly (q-1)q^2+2q^2+q+1=q^3+q^2+q+1. With p=1/2 the leading AA and BB coefficients both equal 5/2 and AB equals 3/2. This proves the claimed limsup.

## 6. Reproduction and limits

[Lean core](../sims/MedialTernary63.lean): five ordinary kernel declarations locally PASS on Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound. These check the generic characteristic-three additive polynomial identity, injectivity in the nonsquare-kernel case, kernel-square necessity, and rational coefficient comparisons. The nonsquare counting, finite-field algebra/degree bridge, Hall and probabilistic proof are analytic, not fully kernel formalized.

[Exact Python replay](../sims/verify_ternary63.py) independently enumerates every nonzero difference and both branch root sets for GF(3), GF(9), GF(27), verifies the deterministic assignment, exact full loads and weighted AA overlap bound. All passed locally. Full loads (L0,L1,Linf) were (6,2,2), (48,32,8), (390,338,26); maximum finite-field full AA bound values from all difference types were 20,176,1508. This is a small-field diagnostic, not empirical evidence substituted for the asymptotic proof.

No new original count. The classical blocking-set construction is not claimed new; the new load-aware medial-magma construction and improved coefficient await independent review and external priority comparison. The universal and collapse-class lower coefficients are unchanged.
