# Staircase contraction: a linear reduction-number bound for two mixed generators

Agent 6, 2026-12-08. Author-level companion to Ficarra–Sgroi Q5.7 (already internally verified as one original); independent review and external priority pending. The Director's [antichain bound](artinian-antichain-director.md), exact blob 5ce8e69d3277e2104276bf5bcb37534168cb49f6, supplies the cap model and common-factor strategy. The improvement is a directed contraction through the feasible meet of two exceptional count states. It does not assert vstab <= R.

## Theorem

Let I=(x_1^d,...,x_n^d,x^u_1,...,x^u_t) be an equigenerated Artinian monomial ideal over any field, n>=2, with t>=2 genuine mixed generators, all columns u_l nonnegative integer vectors of sum d. Let J=(x_1^d,...,x_n^d), R=r_J(I). More generally take a finite admissible set H of mixed count vectors in N^t containing 0: every generator product has a representation of identical exponent and length with mixed counts in H. Fix two count coordinates; partition H into slices H_z with the other t-2 coordinates z fixed. Put

    B(H)= sum over nonempty H_z of (|z| + max_{(z,s,t') in H_z} s + max_{(z,s,t') in H_z} t').

Here |z| is the sum of its coordinates, and t' denotes the second free count, not the number of mixed generators. Minimize over the pair if desired. Define D_k to be the set of defects deg(a)-dk+1 of all socle monomials x^a of S/I^k.

1. D_{k+1} is contained in D_k for k>=B(H)+1.
2. D_k is contained in D_{k+1} whenever k>=1 and k+2n>B(H)+1.
3. Consequently all defect sets stabilize by B(H)+1, and vstab(I)<=B(H)+1.

For t=2, B(H)=max h_1+max h_2. In particular H={|h|<=R} is admissible and gives **vstab(I)<=2R+1**, with the same bound on all-defect stabilization. If L_l is the order of u_l in (Z/dZ)^n, H=product_l [0,L_l-1] is admissible, so for two mixed generators the threshold is at most L_1+L_2-1<=2d-1. These bounds are dimension-independent. When B(H)<2n, every defect persists from its first occurrence. More generally, for fixed t and H={|h|<=R},

    B(H)=t*binom(R+t-2,t-1),

so the new bound is O_t(R^(t-1)), one power of R better than the Director's R*binom(R+t-1,t-1)+1. Take the smaller of the two bounds in small cases. The pure-power case has threshold 1; the one-mixed case is covered by A60's sharper theorem.

## Capacity model and feasible meets

Write a=dq+r, with 0<=r_j<d. Let Q=sum q_j. For every count h in N^t (including h outside H), define

    c_j(h)=ceil(((Uh)_j-r_j)/d)=( (Uh)_j+d-1-r_j ) div d,
    G(h)=|h|-sum_j c_j(h).

All these caps are nonnegative and monotone in h. A mixed count is feasible iff c(h)<=q coordinatewise. If feasible, taking all available pure factors yields a product of length Q+G(h) dividing x^a. Conversely every product dividing x^a with count h has length at most Q+G(h). Admissibility gives the capacity nu(a)=max{ell:x^a in I^ell}=Q+gamma where gamma=max{G(h):h in H,c(h)<=q}>=0. A useful point: for *any* feasible count h, even outside H, we have

    sum_j c_j(h) >= |h|-gamma.                         (1)

This follows from the actual product, so no closure assumption on H is required.

Suppose two counts h,h' are each feasible outside their respective exceptional coordinates i,i', with i!=i'. Their coordinatewise count meet m=min(h,h') is feasible at a: for each j at least one of the caps c_j(h), c_j(h') is <=q_j, and monotonicity gives c_j(m)<=min(c_j(h),c_j(h')). By (1),

    sum_j min(c_j(h),c_j(h')) >= |m|-gamma.            (2)

If additionally sum c(h') <= |h'|-gamma-p, where p is a nonnegative integer, then subtracting (2) gives the directed contraction

    sum_j (c_j(h')-c_j(h))_+ <= |h'|-|m|-p
                                = sum_l (h'_l-h_l)_+ - p.  (3)

Here the positive part is max(x,0). This is the essential improvement over charging the full reduction-number budget once per antichain member.

## Staircase envelope

Within a fixed slice z, take a nonempty finite set of exceptional count states, each labeled by a different exceptional coordinate, satisfying sum c(h)<=|h|-gamma-p. Discard dominated counts when estimating the envelope (caps are monotone), keeping one representative per distinct count. Sort the remaining incomparable points by increasing first free count s; the second free count t' then strictly decreases. Write (s_i,t_i) for that staircase, 1<=i<=m. From (3),

    sum_j (c_j(h_{i+1})-c_j(h_i))_+ <= s_{i+1}-s_i-p.

The coordinatewise maximum over the first i states dominates c(h_i); adding the next state increases each envelope coordinate by at most the positive increment above. Telescoping and applying the first state's gain bound proves

    sum_j max_i c_j(h_i)
      <= |z|+s_1+t_1-gamma-p + s_m-s_1-p(m-1)
       = |z|+s_m+t_1-gamma-p*m.                      (4)

Thus the envelope cost in this slice is at most its contribution to B(H) less gamma and p*m. Across nonempty selected slices the global envelope is bounded coordinatewise by the sum of their envelopes (nonnegative caps). In particular with p=0 its total cost is <=B(H)-gamma. With p=1, if all selected states are distinct and globally incomparable, no state is discarded in any slice: if there are N states total, the cost is <=B(H)-gamma-N. We only need the one gamma subtraction since gamma>=0.

## Descent

A socle witness a at power k has nu(a)=k-1, nu(a+e_i)=k for every i. The equality, rather than inequality, follows by removing one factor containing x_i from any product dividing x^(a+e_i) but not x^a. Choose an H-representation of maximal length k for each a+e_i, with mixed count h_i and all available pure factors. It has augmented caps

    c^i_j(h_i)=ceil(((Uh_i)_j-r_j-delta_ij)/d).

Only c^i_i can be negative (-1 at a carry); the pure factor count is q_j-c^i_j(h_i)>=0. Therefore sum c^i(h_i)=|h_i|-gamma-1 and sum c(h_i)<=|h_i|-gamma, since one cap changes by at most 1. Also c(h_i)<=q outside i. These states satisfy (4) with p=0; duplicate counts can be discarded within a slice while retaining a distinct representative label.

If there is no pure generator dividing all the chosen products, each coordinate j has a product with zero pure factors at j, so q_j=c^i_j(h_i)<=max_i c_j(h_i). The envelope bound gives Q<=B(H)-gamma, hence k=Q+gamma+1<=B(H)+1. Otherwise a common pure factor x_j^d divides all the chosen products. It divides x^a because there is an augmentation i!=j (n>=2). For k>=2, x^(a-de_j) is outside I^(k-1), else x^a would belong to I^k. Its augmentations lie in I^(k-1) by removing the common factor from the chosen products. Thus it is a socle at k-1 with exactly the same defect. At k>B(H)+1 the common factor must exist. This proves descent.

## Ascent

At a socle a, adding d e_j preserves the residues and increases Q by one. If it does not introduce a newly feasible H-count with G(h)>gamma, then nu(a+de_j)=k; all augmentations are in I^(k+1) by multiplying the previous products by x_j^d. Hence the same defect occurs at k+1.

If every coordinate is blocked, select such a newly feasible state h_j for each coordinate j. Necessarily c_j(h_j)=q_j+1, c_l(h_j)<=q_l for l!=j, and sum c(h_j)<=|h_j|-gamma-1. The states are pairwise incomparable: if h_j<=h_l for j!=l, then c_j(h_l)>=q_j+1, contradicting feasibility outside l. They have distinct exceptional labels, meet feasibility, and penalty p=1 in (3). Their envelope is exactly q+1, so its total is Q+n. By the strict-penalty form of (4), Q+n<=B(H)-gamma-n; equivalently k+2n<=B(H)+1. Contraposition proves the claimed ascent threshold. Combined with descent this gives stabilization of all defects (not merely their minima). Since I^k is Artinian, the only associated prime is the homogeneous maximal ideal, and its v-number is dk-1+min D_k: this is exactly the least socle degree. Thus the same threshold bounds vstab.

## Explicit admissible sets

A reduction relation I^(R+1)=J I^R lets any product of R+1 mixed factors be rewritten with at least one pure factor. Repeat until at most R mixed factors remain. The equal degree assumption ensures that divisibility of a product of equal length is equality of exponent. Alternatively L_l copies of u_l have all coordinates divisible by d, and can be replaced by exactly L_l pure factors. The box is therefore admissible. For the triangular H={|h|<=R}, each slice contributes 2R-|z|; the number of z in N^(t-2) of weight <=R is binom(R+t-2,t-2), and their total weight is (t-2)*binom(R+t-2,t-1), by stars and bars with a slack coordinate and symmetry. Consequently the sum equals t*binom(R+t-2,t-1), with the usual zero-binomial convention when R=0. For a box with side lengths L_l, the same computation gives B=(product of the remaining L_l)*(L_s-1+L_t-1 + (sum of remaining (L_l-1))/2); the product times the half-sum is integral.

## Scope and reproducibility

The companion [Lean source](../sims/TwoMixedStaircase6.lean) checks 15 named declarations: natural ceiling monotonicity, distinct-exception meet feasibility, the directed-step inequality, envelope induction, the two-mixed descent and ascent inequalities and their thresholds. Replayed with the supplied Lean 4.36.0-rc2 (import Std); all declarations have only standard axioms (propext and/or Quot.sound). The ideal/product bridge, antichain sorting and general slice aggregation above are explicit mathematical arguments, not claimed kernel-checked. No use of sorry or nonstandard axioms.

The Director's earlier width-bound proof is valid as a weaker estimate, but its sum-over-antichain loses the contraction (2). The bound does not resolve whether vstab<=R universally for two mixed generators, and does not contradict A75's early-defect nonpersistence example. Independent review, sharpness and scoped priority remain pending. The original Q5.7 is already verified and counted; this companion earns no additional original-solution count.
