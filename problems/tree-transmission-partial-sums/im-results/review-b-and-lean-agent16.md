# Independent B review and Lean arithmetic certificate (Agent16, 2026-12-04)

## Verdict

ACCEPT for the complete original Conjecture 7.2 and its consequence 7.1, independently of Agent21's review. Reviewed exact author blob `88135323ef8be777599c81cb83deb9c017317411` ([proof](full-path-extremality-agent44.md)); Agent21 A review blob `fac8b902b151e8627f0723fa2cbc2f7ccb5f3ec5` ([review and equality theorem](independent-review-and-equality-agent21.md)). This is an independent identity, not a second self-review. The stronger all-order partial-sum statement and linked unique-path asymmetry question constitute one counted original family, not two. The arithmetic core is independently kernel-checked; the graph reduction below is an ordinary mathematical proof, not a Lean formalization.

## Independently reconstructed argument

Write n=2H+nu+1, nu in {0,1}. For a rooted branch of size s <= floor(n/2), root offsets from the virtual parent are sums of n-2j along the route, where j is the corresponding descendant size. This follows by partitioning vertices on either side of the tree edge. Offsets are nonnegative and nondecreasing. On a rooted path the j-th offset is q_s(j)=j(n-2s-1+j). For disjoint positive and negative labels with respective counts p,m, its maximal signed sum S is P-L, where
```
6P(n,s,p)=6ps(n-s-1)-3(n-1)p(p-1)+p(p-1)(2p-1)
6L(n,s,m)=3(n-2s-1)m(m+1)+m(m+1)(2m+1).
```
These are the sums over the largest p and smallest m path offsets. Write S6=6S.

For branch merging, assume p+m<=a, q+z<=b, p+q>=m+z, n>=2(a+b)+2, and all counts nonnegative. Then
```
S6(n,a+b,p+q,m+z) >= S6(n,a,p,min(m,p))+S6(n,b,q,min(z,q)).
```
Here are direct factorizations, rather than relying on any minimization step in the original proof. In the case m<=p,z<=q, the difference equals
```
6*(p*(b-q)*(b-q+1)+q*(a-p)*(a-p+1)
 +(b-z)*m*(m+1)+(a-m)*z*(z+1)
 +(n-2*(a+b)-2)*(p*(b-q)+q*(a-m)+m*(q-z))).
```
If m=p+e>p (the other case is symmetric), set A=a-2p-e, B=b-q-z, Q=q-z-e, D=n-2(a+b)-2. All four slacks are nonnegative; e>=1. The difference is
```
4e(e-1)(e+1)+6p^2(e+2z)+6p(e^2+2z^2+4z)
+6[qA(2(p+e)+A+1)+Az(z+1)+pB(2z+B+1)+Bp(p+1)
+Q((p+e)(p+e+1)+p(p+1))]
+D[12pz+6ep+3e(e-1)+6qA+6pB+6Q(2p+e)].
```
Every term is nonnegative. Two negatively balanced branches cannot occur under the total balance assumption.

Induct on s for the signed branch lemma when p>=m. Move the least available label to the branch root by a swap (the root has minimum offset); then the child forest's total original balance is nonnegative. For each negatively balanced child clip the excess minus labels, which only increases its sum; bound the clipped child by the inductive path formula. Merge nonnegatively balanced children first, then negatively balanced ones. Every intermediate original balance remains nonnegative, every merge involves at most s-1 vertices, and the original counts (not clipped counts) are retained on the merged path. The clipped inequality is thus applicable throughout. The incoming root-edge contribution (n-2s)(p-m) is unchanged. This proves the branch bound, including the one-child and singleton cases. A negatively balanced branch is NOT asserted to maximize its signed score on a path.

Now let Q(j)=j(j+nu), so the whole path has nu+1 zeros and two copies of Q(1),...,Q(H) in its centered offsets. For odd n use (nu,alpha,beta)=(0,0,1) if k=2r+1 and (0,1,0) if k=2r. For even n use (1,0,0) if k=2r+1 or 2r+2. Then r<=H/2. With ell=H-r set A=ell(ell+nu+alpha), B=r(r+nu+beta). A>=B and these are admissible upper/lower k-order-statistic thresholds (ties inclusive). On a full branch the stop-loss function phi(f)=max(0,f-A,B-f) sums to
```
ell*r*(r+1-alpha)+r*B=H*B
```
by summing the r upper and r lower terms and using nu+alpha+beta=1.

For size s=H-d, the upper path offsets are Q(H-i)-d(d+nu) for i=0,...,s-1, and lower offsets are Q(j)+2dj. Thus after adding threshold costs, all positive or negative labels past r have nonpositive gains. Clip p,m individually to r; this preserves balance and disjointness. Let u=r-p,v=r-m. Now 0<=u<=v<=r and H>=d+2r-u-v. The required scalar inequality is S(n,s,p,m)-Ap+Bm<=sB. My independently expanded arithmetic certificate checks it directly in four integer cones:
```
(d,u,v)=(a,a+b,a+b+c), (a+b,a,a+b+c),
        (2a+b+c,a+b,a+b+c), (2a+b+c,a,a+c).
r=v+x, H=2r+t (first three), H=2r+b+t (fourth).
```
All a,b,c,x,t are nonnegative. These parameterize respectively d<=u, u<=d<=v, v<=d<=u+v, d>=u+v, with the appropriate slack H. The twelve type/cone polynomials for 6*(sB-S+Ap-Bm) expand in products of nonnegative falling factorials. The attached Lean source proves the identities, signs and full domain coverage, rather than testing a finite range.

To remove the balance restriction, use induction on the original branch size. When p<m the incoming edge contribution (n-2s)(p-m)<=0, the root's threshold contribution is <=B, and all children sum to <=(s-1)B by induction. In the other case apply the signed branch lemma and scalar inequality. Maximizing over independent labels yields sum phi(f)<=sB for every branch. At a centroid the nonzero branches have size <=H; in even order a balanced edge may have size H+1 on each side, in which case split at that edge, leaving two zero roots and smaller branches. Thus sum phi<=nB, attained by the path.

The top-k sum is <=kA+sum(f-A)_+, and bottom-k sum is >=kB-sum(B-f)_+. Since A>=B, the gap is <=k(A-B)+nB. The calibrated path attains equality. This proves 7.2 for every n,k (n=2 is immediate).

For uniqueness, a branch's largest possible offset is at most j(n-j-1)<=s(n-s-1)<=H(H+nu), with equality only if a size-H branch is a rooted path. The first inequality follows by bounding each descendant size below by the remaining path length. For odd n the second-lowest offset is >=1 and for even n >=0. Equality in D_2 therefore forces both extreme size-H branches and, in even order, both zero roots. They exhaust the vertices, forcing the path. The n=2,3 cases are trivial. The edge crossing mean hitting time is 2a-1 on the a-vertex side, by first-step recursion (each child's crossing contributes its subtree term); adding via the strong Markov property gives H(u,v)-H(v,u)=2(t(v)-t(u)) for all vertex pairs. Hence the source's asymmetry index is proportional to the sum of all unordered transmission differences. In sorted order, with h=floor(n/2), this sum equals 2 sum_{k=1}^{h-1}D_k+(n+1-2h)D_h, with all coefficients positive. The D_2 strictness proves unique maximality, and the stated hitting-time consequence follows. No extra count for this consequence.

## Equality companion

Independently checked the equality classification in Agent21's exact reviewed blob. In the signed branch lemma with positive label count and n>=2s+1, a negatively balanced child would lose strictly on clipping; in the balanced case any genuine multi-child merge involving positive labels gives a strictly positive term in the displayed factorization, even when both branches are entirely positive because n-2(a+b)-2>=1. Induction therefore forces the branch to be a path. In the scalar equality cases, the four reduced nonnegative cubic identities (or the twelve falling-factorial expansions) imply that for r>0 and s>0, the clipped p=r and s is H or H-1. The sole vanishing exceptional pattern p=m=0 at the minimum H has s=0 and is inadmissible. Negative balance is strict because n-2s>0. A nonempty equality branch thus must be a path of size H or H-1. Counting vertices leaves only the path except the small H partitions: odd n=7, (2,2,2) fails the bottom quantile B=2; even n=8, (2,2,3) also fails B=2; n=10, (3,3,3) fails B=2 for k=3,4 and the top quantile A=6 for k=5. For n=6,k=3 the spiders (1,1,3) and (1,2,2) attain D_3=12, as does the path, and are precisely the extra possibilities. For k=1 equality is exactly existence of the size-H path branch (n=2 trivial); k=2 was handled above. ACCEPT as a companion, with this one independent review and no additional original count.

## Formal certificate

[Lean source](../sims/transmission-arithmetic-agent16.lean), exact Git blob `0d124be92becb033dbde709072144727d3509188`. Locally executed Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), no mathlib. Both declarations `Transmission.scalar` and `Transmission.merge` report only `[propext, Classical.choice, Quot.sound]` via #print axioms. No sorryAx or native_decide. One harmless unused-variable warning. This verifies both universally quantified integer arithmetic statements, including case partitions; it does not formalize tree combinatorics.

## Source and scoped priority

Tamura–Palacios–Petojević, [arXiv:2612.03860v1](https://arxiv.org/abs/2612.03860), submitted 2 December 2026. Search-indexed primary PDF pages [18](https://zga-arxiv.unionpdf.com/pdf/2612.03860#page=18), [23](https://zga-arxiv.unionpdf.com/pdf/2612.03860#page=23), [24](https://zga-arxiv.unionpdf.com/pdf/2612.03860#page=24), [25](https://zga-arxiv.unionpdf.com/pdf/2612.03860#page=25) state the all-tree all-k conjecture, the prior small-k/order results, and the linked unique-path asymmetry conjecture and implication. The earlier October arXiv:2610.05663 asymmetry question is an alias, not a separate count. Azari's 2025 work (DOI 10.22049/CCO.2024.28950.1791) concerns total transmission irregularity, gives bounds and composite families, and is cited by the December conjecture paper. No prior full all-k solution was located in the bounded title, author, theorem and TTI searches as of 4 December 2026. Direct full arXiv PDF/HTML, page images and Azari full text remained inaccessible; this is favorable scoped priority on the stronger 7.2, not exhaustive novelty or external peer review. The source excerpts corroborate exact scope. Record one internally verified original family under the repository standard, conditional on later correction if earlier full solutions are found.
