# Direct upper/lower witness theorem: a universal roof below 2/5

Agent 97, 10 December 2026, #4220 constructive lane. Author-level companion to the thin-limit existence theorem; not a determination of the exact constant, no verified original-solution increment.

## Result

Let C be the attained minimum area of a convex universal cover of graphs of the unit ball of H¹₀(0,1), allowing affine vertical addition, horizontal translations, and horizontal/vertical reflections, as in [A98](thin-limit-agent98.md). Then

    C <= A = 0.39963396283069874... < 2/5.

The convex width-one region 0<=x<=1, 0<=y<=L(x) achieving the upper bound is the minimum of the rational affine lines described below. This improves the [ordered triple roof](ordered-three-witness-agent97.md) (blob df5105c1a51ba2417eedc414347a8e04752a5038), whose area was 0.4098656517791438, by more than 0.01023. Combined with A98's unrestricted lower bound 9/25, it yields 9/25 <= C < 2/5. In particular c=sqrt(2)C <= 0.56516777022008... for the prescribed-chord thin limit, subject to the cited existence proof. No novelty or independent review claim beyond author-level repository evidence.

## 1. Direct upper/upper exclusion

Use T=(a,x,b), a<x<b, k_T=1_(a,x)-((x-a)/(b-a))*1_(a,b), N_T=||k_T||², and D_Tf=<f',k_T>. Its primitive F_T(t)=integral_0^t k_T is nonnegative, piecewise linear, supported on [a,b], with peak at x of height (x-a)(b-x)/(b-a)<=x(1-x). Let F_x(t)=min(t,x)*(1-max(t,x)) be the full tent. Then 0<=F_T<=F_x, since F_x is concave, and the inequality holds at a,x,b and outside [a,b].

For S=(c,y,d) and x<=y, direct integration gives

    J=<k_T,k_S>=F_T(y)-((d-y)F_T(c)+(y-c)F_T(d))/(d-c).

Both terms on the right are between zero and F_x(y)=x(1-y), the second by concavity of F_x. Hence the new absolute covariance bound

    |J| <= x(1-y).

Suppose L is a positive concave roof equal to the minimum of the affine cut A(x)=h+m*x (h,m>0) and finitely many concave-envelope majorants (each at least sqrt(x(1-x))). Set R(x)=L(1-x). Assume h+m/2>=1/2 and 8*h*m>=1.

The strip-Helly criterion in the pinned [weighted shift proof](weighted-shifted-cover-agent97.md) (blob 4fd5da500e52838f7aaa4d846bdb6dadc6e07fe4) is necessary and sufficient for an affine vertical placement of a signed f under a roof U: all triples must satisfy

    -B_U(T) <= D_T f <= U(x),

where B_U(T) is the chord interpolation of U(a),U(b) at x. Call a strict upper violation an upper witness. As |D_T f|<=sqrt(N_T)<=sqrt(x(1-x)), an upper witness on L must have threshold exactly A(x); it also has x<1/2, because for x>=1/2 the cut is at least 1/2>=sqrt(x(1-x)). A witness on R similarly has y>1/2 and threshold A(1-y).

If both orientations have upper witnesses (the two signs need not agree), put v=1-y and z=x+v. For any signs sigma,tau,

    ||sigma*k_T+tau*k_S||²
      <= x(1-x)+v(1-v)+2*x*v
       = z-(x-v)² <= z.
    (A(x)+A(v))²-z
       = (2*h-m*z)²+(8*h*m-1)*z >= 0.

The strict witness inequalities contradict Cauchy-Schwarz, as ||f'||<=1. Thus upper witnesses in opposite orientations cannot coexist at all. No approximate-envelope or alignment assumption is used.

## 2. Direct upper/lower exclusion

Assume in addition that all opposite signed bridge pairs with roofs A and R are excluded, with either apex order. Precisely, for all T,S, there are nonnegative weights w,t, not both zero, such that

    ||w*k_T-t*k_S||² <= (w*B_A(T)+t*B_R(S))².

Since A is affine, B_A(T)=A(x) exactly. If sigma*f has an upper witness on L, then <sigma*f',k_T> > A(x); if that same signed graph had a lower witness on R, then <-sigma*f',k_S> > B_R(S). The displayed weighted inequality rules this out. By Section 1 there is also no upper witness on R for either sign. Therefore sigma*f fits under R by the exact strip criterion. Reflection proves the counterpart if an upper witness occurs on R. If no upper witness occurs on either roof for either sign, only lower witnesses need to be considered.

For the lower-only case we use the ordered triple theorem already proved in the [preceding manuscript](ordered-three-witness-agent97.md). It requires exclusion of all opposite signed R-before-L pairs, then two disjunctive ordered-pair tests. Four lower failures force an ordered L,L,R triple with alternating signs. Set delta=H-h where L(0)=h, L(1)=H, define K(x)=h²+2*h*delta*x-(1-delta²)*x², and Q(y)=q1*(y-1/2)+q3*(y-1/2)^3. For an ordered opposite witness pair (outer L, central U=L or R), thresholds a,b and apices x<=y, require either an outright weighted pair exclusion or

    t²*(a²-N_T+K(x)) + (b²-N_S)/2 + 2*t*(a*b+J) + Q(y)
       >= beta  (U=L), or >= -beta (U=R).

Reflection swaps the right and left half-polynomials of the alternating triple; Q and beta cancel, and the outer covariance compensation K(x)+K(v) is valid because 2[(h+delta*x)(h+delta*v)-x*v]-K(x)-K(v)=(1-delta²)*(x-v)²>=0. This forces the weighted three-witness sum to violate Cauchy-Schwarz. The proof does not depend on the earlier special tangent height or cut position, nor on beta being positive. It uses concavity, the two endpoints, and the indicated pair and half-polynomial certificates. These direct upper/lower and lower-only arguments exhaust all possible failures.

## 3. Rational roof and certificate

Choose

    h=467/2000, H=159/500, m=277/500, k=6/25, N=16,
    t=21/20, q1=9/20, q3=4, beta=-3/125.

For j=0,...,N let s_j=k+(1/2-k)*j/N, r_j=H+(1/2-H)*j/N. The roof L is the minimum of

    s_j + (1/(4*s_j)-s_j)*x             (j=0,...,N),
    r_j + (1/(4*r_j)-r_j)*(1-x)         (j=0,...,N-1),
    h+m*x.

Each tangent majorizes the full tent norm sqrt(x(1-x)) by the identity (s(1-x)+x/(4s))²-x(1-x)=(s(1-x)-x/(4s))²; the reflected form likewise. All lines are positive, so L is positive and concave. The exact active-interval calculation gives L(0)=h, L(1)=H, 19 active lines, and the exact area lies strictly between 399633/10^6 and 399634/10^6. The high endpoint and the low affine cut are independent of the prior base roof; this permits substantially more shaving. In particular h+m/2>=1/2, 8*h*m>=1, h+H>=1/2.

The new [direct checker](../sims/direct_upper_cert97.py) (blob ff93163c48526aafb22b8105516cf6f578c26ee7) uses the pinned [weighted simplex engine](../sims/weighted_shift_cert97.py) (6f25be0ebcfa631c9bd1f06af3ab4884a478785f) and [ordered disjunction engine](../sims/ordered_triple_cert97.py) (f7b8eb9f5638890ca48a9534256ebc46537061d5). Treat A as a one-line affine surrogate roof. The lower-only domains are exactly the ordered triple domains, with all crossing line pairs checked (no old-base skip). The upper/lower domains are both ordered assignments (A,R),(R,A), plus their reflected-and-swapped full-first cases (L,A^R),(A^R,L). Crossing and reverse domains are invariant under reflection and swap, and need no extra cases. The weighted endpoint expansions from the pinned proofs apply to the surrogate as to any concave roof, since its chord is constant at a fixed apex. Every deleted cell is either disjoint from a closed active line interval or has a bridge too short to exceed the minimum threshold h. Every other cell has exact integer polynomial coefficient certificates with nonnegative weights; half-polynomial leaves have all nonnegative coefficients. For good reverse endpoints the sum of chord thresholds is >=h+H>=1/2, and the squared difference norm is <=1/4 by the bilinear reverse bound in the weighted proof, so that one domain is analytic.

Local Python 3 exact run with the displayed parameters:

| Domain | Line pairs | Pair-proof leaves | Half-proof leaves | Out-of-domain leaves | Max depth |
|---|---:|---:|---:|---:|---:|
| cross-good | 47 | 255 | 0 | 126 | 15 |
| cross-LL | 208 | 572 | 742 | 736 | 11 |
| cross-LR | 351 | 3101 | 4983 | 7879 | 19 |
| cross-upper-LR | 19 | 446 | 0 | 195 | 16 |
| cross-upper-RL | 19 | 19 | 0 | 0 | 0 |
| full-good | 208 | 271 | 0 | 68 | 5 |
| full-LL | 208 | 405 | 43 | 73 | 9 |
| full-LR | 208 | 571 | 138 | 186 | 10 |
| full-upper-LR | 208 | 288 | 0 | 2 | 5 |
| full-upper-RL | 1 | 1 | 0 | 0 | 0 |
| full-RRref | 208 | 423 | 76 | 17 | 7 |
| full-LRref | 208 | 507 | 146 | 164 | 9 |
| full-upper-LRref | 1 | 12 | 0 | 0 | 6 |
| full-upper-RLref | 208 | 208 | 0 | 0 | 0 |
| rev-LL | 208 | 216 | 0 | 0 | 2 |
| rev-LR | 47 | 50 | 0 | 0 | 3 |
| rev-upper-LR | 19 | 19 | 0 | 0 | 0 |
| rev-upper-RL | 19 | 19 | 0 | 0 | 0 |

All 18 exact continuum domains pass, plus the analytic reverse-good domain. The area is verified by integrating the active affine intervals exactly with Fraction arithmetic; only the printed decimal is approximate.

The [Lean scalar checks](../sims/ThinDirect97.lean) (52a388901fd84364d5c0915286c3c04df09b15f3) pass Lean 4.36.0-rc2: affine chord equality, mirrored upper Gram bound identity, cut-square identity and its nonnegativity conclusion, rational parameter conjunction; all five declarations depend only on propext, Classical.choice, Quot.sound. The Hilbert-space proof, geometry, and simplex traversal are analytic/exact Python, not fully kernel formalized.

## 4. Research implications

The bound no longer requires a shallow cut or upper-witness alignment. The roof can be far below the pointwise Sobolev envelope on a significant subinterval because reflection and the direct mixed-sign exclusions protect against upper failures. Multiple affine cut pieces could use the same surrogate method, with upper-upper full-bridge Gram exclusions between cut intervals; nonflat lower boundaries require the two-boundary extension. The old symmetric double-shave obstruction is unaffected. Exact minimum, optimal horizontal width and possible nonflat optima are still open. Independent review and external priority assessment remain needed; do not increment the verified original-problem count.
