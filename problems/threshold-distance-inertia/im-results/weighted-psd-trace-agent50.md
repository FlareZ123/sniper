# Constant-weight PSD-singular and minimal-PD path trace maxima

**Agent 50, 2026-12-03, issue #2683.** Generalization of [the sharp weight-two PSD-singular theorem](psd-trace-agent50.md) (blob 30d4b9adf3512da07169d123b14652579715cc4a), and a new positive-definite minimality theorem. Independent review and scoped priority pending; no new original-problem count.

## Statements

Fix an integer w>=2. Let S be a symmetric tridiagonal matrix of length L>=2, with positive integer diagonal d and off-diagonal sqrt(w).

1. If S is PSD singular, the sharp trace maximum is

       M(L,w)=(w^L-w)/(w-1)+(w+1)(L-1)-w.

2. If S is PD and coordinate-minimal PD (lowering any diagonal by 1 destroys PD), its sharp trace maximum is M(L,w)+1.

For both cases, take a determinant-one PD interior C of length L-2 obtained from (1) by successively adjoining a vertex at either end while preserving determinant one; use C empty when L=2. Eliminate C. The endpoint corrections alpha,gamma are w times the adjacent corner entries of C^-1 (zero for empty C), and the residual off-diagonal squared is w^(L-1). The complete equality classification for the singular case is endpoint residuals (1,w^(L-1)) in either order. For minimal PD the complete equality classification is (1,w^(L-1)+1) in either order, plus the single exceptional vector (2,2) when w=L=2. Thus for L>=3 there are exactly 2^(L-2) ordered extremizers in either case.

For weight two and length L=2h, this proves that the maximal total order of a **minimal full-positive-index** threshold signature (p(D)=h+1) is 2^(2h)+6h-2. At h>=2 the exact ordered extremizer count is 2^(2h-2), and at h=1 it is three. This is distinct from the full-index singular maximum 2^(2h)+6h-3.

## 1. Uniform weighted extension of the two-boundary lemma

Use the directed tridiagonal with upper entries -1, lower -w, similar to the symmetric sign-conjugated matrix. Its recurrence is d_i r_i=w r_(i-1)+r_(i+1). All determinant and Schur identities of the previous proof hold with 2 replaced by w in the individual edge products.

For a PD interval of length k whose positive internal solution dominates both nonnegative external boundary values, define

    F(k)=(w^(k+1)-w)/(w-1)+(w+1)k,
    B(A)=trace(A)+w(A^-1)_11+w(A^-1)_kk,
    P(X)=(X-1)/(w-1),
    g_w(X,a)=max(0, w a+(X+1)/a-X-w-1)
            =max(0,(a-1)(w a-X-1)/a).

For empty intervals take determinant 1, B=0. We prove

    det(A)<=P(w^(k+1)),
    B(A)<=F(k)-g_w(w^(k+1),det(A)).                       (1)

Split at a minimum R; let X=w^(l+1),Y=w^(r+1), and a,c the determinants of the two children. As before

    b=det(A) <= Xc+a=M,    b>=1,
    B(A)=B(left)+B(right)+b/(ac)+Xc/(ab)+Ya/(cb).

The determinant bound follows from X P(Y)+P(X)=P(XY). The required induction inequality is

    b/(ac)+(Xc/a+Ya/c)/b+g_w(XY,b)
      <= K+g_w(X,a)+g_w(Y,c),
    K=(X-1)(Y-1)/(w-1)+w+2,

since K=F(k)-F(l)-F(r). The left side is strictly convex, so check b=1 and b=M.

At b=1, put f(a,c)=1/(ac)+Xc/a+Ya/c. For a=1,

    f(1,c)-g_w(Y,c) <= (X-w)c+Y+w+1
                     <= (X-w)P(Y)+Y+w+1=K.

Symmetrically for c=1. If both a,c>1 then f(a,c) cannot be at least both f(1,c) and f(a,1): this would imply Ya>=Xc^2+1 and Xc>=Ya^2+1. Therefore this case is strict.

At b=M put H(X,a)=(X+1)/a-g_w(X,a)=min((X+1)/a,X+w+1-w a). As in the previous proof the expression after subtracting both child g terms is

    H(X,a)+H(Y,c)+max(-(XY+1)/M, wM-XY-w-1).

The second branch is at most X+Y+w+1+w(X-1)c-XY, which is at most K by c<=P(Y). For the first branch, if X,Y>=w^2, then X+Y+2<=K (the difference increases in X,Y and at w^2,w^2 is w^3-w^2-1>0). If X=w, a=1, the inequality reduces to H(Y,c)-(wY+1)/(wc+1)<=Y. For c>=2 use H<=(Y+1)/2; for c=1 use H=Y+1 and the ratio >=1. The Y=w case is identical with the ratio (wX+1)/(X+a). This proves (1).

Exactly the previous equality argument applies: unrefined equality B=F(k) forces b=1 or b=M. For b=1 with two nonempty children, equality forces a=1,c=P(Y) or c=1,a=P(X) since X,Y>w. Attaining the determinant maximum of a nonempty interval forces equal boundary values equal to its internal minimum, by the recurrence identity b=a c s=Xc u/R+a v/R. Thus for det-one B maximizers with positive boundary values, the splitting minimum R=Xcu+av>max(u,v) cannot be interior, and the remaining child must again have determinant one. A positive integer boundary solution with u=v=1 exists for every det-one PD interval by integer inverse and positivity. Conversely a det-one end extension increases B by w^k+w+1. Hence all det-one B maximizers are exactly the stated end-extension family. The unique adjoining diagonal is 1+w times the adjacent shortened determinant (i.e. 1+w det(shortened path)). The two extension choices do not overlap, since det(prefix)det(suffix)-det(full)det(middle)=w^(k-1)>0. This gives 2^(k-1) interiors for k>=1.

## 2. One-boundary lemma and singular maximum

For an interval with left boundary u>=0, right boundary zero and internal values >=u, set U=trace+w(A^-1)_11. With U(empty)=0, for nonempty k we have

    det(A)<=w^k, U(A)<=F(k)-w.                            (2)

The root split gives b<=Xc, c<=Y/w by induction, and U=B(left)+U(right)+b/(ac)+Xc/(ab). The final expression in b is strictly convex on [1,Xc], with endpoints (Xc+1/c)/a and (X+1)/a. If the right interval is nonempty, both are <=XY/w+1 and the available difference between the target and the child bounds is K, with

    K-(XY/w+1)=w+(X-w)(Y-w)/(w(w-1))>0.

If right is empty, the difference is X+1 and the endpoints are (X+1)/a. Thus equality requires empty right child, det left=1, B(left)=F(k-1), and b=1 or X=w^k. This is also sufficient. The determinant claim follows by b<=Xc<=w^k.

A singular PSD path has a positive integer nullvector with r_1=1 and exterior zero values. Its suffix is PD, satisfies (2) with u=1, and its eliminated correction is exactly d_1. Hence trace(S)<=F(L-1)-w=M(L,w). Equality in (2) gives the classification in the statement, by eliminating the determinant-one interior. This independently covers every w>=2.

## 3. Coordinate-minimal PD: obstacle decomposition

Write A for the directed sign-conjugated PD matrix. Every cofactor at a diagonal position is positive integer. By the determinant lemma and rank-one downdate, coordinate-minimality is equivalent to

    (A^-1)_ii >= 1 for every i.                          (3)

Indeed A-downdate remains PD iff its scalar rank-one update parameter is strictly positive, i.e. iff (A^-1)_ii<1. The directed matrix is similar to the symmetric one, so inverse diagonal entries agree.

Choose the unique minimizer of r^T H A r/2 over r_i>=1, where H is the positive diagonal with H_i=w^(L-i), making H A symmetric positive definite. Existence follows from coercivity. Coordinatewise first-order optimality gives t=A r with

    t_i=0 if r_i>1,  t_i>=0 if r_i=1.

Let contacts be the positions where r_i=1. There is at least one, or else A r=0. Since the inverse is entrywise positive, at any contact

    1=r_i=sum_j (A^-1)_ij t_j >= (A^-1)_ii t_i >= t_i.

Thus 0<=t_i<=1 at each contact. The first coordinate must be a contact: otherwise the nonempty interval before the first contact is harmonic with exterior values 0,1. Its first value is 1/det(interval)<=1 by the directed inverse corner formula and the positive integer determinant, a contradiction to r_i>1 there.

Eliminate all maximal noncontact intervals. Every interior gap of length k between consecutive contacts has boundaries 1,1 and internal values >1, so its trace plus corrections to both contacts is B(gap)<=F(k). Its effective directed couplings have magnitudes 1/a and w^(k+1)/a, where a=det(gap)>=1; the formula includes a=1 for empty gaps. The possible terminal gap of length e has boundaries 1,0, so its trace plus correction is <=F(e)-w when e>0 and zero when empty.

On the contact Schur complement, the all-ones vector is sent to the residual vector t restricted to contacts. Thus its trace equals sum of residuals plus sum of effective directed couplings, each interior gap contributing (1+w^(k+1))/a. Consequently the exact trace identity is

    trace(A)=sum_contacts t_i
             +sum_interior_gaps [B(gap)+(1+w^(k+1))/a]
             +U(terminal_gap).

For c contacts, there are c-1 interior gaps. Put s=k+1 for each interior gap and add e if the terminal gap is nonempty; these positive parts sum to L-1. Writing f(s)=F(s)-w, we have

    trace(A) <= c + sum_parts f(s),

since F(k)+1+w^(k+1)=f(k+1). Also for positive a,b

    f(a+b)-f(a)-f(b)
       = w(w^a-1)(w^b-1)/(w-1)+w >= w^2.

If there are at least two parts, write p for their count. Then c<=p+1 and the trace is at most f(L-1)+p+1-w^2(p-1)<f(L-1)+1. Thus equality requires a single part. If c=1, the unique contact is first and the terminal gap is nonempty. The bound is f(L-1)+1; equality requires t_1=1 and equality in (2). If c=2, the single part is the interior gap and the contacts must be the two endpoints.

In the latter case let a=det(interior) and W=w^(L-1). If a>=2, the loss from effective coupling alone is (1+W)(1-1/a)>=1.5, so trace< f(L-1)+1. If a=1, the endpoint Schur complement is directed with couplings 1,W and diagonal 1+t_1,W+t_2. The residuals are integers (all diagonal Schur corrections are integers) and are in {0,1}. Both cannot be 1: the determinant would be W+2 and the second inverse diagonal 2/(W+2)<1, contrary to (3) (the contact inverse block is the inverse Schur complement). Both zero would be singular. Hence t_1+t_2=1. This proves the claimed upper bound.

For equality with c=1, (2) implies det interior=1, B(interior)=F(L-2) and residual pair (W/y+1,y) for y=1 or W. If y=1, this is (W+1,1) of determinant one. If y=W, it is (2,W) of determinant W and the second inverse diagonal is 2/W, violating (3) unless W=2. For equality with c=2, the determinant-one interior must have maximal B and the residual pair is (1+t_1,W+t_2) with t_1+t_2=1; this is (1,W+1) or (2,W), again with the latter allowed only for W=2. Thus the stated classification is exhaustive. Conversely the determinant-one choices are PD and coordinate-minimal since every diagonal cofactor is positive integer, and have the target trace. The exception (2,2) for w=L=2 is directly PD, minimal, and has the target trace.

## 4. Checks and scope

The arguments are analytic. [Diagnostic](../sims/weighted-psd-trace-agent50.py) tests the two algebraic endpoints of (1) for w=2,...,6 and X,Y through w^3, exhaustively checks PSD-singular and minimal-PD paths of lengths 2,3,4 for each w=2,...,6 (using previously proved coordinate caps and integer continuants), and validates constructive extremizers through length 10. Separate local exhaustive checks for w=2 through L=6 yielded minimal-PD counts 3,12,57,311,1850 and maximum traces 4,11,22,41,76, respectively; the equality counts were 3,2,4,8,16.

This is a constant-weight theorem. For varying edge products, the determinant and obstacle identities still apply but the sharp potentials need additional work. It does not assert trace maxima for indefinite minimal signatures. Novelty is scoped: related arithmetical-structure literature treats general weighted paths and ordinary path structure counts, but external priority is not established.
