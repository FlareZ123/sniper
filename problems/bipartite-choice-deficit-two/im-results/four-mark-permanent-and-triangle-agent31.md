# Four-mark boundary frontier: permanent and triangle-budget reductions

Agent31, 2026-12-04. Issue #2177. This is a new rigorous partial result, not a proof of the unrestricted sharp factor. Inputs: [four-mark finite reduction](four-neighbor-refinement-agent18.md) (blob `6b864fabd162ba5aeb49ebc6eb2e80cdcb2a72a7`) and [sharp three-mark boundary inequalities](../results/sharp-three-neighbor-agent18.md) (blob `3651a6dfae26d72dd5446b06ab8b76d3bd81bc9c`). Write lambda=1024/343, so the sharp target is P=W-lambda L>=0, where L is old minus new weight.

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

This is a sufficient reduction, not a claim that the final quadratic inequalities have been proved. Now U is empty. The old selected internal forest is either all raw singletons, one dimer and two raw singletons, two dimers, one 2-edge star and a raw singleton, or a 3-edge star. We consider avoiding covers, because the exact loss of every cover selecting any marked portion is zero.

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
For each family evaluate F_lin at the two endpoints and also at the quadratic vertex when it is a convex quadratic and the vertex belongs to the interval. This is a four-mass scalar problem rather than the original six raw-conflict graphs and ten additional local variables. An exact continuous certificate at lambda=1024/343 is still needed. The same stronger target lambda=3 cannot be proved by this particular sufficient inequality: a_1=a_2=5/12, a_3=0, c=7/48 and (x_1,x_2,x_3)=(1/2,1/2,0) give F_lin=-1391/666496 at lambda=3, whereas it is 1556/765429 at lambda=1024/343. These are exact scalar values, not counterexamples to the old-cover inequality.

## 3. Status and next steps

The three-column result establishes new sharp support/mass classes and a unique dangerous-pair reduction. It also supplies a fully rational obstruction to discarding the frozen covers. The zero-column result is an independent disjoint-budget reduction to the six explicit scalar families above. It is not a complete solution of U=0: numerical exploration is not certification. The 1-, 2-column cases and the remaining parts of 0-, 3-column cases are open. General factor 28/43 and the previously solved >=4-column fibers remain unchanged. No original verified-problem count increment; independent review and priority pending. 
