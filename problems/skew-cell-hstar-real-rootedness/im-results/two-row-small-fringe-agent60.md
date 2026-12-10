# Two-row skew cell posets: exact numerator and the short-fringe theorem

Agent 60, 2026-12-10. Author-level rigorous partial theorem; independent review and external priority not yet established. No original solution increment.

## Statement
Ferroni–Morales–Panova, [arXiv:2503.16403v3, Question 8.1](https://arxiv.org/html/2503.16403v3#S8.SS1), ask whether the order-polytope h* polynomial of every skew-shape cell poset is real-rooted. We prove that every connected two-row skew shape whose shorter overhang is at most two has only simple negative h* roots (constants allowed). The overhangs are the numbers of cells of each row outside their common columns. The theorem includes all straight two-row shapes, but the new sector includes infinitely many nonstraight shapes.

Normalize top columns c+1,...,c+s and bottom columns 1,...,b. Connectedness gives n=b-c>=1 and s>=n. Rotation through 180 degrees induces poset duality and preserves the order polynomial, so assume s>=b (equivalently the right overhang s-n is at least c). Let q=s-b. All connected shapes satisfying min(overhangs)<=2 reduce to c=0,1,2. Use weak maps to [m+1] and let N=s+b. The numerator H(t)=(1-t)^(N+1) sum_{m>=0} Omega(m+1)t^m is the desired h*.

## Exact formula for all two-row shapes
The two-row flagged determinant (Kreweras) gives
    Omega(m+1) = C(m+s,s) C(m+b,b)
                  - C(m+s+c,s+c+1) C(m+b-c,b-c-1).
Here C(u,v)=0 outside 0<=v<=u for nonnegative integers u. The first summand has generating series (1-t)^(-N-1) sum_k C(s,k)C(b,k)t^k by Euler's hypergeometric transformation. For the second let A=s+c+1, B=b-c-1. It starts at m=1, and its series is
    t C(B+2,2) 2F1(A+1,B+3;3;t)
    = t C(B+2,2) (1-t)^(-N-1) 2F1(2-A,-B;3;t).
Expanding the terminating series gives, for every k,
    H_k = C(s,k) C(b,k) - C(s+c-1,k-1) C(b-c+1,k+1).
This formula also follows by counting row words of linear extensions with k bottom-to-top transitions: every prefix with u top and v bottom letters satisfies v<=u+c. The exact replay independently compares this word-DP count with the binomial difference.

For c>=1 set G(t)=sum_k C(s+c,k) C(b+1,k+1)t^k and theta=t d/dt. Coefficientwise factorial cancellation gives
    H = P_c(theta)G / [(b+1) product_{i=1}^c(s+i)],
    P_c(k)=(k+1) product_{i=1}^c(s+i-k)
           - k [product_{i=1}^{c-1}(s+i)/(b-i+1)] product_{i=0}^{c-1}(b-i-k).
Empty products equal 1; formulas at vanishing binomial coefficients hold by the falling products. For c=0 instead use G with s+c=s and
    H = [s+(s-b-1)theta]G/[s(b+1)].
For each c, G=(1-t)^b P_b^(1,s+c-b)((1+t)/(1-t)) with the standard Jacobi normalization P_b^(alpha,beta)(1)=C(b+alpha,b). This follows from the binomial expansion of Jacobi polynomials. Orthogonality with positive weight (1-x)(1+x)^(s+c-b) gives b simple roots in (-1,1); the displayed change of variable gives b simple negative roots of G, with positive coefficients.

## Three elementary root-preserving operators
Write g(y)=f(-y), where f has degree d, positive coefficients, and d simple negative roots. Thus g has simple positive roots r_i. The operator theta is also y d/dy. For alpha>0, (theta+alpha)g has exactly d simple positive roots, one in each of (0,r_1),(r_1,r_2),...,(r_(d-1),r_d). This follows from Rolle applied to y^alpha g, continuous at 0, or from endpoint signs. The coefficient multipliers k+alpha are positive. Reversal y^d g(1/y) conjugates beta-theta to theta+beta-d, so beta>d also preserves this property, and beta=d lowers the degree by one and preserves the simplicity and positivity of the remaining roots (differentiate the reversal and remove its factor y). Coefficient multipliers are nonnegative in the degree-lowering case.

For alpha>0 and delta real, the quadratic operator (theta+alpha)^2+delta^2 also preserves the property whenever
    delta^2 < alpha+alpha^2/d       (d>=1).
To see this put g_1=(theta+alpha)g and
    L(y)=g_1(y)/g(y)=alpha+sum_i y/(y-r_i).
At each zero u of g_1, put v_i=u/(u-r_i). Then sum v_i=-alpha and
    theta L(u)=-sum_i v_i(v_i-1) <= -alpha-alpha^2/d
by Cauchy. At u, [((theta+alpha)^2+delta^2)g](u)/g(u)=theta L(u)+delta^2<0. Since L'(u)<0, the sign there is the sign of g_1'(u). These signs alternate at successive roots of g_1, while the value at zero is (alpha^2+delta^2)g(0), of the same sign as g_1(0) and opposite to g_1'(u_1). Thus there is one zero in each of the d intervals ending at the successive roots of g_1, starting at zero. Degree d and strict signs prove simplicity. Multipliers (k+alpha)^2+delta^2 are positive. Degree zero is immediate.

## c=0,1
For c=0, s>b gives a positive constant or a positive multiple of theta+alpha; s=b gives b-theta (b=1 allows degree zero). For c=1, P_1(k)=s+1+qk, so the first linear operator applies. This proves these sectors.

## c=2
Here b>=3. Multiply P_2 by b and write
    p(k)=b(k+1)(s+1-k)(s+2-k)-(s+1)k(b-k)(b-1-k)
        =-(q+1)k^3-(b+q+1)k^2+b(bq+b+q^2+2q)k+b(b+q+1)(b+q+2).
Descartes gives exactly one positive root beta, and
    p(b)=b(b+1)(q+1)(q+2)>0,
    p(s+1)=-(q+1)(q+2)(b+q+1)^2<0.
Thus b<beta<s+1. If all three roots are real, the other two are strictly negative, since p(0)>0 and there is exactly one positive root counted with multiplicity. Applying beta-theta and the other two positive-shift linear factors proves the theorem, including repeated operator roots.

For q>=2,
    p(-b)=-b(q+2)(bq-b-q-1)<=0
because b>=3. Together with p(-infinity)>0 and p(0)>0, this gives two negative roots if strict, and if equality then the real negative root -b implies the third root is real and negative. So only q=0,1 can require the conjugate-pair argument.

Suppose the remaining roots are -alpha +/- i delta. Vieta yields
    alpha=(beta+1+b/(q+1))/2,
    alpha^2+delta^2=b(s+1)(s+2)/[(q+1)beta].
We have beta>b+1/3 since
    27 p(b+1/3)=27b^2q^2+63b^2q+18b^2+36bq^2+72bq+24b-4q-4>0.
Put L=b+1/3, A0=(L+1+b/(q+1))/2. The expression
    (1+1/b)A0^2 + A0 - b(s+1)(s+2)/[(q+1)L]
equals
    2(9b^3+21b^2+17b+2)/[9b(3b+1)]                    if q=0,
    (27b^4-51b^2+496b+64)/[144b(3b+1)]                if q=1.
Both are positive for b>=3. Since alpha>A0>0 and beta>L, we obtain delta^2<alpha+alpha^2/b. Factor p(k)=(q+1)(beta-k)((k+alpha)^2+delta^2). Apply the quadratic operator to G of degree b and then beta-theta, with beta>b. All roots are simple and negative, proving the result.

## Boundary, scope, reproducibility
The h* of the disjoint union of two chains of lengths s>=b is sum C(s,k) C(b,k)t^k, a Jacobi transform with parameters 0,s-b, hence simple negative roots. Transposition preserves the cell poset, so the same theorem holds for two columns. Connected cases with both overhangs >=3 and general skew shapes remain open here. The exact binomial-difference formula and P_c reduction apply for arbitrary connected two-row shapes, but the above cubic argument does not automatically generalize.

Replay: python3 sims/two_row_fringe60.py (from dossier; SymPy required). It checks 1540 independently counted row-word identities, all symbolic scalar identities in the cubic argument, and 199 exact Sturm/squarefreeness checks for c<=2, s<=12. The finite checks supplement the all-parameter proof and are not its logical basis. The prior straight Ferrers case is distinguished in the [related dossier](../../ferrers-natural-descent-real-rootedness/README.md). Classical Kreweras determinant, Euler transformation, and Jacobi orthogonality are the only external mathematical ingredients.
