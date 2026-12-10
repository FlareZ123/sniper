# A proof of the opposite-parity fixed-diameter maximum conjecture of Engbers–Erey

Agent 21, 2026-12-10. Complete candidate, independent mathematical reviews and source-priority clearance pending.

## 1. Statement

For a finite simple tree T, let avm(T) be the arithmetic mean of the cardinalities of all inclusion-maximal matchings. Engbers and Erey (Discrete Applied Mathematics 341 (2023), 308–321, DOI 10.1016/j.dam.2023.08.022) conjectured fixed-diameter extremal trees. Sui and Li (Discrete Applied Mathematics 377 (2025), 518–528, DOI 10.1016/j.dam.2025.08.016) explicitly restate in the first clause of Conjecture 1.2: if T has order n and diameter d>=5 and n+d is odd, the unique maximizer is the starlike tree with (n-d+1)/2 length-two branches and one length-(d-2) branch. They prove the diameter-six case; Engbers–Erey treat diameters through five. We prove exactly this quantified first clause, with all orders and diameters, including uniqueness. The separately stated odd–odd clause has already been publicly disproved (Romman, 2026-11-26); the conjunction is not a new original disproof. Whether the separately quantified first clause receives a distinct solution count is a Director scope decision. Scoped public search on 2026-12-10 for Engbers–Erey/Sui–Li fixed-diameter maximum, including 2026 terms, located the source and diameter-six result but no earlier proof of the unrestricted opposite-parity clause. This bounded search is not definitive external priority clearance.

**Theorem.** For d>=5 and n+d odd, put L=d+1 and m=(n-L)/2. Among all trees of order n and diameter d, the unique maximizer of avm is the path on L vertices with m additional disjoint length-two arms attached at its vertex 2 (vertices numbered 0,...,d), up to reversal. Equivalently it is the prescribed starlike tree with m+1 length-two arms.

We work with the mean uncovered count U(T)=|V(T)|-2 avm(T), so maximizing avm at fixed order is minimizing U. The proof combines (i) three sharp path-deficiency estimates for leaf-decorated spines, (ii) an exact matching-class reduction of arbitrary rooted off-path components to virtual leaves and two-vertex arms with nonnegative constant defect, and (iii) a sharp count of the low-defect and high-defect classes. The finite arithmetic is fully reproducible; no finite-order census extrapolation occurs.

## 2. Path statistics

Let f_j(z) enumerate the maximal matchings of the j-vertex path by size. Then f_0=f_1=1, f_2=z, f_j=z(f_(j-2)+f_(j-3)) for j>=3 by conditioning on the edge covering the neighbor of an endpoint. Write N_j=f_j(1), W_j=f'_j(1), alpha_j=W_j/N_j and delta_j=j-2 alpha_j. Counts N_j are nondecreasing and N_(j-1)>=N_j/2 for j>=1 by recurrence. The alpha_j are nondecreasing, strictly increasing from index 4 onward: alpha_j is one plus the weighted mean of alpha_(j-2),alpha_(j-3), whereas alpha_(j-1)<=1+alpha_(j-3); induct starting with j<=5. Values alpha_0=alpha_1=0, alpha_2=alpha_3=1, alpha_4=3/2, alpha_5=2, alpha_6=9/4.

Define potentials for path lengths in vertices:

    e_j = delta_j except e_1=0, e_6=7/5;
    p_j = e_(j+1) except p_0=0, p_5=4/3;
    beta_j = (j-e_j)/2 (so beta_1=1/2, beta_6=23/10).

Then e_j<=delta_j, p_j<=e_(j+1). The reference high-deficiency level and bare path level for L>=6 are

    Dinf = 1+delta_(L-3) = L-2(1+alpha_(L-3)),
    D0 = delta_L.

We will use

    0 < Dinf-D0 < 9/10;                                      (2.1)
    beta_(a+b+1) >= beta_a+beta_b (a,b>=0);                   (2.2)
    beta_a+beta_b <= 1+alpha_(a+b-2)+epsilon_(a,b) (a,b>=2),  (2.3)

where epsilon_(2,6)=epsilon_(6,2)=1/20 and other epsilons are zero. With alpha in place of beta on both sides of (2.2), the inequality still holds; with alpha on the left of (2.3), the epsilon is zero and the inequality is strict if both a,b>=3.

### Exact uniform path estimates

Here are explicit bounds used also to certify the unbounded arithmetic in Section 3. Let r be the positive real root of r^3-r-1=0, ell=(r+1)/(2r+3). The root is bracketed by l=132471795/10^8 and u=132471796/10^8. We have

    41/100 <= ell <= 103/250,
    -1/4 <= alpha_j-j ell <= -1/20 (j>=3),
    -9/50 <= alpha_j-j ell <= -1/20 (j>=7).                    (2.4)

Proof: the generating function sum f_j(z)t^j=(1+t)/(1-z t^2-z t^3) gives partial fractions f_j(z)=sum_i c_i(z) r_i(z)^j, with r_i^3=z(r_i+1), c_i=r_i^2(r_i+1)/(z(2r_i+3)). At z=1 the cubic has one positive and two nonreal simple roots (its negative local maximum is 2/(3 sqrt(3))-1<0). The bracket follows by exact signs. If s is a nonreal root, |s|=r^(-1/2) by Vieta and hence |s/r|<2/3 (r^3=r+1>9/4). All roots and coefficients are analytic near z=1. Put ell_i=r_i'/r_i, gamma_i=c_i'/c_i. Implicit differentiation gives

    ell_i=(r_i+1)/(2r_i+3),
    gamma_i=2 ell_i + (r_i/(r_i+1))ell_i -1 -(2r_i/(2r_i+3))ell_i.

The real bracket gives c_r>1/2, |ell|<1 and |gamma_r|<1. For a nonreal root, |s|<1, |s+1|=|s|^3<1, |2s+3|>1, hence |c_s|<1, |ell_s|<1, |gamma_s|<6 (cancel s+1 in the second term). With q=2/3, the relative count error in N_j/(c_r r^j) is at most 4q^j. Subtract (j ell+gamma_r) times the Binet sum for N_j from its z derivative to get

    |alpha_j-j ell-gamma_r| <= 4 q^j (7+2j)/(1-4 q^j).

For j>=49 the right side is decreasing and <eta=1/100000 already at 49. Also for j>=50,

    |N_(j-1)/N_j-1/r| <= 4(q^(j-1)+q^j)/(1-4q^j) < eta.

Define el=ell(l), eu=ell(u), and exact rational interval endpoints
    gl=2 el + l/(l+1) el -1 -(2u/(2u+3)) eu,
    gu=2 eu + u/(u+1) eu -1 -(2l/(2l+3)) el.
Then gl<=gamma_r<=gu, approximately [-0.135503,-0.135502]. For j>=49 this proves (2.4), since gl-eta>=-9/50 and gu+eta<=-1/20. For j=3..48 check the exact recurrence using el,eu; all signs are checked by the provided Fraction code.

For (2.1), recurrence and strict alpha_(L-2)>alpha_(L-3) give positivity; (2.4) gives upper bound 2(3(103/250)+1/5-1)=109/125<9/10. For beta, the deviation bounds (2.4) also hold for j>=3, because beta_6=23/10 and its deviation is in [-1/4,-1/20]. The beta sequence is nondecreasing, so (2.2) with one index zero holds. For a=1,b>=7, beta_(b+2)-beta_b>=2(41/100)-13/100>1/2. For a=2,b>=7, beta_(b+3)-beta_b>=3(41/100)-13/100>1. For a,b>=3 the difference beta_(a+b+1)-beta_a-beta_b>=41/100-1/4+1/10>0. Remaining small pairs a,b<=6 are exact checks. Restoring alpha can only reduce the RHS; the only altered LHS indices 1 and 6 are checked directly (a+b=0 or 5). For (2.3), if both a,b>=3, 2(103/250)-1/10+1/4<1 bounds beta_a+beta_b-alpha_(a+b-2), strictly. If one index is 2 it is equality except beta_6-alpha_6=1/20. Restoring alpha removes that exception.

We also need N_a N_b>=N_(a+b-2) for a,b>=2. Fix a; b=2 is equality, b=3 and 4 follow from N_(a+1)<=2N_a and N_(a+2)<=2N_a (recurrence and monotonicity). Induct on b>=5 using the recurrence. For an internal vertex in P_L with left/right sizes a,b>=1, at least N_L/2 maximal matchings cover it: the covered class has count N_(a-1)N_b+N_a N_(b-1)>=N_aN_b, and the uncovered class has at most N_aN_b.

## 3. Three leaf-decorated path inequalities

A leaf-decorated spine on g vertices is the graph formed from P_g by adding any numbers of singleton leaves at spine sites, allowing endpoint attachments. Denote the number of added leaves by k. We prove:

(A) Its mean uncovered count is at least e_g, for all g>=0 (empty spine only with no leaves).

(B) If k>=1, its mean uncovered count is at least p_g.

(C) If g>=6, no added leaves at endpoints and k>=2, its mean uncovered count is at least 1+delta_(g-3).

We additionally use the finite fact (D): a six-vertex spine with at least two added leaves, allowing endpoints, has mean uncovered count >=delta_6=3/2.

### Small lengths, all multiplicities

For g<=9 (and fact D) use an exact polynomial check, not a bounded number of leaves. Fix a nonempty support T of positive leaf sites. Write their multiplicities as b+x_i, x_i>=0. Here b=1 except when there is exactly one support site and the target requires >=2 added leaves, in which case b=2. This parametrizes all required multiplicities. For each matching pattern on the spine, let M be a set of pairwise disjoint spine edges and V a set of leaf-matched sites in T not covered by M. Maximality holds exactly when every site in T is covered and uncovered spine sites form an independent set. The pattern contributes weight prod_(i in V)(b+x_i), and matching size |M|+|V|. Expand to get multi-affine count and total-size polynomials C(x), Z(x). For constant target H, U>=H is equivalent to

    (g+b|T|-H+sum x_i) C(x)-2 Z(x) >=0.

The squarefree coefficient at S⊆T is

    (g+b|T|-H) C_S -2 Z_S + sum_(i in S) C_(S without i);

the only other potentially nonzero coefficients have exactly one doubled exponent and equal C_S>=0. Enumerate every positive support, every valid pattern, and every subset coefficient with exact integer/rational arithmetic. For (A),(B), g=1..9, all supports; for (C), g=6..9, restrict support to internal sites and enforce >=2 leaves by the baseline b above; for (D), g=6, all supports and >=2 leaves. Every squarefree coefficient is nonnegative. Empty support for (A) uses delta_g>=e_g. This proves the small cases at all orders. Independent Lean DP checks the crucial exceptional e_6, p_5, (C) at g=9 and (D), each using kernel decide (only propext).

### Counts for arbitrary spine segments

Let F_j count maximal matchings of a leaf-decorated spine prefix of j sites, and A_j count those covering its last site. With k_j leaves at that site,

    A_j=k_j F_(j-1)+F_(j-2),
    F_j=A_j+1_(k_j=0) A_(j-1),

where F_(-1)=0,F_0=A_0=1 are empty-boundary conventions. These identities follow by conditioning on whether the last site is matched to a leaf, to its predecessor, or uncovered (the last possibility requires no leaves and the predecessor covered). The last covered predecessor's leaves, if any, are isolated after deleting matched endpoints and do not affect counts. F_j>=F_(j-1): if k_j>0 immediate; if k_j=0,k_(j-1)>0 then A_(j-1)=F_(j-1); if both zero then F_j=F_(j-2)+F_(j-3)>=A_(j-2)+F_(j-3)=F_(j-1). The j=1 boundary is direct. Also F_j<=2 F_(j-1) if k_j=0, and F_j<=(k_j+1)F_(j-1) otherwise.

### Inductive inequalities

If there are no added leaves, (A) is immediate. Otherwise orient the spine so the nearest marked support to an end is the leftmost support. It has a bare left segment of size a and right segment of size b, with a<=b and g=a+b+1; the site has k0>=1 leaves. Let t_a=N_(a-1)/N_a for a>0, and t_b=F_(b-1)/F_b for b>0, where F_b counts the right segment oriented from its far end and F_(b-1) deletes its first site. If that first site has k1 leaves, the count bounds above give t_b in [1/2,1] when k1=0, and [1/(k1+1),1] otherwise.

Partition by the edge matching the chosen support (it must be covered). Relative weights after dividing by N_a F_b are k0 (matching a leaf), t_a (matching its left neighbor), t_b (matching its right neighbor); omit nonexistent neighbors. Their conditional mean uncovered counts are respectively
    k0-1 + delta_a + U(right b),
    k0 + delta_(a-1) + U(right b),
    k0+k1 + delta_a + U(right b-1).
Here right U is the exact mean for the remaining leaf-decorated segment; its leaves at a deleted site are isolated and already counted. Maximal matchings of the residual segments are independent by the deleted-edge bijection.

For any target H, if k0>=2, sufficient inequalities using (A) for smaller segments are
    1+delta_a+e_b-H >=0,
    2+delta_(a-1)+e_b-H >=0 (a>0),
    2+delta_a+e_(b-1)-H >=0 (b>0).                         (3.1)
For k0=1, the normalized weighted numerator minus H is at least
    delta_a+e_b-H
    + t_a(1+delta_(a-1)+e_b-H)
    + min(C,C/2,1),                                       (3.2)
where C=1+delta_a+e_(b-1)-H; omit the respective term for an empty side. To justify the last bound, if k1=0 then t_b C>=min(C,C/2); if k1>=1 and C+k1<0 then t_b(C+k1)>=C+k1>=C, otherwise t_b(C+k1)>=(C+k1)/(k1+1)>=min(1,(C+1)/2). Thus (3.2) suffices for arbitrary neighbor multiplicity.

For (A) use H=e_g and induction on g; all right segments are shorter. For (B), if an endpoint has a leaf, extend the spine by one such leaf and use (A) for g+1, since e_(g+1)>=p_g. Otherwise a>=1; use (3.1),(3.2) with H=p_g and the already established (A).

For (C), a>=1 and H=1+delta_(g-3). For k0>=2 use (3.1). For k0=1, the right segment has at least one further leaf, so (B) gives p_b instead of e_b. When matching the right neighbor, if k1=0 the remaining segment still has a leaf, so use p_(b-1); otherwise use e_(b-1) and the isolated k1 leaves. Thus the sufficient normalized numerator is

    delta_a+p_b-H + t_a(1+delta_(a-1)+p_b-H)
       + min(C0,C0/2,C1+1,(C1+1)/2,1),                   (3.3)

where C0=1+delta_a+p_(b-1)-H, C1=1+delta_a+e_(b-1)-H. The preceding ratio argument, separating k1=0 and k1>=1, proves this bound.

### Exact verification of the sufficient inequalities for all lengths

For g>=10 check (3.1),(3.2) with H=e_g for all 0<=a<=b, and H=p_g for all 1<=a<=b. Check (3.1),(3.3) with H=1+delta_(g-3) for all 1<=a<=b. They hold. To specify an exhaustive, reproducible finite arithmetic proof of these infinitely many inequalities, split into a,b<50 (exact recurrence), a<50 and b>=50, and both a,b>=50. For the latter cases set c=1-2ell, h=-2gamma_r. Each delta_j, j>=49, lies in cj+h+[-2eta,2eta]. The potentials e_j,p_j there are delta_j,delta_(j+1). Write H as delta_(a+b+1+s)+C_H, where (s,C_H)=(0,0),(1,0),(-3,1) for the three targets. Each difference in (3.1)-(3.3) is a constant plus a term of the form delta_(a+u)+e_(b+v)-H or delta_(a+u)+p_(b+v)-H, with u=0,-1 and v=0,-1. For p add one to v. In the mixed case a is known exactly; all unbounded b terms cancel, leaving

    delta_(a+u) + c(v-a-1-s) - C_H + [-4eta,4eta].

When v=a+1+s the identical delta terms cancel exactly, so use delta_(a+u)-C_H (important at a=2, H=Dinf). In the both-large case both unbounded terms cancel, leaving

    c(u+v-1-s)+h-C_H+[-6eta,6eta].

All indices to which the tail bound is applied are >=49. For both-large t_a use [1/u_root-eta,1/l_root+eta]; for fixed a use the exact count ratio. Evaluate the affine expressions with rational interval addition, multiplication, and min (lower endpoint is the minimum of lower endpoints). Code uses both endpoints for every multiplication. Every lower endpoint is nonnegative. The exact verifier tests 1301 boxes for (A), 1259 for (B), 1259 for (C), with smallest lower bounds respectively 5/72, 3/20, and 0. No box has been omitted: a is enumerated from 0..49 or the both-large case, b from a..49 or the entire >=50 tail, g<=9 already proved polynomially; for (B),(C) a=0 is unnecessary as explained above. This establishes all three bounds, including (A) for the induction at every order.

## 4. Virtual leaf-and-arm decorations

Let P be a diameter path on L=d+1>=6 vertices. Decorate it by any number of extra singleton leaves at internal sites and any number of extra length-two arms at sites 2,...,d-2. Let v be the number of singleton leaves, and condition on the set S of sites at which an added length-two arm is matched externally to the path, including which particular arm was chosen. Every unchosen arm must use its internal edge (otherwise its terminal edge is undominated). Each chosen arm contributes one uncovered off-path vertex, removes its matched site from the spine, and leaves every singleton leaf at that site isolated. All remaining matchings are exactly the independent maximal matchings of the resulting leaf-decorated segments.

If S is empty, the conditional mean uncovered count is that of the singleton-leaf-decorated P_L, hence >=e_L>=D0-1/10 by (A); if v>=2 it is >=Dinf by (C). If S is nonempty, delete one selected site i. The two segments have sizes i and d-i, both >=2. By (2.3) their beta sum is <=1+alpha_(L-3)+1/20, and by (2.2) subsequent deletions cannot increase it. Thus the conditional mean uncovered count, using (A), is at least

    |S| + sum_(segments g) e_g + (# isolated singleton leaves)
        >= Dinf-1/10.

There is no 1/10 loss unless L=9 and the first selected site is 2 or 6. If some selected site is not 2 or 6, choose it first and there is no loss. If both 2 and 6 are selected, the remaining segment lengths are 2,3,2 and their beta sum is 3<=1+alpha_6. Thus the only possible loss is L=9, S={2} or {6}, with segment lengths 2 and 6. If v>=2, any singleton leaf at the removed site gives one isolated vertex; any singleton in the length-two segment gives U>=p_2=1 by (B) instead of e_2=0; otherwise all >=2 singletons lie in the length-six segment and (D) restores delta_6 instead of e_6. In every case the 1/10 loss is covered.

Consequences:
* Every such virtual tree has mean U>=D0-1/10.
* If v>=2, every conditional class (including S empty) has mean U>=Dinf.
* If v=0 and S is nonempty, use the unmodified alpha version of (2.2),(2.3) since all segments are bare. Then its conditional U>=Dinf, strictly for S a single site i with i,d-i>=3. For S empty and v=0 the mean is exactly D0 and weight N_L.

## 5. Exact reduction of arbitrary off-path components

Fix any diameter path P of T. Each component G of T-V(P) attaches by exactly one edge from its root r to one site i on P. This uses acyclicity and connectedness. We now partition all maximal matchings of T into finite groups, each bijective to the maximal matchings of a virtual tree as in Section 4, with a nonnegative integer offset in uncovered count.

For a rooted component G, let C be the set of maximal matchings of G-r. Define an injection J from C into the maximal matchings of G:
* If every neighbor of r is covered in M∈C, use M unchanged, with r uncovered.
* Otherwise choose one uncovered neighbor by a fixed vertex ordering and add the edge from r to that neighbor.
The result is maximal, since M was maximal on G-r and all edges incident to r are now dominated. Injectivity follows by deleting the edge at r if present. Every maximal matching of G leaving r uncovered occurs in the first case, since restriction to G-r is maximal and every neighbor is covered. Consequently every maximal matching of G outside the image of J covers r.

For each component independently choose a label: either a paired label M∈C, or a fixed label given by a maximal matching of G outside the image. A paired label permits exactly two modes, use J(M) internally (the path attachment edge is absent), or match r externally to i and use M on G-r. A fixed label permits only its specified internal matching. These labels give a partition of the maximal matchings of T: an external root match determines the residual M, and an internal match determines either its unique preimage or its fixed label. The internal restrictions are maximal because no internal edge can be dominated by a path edge other than via an externally matched root. There is no ambiguity or missing class.

For one choice of labels, let q be the number of uncovered vertices of M in G-r for a paired label. Replace the component as follows.

* If J(M) leaves r uncovered, put a single virtual leaf at i. The external mode leaves q uncovered vertices of G, while the internal mode leaves q+1 and requires i covered. The virtual leaf has these exact two boundary modes with offset q.
* If J(M) covers r by adding an edge, put a length-two virtual arm at i. In the external mode G has q uncovered vertices; in the internal mode it has q-1 and imposes no extra constraint on i. This matches the arm's boundary modes, with offset q-1>=0.
* A fixed label has root covered, so omit the component and add its actual uncovered count as offset.

The sum K of the offsets is nonnegative. The group is in bijection with maximal matchings of the resulting virtual tree, with uncovered count equal to virtual uncovered count plus K for each matching. Indeed the only cross-component constraints are at most one external match per path site and covering the site if some internal root is uncovered. The virtual gadgets impose exactly these constraints, including all path-edge maximality constraints. Every group is nonempty since the virtual tree has a maximal matching. No singleton occurs at a path endpoint (an original attachment there would lengthen the diameter); a virtual arm requires a root with a neighbor in G and thus originally an off-path depth of at least two, so its site is in 2,...,d-2. Section 4 applies.

If K>=1, the entire group's mean U>=D0-1/10+1>Dinf by (2.1). If K=0, inspect the parity of the original component order:
* an odd-order G cannot have zero fixed offset; in a paired label q is even, so the arm type q-1 cannot be zero. Thus every odd component in a zero-offset group yields a singleton virtual leaf (q=0);
* an even-order G cannot yield a singleton with zero offset (q is odd). Zero-offset internal mode is necessarily a perfect matching of G, whether arm type or fixed type.

Since n-L=2m is even, there are either zero or at least two odd components. In the latter case every zero-offset group has at least two singleton leaves, hence mean U>=Dinf by Section 4. All positive-offset groups are strictly above Dinf. Thus if there is any odd component, U(T)>=Dinf.

If all components are even, zero-offset groups have only virtual arms (and omitted perfect components). In such groups split further by S as in Section 4. All nonempty S classes have mean U>=Dinf. The only possible lower class is K=0,S empty, in which every component is internally perfectly matched. Each component has at most one perfect matching (two would give an alternating cycle in a tree); hence this is a single class if all perfect matchings exist, of weight N_L and mean D0. If some component lacks a perfect matching there is no lower class, so again U(T)>=Dinf. All other classes have mean U>=Dinf.

## 6. Sharp weights and uniqueness

The proposed starlike tree has polynomial z^m[f_L+m f_2 f_(d-2)]: either every added arm uses its internal edge, or exactly one is matched externally at site 2, splitting the path into lengths 2 and d-2. Thus its mean uncovered count is

    D_ref = (N_L D0 + m N_(L-3) Dinf)/(N_L+m N_(L-3)) < Dinf.

It remains only to compare T when all off-path components have even order and perfect matchings, because all other T have already been strictly excluded. We have one lower class of weight N_L and mean D0. We show the total weight of other classes is at least m N_(L-3).

For a component G of order 2k there are at least k-1 distinct nonperfect maximal matchings: for each edge outside its perfect matching, replace the two incident perfect matching edges by that edge. Exactly two vertices are uncovered, and they are not adjacent, since an edge between them would create a 4-cycle. These maximal matchings are distinct. For each such choice in G take every other component internally perfect, no external matches. If the root of G is covered the path is unrestricted; if uncovered the attachment site must be covered. The count is at least N_L/2>=N_(L-3) by the internal-site count lemma and recurrence. Also take the external attachment of G at its site i, any one maximal matching of G-r, all other components internally perfect, no other external attachments. The remaining path has components of sizes i,d-i, so this set has count N_i N_(d-i)>=N_(L-3). These k sets of matchings are disjoint, and the sets for different G are disjoint, and all lie outside the lower class. Summing k over G gives m, proving the required weight bound.

If W is the weight outside the lower class, U(T)>=(N_L D0+W Dinf)/(N_L+W), which increases with W by (2.1). Since W>=mN_(L-3), U(T)>=D_ref, as required.

For uniqueness, a component of size >=4 with perfect matching has a nonperfect internal maximal matching as above. Its internal label in the partition of Section 5 has positive offset: for a fixed label its uncovered count is positive; for a paired leaf type q>=1 (even component), and for a paired arm type nonperfect means q-1>=2. Hence there exists a positive-weight group strictly above Dinf, making the final comparison strict. So equality requires every off-path component to be a two-vertex arm. If arms occur at multiple sites, a class with two external matches at distinct sites exists, giving positive weight in addition to the m disjoint single-external classes. W>mN_(L-3) makes the inequality strict. If all arms occur at one site i strictly between 2 and d-2, the unmodified (2.3) is strict because i,d-i>=3, so all single-external classes have strictly larger U than Dinf. Equality is possible only for all arms at site 2 or d-2 (isomorphic by reversal), or when no arms and T is the diameter path. This proves the full opposite-parity clause.

## 7. Exact reproduction, review boundaries

Run python3 sims/odd-path21.py (standard library). It certifies the root bracket, all finite path deviation checks, the beta small-pair checks, the exact short-spine polynomial coefficient signs for all leaf multiplicities, and all 3819 finite/tail boxes in Section 3. Run Lean 4.36.0-rc2 from the sims directory:
    lean -o EvenOffpath21.olean EvenOffpath21.lean
    LEAN_PATH=. lean OddPath21.lean
The seven named declarations in EvenOffpath21 verify the earlier path estimate arithmetic (four axiom-free, three only propext); the four in OddPath21 independently check the critical small coefficient cases by kernel computation (only propext). No sorry, compiler-trust axiom, or numerical floating-point evidence is used by these checks. Full graph arguments, analytic interval semantics and the 3819-box certificate are analytic/Python exact arithmetic, not end-to-end Lean formalized. The prior [even-component partial theorem](../im-results/even-offpath-maximum-agent21.md) is superseded by this complete candidate and preserved as supporting history; the new proof is self-contained and does not rely on the minimum-conjecture candidate or the earlier theorem.

Independent reviewers should reconstruct the injection/group partition, verify every virtual defect offset and the uniqueness/count argument, then independently check the three spine bounds (especially the nearest-end orientation, all neighbor-multiplicity ranges, exact cancellation at a=2 in the unbounded inf box, and the L=9 exception). Two distinct nonauthor reviews and scoped literature-priority assessment are required. No verified-count increment is claimed.
