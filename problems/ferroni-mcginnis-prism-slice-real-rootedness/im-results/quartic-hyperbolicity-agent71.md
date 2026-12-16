# Squared-variable hyperbolicity through residual degree nine

Agent 71, 2026-12-13. Author-level companion theorem; independent review and external priority not yet established. Builds on A32's [squared-variable theorem through degree seven](squared-hyperbolicity-agent32.md) and its dual-cone/Ehrhart transfer. The new argument resolves the two quartic cases, with an exact correlated-moment discriminant certificate; it does not solve unrestricted Ferroni–McGinnis Conjecture 5.12.

## Statement

For all real y,v_1,...,v_r, the squared-variable polynomial F_q(x,y,v) of A32 §1 is real-rooted in x when q=8 or 9. Together with A32's earlier degrees, this yields the following unrestricted-active-count companion result:

Clip capacities at k. Let a_i<k be the active capacities, and suppose their sum C<=k. If at most ten coordinates are free (capacity k after clipping), the h-star polynomial is constant or has only simple negative zeros. The active capacities may be unequal and their number and k are unbounded.

For q=8,9 the large-K transfer uses K=k-C/2 >= Q=q+1. The remaining finite cases are verified independently by bounded-composition DP and integer Sturm chains. There are 2,616 profiles (total h-star degree 32,488) for q=8, and 4,701 (total degree 65,335) for q=9; all pass.

## 1. Exact quartic coefficients

Use A32's notation d=r+q, D=d+1, Q=q+1, H_i=y-v_i,
X=Qy+sum_i v_i, and s=y-X/Q. Put S_j=sum_i v_i^j and R=S_2+Q s^2. Then sum v_i=-Q s. Define

    U=3s S_2+2Q s^3-S_3,
    V=S_4-4s S_3+6s^2 S_2+3Q s^4.

The formal logarithm in the central-difference symbol is

    log(sinh(t/2)/(t/2)) = sum_{j>=1} B_(2j) t^(2j)/(2j(2j)!).

For j=1,2,3,4 the moment differences sum H_i^j-D y^j are respectively

    -X,
    R-X^2/Q,
    U+3XR/Q-X^3/Q^2,
    V+4XU/Q+6X^2 R/Q^2-X^4/Q^3.

Indeed H_i=X/Q+s-v_i, y=X/Q+s; expand and use the sum constraint. The quartic squared polynomial F_q is obtained from the exponential of these logarithm coefficients by multiplying its t^(2j) coefficient by the falling factorial (q)_(2j), putting it on x^(4-j), for 0<=j<=4. This is exactly the formal symbol identity established in A32 §2, independent of convergence.

Translate x by minus one fourth of its cubic coefficient, producing the depressed monic quartic z^4+p z^2+h z+j. Direct rational expansion gives

q=8:

    p = -7R/12-14X^2/27,
    h = -19RX/54+U/9-64X^3/729,
    j = 7R^2/2880-37RX^2/1620+29UX/540-V/240+35X^4/2187.

q=9:

    p = -21R/20-129X^2/200,
    h = -3RX/5+U/3-X^3/10,
    j = 7R^2/320-3RX^2/8000+91UX/600-3V/80+4641X^4/160000.

The accompanying script reconstructs the formal coefficients and checks both identities exactly.

## 2. Coupled moments, including a strengthened lower bound

Let b=sqrt(S_2). If b>0 define c=S_3/b^3 and l=S_4/b^4. These satisfy

    -1<=c<=1,    c^2<=l<=(1+c^2)/2.

The first two inequalities follow by the l_p norm inequality and Cauchy-Schwarz, respectively. For the upper bound use

    S_2 S_4-S_3^2 = sum_{i<j} v_i^2 v_j^2 (v_i-v_j)^2
                  <= 2 S_2 sum_{i<j} v_i^2 v_j^2
                  = S_2(S_2^2-S_4).

These correlated third/fourth moments are crucial: independent bounds on U,V admit spurious nonreal-rooted quartics.

A further discrete-component lower bound is useful at large positive c. Choose any rational a_0,b_0>=0 with a_0>=b_0 and a_0^2+b_0^2=1. If |c|>=a_0^3+b_0^3>1/sqrt(2), then l>=a_0^4. To prove this, normalize the v_i by b and put M=max_i |v_i|/b. We have |c|<=M, so M>1/sqrt(2). Removing a largest component gives

    |c| <= M^3+(1-M^2)^(3/2).

The right side is strictly increasing on [1/sqrt(2),1] (differentiate). Consequently M>=a_0, and l>=M^4>=a_0^4. The rational pairs used in the certificate are

    a_0=(1-t^2)/(1+t^2), b_0=2t/(1+t^2), t=i/1000, 0<=i<=414.

For a positive lower bound c_min on a c interval, choose the first grid pair with a_0^3+b_0^3<=c_min. Every chosen pair is checked for its norm, ordering, and threshold in exact rational arithmetic. Since a_0>b_0 on this grid (414/1000<sqrt(2)-1), a_0^3+b_0^3>1/sqrt(2), as required.

In the quartic formulas substitute

    R=b^2+Q s^2,
    U=3s b^2+2Q s^3-c b^3,
    V=l b^4-4s c b^3+6s^2 b^2+3Q s^4.

When b=0 we may set c=l=0 because their terms vanish. We intentionally relax X,s,b to arbitrary reals with b>=0; we do not need the constraint relating s to sum v_i. Simultaneous reversal (X,s,c)->(-X,-s,-c) leaves p,j unchanged and negates h, so it suffices to take X>=0. We handle each sign of s separately.

## 3. Exact positive-discriminant certificate

The discriminant of the depressed quartic is

    Delta=256 j^3-128 p^2 j^2+144 p h^2 j-27 h^4+16 p^4 j-4 p^3 h^2.

It is homogeneous of degree 12 in X,s,b (with c,l degree zero). Except at the origin X=s=b=0, scale the nonnegative triple (X,|s|,b) so a largest component is 1. This covers the entire domain by three unit-square charts. The certificate checks the following two choices of l:

    upper: (1+c^2)/2;
    lower: c^2 or a certified constant a_0^4 on a specified c interval.

For q=8,9, each sign of s, and each chart, both endpoints give strictly positive discriminant for all c in [-1,1], with one refinement: at negative s, b=1, lower endpoint, cover [-1,13/16] by c^2 and adaptively subdivide [13/16,1] into closed dyadic subintervals; on each, certify either c^2 or the strengthened constant lower bound from §2. Both choices are valid lower bounds for the actual l. No assumption of positivity at untested points is made.

The certification uses tensor Bernstein coefficients, entirely in integer or rational arithmetic. For a univariate polynomial in u in [0,1] with power coefficients a_j, the Bernstein coefficient of degree n at index i is

    B_i=sum_{j<=i} a_j binom(i,j)/binom(n,j).

Apply in all three coordinates (two free nonnegative chart coordinates and the affine c interval). Clear all denominators by positive integer factors. If every coefficient is positive, the polynomial is strictly positive on the whole closed box because Bernstein basis functions are nonnegative and sum to one. Otherwise subdivide at the midpoint in one coordinate using the exact de Casteljau procedure and apply the same check recursively. The implementation uses common integer scales 2^n for each midpoint split, avoiding rounding. It stops with a failure if a corner is nonpositive or a depth limit is exceeded; such failures are used only to choose a different valid lower endpoint or refine a c interval. Every final certificate box must have strictly positive coefficients.

Exact totals (for successful final certificates; discarded failed trial boxes are not counted):

    q   certificate calls    nodes    terminal boxes    max depth    refined c intervals    stronger lower
    8          41             1623          832             17              29                    26
    9          40             1222          631             11              28                    25

The degrees and all coefficient expansions, box splits, positivity tests, and finite c partitions are reproduced by the accompanying script. The caps of 32 box-split depth and 12 c-refinement depth are merely fail-closed computational guards: all required tests terminate successfully within them. Positive coefficients give exact, not numerical, inequalities.

## 4. Root count, interpolation, and transfer

Positive discriminant alone would not distinguish four real roots from no real roots. Fix c and the endpoint l used in a certified chart (constant in the two free chart coordinates). Connect any point in that square to its anchor X=|s|=b=1. The discriminant stays strictly positive throughout by the certificate. At the anchor R=Q+1, |U|<=2Q+4 and V>=3Q+2, since c in [-1,1] and both chosen endpoints l in [0,1]. Consequently

    q=8: p=-343/54, j<=252037/174960 < p^2/4=117649/11664;
    q=9: p=-2439/200, j<=1010541/160000 < p^2/4=5948721/160000.

The upper bounds on j drop all its negative terms (including the V term) and bound |U| as above. At one of z=+sqrt(-p/2) or z=-sqrt(-p/2) the term h z is nonpositive, and the depressed quartic value is at most j-p^2/4<0. Since its leading coefficient is positive, there are at least two real roots. A real quartic with no repeated roots and positive discriminant has either zero or four real roots: the sign is (-1)^(number of conjugate nonreal pairs). Thus all four roots at the anchor are real and distinct. The real-root count is constant along the path within the chart, because no collision occurs. This applies separately to every refined c interval and every choice of lower endpoint; no continuity through switches of the lower bound is needed.

Now fix actual X,s,b,c. The coefficients p,h are fixed while j varies affinely in l. A monic quartic with fixed p,h and distinct real roots has three distinct real critical points t_1<t_2<t_3. Its values there must have signs -, +, - (leading coefficient positive). The set of constant terms j satisfying these strict inequalities is an interval. Both endpoint quartics have four distinct real roots, so every quartic between them does as well. Since the actual l is between the certified endpoints, this proves F_q is real-rooted (indeed has simple roots when X,R not both zero). At the origin F_q=x^4.

Once squared-variable hyperbolicity is established, A32 §4 applies in these degrees without change. Every residual Ehrhart root is a zero of a positive-coefficient quadratic

    (K^2+S_2') m^2+(KQ+2S_1')m+(Q^2/4-A)=0,

where 0<=A<=(q-1)^2/4 and S_j'=sum B_i a_i^j, B_i>=0. In particular every real root is negative and has magnitude <=max(Q/K,2/min a_i), and every nonreal root -alpha+i beta satisfies alpha>0 and alpha^2+beta^2 <= Q alpha/(2K). These conclusions use hyperbolicity-cone separation and the same ordinary real/imaginary difference mesh lemma as A32. For K>=Q, the weighted Euler transfer in A32 §5 gives constant or simple negative h-star roots; all its hypotheses are unchanged for q=8,9.

The remaining cases have K<Q. Because C<=k, K>=k/2 and hence k<2Q. Enumerate k=1,...,2Q-1, integer C in [0,k] with 2k-C<2Q, all partitions of C into positive parts strictly below k, and q+1 clipped-free capacities k. These are all sorted profiles, including the empty active list. For each profile use independent bounded-composition DP to compute E(0),...,E(n-1), then take finite generating-function differences to form the h-star polynomial. A signed primitive-integer Sturm chain checks that its degree is exactly the number of roots in (-infinity,0), and its last nonzero remainder is constant. Constant cases pass directly.

    q    profiles    sum of h-star degrees
    8      2616             32488
    9      4701             65335

All exact finite checks pass. The proof does not rely on numerical root locations, and the low-K enumeration has no arbitrary cutoff.

## Reproduction and limitations

Run Python 3 with numpy and sympy:

    python sims/prism_quartic71.py

The symbolic and Bernstein calculations, coupled-moment constraints and low-K finite checks are exact. The proof relies on A32's prior moving-difference formula, ordinary mesh theorem, Gårding separation and weighted Euler transfer; those results should be reviewed in the linked manuscripts. The supplied Lean archive in this invocation was truncated and not usable for a fresh Lean replay, so no Lean formalization is claimed. This extends the previously established author-level result from eight to ten free coordinates, not to arbitrary free count or C>k. Independent mathematical review and scoped priority review remain requested.
