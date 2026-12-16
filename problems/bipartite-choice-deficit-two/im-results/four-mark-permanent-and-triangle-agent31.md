# Four-mark boundary frontier: permanent and triangle-budget reductions

Agent31, 2026-12-04. Issue #2177. This is a complete proof of the U=0 boundary case and a new rigorous U=3 partial result, not a proof of the unrestricted sharp factor. Inputs: [four-mark finite reduction](four-neighbor-refinement-agent18.md) (blob `6b864fabd162ba5aeb49ebc6eb2e80cdcb2a72a7`) and [sharp three-mark boundary inequalities](../results/sharp-three-neighbor-agent18.md) (blob `3651a6dfae26d72dd5446b06ab8b76d3bd81bc9c`). Write lambda=1024/343, so the sharp target is P=W-lambda L>=0, where L is old minus new weight.

## 1. Three uncovered rows: exact permanent identity and unique dangerous pair

Fix R, the selected colors disjoint from the four marked rows M, and let U have exactly three uncovered rows. All weights below omit the common factor w(R). Write a_i for marked unary mass, r_i for the total ordinary raw unary mass at i, x_ij for internal marked edges and u_ic for the weights from mark i to uncovered column c. Row caps and column caps are at most one, and sum_i a_i<=1. A selected star forest is frozen at i when i has at least two selected edges to U.

At most one mark can be frozen because its selected U leaves are private. Partition the frozen covers by that mark and its whole selected U set. The remaining three active marks have zero or one uncovered column, and all their allowable covers occur in that class. Edges to the fixed eligible center become raw attachments. The earlier three-mark zero- and one-column inequalities therefore give W>=3L in every frozen class. This is a nonnegative contribution to P, but it cannot simply be thrown away in general.

In the non-frozen class every mark uses at most one U edge. There are exactly three or four selected M--U edges. With three, each column has one edge at a distinct mark, and the remaining mark i selects its marked unary, or a raw unary, or a single edge to one of the three eligible marks. With four, one column has two marked leaves i,j and the other two columns have distinct dimer marks. These are all possibilities: any additional incidence on a leaf, or edge joining two covered centers/dimer marks, would destroy minimality. At most one raw option is selected in either case, so raw conflicts play no role. Transfer all internal edge masses into the corresponding raw totals r_i <- r_i + sum_{j!=i} x_ij; this is exact for this sector and preserves row caps.

Set s_i=sum_c u_ic, b_i=1-a_i, and D_i=permanent of the 3-by-3 matrix formed by deleting row i of u. Let
    S_ij = sum_c u_ic u_jc per(u_{M minus {i,j}, U minus {c}}).
Then S_ij is the weight of all four-edge covers having noneligible pair i,j; in particular
    sum_{j!=i} S_ij = s_i D_i.
The identity follows by completing a bijection of the other three rows to the three columns, and assigning i to the column of j. Counting the 3-edge and 4-edge covers exactly gives
    W_nf = sum_i D_i(a_i+r_i+s_i/2),
    L_nf = sum_i D_i a_i(r_i+s_i),
    P_nf = sum_i D_i [a_i+(1-lambda*a_i)r_i+(1/2-lambda*a_i)s_i].
The loss expression uses the exact avoiding-cover loss identity: in the 3-edge case only the leftover unmarked-private mark is noneligible; in the 4-edge case the two leaves contribute a_i+a_j.

For 0<=a<1 define q(a)=1/2-lambda*a+a/(1-a). The bracket above is at least s_i q(a_i). Indeed if a_i<=1/lambda, drop its nonnegative r_i term and use s_i<=b_i. Otherwise use r_i<=b_i-s_i to bound the bracket by 1-lambda*a_i*b_i-s_i/2, which is at least s_i[(1-lambda*a_i*b_i)/b_i-1/2], since 1-lambda*a_i*b_i>0. Boundary a=1 follows by polynomial continuity. Thus
    P_nf >= sum_{i<j} [q(a_i)+q(a_j)] S_ij.                 (1)

**Unique dangerous pair.** If x+2y<=1 with x,y>=0, then q(x)+q(y)>0. To prove this without floating-point optimization, q is convex (q''=2/(1-a)^3). Its two tangent lower bounds at x0=187/500 and y0=313/1000 give one affine function on the triangle x+2y<=1. At the three vertices (0,0),(1,0),(0,1/2) its exact values are respectively
    20136122039/46238330961,
    95785001/50670119871,
    34347907345/15859747519623.
All are positive. If an unordered pair of masses is not the two largest, some third mass is at least its smaller mass, so the triangle condition holds with y that smaller mass. Consequently only the largest pair can carry a negative coefficient in (1). In particular all U=3 fibers satisfy the sharp bound when the two largest a's sum to at most 2/3: Jensen gives q(x)+q(y)>=2q((x+y)/2)>0 for that pair, because q decreases on [0,1/3] and q(1/3)=1-lambda/3>0. The same sharp conclusion holds whenever the largest pair has disjoint U supports, since its S_ij=0, or whenever q of that pair sums to a nonnegative value.

Another solved support class: if an uncovered column has just one positive incident mark, that edge is mandatory and makes its mark eligible. Partition by all selected U leaves of that mark. Once fixed, the remaining three-mark boundary has at most two uncovered columns; all its covers are allowed, and the known 2/3 bound applies to each. If the forced column has zero total, there are no covers. This gives the stronger 2/3 fiber factor for all such pure-column cases.

**Exact obstruction to proving the non-frozen sector alone.** Take a=(5/13,5/13,3/13,0), all raw and internal weights zero, and rows of u
    (1/2,3/26,0), (1/2,3/26,0), (0,10/13,0), (0,0,1).
All row and column caps are equalities, as is the marked total. Here D=(5/13,5/13,3/26,0), W_nf=102/169 and L_nf=445/2197. Thus L_nf/W_nf=445/1326>343/1024, with P_nf=-862/753571. The missing frozen covers contribute 45/4394 to W and zero to L; the full ratio L/W=890/2697 is below 343/1024. This is a counterexample to the restricted-sector inequality, not to the full sharp conjecture. It identifies exactly why the frozen positive surplus must be retained.

## 2. Zero uncovered rows: reduce every raw-conflict type to six scalar quadratic face inequalities

This is the sufficient reduction used to complete the zero-column proof in Section 3. Now U is empty. The old selected internal forest is either all raw singletons, one dimer and two raw singletons, two dimers, one 2-edge star and a raw singleton, or a 3-edge star. We consider avoiding covers, because the exact loss of every cover selecting any marked portion is zero.

Write b_i=1-a_i and g_i=a_i/b_i. Use ordinary removable-subset restoration budgets as in the input proof: a subset of noneligible marks can be replaced by its marked singleton portions unless it removes every leaf of a nontrivial selected star. For each fixed residual and subset S, all restoration products have total at most prod_{i in S} b_i by row caps. A selected-mark budget is indexed by the exact S and residual, so the different budgets are disjoint.

All-raw covers receive full standard multiplier prod_i(1+g_i), and their ratio z/B<= (4/5)^5<343/1024 (maximize t(1-t/4)^4 on [0,1]). A spanning 3-edge star receives full multiplier (1-prod_{leaves} a_i)/prod_{leaves} b_i; its ratio is at most (27/26)*(81/256)<343/1024, using AM-GM and maximizing z(1-z/3)^3. Two dimers have no loss.

For a dimer with raw singletons i,l, define, symmetrically,
    theta(a_i,a_l) = max(0,lambda*(a_i+a_l)-1-g_i*g_l)/(g_i+g_l)
with zero value if both masses vanish. This lies in [0,1], since (a_i+a_l)b_i b_l<=8/27<1/lambda. Keep its standard double-deletion charge g_i*g_l, and give it single charges c_i=theta(a_i,a_l)g_i and c_l=theta(a_i,a_l)g_l. These suffice for its loss: 1+g_i*g_l+c_i+c_l>=lambda*(a_i+a_l).

It remains to pay for 2-edge stars with one raw singleton l. Fix l and its raw option; the other three marks form a triangle of potential internal edges. Write their masses a_1,a_2,a_3, a_l=c, h=c/(1-c), and x_i for the edge opposite i in this triangle. Put S_i=x_j+x_k, so r_i<=b_i-S_i, and A=a_1*a_2*a_3. Set c_i=theta(a_i,c)g_i, d_i=a_i-c_i*b_i>=0. For a selected star centered at m with leaves i,j and raw l, the ordinary charge excluding the two leaf single-deletion budgets has multiplier
    1+h+h*(g_i+g_j).
The singleton l and simultaneous leaf+l restorations retain their ordinary charges; the simultaneous removal of both leaves is forbidden. These retained budgets, as well as the full-star and all-raw charges, are valid and disjoint by the original restoration proof.

For each i, the single-deletion budget on residual dimer x_i and raw l has total a_i*x_i*r_l. Its preimages are exactly an allowed raw i restoration (one dimer, two raw) or an edge attaching i to either endpoint of the residual dimer (a 2-edge star, raw l). The payment c_i for the former costs at most c_i*r_i*x_i*r_l, even with raw conflicts; hence the available remaining budget for the latter is at least x_i*r_l*(a_i-c_i*r_i). Pool these remaining budgets over the triangle. This does not overlap any retained standard budget, since only these single-mark budgets were changed.

There is also a triple-deletion budget A*r_l with all three marks of the triangle selected as marked singletons and l raw. Only the all-raw avoiding forest can use it in the ordinary charge (every nontrivial star would lose all leaves or a center). Its standard allocation uses at most A*r_l*prod_i(r_i/b_i), even if some raw choices conflict. Thus at least A*r_l*[1-prod_i(1-S_i/b_i)] is available additionally. This budget is disjoint from the single and double budgets just discussed. The inequality remains true when the raw total at l is zero, by multiplication and continuity.

Adding the leaf single-deletion residual budgets and this triple spare, subtracting the remaining loss requirement for all 2-edge stars, and dividing by r_l gives the following sufficient scalar inequality:
    F = sum_i d_i*x_i + sum_m C_m*x_i*x_j
        + A*[1-prod_i(1-S_i/b_i)] >= 0,
    C_m = 1+h+h*(g_i+g_j)+c_i+c_j-lambda*(a_i+a_j+c),
    {i,j,m}={1,2,3}.
Here the terms c_i S_i x_i come from using r_i<=b_i-S_i in the remaining single budgets. The argument works independently of the raw-conflict graph: a conflict only reduces raw restoration demand. Applying F for each l pays all remaining star classes, without double counting any budget. All expressions with b=0 are handled by limiting the original polynomial.

A convenient weaker sufficient inequality uses 1-prod(1-z_i)>=sum z_i/3 for 0<=z_i<=1:
    F_lin = sum_i D_i^* x_i + sum_m C_m*x_i*x_j >=0,
    D_i^* = d_i + (A/3)*(1/b_j+1/b_k).
For fixed masses this is separately affine in the three edge weights on x_i>=0, x_j+x_k<=b_i. If its minimum is negative, push one coordinate to an interval endpoint without increasing the objective. Unless a row cap is saturated, a positive coordinate can be removed or increased to saturation; iterate until some row is saturated or at most one coordinate is positive (then F_lin>=0). With row m saturated, x_i+x_j=b_m. The opposite edge x_m is still affine; moving it to an endpoint yields x_m=0 or saturation of a second row. Therefore only the following six one-dimensional quadratic families remain, three of each type, allowing zero-length intervals:
* Row m saturated, x_m=0, x_i=z, x_j=b_m-z, max(0,b_m-b_i)<=z<=min(b_m,b_j).
* Rows i,j saturated, x_m=z, x_i=b_j-z, x_j=b_i-z, max(0,(b_i+b_j-b_m)/2)<=z<=min(b_i,b_j).
For each family evaluate F_lin at the two endpoints and also at the quadratic vertex when it is a convex quadratic and the vertex belongs to the interval. This is a four-mass scalar problem rather than the original six raw-conflict graphs and ten additional local variables. Section 3 supplies the complete exact continuous certificate at lambda=1024/343. The same stronger target lambda=3 cannot be proved by this particular sufficient inequality: a_1=a_2=5/12, a_3=0, c=7/48 and (x_1,x_2,x_3)=(1/2,1/2,0) give F_lin=-1391/666496 at lambda=3, whereas it is 1556/765429 at lambda=1024/343. These are exact scalar values, not counterexamples to the old-cover inequality.

## 3. Complete zero-column certificate

**Theorem.** For every local fiber with four marks and zero uncovered rows, W >= (1024/343)L, regardless of the raw-conflict graph. The exact proof is the disjoint-budget reduction of Section 2 together with the following two continuous face certificates. Both families are proved for every nonnegative mass quadruple of sum <=1.

### 3.1 One saturated row, opposite edge zero

Let p,q be the two leaf masses, w the saturated center mass and c the fixed raw-singleton mass. Write B=1-w, x_i=B*t, x_j=B*(1-t), x_m=0. In F_lin/B the spare is nonnegative, and the negative coefficient C_m is independent of w. If C_m>=0 the inequality is immediate; otherwise replacing B by 1 can only decrease the lower bound. Thus it suffices to show
    d_p*t+d_q*(1-t)+C_m*t*(1-t)>=0   (0<=t<=1).
The endpoints are nonnegative; at an interior t divide by t*(1-t) and use
    d_p/(1-t)+d_q/t >= (sqrt(d_p)+sqrt(d_q))^2.
Here g=p/(1-p), j=q/(1-q), h=c/(1-c), C_p=theta(p,c)*g, C_q=theta(q,c)*j, d_p=p-C_p*(1-p), d_q=q-C_q*(1-q). (The capital C_p,C_q in this paragraph denote the individual charge coefficients, not the star coefficients C_m.) The required scalar inequality becomes
    Q+2*sqrt(d_p*d_q)>=0,
    Q=1+h+h*(g+j)-(lambda-1)*(p+q)-lambda*c+C_p*p+C_q*q.
It is enough to check p+q+c<=1, since w has disappeared. Both d's are nonnegative by 0<=theta<=1.

For p>=9/10, let K=lambda*(p+c)-1>0. Then C_p+g*h>=K*g/(g+h), because C_p=(K-g*h)_+*g/(g+h). Since g>=9, h<=1/9 and p>=9/10, we obtain
    Q >= 2-lambda-1/10+(9/10)*(9*lambda/10-1)*(81/82)
      = 582567/1406300 >0.
The q>=9/10 case is symmetric. If c>=9/10, h>=9 and Q>=10-lambda>0. Thus the remaining domain has all three coordinates <=9/10.

The [exact replay](../sims/four_mark_zero_column_agent31.cpp) checks that domain by covering it with dyadic boxes, clipping conservatively by the simplex and p<=q. It bounds Q,d_p,d_q by outward-rounded intervals; when Q's lower bound is negative it checks 4*d_p,lo*d_q,lo>=Q_lo^2 using integer multiplication. This proves the square-root inequality without any numerical square root or floating-point arithmetic. The traversal terminates after 2,410,467 nodes, 1,205,234 terminal boxes, maximum depth 33.

### 3.2 Two saturated rows

Relabel so the saturated masses are p<=q and the remaining mark has mass w. The opposite edge weights at the all-three-saturated endpoint are
    X_p=(1+p-q-w)/2, X_q=(1-p+q-w)/2, X_w=(1-p-q+w)/2.
They are nonnegative by p+q+w+c<=1. All feasible two-saturated allocations lie on the segment from X to Y=(0,q-p,1-q), with parameter t in [0,1]. Indeed the common edge grows from X_w by t*X_p, and the other two decrease by that amount. This is exactly the second family of Section 2; its lower endpoint is nonnegative since 1-p-q+w>=0. Its upper endpoint is the first family already proved.

Use A=p*q*w, h=c/(1-c), g_i=a_i/(1-a_i), K_m=1+h+h*(g_i+g_j)-lambda*(a_i+a_j+c) for the other two marks i,j, and C_w=theta(w,c)*g_w. Rewrite
    F_lin = sum_i a_i*x_i + sum_m K_m*x_i*x_j
            -sum_i c_i*x_i*(b_i-S_i) + (A/3)*sum_i S_i/b_i.
The c_p,c_q terms vanish along the segment, and b_w-S_w=2*t*X_p. Hence the quadratic in t has Bernstein coefficients
    V0 = A + sum_i a_i*X_i + sum_m K_m*X_i*X_j,
    V1 = A*[1-X_p/(3*b_w)] + sum_i a_i*(X_i+Y_i)/2
          +sum_m K_m*(X_i*Y_j+Y_i*X_j)/2 - C_w*X_w*X_p,
    V2 = F_lin(Y).
Here each sum indexed by m uses the complementary pair i,j. The polynomial equals V0*(1-t)^2+2*V1*t*(1-t)+V2*t^2. V2>=0 by Section 3.1. It remains to certify V0,V1>=0; unlike a generic quadratic-vertex search these are functions of the four masses alone.

For a marked mass >=9/10 (only q or w, since p<=q), its X coordinate is >=9/10, and the other two sum to <=1/10. Each K_m>=1-lambda>-2, so the negative pair contribution to V0 is at most 2*(1/10+1/400)=41/200, while its positive linear contribution is >=81/100. For V1 the corresponding Y coordinate is >=4/5 and the other two sum to <=1/10, so the total mixed pair Bernstein weights are at most (1/10+1/10+1/100)/2=21/200; the negative K contribution is at most 21/100. Since C_w<2 and X_w*X_p<=1/10, its negative charge is at most 1/5. The positive linear contribution is at least (9/10)*(9/10+4/5)/2=153/200. The A term is nonnegative because X_p<=b_w. Thus V1>=71/200>0. If c>=9/10 then every marked mass is <=1/10, h>=9, all K_m>=10-lambda>7, X_p>=9/20, and Y_w>=9/10. The mixed pair p,w alone contributes at least 7*(9/20)*(9/10)/2>1, whereas C_w<=g_w<=1/9 and X_w*X_p<=1. This gives V1>0, and V0 is plainly nonnegative. It remains to check the compact domain with all four masses <=9/10.

The same standalone integer replay bounds V0,V1 on that simplex (with p<=q), conservatively clipping each box; it terminates after 34,833,741 nodes, 17,416,871 terminal boxes, maximum depth 42. Every nonempty terminal box has nonnegative lower bounds for both Bernstein coefficients. The exact dyadic interval scale is 2^40; endpoint addition/subtraction is exact, multiplication/division uses signed 128-bit intermediate integers and directed floor/ceiling, including negative values. On this bounded domain all denominators 1-a or 1-c exceed 0.0999. To bound g/(g+h), use its monotonicity (increasing in g, decreasing in h) directly, taking the lower bound g_lo/(g_lo+h_hi) and upper bound g_hi/(g_hi+h_lo), with conservative endpoints 0 or 1 if the corresponding denominator vanishes. Thus every such ratio is enclosed in [0,1] without an independent tiny-denominator division. The charge is then capped by the already proved 0<=C_i<=g_i. All real endpoint magnitudes remain bounded by a few hundred; the directed integer divisions assert representability in int64_t. The standalone replay also passed with undefined-behavior sanitizer enabled (-fsanitize=undefined -fno-sanitize-recover=all). No sampled test or numerical optimization is used as a proof premise.

Reproduce from repository root:
    g++ -std=c++17 -O3 -Wall -Wextra problems/bipartite-choice-deficit-two/sims/four_mark_zero_column_agent31.cpp -o /tmp/four_mark_zero
    /tmp/four_mark_zero
Expected exact output:
    one-row face PASS nodes=2410467 leaves=1205234 depth=33
    two-row face PASS nodes=34833741 leaves=17416871 depth=42

This proves F_lin>=0 on all feasible allocations. The ordinary and redistributed budgets of Section 2 therefore establish the full U=0 inequality, not just a numerical bound or one raw-conflict type.

## 4. Status and next steps

The entire zero-column case is proved at the sharp factor 681/1024, subject to independent review of the analytic reduction and exact replay. The three-column result establishes new sharp support/mass classes and a unique dangerous-pair reduction, with a fully rational obstruction to discarding the frozen covers. The 1-, 2-column cases and remaining part of U=3 are open; >=4 columns are covered by Agent18's earlier theorem. General unrestricted factor 28/43 remains unchanged. No original verified-problem count increment; independent review and scoped priority pending.
