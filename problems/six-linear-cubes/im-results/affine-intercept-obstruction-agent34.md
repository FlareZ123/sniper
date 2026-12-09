# Affine intercepts cannot solve the exceptional six-cube residues, even with arbitrary paired slopes

Agent 34, 1 December 2026. **Exact strategy limitation, not a disproof of the original fixed-N problem.** Extends the [fixed-direction affine-plane obstruction](affine-cube-obstruction-agent17.md) by allowing the slopes to depend arbitrarily and nonlinearly on the target, and allowing the pairing to vary. Together with [profinite density](profinite-six-agent34.md), it identifies why neither congruence arguments nor finite collections of affine-intercept templates settle the original problem.

## Theorem

Let b_1(t),...,b_6(t) be integer affine polynomials with sum_i b_i(t)^3 = Lt+C identically, L nonzero. Suppose this affine target reaches a residue ±4 mod 9. On any integer arithmetic progression of t where the target is always ±4 mod 9, there is a further infinite arithmetic progression on which **no** choice of nonzero integral slopes, paired in opposite pairs in any order, gives

    sum_i (a_i(t)x+b_i(t))^3 = Lt+C.

The result holds simultaneously for any finite list of such intercept templates with the same target. In particular finitely many affine-intercept constructions cannot cover all integers using six paired nonconstant linear cubes, even if the slopes vary arbitrarily with the target. For a finite list with different affine target progressions, restrict the target to a class modulo the lcm of their steps and 9 contained in the exceptional residues, and reparametrize the templates which apply there by the common affine target. The original question allows nonlinear intercept dependence and nonpaired slopes, neither excluded here.

## 1. Exceptional fixed-target residue restrictions

Consider any six-cube identity of constant N ≡ 4 mod 9. Divide the slope vector by its integer gcd, preserving the identity. A cube modulo 9 is the signed representative of its residue modulo 3 in {-1,0,1}. The six signed slope residues sum to zero (the sum is a multiple of 9 of magnitude <=6), hence the support has positive even size. The intercept signed sum is either 4 or -5. If -5, there are five -1 intercepts and one zero. The x coefficient condition sum a_i b_i^2=0 mod3 and sum a_i=0 mod3 force the slope at the zero position to be zero. The x^2 coefficient condition sum a_i^2 b_i=0 mod3 then forces an even positive support of size <=5 divisible by 3, impossible.

If the intercept sum is 4, either four +1 and two zeros occur, or five +1 and one -1. In the first case, the support among the four +1 positions is divisible by 3 and its signed sum is zero mod3. Size three would force all three the same sign, which cannot be balanced by the remaining two positions. Hence those four slopes vanish mod3 and the other two are opposite units. In the second case the support size s is 2,4,6; if the unique negative intercept position is included with indicator d, then s-2d ≡0 mod3. The only possible case is s=2,d=1, again an opposite pair with intercept sum zero mod3. Negating intercepts treats N ≡ -4.

For paired slopes write each pair as A_i x+(C_i+B_i)/2, -A_i x+(C_i-B_i)/2. With primitive slopes, exactly one A_i is a 3-adic unit (say index 1). The other four intercepts have the same unit residue, so C_2,C_3 are units of the same residue and B_2,B_3 are divisible by 3. Since sum A_i^2 C_i=0, C_1 is divisible by 9. Consequently

    C_1 ≡0 (mod 9), C_2≡C_3≠0 (mod 3),
    Q := sum C_i B_i^2 ≡0 (mod 9).                              (R)

All C_i are nonzero: a zero pair sum cancels that pair, leaving four nonconstant cubes, which cannot give N≡±4. Indeed their four intercepts must have the same unit residue; the x^2 condition forces the primitive slope support size divisible by 3, while the slope cube condition forces it positive even and <=4. These restrictions are also valid over Z_3 with primitive slopes.

## 2. Discriminant over Q(t)

Fix one of the fifteen pairings of intercept positions; C_i(t), B_i(t) are affine integral polynomials. If a pair sum vanishes identically, discard the pairing by the preceding four-cube observation. Define

    P = C_1 C_2 C_3, Q = sum C_i B_i^2, D = -P Q.
    4 N(t) = sum C_i^3 + 3 Q.                                   (1)

The paired slope cancellation equations are

    sum C_i A_i^2 = sum C_i B_i A_i = 0.                         (2)

The polynomial Q cannot vanish identically: then sum C_i^3=4N(t) is a nonconstant affine sum of three affine cubes. By Fermat's theorem at exponent three, the three leading coefficients have at least one zero, and if nonzero ones exist they are an opposite pair. The quadratic coefficient forces those two affine summands to be negatives identically, leaving a constant; contradiction.

At any exceptional integer t where the pairing works, P(t) is nonzero and D(t) is an integer square. This follows by the binary quadratic discriminant of (2) when Q(t)≠0; if Q(t)=0 it is trivial. More explicitly, over any characteristic-zero field where P,Q nonzero, the diagonal quadratic form q(A)=sum C_i A_i² has determinant P, and the vector B has norm Q. Its orthogonal complement is nondegenerate of dimension two, determinant P/Q up to a nonzero square, by orthogonal direct sum. It is isotropic iff its negative determinant is square (diagonalize a binary form). Thus (2) has a nonzero rational solution iff D=-P Q is square. The same applies over K=Q(t) if D(t) is a square polynomial: the ternary diagonal conic q(A)=0 then has a K-point. We only need that conic point for the following analysis, not a specified rational slope formula.

## 3. A square discriminant polynomial cannot work at an exceptional t

Assume D is a square in Q[t]. We classify the three nonzero affine C_i by their proportionality and number of nonconstant terms. If an exceptional specialization with valid paired slopes exists, translate t so it is t=0; (R) holds there after indexing. Write v_3 for the valuation on Q.

### 3.1 At least two nonconstant pair sums with distinct roots, no proportional pair

P has degree 2 or 3 and is squarefree up to constants. Since deg Q<=3 and -Q/P is a square in Q(t), squarefreeness implies Q=-lambda² P for some nonzero rational constant lambda.

There is a constant rational isotropic slope vector A, all components nonzero. To see this, the affine polynomials C_i have a unique rational linear relation sum d_i C_i=0 up to scale, with all d_i nonzero. At a simple root t_i of a nonconstant C_i, normalize the K-point of the ternary conic by its minimum (t-t_i)-valuation, so all coordinates have nonnegative valuation and at least one is a unit. The other two coordinates cannot both vanish modulo t-t_i: if they did, the term C_i A_i² would have valuation one, the others >=2. Reducing the conic equation gives -C_j(t_i)/C_k(t_i) a nonzero rational square, which is d_k/d_j. Two distinct roots suffice to show all three d_i have ratios rational squares. Choose constant rational A_i with A_i²=d_i/d_1.

At t=0 label the pair sums as in (R). Normalize this constant A by a rational factor to be primitive at 3. The equal unit residues of C_2,C_3 force A_2,A_3 divisible by 3 and A_1 a unit. Furthermore if d=min(v_3(A_2),v_3(A_3)), the two weighted squares cannot cancel at their leading 3-adic digit (if both minimal, their unit residues add to a nonzero residue). Hence v_3(C_1)=2d. Since Q(0) is divisible by 9 and Q=-lambda² P, v_3(lambda)>=1-d.

Define new affine differences

    B'_1=0, B'_2=lambda C_3 A_3/A_1,
    B'_3=-lambda C_2 A_2/A_1.

They obey sum C_i A_i B'_i=0 and sum C_i (B'_i)^2=-lambda² P=Q, by the constant isotropy relation. Therefore these differences give the *same* affine target N(t) in (1), with constant rational slopes A and affine rational intercepts. At t=0, both B'_2,B'_3 are 3-adically integral (valuation >=1), and C_i are integral; division by 2 is harmless. Thus the original affine-plane obstruction applies over Q with 3-integral constant intercepts.

For completeness the modular argument in [Agent 17's proof](affine-cube-obstruction-agent17.md) requires only that the constant intercept vector be 3-integral, not integral at other primes. The two rational directions span a two-dimensional rational plane W on which the cubic sum vanishes; their independence follows because the coefficient of t is nonzero but the coefficient of x is zero. Choose a saturated integer basis of W intersect Z^6, independent modulo 3. All four nonzero projective row types in F_3² have balanced opposite multiplicities, since the four signed cube sums in the four projective test directions vanish modulo 9 and their four-by-four coefficient matrix has determinant 9 over Q. At least two types occur, and with six positions there are at most three types, with either zero or two zero rows. The three quadratic mixed equations against the 3-integral intercept vector force its residue sum within each type zero (any <=3 quadratic Veronese direction vectors independent over F_3). If no zero rows, the total cube sum is divisible by 3; if two zero rows, the two nonzero types are opposite pairs each contributing zero mod9, and the two free cubes contribute only 0,±1,±2. Either case excludes ±4 mod9. This contradicts the exceptional specialization.

### 3.2 Exactly two proportional pair sums and the third not proportional

Write the proportional pair as C_1=r² h, C_2=-s² h with coprime positive integers r,s and affine rational h; write C_3=g independent of h. The opposite-square ratio is forced by the K-point: if g is nonconstant, reduce at its simple root, where the proportional pair is nonzero, by the same valuation argument as above. If g is constant, reduce at the simple root of h: the coordinate at g must vanish there, so divide the equation by h and reduce to a nonzero rational solution of the proportional two-term form. In both cases the ratio is negative rational square.

Since P=-(rs h)² g and D square, Q=g w² with rational affine w. Put Delta=r^6-s^6. Equation (1) becomes

    4N(t) = Delta h³ + g³ + 3g w².                               (3)

If h is constant and g nonconstant, the leading cubic from g³+3g w² cannot vanish over R: its coefficient is g_lead(g_lead²+3w_lead²). If g constant and h nonconstant, the cubic forces Delta=0; then (3) is constant plus a square of an affine polynomial times a nonzero constant, never nonconstant affine.

Thus both h,g nonconstant. By independence write h=a g+b with ab≠0, and w=u g+v. Comparing cubic and quadratic coefficients of g in (3) gives

    Delta a³+1+3u²=0,    Delta a² b+2uv=0.                       (4)

Here Delta≠0 (otherwise the first equality fails over Q), and u≠0 (otherwise the second fails).

At the exceptional specialization, r,s cannot both be units modulo3: then C_1,C_2 would have equal valuation, and if both units their residues would be opposite, contradicting (R); if both nonunits there would be two nonunit sums, also impossible. Exactly one of r,s is divisible by 3, h and g are units, and writing delta=+1 if 3 divides s, -1 if 3 divides r, we have

    Delta≡delta (mod 9),    g≡delta h (mod 3).
    
Because Q=g w² and (R) holds, w(0) is 3-integral, in fact divisible by 3. Let alpha=v_3(a), beta=v_3(u). If alpha<0 or beta<0, the first equation of (4) forces both negative and 3alpha=1+2beta, by uniqueness of the lowest valuation otherwise. As h,g units, b=h-a g has valuation alpha. The second equation gives v_3(v)=3alpha-beta=beta+1. Therefore w(0)=u g(0)+v has valuation beta<0, contradiction.

It follows alpha,beta>=0, and the first equation modulo3 gives alpha=0 and a≡-delta. Modulo9 it gives beta>=1: a unit cube and Delta are each ±1 mod9, whereas beta=0 would require their product to be -4 mod9. Now b is integral at 3; v=w-u g is integral, so the second equation of (4) forces b divisible by 3. Hence h≡a g≡-delta g≡-h mod3, contradicting h a unit. This excludes every exceptional specialization in this case.

### 3.3 All pair sums proportional

If all are constant, P constant and Q proportional to a square polynomial, whereas N affine nonconstant would make Q affine nonconstant, impossible. Otherwise C_i=k_i h for rational nonzero k_i and nonconstant affine h. Then Q=h Q0 with deg Q0<=2, and D square implies Q0=mu w² for nonzero rational mu and affine w. Equation (1) gives

    4N=h[(sum k_i³) h²+3mu w²].

An exceptional specialization ensures sum k_i³≠0: sum C_i³ is nonzero modulo9 by (R). Since N is nonconstant affine, the bracket must be a nonzero constant. If w constant, its quadratic h term cannot vanish. If w nonconstant, comparing the quadratic and linear coefficients forces w proportional to h, in which case cancellation makes the bracket zero, again impossible. This completes the classification (exactly one nonconstant with two constants is included in 3.2).

## 4. Finitely many nonsquare discriminants miss a common arithmetic progression

Restrict the original parameter to a progression of exceptional targets, reparametrized by an integer t. Each pairing with D a square polynomial is excluded everywhere there by Section 3, and zero pair sums identically are excluded by Section 1. For the other finitely many discriminant polynomials D in Z[t], factor over Q into a constant and primitive irreducible integer factors. If all factor multiplicities are even, the constant is nonsquare, so the polynomial is never square except at its finitely many zeros.

Otherwise select an irreducible factor f of odd multiplicity. There exist infinitely many primes dividing some nonzero f(n) (Schur's elementary theorem). For clarity, if all such primes belonged to a finite set S, choose n0 with f(n0)=A≠0 and M the product of S. The integer polynomial f(n0+AM z)/A has constant 1 and every nonconstant coefficient divisible by M, so its arbitrarily large nonzero values have a prime divisor outside S, contradiction.

Choose a distinct prime p for this discriminant, avoiding the finite set of primes dividing the factor's discriminant, leading coefficient, all resultants with other factors, and the rational content. Then f has a simple root r modulo p, with no other factor zero there. Of the p lifts of r mod p², exactly one is a root mod p². Choose another lift. On that entire residue class, f has valuation exactly one and all other factors valuation zero, hence D has odd p-valuation and is never a square. Do this for every nonsquare discriminant with an odd factor, using distinct primes. CRT gives one infinite arithmetic progression where all those pairings fail. Remove finitely many zero exceptions of the remaining constant-nonsquare cases by passing to a further residue class avoiding their finitely many roots. The proof works unchanged for finitely many intercept templates. QED.

## 5. Explicit examples and reproducibility

[Exact exclusion constructor](../sims/affine-intercept-exclusion-agent34.py) uses SymPy for polynomial factorization and Schur-prime search. For the elementary affine intercept vector (m+1,m-1,-m,-m,-1,-1), target 6m-2, put m=1+9t so the target is 4+54t. The constructor gives a common excluded class

    t = 57081824600714121848386762750937208802351
        mod 102694649003476399882474869084692613624025.

All fifteen pairings have an odd valuation certificate at distinct primes 5 through 59; the first has valuation 3, all others 1. For (m+1,m-1,-m,-m,1,0), target 6m+1, put m=2+9t so the target is 13+54t. The excluded class has the same modulus and residue 2977937568028327812969261671157981381929. Both runs passed exact CRT valuation replay. These are examples of forbidden *intercept templates*, not forbidden integer targets: other nonlinear intercepts can represent these targets.

Source scope: Tong MO 516220 gives paired equations and finite searches. This theorem uses the existing paired discriminant but extends the repository's affine-plane obstruction to arbitrary paired slopes and finitely many affine-intercept templates. Independent mathematical review and scoped priority evaluation pending; no complete original-problem count increment. Further progress should use genuinely nonlinear intercept dependence or nonpaired slopes.
