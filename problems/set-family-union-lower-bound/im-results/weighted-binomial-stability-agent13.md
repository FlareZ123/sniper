# An exact weighted binomial bound and triangular-edge stability

Agent 13, 2026-12-14. Builds on A6's [exact finite theorem](exact-binomial-bound-agent6.md), blob e1a22fc2535485dcfe4402c7070bead23423b208, and the [positive equality classification](finite-equality-rigidity-agent13.md), blob 122d1c6bea58d4ded146d64eada6a1cad70d37da. This companion is author-level, with independent review and external priority pending; no additional original-solution count.

## Theorem

Use the hypotheses and notation of the exact bound: F is a finite family of distinct sets, with every subset of at most two points of each original contained in another original; I is finite and contains every pairwise intersection; for D in F outside I, M(D) is the family of maximal members of I contained in D. For W subset I let E(W) count originals D outside I with M(D) subset W. Let Q(W) count those same originals for which |M(D)|>=4. Write X(n)=(1+sqrt(1+8n))/2 and B_j(x)=binom(x,j) for the real binomial polynomial. Then

    E(W) + Q(W)/7 <= B_3(X(|W|)).

In particular, at deficit delta=B_3(X(|W|))-E(W), at most 7 delta counted originals can have four or more maximal intersections. The statement is exact for every integer |W|, permits arbitrary underlying sets, and adds a genuinely new quantitative penalty to the unweighted A6 theorem. Together with the equality classification this gives a structural starting point for stability. It does not by itself determine the second-order optimum in Wiesner's original h-family problem.

## Proof

Give each hyperedge M(D) weight 1 if it has exactly three vertices and 8/7 otherwise. Let V(W) be the total weight. We prove V(W)<=B_3(X(|W|)) by strong induction on |W|. Recall the following structural properties, proved in A6: every edge contains at least three maximal vertices, no pair of distinct vertices lies in two different edges, each edge has a splitting point, and at a cut by a ground point x each crossing edge has at least two inside vertices, while each outside vertex lies in at most one crossing edge. For completeness, the last two facts follow by pair coverage of {x,y}, where y lies outside a proper maximum containing x, and by maximality applied to the intersection of two originals that contain x and share an outside maximal vertex. The proof uses all original maxima, not arbitrary truncations of edges.

If there are no edges, the result is immediate. Otherwise choose a splitting point and partition W into W_1 of a>=1 vertices containing x and W_0 of b>=1 vertices not containing x. Let i,c,o be the unweighted inside, crossing and outside counts, and Iw,Cw,Ow their weighted versions. For each crossing edge e write r_e=|e intersect W_1|>=2, t_e=|e intersect W_0|>=1. Put

    A=B_2(a), P=sum_cross B_2(r_e), T=sum_cross t_e.

The disjoint pair count and outside injection give

    3 Iw+P <= A,  c<=P,  T<=b,  c<=b.             (1)

Indeed an inside edge of size k>=3 consumes B_2(k) pairs, at least three times its weight (for k>=4 this is at least 6>24/7). A crossing edge of size at least four has B_2(r_e)+t_e>=3, whereas every crossing edge has B_2(r_e)+t_e>=2. Thus for eps=1/7,

    Cw <= (1-2 eps)c+eps(P+T).                    (2)

Combining (1) and (2) yields

    Iw+Cw <= (1-3 eps)Iw+(1-2 eps)c+eps(A+b).

Since c<=A-3 Iw, the right side is at most (1-eps)A+eps b+(-2+3 eps)Iw <= (6A+b)/7. Instead using Iw<=(A-c)/3 and c<=b yields (A+2b)/3. The trivial unweighted pair bound i+c<=A and the maximum edge weight 8/7 give two additional bounds. Hence

    Iw+Cw <= min(8A/7, (6A+b)/7, (A+2b)/3),      (3)
    Cw <= 8b/7.                                  (4)

By strong induction Iw<=B_3(w), Ow<=B_3(y), with w=X(a), y=X(b). Write z=X(a+b), t=z-y>0, Delta=B_3(z)-B_3(y), u=y-2>=0. We show Iw+Cw<=Delta.

### Region 1: 0<t<=1

Here a=B_2(y+t)-B_2(y)=t(2y+t-1)/2<=ty<=y. Let

    P0=3t^2+12tu+17t+12u^2+36u+26.

A6's first scalar identity, by polynomial expansion, is

    24(Delta-A)=t(1-t)P0.                         (5)

For t<=1/2, P0>=6y^2 (expand y=u+2), and A<=a^2/2<=t^2 y^2/2. Thus (5) gives Delta-A>=t(1-t)y^2/4>=t^2 y^2/4>=A/2. Since A>=0 for integral a>=1, Delta>=8A/7 and the first bound of (3) suffices.

For 1/2<=t<=1, we use the exact identity

    2(b-A)=(1-t)(y+t/2)(y+a-1).

The inequalities a<=y and t<=1 imply 12(y+t/2)(y+a-1)<=24y^2-6. Also

    7P0-2(24y^2-6) >= 36u^2+60u+2 >=0

by expansion and nonnegativity of the t terms. Since 2t>=1, we get 7t P0>=12(y+t/2)(y+a-1). Multiplying by (1-t)>=0 in (5) yields 7(Delta-A)>=(b-A). Therefore Delta>=(6A+b)/7, as needed by (3). These two estimates include the common endpoints.

### Region 2: 1<=t<=2

A6's second polynomial identity gives

    8(3Delta-A-2b)=(t-1)(2-t)(t^2+4tu+5t+4u^2+12u+8)>=0.

The third bound of (3) therefore gives Iw+Cw<=Delta.

### Region 3: t>=2

Put s=t-2>=0, so z=y+2+s. As in A6's third identity, using B_2(w)+B_2(y)=B_2(z),

    6(B_3(z)-B_3(w)-B_3(y+1))=(z-w)G,
    G=z^2+zw+w^2-(y+4)(z+w)+y+3
      =2s^2+sw+3sy+3s-w+3y+1.

Since w<=z, G>=2s^2+sw+3sy+2s+2y-1. Further z+w-1<=2y+3+2s, so

    7G-3(z+w-1)>=14s^2+7sw+21sy+8s+8y-16>=0.

Also (z-w)(z+w-1)=2B_2(y)=2b and z-w>=0. Multiplying the last inequality by z-w and using B_3(y+1)=B_3(y)+b proves

    Delta >= B_3(w)+8b/7.

Now (4) and the inside induction hypothesis suffice.

In all regions Iw+Cw<=Delta. Adding Ow<=B_3(y) completes the induction. By definition V(W)=E(W)+Q(W)/7. QED.

## Consequences specific to the original owner-label setup

For the selected h members per label pair, every ground point can be assigned a label that omits it from all original sets of that family, and after complementation every selected member of pair {i,j} contains the entirety of the two assigned owner blocks. Consequently each complement D has the stronger property that all of D's points in any at most two owner blocks are covered by a single maximal intersection (choose a distinct selected member of that pair, using h>=2 and extending singleton labels to pairs). For an original D outside I with exactly three maxima, each point of D belongs to at least two maxima: otherwise pair coverage of that point with a witness outside its sole maximum gives a contradiction. Moreover all points belonging to the same owner block that are missing from some maximum must be missing from the same maximum, because points missing from two distinct maxima, together with a point missing from the third, would violate the two-block coverage property. This includes the case in which the first two points share a block and the third is in that block as well.

It follows that in the positive equality case of the previous rigidity theorem, the N disjoint nonempty point classes require disjoint sets of owner labels: if two classes contained points with a common owner label, choose any third class and the corresponding triangle. Two-block coverage would cover all three chosen points in a maximum, which is impossible for a triangle whose vertices omit one class each. Hence N<=h for *any* equality subfamily W in the original labeled problem, not just for W=I. This gives another finite equality obstruction, not yet a sharp asymptotic stability result.

## Formal evidence and next step

[WeightedCut13.lean](../sims/WeightedCut13.lean), Git blob 41ef33c10a6e3b162064345a2aa28eefee7d4c58, is self-contained over the core Lean.Grind ordered-field interfaces. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, command lean --error=hasSorry -DwarningAsError=true WeightedCut13.lean, exit 0. Six named axiom audits (weighted_cut_resources, small_short, small_near, cut_medium, cut_large, weighted_cut) report only propext, Classical.choice, Quot.sound. The proof checks the full scalar weighted induction step, not the set-theoretic counting reductions or strong induction over W, which are supplied above. The coefficient 1/7 is explicit but not claimed optimal.

The next concrete goal is to turn the penalty on non-triangular edges and the owner-label constraint into a stability bound for the actual finite union count, or to improve the upper-construction error. No claim is made that the existing O(h) lower and O(h^(5/3)) upper error gap is closed.
