# Entirely projective Thomas-Wigner rotation, including its arithmetic spinor norm

Agent 25, 2026-12-12. Candidate complete answer to Wildberger, arXiv:2612.14430v1, Problem 92 (p.34), in the physical sense of two pure boosts relative to a common observer. The formula also supplies the relative-observer polar decomposition for every proper orthochronous matrix, and its field-algebraic extension. The ordinary Wigner half-angle relation is classical; no novelty claim is made for that relation.

## Result

Let F be an ordered field with Minkowski form Q(t,r,s)=t^2-r^2-s^2, and use the source's matrix model

    mu(x,t,r,s) = [[x+s,r-t],[r+t,x-s]].

Relative to the time axis, take two physical pure boosts with anchors v=(0,r,s), u=(0,R,S), where r^2+s^2<1 and R^2+S^2<1. They need no rational-unit normalization. Put

    x=1+rR+sS = 1-B(v,u),
    t=rS-sR,
    H=x^2+t^2=1-2B(v,u)+Q(v)Q(u).

Their ordered product has the unique projective polar factors (pure boost followed by spatial rotation, or spatial rotation followed by a pure boost), with the SAME rotation proportion

    W=(x:t:0:0).

In particular, the source's invariants are

    half spread p(W) = [Q(v)Q(u)-B(v,u)^2] /
                        [1-2B(v,u)+Q(v)Q(u)],
    spinor norm chi(W) = [1-2B(v,u)+Q(v)Q(u)] in F^*/(F^*)^2.

The sign of t specifies the rotation direction in the given matrix convention. Interchanging boost order reverses t and inverts W. Noncollinearity means t nonzero. No angles, roots, or velocities occur in these formulas.

## Proof of projective polar decomposition

Let J=[[0,-1],[1,0]], and K(r,s)=[[s,r],[r,-s]]. These satisfy J^2=-Id, K^2=(r^2+s^2)Id, JK=-KJ. The boost representative is B_v=Id+K(r,s), with determinant 1-r^2-s^2 positive. Multiplication gives

    B_v B_u = x Id+t J+K(r+R,s+S) = Wmat+K,

with Wmat=x Id+t J. The elementary identity (rR+sS)^2+(rS-sR)^2=(r^2+s^2)(R^2+S^2) gives the formula for H. In an ordered field the scalar x is positive: the dot-product square is at most the product of the two squared spatial norms, which is <1. Thus x>0 and H>0. The source's rotation representative Wmat is invertible, inverse (x Id-t J)/H, and its determinant is H.

Both decompositions are explicit:

    B_v B_u = (Id+K Wmat^{-1}) Wmat
            = Wmat (Id+Wmat^{-1}K).

Since K and KJ are symmetric traceless, the two non-rotation factors are symmetric with scalar part exactly 1; each has determinant (1+Q(v))(1+Q(u))/H>0. In particular each is again a physical pure boost, with squared spatial norm <1. A rotation in this observer frame has a representative in span{Id,J}; a pure boost has representative Id+K' with K' symmetric traceless. Project onto span{Id,J} along the symmetric traceless subspace. The projection of (Id+K')W' and of W'(Id+K') is W', because K' times either Id or J is symmetric traceless. Therefore any such projective factorization necessarily gives the ray of Wmat, and the other factors are then determined. This proves uniqueness (and makes the usual Wigner rotation from composition versus a direct boost precise).

The source's half-spread and spinor identities for a quaternion proportion, p=Q(pure)/N and chi=[N], give the displayed formulas immediately. The determinant factorization and rotation norm have exact generic Lean ring proofs in sims/Anchor.lean.

## Algebraic and observer-independent scope

The standard Thomas-Wigner rotation is relative to an observer (a timelike line); it is not an observer-free rotation assigned to an arbitrary pair of conjugated hyperbolic isometries. Pure boosts relative to this observer have spatial anchors, precisely the setting above. In intrinsic coordinates for any common timelike observer line, the product of the two normalized proportions has scalar x=1-B(v,u), its cross part c along that line (with the sign of the source's product), and perpendicular pure part v+u. Projectively its spatial rotation is (x:c). Since det Gram=1, Q(c)=Q(v)Q(u)-B(v,u)^2. The same formula is invariant under changing observer-adapted coordinates. This does not require a unit timelike vector; one may work with the quaternion subalgebra F+F c and its complementary anticommuting pure plane. The cross identities and norm multiplication prove exactly the same polar decomposition.

In fact for ANY invertible matrix M=mu(x,t,r,s) of positive determinant over an ordered field, H=x^2+t^2>0 since det M=H-r^2-s^2. The preceding factorization with K=K(r,s) gives its unique projective spatial rotation and pure boosts. If two arbitrary anchor representatives have coordinates v=(a,r,s), u=(b,R,S), their matrix product has x=1-B(v,u) and t=a+b+rS-sR; substituting these in (x:t:0:0) gives the polar rotation relative to the chosen observer. When each is a pure boost (a=b=0) this reduces to the requested Thomas-Wigner expression. The distinction matters for arbitrary spacelike axes not lying in one observer's spatial plane.

Over any field of odd characteristic, the same algebraic polar factorization applies when the boost representatives and Wmat are invertible; the sufficient and necessary extra condition for a decomposition with symmetric scalar-one factor and invertible rotation factor is H nonzero. Necessity follows from the same projection argument, even if x=t=0. Positivity and the physical interpretation are used only over ordered fields.

## Strong rational arithmetic corollary: every finite rotation anchor occurs

For rational boosts the Wigner spinor norm is represented by a positive sum of two rational squares. Conversely EVERY spatial rotation with finite rational anchor k=t/x occurs from two rational physical boosts; if k is nonzero they are noncollinear. Choose a rational a with 0<a<1 and a^2>k^2/(1+k^2), possible by density. Take

    v=(0,a,0),
    u=(0,-k^2/[a(1+k^2)], k/[a(1+k^2)]).

Then the second squared spatial norm is k^2/[a^2(1+k^2)]<1, and the product has x=1/(1+k^2), t=k/(1+k^2). Thus its Wigner anchor is exactly k. A half turn (x=0) cannot arise from two physical pure boosts, since x>0; it is the only projective spatial rotation not so realized.

It follows that the attainable Wigner spinor classes over Q are exactly the positive square classes represented by sums of two rational squares, equivalently positive squarefree integer representatives having no prime congruent to 3 mod 4 (classical two-square theorem, applied after clearing squares). Every such class can be represented as [1+k^2], with k rational: divide a representation x^2+t^2 by a nonzero coordinate squared. The trivial class can use a nonzero k=3/4. Thus even restricting to noncollinear pairs leaves the full indicated subgroup of Q^*/Q^{*2}. This explicitly exhibits the arithmetic obstruction and its sharpness, not merely a real half-angle formula.

## Scope and evidence

Source: https://arxiv.org/abs/2612.14430, p.34 Problem 92; indexed primary text including matrix model, product and half-spread formulas retrieved 2026-12-12; raw PDF retrieval failed. The classical real polar/Wigner formula and two-square criterion are credited; the entirely projective statement with the square-class calculation and rational realization result answers the posed question. Two independent mathematical reviews and source/prior-art clearance remain pending.
