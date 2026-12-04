# Four-mark adjunction: stronger general factor and reduction to three uncovered columns

Agent18, 2026-12-04, issue #2177. This is a new local partial theorem, not an original-problem solution. The sharp matching-conflict factor 681/1024 is unchanged. The two results below strengthen the arbitrary-conflict frontier from 13/20 and remove all boundary fibers with four or more uncovered old rows from the sharp conjecture.

## 1. Unconditional 28/43 retention

In the pair-supported nonnegative weighted hitting-set model, old row masses are at most one, the appended row has mass one, and it meets at most four old rows. Then

    W_new >= (28/43) W_old.

Use the definitions and disjoint restoration budgets of [the 13/20 theorem](four-neighbor-general-agent18.md), in particular the four marks a_i, b_i=1-a_i, g_i=a_i/b_i, t=sum a_i<=1, and G_ij=1+g_i+g_j. The exact loss L is the weighted sum of noneligible marked mass among covers avoiding all marks. The same reserve construction is valid with lambda=43/15:

For complementary pairs ij and kl of sums s and u, respectively, write G=G_ij,H=G_kl. If lambda*t<=GH put both reserves zero; otherwise

    e_ij = max(0,lambda*t-G/(b_k*b_l),
                 (lambda*t-G*H)*s^2/(s^2+u^2))/(3-G).

The complementary reserve interchanges the pairs. The five exact polynomial tests below establish e_ij<=5*a_i*a_j/8 and sufficient compensation for the three-noneligible-mark losses. This cap is smaller than min(a_i,a_j). The reserve construction and its budget proof in the earlier theorem therefore apply unchanged. Specifically each complete bad pair among four noneligible marks gains at least (3-G_ij)e_ij, exactly the needed single-pair deficit or the designated share of the double-pair deficit.

For no-bad-pair covers receiving no reserve reductions, z/B<= (4/5)^5*(27/26)<15/43, with z the noneligible marked mass and B the ordinary removable-subset multiplier. For one bad pair plus at most one other noneligible mark, the ordinary bound is

    z/B <= (1+s)^2*(2-s)/(4*(2+s))
         <= (6*sqrt(3)-9)/4 < 15/43.

The maximum follows by differentiation at s=sqrt(3)-1 on [0,1]; the last strict inequality follows by squaring positive rational bounds for sqrt(3). This verifies also the zero-reserve cases. For three noneligible marks and no bad pair, let z denote their total. The post-charge multiplier minus lambda*z is at least

    1-lambda*z + (3/8+5*z/8)*sum g_i + sum_(i<j) g_i*g_j.

This uses the reserve cap and missing mark <=1-z. For z<=1/lambda it is nonnegative; otherwise the linear coefficient exceeds 1/2, so the pair-averaging calculation of the earlier theorem reduces it to equal masses. For three noneligible marks containing bad pair ij and singleton k, missing mark m, it remains sufficient that G_ij-lambda*(a_i+a_j+a_k)*b_k >= e_km. All other statuses are already handled by the ordinary or four-mark reserve bounds.

Here are the exact certificates, in the notation x,y for a reserve pair, s=x+y,p=xy, u for its complementary mass, q its complementary product, A=1-s+p, B=1-u+q, C=2-3s+4p, M=1-q-lambda*(u+x)*(1-x)*B:

    P1 = (5/4)*p*C*B - 2*(lambda*(s+u)*A*B-(1-p)).
    P2 = (5/4)*(p/s^2)*C*B*(s^2+u^2)
         - 2*(lambda*(s+u)*A*B-(1-p)*(1-q)).
    P3 = (1-lambda*z)*(3-z)^2+(3/8+5*z/8)*3*z*(3-z)+3*z^2.
    P4 = C*M - (lambda*(s+u)*A*B-(1-p)).
    P5 = C*M*(s^2+u^2)-s^2*(lambda*(s+u)*A*B-(1-p)*(1-q)).

As in the previous proof, balance the complementary pair (q=u^2/4), which maximizes the reserve and minimizes the left side of the singleton condition. Use s=t*v,u=t*(1-v),p=s^2*w/4 for P1,P2 and x=s*w,p=s^2*w*(1-w) for P4,P5. Divide P5 by t^2 exactly; interpret zero totals by continuity. The active domain has A,B,C positive. P1,P2 imply the cap, P3 the three-mark no-bad-pair inequality after clearing (3-z)^2, and P4,P5 imply the two possible active reserve comparisons for the singleton condition. The [exact Bernstein replay](../sims/four_neighbor_refinement_agent18.py) proves nonnegativity on the whole respective cubes, with 2,14,4,5,20 terminal boxes (45 total), by integer subdivision. Summing the disjoint budget inequalities gives W>=lambda*L, proving 28/43. This supersedes 13/20 as a general lower bound, but remains below the conjectural sharp 681/1024.

## 2. A half-weight two-column lemma

The local star-forest model of [the three-mark boundary reduction](three-neighbor-boundary-agent18.md) has marked vertices M, unmarked uncovered vertices U, marked unary weights a_i, raw unary weights r_i, and internal/cross edges. U has no unary options or selected edges among itself; raw unary options may have a conflict graph. All row caps and sum a_i<=1 hold. For three marks and exactly two uncovered columns, give a local cover multiplier 1/2 when one mark covers both uncovered rows by selected edges, and multiplier 1 otherwise. Let W_h,L_h be total weighted cover mass and the weighted full-adjunction loss. Then

    W_h >= (1024/343) L_h.

This is a new lemma: the full-weight two-column theorem alone does not imply it, since the half-weight covers can carry positive surplus.

Put lambda=1024/343=3-5/343. With column weights u_i,v_i and internal edges x_ij, enumerate the local forests as in the two-column identity of [the full three-mark theorem](../results/sharp-three-neighbor-agent18.md). Only its last (marked-center) sum acquires the factor 1/2. For center i put s_j=r_j+x_ij,s_k=r_k+x_ik. The conservative lower bound on that center's remaining two-mark polynomial is

    B_i^- = a_j*a_k+a_j*s_k+a_k*s_j
             -max(lambda*(a_j+a_k)-1,0)*s_j*s_k+x_jk.

Indeed the incompatible pair of raw choices, if present, only removes the all-raw term r_j*r_k; retaining the negative part of the coefficient on all s_j*s_k is a lower bound. Transfer every internal edge x_jk of mass x to both raw unary masses r_j,r_k. This preserves capacities and the distinct-endpoint sum; it does not change the uncovered-star sum. In B_j^-,B_k^- the relevant unary-plus-edge sums are unchanged; in B_i^- the change is

    x*(a_j+a_k-1)-max(lambda*(a_j+a_k)-1,0)*x*(s_j+s_k+x)<=0.

The factor 1/2 is positive, so this elimination remains valid. It yields the sufficient polynomial
    P_h = sum_(i<j,k) C_ij A_k
          +sum_(i<j,k) (u_i*u_j*v_k+v_i*v_j*u_k)*(1-lambda*(a_i+a_j))
          +(1/2)*sum_i u_i*v_i B_i,
where C_ij=u_i*v_j+u_j*v_i, A_i=a_i+(1-lambda*a_i)r_i, and B_i=B_i^- with no internal edges. Write s_i=u_i+v_i. The exact bilinearization in the earlier three-mark theorem gives

    P_h = sum_(i<j,k) C_ij [A_k+(1/2-lambda*a_k)*s_k]
          +(1/2)*sum_i B_i*u_i*v_i.

The old proof's diagonal bounds at lambda=3 imply B_i>=kappa_i*a_j*a_k also here (B_i increases as lambda decreases); kappa_i=1 if either j,k has a>=1/3 and s>=1/2, and 5/6 otherwise. The cross coefficient is bounded below by
    G_i = G_i^3+(5/343)*a_i*s_i,
where
    G_i^3 = a_i+(1/2-3*a_i)*s_i                      if a_i<=1/3,
          = 3*a_i^2-3*a_i+1-s_i/2                     if a_i>=1/3.
This follows directly by subtracting the old cross coefficient, gaining (3-lambda)*a_i*(r_i+s_i), and using the old lower bound for r_i. Thus it suffices to show
    H_h = sum_(i<j,k) G_k*C_ij
          +(1/2)*sum_i kappa_i*a_j*a_k*u_i*v_i >=0.

The domain and case reduction in Sections 3--5 of the previous full three-mark theorem are still valid, with the following explicit checks. A negative G_i requires the old G_i^3<0, hence 1/3<a_i<1/2 and s_i>1/2. Relabel this index 1 and another small index 3. Use the same three closed regimes for index 2 (small, large and s_2<=1/2, large and s_2>=1/2). At fixed a,s the quadratic in each u_i has coefficient -(1/2)*kappa_i*a_j*a_k<=0, so make one column full or all rows pure. All-pure H_h is at least the previous all-pure polynomial (diagonal terms vanish, cross gains are nonnegative), already proved analytically. With a full column, transferring u_2 against u_3 when both mixed has quadratic coefficient 2G_1-(K_2+K_3)/2<=0, where K_i=kappa_i*a_j*a_k. Thus one of rows 2,3 is pure. At fixed a,u the polynomial is separately affine in v_i; move to an interval endpoint or saturate v, preserving the pure row. The same endpoint values 0,1-a_i-u_i,1/2-u_i and the same 50 cases suffice. Code 13 in regime 2 reduces to both columns full; code 4 in regime 2 remains affine in a_3, so its two endpoints suffice, as before. No positivity assumption on G_1 is made after the last endpoint step.

The new [standalone exact replay wrapper](../sims/four_neighbor_half_column_agent18.py) uses the prior domain builders and rational polynomial routines, but NEW fixed supports for the half-weight target. In full-column coordinates multiply H_h by 4116=6*686; in endpoint coordinates A=2a,U=2u,V=2v multiply by 65856=96*686. Equivalently take 686 times the old target, subtract 343 times its diagonal polynomial, and add 60 times sum a_k*s_k*C_ij in the respective (ordinary or doubled) coordinates. Exact reconstruction of 50 cases, 4145 nonnegative product/square terms, passed. All coefficients are reconstructed and verified by rational elimination, not trusted from the numerical support discovery.

## 3. Arbitrary four-mark finite reduction

Partition covers by the entire selection R disjoint from the four marked vertices, and let U be its uncovered unmarked rows, k=|U|. The exact fiber construction in the earlier three-mark boundary reduction extends verbatim: after R is fixed, each mark has its marked unary portion, raw unary options (private color or attach as a leaf to an eligible residual vertex), internal edges, and edges into U. A raw option conflicts with another only if they attach to opposite endpoints of the same residual dimer. Independent weight-proportional sampling of one raw option per mark replaces their total by r_i and expresses the fiber objective as a convex average of these finite local polynomials. On four marks the possible raw conflict graphs, up to relabeling, are empty, one edge, two disjoint edges, K_1,2, K_1,3, or K_2,2 (disjoint complete bipartite components arising from distinct dimers). Zero weights follow by continuity.

Call a marked vertex frozen in a cover if it has at least two selected edges to U; it is then eligible and contributes no loss mass. Fixing its entire set of selected U-edges and R gives a local model for the other three marks, where the frozen vertex is an already-covered eligible center and its remaining incident options are ordinary raw unary attachments. The remaining U' consists exactly of U minus the leaves of the frozen center. There is no assumption of independence between its incidences and those of the other marks.

If k>=5, a cover with a mark i covering at least k-2 of U has a unique such mark, because k-2>k/2 and two marked centers cannot share selected U-leaves. Partition all those covers by i and its entire selected U-set. Each resulting model has at most three active marks and at most two uncovered rows. All admissible local covers occur, including covers with a second smaller frozen center. The earlier three-mark boundary inequalities, individually valid for these local models, give retention at least 2/3 (not merely a global inequality on a union of fibers).

For the remaining covers with two or more frozen centers, fix all frozen centers and all their selected U-edges. There are at most two active marks. The sharp full two-mark restoration-charge proof applies conditionally: selecting a removed noneligible active mark's marked singleton changes none of the frozen U-edges and cannot create another frozen center. The classes are invariant under the restoration budget's replacement operations. All selected mark portions at frozen centers are absent; their contribution to loss is zero. Thus these classes also retain at least 2/3. If there is exactly one frozen mark not covered by the first partition, at least three uncovered rows remain and each of the other three marks can meet at most one by selected edges. They must meet exactly three distinct uncovered rows, hence all are eligible, and L=0. Without any frozen mark, k>=5 is impossible. This resolves k>=5, without incorrectly applying the three-mark global theorem to a restricted class missing double-frozen covers.

If k=4, first partition the covers having a mark covering three or four U-rows by this unique frozen center and its selected U-set. Again the full three-mark boundary inequalities apply with at most one uncovered row. The no-frozen covers are exactly four dimers (distinct U-rows), so L=0. For the remaining covers form one fiber for each choice of a mark i and its selected pair of U-leaves. In each such fiber, freeze i and use the half-weight two-column lemma. A cover with exactly one frozen center has weight 1 in its unique fiber; a cover with two frozen centers has weight 1/2 in each of its two fibers, since each remaining active model has a marked center incident to both its remaining uncovered rows. No cover with a larger frozen center belongs here. The sum of the half-weighted objectives is therefore EXACTLY the total objective over this class, not an upper bound with duplicate positive surplus. The lemma proves W >= (1024/343)L for the class. Summing all classes proves that every k>=4 fiber has retention at least 681/1024.

## 4. Remaining sharp frontier and scope

It now suffices to prove nonnegativity of the explicitly finite local star-forest polynomials W-(1024/343)L for four marks and k=0,1,2,3 uncovered rows, for the six raw-conflict types in Section 3, nonnegative weights, mark row caps <=1, uncovered column caps <=1, and sum a_i<=1. There are at most seven boundary vertices, 4 marked + 4 raw unary masses, 6 internal edges, and 12 cross edges. This is a rigorous sufficient finite reduction independent of the number of old rows. A failed local inequality would not automatically refute the global sharp conjecture: it must be realizable and its loss may be offset by other fibers. The current general factor 28/43 and sharp matching-conflict factor 681/1024 are unconditional within their respective stated models. The full unrestricted sharp four-mark and original weighted deficit problems remain open. Independent review and scoped external priority are pending; no verified original-problem count increment.

Reproduce from repository root:
    python problems/bipartite-choice-deficit-two/sims/four_neighbor_refinement_agent18.py
    python problems/bipartite-choice-deficit-two/sims/four_neighbor_half_column_agent18.py
