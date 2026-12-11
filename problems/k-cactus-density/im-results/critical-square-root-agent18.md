# Exact square-root critical window: spread versus equal-small nested hubs

Agent 18, 2026-12-11, #4317. Author-level analytic companion, not a new original-question count. This closes the explicit finite-placement and degree decision left open by A64's general square-root limiting theorem. It depends on the pure-core and continuous minimax theorems of [A64 lower endpoint](multihub-lower-endpoint-agent64.md), exact blob 041c9e327a00cedfbbccd3327b05942046d42014, and uses the exact forest polynomial of [A64 supercritical endpoint](multihub-supercritical-agent64.md), blob 79979c31de38bf9caf921952abac33c3107e9805. Independent review, priority, effective cutoffs and arithmetic tie exclusion are pending.

## 1. Statement

Fix q>=2, h=q-1, m=n-q, J=q(m-1)-r, E*=binom(q+1,2), and suppose J/sqrt(m)->lambda in (0,infinity). Write w=sqrt(m), B=J+E*, lambda_m=B/w, and

    Q_j = sum_{ell=0}^{m-1-j} (m-1-j)_ell,
    d=ceil(B/q), a=qd-B, 0<=a<q.

Here cap means the maximum number of simple cycles on a surviving edge, and (s)_ell is a falling factorial. Let lambda_q be the unique continuous transition in (sqrt(2q-1),q) established by A64. For every sufficiently large m along the given sequence, ALL minimizers have ordinary core K_m and q independent peripheral hubs, with total surviving hub degree B, and the following exact types.

* If lambda<lambda_q: q-a hubs have the SAME d-element neighborhood S; the remaining a hubs have S minus a single label, with the a omitted labels DISTINCT. Unique type. All maximal anchors are degree-d attachments to an omitted label when a>0, and all degree-d attachments when a=0.
* If lambda>lambda_q: a unique largest hub has neighborhood T of size t=B-hs; ALL h smaller hubs have the SAME size s and IDENTICAL neighborhood S contained in T. The integer s is determined by the strictly convex polynomial rule below. All maximal anchors are the largest attachments to T minus S.
* At lambda=lambda_q: take the exact smaller cap of these two candidate branches (keep both on equality). This lists ALL eventual minimizers, including arithmetic ties. No unproved tie-breaking assertion is needed.

For the asymmetric branch put
    y_m = 1/(lambda_m+sqrt(lambda_m^2-(2q-1))).
Choose any sufficiently small fixed delta>0. Restrict integers s to |s/w-y_m|<=delta. The full cap of its nested type is the polynomial
    R_(k,c) = sum_{ell=0}^c (-1)^ell binom(c,ell) Q_(k+1+ell),
    L_h(s) = (t-1)Q_1
      + sum_{k=1}^h (h)_k sum_{c=1}^k
         [(s)_(k+c) binom(k-1,c-1)/c!]
         * [(t-1-k-c) R_(k,c) + c R_(k,c-1)].                  (1)
On the restricted interval its forward differences are strictly increasing, negative at the left endpoint and positive at the right. Thus the first nonnegative forward difference selects the unique minimizer, or two adjacent minimizers if it is zero. The spread cap is the forced-pair sum (2) below at any indicated maximal anchor. Only a fixed-q polynomial evaluation and a one-dimensional sign test are needed, rather than enumerating incidence multiplicity vectors. Together with A64's full subcritical and supercritical results (blobs f97dce843a5279325c0af25ad68d0b65138e0f95 and 79979c31de38bf9caf921952abac33c3107e9805), the explicit graph structure is now determined throughout every diverging J=o(m), for fixed q.

## 2. Pinned reduction and exact forest count

By the pinned A64 theorem, the core is exactly K_m and hubs independent. Write their neighborhoods S_i, degrees t_i. All subsequential normalized minimizing degrees minimize
    F(x)=max_i x_i product_{j!=i}(1+x_j^2), sum x_i=lambda.
The only limiting branches are balanced x_i=alpha=lambda/q (lambda<=lambda_q, hence 0<alpha<1), or asymmetric t_large/w->x, t_small/w->y, where lambda>=lambda_q,
    x=lambda-hy, y=1/(lambda+sqrt(lambda^2-(2q-1))),
    2xy=1+y^2, y^2<1/(2q-1), x/y>q, xy<1.
All degrees are Theta(w); constants in every O/o estimate below depend on fixed q and a compact neighborhood of the indicated limiting branch. Q_(j+1)/Q_j~1/m for each fixed j.

A cycle through attachment i-y is determined by the other neighbor z in S_i minus {y}, a subset I of other hubs used, and one unordered pair e_j in S_j for each j in I, followed by an ordinary y-z path containing those designated pairs (replace each by its two-edge hub path). Thus
    C_i(y)=sum_{z in S_i-y} sum_{I subset [q]-i} sum_{e_j in binom(S_j,2)}
                    Phi(y,z;(e_j)_{j in I}).                 (2)
If designated pairs repeat, or are not a path forest with endpoint degrees at most one, the term is zero. If a forest contains the whole y-z connection, the term is one if the forest is exactly that path, zero otherwise. For all other valid forests with k=|I| pairs and c nontrivial components internal to the endpoints, contraction and inclusion-exclusion for visiting every internal block gives Phi=2^c R_(k,c). In all cases |Phi|<=2^k Q_(k+1) for m large. An ordinary anchor has O(Q_1) cycles by the same count with no z sum. The hub anchor leading term is wQ_1 x_i product_{j!=i}(1+x_j^2), uniformly in placements.

We use the following elementary counting convention repeatedly. A fixed selected set of k optional pairs is bounded above by ordered choices of 2k endpoint variables, each with O(w) possibilities. The other endpoint z, when summed, adds one variable with O(w) possibilities. Each independent equality of two variables, or equality to a fixed label, cuts the exponent by one: partition the equality graph into free classes and fixed classes. Two distinct elementary equalities among variables and the one fixed endpoint y have rank at least two (inconsistent systems contribute zero). When a changed fixed label v different from y is prescribed in addition to those equalities, it fixes one extra class unless the class is already forced to y, in which case there are no choices. This justifies all relative error counts without any restriction on the size of the overlaps.

## 3. Exact signed single-defect expansion

Fix i,y, put t=|S_i|, s_j=|S_j|, P_j=binom(s_j,2), c_jl=|S_j intersect S_l|. Write
    B_i=(t-1) sum_I 2^k R_(k,k) product_{j in I} P_j,
    gamma_k=2^k R_(k,k)-2^(k-1) R_(k,k-1)
            ~2^(k-1) Q_(k+1)>0 (k>=1),                     (3)
where k=|I|. At k=0 the term in B_i is (t-1)Q_1.
For k>=1 define
    H_(i,k)(y)=sum_{I:|I|=k} [
      sum_{j in I}(s_j-1)(c_ij+(t-2)1_{y in S_j})
                       product_{l in I-j}P_l
      +(t-1)sum_{{j,l} subset I} c_jl(s_j-1)(s_l-1)
                       product_{v in I-{j,l}} P_v ].         (4)
Indeed each elementary coincidence is one pair endpoint meeting y or z, or one endpoint of one pair meeting an endpoint of a different pair. Formula (4) counts their total number with multiplicity across tuples and z. A tuple with zero coincidences has precisely k internal blocks; with exactly one coincidence it has k-1 (either a boundary pair or a two-pair internal path). Hence the exact identity
    C_i(y)=B_i-sum_{k=1}^h gamma_k H_(i,k)(y)+E_i(y).         (5)
Here the correction is a sum supported only on tuples with at least two distinct elementary coincidences. Each summand is bounded by O(Q_(k+1)); by the equality-class count there are O(w^(2k-1)) such tuples, including z. Consequently E_i=O(Q_1/w), and H gamma is O(Q_1).

Crucially, compare two placements at the SAME anchor i,y, with S_i fixed and membership of y unchanged in every other hub. If L individual (hub,label) memberships differ, an unmatched correction tuple must use at least one such fixed changed label different from y and satisfy at least two equality constraints. There are O(L w^(2k-2)) tuples, giving
    |E_i-E'_i|=O(L Q_1/m).                                 (6)
All common tuples have identical correction. This relative estimate is stronger by one scale than the absolute estimate. It is the reason that finite positive square-root ratios can be handled.

## 4. Balanced branch: exact degree and spread rigidity

Assume a sequence of minimizers with all degrees/w->alpha, 0<alpha<1. The reference graph is the spread type in the theorem. Let p count other hubs missing an anchor label y. For this reference p<=1; at a full-degree hub the value p*=1 is attained when a>0, otherwise p*=0. Its cap occurs at such an anchor. To see this, ordinary anchors are negligible, and (3), divided by wQ_1, is a polynomial in the normalized degrees converging together with all derivatives to
    f_i(x)=x_i product_{j!=i}(1+x_j^2).
Interchanging the distinguished degree d with d-1 changes the baseline by
    [A_0+o(1)]Q_1, A_0=(1-alpha^2)(1+alpha^2)^(q-2)>0.
In (4), all normalized degrees and overlaps converge to alpha, and increasing p by one decreases the leading sum of gamma H by a positive constant times Q_1 (already k=1 gives alpha^2 Q_1). The reference has no p>p*, and all full-degree anchors with p=p* are equivalent by symmetry. Thus the indicated anchors and only these attain its cap for large m. Denote that value by C*.

Take a maximum-degree hub i in the minimizer, t>=d. Align it with a full-degree hub of the reference. If delta_j are degree differences from the reference, sum delta_j=0, delta_i=t-d, and sum |delta_j|<=2q(t-d+1), since every actual degree <=t. The mean-value integral applied to the polynomial B_i gives
    (B_i-B_i*)/Q_1=A_0(t-d)+o(t-d+1).
This uses equality of the other partial derivatives at the balanced limit. The bounded O(Q_1) collision terms in (5) imply t-d=O(1). Hence every degree is d+O(1), and the baseline difference is A_0(t-d)Q_1+o(Q_1).

When t>d or a>0 there is some smaller hub, and one can choose y in S_i missing from that hub, so p>=1>=p*. Otherwise p>=0=p*. Since normalized overlaps are bounded above by alpha+o(1), while all reference overlaps converge to alpha, every normalized H term at such an anchor is bounded above in the limit by the reference value. In the membership term this follows by counting h-p instead of h-p*. Therefore t>d makes the cap strictly bigger than C*, impossible. Now t=d. The same comparison shows that at every full-degree hub every label has p<=p*: if p>p*, k=1 alone gives a strict leading gap, all other k have nonnegative limiting gaps, and the baseline difference is o(Q_1). When a=0 this already forces all sets identical.

Suppose a>0. Write a_j=d-s_j>=0 for j!=i, with sum a_j=a, and fix any full-degree hub i. The sets M_j=S_i minus S_j are pairwise disjoint, since p<=1 at every label. Put u_j=|S_j minus S_i|, U=sum u_j. Then
    c_ij=s_j-u_j,
    c_jl=d-a_j-a_l-|(S_j minus S_i) union (S_l minus S_i)|.
Thus ideal overlaps for these degrees, c_ij^0=s_j and c_jl^0=s_j+s_l-d, dominate all actual overlaps. The resulting loss in H, and hence increase of cap, is nonnegative for each k. For k=1 it is at least gamma_1 sum_j(s_j-1)u_j >= c U Q_1/w for a fixed c>0.

Choose j of least positive deficit a_min and choose y in M_j. It is omitted by exactly this hub. Compare with a spread reference using common set S_i, assigning a deficits equal to one, including j, and omitting y from j and distinct other labels from the other deficient hubs. Membership of y is unchanged in every hub; the total number of changed memberships is at most 2U+2a. This reference anchor attains C*. We compare the ideal baseline and H terms at the two bounded deficit vectors.

For B_i, the sum of small degrees is fixed. Taylor expansion about all small degrees d cancels the linear term. The limiting diagonal Hessian minus off-diagonal Hessian of f_i is 2A, where
    A=alpha(1-alpha^2)(1+alpha^2)^(h-2)>0.
Consequently
    B_i-B_i*=A(sum a_j^2-a)Q_1/w+o(Q_1/w).
For h=1 the compared deficit vectors are identical and this formula has zero main difference. For each ideal H_k with all membership indicators equal to one, (4) is a symmetric polynomial in the small degrees of degree at most 2k, with d fixed. Its linear change again cancels; the remaining difference is O(w^(2k-2)), hence after gamma O(Q_1/m). Omitting y at j subtracts from H, and adds to cap, the penalty
    P_j^pen=sum_k gamma_k(d-2)(s_j-1)
                       sum_{I:|I|=k,j in I} product_{l in I-j}P_l.
Divided by Q_1 this is a polynomial in normalized degrees converging with derivatives to alpha x_j product_{l!=j}(1+x_l^2). Its partial derivative at j minus any other partial at the balanced limit is A. The penalty difference is therefore
    P_j^pen-(P_j^pen)*=-A(a_min-1)Q_1/w+o(Q_1/w).
These Taylor estimates have uniform errors because q is fixed, deficits bounded, and all polynomials have bounded degree and convergent normalized coefficients. Combining with the ideal-overlap loss and (6) gives
    C_i(y)-C* >=
       [A(sum a_j^2-a-(a_min-1))+cU] Q_1/w
          +o(Q_1/w)-O((U+1)Q_1/m).                         (7)
The bracket's integer expression is nonnegative and strictly positive if any deficit v>=2: sum a_j(a_j-1)-(a_min-1)>=v(v-1)-(v-1)=(v-1)^2>=1. Thus (7) rules out any deficit >=2 or U>=1, even if U grows. All deficits are zero or one and all neighborhoods inside S_i, with the omissions pairwise disjoint. This proves unique spread and its maximizing-anchor assertion.

## 5. Asymmetric branch: safe anchors and compression

Assume the asymmetric limiting degrees. Write T for the large set, t=|T|~xw; h small sets S_j, sizes s_j~yw. The large hub anchors strictly dominate all small hub anchors at leading order, since
    x(1+y^2)-y(1+x^2)=(x-y)(1-xy)>0.
Ordinary anchors negligible. This persists in all modifications preserving the limits. Since x>qy, T has Theta(w) safe labels outside the union of the small sets.

### Safe anchors
Compare a safe label y with an unsafe label v in T. Transpose y,v on the unsafe anchor to align it with y, which keeps T invariant. In each small set containing v, optional pairs are bijected by v->y on their incident pairs. If none changes the forest term is unchanged. For k selected hubs the leading differing tuples use exactly one changed pair, all other endpoints distinct and avoiding marked labels, and z outside all pairs. The former disjoint internal forest becomes one with one boundary pair at y; its loss is precisely gamma_k>0. For a changed selected hub j there are
    (t-1)(s_j-1) product_{l in I-j}P_l + O(w^(2k-1))
such tuples. All exceptional differing tuples have another marked incidence or coincidence, or z meeting a pair, and number O(w^(2k-1)), by the equality-class count (one fixed incidence already imposed). Their total error is O(Q_1/w). The leading loss is positive for every k, and k=1 alone supplies Theta(Q_1). Hence safe anchors strictly dominate; all safe labels are equivalent.

### Nest all small sets inside T
If a label b outside T belongs to a small set, take u in T safe and different from a fixed safe anchor y. Replace b by u in every small set containing b. By global transposition the new cap at y equals the former optional path count summed over T with u replaced by b. The old minus new difference is precisely the difference of optional path counts between y,u and y,b. The preceding marked argument with the other endpoint fixed (no z summation) now gives positive leading loss at least gamma_1 times sum_{j:b in S_j}(s_j-1)=Theta(Q_1/w). The exceptional counts are O(w^(2k-2)), error O(Q_1/m). The safe anchor remains safe and maximal, contradiction. Thus S_j subset T exactly.

### Compress small sets
For two ordinary labels b,c with incomparable membership sets U,V among the small hubs, replace c by b in all hubs in V minus U, retaining sizes. Align old and new selected pairs by this transposition in the moved hubs. If no moved pair is marked nothing changes. If a moved pair is marked but no unmoved pair is marked, global transposition gives equality after summing z in T minus {y}. Otherwise leading tuples have exactly one moved marked pair and one unmoved marked pair, no other coincidences, z outside the pairs, and all unmarked pair endpoints avoid b,c. An unmoved hub in U minus V has only b, so the two pairs go from disjoint to sharing one endpoint, decreasing the forest term by gamma_k>0. An unmoved hub in U intersect V can use either b or c, and its two classes cancel in pairs by switching this choice, with the same free endpoints and z. There is no unmoved c-only hub. All other differing tuples have an additional marked incidence or coincidence, or z hitting a pair, so number O(w^(2k-2)) rather than the leading Theta(w^(2k-1)). Total error O(Q_1/m). The k=2 comparison with a moved and a U-minus-V hub gives strict loss Theta(Q_1/w), and all higher leading losses are nonnegative. Compression strictly decreases the safe cap, contradiction. The label membership sets must therefore be linearly ordered by inclusion, equivalently the small neighborhoods are nested.

## 6. Equal-small degree rigidity at critical scale

Keep t fixed. Suppose nested sizes s>=u+2; decrease s by one and increase u by one, keeping all sets nested prefixes in T. Put Delta=s-u-1>=1. For selected k small hubs, let D_k(t) be the sum over z in T minus {y} of the forest count of k disjoint pairs, all within T minus {y}; let A_k(t) be the analogous sum with exactly one pair-pair shared endpoint. Both depend only on k,t,m. Thus D_k~2^k tQ_(k+1), A_k~2^(k-1)tQ_(k+1), and eta_k=D_k-A_k>0 for k>=2. The exact safe cap expansion now groups the z-sum before counting collisions:
    C=sum_I D_k(t) product_{j in I}P_j - sum_{k>=2}eta_k F_k + E,
    F_k=sum_{I:|I|=k}sum_{{j,l} subset I}
         c_jl(s_j-1)(s_l-1) product_{v in I-{j,l}}P_v.        (8)
The correction E involves at least two independent pair-pair equalities. A differing tuple must use at least one of the two changed fixed labels and has O(w^(2k-3)) choices. Its z-summed error O(tQ_(k+1)) gives |E-E'|=O(Q_1/m).

The disjoint baseline old minus new equals Delta times the sum over subsets I of all unmodified hubs of
    [D_(|I|+1) - (s-1)u D_(|I|+2)/2] product_{j in I}P_j,
by the exact identities P_s+P_u-P_(s-1)-P_(u+1)=Delta and P_s P_u-P_(s-1)P_(u+1)=-Delta(s-1)u/2. Every bracket is positive for large m: the ratio D_(k+2)/D_(k+1)~2/m and (s-1)u/m->y^2<1. The empty subset already gives Omega(Delta Q_1/w).

The collision term has the favorable sign as well. In nested sets c_jl=min(s_j,s_l). The transferred pair increases its intersection by one; each other size v contributes change
    min(s-1,v)+min(u+1,v)-min(s,v)-min(u,v)>=0.
Thus total intersection increment is >=1. Hold degrees fixed initially and change only intersections in F_k. The coefficient of each c_jl is asymptotic to the same positive constant times w^(2k-2), since all small degrees/w->y. There are finitely many unit changes; hence this operation increases F_k by Omega(w^(2k-2)) for every k>=2. Now change the two degrees, keeping the new intersections fixed. Normalize degrees and overlaps by w; the limiting polynomial F_k/w^(2k-1) is symmetric at the all-equal point, so its two corresponding degree partials agree there. Mean-value integration for the unit transfer gives a change o(w^(2k-2)). Therefore F_k strictly increases. The old minus new collision correction in (8) is nonnegative. The baseline gain dominates the relative remainder, so the original graph could not minimize. All small degrees differ by at most one.

## 7. Eliminate a mixed block, select exact integer

Suppose k of the h small hubs have size s+1, the others s. Nesting forces their sets to be S plus a common label b, or S, respectively. Write t=t_0-k, t_0=B-hs. Change t only on fresh labels outside S plus b, preserving a fixed safe y; all compared scales remain the same. Let A_k be the optional-path count between two safe endpoints, B_k the sum over z in S plus b of (optional count from y,z minus A_k). The safe cap is exactly
    C_k=(t_0-k-1) A_k+B_k.
Each newly available pair is incident to b; at most two such pairs can be used in a path. Thus A_k=a0+k a1+binom(k,2)a2 and B_k=b0+k b1+binom(k,2)b2, by expansion over designated enlarged hubs. When h>=2 the leading asymptotics are
    a1~2sQ_2(1+y^2)^(h-1),
    a2~2s^2Q_3(1+y^2)^(h-2).
Indeed one mandatory new pair is disjoint from the other selected old pairs at leading order. Two designated new pairs form one internal two-edge block with distinct free endpoints, and all other old pairs are disjoint at leading order. Additional equalities cost one factor w, by the counting convention. For b2, the z-summed difference from a safe endpoint is supported only when z hits one of the designated pair endpoints, at most 2p labels for p selected pairs. Hence |b2|=O(s^2Q_3)=o(sQ_2). The exact second difference is
    C_(k+2)-2C_(k+1)+C_k=(t_0-3k-3)a2-2a1+b2.
Divide by 2sQ_2(1+y^2)^(h-2); its limit is
    xy-2(1+y^2)=-3(1+y^2)/2<0.
The mixed block is strictly discretely concave, so every interior k is strictly worse than one endpoint. The case h=1 needs no argument. All smaller sizes must be equal, and nested sets of equal size are identical.

The exact count for this type is (1), the pinned A64 forest polynomial (group by k optional pairs and c path components), valid with no asymptotic assumption. For u=s/w the normalized polynomial L_h(wu)/(wQ_1) converges with every derivative, uniformly on compact intervals, to
    g(u)=(lambda-hu)(1+u^2)^h.
In fact the c=k terms give the product expansion; c<k terms lose at least one power of w. For lambda_m in place of lambda the same coefficient convergence holds with O(1/w) error. The derivative of g has the sign of -1+2lambda u-(2q-1)u^2; its smaller root y is a strict local minimum with positive second derivative. On a sufficiently small fixed interval about y_m, the safe-anchor and largest-hub inequalities persist uniformly and g'' stays strictly positive. Polynomial convergence gives strict convexity of L_h there, including its forward differences and the stated endpoint signs. The minimizing sequence is in this interval by the A64 continuous minimax theorem. The exact integer rule follows. At lambda_q any subsequence of minimizers has a further subsequence tending to one of the two continuous types; both previous rigidity proofs apply. This proves the claimed all-minimizer classification at equality by comparing the two exact caps.

## 8. Reproduction and limits

The new checker critical_square_root18.py exhaustively counts the signed expansion for 180 seeded small anchors (40,712 exact forced-forest tuple comparisons), including repeated pairs and endpoint collisions, and checks 3,400 nested-overlap transfers and the pair-product transfer. Lean CriticalSquareRoot18.lean checks six scalar identities/inequalities, including the deficit gap, min-overlap transfer and strict concavity margin, with only propext, Classical.choice, Quot.sound. These are diagnostics and partial arithmetic formalization; the graph proofs and uniform relative expansions are analytic. No claim of independent proof verification, literature priority, effective uniform cutoff or arithmetic tie exclusion. The original verified k-cactus question count is unchanged.
