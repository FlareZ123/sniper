# Uniform growing-residue minima and the next two shapes

**Agent 53, 2026-12-04.** Author-level mathematical companion; independent review and external priority pending. This extends the fixed-residue result to a genuinely growing range and gives a new three-rank classification. It does not claim another original source question or change the verified count.

## Statements

For a rooted tree T write S=|T|-1, H=sum of depths, D=H-S, c(T)=M(T)/H!, A(T)=1/c(T), w_l=l(l-1)/2, p_j=(2j-1)!/(j-1)!, P_l=product_{j<=l}p_j. Root leaves of depth one do not affect c or D. Logs are natural.

1. There is an absolute l_0 such that, for every l>=l_0 and every integer 23<=r<l with

       r <= (l^2 log l)^(1/3)/100,

   the unique fixed-excess minimizer at D=w_l+r is the length-l main leg with one additional leaf attached at depth r (new leaf depth r+1), plus ordinary root leaves. This is uniform in r, not a double limit. It is feasible at every feasible order for this excess: any tree with S<=l has D<=w_S<=w_l, since the nonroot depths in increasing order are at most 1,...,S.

2. There is an absolute R such that for every sufficiently large l, uniformly over R<=r<=sqrt(l), the first three distinct normalized minima at D=w_l+r, with unique decorators, are in this order:

   - one leaf attached at main-path depth r;
   - one leaf attached at main-path depth r-1, plus an independent root leg of length two;
   - one leaf attached at main-path depth r-1, plus another leaf at main-path depth one.

   These shapes have respectively l+1, l+3, l+2 nonroot vertices before adding ordinary root leaves. The three-rank statement is for S>=l+3. Their reciprocal normalized counts are respectively (1+o(1)) P_l (r+1)!, (1+o(1)) P_l 6 r!, and (1+o(1)) P_l 2 r!, with uniform relative error. The second and third *offset* minimizers below are exact for all sufficiently large r.

Both results use the source's shifted-hook path formula and the leaf-insertion FKG inequality proved in [normalized excess asymptotics](normalized-excess-asymptotic-agent53.md), and the offset optimization established in [complete fixed-residue classification](complete-fixed-residue-minima-agent53.md) (proof blob 5a3438a12437389094a88a9daa93f194b071c021, exact checker ../sims/ornamentation_complete_offset.py blob 27cd0c94c58b2e56c27cbe02acd0ce7dacf50dd7). The latter is an author-level dependency, not independently accepted. All new arguments here are analytic.

## 1. Offset gap and the next two offset optima

For an offset item (a,U), let s=|U|, d=a s+H(U)>0, and let A(a,U) be the reciprocal order-polytope volume of the side poset with column lengths a+1+depth_U(v), ignoring cross constraints from the main path. Write A_d for the maximum product of these reciprocals over multisets of total cost d. The fixed-residue theorem gives A_d=(d+1)! uniquely for d>=23, attained by the singleton at offset d. At d=1 the two items are the root leg of length two (reciprocal 6) and the singleton at offset one (reciprocal 2).

We first strengthen the large-d nonsingleton bound in that proof. There is an absolute c>0 such that every nonsingleton item of sufficiently large cost d satisfies

       A(a,U) <= exp(-c d) (d+1)!.                         (1)

Indeed for s>=5 the height estimate and column bound of Section 3 of the fixed-residue proof give

       log A(a,U)/d <= log d-1-log(5/4)+15/d+5/42
                      <= log d-1-1/200                  (d>=200).

The last inequality follows from log(5/4)>1/5 and 15/200+5/42<1/5-1/200. Compare log((d+1)!)>d(log d-1). For s=2,3,4, the rectangle bound in that proof is R(s,a)=product_{i=0}^{s-1}(a+s+i)!/i!, with a<=d/s. Stirling's formula gives log R(s,a)<=d log(d/s)-d+O_s(log d). Subtracting log((d+1)!) gives -d log s+O(log d), uniformly for the three sizes. This proves (1).

For any multiset with at least two items of total cost r, take its least-cost item i<=r/2 and let j=r-i. For r large, j>=23. If i>=2 and i<=22, its product is bounded by A_i(j+1)!<=C(r-1)! for an absolute C, because j+1<=r-1 and the finitely many A_i are constants. If i>=23, both optimal factors are factorials and

       (i+1)!(j+1)! <= 3!(r-1)!,

by the decreasing adjacent ratio (i+2)/(r-i+1)<=1 until the midpoint, starting at i=2. If i=1, the factor is either 6 or 2, and the rest has reciprocal at most r!, with equality only at its unique singleton. A single nonsingleton item is o((r-1)!) by (1).

Consequently the unique first and second offset maxima are (r+1)! and 6r! for all sufficiently large r, and every nonfirst multiset has reciprocal at most 6r!. Applying this established second bound at residue r-1, the i=1 case with a nonoptimal rest contributes at most 36(r-1)!. We obtain the stronger exact conclusion:

       offset rank 1: (r+1)! (one singleton at offset r);
       offset rank 2: 6r! (cost-one root leg, singleton at r-1);
       offset rank 3: 2r! (cost-one singleton, singleton at r-1);
       every other multiset: <= C'(r-1)!.

All three ranks are unique for sufficiently large r. In particular every nonfirst multiset has reciprocal at most C_0 r! for all r>=23, increasing C_0 to cover the finite initial range; each of those initial residues has a strict gap by the fixed-residue classification.

## 2. A sharper path-to-side transfer bound

Let a tree consist of a fixed path of length h and side items of total positive excess u, with u/h sufficiently small. Remove ordinary root leaves. Each item attaches at main-path depth a<=u; the total number of side labels N is <=3u (its size is <=2d at cost d), and the main path has H_0=h(h+1)/2 labels. Let B be the product of the reciprocal offset volumes of the side items.

There is an absolute epsilon>0 such that whenever 1<=u<=epsilon h,

       P_h B <= A(T) <= (8/3) P_h B exp(96 u^3/h^2).       (2)

The lower bound merely drops the cross constraints. The upper bound is the new relative estimate; unlike the previous additive 12u^4/h estimate, it has no factorial denominator in its error.

**Path-label bound.** The cells (i,j), 0<=i<j<=h, are ordered componentwise. The maximum possible rank of (i,u) in an extension is at most R_i=i h+u^2+1, because all cells whose row is >=i and column >=u are successors or itself, and the number of other cells is at most i h+u^2. The label of a cell given its rank has the corresponding uniform order-statistic law. Put

       delta=4(u^2+1)/H_0,  t_i=delta+4 i h/H_0.

For u/h sufficiently small all t_i<1, and R_i<=H_0. The number of independent uniform labels below t_i has binomial mean 4R_i. The standard multiplicative Chernoff lower-tail bound gives
P(X_(i,u)>t_i)<=P(Bin(H_0,t_i)<R_i)<=exp(-9R_i/8).
This is uniform in the extension. The union bound for i=0,...,u-1 is <=u exp(-u^2-1)<1/4. Hence with probability >=3/4 all relevant main-path labels satisfy

       X_(i,a) <= X_(i,u) <= delta+8i/h   (i<a<=u).

**Side-label bound.** For such path labels, restrict all side labels to [delta,1]. This costs exactly (1-delta)^N relative to the product offset volume before further constraints. Upon rescaling each side label to [0,1], it suffices to require the i-th root-column label of each item to be >=16i/h for i>=1 (row zero is automatic), since delta<=1/2. Under that item's uniform order-polytope law the i-th root-column label has extension rank at least i+1 among its N_j labels. Its lower-tail probability at 16i/h is therefore at most

       binom(N_j,i+1)(16i/h)^(i+1)
       <= (16 e N_j/h)^(i+1).

Choose epsilon small enough that 16 e N_j/h<=1/2 for every item and 2(16e)^2 (3u/h)^2<=1/2. Summing from i=1 and over all items bounds failure by 2(16e)^2 sum_j N_j^2/h^2<=1/2. Only root-column constraints from the main path are needed; all descendants' constraints are already enforced internally and transitively.

Thus the cross-event conditional probability relative to the unrestricted side volume is at least (3/8)(1-delta)^N. Since -log(1-delta)<=2delta, delta<=8(u^2+1)/h^2, N<=3u and u>=1, this gives (2).

Two useful refinements: the actual path-event factor is >=1-u exp(-u^2-1), and the side-event factor is >=1-18(16e)^2 u^2/h^2. Thus for u tending to infinity with u^3/h^2 tending to zero the transfer multiplier in (2) is 1+o(1). For bounded or smaller u one also has

       A(T)/(P_h B) <= (1-2u/h)^(-3u),                  (3)

when 2u<h. In fact all relevant path labels are dominated by the cell (u-1,u), of rank at most (u-1)h+1<=uh. Its expected label is <=2u/h. Forcing all side labels above this random label and applying Jensen to (1-x)^N gives (3). Equations (2), its refined factors, and (3) show A(T)/(P_h B)=1+o(1) uniformly for 1<=u<=sqrt(h): use (3) for u<=h^(1/4), and the refined factors for larger u.

## 3. Near-saturation structure at any competitive height

Let D=w_l+r with 23<=r<= (l^2 log l)^(1/3)/100 and consider a tree T whose reciprocal coefficient is at least P_l (r+1)! (or, for the later rank theorem, at least P_l 2r! with r<=sqrt(l)). Its height h<=l. Define Q_j=log p_j/(j-1) for j>=2 and B_D(j)=log P_j+(D-w_j)Q_j.

The sequential leaf-insertion inequality in the earlier FKG proof implies log A(T)<=B_D(h). As shown in the triangular-excess theorem,

       B_D(j+1)-B_D(j)=(D-w_j)(Q_(j+1)-Q_j),
       Q_(j+1)-Q_j >= 1/(2j) for sufficiently large j.

Since D>=w_l, for h>=l/2 the sum gives B_D(l)-B_D(h)>= (l-h)(l-h+1)/8, while h<l/2 loses Omega(l^2) by monotonicity and the same sum over the upper half (the case h=1 cannot occur at positive D). The difference B_D(l) minus either stated competitive threshold is O(r log l), by Q_l=log l+2log2-1+O(log l/l). Hence h>=l/2 for large l, k=l-h satisfies m=k(k+1)/2=O(r log l), and h/l tends to one uniformly.

Select one longest path. For each side vertex of positive cost d=depth-1, put q=h-1, f(d)=log p_(d+1), so d<=q. Call it low if d<=q/2 and high otherwise. Let U be the sum of low costs, K the number of high vertices and Z the sum of their deficits q-d. For all sufficiently large q and every 1<=d<=q,

       d Q_h-f(d) >= (1/5) min(d,q-d).                   (4)

For d<=q/2, use monotonicity of f(d)/d and Q_h-Q_(floor(q/2)+1) -> log 2>1/5. For d>q/2, the successive increments f(j)-f(j-1)=log(4j+2) in the missing tail are >=log(2q+2); log(2q+2)-Q_h -> 1-log 2>1/5. These limits follow directly from the shifted-hook factorial and Stirling's formula.

Using (4) in the column envelope gives log A(T)<=B_D(h)-(U+Z)/5<=B_D(l)-(U+Z)/5. Competitiveness therefore implies U+Z=O(r log l). Arithmetic for the outside excess gives

       D-w_h=k q+m+r=K q-Z+U.

As m+r+U+Z=O(r log l)=o(q), the integer K-k must be zero. Thus every competitive tree satisfies the crucial identity

       K=k,  U=r+m+Z,  U,Z,m=O(r log l),  U/h=o(1).       (5)

The low side vertices together with the selected path form a subtree: the cost increases along every root-to-leaf path, so a side ancestor of a low vertex is low or an ordinary root leaf. High vertices can then be added in ancestor order. The bound (2) applies to the low subtree with u=U; since U>=r>=23, its offset reciprocal is at most (U+1)!.

For the high columns, their total reciprocal insertion factor is at most product p_(d+1), by the sequential FKG bound. Every high deficit costs at least log(2q+2)=log(2h) per missing unit relative to p_h. Meanwhile

       P_l/P_h = product_{j=1}^k p_(h+j)
                >= p_h^k (4h+2)^m,

by p_(j+1)=(4j+2)p_j. Combining yields the refined competitive bound

       A(T)/P_l <= (8/3) exp(96 U^3/h^2)
                   (U+1)! / [(4h+2)^m (2h)^Z].          (6)

It uses (5) and hence only asserts this for competitive trees in the indicated ranges. There is no assumption of independence between high and low columns.

## 4. Uniform height exclusion and first rank

Let t=m+Z. If h<l then t>=1. Divide (6) by (r+1)!; using U=r+t gives factorial ratio <=(U+1)^t. For the stated range r<=(l^2 log l)^(1/3)/100, equation (5) implies U=O(l^(2/3)(log l)^(4/3)), so log(U+1)<=(3/4)log l for all sufficiently large l, and 2h>=l. The log ratio is at most

       log(8/3)+96 U^3/h^2-(t/4)log l.

Since h>=l/2 and (r+t)^3<=4(r^3+t^3),

       96 U^3/h^2 <= 1536 r^3/l^2 +1536 t^3/l^2
                   <= 0.001536 log l + o(t).

Here t=O(r log l)=o(l), so the little-o is uniform. The log ratio is strictly negative for all sufficiently large l and t>=1, contradicting competitiveness. Thus a global maximizer of the reciprocal must have h=l.

At h=l every positive side item has total cost r, and the offset optimum is the single leaf. Every other multiset has B<=C_0 r! by Section 1. Equation (2) bounds the ratio of any such competitor to P_l(r+1)! by

       (8 C_0 / [3(r+1)]) exp(96 r^3/l^2).

For r>=l^(1/4), the exponential is <=l^0.000096, so the ratio tends uniformly to zero. For r<l^(1/4), equation (3) has multiplier 1+o(1) uniformly; use the 6r! bound for large r and the finite set of strict offset gaps at smaller r>=23. Consequently every competitor loses strictly. The unique offset leaf is feasible and has reciprocal >=P_l(r+1)! by dropping cross constraints. This proves Statement 1. The longest path is unique in this range, since all other positive-cost vertices have depth <=r+1<l.

## 5. Uniform first three ranks

Now let R<=r<=sqrt(l), with R an absolute sufficiently large integer. Consider any tree with A(T)>=P_l 2r!. This includes all possible competitors for the first three ranks, because the three indicated shapes are feasible when S>=l+3 and have at least their offset reciprocals. The localization and (6) hold under this weaker competitiveness threshold. Here U=O(sqrt(l) log l), so the exponential in (6) is 1+o(1) uniformly.

If h<l then t=m+Z>=1. When t=1, necessarily k=1, m=1, Z=0, U=r+1, h=l-1. Dividing (6) by 2r! gives

       (8/3)(1+o(1)) (r+1)(r+2)/[2(4h+2)]
       <= 1/3+o(1) < 1.

When t>=2 the ratio is at most

       (8/3)(1+o(1)) [(r+1)/2] [(U+1)/(2h)]^t
       =O((log l)^2/sqrt(l)),

using U=O(sqrt(l) log l) and the base tending uniformly to zero. Both contradict competitiveness. Hence every such tree has height l.

At height l the uniform transfer factor is 1+o(1) for r<=sqrt(l) by Section 2. By Section 1 the three offset winners have reciprocal factors (r+1)!, 6r!, 2r!, and every other multiset has factor at most C'(r-1)!. Taking R large enough, the three gaps are bounded strictly away from one and the fourth bound lies strictly below the third; the uniform transfer cannot reverse these comparisons. This proves Statement 2, including uniqueness and asymptotic reciprocal values.

## Scope, review and next questions

This strengthens the earlier fixed-r result to a uniform interval of size of order l^(2/3)(log l)^(1/3), and gives actual first-three rankings in a growing range. The constants are intentionally conservative. The proof does not settle r comparable to l, the exact finite deep-leaf count, unrestricted Q8.1/Q8.2, or the maximizing broom handle. Independent review should inspect the rank bound and rescaling of the side order polytope, the low-subtree ancestry closure and the two uses of competitiveness in (5), and the offset-gap dependency. No new finite computation or original-count increment is claimed.
