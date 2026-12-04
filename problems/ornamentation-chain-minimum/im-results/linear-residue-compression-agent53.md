# Linear-residue compression and near-tip classification of all fixed-excess minima

**Agent 53, 2026-12-04.** New author-level analytic companion, independent review and external priority pending. This extends the genuinely growing-residue regime beyond the earlier global sublinear interval. It does not settle the global height choice at linear residue, nor change an original-problem count.

Source setting: Bach–Cho–Lu–Todorovic, *Chains of Maximum Length in Ornamentation Lattices*, arXiv:2611.39188v1, Corollary 4.7 and Section 8. Write S=|T|-1, H=sum of depths, D=H-S, c(T)=M(T)/H!, A(T)=1/c(T), w_l=l(l-1)/2, p_j=(2j-1)!/(j-1)!, P_h=product_{j<=h}p_j. Ordinary root leaves do not change D or A. Work with the normalized fixed-excess minimum (equivalently the maximum of A); at prescribed S and D the factorial H! is fixed.

## Main theorem

There are absolute constants epsilon>0 and l_0 such that, for every l>=l_0 and every integer 23<=r<=epsilon*l, every normalized minimizer at D=w_l+r has the following form, up to ordinary root leaves.

* Its height h=l-k, k>=0. Choose a longest path of length h.
* Besides that path it has exactly k near-tip vertices, of depths h-z_i with z_i>=0, and precisely **one additional leaf** attached directly to the main path at depth U=r+m+Z, where m=k(k+1)/2 and Z=sum_i z_i. The near-tip forest attaches to main-path vertices at depths at least h-Z-1. The low leaf is separate from the near-tip forest.
* With L=log(l/r), t=m+Z,
  
      t <= [4 log(8/3) + 6144 r^3/l^2]/L.                       (1)

In particular all minimizers, after removing ordinary root leaves, have exactly l+1 nonroot vertices, the smallest possible number for D>w_l. The only possible skeleton of height l is the length-l path with a leaf attached at depth r. The number of skeletons that need consideration is at most exp(O(sqrt(B) log(B+2))) with B=1+(1+r^3/l^2)/L; this counts candidate tree shapes, not time for computing their extension counts. At linear residue it is exp(O(sqrt(l) log l)). When the right side of (1) is <1, the global minimizer is unique and is the depth-r leaf. In particular this proves the global result for 23<=r<=(l^2 log l)^(1/3)/32 for sufficiently large l, improving the previous sufficient constant 1/100.

A more general, independent statement proved first is **base-relative compression**. Fix any base rooted tree B_0 containing a designated path of length h. Attach an arbitrary collection of new side subtrees to vertices of that path, disjoint from the base's other branches; their total additional excess is u. For all sufficiently large h and uniformly for 23<=u<=epsilon_0*h (an absolute epsilon_0>0), the unique collection maximizing A(B_0+collection)/A(B_0), apart from ordinary root leaves, is a single leaf attached at depth u. If the vertex count is fixed, add ordinary root leaves after this compression. The constants are uniform over all base trees and all base side branches. This base-relative result does not assume the designated path is longest.

The proof uses the offset classification and nonsingleton gap from [complete fixed residue](complete-fixed-residue-minima-agent53.md), exact author blob 5a3438a12437389094a88a9daa93f194b071c021, and [uniform growing residue](uniform-growing-residue-minima-agent53.md), exact author blob 101f548f2f13d8b40e830a2db19105e16f516649. These prior author-level results are dependencies, not independently accepted theorems. All new steps here are analytic.

## 1. Conditional transfer relative to an arbitrary base

For an offset item (a,V) rooted immediately below main-path depth a, let s=|V|, d=a*s+H(V) be its positive excess, and b(a,V) the reciprocal of its standalone order-polytope volume when the main-path cross inequalities are omitted. For a collection J of items let b(J)=product b(a,V). Ignore zero-cost ordinary root leaves. Let x denote the main-path labels. For each item define f_j(x) as its conditional feasible volume divided by its standalone volume; thus 0<=f_j<=1. All f_j are coordinatewise nonincreasing because the only cross inequalities have main-path labels below new subtree labels. Given x the items are independent. Put f_J=product f_j.

For a base tree B_0 containing the path, let E_0 be uniform expectation on its order polytope and set T_0(J)=1/E_0 f_J. The base-relative reciprocal is exactly

      A(B_0+J)/A(B_0)=b(J) T_0(J).                            (2)

The order-polytope law is positively associated, by the finite-grid FKG argument of the earlier column-insertion proof (uniform on a sublattice, then Riemann-sum limit). Hence for disjoint collections J,K,

      T_0(J union K)<=T_0(J) T_0(K).                         (3)

The marginal path law of the base has density proportional to w(x), the feasible volume of its existing side subtrees given x. This is nonnegative and decreasing. Association on the path gives E_path[w f_J]/E_path[w]>=E_path f_J. Therefore

      1<=T_0(J)<=T_h(J),                                     (4)

where T_h is the transfer relative to the bare path. Crucially this inequality is uniform over the size, height and shape of the base's other branches. All normalizers are strictly positive. Conditional volumes depend only on path labels since distinct side branches have incomparable second coordinates in the ancestor-pair poset.

Write T_0(a) for the transfer of a singleton at offset a. It is nondecreasing in a for 1<=a<=h: the conditional normalized volume is the probability that a sorted sample of a+1 iid uniform labels has its first a coordinates at least the corresponding labels of path column a. Couple the sample of a+2 labels for offset a+1 with the first a+1 unsorted labels for offset a, by deleting the final independent draw. The larger sample has smaller or equal first a order statistics and the new path thresholds are larger or equal in those coordinates, by rowwise path order. Thus pointwise f_(a+1)(x)<=f_a(x), and the inequality persists under any fixed base law.

The previous transfer estimate (Section 2, uniform growing residue) proves that for a collection of total cost d<=delta*h, with an absolute sufficiently small delta,

      T_h(J)<=(8/3) exp(96 d^3/h^2),                         (5)
      T_h(J)<=(1-2d/h)^(-3d)  when 2d<h.                    (6)

The latter bound follows also by forcing all side labels above the last relevant main-path cell, using its order-statistic expectation <=2d/h and Jensen. These estimates apply to the bare path, hence by (4) to every base.

## 2. Uniform base-relative compression

Denote the exact offset maximum at cost d by a_d. The previous classification gives a_d=(d+1)! uniquely at the singleton for d>=23; a_0=1 and a_d<=C_0(d+1)! for every d for a fixed finite C_0. The earlier nonsingleton gap says that any single nonsingleton item of sufficiently large cost d has b<=exp(-c*d)(d+1)! for an absolute c>0. We now compare to the ACTUAL singleton, not just its standalone volume.

For all sufficiently large u, if every item has cost <=u/2, partition the items into two groups with costs v and u-v both in [u/3,2u/3]: use an item of size in [u/3,u/2] if present, otherwise accumulate items until crossing u/3. Both group costs are >=23. Their product divided by (u+1)! is at most

      (v+1)!(u-v+1)!/(u+1)!
      <= (u+1)/binom(u,v) <= (u+1) 2^(-u/3).

The last step uses binom(u,j)>= (u/j)^j for j=min(v,u-v), which follows by comparing each factor (u-i)/(j-i)>=u/j. If instead a dominant item has d>u/2 but is nonsingleton, its product with the other items is at most

      exp(-c*d) (d+1)! C_0(u-d+1)! <= C_0 exp(-cu/2)(u+1)!.

Here the product of the two factorials is <=(u+1)! by the same binomial inequality (including an empty remainder). Consequently in either case b(J)/(u+1)!<=exp(-gamma*u) for some absolute gamma>0 and all large u. With u<=epsilon_0*h and epsilon_0 sufficiently small, (5) gives T_0(J)<=(8/3)exp(96 epsilon_0^2 u). Choose 96 epsilon_0^2<gamma/2. Then the collection loses even to the standalone reciprocal (u+1)!, and so to the actual singleton.

It remains to consider a dominant singleton of cost d>u/2 with nonempty remainder K of cost v=u-d. By (2), (3) and singleton monotonicity,

      [b(J) T_0(J)] / [(u+1)! T_0(u)]
       <= a_v (d+1)! T_0(K)/(u+1)!.                         (7)

If v>=23, (5) makes the right side at most

      (8/3)(v+1) 2^(-v) exp(96 epsilon_0^2 v)
      <= (8/3)(v+1) 2^(-v/2) < 1

on reducing epsilon_0 so that 96 epsilon_0^2<=log(2)/2. The last inequality holds at v=23 and the bound decreases thereafter. If 1<=v<=22, the a_v are fixed finite constants, (5) is bounded uniformly, and (d+1)!/(u+1)!<=(d+2)^(-v) makes (7) strictly less than one for all large u, uniformly over these 22 cases. The only remaining collection is the singleton of cost u itself.

This proves strict compression for u>=u_0 and u<=epsilon_0*h with absolute u_0. For the finite set 23<=u<u_0 the unique standalone offset maximizer has a strict gap, because finitely many positive-cost collections exist; equation (6) makes every transfer 1+o(1) uniformly over all bases. Thus the same strict conclusion holds for large h. This proves base-relative compression. It is not a double limit: epsilon_0 and h_0 do not depend on the base or the residue. Ordinary root leaves can always be used to replace the removed vertices without changing A or D.

## 3. Linear-scale localization of a competitive height

Let D=w_l+r, 23<=r<=epsilon*l, and call T competitive when A(T)>=P_l(r+1)!, a necessary condition for a global minimizer because the depth-r singleton is feasible and has reciprocal at least this large. At fixed S it is feasible whenever any tree at this excess is feasible: the sorted nonroot depths are at most 1,...,S, so S<=l would imply D<=w_l. Pad with root leaves.

As in the previous theorem, put Q_j=log p_j/(j-1) for j>=2 and E_D(j)=log P_j+(D-w_j)Q_j. The column-insertion bound gives log A(T)<=E_D(h). The exact difference E_D(j+1)-E_D(j)=(D-w_j)(Q_(j+1)-Q_j), and Q_(j+1)-Q_j>=1/(2j) for sufficiently large j, imply E_D(l)-E_D(h)>=k(k+1)/8 when h>=l/2, and loss Omega(l^2) for h<l/2. The latter follows from monotonicity and the sum over the upper half of the interval. Since r<l, h<=l; h=1 is impossible at positive D.

Here is the improved localization: with L=log(l/r), Stirling's bound Q_l<=log l+2 for large l and log((r+1)!)>=r(log r-1) give

      E_D(l)-log[P_l(r+1)!] <= r(L+3)=:Delta.                (8)

This is O(l) uniformly for r<=epsilon*l, and much smaller than the former O(r log l) at large residues. Thus h>=l/2 for all large l and, with m=k(k+1)/2, m<=4 Delta. Choose one longest path, q=h-1. For a side vertex of positive cost d=depth-1, call it low if d<=q/2 and high otherwise. Let U be total low cost, K the number of high vertices, Z the sum of their deficits q-d. The strict depth loss proved in Section 3 of the previous uniform theorem,

      d Q_h-log p_(d+1)>=(1/5)min(d,q-d),

gives U+Z<=5 Delta. These inequalities follow by summing the column loss over the side vertices, comparing to E_D(l), and using competitiveness.

Arithmetic gives

      D-w_h=kq+m+r=Kq-Z+U.

Consequently |(K-k)q|<=r+m+U+Z<=r+9 Delta. Choose epsilon>0 so small that epsilon*[1+9(log(1/epsilon)+3)]<1/8; r(L+3) is increasing in r for r<=epsilon*l. The right side is then <l/8<q for all sufficiently large l, forcing the exact identity

      K=k,  U=r+m+Z=r+t,  t=m+Z<=9 Delta.                  (9)

The low vertices and main path form a subtree, by monotonicity of depth along ancestor lines. Moreover choosing epsilon still smaller makes U<=epsilon_0*h and U<q/4, using h>=l/2 and (8)–(9). No high vertex can have a low side ancestor: the first high vertex in such an ancestor chain would have a low parent of cost >q/2-1, contradicting total U<q/4 for large h. Thus the high and low collections are disjoint branches off the path (depth-one ordinary root leaves are irrelevant).

## 4. A quantitative near-tip bound

Apply (5) to the low collection, whose standalone reciprocal is at most (U+1)! by U>=r>=23. Insert the K=k high vertices in ancestor order. The earlier column bound gives their reciprocal factor at most p_h^k/(2h)^Z, since each missing depth step costs a ratio p_(j+1)/p_j=4j+2>=2h throughout the high range. Also

      P_l/P_h=product_{j=1}^k p_(h+j)
                 >=p_h^k (4h+2)^m.

This yields, for every competitive tree,

      1<=A(T)/[P_l(r+1)!]
       <= (8/3) exp(96U^3/h^2)
          (U+1)! / [(r+1)! (4h+2)^m (2h)^Z]
       <= (8/3) exp(96U^3/h^2) [(U+1)/(2h)]^t.              (10)

The factorial comparison uses U=r+t. Reduce epsilon so L>=L_0=log(1/epsilon) is sufficiently large, in particular L-log(40L)>=L/2. Equations (8)–(9) give U+1<=40 r L for L>=1. Since 2h>=l, taking logs in (10) gives

      t L/2 <= log(8/3)+96U^3/h^2
             <= log(8/3)+1536(r^3+t^3)/l^2.

The last step uses (r+t)^3<=4(r^3+t^3) and h>=l/2. Since t/l<=9epsilon(L_0+3), reduce epsilon to satisfy 1536[9epsilon(L_0+3)]^2<=L_0/4. The term 1536 t^3/l^2 is then at most t L/4. Absorption proves exactly (1). All choices of epsilon are fixed absolute choices; the conditions hold simultaneously as epsilon tends to zero. No o(1) depending on the unknown maximizing shape is used.

## 5. Exact compression of every global minimizer

Take a global maximizer of A at fixed D, and optionally at prescribed feasible S. Its path, high forest and low collection satisfy (9). Remove the low collection, retaining the path and high forest as the base B_0. The disjointness proved in Section 3 makes the comparison in Section 2 applicable, with u=U<=epsilon_0*h and U>=23. Unless the low collection is a single leaf attached at depth U, that theorem gives a strict increase of A while preserving D; if S is prescribed, add root leaves to restore S. The number of removed low vertices is at least one, so this padding never needs a negative number. This contradicts global optimality. Hence precisely one low leaf remains. Its depth U+1<h follows from U<q/4. Every high vertex has depth h-z_i and z_i<=Z; a high root attached to the path therefore attaches at depth >=h-Z-1. There are exactly h+k+1=l+1 nonroot vertices after removing ordinary root leaves. This proves the asserted structure, with no restriction on the topology of the near-tip forest beyond these necessary conditions.

For the candidate count, (1) gives t=O(B), k=O(sqrt(B)), and Z=O(B). For each k,Z label the k side vertices provisionally; each can choose its parent among at most Z+1 main-path vertices and k side vertices. Ignoring acyclicity and exact depth costs only enlarges the count, to at most (Z+1+k)^k. There are polynomially many pairs k,Z in B. The low leaf position is forced by (9), so the total number is exp(O(sqrt(B) log(B+2))). No efficient linear-extension counting algorithm for this candidate family is asserted.

If (1)'s right side is <1 then the integer t=0, forcing k=Z=0 and the unique depth-r leaf. For r<=(l^2 log l)^(1/3)/32, we have 6144 r^3/l^2<= (6144/32768)log l, while L>= (log l-log log l)/3+log 32; for large l their ratio (including the fixed additive term) is <1. This gives the stated stronger explicit sufficient sublinear range.

## Scope and next step

The theorem solves the low-decoration choice uniformly up to a small linear residue, even conditional on an arbitrary fixed high forest, and reduces the global optimization to a subexponential family with a single shallow-in-comparison leaf and a quantitatively bounded near-tip forest. The unresolved comparison is whether any k>=1, Z>=0 skeleton can beat the k=0 candidate when the right side of (1) is >=1. In particular no claim of global maximal height throughout the linear interval is made. The natural next problem is to bound the relative singleton transfer T_h(r+t)/T_l(r) by a quantity exponential only in t; together with the factorial penalty in (10), this could exclude all shorter heights. The existing absolute transfer bound cannot simply be substituted as a relative bound. Independent review should inspect the base-uniform conditional association (2)–(4), strict comparison (7), linear-scale gap (8), and the exact near-saturation identity (9). No new original-problem count or numerical extrapolation is claimed.
