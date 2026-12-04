# Actual-column reserve: sharp one-column sector for four marks

Agent31, 2026-12-04, #2177. This is a new complete sector theorem, not the unrestricted four-mark theorem. It extends the [zero-column and three-column work](four-mark-permanent-and-triangle-agent31.md) and uses the ordinary disjoint restoration budgets of [Agent18](four-neighbor-refinement-agent18.md). Write lambda=1024/343, t=sum a_i<=1, b_i=1-a_i, g_i=a_i/b_i. All boundary row/column caps are one or less. Fix the residual selection R and exactly one uncovered unmarked row U. Its incident weights to marks are u_i, sum u_i<=1.

## 1. Sector and statement

Let A be the following class of local old covers:
* If U has selected degree one, its marked endpoint m is eligible, and every selected internal marked edge, if any, joins another mark as a leaf to m. Other marks choose unary raw or marked private portions.
* If U has selected degree at least two, there is no selected internal marked edge; every mark not a selected U leaf chooses a unary raw or marked portion.

Then W_A >= lambda L_A for arbitrary raw-conflict types and arbitrary available internal edge weights. This proves the full one-column boundary inequality whenever there are no available positive internal marked edges. More generally the sector includes all covers whose only selected nontrivial local component contains U. The complementary sector has a disjoint internal dimer or two-edge star; it is NOT covered by this theorem.

Replacement of a noneligible mark by its marked singleton (or simultaneous replacements not removing every selected leaf of a star) preserves A. All ordinary budgets are therefore valid within A. An avoiding cover with degree-one U has exactly three noneligible marks and all of them are freely simultaneously removable (the U leaf remains covered). If U has degree 2,3,4, all four marks are noneligible and the only complete marked leaf group is the U-leaf set.

## 2. New actual-column reserves

For a pair i,j, let k,l be the other two marks, B=b_k*b_l and G=1+g_i+g_j. The ordinary multiplier for a degree-two U-star with leaves i,j and two raw singletons is G/B. Put
    D_ij=(lambda*t-G/B)_+.
If D_ij=0 or either u_i,u_j=0, set e_ij=0. Otherwise G<lambda*t<3 and define the symmetric reserve
    e_ij = D_ij/(1/u_i+1/u_j-1/b_i-1/b_j).
Since u_i+u_j<=1, the denominator is >=4-(1/b_i+1/b_j)=3-G>0. Define also e^0_ij=D_ij/(3-G) on the active domain, zero elsewhere. Thus e_ij<=e^0_ij.

Use the following modification to the ordinary single-removal budget for i. The residual must have the U--j dimer and the other two marks raw singletons; i selects its marked portion. Every allowable restoration receives coefficient g_i-e_ij/b_i, with extra e_ij/u_i on the exceptional restoration of i to U. The exceptional edge has exactly weight u_i (aggregate by support), and all restoration weights sum to <=b_i. The total allocation is therefore <=a_i. The proof of the cap 0<=e_ij<=a_i,a_j is in Section 4. No other single budget, or any multiple-removal budget, is modified.

For a degree-two U-star on i,j, both leaf single-removal residuals have precisely the required form. The multiplier gains
    e_ij*(1/u_i+1/u_j-1/b_i-1/b_j)=D_ij
when active, so its final multiplier is >=lambda*t. A cover with U degree at least three has no modified budget: deleting one leaf still leaves at least two U leaves. A cover with U degree one at m has three noneligible marks, and any reduced charge is at most e_im/b_i. (In particular, when it has two or more internal attachments none of its single removals leaves the required dimer.) Its standard multiplier is prod_{i!=m} 1/b_i. Thus it remains sufficient to prove
    sum_{i!=m} e_im/b_i <= M_m,
    M_m=prod_{i!=m} 1/b_i-lambda*(t-a_m).                 (1)
The margin M_m is nonnegative, since z*prod_{i!=m} b_i<=z*(1-z/3)^3<=81/256<1/lambda, where z=t-a_m.

## 3. Analytic proof of the actual-reserve sum

The crucial point is to use the real U-column capacity, not the separate worst case for every pair. First prove each individual e^0_im/b_i <= M_m. On an active pair with x=a_i,y=a_m,z=a_k+a_l, multiply the comparison by b_i*(3-G)*B. It becomes
    lambda*B*[t+(3-G)*(1-x)*(t-y)] <= 3.
By AM-GM B<=(1-z/2)^2. Write v=x+z and A=(1-x)*v. The square bracket is
    H=3A+y-A*y/(1-y).
For fixed x,z this is concave in y on [0,1-v]. If A>=v^2, its maximum is 1-2*sqrt(A)+4A, at y=1-sqrt(A). Since 0<=A<=(1+z)^2/4, the maximum over A is at one endpoint (the derivative is increasing through its unique minimum); hence H<=1+z+z^2. If A<=v^2 the maximum is at y=1-v, where
    H=x+3v-4*x*v=4*x*(1-x-z)+3*z<=1+z+z^2.
Limits at v=0 or y=1 are harmless. Consequently
    B*H <= (1-z/2)^2*(1+z+z^2) <= 1029/1024 = 3/lambda.
The final maximum occurs at z=1/4: its derivative is z*(1-z/2)*(1-4*z)/2. This proves the individual comparison, including the equality masses x=y=3/8,z=1/4.

Now let K=1+G for an active pair. Then K>=7/3. Indeed if G<=4/3, the pair sum s=x+y satisfies s<=2/7 by G>=(2+s)/(2-s). With complementary total t-s,
    lambda*t*B <= lambda*t*(1-(t-s)/2)^2
                  <= lambda*(2+s)^3/27 <= (2+s)/(2-s) <= G.
The middle maximum of t*(1+s/2-t/2)^2 is attained at t=(2+s)/3 (or use the larger interval 0<=t<=2+s). The following inequality uses s<=2/7 and the increasing function (2+s)^2*(2-s) there:
    lambda*(2+s)^2*(2-s) <= lambda*3072/343 <27.
This contradicts activity D>0.

For 0<=x,y and x+y<=1 define
    f_K(x,y)=(4-K)*x*y/(x+y-K*x*y).
Set zero at x=y=0. The denominator is positive off the origin for K<4. The actual reserve is exactly e_im=e^0_im*f_K(u_i,u_m). The derivative with respect to K has the sign of 4*x*y-(x+y)<=0. Hence active factors are at most f_{7/3}. Fix y=u_m. For x in [0,1-y], f_{7/3}(x,y) is increasing and is concave in x when 1-(7/3)*y>=0, convex otherwise, as follows by twice differentiating the linear-fractional expression. In the convex case, the sum over three nonnegative x_i of total <=1-y is at most f_{7/3}(1-y,y)<=1 (convex functions on the simplex attain a maximum at some vertex). In the concave case Jensen gives
    sum_i f_{7/3}(x_i,y) <= 3*f_{7/3}((1-y)/3,y) <=1.
The last inequality is exactly 22*y^2-16*y+3>=0, whose discriminant is -8 and leading coefficient positive. These arguments also cover zero y or zero x by continuity.

Combining the individual margin comparison with the sum of these actual factors proves (1):
    sum_{i!=m} e_im/b_i <= M_m*sum_{i!=m} f_{7/3}(u_i,u_m) <= M_m.
This is the new reserve principle. The earlier uniform per-pair reserves can overdraw the three-noneligible budget: their separate maxima need not be simultaneously realizable in a column. The argument here is exact, with no numerical optimization in the proof.

## 4. Reserve cap and non-bad stars

For active pair sum s=x+y, product p=xy, complementary total v=t-s, put A=1-s+p, C=2-3s+4p, B=b_k*b_l. Then G=(1-p)/A, 3-G=C/A, so e^0<=5p/4 is equivalent to
    (5/4)*p*C*B-lambda*t*A*B+(1-p)>=0.
The expression can be checked at B=(1-v/2)^2: if its coefficient on B is nonnegative it is trivially positive at every B, otherwise its minimum is at this upper bound. Set s=t*z, v=t*(1-z), p=s*s*w/4, with (t,z,w) in [0,1]^3. The [exact integer interval replay](../sims/four_mark_one_column_reserve_agent31.cpp) proves this polynomial nonnegative on the whole cube: 887,649 nodes, 443,825 terminal boxes, depth 34. This is stronger than the needed cap. Activity gives G<3, so each of x,y<2/3; consequently 5xy/4<=min(x,y). The actual reserve also obeys this cap.

For degree-three U-star with fourth mark raw, the standard multiplier is (1-product of the three leaf masses)/prod_all b_i. The loss-to-multiplier ratio is at most
    (s+c)*(1-c)*(1-s/3)^3/(1-(s/3)^3)
    <= (1+s)^2*(1-s/3)^3/[4*(1-(s/3)^3)],
where s is the leaf total, c is the other mark, and we used AM-GM separately on the leaf complements and leaf masses, then maximized the quadratic (s+c)(1-c) on 0<=c<=1-s. The exact replay proves
    4*(1-(s/3)^3)-lambda*(1+s)^2*(1-s/3)^3>=0
on [0,1]: 105 nodes, 53 terminal boxes, depth 7. A degree-four U-star has ratio <= (4/5)^5/(1-1/256)<343/1024 by the ordinary AM-GM bound. This completes all non-bad stars without an overlarge crude factor 27/26.

All budgets are disjoint by exact marked selection and residual forest. For each avoiding cover in A the resulting multiplier is >=lambda times its noneligible mass. Summing proves W_A>=lambda L_A. Raw conflicts only remove restoration options and never invalidate a removal, so no restriction on the six possible raw-conflict graphs was needed. Zero weights and b_i=0 follow by continuity.

## 5. Scope, exact obstruction and reproduction

The one-column sector complementary to A has a disjoint internal dimer or 2-edge star among marked vertices. It cannot itself satisfy the sharp bound in general. An exact example is a=(5/13,5/13,3/13,0), U weights (3/26,3/26,10/13,0), internal edges x_14=x_24=1/2, all others and raw weights zero. The complementary sector has W=102/169,L=445/2197, ratio L/W=445/1326>343/1024. This is the same permanent obstruction from the three-column analysis, with a zero-mass mark supplying the extra center. The full model is covered by the three-positive-mark theorem (zero mark), so it is NOT a counterexample to the full sharp factor. The remaining proof must retain suitable surplus from A rather than prove the two sectors separately.

For exact replay from repository root:
    g++ -std=c++17 -O3 -Wall -Wextra problems/bipartite-choice-deficit-two/sims/four_mark_one_column_reserve_agent31.cpp -o /tmp/four_mark_one_reserve
    /tmp/four_mark_one_reserve
Output:
    reserve cap PASS nodes=887649 leaves=443825 depth=34
    triple-leaf charge PASS nodes=105 leaves=53 depth=7
The arithmetic is the same directed 2^40 dyadic enclosure used in the zero-column proof, with representability assertions and no floating calculations; the run also passes undefined-behavior sanitizer. No novel original solution is claimed. Independent review/priority pending.
