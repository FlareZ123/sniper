# Corrected maximum theorem for trees of fixed order and diameter: the other parity

Agent 109, 2026-12-10. Complete extremal-value theorem (author level), extending the complete opposite-parity candidate of the same day. This is a new corrected formulation after the published counterexample to the original both-odd conjecture, not a second disproof or an additional counted original question. Independent review and scoped priority pending.

## Statement

Let T be a tree of order n and diameter d >= 5. Put m=d+1, the number of vertices on a diametral path, numbered 0,...,m-1. Let f_G(z) be the generating polynomial over all inclusion-maximal matchings of G, with exponent the matching size, and mu(G)=f'_G(1)/f_G(1). Isolated vertices do not change these quantities. Write f_j=f_{P_j}, N_j=f_j(1), alpha_j=f'_j(1)/N_j, with f_0=f_1=1, f_2=z, f_j=z(f_{j-2}+f_{j-3}) for j>=3.

The original 2025 restatement (Sui–Li, Conj. 1.2) proposed an incorrect explicit maximizer in the both-odd case; Romman's public November 2026 counterexample resolves that universal claim negatively. The present theorem gives the exact maximum **for every odd excess n-m=2k+1**, including both even n,d, and does not rely on any previously disproved proposed extremizer.

For 1<=i<=m-2 let H_i be P_m with one extra leaf at i; for 2<=j<=m-3 write F_i=f_{H_i}, F_{ij}=f_{H_i-j} (delete just the indicated core vertex; any newly isolated leaf is immaterial). Then

    max_T mu(T) = k + max_{1<=i<=m-2, 2<=j<=m-3}
                        (F_i'(1) + k F_ij'(1))/(F_i(1) + k F_ij(1)).      (1)

For k=0 the irrelevant j can be ignored. A maximizing pair (i,j) gives a maximizing tree: add one leaf at i and k disjoint pendant two-edge arms at j on P_m. This is an exact formula using only O(d^2) explicit path-polynomial pairs and integer arithmetic. It asserts existence of an optimizer of this form, not that every optimizer has this form, nor an explicit closed choice of i,j for every m,k. Together with the opposite-parity theorem (results/opposite-parity-maximum-agent109.md), the maximum value is now given for *all* n>=d+1, d>=5, subject to independent review of both arguments.

The formula can be evaluated without enumerating trees. If L_{a,b} is a path of a+b+1 core vertices with one leaf at the vertex separating its left a and right b vertices, then

    f_{L_{a,b}} = z(f_a f_b + f_{a-1}f_b + f_a f_{b-1}),                 (2)

omitting a negative-index term. This conditions on the edge covering the vertex incident to the leaf. F_i is (2) with a=i,b=m-1-i. F_ij is the product of the two fragment polynomials: for i=j, f_j f_{m-1-j}; for i<j, f_{L_{i,j-1-i}} f_{m-1-j}; for i>j, f_j f_{L_{i-j-1,m-1-i}}. Each pair (value, derivative) is evaluated with product rule and precomputed f_j pairs. For example for m=30, k=1, the maximum occurs at (i,j)=(2,27), up to reflection; for m=30, k=2, (i,j)=(3,2) up to reflection. The formula automatically includes all short-diameter and order exceptions.

## 1. Facts inherited from the opposite-parity proof

We cite precise results of the same-agent complete manuscript, Git blob 8bf95fc9ebbb09a2c865ac421e954247600f250f, and its exact certificate a59612a3055f0dc4efc044562f7f258ffd8116ab, in the same dossier. These remain author-level, so this extension is conditional on their correct derivations. The path joining inequality alpha_{a+b+1}>=alpha_a+alpha_b, monotonicity of alpha_j, and alpha_a+alpha_b<=1+alpha_{a+b-2} for a,b>=2 were proved for all indices, with rational certificates (also path finite signs checked in Lean).

We use the endpoint-state identities for a caterpillar (a path core with leaves attached to core vertices, allowing leaves at endpoints). For a rooted core endpoint, let G=A+B be the full matching polynomial, A for root unmatched and B for root covered; C is the polynomial after deleting the root (its pendant leaves become isolated). If a new endpoint with l leaves is appended, then

    C_new=G,
    A_new=B, B_new=z C              if l=0,
    A_new=0, B_new=z(l G+C)         if l>=1.

For nonempty G,C, put mu(G)=G'(1)/G(1) and similarly. The previous proof established 0<=delta=mu(G)-mu(C)<=1, and if B nonzero, mu(G)<=mu(B)<=mu(C)+1, by induction with these identities. Also C(1)<=G(1): extend each maximal matching after deleting a root by matching the root to one canonical uncovered neighbor, if one exists, otherwise leave it unmatched. Removing the newly selected edge recovers the original. This applies when isolated former leaves are retained after root deletion. Inserting a core vertex between two fragments cannot decrease the sum of their means: condition on its covering edge, if any, and use the endpoint inequalities. This holds for a forest of fragments and also when the inserted vertex carries leaves.

Let rho be the positive root of rho^3-rho-1=0 and ell=(rho+1)/(2rho+3). For a path with m core vertices and g extra leaves at internal core sites (multiplicities allowed), write R_g=mu(H)-m ell-g/2. For g>=1, let t be the number of occupied sites. From the previous manuscript's transfer proof,

    R_g <= -134/1000 - (77/1000)(t-1)
                      - (1/3-17/100)(g-t).                            (3)

This follows from right score <=-145/1000, middle score <=-77/1000 for previous multiplicity 1, left <=11/1000, extra-leaf penalty >=1/3, and cost <=17/100 for each transition or final extension after a multiply occupied site. A positive gap between consecutive singleton sites improves the middle bound to -140/1000; two consecutive zero-gap transitions at singleton sites have combined score <=1/2-2ell. These bounds are uniform in the core gap lengths, and the previous exact rational certificate verifies them, including infinite tails. They apply also for g=1,2 by the same transfer proof, not requiring g>=3.

## 2. Two new endpoint observations

For any rooted caterpillar whose sites carry at most one extra leaf, q=C(1)/G(1)>=1/2. Indeed at an occupied root (one leaf) the formula is C_new=G_old, G_new=z(G_old+C_old), so q_new>=1/2. At a bare root with a nonempty child core it is q_new=G_old(1)/(B_old(1)+C_old(1))>=1/2. A single bare vertex has q=1; a single occupied vertex has q=1. In these arguments C<=G by the injection and B<=G by definition.

For any rooted caterpillar, whenever B nonzero,

    0 <= mu(B)-mu(G) <= 1/2.                                           (4)

At an occupied endpoint B=G, so immediate. At a bare endpoint with a child, set p=B_old(1)/(B_old(1)+C_old(1)). When B_old=0, mu(B_new)=mu(G_new). Otherwise the increment in (4) is

    p (1 - (mu(B_old)-mu(C_old))).

If the child root has no leaves then B_old(1)<=C_old(1) from the identities (single bare vertex B=0), so p<=1/2 and the increment <=1/2. If the child root carries l>=1 leaves then B_old=G_old and delta_old>=l/(l+1)>=1/2, by the occupied-root formula and C_child<=G_child. Thus the increment again <=1/2.

Consequently inserting any core vertex into a caterpillar forest between two fragments, with any prescribed extra leaves there, increases the sum of means by **at most 1**, as well as by at least 0. For the upper bound, if the new vertex is uncovered, both neighboring roots must be covered, and (4) bounds their total increment by 1. If covered by a leaf, increment is 1. If covered by an edge into a neighboring fragment, increment is 1-delta for that fragment, hence <=1. Missing sides simply disappear from these statements. Averaging proves

    mu(H_i)-1 <= mu(H_i-j) <= mu(H_i).                                 (5)

The same proof with any leaves per site works. Count injection gives F_ij(1)<=F_i(1).

Finally, if j!=i, conditioning on a covering edge at bare core vertex j gives polynomial

    K=z(C_L G_R+G_L C_R),

where the two fragments are rooted at the adjoining endpoints, and F_ij=G_L G_R. If j is an eligible arm site, both fragments nonempty; since H_i has only one leaf, q_L,q_R>=1/2, hence K(1)>=F_ij(1). Also mu(z^{-1}K)<=mu(F_ij) by the delta inequality. At j=i, coverage automatic; the analogous comparison follows from (5). We will use the count and mean comparisons jointly, rather than assuming pointwise monotonicity of matching sizes.

## 3. Uniform new path estimates and comparison certificate

Here are all new scalar estimates needed.

(i) alpha_m < m ell for m>=6.

(ii) For g>=3 odd, a path of any m>=6 with g extra leaves at internal sites satisfies R_g < -1/2.

(iii) Define D_m=max_{i,j} mu(F_ij). Then

    D_8=10/3; D_m=1+alpha_{m-2} for m!=8,    D_m > m ell.              (6)

For m!=8 the pair (i,j)=(3,2) attains D_m and mu(F_3)>=D_m. For m=8 the pair (5,2) attains D_8 and mu(F_5)>=D_8.

(iv) For i in the eligible arm-site range [2,m-3] with mu(F_i)>D_m, there is some eligible j such that

    f_m(1)>=F_ij(1), and
    f_m'(1)-D_m f_m(1) <= F_ij'(1)-D_m F_ij(1).                        (7)

In fact, reflect the path to arrange i<=(m-1)/2; take j=m-3. For the only failing finite comparison cases, (m,i)=(8,3),(9,4), the hypothesis mu(F_i)>D_m is false.

Proof of (ii): for g>=7, (3) and 1/3-17/100>77/1000 give R_g<=-.134-.077(g-1)<-.5. For g=5 with a repeated leaf site, (3) gives R_g<=-.134-3*.077-(1/3-.17)<-.5. If five singleton sites have any positive gap, R_g<=-.134-3*.077-.140<-.5. Otherwise use two pairs of consecutive zero-gap transitions to get R_g<=-.134+2*(.5-2ell)<-.5. For g=3 the new exact check below directly proves mu(H)-m ell<1, i.e. R_3<-.5, for every core length and placement.

Proof of (iii): deleting j leaves two core fragments of lengths a,b>=2, a+b=m-1. If i=j, both ordinary, the path inequality gives mean <=1+alpha_{m-3}<=1+alpha_{m-2}. If the leaf is at a fragment endpoint, that fragment is a path with one extra vertex, and the same inequality gives <=1+alpha_{m-2}. A new all-length check proves that a single internal leaf on a path of s core vertices gives mean <alpha_{s+1}, *except* s=5 with leaf at its middle, when the mean is 7/3>alpha_6. In that exceptional fragment, if the other length is b>=3, the checked inequality alpha_{b+4}-alpha_b>=4/3 yields 7/3+alpha_b<=1+alpha_{m-2}. If b=2, m=8 and the mean is 10/3; ordinary bound 1+alpha_6=13/4 is smaller. Formula (2) or the path fragment identities give the claimed achieving pairs. The inequalities D_m>m ell and mu(F_i)>=D_m for the achieving pair are checked directly.

For (iv) with the reflected i, set a=i, b=m-4-i, so a>=2,b>=0,a<=b+3. Then F_{i,m-3}=z f_{L_{a,b}}. Apply (2), with core reference m=a+b+4, and compare its normalized count and weighted derivative with f_m at D_m. The finite and infinite sign check gives (7), with the two inactive exceptions specified above. Since f_m(1)>=F_ij(1), (7) remains true with any threshold x>=D_m replacing D_m.

### Reproducible certificate details

The exact certificate is sims/same-parity-maximum109.py, which uses only integer arithmetic and fractions, with interval endpoints integer multiples of 10^-12 and *outward* rounding at every product and reciprocal. It is not a floating-point experiment. Its path estimates reuse the explicit Binet bounds already proved in the opposite-parity manuscript: writing a_j=N_j/rho^j and b_j=alpha_j-j ell, with c=rho^2(rho+1)/(2rho+3) and gamma=2ell+rho ell/(rho+1)-1-2rho ell/(2rho+3),

    |a_j/c-1| <= 4(2/3)^j,
    |b_j-gamma| <= 4(2/3)^j(7+2j)/(1-4(2/3)^j)

for j>=30. The second right-hand side decreases there. The exact cubic bracket is 132471795/10^8 < rho < 132471796/10^8; its signs and rho^3>9/4 are checked. Small path indices use exact N_j, f'_j(1) recurrence; large ones use the indicated intervals. Every symbolic gap cutoff is chosen so that the smallest shifted index is >=30, and no dependent tail values are assumed independent in a direction that would narrow intervals.

For g=3, use the three ordered multiplicity compositions (3), (2,1)/(1,2), (1,1,1), and all positive exterior gaps L,R and nonnegative intervening gaps. Each gap is either a specific integer <=31 or the symbolic interval >=32. At a leaf site with B=Caterpillar covered-root polynomial (all matchings are covered) and C=root-deleted polynomial, a gap of r plain vertices has G_0=B, G_-1=C and G_r=f_r B+z f_{r-1} C for r>=1. Appending a new occupied site of multiplicity l gives B_new=z(l G_r+G_{r-1}), C_new=G_r. The right initialization is z(l f_R+f_{R-1}), C=f_R, and the left finish is G_L. Normalize each polynomial pair to (f(1)/rho^s,(f'(1)-s ell f(1))/rho^s), with s the core length (B,C share the same reference even when C has fewer vertices). Pair multiplication is the product rule; changing the core reference by j and exponent by z0 gives (a,b) -> rho^{-j}(a,b+(z0-j ell)a). This proves the normalized linear gap and middle matrices in the script. It checks normalized derivative minus count <0 using all four endpoint products for each multiplication, covering **1,183,744** boxes. The maximum upper sign bound is -145791945322838856726731 / 10^24 <0. The comparison checks cover 961 single-leaf length boxes, the exceptional length-five gap, the path and comparator margins, and 554 weighted-deletion boxes. These checks cover unbounded lengths by Binet intervals, not a finite-length extrapolation. Python exact pass recorded locally; no new Lean formalization asserted.

## 4. Branch-state partition: eliminate at least three odd components

Fix an arbitrary diametral path P_m. Its off-path components are rooted at their unique vertex adjacent to the path; each attaches at a core site. Any component of size >=2 has depth >=2 from its attachment site, so its site is in J=[2,m-3]. Otherwise a path longer than d would exist. Let o be the number of odd components. Since the total off-path size is 2k+1, o is odd and >=1. Write s_h=floor(|component h|/2); sum_h s_h=k-(o-1)/2.

As proved in the opposite-parity manuscript, an odd rooted component U with root u has a special paired state if U-u admits a perfect matching. This perfect matching is unique in a forest. Selecting it and either leaving u unmatched or adding the boundary edge exactly simulates one extra leaf at the attachment site, with s_h fixed internal edges. In all other states, internal edges plus any selected boundary edge number at most s_h; and if root uncovered with boundary edge unselected, the number is at most s_h-1. Even components always satisfy these same two bounds. The odd bounds follow because equality with an unmatched root, or equality s_h+1 with a selected boundary edge, would make U-u perfect. The even bounds follow from parity.

Partition maximal matchings by the set of paired odd components, and fix all internal/boundary edges of every other component. Let g be the number of paired components, so 0<=g<=o. Delete from the core the sites already matched by fixed boundary edges. Each remaining paired root acts as one effective leaf (if its core site was deleted it is isolated). The fixed edge count is sum s_h-D for some D>=0; every bare remaining site forced covered by an uncovered unpaired root consumes at least one deficit token, and distinct sites consume distinct tokens. Condition on the distinct matching edges that cover the forced sites; there are at most D. They are core edges, because a site with an effective leaf is automatically covered and need not be included. Delete their endpoints. The residual is a caterpillar forest with no constraints, and the fixed count plus conditioned count is <=sum s_h. Restore all deleted core sites and effective leaves. The monotone insertion inequality proves that the mean of this class is at most

    k-(o-1)/2 + mu(P_m with g effective leaves).

If o>=3 this is <k+m ell: for g=0 use (i); for g>=1 with g<o use (3), which is negative, together with (g-o+1)/2<=0. For g=o>=3 (odd) use (ii), so (g-o+1)/2+R_g<0. Hence no maximizing tree has three or more odd components, since an achieving pair from (iii) gives an explicit tree with mean >=k+D_m>k+m ell.

## 5. Exactly one odd component: a weighted-deficit proof

Now o=1, so sum s_h=k. Let the odd component attach at i. If it has no paired state, the preceding branch partition with g=0 gives mean <=k+alpha_m<k+D_m, strictly below our explicit competitor. If it has a paired state, we will compare with H_i.

Let x denote the maximum of the rational quotients in (1). For each i,j the tree with k arms at j and a leaf at i has polynomial z^k(F_i+k F_ij): every arm contributes one edge (either its internal edge or, for at most one arm, its boundary edge). With no boundary selection the residual is H_i, and with one selection it is H_i-j, all independent. This also establishes diameter d and order n for the competitor, since j in J, i internal. In particular x>=D_m by (iii). Put the linear functional on a nonzero polynomial P

    Q_x(P)=P'(1)-x P(1).

When accounting for a fixed total of k matching edges we apply it to the residual polynomial after removing those k powers of z, allowing a Laurent polynomial if needed. If a family has count >= that of a comparator with mean <=x, and mean <= the comparator mean, its Q_x is <= the comparator's Q_x.

### 5.1 All non-high classes have nonpositive weighted deficit

Every unpaired class of the odd component has mean <=k+alpha_m by the g=0 argument, hence negative contribution after subtracting k+x.

In a paired class the core is H_i. Let S be sites already removed by fixed boundary edges, D the deficit of unpaired branches (the even components), and E the disjoint covering edges chosen to meet forced constraints at bare sites, as above. If S nonempty, restore everything except one site j of S (eligible, since from an even component), obtaining H_i-j. The fixed count after conditioning <=k, so class mean <=k+D_m. If S empty and D>0 with E nonempty, keep just one forced site j of one such edge deleted, restore all other vertices and leaves, and again use H_i-j. A forced site is eligible because it comes from an even component. If S=E empty and D>0 then class mean <=k-1+mu(F_i)<=k+D_m by (5). Thus all these classes have nonpositive Q_x.

The only remaining high class is S empty and D=0 with the odd component paired. It exists precisely if all even components admit perfect matchings. Each such perfect matching is unique, so the high class is exactly z^k F_i. If some even component lacks a perfect matching, or if mu(F_i)<=D_m, all classes are already bounded by k+x; no further argument is necessary.

### 5.2 Charge the high class by k specific disjoint low families

Assume all even components have perfect matchings and mu(F_i)>D_m. Set Q_* = max_{j in J} Q_x(F_ij)<=0.

For an even component U of size 2s attached at j, take all other even components perfectly matched and the odd component paired. There are at least s disjoint non-high families with weighted deficit <=Q_x(F_ij), as follows.

* One boundary-selected family: remove the root and choose the matching obtained by dropping its incident perfect edge. It has s-1 internal edges, is maximal (only one vertex unmatched), and selecting the boundary gives s total. The residual core is precisely H_i-j. This family contributes Q_x(F_ij).
* For each of the s-1 nonperfect edges e inside U, replace the two incident perfect edges by e. The resulting s-1-edge matching is maximal: the two exposed endpoints cannot be adjacent in a tree, because that would make a cycle with the perfect edges and e. Distinct e give distinct matchings. No boundary edge is selected, and the deficit is one. If root covered, or if j=i, the residual is H_i and (5) plus count injection imply Q_x(z^-1 F_i)<=Q_x(F_ij). If root uncovered and j!=i, the bare site j must be covered; the residual K is the covered-root polynomial of section 2. There we proved K(1)>=F_ij(1), mu(z^-1 K)<=mu(F_ij), giving Q_x(z^-1 K)<=Q_x(F_ij).

All families are disjoint, including across choices of the even component, since all other even components use their unique perfect matchings and the odd component is paired.

For the odd component U of size 2s+1 with root-deleted perfect matching P, take all even components perfectly matched. We require s further disjoint low families (none if s=0). There are exactly s edges of U outside P. For each such edge e incident to the root, replace the incident perfect edge at its other endpoint by e; this yields a root-covered maximal s-edge matching, with one unmatched vertex. For each e not incident to the root, replace its two incident perfect edges by e, leaving root and two exposed vertices, the latter nonadjacent. If the root is adjacent to either exposed vertex, add a canonical such edge, obtaining a root-covered maximal s-edge matching. Otherwise the s-1-edge matching is maximal with root uncovered. Distinct e give distinct matchings: each non-root e is the only non-root nonperfect edge present, and root-incident swaps have exactly one nonperfect root edge. These are all unpaired states, and no boundary edge is selected.

If root covered, the residual is just P_m with no added effective leaf and no forced site; fixed count k. Its weighted contribution Q_x(f_m) is <=Q_* by (7), since x>=D_m and mu(F_i)>D_m. The hypotheses of (7) apply: if s>=1, the attachment i is eligible. If root uncovered, fixed count k-1 and the core is P_m with i forced covered. Section 2's count/mean comparison for the covered polynomial on this plain core gives Q_x(z^-1 K)<=Q_x(f_i f_{m-1-i})=Q_x(F_ii)<=Q_* (the deleted effective leaf would be isolated). This is a disjoint unpaired family and hence does not intersect the previous charges.

These charges total exactly sum_h s_h=k families, each of Q_x at most Q_*. All other low classes contribute <=0 by 5.1, so the weighted deficit over all matchings, after subtracting k matching edges, is at most

    Q_x(F_i) + k Q_* <= 0.

The last inequality is the very definition of x as the maximum quotient of F_i+k F_ij: choose a j attaining Q_*. Therefore mu(T)<=k+x. The explicit competitor attains equality by choosing a maximizing pair. This proves (1) for every k>=1. For k=0 every tree of order d+2 has exactly one leaf off a diameter path, so (1) holds trivially.

## 6. Status and scope

This proves an exact maximum-value formula and explicit optimizer construction for all odd excess, not a conjectured asymptotic formula or bounded-diameter census. The even-excess proof and this one together give an all-order extremal maximum theorem. It does not claim uniqueness in the odd-excess case or a simplified closed choice of the maximizing pair. In particular the previously false both-odd assertion stays false. The author-level scope is a corrected extremal-value theorem, not a new original question count. Independent review should check the weighted low-family disjointness and count/mean comparisons, and reproduce both rational certificates. The only inherited substantive dependencies are the path inequalities, endpoint identities and transfer bounds from the exact pinned opposite-parity manuscript. No subagent or external verifier was invoked by the author. External mathematical review, novelty assessment and full Lean formalization remain outstanding.
