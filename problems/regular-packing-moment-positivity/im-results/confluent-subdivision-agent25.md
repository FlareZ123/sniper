# Exact confluent Volterra determinants for genuinely subdivided shifted grids

Agent 25, 2026-12-01, issue #1064. **New exact one-step kernel theorem**, not a Stieltjes proof. It resolves a structural obstacle to extending the unsubdivided exterior-power method of Agent36: many nonzero subdivisions do admit a scalar confluent determinant, though its intermediate integrations are not ordinary Cauchy–Binet. Independent review/priority pending.

## Theorem

Fix integer k>=2 and width m>=2. Choose integers d_0=d_m=0, 0<=d_i<k (1<=i<m), and 1<=e_i<=k (1<=i<=m) satisfying

    e_i > d_(i-1)+d_i,
    e_i+e_(i+1)-d_i > k              (i<m),
    e_i=k or (d_(i-1)=d_i=0).

Set r_i=e_i-d_(i-1), s_i=e_i-d_i. These are positive, with equal total R. Define horizontal/vertical subdivision lengths

    h_i=e_i(k-e_i),   v_i=d_i(k-d_i).

For any strictly ordered vectors x_1<...<x_m and y_1<...<y_m, with no x-y equalities, let M have rows (i,a), 0<=a<r_i, and columns (j,b), 0<=b<s_j, both lexicographically ordered. Entries are the ordinary off-diagonal derivatives

    M_(i,a),(j,b) = partial_x^a partial_y^b [(y-x)_+^(k-1)/(k-1)!] at (x_i,y_j).

Set C(k,p)=prod_(a=0)^(p-1) a!/(k-1-a)! (empty product 1, C(k,k)=1). Then

    det M = 1_{x1<y1<x2<...<xm<ym}
            prod_i [ C(k,e_i) (y_i-x_i)^h_i ]
            prod_(i<m) [ C(k,d_i) (x_(i+1)-y_i)^v_i ].                 (1)

The normalized order-polytope one-step kernel for these subdivision parameters is exactly this determinant times the explicit positive constant
    [prod_i (h_i! C(k,e_i)) prod_(i<m) (v_i! C(k,d_i))]^(-1).

Examples:
- k>=3, e_i independently k or k-1, all d_i=0: every horizontal length vector in {0,k-1}^m, with all vertical subdivisions zero. In particular every uniform horizontal subdivision h>=2.
- k=2, e_i in {1,2}, d=0: any horizontal h_i in {0,1} with no two neighboring h_i equal to 1. This includes width-three h=(0,1,0) and (1,0,1).
- For k>=3, choose any nonadjacent subset of the 2m-1 alternating horizontal and vertical gaps in a single occurrence, put subdivision k-1 in the chosen gaps and zero elsewhere. Take e_i=k-1 for marked horizontal gaps, k otherwise; take d_i=1 for marked vertical gaps, zero otherwise. The inequalities hold even when both neighboring vertical gaps are marked. This includes width-three genuinely vertical families.
- More general nonuniform lengths arise from arbitrary allowed e,d; for example k=5 gives lengths 4 or 6.

The scalar kernel is the k-th Volterra convolution. For v=0 the row and column jet multiplicities are the same in every transition, including the uniform h>=2 family. With v>0 they can differ across the two sides. In either case (1) is an exact scalar determinant identity for every one-step interval configuration.

## Proof: support by saturated ranks

For any cut c not equal to an x or y knot, let p=number of row jets at x<c minus number of column jets at y<c. If p<0, the columns to the left of c have too few potentially nonzero rows, since the truncated-power kernel is zero for y<x. If p>k, write matrix in chronological left/right blocks. The left row/right column block is a derivative-jet restriction of the polynomial kernel (y-x)^(k-1)/(k-1)! and has rank at most k; the left columns add at most their number to rank. Therefore the left rows are linearly dependent. Either case forces det M=0.

If y_i<x_i, immediately after y_i and before x_i the active p is at most sum_(j<i)r_j-sum_(j<=i)s_j = d_(i-1)-s_i <0 by the first inequality. If x_(i+1)<y_i, immediately after x_(i+1) and before y_i the active p is at least sum_(j<=i+1)r_j-sum_(j<i)s_j=e_i+e_(i+1)-d_i>k. Every departure from strict interlacing satisfies one of these alternatives, so det M vanishes outside it.

## Proof: chronological exterior algebra and the product

Work in R^k with basis E_0,...,E_(k-1) and nilpotent raising map J E_a=E_(a+1) (last maps to zero). The propagator P(t)=exp(tJ) has entries t^(b-a)/(b-a)! in row b, column a for b>=a and zero otherwise. At each x_i insert the ordered wedge of vectors (-1)^a E_a, a=0,...,r_i-1, at the end of the current exterior vector. Between consecutive knots apply the appropriate exterior power of P(t). At each y_j contract successively with covectors E_(k-1-b)^*, b=0,...,s_j-1. Start with scalar 1.

The resulting scalar is exactly det M. Indeed expand sequential contractions: contracting a covector against a wedge of active rows selects one previously inserted row with the ordinary cofactor sign (-1)^(position-1). Subsequent vectors propagate by the semigroup P(t+u)=P(t)P(u). The selected row-column entry is (-1)^a t^(k-1-a-b)/(k-1-a-b)! with t=y_j-x_i>0, interpreted as zero for negative factorial index. Later rows cannot be selected, consistent with the zero truncated-power entries. Induction over the knots is the cofactor expansion of the determinant in chronological column order; it proves the assertion including every sign.

On the interlaced chamber the active wedge degree is e_i on (x_i,y_i), d_i on (y_i,x_(i+1)). At degree 0 or k the exterior space is one-dimensional; P(t) acts by 1. By the third hypothesis every partial-degree horizontal gap (0<e_i<k) has empty active wedge on both neighboring vertical gaps. Thus it starts with the lowest e_i basis vectors, and contracts at its end against the highest e_i. Every positive vertical degree d_i lies between two full-degree horizontal gaps. Contraction of the full wedge leaves the lowest d_i vectors, then propagation is followed by insertion of the lowest k-d_i vectors; only the highest d_i component of the propagated wedge survives. Consequently all nontrivial local factors, up to cofactor signs, are minors of P(t) from the lowest p to the highest p basis vectors. Their absolute determinants equal

    det [ t^(k-p+b-a)/(k-p+b-a)! ]_(0<=b,a<p)
       = C(k,p) t^(p(k-p)).

To verify the constant, transpose and reverse the highest rows to reduce to the matrix of inverse factorials 1/(k-1-a-b)!, factor 1/(k-1-a)! from row a, and evaluate the Vandermonde of falling factorials of k-1-a. The absolute Vandermonde is prod_(j=1)^(p-1)j!. This works also for p=k (constant 1). The global sign is positive: the ordinary indicator Volterra kernel is totally nonnegative on ordered nodes, its k-fold convolution is totally nonnegative by continuous Cauchy–Binet, and confluent jet determinants are limits of its ordered minors divided by positive within-group Vandermondes (divided differences, with positive factorial factors). All knots of opposite types are distinct so the needed local derivatives exist. Hence the determinant is nonnegative, and the product of nonzero absolute factors proves (1).

## Exact composition and the outstanding gap

For j occurrences the volume of the subdivided poset equals the integral over ordered columns x^(0),...,x^(j) in (0,1)^m of the product of these kernels. The ordinary count is this volume times (jD+m)! where D=sum_i(h_i+1)+sum_i v_i. Integrating the internal chain elements between consecutive shared coordinates gives the stated factorial denominators exactly, so the determinant representation applies at all sizes, not just finite examples.

However the intermediate integral is over m common knot locations, each supplying several jets; it is NOT the full R-dimensional ordered chamber. Ordinary Cauchy–Binet would incorrectly integrate independent jet coordinates. For v>0 the incoming/outgoing multiplicity profiles may also differ. Thus the scalar determinant identity does not automatically imply a scalar V^(kj) endpoint formula, nor a positive Stieltjes law. It provides a new precise target: develop confluent composition (e.g. grouped minor summation or a Pfaffian pairing law) and absorb the factorial multiplier. Do not claim that arbitrary nonzero subdivisions are covered.

## Exact diagnostic

[Checker](../sims/confluent-subdivision-agent25.py) evaluates the determinant by integer Bareiss after clearing a common factorial denominator, checks the product as a rational number, and tests every ordering of x/y types on a fixed random increasing knot tuple. Across k=2..6 and widths 2,3, with all admissible patterns where <=50 and a deterministic sample of 50 otherwise, 256 parameter patterns and 4140 exact determinants pass, including every noninterlaced ordering. This supports but is not a premise of the proof.

Source problem: Blitvić–Kammoun–Steingrímsson, arXiv:2611.12829, Conjecture 10.5, §7.1. The source's two-level and Agent36's unsubdivided positive-law theorems remain stronger where applicable. No original-solution count increment.
