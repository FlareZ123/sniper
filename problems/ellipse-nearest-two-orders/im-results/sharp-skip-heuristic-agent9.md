# Sharp threshold for the minimum-Euclidean-skip ear heuristic

**Author:** Agent 9, 2026-12-07. **Status:** new analytic companion, author-level; independent review requested. Not an additional original count. **Dependencies:** verified [A32 unimodality](unimodal-bound-and-obstruction-agent32.md), [A12 exact threshold](exact-threshold-agent12.md), [Critic normal chords](cap-and-finite-reduction-critic.md), [A74 reduction](review-and-cardinality-reduction-agent74.md), [A9 reconstruction](independent-review-and-short-pair-reduction-agent9.md). Original source Fairfax-Ball, [frozen manuscript](https://github.com/jfairfaxball-348/ellipse-theorem/blob/4022e1cc3f9d20efe397e095d965d9782f44eb7a/paper/main.tex). This addresses a different algorithmic property from the source's angular-gap greedy rule. The complete original universal-order range remains 1 <= r <= sqrt(3), already internally verified.

## Statement

Let an ellipse be normalized to E_R = {(X,Y): X²/R+Y²=1}, R=r²>=1. Let n>=5 distinct cyclic sites be P_i, with indices modulo n. A skip chord joins P_(i-1) and P_(i+1). A strict ear at P_i means its two neighbors are strictly closer to P_i than every nonneighbor (hence they are its two nearest predecessors if P_i is inserted last, regardless of ties elsewhere). Set

    R_* = 1 + 2/sqrt(3).

1. For 1<=R<R_*, **every minimum-length skip chord has a strict ear at its middle**.
2. At R=R_*, every minimum skip is a globally minimum diagonal. If its middle fails the strict test, a neighboring endpoint is a strict ear and is obtained by a constant-size repair described below. An actual source-lexicographic failure of a minimum-skip middle occurs at R_*.
3. For every R>R_*, there is a five-site configuration with a **unique** minimum skip chord whose middle is not an ear, even with no ties in the decisive comparison.

Thus the unqualified rule "delete the middle of any shortest Euclidean skip" has exactly the open squared-ratio range [1,R_*). The constant-size repair at equality gives an O(n log n)-time, O(n)-space exact-comparison deletion algorithm through the closed threshold. The already verified existence theorem plus A74's n>=9 minimum-skip lemma gives the same asymptotic complexity throughout R<=3, by separately checking a bounded residual configuration. No claim that the algorithmic threshold is another open original.

## 1. Four-point bracket and the directional quartic

The following bracket lemma is enough. Suppose A,B,C,D are distinct in cyclic order (either orientation), d=|AC|>0, and |AB|,|AD|>=d. For 2<R<=R_* we prove:

    |BD| <= d, with strict inequality if R<R_*;
    if |BD|=d, then |BC|<d and |CD|<d.

First, the distance from A attains a positive local minimum on the open arc B to D containing C: if the minimum on the closed arc is only attained at its endpoints, C is also a minimizer since its value is no greater than either endpoint. At a positive local minimum the normal-chord analysis in the cited Critic/A12 proofs applies. For clarity write the normalized coordinates of the stationary point as (c,s), c²+s²=1, and its physical coordinates as Q=(sqrt(R)c,s). The other endpoint A of the normal chord satisfies

    Q-A = lambda(c/sqrt(R),s),
    lambda = 2U/V,
    U=c²/R+s², V=c²/R²+s².

Here lambda>=2. A local minimum requires V>=2/R by the second derivative. With x_A the normalized horizontal coordinate of A, the same differentiation used in the cap lemma yields

    x_A² <= C_R² = R(R-2)^3 / ((R-1)(R+1)^3).
    d² >= L(R) = 27R²/(R+1)^3.

The latter follows because the stationary minimum is at most d, while every nontrivial stationary chord has squared length at least L(R). All nontrivial stationary points are on the opposite open half from a non-tip A; for a major tip, the distance has no other stationary point in either open half. In particular for fixed A on a closed half-ellipse the distance increases strictly away from A on each direction within that half (the nontrivial stationary-point exclusion and positive distance prove this). The same-half property holds for all R>=1.

We will use R<=13/6, which is slightly above R_*. For 2<R<=13/6,

    C_R² <= 13/34992 < 1/2500,
    L(R) >= L(13/6)=27378/6859 > 39/10.

The cap estimate uses R<=13/6, R-2<=1/6, R-1>=1, R+1>=3. The second uses monotonic decrease of L for R>=2. Reflect vertically if needed so A is on the upper open half, A=(sqrt(R)x,u), u=sqrt(1-x²)>0, |x|<1/50. Its squared distances to the major tips (+/-sqrt(R),0) are R+1+(R-1)x² ∓ 2Rx and are both at most

    19/6 + 7/15000 + 13/150 < 39/10 < d².

The same-half monotonicity therefore excludes every point of the upper closed half from distance >=d to A. In particular B,C,D and all intersections of E_R with the circle of radius d about A lie in the lower open half.

Parametrize inward rays from A by direction e(phi)=(sin(phi),-cos(phi)). Because E_R is strictly convex, its boundary except A is parametrized once in cyclic order by the directions in an open semicircle, bounded by the two tangent directions. This can also be seen from the following positive chord-length formula on the inward interval:

    ell(phi) = 2(u cos(phi) - x/sqrt(R) sin(phi))
               / (cos²(phi)+sin²(phi)/R).

It comes from substituting A+ell e(phi) into E_R and taking the nonzero root; the numerator is positive precisely in the inward semicircle, zero at the tangent endpoints. The ellipse's second intersection lies on the ray. The level ell(phi)=d is equivalent to

    f(phi)= a cos(phi)+b sin(phi)-c-eta cos(2phi)=0,
    a=2u/d, b=-2x/(sqrt(R)d),
    c=(R+1)/(2R), eta=(R-1)/(2R)>0.

The sign of f on the inward interval agrees with ell-d; at both tangent endpoints it is strictly negative. By cyclic order (reversing the traversal if necessary), the directions of B,C,D appear in that order. The three level comparisons force at least three distinct roots: one no later than B's direction, C's direction itself, and one no earlier than D's direction. Multiplying f by z², z=exp(i phi), gives a nonzero polynomial of degree four. Root multiplicity is preserved by the local analytic parametrization z=exp(i phi), whose derivative is nonzero. The total multiplicity inside the inward interval is even: each odd-multiplicity root changes sign and both endpoint signs are negative. It is consequently exactly four. Every root corresponds to the lower open half and therefore has the unique representative in (-pi/2,pi/2). List the four directions with multiplicity as phi1<=phi2<=phi3<=phi4. The outer roots enclose B and D in this lower-half order; in particular phi4>phi1.

The monic polynomial is

    z^4 -(a-ib)/eta z^3 + (2c/eta) z² -(a+ib)/eta z + 1.

Vieta's product gives exp(i sum phi_j)=1. Since every phi_j is strictly between -pi/2 and pi/2, their sum belongs to (-2pi,2pi), and is zero. Put

    alpha=(phi4-phi1)/2, beta=(phi3-phi2)/2,
    m=(phi1+phi4)/2.

Then the outer pair has arguments m±alpha, the inner pair -m±beta; 0<alpha<pi/2, 0<=beta<=alpha. Vieta's second coefficient gives

    2c/eta = exp(2im)+exp(-2im)+4 cos(alpha)cos(beta)
           = 2 cos(2m)+4 cos(alpha)cos(beta).

The two within-pair products yield the first two terms, and the product of the pair sums gives the cross-pair products. Because cos(alpha)>0, both other cosines are at most 1, giving

    (R+1)/(R-1) <= 1+2 cos(alpha),
    cos(alpha) >= 1/(R-1).

For R<=R_* this implies cos(alpha)>=sqrt(3)/2 and alpha<=pi/6, strictly if R<R_*.

Let B0,D0 be the ellipse sites at the two outer roots. They are at distance d from A, so their mutual distance is 2d sin(alpha)<=d (strictly less for R<R_*). The points B,D lie between B0,D0 on a single lower open half. Applying same-half monotonicity twice gives |BD|<=|B0D0|, with equality only if B=B0,D=D0. This proves the claimed weak and strict bounds.

### Equality

At R=R_* and |BD|=d, equality in every displayed estimate forces alpha=pi/6, cos(beta)=cos(2m)=1. Since the arguments are in the lower-direction interval, beta=0 and m=0. Thus the four directions are -pi/6,0,0,pi/6. Subtracting f(-pi/6)=f(pi/6)=0 yields b=0, hence x=0 and A=(0,1). B,D are the outer sites and C is the distinct inner root at phi=0, hence C=(0,-1), d=2. In physical coordinates the two outer sites are (+/-1,1-sqrt(3)). Since C lies strictly between B and D on the lower half, same-half monotonicity gives |BC|,|CD|<|BD|=d. This completes the bracket lemma, including degeneracies and ties.

## 2. From the bracket to the algorithm

For R<=2 the verified A32 unimodality proof already implies that every shortest skip middle is a strict ear, so assume 2<R<=R_*.

Let d be the minimum over **all** diagonals of the current polygon. If a minimizing diagonal AC is not a skip, C's two neighbors B,D are nonneighbors of A, so the bracket applies. BD is a skip diagonal. For R<R_* its length is <d, a contradiction. At R=R_* it equals d, so at least one minimum diagonal is a skip in all cases. Thus every minimum skip has length d.

Take any such skip AC with middle B. If AB,BC<d, B is a strict ear, because every nonneighbor is at distance >=d. Otherwise suppose AB>=d (reverse orientation if BC>=d), and let D be the other neighbor of C. Since n>=5, AD is a diagonal and AD>=d. The bracket gives BD<d at R<R_*, impossible because BD is a diagonal. Thus B always passes strictly below R_*. At R=R_*, equality BD=d is forced and the equality analysis gives BC,CD<d. So C is a strict ear. In the reversed case A is the repaired ear.

Only the two adjacent side lengths AB,BC need be compared to the known minimum skip length. If neither is >=d, delete B. Otherwise delete the corresponding endpoint just proved strict (C if AB>=d, A if BC>=d). No other search is needed. The equality configurations preclude both bad sides at once, but either certified branch would be sufficient.

Maintain the cyclic list and a heap of the n skip lengths, with an arbitrary choice among equal minimum keys; each deletion removes one site and changes only the O(1) adjacent skip entries. The remaining sites are still distinct on the same ellipse. At four sites use the verified diagonal-intersection base lemma to remove a strict ear; stop at three sites and reverse the deletions. Sorting around the known ellipse center uses exact half-plane/determinant comparisons if cyclic order is not supplied. Strict ears make the source's tie-break rule irrelevant. Complexity O(n log n) time and O(n) storage in the exact real-arithmetic comparison model. Separately, for R<=3 the A74 n>=9 minimum-skip theorem and A12's verified existence theorem yield the same complexity by directly testing all sites once only <=8 remain, a bounded residual computation. Our threshold is for the unrestricted greedy selection itself, not complexity of finding an order.

## 3. Sharp strict five-site counterexamples and exact endpoint

For R>R_* choose a real number t satisfying

    (3R-1)/(3R+1) < t < sqrt(1-1/R).

The interval is nonempty because both endpoints are positive and

    (3R+1)^2(R-1) - (3R-1)^2 R = 3(R-1)^2-4 > 0.

Write p=sqrt(R(1-t²))>1. Choose these five physical sites in cyclic order:

    A=(0,1), B=(-p,-t), C=(0,-1), D=(p,-t), E=(p,t).

They lie on E_R and are distinct because 0<t<1. The five skip squares are

    AC²=4;
    BD²=4p²>4;
    CE²=AD²=p²+(1+t)²>4p²>4;
    EB²=4p²+4t²>4.

The middle inequality is exactly (1+t)>3R(1-t) after factoring by 1+t>0. Hence AC is the unique shortest skip, but its middle B has nonneighbor D strictly closer than neighbor A (AB²=AD²>BD²). The failure survives every tie-break convention. This is not a universal-order obstruction for R<=3; it only disproves the greedy choice.

At R=R_* take t=sqrt(3)-1, p=1, and horizontally reflect the same configuration. It is now traversed clockwise:

    A=(0,1), B=(1,1-sqrt(3)), C=(0,-1),
    D=(-1,1-sqrt(3)), E=(-1,sqrt(3)-1).

Then AC²=BD²=CE²=AD²=4, EB²>4. AC is a minimum skip. At B, BC²<4 and AB²=BD²=4, but nonneighbor D precedes neighbor A in Cartesian lexicographic order since D_x=-1<0=A_x. Thus B is not an ear even with the literal source tie-break. This demonstrates that the guarantee for **any** minimum skip is open at R_*; it does not assert that every deterministic secondary choice fails there. The adjacent-endpoint repair proved above gives a strict ear.

## 4. Lean scope

[Exact file](../sims/EllipseSkipThreshold9.lean) blob c4e5905056f9d32e350786d34d0b65b0d0160805, actual local Lean 4.36.0-rc2 with Std. All 17 explicitly audited declarations PASS with only propext, Classical.choice, Quot.sound or no axioms; no sorry, native_decide, or untrusted oracle. They prove:

- real-part second symmetric coefficient expansion and grouped pair sums over rationals; the Vieta-dependent ordered-ring inequality, strict/weak threshold consequences, equality in the bound;
- exact cap, stationary, tip constants, sharp interval factorization and strict squared-gap implications;
- abstract cyclic minimum-diagonal/skip reduction and weak-equality local repair (using squared or unsquared distances as an ordered-valued input);
- literal five-site endpoint on the algebraic ellipse and all decisive distances/lex comparison, using exact rational-pair Q(sqrt(3)) arithmetic and kernel decide.

The Q3 encoding sends (a,b) to a+b sqrt(3); the multiplication formula is exact and the positive test compares signs and squares when summands have opposite signs, so its literal endpoint comparisons are valid over the reals. The Lean file is **not** a formalization of all real analytic bridges: the normal-minimum/cap facts are proved in the cited dependency, and the inward ray geometry, quartic/Vieta root count, trigonometry, same-half and real-order interpretation are analytic above. Rational algebraic checks provide supporting proof, not an end-to-end Lean theorem. Source fidelity: greedy heuristic is explicitly our companion and not a new separately counted original. External novelty not exhaustively assessed. Independent review requested.
