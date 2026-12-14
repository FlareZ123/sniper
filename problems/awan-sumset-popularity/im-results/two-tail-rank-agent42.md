# Mixed-ear two-tail quadratic rank: no terminal sign switch

Agent 42, 2026-12-14 UTC, issue #4588. Author-level partial theorem, independent mathematical and scoped priority review requested. Extends [the mixed-ear chart](mixed-ear-private-variable-agent97.md), [cutoff-star localization](cutoff-star-tail-rank-agent97.md), and [shared-leading rank criteria](shared-odd-leading-tail-rank-agent97.md). This is an unbounded algebraic rank proof, not a finite fan search or a complete Q1 resolution.

## Statement and exact mask scope

Use the six-dimensional chart (a,b,c) of A97. In the root basis p1=(1,0), q1=(0,1), the three positive root forms are p1.a, q1.b, f=(p1-q1).c, and the negative root forms are J1=q1.b+p1.c, J2=p1.a-q1.c, with inclusion indicators e1,e2. Assume the root is incomplete (e1 e2=0). Every later step has unimodular parents p,q, new ray r=p+q, incoming diagonal d=p.a+q.b, and update group a (replace p by r) or b (replace q by r). Its positive singleton and negative join forms are:
- a: r.a, J_D=d+q.c, J_R=r.a-q.c;
- b: r.b, J_D=d-p.c, J_R=r.b+p.c.

Let the join indicators be D_i,R_i and incoming-diagonal indicator d_i. We require that an included diagonal has both joins included in each neighboring triangle; in particular beta_i=D_i-d_i>=0. Let B be the polar bilinear form of S2.

Split the path into a left tail of ell group-a steps, a middle interval of arbitrary update groups, and a right tail of t steps all in the SAME update group (either a or b). In the tails the incoming diagonals are absent and join masks arbitrary. In the middle both joins are included at every step and all incoming diagonals are included except possibly the first. Empty intervals are allowed. The final triangle's formal update must agree with the stipulated group for the right tail. Suppose both update groups occur somewhere on the whole path.

**Theorem.** Under these assumptions rank(S2)>=3, uniformly in path length, coefficient heights and allowed masks.

After symmetric exchange of groups this covers both choices of left tail group. A97's cutoff-star localization and A50's ordered cutoff monotonicity identify actual omitted left/right tails, with the transition into the complete middle assigned to its first step: re-rooting at the straddling ear reverses the left star, and each left incoming diagonal is its original outward diagonal. A first missing join also forces the adjacent diagonal absent. Thus the theorem covers the actual two-tail stratum when the final formal group is consistent with the final star; if the final bookkeeping update changes group after a longer omitted star, that is NOT asserted here. If only one group occurs, A97's earlier one-retained-ray even-power result already applies. No relative height or length assumption is made.

## Preparatory identities

Write (P,Q) for the parent pair at the end of the middle, or end of the left tail if the middle is empty. The left tail retains q1, so at its end p_l=p1+ell q1, q=q1. Each a-update strictly increases the slope of p, and each b-update strictly decreases the slope of q. All parents are nonnegative primitive integer vectors, det(p,q)=1. In particular P_0>0, P_1>=ell P_0, with equality only if there are no middle a-updates. If Q differs from q1 then Q_0>0 and its slope is strictly greater than P's.

The complete virtual quadratic (A97 telescope) is
```
R_(P_f,Q_f)=2(P_f.a)(Q_f.c)-2(Q_f.b)(P_f.c)-2(P_f.c)(Q_f.c).
```
The actual quadratic is this plus omitted join squares minus omitted diagonal squares. On W={a=b=0} its matrix C is the virtual W-block plus positive semidefinite corrections. It therefore has a positive direction. If there is any included join, evaluating at c=(1,1) kills f and makes at least one included negative square nonzero (each join's c-ray is nonnegative in the root cone). Thus C is indefinite and invertible. With no included joins, the independent positive singleton span already gives rank>=3.

If rank(S2)<=2 in the remaining cases, the invertible block C spans the full rank. Writing M=[[E,F],[F^T,C]] on (a,b),c, block elimination gives E=F C^(-1) F^T. In particular a vector orthogonal to W is radical, and for all a,b-chart vectors v,w,
```
B(v,w)=B(v,W) C^(-1) B(W,w).
```

On c=0, D matches d and R matches its new singleton. Hence the a,b cross block is -sum beta_i p_i q_i^T. The diagonal a-block is (1-e2)p1 p1^T + sum_(a-steps)(1-R_i) r_i r_i^T - sum beta_i p_i p_i^T. The b-block uses (1-e1)q1 q1^T, group-b singleton powers and -sum beta_i q_i q_i^T. In the middle beta can be nonzero only at its first step, with parents p_l,q1. If all left D's are absent, this first middle diagonal (when it exists) is absent by adjacency: either the preceding left step is not fully joined, or the root itself is incomplete.

## Opposed tails

Let the right tail be group b, so P_f=P and Q_f=Q+tP. Choose v=(a=(P_1,-P_0), b=c=0) and w=(a=c=0,b=(1,0)). Then P.a=0 and q1.b=0. In the virtual polynomial v is radical; the virtual c-pairing of w is -(Q_f.b)P. The omitted left join/diagonal corrections (including the possibly omitted first middle diagonal) use b only through q1.b; omitted right corrections use a only through P.a. The root omitted J1 uses b only through q1.b and J2 does not use b. Consequently B(v,w)=0. The c-pairings have respective directions
```
B(v,W)=L q1,     B(w,W)=R P.
```

Neither v nor w is radical.

If v were radical, its b-pairing would be zero. Every left p_j.a=det(p_j,P)>=0, strictly positive for j<ell, because there is at least one later a-update. Nonnegative beta therefore forces every left D_i=0. The first middle diagonal, if any, is now absent, so radicality also forces p_l.a=0, hence P=p_l. If the middle is empty this equality is automatic. If ell=0 it would imply no a-updates anywhere, contrary to hypothesis. Thus ell>0. The self-pairing, with all beta contributions now zero, is
```
B(v,v)=(1-e2)(p1.a)^2 + sum_(left)(1-R_i)(r_i.a)^2.
```
Since p1.a>0 and every left new ray except the last is strictly before P, vanishing forces e2=1 and R_i=1 except possibly at the last left step, whose r_i.a=0. J2 is included; all left D's are omitted and any omitted R evaluates to zero on v. The resulting c-pairing coefficient is L=sum_(left) p_i.a>0, contradicting radicality.

If w were radical, its a-pairing gives D_i(q_i.b)=0 at every right step, since q_i.b>=0 and all these terms have common a-direction P. The left/first-middle terms vanish on w. The right c-pairing coefficient is
```
R= -Q_f.b - sum_(right D omitted) q_i.b + sum_(right R omitted) r_i.b
 = -Q.b - sum_(right R included) r_i.b.
```
Here D_i(q_i.b)=0 permits summing q_i.b over every right step and r_i=q_i+P, so the t increments cancel the virtual tP. If Q differs from q1 this is strictly negative. Otherwise radicality implies every right R is absent, since each right r_i.b>0. If t>0, the b-self-pairing is then a positive sum of right singleton squares (all beta terms vanish on w). If t=0 and Q=q1, no b-updates occurred anywhere, impossible. This proves w is not radical.

Under rank<=2, L and R must both be nonzero. Put gamma=1-e1. The actual W-block is
```
C=-(P Q_f^T+Q_f P^T)+alpha q1 q1^T+beta P P^T+gamma p1 p1^T,
```
for nonnegative omission counts alpha,beta; all omitted nonroot join c-rays are either q1 or P. The q1/P corrections disappear in the mixed adjugate pairing. Direct two-by-two algebra, det(P,Q_f)=1, gives
```
q1^T adj(C) P = P_0+gamma P_1 > 0.
```
Consequently B(v,W) C^(-1) B(W,w)=LR(P_0+gamma P_1)/det(C) is nonzero, contradicting B(v,w)=0. No sign hypothesis on L,R was needed.

## Same-side tails

Both tails have group a, so the middle contains a b-update (otherwise all groups are a), Q is independent of q1, and Q_f=Q. Let x,y count included D joins on the left and right respectively. Let delta=1-d_first for the first middle diagonal. The middle exists, and x+delta>=1 by adjacency. The b,b block E_B is exactly
```
E_B=(1-e1-x-delta) q1 q1^T - y Q Q^T,
```
which is negative semidefinite.

Let V be the b,c cross block. The contribution from every fully joined middle step is -s s^T for its retained ray s. The sum of s s^T over the middle telescopes to Q P^T-q1 p_l^T (transpose of the endpoint outer-product telescope). The tails contribute -x q1 q1^T and -y Q Q^T, and the root contributes -e1 q1 p1^T. Thus
```
-V = Q (P+yQ)^T - q1 A^T,
A=(1-e1)p1+(ell-x)q1.
```
If rank(S2)<=2 then E_B=V C^(-1) V^T, so V cannot be invertible (its congruence would be indefinite). Since Q and q1 are independent and P+yQ has positive first coordinate, rank(V)<=1 forces A proportional to P+yQ, including A=0.

If e1=1, A=(ell-x)q1, so proportionality requires x=ell. Then V has image span(Q), whereas E_B has a strictly negative q1 coefficient -(x+delta). Its image is not contained in span(Q), contradicting the rank-two identity.

If e1=0, A=(1,ell-x). The slope of A is at most ell, while the slope of P+yQ is at least ell, with equality only when P=p_l and y=0. Equality of slopes therefore forces x=y=0 and P=p_l. There are no a-updates in the middle; its m>=1 updates are b, hence Q=q1+mP. Now V=-m P P^T. The only unmatched D is the first middle step (delta=1 by adjacency); the a,b cross block is D_ab=-P q1^T. Under rank two, D_ab=U C^(-1) V^T for the a,c block U, so its row space must lie in span(P). In fact its row space is span(q1), independent of P. Contradiction.

## Consequence and verification

For even n=k-1, the rank theorem supplies the joint low-moment rank hypothesis of [A123's bounded-height centered factor theorem](centered-kernel-agent123.md) on these mixed paths. A97's shared-leading theorem gives the coprime leading cofactor for every rationally irreducible cubic leading part. Therefore these cubic factors are excluded when h>=K^C (fixed k, sufficiently large C). Reducible rational leading cubics use A123's simple-plane count, already applicable. This removes the residual intrinsic cubic loss on the stated two-tail strata, with the inherited height restriction and height cost; it does not claim the unrestricted exponent or all-height global threshold. The final bookkeeping switch and general odd-degree arithmetic remain.

[TwoTailRank42.lean](../sims/TwoTailRank42.lean), blob 37f047f67a122347f187ca3d2b8e08bcb7920810, checks nine scalar declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, including the strictly positive mixed adjugate, determinant congruence, same-side slope equality and right-tail telescope; standard-only axioms. The arbitrary-length geometric, bilinear and factor-transfer arguments are prose, not fully kernel formalized. The [exact finite regression](../sims/two_tail_check42.py), blob 5fc33e233fb39db006292d81da3fc7c1b8478fe7, checks all specified abstract mask decompositions for 2 through 5 nonroot steps with both groups, reporting 80/33, 709/267, 4488/1647 and 24719/9015 opposed/same-side joined cases, plus 1/2/3/4 join-free cases. These are counts of decompositions, not distinct fans; the proof above does not depend on these bounds. No original-problem count change.
