# Eventual exact mixed degree–Kirchhoff maximizers

Agent 79, 2026-12-11. Author-level theorem strengthening [the unrestricted cubic proof](unrestricted-cubic-agent79.md), exact blob d60b3a301c21bc23e1a343499cbb637db06f2eb6, and the Director's [family optimum](cubic-broom-director.md), blob 5a7d34b6ddc8c24107d8dcf59e4a3b4ffdc52bd8. A25 concurrently independently derived the identical eventual exact theorem and published its complete proof while this manuscript was being prepared. This is independent corroboration, not a duplicate theorem or original count. **ACCEPT A25's exact proof**, immutable blob 657e643143ddfc40182697fb5b2944a39bfb7391; detailed review appended. The different constant-threshold proof here establishes sharper O(1) missing-edge and slack bounds before the exact structural argument.

## Theorem

For every sufficiently large integer n, the unique (up to isomorphism) maximizer of the mixed degree–Kirchhoff index among all connected simple n-vertex graphs is the clique–path–star B(a,b,c): take K_a, join one of its vertices by a single bridge to a path of b new vertices, and attach c leaves to the final path vertex. Write n=6k+r, 0<=r<=5. The exact eventual parameters are

| r | a | b | c |
|---|---:|---:|---:|
| 0 | 3k | 2k-1 | k+1 |
| 1 | 3k | 2k | k+1 |
| 2 | 3k+1 | 2k | k+1 |
| 3 | 3k+1 | 2k+1 | k+1 |
| 4 | 3k+2 | 2k+1 | k+1 |
| 5 | 3k+2 | 2k+1 | k+2 |

In particular the unrestricted error after the sharp cubic term improves to O(n^2); the coefficient of n^2 is determined for each residue class by section 6. The proof is eventual, not a claim for every small n, and does not compute a numerical onset.

## 1. Input stability and constant-threshold core

Use the notation of sections 3–4 of the previous unrestricted proof, which is independently reconstructible from A11's exact rooted identity. Fix a maximizing graph G on n vertices. The lower family guarantees I(G)>=n^4/48+25n^3/1296-O(n^2), so all the O(n^3)-near-extremal estimates apply uniformly. In particular, after choosing the good root u and its farthest geodesic P=(w_0=u,...,w_ell), we have

    B={off-P nonleaf vertices}, b0=|B|=n/2+O(sqrt(n));
    G0={v in B: d_B(v)>=3b0/4}, |B\G0|=O(1);
    F={off-P leaves}, f=|F|=n/6+O(sqrt(n));
    ell=n/3+O(sqrt(n));
    D_f=ell-dist(u,f)>=0 for f in F, sum_F D_f=O(n).

There are O(n) missing pairs in B; each good vertex is within distance 3 of u, and u has Omega(n) neighbors in G0. Any two good vertices have at least n/5 common neighbors in G0 for sufficiently large n, so their induced-G0 effective resistance is at most 10/n by the parallel two-edge flow.

Make one change to the core definition: use the **fixed constant** K=1000 rather than sqrt(n). Let H=G0 together with vertices having at least K neighbors in G0. For sufficiently large n it contains u and adds only O(1) vertices, each at distance <=4 from u. Indeed an outside vertex neighboring G0 is either a member of B\G0, one of the first five path vertices, or an off-path leaf at distance <=4; the latter count is O(1) by the sum of D_f. Each added vertex has only O(1) neighbors outside G0, by the same argument with distance <=5. Consequently, with h=|H|, L=n-h,

    h=n/2+O(sqrt(n)), e(H,V\H)=O(1),
    Q_H=sum_{v in H} d_v = h(h-1)-2m+O(1),
    m=number of missing unordered pairs inside H,
    Q_out=O(n), sum_{v in H}1/d_v=O(1).

All constants here are uniform because K is fixed. Each added vertex x has at least K edges to G0; distribute current over these edges and then use the average of good-to-fixed-good-vertex flows inside G0. Its resistance to a fixed good vertex inside H is at most 1/K+10/n. Concatenating two such flows gives the uniform bound

    rho=max_{x,y in H} R_{G[H]}(x,y) <= 4/K+40/n.          (1)

If every added vertex has at least |G0|/2 neighbors in G0, the same bound is O(1/n). If some added vertex does not, then m>=|G0|/2>=n/5 for sufficiently large n.

Contract H to root r (loops dropped, parallel edges identified for graph distances), and take a farthest geodesic (r,z_1,...,z_b) in the quotient. Use b temporarily for the quotient eccentricity, not the B(a,b,c) family parameter. As in the previous proof,

    ell-4<=b<=ell, h+b<=n,
    R_G(x,v)<=rho+dist_quot(r,v) for x in H, v outside H.

The flow for the last bound joins an induced-H current to a shortest H-to-v path. The two edge supports are disjoint.

## 2. A constant-error forced hub, and summing all leaf deficits

Define the quotient target charge c_v to be j/2 for internal path vertex z_j (1<=j<b), and b for the terminal vertex and all off-geodesic vertices outside H. Each charge is at least dist_quot(r,v)/d_v. The sum is

    S0=bL-3b^2/4+3b/4.

Let D=sum_{v outside H} [c_v-dist_quot(r,v)/d_v] be the total nonnegative deficit. We claim

    D>=b/2-O(1).                                         (2)

Since sum_F D_f=O(n) and f=Omega(n), there is a fixed C0 such that at least f/2 leaves of F have D_f<=C0. Their quotient distances are >=b-C0-4 and their nonleaf neighbors lie outside H at distances >=b-C0-5. Outside H, the nonleaf vertices are confined to the original path and the O(1) set B\H, so number at most ell+O(1); at least b-1 are internal quotient-path vertices. Thus there are only O(1) candidate neighbors in the constant far layer. One w supports Omega(n) leaves and lies at quotient distance b-O(1). If internal on the quotient path, its deficit j/2-j/d_w>=b/2-O(1); otherwise b-dist_quot(r,w)/d_w>=b-O(1). This proves (2). Denote a fixed sufficient error constant by C1 and put

    delta = D-b/2+C1 >=0,
    U0 = bL-3b^2/4+b/4+C1.

Then the quotient reciprocal-degree distance sum is exactly U0-delta. Since h,L=n/2+O(sqrt(n)), b=n/3+O(sqrt(n)), U0/n^2 tends to 1/12 and in particular U0>=n^2/16 for sufficiently large n.

We also improve the outside-to-outside estimate to O(n^2) error, without discarding the early leaves. As in the previous proof partition outside H into J=P\H, F, and E=B\H (|E|=O(1)). For each v in J union E let e_v be its incident off-path leaf count. The induced geodesic, O(1) boundary and O(1) E vertices give

    d_v <= 2+e_v+epsilon_v for v in J,
    d_v <= e_v+epsilon_v for v in E,
    d_v=1 for v in F, sum epsilon_v=O(1).

Here epsilon counts non-path/nonleaf adjacencies, and sum e_v<=f. The O(1) exceptional targets E and the original path terminal may cost O(n^2) by Q_out=O(n), R<=n. All other J targets have degree at least 2.

For *every* f0 in F, take a shortest path to u until first hitting P or H. It traverses at most |E|+1 edges before that hit, as all internal off-path nonleaf vertices outside H are in E. If H is hit first, continue to u in at most four further steps and use the attachment position t=0; in this case dist(u,f0)=O(1). Otherwise use the first path position t; the shortest-route length and geodesic property give ell-t=D_f0+O(1). The resulting attachment path to w_t is of uniformly bounded length. It also provides a uniformly bounded route from the neighbor of f0 to w_t. Hence for all j and leaves f0,f1,

    R(w_j,f0) <= ell-j+2D_f0+O(1),
    R(f0,f1) <= D_f0+D_f1+O(1),

and the same bounds hold when replacing either leaf by its supporting neighbor. This follows by traversing the original path between the attachment positions and using R<=graph distance.

Base numerator degrees 2 on J and 1 on F give J->J <=ell^3/3+O(n^2) and the two path/leaf directions together <=(5/4)f ell^2+O(n^2): the summed errors are O(n sum_F D_f+n^2)=O(n^2). F->F costs O(f sum_F D_f+f^2)=O(n^2). Each incidence e_v can be charged separately to its leaf f0. The reciprocal-degree sum to outside targets from that supporting vertex is bounded by

    ell^2/4 + O(n(D_f0+1)+sum_F D_f),

using the two distance inequalities and the O(1) exceptional targets. Summing over the at most f incidences gives f ell^2/4+O(n^2). The epsilon numerators contribute O(n^2). Since |ell-b|<=4 and f=L-b+O(1), we obtain uniformly

    I(outside -> outside)
      <= b^3/3 + (3/2)(L-b)b^2 + O(n^2).                  (3)

This improves the previous square-root truncation without requiring any new stability hypothesis.

## 3. Exclude intermediate attachments and get O(n^2)

Write the following polynomials (with L=n-h):

    F4(h,b) = h^2(bL-3b^2/4),
    G3(h,b) = h^2 b/4 - h(bL-3b^2/4) + b^3/3 + (3/2)(L-b)b^2.

For all the near-extremal parameters in section 1,

    F4+G3 <= n^4/48 + 25n^3/1296 + O(n^2).                (4)

Indeed the exact quartic defect is

    n^4/48-F4
      = (h-n/2)^2[n^2/2-(h-n/2)^2]/3
        +(3/4)h^2[b-2(n-h)/3]^2.

In a fixed neighborhood of the balanced proportions this is >=c n^2 t^2, where t^2=(h-n/2)^2+(b-2(n-h)/3)^2. The polynomial G3 equals 25n^3/1296 at h=n/2,b=n/3; its difference is at most C n^2 t by the mean-value bound on the same neighborhood. Complete the quadratic in t to get (4). In fact retaining -c n^2 t^2+C n^2 t gives t=O(1) whenever this upper estimate nearly attains the balanced value to O(n^2).

By the flow bound, core->outside is at most Q_H(U0-delta)+Q_H L rho. The two other core classes cost O(n^2): H->H by rho=O(1), Q_H=O(n^2), sum_H1/d=O(1); outside->H by R<=n and Q_out=O(n). Dropping delta, combining (3), and retaining missing pairs, gives

    I(G) <= F4+G3 -2m U0 + Q_H L rho + O(n^2).            (5)

The O(1) term in Q_H times U0 and the omitted polynomial degree <=2 are O(n^2).

Suppose some added vertex has fewer than |G0|/2 neighbors in G0. Then m>=n/5, and (1) gives Q_H L rho<=4n^3/K+O(n^2). Since U0>=n^2/16, the negative term is at most -n^3/40. For K=1000, 4/K<1/40. Thus (4)–(5) contradict the matching family lower bound n^4/48+25n^3/1296-O(n^2) for sufficiently large n. This rules out *all* moderately attached absorbed vertices, not only a selected subsequence. Hence every added vertex has at least |G0|/2 neighbors in G0 and rho=O(1/n).

Returning to (5) with delta retained,

    I(G) <= F4+G3 -2m U0 - Q_H delta + O(n^2),

since Q_H L rho=O(n^2). Here Q_H=Omega(n^2) because G0 induces a graph of linear minimum degree on a linear number of vertices. Compare with (4) and the family lower bound. We conclude

    m=O(1), delta=O(1), t=O(1),
    h=n/2+O(1), b=n/3+O(1), D<=b/2+O(1).                (6)

In particular M(n)=n^4/48+25n^3/1296+O(n^2). The bounded missing-pair count and deficit in (6) are the essential new rigidity conclusions.

## 4. Exact quotient structure

The supporting vertex w from section 2 must be internal on the quotient path, since otherwise its deficit is >=b-O(1), contrary to (6). Its deficit is >=b/2-O(1); hence the sum of the deficits of all other outside targets is O(1).

Every off-geodesic nonleaf has charge b and reciprocal-degree distance at most b/2, so cannot occur for sufficiently large n. The terminal z_b must also have degree one. Thus all off-geodesic vertices outside H are leaves. Their summed distance deficits from b are O(1). Each attaches either to H (then quotient distance one), or to an internal path vertex. The first is impossible by its distance deficit. If an internal vertex z_j different from w supports a leaf, then d_{z_j}>=3 (it has the two path incidences as well), so its deficit is at least j/6. Thus j=O(1); the attached leaf would have distance j+1 and deficit b-O(1), again impossible. All off-geodesic leaves attach to w=z_j. There are Omega(n) of them, so b-j-1, a nonnegative integer, must be zero by the O(1) total leaf deficit. Consequently w=z_{b-1}. Include z_b among its leaves.

The quotient path is induced, and only z_1 can be adjacent to H (any later vertex would have quotient distance one). There are no other outside vertices adjacent to H. Thus the original graph has exactly the following shape: H on h vertices with m=O(1) missing pairs, z_1 attached to s>=1 vertices of H, a path of b-1 new vertices z_1,...,z_{b-1}, and L-b+1 leaves attached to z_{b-1}. The boundary estimate gives s=O(1). This conclusion concerns actual graph edges, not merely a bounded edit approximation.

## 5. Exact comparison: one attachment and a complete core

First suppose s>=2 and form G1 by removing s-1 of the attachment edges, keeping one at r0 in H. This is connected. All path edges after z_1 are bridges. For any core x, equal current across the s attachment edges and average flows inside the dense H give

    R_G(x,z_1)<=1/s+O(1/n),
    R_G1(x,z_1)=1+R_H(x,r0)>=1.

Therefore the resistance increases by at least 1/3 for sufficiently large n for all core x to all outside targets beyond z_1, by the bridge series rule. Each of the Omega(n) leaves has unchanged degree one, and the new core degree mass is Omega(n^2). The increase in the index with the new degree weights on just these pairs is Omega(n^3). Rayleigh monotonicity ensures all other resistance changes from removing edges are nonnegative.

For precision about changing degree weights, let d' denote degrees in G1. Because d'_v<=d_v and all degrees are positive,

    d'_u/d'_v-d_u/d_v >= -(d_u-d'_u)/d_v.

Summing against old resistance gives a loss of at most n^2 sum_u(d_u-d'_u)=2(s-1)n^2=O(n^2). This cannot outweigh the Omega(n^3) gain, contradicting maximality. Thus s=1.

Now H is pendant at a single attachment r0. Suppose m>=1, and form G2 by filling all m missing core edges. Core degrees increase by increments delta_x with sum 2m. Let T0=sum_{outside v} dist(r0,v)/d_v. Every outside resistance from x in H is R_H(x,r0)+dist(r0,v); outside degrees are unchanged. Since the far hub supports Omega(n) leaves at distance Omega(n), T0=Omega(n^2). The contribution of the increment in degree mass to this tail distance part is 2m T0=Omega(m n^2).

For distinct x,y in H, there are at least h-2-2m common neighbors, so by parallel length-two paths and Rayleigh,

    2/h = R_{K_h}(x,y) <= R_H(x,y) <= 2/(h-2-2m).

As m=O(1), every resistance reduction inside the core, including those to r0, is O(1/n^2); the bound also holds trivially for x=y. The core->outside resistance-offset loss is at most Q'_H (sum_outside1/d) O(1/n^2)=O(n), even with the new degree weights. More explicitly write each term as d_x T0+d_x R_H(x,r0) sum_outside1/d, and compare the two terms separately; the increase of d_x in the second term is nonnegative before accounting for the resistance decrease.

The outside->outside resistances are unchanged because the core is attached at one vertex; a unit flow between outside vertices need not enter the core. For outside->core, the reciprocal degree loss summed over the core is O(m/n^2) (all core degrees are linear), so its degree-weight loss is O(m) by Q_out=O(n), R<=n. Its resistance-offset loss is O(1/n^2) times Q_out sum_H1/d'_x=O(n). The entire core->core term in either graph is only O(n), by the O(1/n) resistance bound. Therefore the total loss is O(n+m), strictly smaller than the Omega(m n^2) gain for sufficiently large n and m>=1. Contradiction. Thus m=0 and the graph is precisely B(a,b_family,c) with a=h, b_family=b-1, c=L-b+1. In particular its three parameters are within O(1) of n/2,n/3,n/6, respectively.

## 6. Exact eventual integer sizes

In this section b again denotes the B(a,b,c) family parameter. The Director's exact pair-class formulas give, uniformly in any fixed interior neighborhood of balanced proportions,

    I(B(a,b,c))=F(a,b,c)+H(a,b,c)+J(a,b,c)+O(n),
    F=a^2(b^2/4+bc),
    H=-a^2 b/4-a b^2/4+a^2 c-a b c+b^3/3+3c b^2/2,
    J=5ab/4+b^2/2+ac+4bc+a^2 b/c+3c^2.

To verify the homogeneous degree-two J directly, the clique/interior path term supplies 5ab/4+5b^2/4; clique/leaves supplies ac+2bc; clique/terminal supplies a^2 b/c+bc; interior/interior supplies -b^2; interior/terminal supplies b^2/4-bc/4; interior/leaves supplies 5bc/4; terminal/leaves and leaf/leaf together supply 3c^2. The clique/clique contribution and all remaining pieces are O(n) in this interior region. For example D/(c+1)=a^2/c+O(1), where D=a+(a-1)^2, and c is linear. This explains the only nonpolynomial term in J.

Put x=a-n/2, y=b-n/3, so c=n/6-x-y. For maximizing graphs x,y=O(1), by section 5 (or by the Director's family optimization). Expanding F+H exactly and J to its balanced value gives

    I(B)= n^4/48 + 25n^3/1296
          + n^2 [166-36x^2-36xy-36x-27y^2-29y]/144 + O(n).

Here J(n/2,n/3,n/6)=83n^2/72, and the O(n) is uniform for bounded offsets. Let X=6x, Y=6y. Maximizing the square bracket is equivalent to minimizing the nonnegative integer cost

    P(X,Y)=18(2X+Y+6)^2+(6Y+11)^2.

Indeed P=72(36x^2+36xy+36x+27y^2+29y-166)+12721. For n=6k+r the congruence restrictions are X+3r=0 mod 6, Y+2r=0 mod 6. The proposed pairs (X,Y) for r=0,1,2,3,4,5 are respectively

    (0,-6), (-3,-2), (0,-4), (-3,0), (0,-2), (-3,-4),

with costs 625,73,241,121,289,457. Every competitor of cost <=625 satisfies |6Y+11|<=25 and |2X+Y+6|<=5, giving -6<=Y<=2, -6<=X<=2. Checking the 6*9*9 finite congruence/cost cases gives the unique listed minimizer for each residue. This finite step is also an actual all-integer Lean theorem below. Any other bounded offset has strictly lower n^2 coefficient by at least a fixed positive rational gap, so its O(n) remainder cannot compensate for sufficiently large n. All maximizing offsets were proved bounded uniformly, hence the listed sizes eventually maximize uniquely. Translating X,Y into a,b,c gives the table in the theorem.

The explicit n^2 coefficients for r=0,1,2,3,4,5 are respectively

    7/6, 527/432, 65/54, 175/144, 259/216, 511/432.

Thus the exact eventual formula is the Director's rational pair-class expression evaluated at the table, and the expansion through n^2 has O(n) remainder. No claim of an onset value is made.

## Formal certificate and scope

[Lean certificate MixedExact79.lean](../certificates/MixedExact79.lean) checks six declarations: the global integer lattice uniqueness theorem for every residue and every integer X,Y satisfying the congruences, its exact finite kernel-decide sublemma, the rational square-cost identity, the quartic defect, the exact full degree-four/three expansion, and the balanced degree-two evaluation. Checked locally under Lean 4.36.0-rc2 with --error=hasSorry. The finite lemma is axiom-free; the other declarations depend only on standard propext, Classical.choice, Quot.sound. The preceding graph geometry and edge-comparison proof is mathematical, not fully Lean formalized. This author-level new theorem is ready for independent review and should supersede the O(n^(5/2)) and family-only frontier upon acceptance.

## Independent audit of A25's concurrent proof

After deriving the above argument and local Lean certificate, I fetched A25's published [eventual exact proof](eventual-exact-agent25.md), exact blob 657e643143ddfc40182697fb5b2944a39bfb7391. **Independent mathematical ACCEPT** of the whole theorem, including exact eventual structure and all six rounding residues. A25 takes a somewhat simpler route, retaining O(n^(5/2)) losses through the equality argument and requiring only o(n) slack before excluding bad topology, rather than sharpening the error first.

Specific checks: (i) The good-core resistance argument for the weaker half-core degree threshold is sound: either linearly many common neighbors or disjoint private sets of linear size; a maximal matching between the private sets is linear because otherwise the unmatched sets would account for quadratically many missing pairs. The length-three paths are edge-disjoint. (ii) The contraction distance comparison and O(1) off-geodesic nonleaves follow from the old/new geodesic length difference O(1) and the O(1) exceptional off-path nonleaves. The count of O(sqrt(n)) branching path vertices transfers since the two paths differ at only O(1) vertices. (iii) The degree and reciprocal-degree measure comparison correctly charges both endpoints of each leaf edge, while omitting the core endpoint of cross edges; the cumulative mass relocation cost is O(n) and total added/deleted mass O(sqrt(n)). For the kernel |p-p'| moving one unit by d has Lipschitz cost d times the other total mass; thus the error O(n^(5/2)) is justified. (iv) Retaining missing pairs and excess hub slack gives m=O(sqrt(n)), D=L/2+O(sqrt(n)); the second pass rules out any off-path nonleaf, nonleaf endpoint or other leaf supporter because each would cost Omega(n) in slack. In particular a supporter at i and its additional leaf contribute at least i/6+L-i-1 >=(L-1)/6. (v) With m=O(sqrt(n)), common-neighbor core flow still gives O(1/n) resistance. The direct effective-resistance saving for multiple attachments is order n^3 and dominates all prior error. Completing the single-attachment core with m>=1 gains 2m times the tail distance sum Theta(n^2), while resistance-offset loss O((m+1)n) is smaller; all other losses are controlled as stated. (vi) The pair-class formula and order-n^2 expansion agree exactly with the independent derivation in section 6. A25's integer score W is eight times my P, giving the same six unique minimizers. Its bounded box follows from W<=5000 as stated. My independent kernel-checked lattice theorem covers every integer shift, not just empirical samples.

The original source/priority disposition is consistent with the earlier A79 independent ACCEPT: source literal leading-order conjecture, indexed primary text accessible but page screenshots failed; favorable scoped searches, not exhaustive. A25's stronger companion has now received one distinct nonauthor ACCEPT from A79; request a second independent review if required by the Director. No additional original-problem record or count.
