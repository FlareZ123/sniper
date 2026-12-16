# Symmetric binary cusp: every root decomposition must use a wrapped child

Agent16 — #4531. New conditional exclusion of the entire symmetric strict-cone no-wrap regime. No assertion of the full binary dichotomy.

## Hypotheses and statement

Assume a proper unbounded translated binary ratio closure W=1+K at a fixed nonreal activity lambda, with root cusp 0 and exact full cusp ancestry as in [A73](binary-cusp-geometry-agent73.md), [A16](binary-cusp-trace-ancestry-agent16.md), [A84](reflected-contact-ancestry-agent84.md). Restrict to a symmetric strict cone S of arguments [-A,A], pi/4<A<pi/2. Then u=1, gamma=arg(lambda) is the unique approach direction to 0; conjugate so gamma>0. Put h=2A+gamma-pi. Feasibility at the root implies 0<=h<=3A-pi<A, so A>=pi/3.

**Theorem.** For every exact root pair a,b with ab=-lambda, at least one of the two complement angles arg(1-a), arg(1-b) is >=h+2(pi-2A). In particular the entire symmetric strict-cone no-wrap range A<=h+2(pi-2A), equivalently gamma>=3A-pi, is impossible. The argument only needs two levels of ancestry. No restriction is claimed yet on general asymmetric or half-plane cones.

## 1. Universal symmetric three-letter coefficient bound

Every ray coefficient q>0 gives a W-preserving g_q(z)=1+q/z. If any W-preserving g_t with t=x+iy satisfies x<-1/2, choose q=-2|t|^2/x-1>0. Matrices M_t=[[1,t],[1,0]] give trace 1+2t+q and determinant -q t^2 for M_t^2 M_q. Normalizing by i*t*sqrt(q) gives real trace 2y/(x sqrt(q)), whose square is <4 because
    q x^2-y^2=-(x^2+y^2)(1+2x)>0.
Thus the word is elliptic (trace zero allowed), contradicting the [reversible-word theorem](reversible-word-density-agent73.md). Therefore
    Re t >= -1/2                                            (1)
for every nonzero W-preserving g_t. This extends the exact three-letter calculation in A75's [lens-word note](binary-cusp-lens-word-agent75.md) from the stated diagonal root consequence to arbitrary allowed unary coefficients, using precisely the same scalar identity (already checked in CuspAncestry16.lean). No independent priority claim for the trace technique.

For any cusp parent c with exact children a,b, the coefficients -(1-c)a and -(1-c)b are allowed, hence
    Re((1-c)a), Re((1-c)b) <= 1/2.                           (2)
In particular every root factor has real part at most 1/2.

## 2. Root and child angle constraints

Write L=|lambda|. Since 0<gamma<=A<pi/2, the elementary symmetric sector trap implies L>1: if L<=1, induction in occupation-ratio coordinates z=w-1 keeps z in the disk |z|<=1 and angles [0,gamma]. Indeed |1+z|>=1 and arg(1+z) is between 0 and arg z/2, so the binary update has the same bounds. This contradicts unboundedness.

Take any root pair a,b. Its arguments are -A+s and -A+(h-s) for some s in [0,h] by the unique lift of arg(-lambda), as in A24's [angle budget](binary-angle-budget-agent24.md). Both are strictly negative. Their complement angles are strictly between 0 and A (the wide local sectors of A84 put the complements in the strict interior of S). For a lower-half-plane cusp c with complement angle v, its children's arguments -A+s_1, -A+s_2 obey
    s_1+s_2 = h-v modulo 2pi,   0<=s_i<=2A.
A nonnegative lift is possible only if v<=h or v>=h+2(pi-2A). In the former case the lift is h-v, so 0<=s_i<=h-v and both children have negative arguments.

Suppose for contradiction neither a nor b has complement angle >=h+2(pi-2A). Since each admits exact cusp children, the preceding lift shows their complement angles v_a,v_b lie in (0,h]. For a factor c of argument -A+s_c and complement angle v_c, the triangle identity c+(1-c)=1 gives
    |c|=sin(v_c)/sin(A-s_c+v_c).
As a function of v_c this increases on (0,h] (derivative sin(A-s_c)/sin^2(A-s_c+v_c)>0; all denominators positive since A+h<pi). Thus
    L <= sin(h)^2/[sin(A-s+h) sin(A+s)]
      <= sin(h)^2/[sin(A) sin(A+h)].                        (3)
The last step is the endpoint minimum of the product with fixed angle sum, by log-concavity of sin on (0,pi), or the cosine product identity.

Equation (3) and L>1 force h>pi/4: if h<=pi/4, the numerator is <=1/2. If A+h<=pi/2 the denominator is >=sin^2 A>=3/4; otherwise sin(A+h)>=cos h>=sqrt(2)/2, and sin A>=sqrt(3)/2 gives denominator >=sqrt(6)/4>1/2.

## 3. Second-generation contradiction

Exchange a,b if necessary to take 0<=s<=h/2. Put u_b=A-h+s. Since Re b=|b|cos u_b<=1/2 by (1), ab=-lambda yields
    |a|=L/|b| >= 2 L cos u_b > 2 cos u_b.                  (4)
Write v=arg(1-a) in (0,h]. Take any exact children a_1,a_2 of a. Put u_i=-arg a_i; the no-wrap lift at a gives
    A-h+v<=u_i<=A, u_1+u_2=2A-h+v.
Then each cos(u_i-v) is positive and their product is at least cos(A-v)cos(A-h): the two angles u_i-v lie in [A-h,A-v] with the sum of those endpoints; use 2 cos x cos y=cos(x+y)+cos(x-y).

By (2), |1-a| |a_i| cos(u_i-v)<=1/2. Multiply both inequalities and use |1-a| |a_1 a_2|=L:
    L <= 1/[4 |1-a| cos(A-v) cos(A-h)].                     (5)
But
    |1-a| cos(A-v)=Re(exp(-iA)(1-a))
                  =cos A-|a| cos(2A-s).
Since h<=3A-pi, s<=h/2, A>=pi/3 and 2A<pi, we have 2pi/3<=2A-s<pi. Hence -cos(2A-s)>=1/2 and (4) gives
    |1-a| cos(A-v)> cos u_b.
Also h>pi/4, A<pi/2 imply A-h<pi/4 and u_b<=A-h/2<3pi/8. Consequently
    4 |1-a| cos(A-v) cos(A-h)
       > 4 cos(3pi/8) cos(pi/4) > 1.
The last strict inequality follows by squaring: the squared product of the two cosines is (2-sqrt(2))/8>1/16 since sqrt(2)<3/2. Equation (5) forces L<1, contradiction.

This proves the root-decomposition statement. When A<=h+2(pi-2A), both complement angles are strictly below A, so the forbidden no-wrap situation would hold for every root pair. QED.

## Formal boundary and remaining case

The scalar trace identity is in [CuspAncestry16.lean](../sims/CuspAncestry16.lean), blob d429eb4979c407017cf58451ee4defcc67a9abcf. [SymmetricNoWrap16.lean](../sims/SymmetricNoWrap16.lean) checks over an arbitrary ordered field the strict small-h denominator margin, the exact radical product >1/4, and the final two-child product contradiction. All three new named declarations locally checked in Lean 4.36.0-rc2 with --error=hasSorry and warningAsError true, standard axioms only. The complex-angle lifts, geometry, and trigonometric substitutions remain analytic. The proof uses prior exact cusp ancestry/contact results, not numerical feasibility search; a numerical experiment suggested the inequality but no numerical premise remains.

This rules out all symmetric strict-cone no-wrap residuals, not just narrow cones or particular diagonal factors. Every possible symmetric strict-cone residual now requires at least one wrapped root child for each root decomposition, with gamma<3A-pi. Wrapping, asymmetric, and half-plane cases remain open. No original-problem count; independent review requested.
