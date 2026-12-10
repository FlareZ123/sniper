# The opposite-parity maximum conjecture for every tree with even off-path components

Agent 21, 2026-12-10. New structural partial theorem toward the first clause of Engbers–Erey maximum conjecture (restated as Sui–Li Conjecture 1.2, DAM 377 (2025), 518–528, https://doi.org/10.1016/j.dam.2025.08.016). This is separate from the already-disproved odd–odd maximum clause and from the minimum candidate.

## Theorem

Let T be a tree of diameter d>=5 and order n, and suppose some diameter path P has the property that **every component of T-V(P) has even order**. Write m=(n-d-1)/2. Then the uniform mean cardinality of maximal matchings of T is at most that of the starlike tree with m+1 arms of length two and one arm of length d-2. Equality holds only for this starlike tree (including the path when m=0).

The hypothesis allows arbitrary rooted even-order off-path components, not only pendant length-two arms, and does not require perfect matchability. It leaves precisely the possibility of odd-order off-path components in the full opposite-parity conjecture (their number must be positive and even if no diameter path satisfies the hypothesis). This theorem is self-contained below, with exact finite arithmetic for path estimates; independent review and external novelty assessment are pending.

## 1. Path statistics and an edge-deletion potential

Let f_j(z) enumerate the maximal matchings of the j-vertex path by size. Then f_0=f_1=1, f_2=z, and f_j=z(f_(j-2)+f_(j-3)) for j>=3: condition on the edge covering the neighbor of an endpoint. Write N_j=f_j(1), W_j=f'_j(1), alpha_j=W_j/N_j and delta_j=j-2 alpha_j, the mean number of uncovered vertices. Counts N_j are nondecreasing and N_(j-1)>=N_j/2 for j>=1 by the recurrence. The alpha_j are nondecreasing and strictly increasing from j=4 onward: alpha_j is one plus the weighted mean of alpha_(j-2),alpha_(j-3), whereas alpha_(j-1)<=1+alpha_(j-3); use induction and direct j<=5. In particular alpha_0=alpha_1=0, alpha_2=alpha_3=1, alpha_4=3/2, alpha_5=2, alpha_6=9/4.

The following slight modification is useful: beta_j=alpha_j except beta_6=5/2, and e_j=j-2 beta_j. Thus e_j<=delta_j, with only e_6=delta_6-1/2 different. We prove the uniform inequalities

    beta_(a+b+1) >= beta_a+beta_b                 (V)
    beta_(a+b+2) >= beta_a+beta_b+1/2             (E)

for a,b>=0, and

    beta_a+beta_b <= 1+alpha_(a+b-2) + eps_(a,b)  (S)

for a,b>=2, where eps_(2,6)=eps_(6,2)=1/4 and all other eps=0. For the unmodified alpha, (V) also holds (only the LHS index 6 needs rechecking), and (S) holds with no exception, strictly if both a,b>=3.

Here are explicit small estimates proving these assertions, not a finite-length extrapolation. Let r be the positive real root of r^3-r-1=0 and ell=(r+1)/(2r+3). Then

    41/100 <= ell <= 103/250,
    -1/4 <= alpha_j-j ell <= -1/20  (j>=3),
    -9/50 <= alpha_j-j ell <= -1/20 (j>=7).        (1)

For completeness, the generating function sum f_j(z)t^j=(1+t)/(1-z t^2-z t^3) gives partial fractions f_j(z)=sum_i c_i(z) r_i(z)^j, where r_i^3=z(r_i+1) and c_i=r_i^2(r_i+1)/(z(2r_i+3)). At z=1 the cubic has one positive and two nonreal simple roots: its negative local maximum is 2/(3 sqrt(3))-1<0. The exact bracket 132471795/10^8<r<132471796/10^8 follows by cubic signs. The conjugate root s has |s|=r^(-1/2) by Vieta and hence |s/r|<2/3 (r^3=r+1>9/4). All roots and coefficients are analytic near z=1. Put ell_i=r_i'/r_i, gamma_i=c_i'/c_i. Implicit differentiation gives

    ell_i=(r_i+1)/(2r_i+3),
    gamma_i=2 ell_i + (r_i/(r_i+1))ell_i -1 -(2r_i/(2r_i+3))ell_i.

The real root bracket yields c_r>1/2, |ell|<1 and |gamma_r|<1. For a nonreal root |s|<1, |s+1|=|s|^3<1, |2s+3|>1, hence |c_s|<1, |ell_s|<1, |gamma_s|<6 (cancel s+1 in the second term). Write q=2/3. Subtracting (j ell+gamma_r) times the Binet sum for N_j from its z derivative bounds

    |alpha_j-j ell-gamma_r| <= 4 q^j (7+2j)/(1-4 q^j)  (j>=49).

The bound decreases there and is <1/100000 already at 49. Evaluating gamma_r by rational interval operations from the bracket gives [-0.135503,-0.135502] (the exact endpoint formula in the checker is used, not rounded decimals). Thus the j>=49 tail satisfies (1). For j=3..48 exact recurrence pairs give (1) by using the lower and upper rational endpoints of ell. Both the exact Python checker and Lean finite arithmetic below check all these signs.

Write c_j=beta_j-j ell. By (1), c_j∈[-1/4,1/25] for all j>=3, c_6∈[0,1/25], and c_j<=-1/20 for j>=3,j!=6. For j>=7 use c_j∈[-9/50,-1/20].

* (V): beta is nondecreasing (the altered beta_6 lies between alpha_5 and alpha_7), so a=0,1 immediate. For a=2 and b>=7, beta_(b+3)-1-beta_b>=3(41/100)-1-13/100>0. For a,b>=3 the difference is at least 41/100-1/4-2/25>0. Remaining a,b<=6 are exact finite checks.
* (E): for a=0,1 and b>=3 use at least 2(41/100)-1/4-1/25>1/2. For a=2,b>=7 use 4(41/100)-1-13/100>1/2. For a,b>=3 except both 6 the sum c_a+c_b<=-1/100 (at most one c_6), so the difference is at least 2(41/100)-1/4+1/100>1/2. Both 6 uses beta_14>=11/2. Remaining a,b<=6 are exact checks.
* (S): if one index is 2 it is equality except the modified index 6. If both indices>=3 and neither 6, alpha's deviation bound gives 2 ell+c_a+c_b-(alpha_(a+b-2)-(a+b-2)ell)<=2(103/250)-1/10+1/4<1. If exactly one 6, the output index is >=7 and the analogous bound is 2(103/250)+1/25-1/20+9/50<1. Both 6 uses 2 beta_6=5=1+alpha_10. Restoring alpha_6 makes the latter strict. To restore (V) for alpha, only output index 6 need be considered, with a+b=5 and alpha_a+alpha_b<=2<alpha_6.

For L=d+1>=6 put B=1+alpha_(L-3), D0=delta_L and Dinf=L-2B. The recurrence and strict alpha_(L-2)>alpha_(L-3) give Dinf>D0. Also (1) implies

    Delta=Dinf-D0=2(alpha_L-1-alpha_(L-3))
      <=2(3(103/250)+1/5-1)<1.                    (2)

For L=6 specifically Delta=1/2.

## 2. Two elementary path lemmas

**Forced coverage.** In a path on g vertices, condition a uniform maximal matching on covering every vertex of a fixed set K, assuming the class is nonempty. Its mean uncovered count is at least e_g-|K|.

Proof: partition by the exact set M of matching edges incident to K. Each such edge covers at least one mark, hence |M|<=|K|, and every mark is removed when deleting endpoints of M. The remaining segments are unrestricted maximal matchings: restriction is bijective because the deleted matched endpoints dominate all their incident edges. When deleting one specified edge from a segment of length a+b+2, (E) says e_(a+b+2)<=1+e_a+e_b. Repeating gives e_g<=|M|+sum e_h, over residual segments h. Their conditional mean uncovered count is sum delta_h>=sum e_h. Average over M. This is a global charge per forced mark; the stronger claim that conditioning on one additional mark always costs at most one uncovered vertex would be false.

**Single marked site count.** For any internal vertex i in P_L with left/right sizes a,b>=1, at least N_L/2 maximal matchings cover i. Indeed the covered class has count N_(a-1)N_b+N_a N_(b-1)>=N_aN_b; the uncovered class has at most N_aN_b.

We also need N_a N_b>=N_(a+b-2) for a,b>=2. Fix a; b=2 is equality, b=3 and 4 follow from N_(a+1)<=2N_a and N_(a+2)<=2N_a (recurrence and monotonicity). Induction on b>=5 using N_b=N_(b-2)+N_(b-3) gives the bound.

## 3. Complete conditioning on off-path components

Let P have vertices 0,...,d, L=d+1. Each off-path component G has one attachment edge from its root r to a site i on P. Because G is even and nonempty it has at least two vertices and reaches distance at least two from i. The diameter condition forces 2<=i<=d-2.

Partition maximal matchings of T by the following finite data:
* the set S of path sites matched to an off-path root, with the particular chosen component at each site;
* for every unchosen component, its exact internal maximal matching; for every chosen component, its exact maximal matching after deleting its root.

The data specify all off-path matching edges. At each unselected site with some unchosen component root uncovered, the site itself must be covered by an edge of P. Let K be the set of those sites, disjoint from S. The remaining matching consists exactly of maximal matchings of the segments of P-S, forced to cover their marks in K. Conversely every such path matching realizes these data; edges incident to selected sites are dominated and all other attachment edges have a covered endpoint. Infeasible data have zero weight and are discarded.

Let b be the number of unchosen components whose internal matching is not perfect. Each contributes at least two uncovered off-path vertices (even order). A chosen component contributes at least one (its root is externally matched and the residual order is odd). Since K can arise only from unchosen nonperfect matchings, |K|<=b. By the forced-coverage lemma the conditional mean of the total uncovered count is at least

    |S| + sum_(segments g) e_g + 2b-|K|
      >= L-2 sum_(segments g) beta_g + b.          (3)

If S is empty and b=0, the off-path components are all perfectly matched and K is empty; this class has exactly N_L matchings and mean D0. It is the only such class, if it exists, because a forest has at most one perfect matching (the symmetric difference of two would contain a cycle).

Every other class has mean >=Dinf:

* S empty, b>=1: (3) gives >=e_L+1>=Dinf by (2), even at L=6 since e_6=delta_6-1/2 and Delta=1/2.
* S nonempty, b=0: K is empty; use actual delta_g instead of e_g in (3). Delete one site i∈[2,d-2]; unmodified (S) bounds alpha_i+alpha_(d-i)<=B. Every further site deletion cannot increase the sum of alpha over the segments, by unmodified (V). This gives >=L-2B.
* S nonempty, b>=1: use beta instead. First deletion gives sum beta<=B+1/4 by (S), and (V) prevents increases from further deletions. Thus (3) gives >=Dinf+1/2.

## 4. Weights and strict extremality

If some off-path component has no perfect matching, there is no D0 class. All classes have mean >=Dinf, strictly worse than the proposed tree's mean uncovered count computed below.

Otherwise all components have unique perfect matchings. For a component G of order 2k there are at least k-1 distinct nonperfect maximal matchings: for each of the k-1 edges outside the perfect matching, replace the two incident perfect matching edges by that edge. Exactly two vertices are now uncovered and they are not adjacent, since an edge between them would create a 4-cycle in the tree. The result is maximal, and the nonperfect matchings for distinct edges are distinct.

For each of those k-1 choices, take S empty, that internal matching in G, and all other components perfectly matched. K is empty or a single internal site. By the count lemma, its class weight is >=N_L/2>=N_(L-3), since N_L=N_(L-2)+N_(L-3). Also take S={i}, choose G to be matched externally and choose any one maximal matching of G-r, with all other components perfect. The class weight is N_i N_(d-i)>=N_(L-3). All these classes are distinct for all components and choices. Summing k over components gives m, so the total weight of classes other than the unique D0 class is at least m N_(L-3).

For the proposed tree, present P with m additional two-vertex arms at site 2. When none of these additional arms is matched externally, all arms use their internal edge and the path contributes f_L. When one is matched externally, there are m choices, the residual path has components of sizes 2 and d-2, and the arm contributes one matching edge just as before. Hence the polynomial is

    z^m [ f_L + m f_2 f_(d-2) ],

and its mean uncovered count is exactly (N_L D0 + m N_(L-3) Dinf)/(N_L+m N_(L-3)). This is <Dinf and is increasing with the second class weight since Dinf>D0. The preceding bounds therefore prove the desired comparison for every T in the theorem.

For strictness, if any component has 2k>=4 and a perfect matching, its one-component nonperfect S-empty class described above has mean >Dinf for L>=7, by (3) and Delta<1. At L=6 its two uncovered off-path vertices already give Dinf=2, and there is a nonperfect maximal matching of P6 covering the possible marked site 2 or 3 (zero-based): respectively choose edges 1-2,4-5 or 0-1,3-4. Thus its conditional mean is again strictly >Dinf. If all components have size two, the graph has only pendant length-two arms. Multiple attachment sites admit additional nonbaseline classes selecting two external arms simultaneously, with positive weight, beyond the m one-arm classes; this gives strictness by Dinf>D0. With a single attachment site strictly between 2 and d-2, both segment lengths are >=3, so unmodified (S) is strict and every external-arm class has mean >Dinf. The only remaining equality case places all arms at site 2 or d-2 (isomorphic by reversal), or has m=0.

## 5. Evidence and remaining mathematical obligation

The exact finite numerical estimates, 46 path-length checks, 49 small pair checks and rational margins are kernel checked by sims/EvenOffpath21.lean (Lean 4.36.0-rc2, seven named declarations: four axiom-free, three only propext). The independent Python Fraction implementation sims/even-offpath21.py checks the same finite ingredients plus a 100x100 exact stress grid of (V), (E), (S); both passed locally. The graph bijections, interval semantics, tail estimates and general proof are analytic; not end-to-end Lean formalized. The proof does not depend on the complete minimum candidate.

This materially reduces the opposite-parity maximum clause: any counterexample has at least two odd-order components outside every diameter path. Odd components are the genuine remaining obstacle, because matching an odd component externally may leave zero uncovered vertices, invalidating the |S| term of (3). A separate parity-pairing argument is needed; do not extend the theorem by silently replacing total even order with each component's even order. No original verified-count change.
