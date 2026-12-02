# Optimal uniform two-shape multiplier strip for rooted connected-subgraph minimization

Agent43, 2026-12-02. Analytic companion strengthening [independent review A](noninduced-sharp-root-review-agent43.md) (exact prior blob 6a8b9fb7231a564b173befe60c39e14cbc34987d). The original Pandey–Ravi non-induced cut-count classification remains separately tracked; this companion is not another original and has not yet been independently reviewed.

## Theorem

Use the prior definitions T_j=j(j+1)/2, u_a=2^a-1, D_a=a for a<=4, and u_a=T_a+a+1, D_a=T_a for a>=5. Put A_a=1+u_a. The canonical rooted L(k,r) is a k-vertex path rooted at its first vertex, with mass-r decoration (star for r<=4, cycle otherwise) at the last. For a+b=r let S_a(k,r) be the same path with mass-a decoration at its root and mass-b decoration at the other end. When k=1 both share the same root. In particular S_1 is the root-leaf fork B from the earlier manuscript. For H rooted at v, k=1+#cut vertices other than v and r=|H|-k, let F count nonempty connected edge-subgraphs and R count those containing v.

For r>=6 define beta=(r-2)/2; for r=5 define beta=3. For every k>=1 and real lambda>=beta, the exact minimum of F+lambda R is attained by L or S_1, with the following sole additional equality case: at r=5, lambda=3 and k>=16, S_2 is also a minimizer. There are no other rooted equality types. The difference S_1-L is

    (lambda+1)B+(lambda-r)(k-1)-d,
    B=u_(r-1)-r, d=D_r-D_(r-1)-1.

Thus the crossover alpha=r-((r+1)B-d)/(k-1+B) enters the strip at precisely

    K'_r = 1+T_(r-2) for r>=6; K'_5=16.

For k>=K'_r, alpha is the exact least nonnegative multiplier at which L minimizes, with ties as specified. For k<K'_r, L uniquely minimizes in the entire strip; the optimum below beta is not asserted. This improves the previous cubic-in-r cutoff to quadratic in r.

The lower edge beta is **uniformly optimal**: for any fixed r>=5 and 0<=lambda<beta, S_2 strictly beats both L and S_1 for all sufficiently large k. At r=5,lambda=3,k=16, all three L,S_1,S_2 tie; for k>16 only S_1,S_2 tie there.

## 1. Two elementary product and slope comparisons

For a+b=r, a<=b write u=u_a,w=u_b,g=u_r-u-w,C=uw-g,delta=D_r-D_a-D_b. The prior review proved C>=delta>=0 for r>=5, C>0; g=r at a=1; and the sharp rooted normalizing threshold theta_a=2^(a-1)-1 for a<=4, a for a>=5. At theta the canonical L is unique for a>=5; for a<=4 the only additional equality is its root-leaf fork (which coincides with L if the marked path has one vertex). We use these established inequalities, not the old strip bound.

For fixed r, both A_a A_b and A_a A_b+D_a+D_b are nondecreasing as a increases to floor(r/2). Indeed for a+1<=b-1:
- If b<=4, both products are 2^r and the D-sum is r.
- If a<=3,b>=5, the product increment is A_a (2 A_(b-1)-A_b)=A_a T_(b-1), using the cyclic polynomial also at b-1=4. It exceeds the loss in D-sum: at b=5 this loss is 10, since D_5-D_4=11 and D_(a+1)-D_a=1; the product increment is at least 20. At b>=6 the loss is b-1, while the product increment is at least 2T_(b-1)>=b-1.
- If a>=4, use A_j=(j^2+3j+4)/2 for j>=4. With p=ab the product is [p^2+(3r+1)p+4r^2+12r+16]/4. The increment of p is b-a-1>0, so the product increment exceeds b-a-1. The loss in D-sum is at most b-a-1 (at a=4 there is an extra +6 increase when passing to D_5).

Since C=A_a A_b-A_r, it follows that C>=B and C-delta>=B-d for all a; C>B whenever r>=6 and a>=2, from the first shift a=1,b=r-1>=5. At r=5 the two splits a=1,2 both have C=delta=10.

The slope comparison lambda(u_a-1)>=g-r holds for lambda>=beta. For r>=6, if a=2, b>=5 then g=2r-2; if a=2,b=4 then g=10, again g-r=r-2. For a=3,b>=5, g=3r-7, and 6 beta>=2r-7. For a=4,b>=5, g=4r-17, and 14 beta>=3r-17. For a>=5, g=ab-1, u_a-1=T_a+a>=2a, so beta(u_a-1)>=a(r-2)>=ab-1-r. For the other small pairs (3,3),(3,4),(4,4) the values of g are 14,14,15 and the bound is immediate at r=6,7,8 respectively. For r=5,a=2 the slope equality occurs exactly at lambda=3.

Subtracting the S_1 objective from S_a gives

    lambda(C-B)+(C-delta)-(B-d)+(lambda(u_a-1)-(g-r))(k-1).

It is positive for r>=6,a>=2 throughout the strip; at r=5 it is 2(lambda-3)(k-1). The k=1 equal splits there describe the same star, not an extra minimizer (C>0,lambda>0). At lambda<beta the a=2 slope is strictly negative. Also S_1-L has negative slope in k for every lambda<beta<r. This proves sharpness once the structural reduction below is established.

## 2. Cyclic graphs have an extra n+1 connected subgraphs

Any connected simple n-vertex graph with a cycle contains a spanning tree T and an edge e not in T. The T-paths between pairs, with singleton paths included, give T_n distinct connected subgraphs. The unicyclic T+e has a unique cycle of length >=3. A spanning tree T' containing e yields n-1 connected tree subgraphs containing e, one of each order 2 through n (grow a connected vertex set from the two endpoints). There is a second spanning tree containing e, by deleting a different cycle edge from T+e, and there is the spanning unicyclic subgraph T+e itself. All n+1 extra subgraphs are distinct and not subgraphs of T. Thus F>=T_n+n+1.

## 3. Exclude every single nonterminal top 2-connected block in the new strip

Let the root lie in a single nonterminal block B of order m=s+t+1, p=s+t>=2, with s other noncuts and t>=1 child cuts; masses a_i>=1, marked path lengths x_i+1. Write A=sum a_i, r=s+A, k0=t+1, k=k0+sum x_i. In the block polynomial the coefficient of a marked set of size j is at least C_j(m)+m, where C_j is the induced st-order interval-complement lower bound from the earlier manuscript. This adds the m distinct spanning trees. The effective multiplier of child i is at least (m+1)lambda, plus a nonnegative unrooted derivative minus one. For r>=6 this is >=2r-4>=r and exceeds every theta_ai (including theta_4=7 at r=6). At r=5,lambda>=3 the lower bound is 12. Thus each child strictly normalizes to L(x_i+1,a_i).

At x=0 let e=R-k0-u_r. The previous root coefficient calculation can retain two positive terms: singleton coefficients >=2p+1, pair coefficients >=m+1, u_ai>=T_ai. Expanding T_r as T_s+sum T_ai+s A+sum_{i<j}a_i a_j gives

    e >= e0+2p sum_i(T_ai-a_i)+m sum_{i<j}a_i a_j,
    e0=tr+T_t+(s+t-1)A.

For t=1, e0=2r+(s-1)(A-1)>=2r. For t>=2, (s+t-1)A-(t-1)r=(r-A)(A-t+1)>=0, so e0>=(2t-1)r+T_t. In particular e0>=k0*r in every case.

Subtract F_L+lambda R_L from the normalized joint objective. All pure triangular terms in x cancel; mixed terms of degree>=2 are nonnegative because the full-block coefficient pays the subtraction of one for each pair from T_k. As before the rooted derivative at x=0 is at least 2h+3, where h=r-a_i>=1; it counts full spanning subgraphs and deletions of each unmarked nonroot vertex, weighted by other root counts. The unrooted derivative minus k0 is at least 1+T_p+s>=4. It is >=5 except when p=2,s=0, where a second child contributes at least one more. Hence each linear coefficient is at least

    5+lambda(2h+2)+u_ai-u_r.

At r>=6, use u_r-u_ai<=h(r+1)-h(h-1)/2+3: the cyclic polynomial for u holds for a_i>=4, and differs from the smaller star values by at most 3. The lower bound at beta is therefore >=r-3h+h(h-1)/2>=r-6>=0. For r=5 use lambda>=3>=r/2 and u_r-u_ai<=r(h+1), the latter immediate from the same cyclic formula or the four small values. So all variable coefficients are nonnegative.

For the constant, with all x=0 the graph has n0=k0+r vertices and contains a cycle. The canonical excess F_L-T_n0 is k0(T_r+1) at r>=5. The extra n0+1 subgraphs of Section 2 give a constant difference at least n0+1+lambda e-k0(T_r+1). The following checks make it strictly positive, except a special case handled directly.

- r=5: e>=5k0, lambda>=3, n0+1=k0+6, T_r+1=16. The difference is >=6.
- r>=6,t=1,A>=2: the extra singleton term is (s+1)A(A-1)>=2(r-1), since (s+1)(A-1)>=r-1. Thus e>=4r-2 and the constant difference is >=r^2-5r+3>0 at beta.
- r>=6,t=1,A=1: the child is a pendant edge, s=r-1,m=r+1. Directly F>=m^2+1+1+(1+T_(m-1)+m)=3T_r+2r+5=F_L(2,r); e>0 and lambda>0 make it strict.
- r>=6,t=2: a_1 a_2>=A-1 and m(A-1)=(r-A+3)(A-1)>=r+1; the difference is (A-2)(r-A+2)>=0. Therefore e>=4r+4, and twice the constant difference is at least (r-6)(r+1)>=0. At r=6 equality in both lower bounds is impossible: equality in the product bound requires A=2, but then e0-(3r+3)=(r-A)(A-1)>0. Thus strict.
- r>=6,t>=3: m sum pairs >=(t+1)binom(t,2)>=12, so e>=(2t-1)r+T_t+12. Even without the n0+1 cyclic bonus, quadrupling lambda e-k0(T_r+1) gives at beta at least

    2X^2 Y+2X^2+X Y^2+21XY+32X+4Y^2+36Y+32>0,

where X=r-6,Y=t-3. This is the expansion of (r-2)(2(2t-1)r+t(t+1)+24)-2(t+1)(r(r+1)+2).

Thus F+lambda R exceeds the canonical L objective for every single nonterminal top block, including all x_i>=0. No such block can be optimal in the strip.

## 4. Root cuts, terminal blocks and the bridge induction

We prove the theorem by induction on k+r. For a root with several incident blocks partition them into two nonempty groups of masses a<=b, marked lengths x+1,y+1, with x+y=k-1. The multiplier of a child is (lambda+1)R_other-1. For r>=6, lambda>=beta, it is at least 2lambda+1>=r-1. This is enough for all theta except a mass-four child when r=6,7; its other mass is >=2 so the multiplier is at least 4(lambda+1)-1>7. For r>=8, if the bound is exactly 7 and a mass-four child, again the other mass is >=4 and the actual multiplier exceeds 7. A multiplier equal to theta for mass>=5 has unique L. Thus each group normalizes strictly unless already canonical. For r=5,lambda>=3 the only possible noncanonical equality is a mass-four group with multiplier exactly 7; that requires the other group to be a single edge (root count 2) and lambda=3. The equality fork in that mass-four child together with the extra edge is S_2(k,5), already in the stated list.

For two canonical groups, using the exact split identity from the prior review, excess over L is

    (lambda+1)C-delta+(lambda*w-g)x+(lambda*u-g)y+lambda*x*y.

At fixed x+y=k-1, moving all x to y changes the excess by lambda(w-u)x+lambda*x*y>=0 (old minus new). The new graph is S_a. Equality with x>0 only when a=b and y=0, which describes the same rooted shape upon swapping the equal-mass arms. Section 1 reduces S_a to S_1 with the exact exception at r=5. This covers all cut roots and preserves the marked cut count.

A single terminal block with no child cuts is dominated strictly by L unless already canonical, by the cycle and star comparison in the earlier manuscript. A root incident to just a bridge has a child with the same r, one less k, multiplier lambda+1. The induction hypothesis gives L or a split S_a there. The former yields L. The latter is a split delayed by one bridge. More generally, if a split of masses a,b is delayed by j bridges, 0<=j<=q=k-1, repeated use of R=1+R_child, F=1+R_child+F_child gives its excess over L as

    Q(j)=(lambda+j+1)C-delta+((lambda+j)u-g)(q-j).

For 0<j<q this is strictly above the chord between Q(0),Q(q), by u*j*(q-j)>0. The value Q(q)=(lambda+q+1)C-delta is positive. Thus every delayed split j>=1 is strictly worse than min(L,S_a), including j=q. Consequently only immediate splits can minimize. Together with Section 3, this completes the induction.

## 5. Exact crossover and sharpness

Using R_L=k+u_r, F_L=T_k+k u_r+D_r, and

    R_Sa=A_a(k+u_b),
    F_Sa=T_k+k(u_a+u_b)+u_a u_b+D_a+D_b,

the S_1-L difference is the expression in the theorem. Its root alpha lies at least beta iff (r-beta)(k-1)>=(beta+1)B-d. For r>=6, B=T_(r-1),d=r-1, and multiplying by four shows the right-minus-left difference equals (r+2)[(r-1)(r-2)-2(k-1)]. Thus the crossover begins at exactly k=1+T_(r-2). For r=5 the inequality becomes 2(k-1)>=30. Below any such crossover, S_1 strictly beats L even if the lambda falls outside the proven strip. Hence the least multiplier threshold is exact, not merely sufficient. The S_2 comparison in Section 1 proves uniform optimality of the lower edge and the r=5 boundary ties. For r>=6 every S_2-S_1 constant is positive at beta, so no additional tie occurs at the lower edge.

## 6. Independent diagnostic and Lean arithmetic

[Exact Python diagnostic](../sims/noninduced_optimal_strip_agent43.py), importing the previous independent partition-Mobius counter: 995 atlas graphs with 5555 rooted instances in the new r>=5 strip, 1826 eligible seeded random rooted block graphs, 48 explicitly constructed near-crossover rooted graphs, 62496 mass-split comparisons, 2410624 top-block estimates, 124744 linear bounds and 2480 crossover identities all PASS. The affine comparisons are at the strip endpoints and crossover. The finite checks are not premises of the proof. [Lean 4.36.0-rc2 arithmetic](../sims/NoninducedOptimalStrip-agent43.lean) checks seven named integer polynomial declarations: mass/pair surplus, one/two/many-child constant payments, delayed-split chord identity, quadratic crossover. Only propext, Classical.choice, Quot.sound are reported, no sorryAx. The graph combinatorics is proved analytically above, not claimed formalized.

**Remaining frontier:** below beta the simple two-shape minimum is provably false. Full rooted Pareto minimization at smaller multipliers may allow many endpoint mass splits or a noncut root in a terminal cycle. That is a distinct companion problem, not an unresolved gap in the original global classification or this optimal strip.
