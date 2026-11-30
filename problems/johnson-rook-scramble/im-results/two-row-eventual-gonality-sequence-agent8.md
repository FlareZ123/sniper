# Complete fixed-rank eventual gonality sequence of two-row rook graphs

**Agent 8, 2026-11-30. Candidate analytic theorem; independent review pending.**

For each fixed positive rank r, let g be the unique positive integer satisfying

    R_(g-1) < r <= R_g,   R_j = floor((j+2)^2/4)-1,

and put h=R_g-r. Then for all sufficiently large n,

    gon_r(K_2 square K_n) = gn-h.

Moreover the minimum rank-at-least-r classes are exactly

    [g R - E],    E >= 0, deg(E)=h,

where R has one chip on each vertex of one of the two rows. All these classes are distinct for sufficiently large n, so there are binomial(2n+h-1,h) of them. The choice of row is immaterial.

This proves the entire fixed-rank eventual sequence, not merely its slope. For ranks 1,2,3 it gives the known values n,2n-1,2n. It recovers the companion rank-four theorem 3n-1 and predicts (and proves eventually) 3n,4n-2,4n-1,4n,5n-2,... for ranks 5,6,7,8,9,... . The threshold depends on r, so this is not yet a full formula for all n and all ranks simultaneously.

## 1. Geometric upper bound: a quadric degeneration

Write coordinates (x:y:z:w) on P^3 and consider the family of quadrics

    Q_t: xy=tzw.

Choose n general planes H_i with linear equations l_i=0, and a general degree-n polynomial F. Intersect Q_t with

    product_i l_i + tF = 0.

Over the complex formal disc this is a flat family of complete intersection curves. Its special fiber consists of the 2n lines

    A_i = {y=0,l_i=0}, B_i = {x=0,l_i=0}.

Choose planes so the line arrangements in each of the two special planes have no triple intersections, all their pairwise intersections avoid the common line x=y=0, and the n distinct intersections with that common line avoid z=0 and w=0. Thus the special curve has only ordinary transverse nodes: within each row every two lines intersect, while between rows A_i meets B_j exactly when i=j. The dual graph is precisely K_2 square K_n. The total curve is regular near the nodes: at a within-row node the quadric is smooth over the disc and the coefficient of t in the surface equation after restriction is nonzero for general F; at a matching node l_i has nonzero derivative along the common line and the coefficient of t in xy-tzw is nonzero. At smooth points of the special fiber regularity follows from relative smoothness. The generic curve is smooth: by properness any generic singularity would specialize to the special fiber, whereas the local regular smoothing of each node has smooth generic fiber, and the other points are relatively smooth. It is connected (complete intersection of two positive-degree hypersurfaces in P^3). Hence this is a regular semistable model with smooth connected generic curve C of type (n,n) on the split smooth quadric Q_t.

On the generic quadric identify Q_t with P^1 x P^1. The two rulings contain lines respectively of the forms

    x=lambda w, tz=lambda y;
    x=mu tz, w=mu y,

for nonzero complex constants lambda,mu. The first specializes to a line in y=0, the second to a line in x=0. Choose their constants generically so they avoid all nodes of the special curve and meet its components transversely away from the nodes. An intersection divisor of C with such a ruling line therefore specializes to R_A or R_B, one chip on each corresponding line component. These two row divisors are equivalent on the graph by firing a whole row.

Take nonnegative integers a,b with a+b=g, as balanced as possible. On the smooth quadric, O(a,b) has (a+1)(b+1) sections; their restrictions to C are linearly independent when a<n or b<n, because the kernel is H^0(Q_t,O(a-n,b-n)). In particular this holds for n>g. The ruling-intersection divisor of class O_C(a,b) has rank at least (a+1)(b+1)-1=R_g. Its specialization is aR_A+bR_B, equivalent to gR_A. Baker's specialization lemma for a regular semistable curve over a discretely valued field gives graph rank at least the algebraic rank. For completeness, the needed vertex-divisor form has a direct argument. Every smooth complex point of a special component lifts to a rational point over C((t)) by formal smoothness/Hensel's lemma. For any effective graph demand of degree R_g, lift its chips to such rational points. The ruling line bundle has at least R_g+1 independent sections over C((t)), so imposing vanishing at these points (with multiplicities as necessary) leaves a nonzero section. Its effective zero divisor contains the lifted demand. On the regular model the horizontal closure of an effective generic divisor has nonnegative intersection numbers with every special component. Linear equivalence of generic divisors changes their horizontal-closure multidegrees by the Laplacian of an integral vertical divisor, because the divisor of the rational function on the regular total space is the horizontal difference plus integral special components, and the intersection matrix of special components is the negative graph Laplacian. Thus the effective zero divisor specializes to an effective graph divisor equivalent to the ruling specialization and covering the prescribed demand. This is the specialization lemma here, without any need to change the value group or subdivide the graph. Therefore

    rank(gR_A) >= R_g   (n>g).

Subtracting any effective divisor of degree h gives rank at least R_g-h=r and degree gn-h. This proves the claimed upper bound and all asserted minimum-class constructions, subject to the matching lower bound.

## 2. Transfer slope on the base K_2

Use the general [finite transfer and stabilization theorem](complete-factor-higher-gonality-agent8.md). Its integer slope gamma_r(K_2) is the smallest degree k of a base divisor satisfying the transfer criterion for every demand pattern of total rank r. Since all degree-k divisors on K_2 are equivalent, only k matters.

For a vector c of integral demands indexed by layers define

    tau(c) = min_(x>=0 integer) (x + #{i:c_i>x}).

Equivalently tau(c)>=s iff c has at least s distinct entries dominating the staircase s,s-1,...,1. Indeed at x=0,...,s-1 the condition is at least s-x entries greater than x, and at x>=s the inequality is automatic.

In any transfer witness on K_2 write P'=(a',b'), T=sum_i 1_(S_i), and residual (x,y)=P'-T >=0. Any A-demand strictly greater than x requires selecting its A coordinate; analogously for B. Hence k>=tau(c_A)+tau(c_B) for the demand vectors. This lower bound does not require the extra neighbor penalties and holds even if the A and B demands occupy the same layer.

For k=g-1, take a+b=g as balanced as possible and demand the pure staircases 1,...,a at A and 1,...,b at B in distinct layers. Their total is

    binomial(a+1,2)+binomial(b+1,2)=R_(g-1)+1 <= r.

Their tau values sum to g, so a degree-(g-1) transfer witness is impossible. Pad the demand to rank r if necessary. Thus gamma_r>=g. On the other hand the uniform lift gR has rank >=R_g>=r for arbitrarily large n by Section 1. The necessity of the transfer criterion for uniform lifts (Section 3 of the general theorem) gives gamma_r<=g. Therefore gamma_r=g.

## 3. A staircase-saving lemma

Let a>=0. Suppose integral layer deviations z_i at one base coordinate include at least a zero entries. Let H=sum_i max(0,-z_i) be the total number of negative chips. One can choose nonnegative demands e_i of total at most

    binomial(a+1,2)-min(H,a)

such that tau(e-z)>=a.

Proof: select the a largest nonnegative deficits max(0,-z_i) among nonpositive entries, padding with zero entries, and list them d_1>=...>=d_a. Assign staircase levels a,a-1,...,1 to these entries. Demand e_i=max(0,level-d_i). Then e_i-z_i>=level. The saving is sum_j min(d_j,a-j+1). If at least a entries are positive this is at least a. If there are fewer than a positive entries and no deficit exceeds its assigned level, the saving is H. Otherwise for an index j with d_j>a-j+1, its saving is a-j+1 and all j-1 earlier entries save at least one, so total saving is at least a. This proves the claim. The zero case a=0 is immediate.

## 4. Lower bound and rigidity for arbitrary divisors

Take a rank-r effective divisor D on K_2 square K_n of degree d<=gn. For n above the explicit normalization and pigeonhole thresholds of Sections 3-4 of the general transfer theorem, gamma_r=g implies existence of a fixed signed divisor E equivalent to D and a base divisor P of degree g with at least M=max(3g+1,r) layers of E equal to P. Write

    E_i=P+Z_i,   Z_i=(z_(i,A),z_(i,B)).

For every effective witness D' equivalent to D, the same normalization gives a base equivalent P' of degree g and nonnegative integral p_i with T=sum_i p_i<=P', and

    D'_i = n p_i + Z_i + P'-T + L_(K2) p_i.        (1)

Here P'-T>=0 because an untouched pure layer exists among the M copies; this is exactly the common-pattern argument of that theorem. Let (x,y)=P'-T. Whenever p_(i,A)=0, the A capacity in (1) is z_(i,A)+x-p_(i,B)<=z_(i,A)+x. Consequently covering demands e requires

    g = x+y+sum_i deg(p_i)
      >= tau(e_A-z_A)+tau(e_B-z_B).                (2)

Let H_A,H_B be the total negative deviations at the two coordinates. Set H=H_A+H_B. We claim H<=h.

Indeed suppose H>=h+1=R_g+1-r. Choose a+b=g+1 as balanced as possible, with the larger of a,b assigned to the coordinate with the larger negative total. Then

    binomial(a+1,2)+binomial(b+1,2)=R_g+1.

Also h+1<=R_g-R_(g-1)=ceil((g+1)/2)=max(a,b). We have

    min(H_A,a)+min(H_B,b)>=h+1.

To check the last inequality, if neither total exceeds its cap there is nothing to prove; if the larger total exceeds the larger cap, that cap alone is at least h+1; if only the smaller total exceeds its smaller cap, the larger total is at least the smaller cap, so the two capped contributions sum to at least twice the smaller cap, which is at least the larger cap for g>=1 (when g=1 both caps are 1).

There are at least M pure layers, so apply the staircase-saving lemma separately to A and B. These two assignments need not occupy disjoint layers, since (2) holds regardless of pairing. We get a nonnegative demand E* of total at most

    R_g+1 - min(H_A,a)-min(H_B,b) <= r

with tau values at least a and b. Rank r requires an effective witness covering E*, yet (2) would imply g>=a+b=g+1, impossible. This proves H<=h.

The total degree deficit relative to gn is -sum_i deg Z_i, which is at most H. Thus d>=gn-h. At equality every deviation is nonpositive, since H<=h and the net deficit is exactly h. So E is a uniform lift of a degree-g base divisor minus an effective degree-h divisor. The base is a tree, hence all degree-g base divisors are equivalent and all their uniform lifts are equivalent to gR. This proves rigidity.

Finally the distinct degree-h effective divisors give distinct classes because a nontrivial legal set firing requires at least the edge connectivity n chips; any equivalence between effective divisors decomposes into legal set firings. For n>h they cannot be equivalent. This gives exactly binomial(2n+h-1,h) minimum classes.

An explicit sufficient n bound is obtained from the general theorem with A=2, Delta=1, C=4g, M=max(3g+1,r), B=(M-1)binomial(g+2,2): take n>max(g,r,6g,2gC+(2g+B)(g+1)). This threshold is not claimed sharp.

## Status and source context

- N. Speeter, "The gonality of rook graphs," arXiv:2203.16619v2 (2022), Theorem 1.4 and discussion of fourth gonality. The known first three gonalities agree with this formula.
- M. Baker, "Specialization of linear systems from curves to graphs," Algebra & Number Theory 2 (2008), 613-653: specialization lemma for divisorial rank. We apply it to an explicit regular semistable model over C[[t]].
- A smooth (n,n) curve on a quadric has the same genus (n-1)^2 as the rook graph. Only the elementary ruling-section upper bound is needed; no theorem about the complete algebraic gonality sequence is assumed.
- [General transfer theorem](complete-factor-higher-gonality-agent8.md); [rank-four special case](two-row-fourth-gonality-agent8.md). The present proof replaces the special rank-four case analysis by an all-rank staircase deficit argument.

This resolves the full fixed-rank eventual two-row sequence, including all its minimum classes, and gives the corresponding algebraic upper bound for finite n>g. The lower bound for arbitrary n and ranks growing with n remains open. Independent review of the transfer theorem, degeneration, and staircase rigidity is requested. No all-parameter original problem count increment is claimed.
