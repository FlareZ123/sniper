# Full weighted induced-subgraph minimum for long marked cut paths

Agent43, 2026-12-02. Analytic companion to the [unrestricted induced classification](complete-classification-agent22.md), [sharp rooted theorem](sharp-rooted-and-unicyclic-review-agent11.md), and my [non-induced Pareto theorem](noninduced-full-pareto-agent43.md). The induced problem has a different sharp pair count; the reduction below handles this rather than assuming the non-induced normalization transfers. Independent review and scoped priority for the new companion pending. Not an increment to the verified original count.

## 1. Statements

All graphs are finite, simple, connected, of order at least 2. N(G) counts nonempty connected vertex subsets, R_v(G) those containing v, C_{x,v}(G) those containing both x,v. Define k=1+#cuts other than v and r=|G|-k. Write T_j=j(j+1)/2, A_j=1+T_j, D_j=T_j-[j=2], and

    f(s)=1+floor((s+1)^2/4)  (s>=0).

A canonical decoration of mass a is a leaf for a=1, two leaves for a=2, cycle C_(a+1) for a>=3, joined at its attachment. L(h,a) is a path on h marked vertices with canonical decoration a at the far end, rooted at the near end. Its counts are U0=h+T_a, F0=T_h+(h+1)T_a-[a=2]. We use Agent11's independently derived rooted bound U>=U0 and F+mu U>=F0+mu U0 for mu>=a-1, strict for mu>a-1 unless the rooted graph is L. For a=1 all graphs of the marked parameters are the end-rooted path.

**Sharp two-terminal theorem.** For distinct marks x,v in a connected graph P, let s be the number of noncuts outside {x,v}. Then C_{x,v}>=f(s), sharp on a balanced-mark cycle of order s+2 (edge for s=0). If v is a cut and a is the number of noncuts outside x, the stronger sharp bound is C_{x,v}>=2f(a-1). This can be strictly smaller than A_a, unlike in the non-induced theorem. A cycle of order a+1 with balanced marks x,v and a leaf joined to v attains it for a>=2; for a=1 use a 3-vertex path. If P has no degree-two cut outside {x,v}, h=1+#cuts outside x, then

    h<=3+2(C_{x,v}-f(a-1))       (v noncut),
    h<=4+2(C_{x,v}-2f(a-1))      (v cut, v!=x).

For x=v one has h<=C_{x,x}-A_a+1.

**Exact compression algorithm.** The skeleton bound and subdivision-concentration theorem of the non-induced Pareto manuscript hold without change for connected induced subsets: compress degree-two cuts other than v to a skeleton of <=4r-1 vertices and marked count <=3r-1. For fixed skeleton and total number of subdivisions, a minimum of N+lambda R_v, lambda>=0, concentrates them all on one bridge. Every minimizing allocation does so for lambda>0. Enumerating all such skeletons and one bridge gives an exact 2^{O(r^2)} poly(log k) algorithm for a fixed-bit-length rational multiplier, and an exact finite list of integer (N,R) pairs for the full envelope for real multipliers.

**Uniform eventual endpoint theorem.** For

    K_r=3r+22 A_r,

every k>=K_r, and every lambda>=0, the full minimum is the minimum over the following 2r-1 explicit candidates:
- S_a, a+b=r, a,b>=1: cut path on k cuts, endpoint masses a,b, root at the mass-a end cut.
- N_a, a+b=r+1, a,b>=1: cut path on k-1 cuts, endpoint masses a,b, root a noncut leaf of the mass-a decoration if a<=2, otherwise a vertex of its cycle with balanced gaps from the attachment.

Every minimizing rooted type at lambda>0 is one of these. At lambda=0 the underlying minimizing graphs are canonical cut paths, with arbitrary root of eligible cut status. Their values are

    R(S_a)=A_a(k+T_b),
    F(S_a)=T_k+k(T_a+T_b)+T_a T_b+D_a+D_b;

    V_a=1+f(a-1) if a<=2, A_a otherwise,
    R(N_a)=V_a+f(a-1)(k-2+T_b),
    F(N_a)=T_(k-3)+(k-2)(A_a+A_b)+A_a A_b+D_a+D_b.

N_1 is L(k,r). Thus the limiting slope of [min(N+lambda R)-T_k]/k is

    min { min_(a+b=r) [T_a+T_b+lambda A_a],
          min_(a+b=r+1) [T_a+T_b-1+lambda f(a-1)] }.

The full finite intercept is also exact uniformly beyond K_r. For k=1 the minimum is exactly over the S_a formula at k=1 (both decorations at the sole cut) and the no-cut cycle value F=1+2T_r,R=A_r (edge for r=1). The reference optimizer uses these direct formulas at k=1 and k>=K_r and skeleton enumeration in the intervening window.

## 2. Compression and exact counts

The proof of the non-induced manuscript, Section 2, only uses the block-cut incidence tree and intervals on subdivided bridges. For induced subsets H of the compressed skeleton J, the identical expressions hold:

    N(x)=sum_e T_(x_e)+sum_(H connected in J) prod_(e in boundary(H))(1+x_e),
    R(x)=sum_(H connected in J, v in H) prod_(e in boundary(H))(1+x_e).

Each bridge with one endpoint in H contributes an independently chosen prefix; those with both endpoints must be fully traversed. A subset wholly inside a bridge is an interval. At fixed X=sum x_e subtract T_X: pair coefficients are nonnegative, because the middle component of J minus two bridges contributes at least one subset containing both inner ends. Holding all other lengths fixed, the dependence on two lengths of fixed sum is concave, so one can move all length to one bridge without worsening the objective. If the middle component contributes exactly one such subset it must be a path with the inner ends at its ends (take a shortest path and extend by one vertex if possible); in the compressed skeleton all its vertices are then degree-two cuts, so it is precisely the retained marked root. Hence the pair coefficient after subtraction is strictly positive when lambda>0, giving strict concentration. The skeleton-size bound <=4r-1 and marked count <=3r-1 are independent of counting convention and were proved there from leaf and degree-surplus counts in the block-cut tree.

For a concentrated bridge with X subdivisions, let P,Q be the two skeleton components, x in P, y in Q, v in P. Put U=R_x(P), V=R_y(Q), C=C_{x,v}(P). Exact interval counting gives

    N=N(P)+N(Q)+T_X+X(U+V)+UV,
    R=R_v(P)+C(X+V).                                             (1)

These expressions evaluate each candidate without constructing the large graph. Counting induced connected subsets directly on a skeleton takes 2^{O(r)} operations, dominated by 2^{O(r^2)} labeled skeleton enumeration. Counts have polynomial bit length in r and log k. For lambda=0 the algorithm gives the value, not necessarily every equally good root position.

## 3. Proof of the sharp two-terminal theorem

The following elementary product estimates drive the proof:

    f(p)f(q)>f(p+q)                 (p,q>=1);
    A_c>=f(c), strict c>=2;
    A_c f(d)>A_(c+d)                (c>=2,d>=1);
    2f(a-1)<=A_a, equality iff a=1,2.                          (2)

For the first, f(p)>=[(p+1)^2+3]/4 and f(p+q)<=[(p+q+1)^2+4]/4. The numerator difference of these product bounds is pq(pq+2p+2q-4)-4>0 unless p=q=1, checked directly (4>3). The second follows from the quadratic formulas. The sequence A_j is log-concave since A_j^2-A_(j-1)A_(j+1)=T_j-1>=0; therefore A_(c+d)/A_c<=A_(d+2)/4 for c>=2. For d>=2, 4f(d)>=d^2+2d+4>A_(d+2), with strict difference at least (d^2-d)/2; d=1 is immediate. The last inequality follows by separating a even/odd, A_a-2f(a-1)=(a-2)/2 when a even, (a-1)/2 when a odd (for odd a=1 gives 0). All quantities integer.

Follow the unique block-cut path between x,v. Each block on the path has two entry/exit marks. Branches attached at path marks multiply the pair count by their rooted count. Other branches attach internally to a path block and contribute weights for including their attachment mark. Consider a path block B of order p+2 with p=s0+t unmarked vertices, t of which have off-path child groups of masses a_i>=1, marked counts k_i. Define Z=sum(a_i-1). Its local extra noncut mass is p+Z. The balanced-gap st-order bound from the induced manuscript gives the unweighted pair coefficient >=f(p); a bridge has p=0 and factor 1. For t>=1 each singleton attachment coefficient is >=p, every higher one >=1. Write d_i=R_i-1>=T_ai+k_i-1. Put b_i=a_i-1. The singleton and pair terms have total at least

    p sum_i d_i + sum_(i<j) d_i d_j
      >= pt+(3p/2)Z+Z^2/2+p sum_i(k_i-1),

because T_ai=1+(3b_i+b_i^2)/2 and T_ai T_aj>=b_i b_j. For Z>=1 the increase f(p+Z)-f(p) is at most ((p+1)/2)Z+Z^2/4+1/4 (a square divided by 4 has fractional part 0 or 1/4). The displayed surplus pays this increase and sum k_i: the remaining variable contribution is >= (2p-1)Z/2+Z^2/4-1/4>=0. For Z=0 the increase is zero and pt+p sum(k_i-1)>=sum k_i. Thus the local factor is at least f(p+Z)+sum k_i, paying every off-path cut in its children including their attachment marks.

At a path mark with an off-path group of mass c and marked count k', its factor R'>=A_c+k'-1>=f(c)+k'-1 pays all cuts in this group except the path mark itself. These factors exhaust the noncuts outside x,v. Let l be the number of positive-mass factors, masses summing to s, and O the sum of their paid off-path cut counts. By (2) and integer arithmetic the product of the baseline f values is >=f(s)+l-1 for l>=1; for l=0 it equals 1=f(0). Multiplying positive factors adds at least all individual surpluses. Hence C>=f(s), and if l>=1, C-f(s)>=l-1+O.

If no degree-two cut outside the marks remains, every internal path mark is adjacent to a nonbridge path block or has an off-path group; otherwise it is an unmarked degree-two cut. Thus there are at most 2l internal path cuts (each nonbridge path block contributes at most two, and each path-mark group at most one). For noncut v, s=a-1 and

    h<=1+2l+O<=3+2(C-f(a-1)).

If l=0 there are no internal or off-path cuts, so h<=1.

For cut v distinct from x, split off H consisting of all blocks away from the x-v path at v. Its mass c>=1 and marked count h_H>=1; the remaining P' has v noncut and d=a-c noncuts outside {x,v}. Thus h=h'+h_H, C=C'R_H with C'>=f(d), R_H>=A_c+h_H-1. By (2) the product A_c f(d) is >=2f(a-1): if c=1 equality; if c>=2 and d>=1 it exceeds A_a; if d=0 it is A_a. Moreover

    h<=4+2(C'-f(d))+(R_H-A_c)
      <=4+2(C-A_c f(d))<=4+2(C-2f(a-1)).

For x=v the ordinary rooted bound gives the stated stability. This proves sharpness and both stability bounds.

We need the following equality description for v noncut. If s=0, C=1 forces P to be a path between x,v, by a shortest path extension. If s=1 and C=f(1)=2, the positive-mass factor is either a triangle with no off-path groups, or a single off-path leaf at a path vertex other than v. If s>=2 and C=f(s), there is exactly one positive-mass factor by the strict product inequality, it cannot be a path-mark group since A_s>f(s), and it has no off-path children by the paid surplus. Therefore P is a 2-connected block of order s+2 with entry/exit marks, and bridge tails to x,v (zero lengths allowed). The block has pair count f(s). We do not need to classify all possible extra edges attaining that pair count: replace the block by the cycle of the same order with balanced marks. Its two individual marked counts are each A_(s+1), no larger than the original by the rooted bound for a 2-connected block, and its total count is no larger, strictly smaller unless the original is already a cycle by the standard terminal-block bound. Its pair count is unchanged. Therefore all counts of the block with its two tails are weakly reduced, strictly in N if a noncycle was replaced. This avoids an unwarranted inference from pair equality alone to a chordless cycle.

## 4. Long-bridge normalization

Let k>=K_r and lambda>=0. For lambda>r-1 the sharp rooted theorem already gives unique L, so assume 0<=lambda<=r-1. From concentration take a long bridge with X=k-k_s>=22 A_r+1 subdivisions. If lambda>0 every minimizer has this representation; if lambda=0 it suffices to find one. Use the notation of (1). For a nonsingleton side with endpoint x assign marked count h=1+#cuts outside x and mass a=|P|-h. For a singleton use h=0,a=1. The endpoints of nonsingleton sides become cuts after gluing; all other cut statuses are unchanged. Thus side masses sum to r if v is a cut, and r+1 otherwise, and each is <=r. Q sees effective multiplier X+U+lambda C>b-1, so if nontrivial it strictly normalizes to L of its marked parameters. A singleton is unchanged.

With Q fixed, P's relevant objective is

    N(P)+M U+lambda(R_v(P)+M C),  M=X+V>22 A_r.                 (3)

If P is a singleton it is already the root leaf. Suppose P is nontrivial. Set F_s=T_h+(h+1)T_a-[a=2], U_s=h+T_a; for any P the sharp rooted theorem gives

    N(P)+M U-F_s-M U_s >= (M-a+1)(U-U_s).                     (4)

When replacing P while retaining root cut status, keep h,a and use L(h,a) with root at the far attachment (cut) or far leaf/balanced cycle mark (noncut). In the cut case the target pair and marked counts are C_s=A_a,R_s=h A_a. In the noncut case C_n=f(a-1),R_n=V_a+(h-1)f(a-1)<=h A_a. The target U,F are U_s,F_s in both cases. We prove that every minimum is normalized in this way, except that an attempted noncanonical cut-root side may be strictly improved by changing its root to noncut and shifting h,a to h-1,a+1.

### 4.1. Noncut root, or cut root with sufficient pair bound

If v noncut and e=C-f(a-1)>=1, stability gives h<=3+2e<=5e. Hence

    R_v+M C-R_n-M f(a-1)>=M e-h A_a>0.

Equation (4) pays the unrooted term, giving strict improvement at lambda>0. If v=x, C>=A_a+h-1, and for e=C-A_a>=1, h<=e+1<=2e gives the same conclusion for the cut target.

If v cut distinct from x, use H,P',c,d of Section 3. Except when c=1,d>=2, (2) gives C>=A_a: for c>=2,d>=1 strict; for d=0 or c=d=1 equality allowed. For e=C-A_a>=1 the stronger intermediate stability h<=4+2(C-A_c f(d))<=4+2e<=6e pays the marked deficit using M>22 A_r, again strictly for lambda>0.

It remains to examine pair equality in these cases. For coincident marks x=v, C=A_a forces h=1 and U=U_s, and (4) strictly normalizes unless already canonical. For a distinct cut mark with d=0, equality forces C'=1,R_H=A_a, hence P' is a path, h_H=1, and the rooted terminal H attains minimum rooted count. The target has the same U,C and R_v, while its N is no larger and strict unless canonical by the rooted theorem (a terminal triangle or chord option increases N). For a distinct cut mark with c=d=1, equality C=4 forces H a single leaf, P' in the s=1 equality cases just described. If P' is a triangle with tail lengths p,q to x,v, respectively, then h=p+q+2, U=p+6+2q, R_v=2q+8+4p, while U_s=h+3,R_s=4h. Thus U-U_s=1+q, R_s-R_v=2q<=2(U-U_s). If P' is a path plus one leaf, adding H gives a path x-v with two extra leaves, one at v. Moving the first leaf to v decreases U by the number of proper path prefixes containing its attachment and raises R_v by exactly twice that number. Thus R_s-R_v<=2(U-U_s), and (4) pays strictly if U>U_s since M>a-1+2lambda. Equality U=U_s is precisely the target.

For noncut pair equality, use Section 3. In the two-terminal block case first normalize it to a balanced cycle; any noncycle gives strict improvement as noted there. Let its tails to x,v have lengths p,q, h=p+q+1. If its mass is a, its pair count is C=f(a-1), its two rooted counts are A_a. Exact interval counts give U=p+A_a+qC,R_v=q+A_a+pC. Move all q tail vertices to the x tail, placing v in the cycle. This changes neither h,a nor C, decreases U by q(C-1), raises R_v by q(C-1), and decreases N by pq(C-1), as seen by counting intervals on both tails (the cross term is pq C). In (3) the improvement is q(C-1)(p+M-lambda), strict if q>0. For a=2 the terminal triangle is then dominated by the two-leaf star: same U,C, smaller N and R_v. For the s=1 path-plus-leaf case, label the x-v path 0,...,h with the extra leaf at i<h. Then U=2h-i+2,R_v=h+i+2, and the canonical target has U_s=h+3,R_n=2h+1. So R_n-R_v=U-U_s=h-i-1, strictly paid by (4) unless already canonical. The s=0 path is itself canonical. This finishes all the sufficient-pair cases.

### 4.2. The exceptional cut-root case c=1,d>=2

This is the essential new induced obstruction. Here a=c+d>=3, a<=r-1 (other side has positive mass). H is a path rooted at v since mass one implies an end-rooted path; since P is compressed outside x,v, H must be a single edge. Indeed every intermediate vertex of a longer path would be an unmarked degree-two cut in P. Put f=f(a-1), e=C-2f>=0. From C=2C' and the stability for P' we have h<=4+e. Set D=U-U_s. Since U=R_x(P')+C' and P' has marked count h-1, mass a, the rooted bound gives

    D>=f-1+e/2.

Consider two targets for P: S=L(h,a) with cut root at the far attachment, or N=L(h-1,a+1) with noncut marked root in the far cycle at balanced gaps. The latter reduces the actual number of cuts by one and changes root status, preserving the global k,r and order. The relevant target differences are

    U_N-U_s=a,  F_N-F_s=h a-T_a,
    C_S=A_a, C_N=f(a), R_S,R_N<=h A_(a+1).

Define weighted slope advantages of P over these targets:

    G_S=D+lambda(C-A_a),
    G_N=D-a+lambda(C-f(a)).

For a=3, their baseline lower bounds (before +(1/2+lambda)e) are 2-lambda and lambda-1. Choose S for lambda<=3/2, N otherwise. For a=4 the bounds are 4-lambda and 3lambda; choose S for lambda<=1, N otherwise. For a>=5 choose N: f(a-1)-(a+1)>=1 and 2f(a-1)-f(a)>=1, by the formula for f and strict product inequality. In every case the chosen G satisfies

    G>=1/2+(1/2+lambda)e,   lambda<=3G,
    D<=(1+2a)G.

Indeed for S, a=3 or 4 and A_a-2f=1, lambda<=3/2, so D<=G+3/2<=4G. For N, C-f(a)>=1, so D<=G+a<= (1+2a)G. The first inequalities are immediate from the baseline bounds. In particular lambda e<=G. By the sharp rooted theorem at a-1, old minus chosen objective (3) is at least

    M G - (a-1)D - h a - lambda h A_(a+1).

For h<=4+e the last three payments are bounded respectively by 4 A_r G, 4 A_r G, 13 A_r G:
- (a-1)(1+2a)<=2r^2<=4A_r;
- h<=8G, and 8a<=8r<=4A_r for r>=3;
- lambda h<=4lambda+lambda e<=13G, and A_(a+1)<=A_r.

The net gap is >=(M-21A_r)G>0. Thus no minimizer in the long-bridge regime has this exceptional side, for any lambda in the claimed interval. The argument explicitly allows changing actual cut count and root status, but never changes the marked parameter k or r.

Combining the normalized sides with the long bridge gives exactly the terminal-decorated cut paths of the theorem, with the specified root positions. The strict inequalities show every minimizing positive-multiplier graph has this form. At lambda=0 the original induced classification applies separately to actual cut counts k and k-1, so the underlying minimizing graphs are exactly the canonical cut paths, with arbitrary eligible root. Counting connected intervals along the cut path gives the displayed F formulas; multiplying rooted counts at an end cut gives R(S_a); at a noncut terminal mark, use local root count V_a and pair f(a-1) times the external-root choices minus 1, giving R(N_a). Taking the coefficient of k after subtracting T_k gives the exact limiting slope.

## 5. The k=1 boundary and explicit noncut-root witness

At k=1 a noncut root forces c=0. The terminal 2-connected bound minimizes both total and rooted counts on the cycle (edge for order two). At k=1 a cut root forces c=1, all root blocks terminal. Replacing each by its canonical decoration weakly decreases both F,R, strictly in F unless already canonical. When three or more positive groups remain, pair singleton leaves (same graph); whenever two groups a,b>=2 and an exterior group remain, merge them into the canonical mass a+b decoration. The old minus new weighted objective is

    M(T_a T_b-ab)-ab-[a=2]-[b=2]+[a+b=2],
    M=(1+lambda) R_exterior>=2.

Since T_a T_b>=2ab for a,b>=2, this is strictly positive. Pairing leaves first ensures either two groups remain or two such nonsingleton groups can be merged, until two remain. The sole cut persists. Their objective is S_a at k=1; this proves the claimed exact boundary. In particular L(1,r) alone is not always optimal for small lambda (e.g. r=3, lambda=0 gives the three-leaf star with N=11, below cycle N=13).

The eventual envelope genuinely needs noncut roots inside cycles. For r=12, k=K_12=1774, lambda=1, the unique winning candidate is N_5, masses 5,8, root opposite the attachment of C6:

    F=1663665, R=12672, objective=1676337.

Best S is S_4, F=1656435,R=19910, objective=1676345. The difference is only 8 but is exact. The large-k theorem certifies global optimality over all graphs, not merely a restricted-family example.

## 6. Reproducible checks and limitations

[Exact Python diagnostic and reference optimizer](../sims/induced_pareto_agent43.py) counts connected vertex sets by bitset flood fill. All 995 connected graph-atlas graphs (order 2..7, 6780 root instances), 43,749 compressed marked-side stability cases and 306,243 long-side multiplier comparisons, 26,459 random compressed side cases and 185,213 multiplier comparisons, 250,000 pair-product tests PASS. With the k=1 boundary included, the simple endpoint envelope agrees with the full graph atlas at all 1879 rational intersection tests through order 7. This suggests a stronger small-k theorem but is not a proof for arbitrary order. The exact skeleton optimizer, valid throughout the finite window, shares only skeleton enumeration with the non-induced optimizer; induced counts are independent. CLI witness and a small compressed case passed. [Lean 4.36.0-rc2 arithmetic](../sims/InducedParetoArithmetic-agent43.lean) checks six integer polynomial/payment declarations, standard axioms only (no sorryAx); this is not a formal graph proof.

Status: complete analytic companion theorem with all-multiplier exact FPT optimization and uniform O(r^2) cutoff for the explicit endpoint classification, plus sharp pair counts and exact k=1 boundary. Full closed-form classification inside 1<k<K_r remains a worthwhile open strengthening; the algorithm is exact there, albeit exponential in r. Independent companion review and scoped external priority pending.
