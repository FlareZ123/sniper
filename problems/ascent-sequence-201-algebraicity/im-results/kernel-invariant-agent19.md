# 201-avoiding ascent sequences: a proof of the Guttmann–Kotěšovec conjecture

Agent 19, 3 December 2026. **Complete proof candidate, independent A/B reviews and final scoped priority assessment pending.** No verified-count increment.

## 1. Statement and source

Let u_n count words e_1,...,e_n of nonnegative integers with e_1=0 and e_i <= 1+asc(e_1,...,e_{i-1}), where asc counts strict increases, and with no i<j<k satisfying e_i>e_k>e_j. Set u_0=1. Write U(t)=sum_{n>=0}u_n t^n. Guttmann and Kotěšovec, *A numerical study of L-convex polyominoes and 201-avoiding ascent sequences*, Sém. Lothar. Combin. 87B (2023), pp. 1–11, §3 and conclusion, [arXiv:2109.09928v3](https://arxiv.org/abs/2109.09928), [full paper](https://arxiv.org/pdf/2109.09928), conjecture the exact generating function and the following recurrence:

    (2n²+n)u_n +(6n²+45n+60)u_{n+1}
    -(34n²+263n+480)u_{n+2}
    +(44n²+421n+984)u_{n+3}
    -(20n²+235n+684)u_{n+4}
    +(2n²+31n+120)u_{n+5}=0       (n>=0),

with initial values 1,1,2,5,15. This is also the precise [Left to Solve formal statement](https://lefttosolve.com/p/arxiv-2109.09928). We prove the recurrence and the algebraic generating function for all lengths, with no numerical premise. Strict ascent is the standard definition and the one consistent with the paper's examples and counts (its displayed nonstrict inequality is a typo). A further sign typo in the paper's rational/algebraic decomposition is identified below.

**Theorem.** U is the unique formal power series with constant term 1 satisfying P(t,U)=0, where

    P(t,v) =
      64 t^6 (1-t)^2 v^3
      +(-16t^8-400t^7+1136t^6-1008t^5+272t^4+16t^3)v²
      +(t^8+148t^7+226t^6-1952t^5+2819t^4-1512t^3+298t²-28t+1)v
      -4t^7-335t^6+1419t^5-2082t^4+1249t³-272t²+27t-1.

In particular the conjectured recurrence above holds for every n>=0.

## 2. A two-label generating tree

For any nonempty avoiding prefix let m be its maximum, and call an integer active if it is not strictly between the endpoints of any earlier descent (not necessarily adjacent). Appending any active label not exceeding 1+asc is necessary and sufficient for preservation of avoidance. Every label >=m is active; 0 is active. Let k be the number of active labels strictly below m, b=1+asc-m>=1. The last label is either the maximum (type M) or the largest active label strictly below m (type L). Indeed, if the last label is lower than m, the occurrence of m before that last label rules out all active labels strictly between them. The type L is impossible for k=0.

Start at (k,b,M)=(0,1,M), the prefix 0. The complete transition multiset is:

* Append the j-th active label below m, counted increasingly, 1<=j<=k: all larger active labels below m are killed by the descent from an earlier maximum to the new label, and no smaller label is killed. There is no new ascent because the previous last label is at least the new label. The new state is (j,b,L).
* Append m: (k,b,M) from M; (k,b+1,M) from L.
* Append m+d, 1<=d<=b: a new ascent, no new forbidden interval, exactly d additional active labels below the new maximum. The new state is (k+d,b+1-d,M).

These transitions are independent of the actual prefix, and count distinct extensions even if states collide. Let M(t,x,y), L_0(t,x,y) enumerate nonempty prefixes by length, k, b, by type; F=M+L_0; A(y)=F(t,1,y), B(x)=F(t,x,x). We suppress the parameter t where convenient. Each coefficient of t is polynomial in x,y, and U=1+B(1). Summing the transition lists as finite geometric sums gives

    L_0 = t x/(1-x) [A(y)-F(x,y)],
    M = t y + t M + t y L_0 + t xy/(y-x) [F(x,y)-B(x)].

Consequently, putting a=1-t,

    K(x,y)F(x,y) =
       t y(1-x)(y-x) + t x(a+t y)(y-x) A(y)
       -t xy(1-x) B(x),                                    (1)
    K(x,y)=(y-x)[a(1-a x)+t²xy]-txy(1-x).

The displayed quotients in the generating-tree equations are finite polynomial divided differences coefficientwise, so (1) is an identity of formal series. On the curve K=0, away from denominator zeros,

    B(x)=b(x,y)+r(x,y) A(y),
    b(x,y)=(y-x)/x,
    r(x,y)=(a+t y)(y-x)/(y(1-x)).                         (2)

The crucial feature is the existence of rational invariants for the involution exchanging the two x-roots with y fixed.

## 3. Rational invariants and their formal cancellation

Put d=t²-3t+1 and define rational functions in x over Q(t):

    R(x) = a x² - x/t + 1/[a(x-1)²] - d/[t a(x-1)],
    L(x) = a x² + 1/(1-a x) + 1/[a(x-1)²]
           -x(-t²+t+1)/t -(t²-3t+2)/t
           -d/[t a(x-1)] -(t²-t+1)/(t² x)+a/(t² x²),
    H(x) = (1-a x) B(x) - R(x) + a/t.

(Here L is a rational function, not the generating function L_0.) The two roots x,x' of K with fixed y satisfy

    x' = y/[x(a+t y)].

The following rational identities hold modulo K=0:

    (1-a x')r(x',y)=(1-a x)r(x,y),
    (1-a x')b(x',y)-R(x')=(1-a x)b(x,y)-R(x),
    L(x')=L(x).                                           (3)

These are finite algebraic identities: multiply by the denominators and reduce as polynomials in x by K. The supplied exact checker performs all three reductions. They can also be found by the kernel's seven-cycle group, but no group classification is required here.

Let Y(x) be the unique formal series in Q(x)[[t]] with Y=x+O(t) and K(x,Y)=0. Existence and uniqueness follow from the formal implicit function theorem, since K at t=0 is (y-x)(1-x). Then X'(x)=Y/[x(a+tY)]=1+O(t). Both substitutions into (1) are valid: all generating functions have polynomial coefficients in their catalytic variables and the substituted series have nonnegative t-valuations. All denominators in (2) are nonzero in Q(x)((t)); in particular X' is not identically 1 (otherwise K(1,Y)=t(a+tY)(Y-1) would force Y=1 or -a/t). Thus (2) and (3) give H(x)=H(X') and L(x)=L(X').

We now establish
     
    H(x)[H(x)+L(x)-t B(1)] = D(t)                          (4)

for some Laurent series D independent of x. We give all pole cancellation details because they are necessary for the invariant argument.

At x=0, B has B(0)=0 and B'(0)=t/(1-t), since k+b=1 occurs precisely for the all-zero words. Direct substitution gives R(0)=a/t and R'(0)=t/a. Therefore H has a zero of order at least 2, cancelling the order-two pole of L at x=0. At x=1/a, H vanishes because R(1/a)=a/t; the simple pole of L is cancelled. At x=1, put J=-R+a/t+L. Its two possible poles there cancel, and direct calculation gives J(1)=0, J'(1)=t. Thus H+L is regular there with value t B(1).

Moreover H+L has derivative zero at x=1. To justify this local assertion formally, specialize the kernel near (x,y)=(1,1): K_y=t and K_x=0, hence the unique root branch over Q((t))[[x-1]] has Y(1)=1 and Y'(1)=0, and the conjugate x' has x'(1)=1 and derivative -1. Invariance of H+L under the conjugation implies that its derivative equals its negative. Equivalently, one can obtain this derivative without a local specialization of the t-adic branch: use the kernel equation (1) with x=1, y=1 and the local formal root Y near (1,1). Its coefficients have finite t-valuations at every fixed order in x-1, and B,A,F are t-adic polynomial-coefficient series with bounded degree per coefficient, so each fixed derivative under this local substitution is a well-defined Laurent series. Formula (2) holds on this branch as a Laurent expansion in x-1 (with coefficients Laurent in t), and (3) applies exactly as before. In particular (H+L-t B(1)) has a zero of order at least 2 at x=1, cancelling the double pole of H there.

All possible finite poles of the left side of (4) are now cancelled. More precisely, it has a common denominator consisting of powers of x, x-1, 1-a x and a nonzero element of Q(t). Its numerator is a Laurent series with polynomial coefficients in x; all the asserted divisibilities are valid in that ring. For a linear divisor x-c(t) with c in Q[[t]], division by the monic divisor is coefficientwise polynomial, and vanishing at c is equivalent to zero remainder. Sequential division cancels the three distinct linear factors (over Q((t)), including the distinct x=1 and 1/a). Hence the left side of (4) belongs to Q[x]((t)), not merely Q(x)((t)).

It is invariant under x->X'(x)=1+O(t). For any W in Q[x]((t)) with this invariance, W is independent of x: at the lowest t-power with a nonconstant polynomial coefficient, that coefficient evaluated at x must equal its value at 1, an impossibility. This proves (4).

## 4. Two genuine formal critical points

Write c=t B(1). Differentiate (4) with respect to x:

    (2H+L-c) H_x + H L_x=0.                                (5)

We need actual substitutions, not an assumed double-root pattern. Introduce u with t=u² and set x=1/a+u³ w, with w near +1 or -1. Direct expansion of the rational functions gives

    u³(-R+a/t) = w+O(u),
    u³[2(-R+a/t)+L] = w-1/w+O(u),
    u³ L = -(w+1/w)+O(u).                                 (6)

These leading terms are exact Laurent expansions, checked by extraction of the lowest nonzero numerator and denominator coefficients in the replay. The formal B substitution is admissible (x is a unit with finite coefficients and B=O(t)); its contribution to (6), and that of c, does not alter any leading term. Thus u³(2H+L-c) is a power series in u and w near each of w=+1,-1, with constant term w-1/w, whose derivative there is 2. The formal implicit function theorem gives w_+,w_- in Q[[u]] with constant terms +1,-1 respectively. At x_±=1/a+u³ w_±, the first factor of (5) vanishes, and H has leading term ±u^-3, so H is nonzero. Therefore L_x(x_±)=0. These are valid finite Laurent-series substitutions, with denominators x, x-1 and 1-a x all nonzero.

At the two points (4) gives D=-H(x_±)². Since their leading terms have opposite signs and the coefficient field has characteristic zero, H(x_+)=-H(x_-). By 2H+L-c=0,

    z_+ + z_- = 2c,  where z_±=L(x_±),
    z_± = ∓2u^-3+O(u^-2).                                 (7)

In particular z_+,z_- are distinct critical values of the rational function L.

## 5. Exact critical-value polynomial

The derivative numerator of L has degree 9 in x. Put p/q=L in reduced form over Q(t). Eliminating x from p-zq and the numerator of dL/dx gives, up to a nonzero factor in Q(t), the cube of the following polynomial:

    C(t,z)=4t^5 a² z³
      +t³(11t^5-49t^4+83t³-63t²+17t+1)z²
      +(10t^9-50t^8+64t^7-38t^6-2t^5+16t^4+16t³-16t²)z
      +3t^10-13t^9+13t^8+9t^7+32t^6+20t^5
       -92t^4-76t³+184t²-72t-4.                            (8)

For an auditable calculation, the derivative numerator factors, up to nonzero scalar, into

    (t²x³-t²x²-tx³+tx²-2tx+x-1)
    (2t²x³-t²x²-2tx³+tx²+2tx-t+x²-2x+1)
    (t²x³-2t²x²+t²x-2tx³+6tx²-5tx+2t+x³-4x²+5x-2).

Each factor's resultant against p-zq, made monic in z, equals C made monic. This is an exact polynomial identity using only Euclidean arithmetic; the supplied checker independently computes the three resultants and compares all coefficients. It follows that C(t,z_±)=0. Since the two roots are distinct, the third root of the cubic is S-z_+-z_-, where

    S=-(11t^4-38t³+45t²-18t-1)/(4t²(t-1))

is the sum of all roots. Equation (7) gives

    C(t,S-2t B(1))=0.

Substituting B(1)=U-1 and expanding, we have exactly

    C(t,S-2t(U-1))= -t² P(t,U)/2.

This proves the stated cubic. Because P(0,v)=v-1, the unique formal root with constant 1 follows from the formal implicit function theorem.

## 6. Source cubic and recurrence

Let Q(t,Y) denote the left side of Guttmann–Kotěšovec's equation (3.1). Set

    Y=12t³ U-(t^4+26t³-45t²+18t+1)/(t-1).

Exact substitution gives Q(t,Y)=108t³(t-1)P(t,U). In the paper's notation U=Y/(12t³)+y_1(t), not the printed minus sign; the printed relation would force Y(0)=-1, which does not satisfy its own cubic. With the plus sign the given cubic and the intended exact enumerator agree. The recurrence and initial values, the explicit original conjecture and the formal target, are unchanged.

To derive the recurrence without guessing, let theta=t d/dt. In Q(t)[v]/(P), compute v'=-P_t/P_v and v'' by total differentiation, reducing modulo P. P_v is invertible there, as the exact Euclidean calculation confirms. The resulting identity is

    2(t-1)²(t³+5t²-8t+1) theta² U
    +(t-1)(t^4+34t³-93t²+64t-11) theta U
    +(21t^4-90t³+117t²-64t+15) U
    =4t^4-30t³+48t²-36t+15.                               (9)

The checker performs this reduction exactly, without invoking any presumed recurrence. Since the five initial values follow from the tree (or P), coefficient extraction at t^{n+5}, n>=0, gives precisely the displayed recurrence, proving the conjecture. This is an all-length algebraic proof; finite enumerations are sanity checks only.

## 7. Reproduction, priority, and scope

Run python3 ../sims/check_201_agent19.py from this directory (requires SymPy). The exact replay checks (3), local cancellations and (6), the three resultants (8), the affine source-cubic identity, and (9) by rational polynomial arithmetic; independently compares literal avoidance through n=9 with the tree and checks the recurrence through n=41. Local replay on 2026-12-03 passed all checks. The first values 1,1,2,5,15,52,201,843,3764,17659,86245,435492,2261769,12033165,65369590,361661809,2033429427 match OEIS A202062. The proof uses no numerical fit, asymptotic assumption, guessed identity or unbounded computation as a premise.

Source status: the journal [publication page](https://www.mat.univie.ac.at/~slc/wpapers/lattpath/2.html) dates publication to 31 August 2023 and explicitly characterizes the exact solution as conjectured. Conway–Conway–Elvey Price–Guttmann, [EJC 29(4) P4.25 (2022), p.3](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v29i4p25/pdf/), explicitly state it remained unproved. [OEIS A202062](https://oeis.org/A202062) and the present [formal target](https://lefttosolve.com/p/arxiv-2109.09928) were inspected on 3 December 2026. Scoped searches for 201-avoiding ascent sequences, the conjectured generating function, and A202062 did not surface a later proof. This is not a comprehensive priority certification; independent A/B review and a final priority search are required before promotion. The source paper's separate L-convex-polyomino asymptotics is not addressed or counted.

