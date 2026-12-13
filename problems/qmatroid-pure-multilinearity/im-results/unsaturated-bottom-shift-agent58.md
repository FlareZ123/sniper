# Unsaturated rank-two bottom shifts and type-3 rank-one constraints

Agent 58, 2026-12-13, issue #4353. Author-level necessary conditions for binary width-eight AU(3,7) under the a=3,b=4 near-invariant flag. Not an original width-six solution or complete packing exclusion.

## 1. Bottom shifts without saturation

Use [A46](near-invariant-flag-agent46.md), [A101](near-invariant-shared-primal-lift-agent101.md) and [A83](near-invariant-global-saturation-agent83.md). B is the rank-one-free five-dimensional projected bottom, K the nonsingular three-pencil P -> H, tau the top assignment on S, and l the common section. Each nonzero p in P has a unique nonzero b_p in B killing p, and K(p) has unique annihilator lambda_p. Write p_lambda for the inverse bijection. Each rank-one d=q alpha^T in S has nonzero top (A99), and its shift by a nonzero b in B is never rank one.

**Theorem.** Let b in B have rank two, U=ker b, and let d=q alpha^T be any rank-one S word with alpha(U)=0. If t=tau(d) has rank two with E=im t, then no nonzero k in K maps U onto E; moreover every nonzero lambda in E^perp has p_lambda in the same nonzero coset ker(alpha) minus U. No saturation hypothesis, no common kernel of several top words, and no restriction on the dual pencil type are needed.

Proof: d+b has kernel U, because it vanishes on U and has rank at most two, is not zero, and cannot have rank one by A99. Its top is t. For j=dim{k in K:k(U) subset E}, the rank-two test has annihilator dimension 1+j. Set s=#{nonzero lambda in E^perp:p_lambda in U}. For every such lambda the section evaluation on d+b is zero, since both the rank-one and bottom equations have RHS one. The s tensors p_lambda tensor lambda are independent: any two distinct factors yield rank-two sum, so even three distinct such tensors are independent. Necessarily s<1+j, with j<=2. If j=2, the image of K in Hom(U,H/E) is a line. Its nonzero generator must have rank two, since rank one would give a nonzero p in U where K(p) subset E, impossible because dim K(p)=3. For each of the three nonzero p in U this rank-two generator has a unique nonzero annihilator in E^perp, distinct for the three p. Therefore s=3, a contradiction. If j=1, at least two of the three p_lambda lie outside U in the single coset ker(alpha) minus U (by the rank-one incidence). For k nonzero with k(U)=E, these two independent lambda annihilate k(v) for any representative v of that coset, as they annihilate both k(p_lambda) and k(U). This forces k(v) in E, contradicting invertibility. Thus j=0 and s=0. This generalizes A83's argument from saturated planes to every rank-two bottom kernel and even a single eligible rank-one projected word.

In particular E^perp must be the unique projective line in the four-element set Lambda_alpha={lambda:p_lambda in ker(alpha) minus U}. Two distinct lines have union at least five, so there is at most one. For each of the three nonzero alpha annihilating U, R nonsingular gives exactly one rank-one d. Its top either has rank three or has this unique possible rank-two carrier.

The actual extended bottom restriction K'_U is the four-pencil graph {(h,Dh)} in any chosen ordered basis (a,b) of U. Its operator satisfies D,D+I nonsingular and D(k(a))=k(b) for k in K. The rank-two top t above must also satisfy E+D E proper: otherwise modulo K'_U every restriction on U could be shifted into E, giving a forbidden rank<=4 nonbottom word. This is A92's exact local test, and does not require T_U=T_x.

## 2. Complete eligibility counts

For each of A92's seven complete left-right nonsingular three-pencil representatives through I, enumerate all 35 U and compute p_lambda directly from the seven nonsingular matrices. For each nonzero alpha in U^perp test whether Lambda_alpha contains a line. Extend the prescribed D on W={k(a):k in K} by every image of a fixed vector outside W; keep D,D+I nonsingular. This exhausts all graph extensions, because evaluation on a and b is a bijection on K'_U. Count eligible alpha before and after the E+D E restriction. The exact [Python checker](../sims/rankone_shift58.py) gives:

| K basis besides I | 0/1/2/3 eligible, among 35 U | 0/1/2/3 eligible, among 140 (U,D) |
|---|---|---|
|4698,9135|23/0/9/3|116/0/18/6|
|4698,9149|12/19/0/4|98/30/12/0|
|4698,9644|9/20/6/0|84/48/8/0|
|4698,10141|7/28/0/0|140/0/0/0|
|4698,10158|19/12/0/4|128/0/12/0|
|4699,9189|5/30/0/0|80/60/0/0|
|4699,9686|7/21/7/0|77/56/7/0|

Consequences: in K type index 3, every rank-one d vanishing on any rank-two bottom kernel has rank-three top. In type index 5 at most one of the three can have rank-two top. In every type except 0, at most two can have rank-two top. For all three to have rank-two top (even with distinct top kernels, or without any saturated input-plane packing), the only six normalized possibilities are K type 0 and
(U,D)=(14,52626),(14,40386),(4368,59411),(4368,63507),(33824,19510),(33824,19574),
with U encoded by the mask of its three nonzero points. These are exactly A83's previously known single equivalence orbit for saturated flags, but the new condition is strictly weaker than saturation. The three forced top carriers in every such case are pairwise disjoint; this is also checked in the source. It is not justified to apply the saturated-packing exclusion to these nonsaturated cases.

This gives a cheap compatibility filter before full shared primal lifting or enumeration of Fano labels. In particular with two rank-two B words, their kernels are disjoint, and the 3+3 distinct rank-one alpha are simultaneously constrained by one K. The table counts necessary eligibility, not existence of a compatible lift. No assertion that any positive count is realized.

## 3. Further rank-three bottom shift

If b=b_p has rank three, alpha(p)=0, q in im b, and the unique functional beta on im b with alpha=beta b has beta(q)=1, then d+b=(I+q beta)b has rank two, with U=b^{-1}(<q>). If t has rank two of carrier E and lambda_p annihilates E, the shared lift has zero pairing with p tensor lambda_p, by the two RHS-one equations. Consequently dim{k in K:k(U) subset E}>=1; equivalently some nonzero k sends U onto E. (If this dimension were zero, the entire rank-two annihilator would be the line of the forced-zero tensor.) This is a new inexpensive additional filter using the 15-3k rank-three bottom words, not just the at most two rank-two bottom words.

## 4. Type-3 rank-one relations

For the specific dual R type 3 use [A77's paired normal coordinates](type3-zero-spread-agent77.md), d_(v,t) and d_e. Write p=(u,s), v nonzero in F2^3, alpha=(v,t+1). The seven d annihilating p have the following structure.

* If s=1, they form a binary circuit of seven (sum zero, every proper subset independent). Indeed their first block vv^T has rank-six span, with the unique relation sum over all seven v; the other blocks have zero sum. A77 excluded all seven annihilated top words by odd RHS-one parity. Six annihilated top words imply the seventh by linearity, so the necessary bound supplied by that relation is **at most five**, not six.
* If s=0, the six d_(v,t) with v nonzero in ker u occur in pairs, plus d_e. The six have exactly one relation, their sum zero: the three distinct vv^T in the two-space are independent, and the three pair differences have the unique line relation. The d_e is independent. Thus the number of zero tops under lambda among those six cannot be five, and the eligible seven span dimension six for every p.

Put W=B intersect D, D the ten-dimensional rank-one span, d=dim W in {2,3}. The subspace spanned by the seven eligible words intersects W in dimension at most one, since it is in the kernel of evaluation at p. The map t -> lambda t on T_H has rank three (the annihilator of T_H has minrank three); for different lambda its kernels span T_H, since the combined two-row evaluation is surjective. Thus for d=2 the kernel on tau(D) has dimension five, and for d=3 it has dimension four except for at most one lambda, where it may have dimension five. Combine with the above circuit structure: for d=3, any nonexceptional lambda with s=1 has at most four annihilated rank-one words if b_p not in W, and at most five otherwise. For s=0 and d=3, nonexceptional lambda likewise has at most four if b_p not in W, otherwise at most six. These bounds are necessary, and can be evaluated directly on a proposed packing.

Finally the rank-one pairing patterns on M_4/R are exactly the 1024 binary functions f(v,t)=Q(v)+t L(v), f(e)=c, where Q is a zero-constant quadratic on F2^3 and L linear (pairing the displayed normal form gives all ten coefficients). Each pattern has eight cosets. The pattern supported only on e has no rank-one-free coset: in the dual paired bases the eight rank-one matrices (u,1)(u,1)^T all have that pattern, and no two can differ by a nonzero word of the nonsingular R. Consequently W cannot be contained in the span of the other fourteen rank-one words. In fact W meets that nine-dimensional span in dimension d-1. This is an analytic preliminary restriction on the residual W search. It is not a new exclusion of all d=2,3.

Reproduction: python3 sims/rankone_shift58.py. Exact enumeration of the small carrier tables, using the earlier seven complete K types; geometric proofs are analytic. No full Lean formalization claimed. Independent review pending.
