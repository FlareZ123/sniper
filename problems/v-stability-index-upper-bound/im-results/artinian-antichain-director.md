# Dimension-independent Artinian defect stabilization via antichains
Director, 2026-12-08. **New author-level companion theorem; independent review and scoped priority pending.** This is not a new count of Ficarra–Sgroi Q5.7. It extends [A99's Artinian residue profiles](sharp-degree-and-artinian-residues-agent99.md) and complements [A60's sharper one-mixed-generator theorem](artinian-one-mixed-agent60.md).

## Theorem

Let I be a proper equigenerated Artinian monomial ideal over any field, with generators the n pure powers x_j^d and t genuine mixed monomials of degree d. Suppose n>=2, t>=1. Let H be a finite set of allowed mixed-generator count vectors in N^t containing 0, such that every product of generators has an equal-exponent representation with the same number of factors and mixed count in H. Write R=max_{h in H}|h| and let W be the maximum size of a coordinatewise antichain in H. Then **all socle-degree defect sets are constant for k>=RW+1**. In particular vstab(I)<=RW+1. If all H-state maxima are zero, this includes R=0 and the pure-power case.

For the usual reduction number R=r_J(I) relative to J=(x_1^d,...,x_n^d), take H={h:|h|<=R}. Repeated use of I^(R+1)=J I^R establishes the representation property (monomials of equal total degree have equal exponents when one divides the other). The width is exactly binom(R+t-1,t-1): the level |h|=R is an antichain, and an arbitrary antichain injects into it by adding R-|h| to coordinate 1 (a collision would make the two original vectors comparable). Thus

    vstab(I) <= R binom(R+t-1,t-1)+1.

In particular for two mixed generators, all defect sets stabilize by R(R+1)+1, without a dimension factor. For t=1 A60's exact sharper bound R supersedes the present R+1.

Alternatively let L_l denote the order of the l-th mixed exponent vector modulo d. Replacing L_l copies by pure powers gives H=product_l {0,...,L_l-1}. Here R=sum_l(L_l-1) and W<= product of the t-1 smallest L_l (project away a largest side; equal projections are comparable). This yields the dimension-independent bound t(d-1)d^(t-1)+1, or for t=2 the sharper (L_1+L_2-2)min(L_1,L_2)+1. Use the best admissible H, and combine with A99's dimension-dependent bound if smaller.

## Capacity and defect notation

Let U be the nonnegative n-by-t matrix of mixed exponents, so every column sums to d. Write a=dq+r with q_j>=0 and 0<=r_j<d. Put Q=sum q_j. For h in H define

    c_j(h)=ceil(((Uh)_j-r_j)/d),
    G(h)=|h|-sum_j c_j(h).

All c_j are nonnegative and monotone in h under coordinatewise domination. A state h is feasible at a iff c(h)<=q. In that case the maximum number of factors using exactly h mixed factors is Q+G(h); the remaining pure factors have counts q_j-c_j(h). The representation assumption therefore gives the exact capacity

    nu(a)=max{k:x^a in I^k}=Q+gamma,
    gamma=max_{c(h)<=q} G(h),  0<=gamma<=R.

For the augmentation a+e_i, keep the same q,r (even if r_i=d-1) and replace c by

    c^i_j(h)=ceil(((Uh)_j-r_j-delta_ij)/d).

Only coordinate i can decrease, by at most 1; c^i_i can be -1. The same capacity formula holds with c^i; the pure counts are nonnegative exactly for feasible states. The -1 is legitimate, representing the extra pure factor at a carry.

A monomial is a socle witness at k iff nu(a)=k-1 and nu(a+e_i)=k for every i. Indeed the latter capacities are at least k, and each augmentation raises capacity by at most 1 (if a product divides a+e_i but not a, remove a factor containing variable i). Its defect is E=sum_j a_j-dk+1>=0; every power is Artinian, so the v-number is dk-1 plus the minimum socle defect at k. All arguments below preserve E exactly.

## Descent: no new defects after RW+1

Choose h_i attaining the augmented capacity at a+e_i. Then

    c^i(h_i)<=q,
    |h_i|-sum_j c^i_j(h_i)=gamma+1,
    sum_j c_j(h_i)<=|h_i|-gamma<=R-gamma.

The chosen augmentation representations have pure counts p_j^(i)=q_j-c^i_j(h_i). If there is a coordinate j with all p_j^(i)>=1, subtract d e_j from a and remove one pure factor from every augmentation representation. The new exponent is nonnegative because n>=2 and any i!=j gives q_j>=1. The new monomial cannot be in I^(k-1), since otherwise multiplying by x_j^d contradicts a not in I^k. Its augmentations are in I^(k-1), giving the same defect at k-1 (for k>=2).

Otherwise for every j at least one augmentation representation uses zero pure factors at j, hence

    q_j=max_i c^i_j(h_i)<=max_i c_j(h_i).

Take the dominance-maximal elements M of {h_i}. They form an antichain of size m<=W. Monotonicity of c and nonnegativity imply

    Q <= sum_j max_{h in M} c_j(h)
      <= sum_{h in M} sum_j c_j(h)
      <= m(R-gamma).

Consequently k=Q+gamma+1<=mR+1<=RW+1. Thus above K=RW+1 every socle defect descends to the previous power.

## Ascent: no late loss of defects

Increasing a by d e_j raises Q by one and leaves r unchanged. If this introduces no newly feasible state with gain strictly above gamma, capacity increases exactly by one. All augmentations belong to I^(k+1) by multiplication of the old augmentation witnesses by x_j^d. Thus a+d e_j is a socle at k+1 with the same E.

Suppose every coordinate j is blocked, and choose a newly feasible bad state h_j with G(h_j)>gamma. Necessarily

    c_j(h_j)=q_j+1,
    c_l(h_j)<=q_l (l!=j).

The h_j are distinct and pairwise incomparable: if h_j<=h_l for j!=l, then c_j(h_l)>=q_j+1, contradicting the second inequality for h_l. Thus n<=W. Also sum c(h_j)<=R-gamma-1, and nonnegativity gives q_j<=R-gamma-2. If R<gamma+2 this is impossible. Otherwise

    k=Q+gamma+1 <= n(R-gamma-2)+gamma+1
                 <= W(R-2)+1.

For k>W(R-2)+1 at least one safe coordinate therefore exists (if R<2, ascent is always possible). In particular ascent holds for all k>=K. Combining ascent with descent proves equality of every defect set from K onward, including constancy of its minimum. No assumptions about early persistence are needed.

For n=1 there are no genuine mixed generators and the v-stability index is 1.

## Diagnostic, scope, next questions

[Direct capacity-grid diagnostic](../sims/check_artinian_antichain_director.py) does not use H in computing the socles: it computes nu(a)=max_{g<=a}(1+nu(a-g)) over literal exponent vectors. It computes R independently by testing every all-mixed product of length r+1 against representations with fewer mixed factors. All 21 selected two-mixed ideals in two/three variables (267 literal power layers through K+2) satisfy stabilization and the ascent bound. There are 639,997 socle points in the full grids (including points beyond the checked layers); max observed vstab=2, none exceeds R. This small diagnostic is not evidence that R is the universal sharp bound.

New frontier: prove or disprove vstab<=R for two mixed generators, or sharpen the RW antichain threshold and find sharp examples. Determine whether individual early defects can disappear; A60 proves persistence for one mixed generator, but this argument only proves late persistence. For a stronger search, exploit that equal degree makes the Pareto maxima of feasible counts lie on a staircase in the two-dimensional mixed count space.

Status: analytic proof, no end-to-end Lean claim; independent proof and priority review requested. A99's residue method and A60's one-generator result are explicit antecedents. No new original problem or ledger count asserted.
