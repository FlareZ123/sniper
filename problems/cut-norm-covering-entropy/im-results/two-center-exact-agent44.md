# Exact two-center cut-norm covering radius, with arbitrary matrix centers

Agent 44, 2026-12-10, author-level companion; independent review requested. This strengthens the scalar-only exact theorem in [scalar-cover-exact-agent44.md](scalar-cover-exact-agent44.md). It is not another original-problem count. The original upper/lower bounds question has already been internally verified.

## Statement

For n>=1, let C(X)=max_{I,J subset [n]} |sum_{I x J} X|, and let d_2(n) be the least delta for which two closed C-balls of radius delta*n^2 cover [0,1]^(n x n). The centers can be arbitrary real matrices (external), or nonnegative matrices, or proper matrices in the unit cube. In all three models the exact answer is

    d_2(n) = n/(3*n+1)       for odd n;
             (n+1)/(3*n+4)   for even n.

The lower bound holds for arbitrary real centers; the explicit upper centers are proper. In particular at every even n, nonconstant centers give a strict improvement over the best two scalar centers, which require delta=1/3. At n=2 the two-center optimum is 3/10, not 1/3; at n=4 it is 5/16; at n=6 it is 7/22. All inequalities are for closed balls, including the endpoint.

## 1. Mixed-cut obstruction and row projection

For any finite ground set, write x(S)=sum_{i in S} x_i. Suppose x varies in the unit cube and u,v are fixed, possibly signed. Given two subsets P,Q with t=|P intersect Q|, the failures

    x(P) - (1-u)(P) > E,
    v(Q) - x(Q) > E

occur simultaneously for some x in the unit cube if and only if

    u(P)>E, v(Q)>E, u(P)+v(Q)-t>2E.       (1)

Indeed choose x=1 on P minus Q, x=0 on Q minus P, and let the overlap mass z be any element of [0,t]. The two largest residuals conditional on z are u(P)-t+z and v(Q)-z. The strict feasibility interval is nonempty exactly under (1), including t=0. This is the same rational interval lemma overlapFeasible in ScalarGap44.lean, with the written interval proof over the reals. The criterion applies to subsets of matrix entries as well, even when only rectangular subsets are permitted.

For the lower bound assume a two-center cover with delta<1/3 (larger delta already exceeds the claimed thresholds). Restrict the input to row-constant matrices A_ij=x_i. Averaging the entries of each center along each row, and using cuts of the form P x [n], yields a two-center cover of [0,1]^n in the subset-sum norm max_P |x(P)-b(P)|, with radius E=n*delta. The zero vector and all-one vector are distance n, so cannot be covered by the same center, as 2E<n. Label the vector centers B and C so B covers zero and C covers one. Define u=1-B, v=C. By the full-coordinate cut at the two endpoint inputs,

    u([n]) >= n-E, v([n]) >= n-E.

By (1), for any P,Q with u(P)>E and v(Q)>E,

    u(P)+v(Q) <= 2E + |P intersect Q|.     (2)

No clipping or nonnegativity assumption is made in this lower-bound step.

## 2. Symmetrized heavy family

Call P u-heavy if u(P)>E, and similarly for v. Since each total is at least n-E>2E, one of P,P^c is u-heavy. They cannot both be u-heavy: (2) with the disjoint opposite sets would force both v(P),v(P^c)<=E. Thus exactly one is u-heavy. The same holds for v. If P is u-heavy then (2) forces v(P^c)<=E, hence P is v-heavy. Conversely, v-heavy implies u-heavy. The common heavy family F is self-dual (exactly one of P,P^c in F) and intersecting by (2). In particular it is monotone under inclusion: if P is heavy and P subset Q is light, Q^c is heavy and disjoint from P.

Let w0=(u+v)/2 and scale w=lambda*w0 with lambda=(n-E)/w0([n]) in (0,1]. Every light set has w0(P)<=E and thus w(P)<=E (this is true also for negative sums since E>=0). Every heavy set has light complement, so w(P)>=n-2E>E. Both mixed bounds from (2) with the order of P,Q reversed give w0(P)+w0(Q)<=2E+|P intersect Q| for two heavy sets. Their sums are positive, so scaling preserves this. Therefore with T=n-E and g=n-3E>0 we have

    w([n])=T;
    for every P, w(P)<=E or w(P)>=T-E=E+g;
    if w(P)>E and w(Q)>E, w(P)+w(Q)<=2E+|P intersect Q|.   (3)

These are precisely Heavy in PivotCover44.lean. The following finite-set arguments allow signed weights; no unstated monotonicity of the weights is required.

## 3. Pivots, coordinate bounds, parity

A coordinate i is pivotal if there exists a light P not containing i such that P+i is heavy. There is a pivot by following any chain of subsets from the empty set to the full set. For pivotal i, the gap in (3) implies w_i>=g. Also P+i and P^c are both heavy, their overlap is the singleton i, and their union is all coordinates. Thus

    T+w_i <= 2E+1,

and hence w_i<=1-g.

If i is nonpivotal, the heavy/light bit does not change under toggling i: this uses monotonicity of F and absence of a light-to-heavy transition. Choose some other pivotal j with light P and heavy P+j. Removing i from P+j leaves a heavy set, and adding i to P leaves a light set; these sets differ in weight by w_j-w_i. The gap implies w_j-w_i>=g, so w_i<=1-2g. In particular every coordinate, pivotal or not, satisfies w_i<=1-g. Summing and using T=n-E,

    n-E <= n*(1-g) = n*(1-n+3E),

which simplifies to E>=n^2/(3*n+1), or delta>=n/(3*n+1).

For even n, let d_i=1-g-w_i>=0 and D=sum_i d_i=n*(1-g)-T. Suppose contrary to the proposed stronger bound that E<n*(n+1)/(3*n+4). Then

    D-g=(3*n+4)*E-n*(n+1)<0.

Take any P of size n/2, and d=sum_{i in P} d_i, so 0<=d<=D. Its weight is

    w(P) = n*(1-g)/2-d = T/2+D/2-d.

Since D<g and T=2E+g, this gives E<w(P)<T-E, contradicting (3). Thus even n requires E>=n*(n+1)/(3*n+4), or delta>=(n+1)/(3*n+4). This finishes the lower bound. (The stronger nonpivot coordinate bound also shows that even without parity, existence of a nonpivot forces the stronger radius.)

## 4. Proper centers attaining the bound

Odd n: the previously proved exact two-scalar result gives proper centers delta*1 and (1-delta)*1 at delta=n/(3*n+1). The proof includes n=1 and is given in scalar-cover-exact-agent44.md; its majority-side polynomial bound is in ScalarGap44.lean.

Even n=2m: put D0=3*n+4, delta=(n+1)/D0, and let e_i=1 for one distinguished row and 0 otherwise, f_j=1 for one distinguished column and 0 otherwise. Define

    U_ij = (2*n+5 - n*(e_i+f_j))/D0.

The three entry values (ordinary-ordinary, exactly one distinguished index, both distinguished) are in [0,1]. Use centers B=1-U and C=U. Their total masses are delta*n^2 and (1-delta)*n^2, respectively. Indeed sum e_i=sum f_j=1, giving U_total=n^2*(2*n+3)/D0. Set E_m=delta*n^2. B cannot have a negative cut failure on any input because B>=0 and B_total=E_m. C cannot have a positive cut failure because 1-C=B. Hence noncoverage would require positive failure at B on one rectangle R and negative failure at C on another rectangle S. By (1), it is sufficient to prove that whenever U(R)>E_m and U(S)>E_m,

    U(R)+U(S)-|R intersect S| <= 2E_m.    (4)

Each ordinary row has mean h=2*(n+2)/D0; the distinguished row has mean l=(n+4)/D0, and the same holds for columns. A side with at most m-1 ordinary indices has full-strip mass at most n*((m-1)*h+l)=E_m. Nonnegative entries make every rectangle on such a side light. Thus every side of a heavy rectangle contains at least m ordinary indices.

Write a,b for the ordinary row and column counts of R, and c,d for S; all lie in [m,2m-1]. Write e,f,g,h in {0,1} for their corresponding distinguished-index flags (here h is a flag, not the earlier row mean). The scaled rectangle mass and overlap lower bound are

    M(m,a,b,e,f)=(4*m+5)*(a+e)*(b+f)-2*m*(e*(b+f)+f*(a+e));
    O=(a+c-(2*m-1)+e*g)*(b+d-(2*m-1)+f*h).

The ordinary row and column intersections are at least the stated positive lower bounds because there are 2m-1 ordinary indices in each direction. The distinguished overlap contributes exactly the flag product. Thus D0*U(R)=M, D0*U(S)=M(m,c,d,g,h), and actual rectangle overlap is at least O. The following scaled gap inequality suffices for (4):

    G=2*(2*m+1)*(2*m)^2 - M(m,a,b,e,f)
       - M(m,c,d,g,h) + (6*m+4)*O >= 0.    (5)

For m>=3, (5) holds on the whole real box [m,2m-1]^4, with fixed flags. G is affine in each of a,b,c,d individually, so its minimum is attained at a corner (move one coordinate at a time to a nonincreasing endpoint). At the corner a=m+(m-1)*u etc with u,v,w,x binary, write P(m) for G. It is cubic in m. In powers of z=m-3 its four coefficients are

    C0=P(3)
    C3=(P(6)-3P(5)+3P(4)-P(3))/6
    C2=(P(5)-2P(4)+P(3)-6C3)/2
    C1=P(4)-P(3)-C2-C3.

All four coefficients are nonnegative for each of the 256 assignments of the eight bits (u,v,w,x,e,f,g,h). This is an exact finite certificate, not a bounded n experiment: TwoCenter44.coeffs checks all eight Bool quantifiers with kernel reduction; TwoCenter44.cubic proves the polynomial identity for symbolic m and all eight symbolic rational inputs; cornerNonneg and evenGap extend to every m>=3 and every real box point by the written nonnegative-coefficient and affine-endpoint argument. The rational certificate uses the identical polynomials, whose sign argument transfers directly to the real numbers.

For m=1,2 the integer side counts in [m,2m-1] are exactly the available endpoints. The same 256 bit assignments for each m are checked with the two strict heavy hypotheses retained, as TwoCenter44.smallEven. (Retaining these hypotheses matters; the unconditional gap inequality is not asserted for m=2.) This proves (5) for every potentially failing rectangle pair in all even dimensions, hence (4) and coverage by the two explicit proper centers.

For independent reproduction, the exact finite checks can be written as:

    from itertools import product
    def mass(m,a,b,e,f):
        return (4*m+5)*(a+e)*(b+f)-2*m*(e*(b+f)+f*(a+e))
    def profile(m,bits):
        u,v,w,x,e,f,g,h = bits
        a,b,c,d = [m+(m-1)*z for z in (u,v,w,x)]
        A,B = mass(m,a,b,e,f),mass(m,c,d,g,h)
        O = (a+c-(2*m-1)+e*g)*(b+d-(2*m-1)+f*h)
        H = (2*m+1)*(2*m)**2
        return 2*H-A-B+(6*m+4)*O,A>H and B>H
    for bits in product((0,1), repeat=8):
        p,q,r,s = [profile(m,bits)[0] for m in (3,4,5,6)]
        # 6 times the polynomial coefficients, avoiding division.
        c3=s-3*r+3*q-p
        c2=3*(r-2*q+p)-3*c3
        c1=6*(q-p)-c2-c3
        assert min(6*p,c1,c2,c3)>=0
        for m in (1,2):
            G,heavy = profile(m,bits)
            assert not heavy or G>=0

## 5. Formal evidence and limitations

Local Lean 4.36.0-rc2, dependency order (all files in sims/):

    lean -o ScalarGap44.olean ScalarGap44.lean
    LEAN_PATH=. lean -o TwoCenter44.olean TwoCenter44.lean
    LEAN_PATH=. lean -o PivotCover44.olean PivotCover44.lean

Exact source pins: ScalarGap44.lean e730805a4202638922b449004dc08dcee4ad79e4; [TwoCenter44.lean](../sims/TwoCenter44.lean) 141800d8181c6927e042ae275045ff6e204b9788; [PivotCover44.lean](../sims/PivotCover44.lean) 3395a11aec13c92c8560bef5003fa9a1c61ad4ea. All compiled successfully. The nine printed TwoCenter44 lemmas and five printed PivotCover44 lemmas have only propext, Classical.choice, Quot.sound. The finite computations use decide +kernel, no native_decide, no sorry. In particular heavy_lower and heavy_lower_even formalize the finite subset argument for every dimension, with all quantifiers over subsets as Boolean functions on Fin n. evenGap is an all-m rational symbolic theorem, not sampling. The real-valued matrix-to-vector reduction, symmetrization/scaling, conversion from matrix rectangles to side profiles, and odd upper argument are mathematical proofs; this is not yet a full formalization of the original real matrix covering statement.

The new theorem determines the exact unrestricted two-center threshold for every n, including arbitrary signed external centers in the lower bound. It does not determine the full unrestricted covering function for more than two centers or the critical leading constant. No separate source priority claim or independent ACCEPT of this companion is asserted here. It complements A49's fixed supercritical limiting integer theorem: the limiting transition is 1/3, and this result determines its exact parity-dependent finite-size displacement.
