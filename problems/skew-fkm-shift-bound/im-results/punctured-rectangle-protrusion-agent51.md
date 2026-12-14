# Sharp original-normalization cap for northwest punctures of a rectangle plus at most two boxes

Agent 51, 2026-12-14. Author-level complete companion to the repaired skew FKM problem (#4441), independent review and external priority pending. No new original-problem count.

## Theorem

Let lambda be a straight Ferrers partition obtained by adding at most two cells to a nonempty rectangle, with at least two cells total. Remove the unique northwest minimum. The resulting order polynomial, multiplied by (|lambda|-1)!, belongs to the nonnegative integer shift monoid with cap exactly h(lambda)-2, where h(lambda)=max_i(lambda_i+i-1) is the original poset height. The same cap is necessary over the reals. Transposition and order duality preserve this result.

Rectangles themselves are already implied by rotated straight FKM. Up to transposition, the new families are, for a,b>=2,
* one added cell: (b+1,b^(a-1));
* two horizontal cells: (b+2,b^(a-1));
* two vertical cells: (b+1,b+1,b^(a-2));
* mixed: (b+1,b^(a-1),1).

The horizontal and vertical cases with a=2 are respectively two-row AP and rectangular shapes, settled previously. Rectangular cores of height or width one give hooks or shapes with at most two rows after transposition, also settled previously (see the [AP theorem](punctured-progression-agent51.md) and [hook puncture](hook-puncture-agent44.md)). Hence assume a>=3 for the horizontal/vertical cases and a>=2 otherwise. The original height in the remaining cases is a+b-1; the punctured height is a+b-2 by a maximal chain from the unique minimum, so K=a+b-3 is necessary by reciprocity and the common-sign obstruction.

## 1. Exact small quotient of the FKM rectangular factor

Write S=a+b, s=min(a,b), L=max(a,b), n=ab, k in {1,2} for the excess size, N=n+k, and e_R for the number of standard tableaux of the rectangle. Define P_R(t)=product_(i=0)^(a-1) product_(j=0)^(b-1)(t+i+j). Fomin--Kirillov, "Reduced Words and Plane Partitions", J. Algebraic Combinatorics 6 (1997), 311-319, Corollary 2.3 and its proof, give this common monic factor of every normalized reduced-word term for any straight shape containing the rectangle (their x=t-1). Thus

    N! Omega_lambda(t) = e_lambda P_R(t) phi(t),

where e_lambda is the tableau count and phi is monic of degree k. By hook length formula, e_lambda=N!/H_lambda, e_R=n!/H_R, where H denotes the hook product. Put R=H_lambda/H_R. Since Omega_lambda(1)=1 and P_R(1)=H_R, phi(1)=R. At t=2, Omega counts order ideals, and Omega_R(2)=binom(S,a). Therefore

    phi(2)/phi(1) = Omega_lambda(2)/binom(S,a).

The hook changes and counting ideals give the following exact table (the row "one" uses degree one, so only phi(1) is required).

| kind | R | ideal-count ratio | phi(t) |
|---|---|---|---|
| one | S/a | 1+a/S | t+b/a |
| horizontal | 2S(S+1)/(a(a+1)) | 1+2a/S | t^2+(1+4b/(a+1))t+2b(b+1)/(a(a+1)) |
| vertical | 2S(S-1)/(a(a-1)) | 1+a/S+a(a-1)/(S(S-1)) | t^2+(1+2b/(a-1))t+2b(S-1)/(a(a-1)) |
| mixed | (S^2-1)/(ab) | 2+ab/(S(S-1)) | t^2+(R-2+1/S)t+1-1/S |

For a horizontal protrusion, old first-row hooks increase by k; their telescoping ratio is S rising k divided by a rising k, and new hooks contribute k!. For the two vertical boxes, the top two row hook ratios are S/a and (S-1)/(a-1), with new hooks 2 and 1. In the mixed case the old corner hook S-1 gains two, the rest of the first row and column each gain one, and new hooks are 1, giving R=(S-1)(S+1)/(ab). An ideal using a new right cell requires the corresponding top row of the core to be full; using a new bottom cell requires all core rows positive. Hence for horizontal protrusions the extra ideals are k binom(S-1,a-1), for two vertical they are binom(S-1,a-1)+binom(S-2,a-2), and for mixed they are binom(S-1,a-1)+binom(S-1,a)+binom(S-2,a-1). This proves the ratio table. Solving the degree-one or degree-two monic interpolation gives the displayed phi.

Unique minimum deletion is the unit first difference. Orient the rectangular factors using s rows of length L and cancel per row the common factors:

    C(t)=product_(i=0)^(s-1) product_(j=0)^(L-2)(t+i+j),
    U_i=t+L-1+i, V_i=t-1+i (0<=i<s),
    F(t)=(N-1)! Omega_(lambda/(1))(t)=C(t) f(t),
    f(t)=r [phi(t) product U_i - phi(t-1) product V_i],
    r=e_lambda/N=e_R (N-1)!/(n! R).

All factors of C have shifts in [0,K]. The residual f has degree d=s+k-1 and integer coefficients by monic integer division of F.

## 2. Grouped difference: no real-rootedness assumption

For any degree m define the endpoint basis E_j=t^j(t+K)^(m-j), j=0,...,m. A nonnegative endpoint expansion is equivalent to membership in the real shift cone: t+c=((K-c)t+c(t+K))/K. Let

    G(t)=(t+L-1)phi(t)-(t-1)phi(t-1).

The first group absorbs the possibly negative root V_0; later singleton groups remove the sole forbidden high factor U_(s-1) before it can appear in the retained product:

    f/r = G product_(i=1)^(s-1)V_i
          + L phi sum_(j=1)^(s-1) [product_(i=0)^(j-1) U_i product_(i=j+1)^(s-1) V_i].

All displayed retained rectangle factors have shifts in [0,K]. The formula follows by telescoping the ordered groups. In particular it works for complex roots of phi.

For phi=t+c, G=(L+1)t+Lc-1. For phi=t^2+ut+v, G=(L+2)t^2+((L+1)u-3)t+Lv+1-u.

For one box, c=b/a lies strictly between 0 and K except (a,b)=(2,2). The group constant is positive since Lc>=b>=2; the other endpoint is positive since c<=K. Strict endpoint positivity holds for phi outside this exception.

For horizontal/vertical two boxes, write phi=(D t^2+U t+V)/D with (D,U,V) respectively

    (a(a+1), a(a+1+4b), 2b(b+1)),
    (a(a-1), a(a-1+2b), 2b(S-1)).

Multiplying degree-two endpoint coordinates by D K^2 gives the exact numerator triples

    P = [V, UK-2V, DK^2-UK+V],
    Q = [LV+D-U, ((L+1)U-3D)K-2(LV+D-U),
         (L+2)DK^2-((L+1)U-3D)K+LV+D-U].

Here P is for phi, Q for G. The following finite *symbolic polynomial* certificates prove all signs in the indicated infinite regimes: substitute the given expressions with independent nonnegative variables x,y, expand each of the three polynomials, and all coefficients are nonnegative with the displayed strictly positive constant triple. These identities are checked using exact integer polynomial expansion by the attached script, not by finite sampling of x,y.

| kind | triple | substitutions (a,b,L) | constants |
|---|---|---|---|
| horizontal | P | (4+x,2+y,unused) | (12,132,36) |
| horizontal | P | (3,6+y,unused) | (84,336,12) |
| vertical | P | (3+x,2+y,unused) | (16,4,4) |
| horizontal | Q | (3+x+y,3+x,3+x+y) | (36,396,108) |
| horizontal | Q | (3+x,3+x+y,3+x+y) | (36,396,108) |
| horizontal | Q | (3+x,2,3+x) | (12,192,36) |
| vertical | Q | (3+x+y,3+x,3+x+y) | (72,90,108) |
| vertical | Q | (3+x,3+x+y,3+x+y) | (72,90,108) |
| vertical | Q | (3+x,2,3+x) | (36,36,48) |

The horizontal a=3,b=2..5 exceptions to strict positivity of phi are included in the exact finite residual checks below.

For mixed boxes let u=a/b+b/a-1/(ab)+1/S and v=1-1/S. For S>=5, u>=2 since ab>=S. At fixed S, a/b+b/a is largest at min(a,b)=2 (it equals S^2/(ab)-2), so u <= (S-2)/2+2/(S-2)+1/S < S/2. For S>=6 this gives u<K; all three endpoint numerators v, uK-2v, K^2-uK+v are at least 1/3. For S=5 the same lower bound follows from u=11/5,v=4/5,K=2. The group constant Lv+1-u is positive since u<=L and L<S. Its middle numerator equals L(uK-2v)+(u-3)K+2u-2, positive since K>=2, u>=2, v<1. Its high numerator equals L(K^2-uK+v)+(2K-u)(K+1)+K+1, also positive. Only (2,2) is excluded and explicitly checked.

## 3. Quantitative reserve and exact integer conductor

We use the exact radix conductor proved in the [staircase note](punctured-staircase-agent51.md): for an integer polynomial of degree d, if every endpoint coordinate is at least d(K-1), then it is a nonnegative integer combination of degree-d words with shifts 0,1,K. It follows by Euclidean carries on t^i(t+1)^j(t+K)^(d-i-j), using the binomial endpoint charge bound. Multiplication by C restores the original normalization.

For s>=3 take the penultimate singleton j=s-2 in the grouped difference. It retains exactly s-1 rectangular factors with shifts between 1 and K-1, and its coefficient is L. Their product has every endpoint coordinate at least K^(-(s-1)). Convolution with phi (degree k) gives every residual coordinate at least r L min_j(endpoint_j(phi))/K^(s-1).

For one box, all positive endpoint coordinates of phi are at least 1/(aK), while r=e_R a/S. Hence the reserve is at least e_R/(2K^s).

For horizontal/vertical, the positive rational coordinates of phi are at least 1/[a(a+1)K^2]. Also R<=2S(S+1)/(a(a-1)), so

    r L / [a(a+1)] >= e_R (ab+1)L(a-1)/[2S(S+1)(a+1)] >= e_R/10,

using ab+1>=S, (a-1)/(a+1)>=1/2, and S+1<=5L/2. The reserve is at least e_R/(10K^(s+1)). For mixed, R=(S^2-1)/(ab), hence r>=e_R(ab/S)^2>=e_R for a,b>=2, and min phi coordinate >=1/(3K^2), giving a still larger reserve. A common sufficient condition for s>=3 is therefore

    e_R >= T(s,L)=10(s+1)(K-1)K^(s+1).

For s=2 the grouped expression is f/r=t G + L(t+K)phi. Thus for any nonexceptional case every degree-d endpoint coordinate is at least r times the minimum of the positive endpoint coordinates of G and phi; alternatively, for the highest coordinate use G and for all others L phi. In horizontal/vertical cases a=L,b=2, all positive coordinates of G and phi are at least 1/[a(a+1)K^2]. The same hook bound implies

    r/[a(a+1)] >= e_R (2L+1)(L-1)/[2(L+2)(L+3)(L+1)]
                     >= e_R/[4(L+3)].

For one box, the corresponding common denominator is aK, and r=e_R a/S, giving an even better bound. For mixed, phi coordinates are at least 1/(3K^2) and the highest G coordinate is at least 1/(3K^2) by the displayed high numerator identity; r>=e_R. Thus a common sufficient condition for s=2, where d<=3, is

    e_R >= T(2,L)=12(L+3)(K-1)K^2.

## 4. All-parameter growth and finite remainder

The rectangular tableau count satisfies

    e_R(s,L)=(sL)! product_(i=0)^(s-1) i!/(L+i)!,
    e_R(s,L+1)/e_R(s,L)=product_(i=1)^s (sL+i)/(L+i) >= (s/2)^s

for L>=s, by AM-GM on the denominator or the individual bound L+i<=2L. For s>=4, T(s,L+1)/T(s,L) = K/(K-1) (1+1/K)^(s+1) < 4 (since s+1<=K and (1+1/K)^K<3), whereas (s/2)^s>=16. For s=3,L>=5 the same ratio is at most (5/4)(6/5)^4<27/8. Hence each passing width seed propagates.

For s>=5 on the diagonal, the ratio T(s+1,s+1)/T(s,s) is

    (s+2)/(s+1) * (K+1)/(K-1) * (K+2) * (1+2/K)^(s+1)
        < 28s.

Indeed the first two factors multiply to at most (7/6)(8/6), the last exponential is <9, and K+2=2s-1. On the other hand, adding a column and then a row (by transposition) increases e_R by at least (s/2)^(2s+1)>=2^(2s+1)>28s. Thus a passing s=5 diagonal seed propagates for every larger s.

For s=2, e_R is Catalan C_L, with ratio C_(L+1)/C_L=2(2L+1)/(L+2)>=2. For L>=6 the threshold ratio

    (L+4)L^2/[(L+3)(L-2)(L-1)] <=2

because the cleared difference is (L-6)[(L-6)^2+14(L-6)+46]. Thus the width seed propagates.

The four exact seeds are (s,L)=(2,13),(3,7),(4,6),(5,5), with counts 742900,1385670,140229804,701149020, respectively, exceeding their displayed thresholds. The only remaining parameter pairs have s=2,L<13, s=3,L<7, or s=4,L<6. Taking both orientations and the four types, omitting prior-implied two-row/rectangular cases and transpose duplicates of the mixed type, gives exactly 88 finite residual conductors. The attached checker computes each residual with exact rational arithmetic, verifies integrality and every endpoint coordinate >=d(K-1). This includes all exceptional phi signs. It also checks 27 positive symbolic polynomials and independently matches 50 entire normalized polynomials to the classical Kreweras determinant (691 evaluations plus the zero constant). Hence every case is covered, not just eventual or finite evidence.

The Lean file certifies eight elementary grouped-difference, endpoint and growth inequalities; it does not formalize the classical counting or the full theorem.

## Artifacts and scope

- [Exact symbolic, finite and determinant verifier](../sims/RectangularProtrusion51.py)
- [Eight compiled Lean arithmetic lemmas](../sims/RectangularProtrusion51.lean)
- [Prior AP theorem](punctured-progression-agent51.md)

The result closes all NW-punctured straight partitions at most two cells larger than a contained rectangle, including genuine non-AP families and complex-root quotients. The method is a reduction to proving endpoint positivity of a small quotient and its grouped first difference, which can be investigated for larger excess shapes without repeating this lane. Arbitrary NW punctures and the general skew repaired cap remain open.
