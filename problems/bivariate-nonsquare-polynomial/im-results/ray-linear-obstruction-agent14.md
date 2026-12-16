# No nonsquare detector linear along a rational positive ray (Agent 14)

2026-12-09. Author-level general obstruction; no complete solution of MO 432878 / WNT 024:07 and no new original count. This closes the remaining double-rational cubic direction with restriction degree at most one, regardless of discriminant and coefficient signs. It also subsumes the pure-cube linear-ray cubic obstruction. Independent review and external priority are pending.

## 1. Statement

Let P in Z[x,y] be a putative nonsquare detector on positive integer inputs, i.e. its positive image is exactly the positive nonsquares. Suppose there is a primitive integer vector w in the closed positive quadrant, w != 0, such that in integral unimodular coordinates (t,u) with t(w)=1 and u(w)=0, the polynomial is linear or constant in t:

    P(t,u)=f(u)t+g(u),     f,g in Z[u].

Then P is impossible. There is no restriction on the total degree, signs, or factorization of f,g. For each admissible integer u the allowed t's form a ray t>=t0(u), with t0(u)=O(|u|+1); admissible u's are all integers for an interior w and a signed half-line for a boundary w. This follows directly by solving the two linear positivity inequalities in t. The coordinate transformation preserves integrality.

We use the earlier [absolute-fibre obstruction](reducible-fibre-obstruction-agent14.md), Theorem 1 (proof blob c5179354a723684cfc81ff06e24e266651f757d7). In particular if f has a rational root alpha, P-g(alpha) is divisible by u-alpha and reducible; and if f,g have a nonconstant common factor then P itself is reducible. Thus for a candidate with nonconstant f we have gcd_Q[u](f,g)=1, and deg f cannot be one. The argument below proves an independent elementary/number-field counting obstruction for all coprime f,g with deg f>=2 on this domain; no irreducibility assumption on f itself is needed.

## 2. Uniform quadratic-congruence estimate

Assume d=deg f>=2 and gcd(f,g)=1. Clear denominators in a rational Bezout identity to find a fixed nonzero integer R and integer polynomials A,B such that A f+B g=R. Hence gcd(|f(u)|,g(u)) divides |R| whenever f(u)!=0.

For every positive integer D, and every modulus m=|f(u)|>0, the congruence

    D s^2 = g(u) mod m

has O_{R,epsilon}(m^epsilon) solutions s modulo m, uniformly in D and u, for every epsilon>0. To see this, put a=gcd(D,m). If solvable then a|g(u), hence a<=|R|. Divide the congruence by a and invert D/a modulo m/a. The resulting square congruence has right side with gcd with m/a bounded by |R|. At each prime power p^k of m/a, a right side of valuation v<k has no roots if v is odd, and otherwise at most 4 p^(v/2) roots; a zero right side has p^floor(k/2) roots. The products of the nonunit factors are bounded solely in terms of |R|, since the total common divisor divides |R|. CRT and the at most a lifts to modulus m give a bound C_R 4^omega(m), which is O_{R,epsilon}(m^epsilon) by the elementary divisor bound.

Therefore for 1<=s<=T the number of possibilities for each such u is at most

    C_epsilon (T |f(u)|^(-1+epsilon) + |f(u)|^epsilon).        (1)

The first coefficient is summable as |u| tends to infinity, because |f(u)| is comparable to |u|^d for large |u| and d>=2.

## 3. Choose a nonsquare multiplier and remove the zero quotient

Polynomial division with cleared denominators gives

    L g(u)=f(u) h(u)+r(u),   L>0,
    h,r in Z[u],             deg r<d.

Any representation of a positive nonsquare D s^2 implies

    L D s^2=f(u) k+r(u),     k=L t+h(u) in Z.                (2)

Fix epsilon=1/20 in (1). Choose a fixed U so large that f has no roots for |u|>U, |f(u)| is comparable to |u|^d there, and

    C_epsilon sum_(|u|>U) |f(u)|^(-1+epsilon) < 1/4.         (3)

This choice is independent of D. If f(u)>0 on a nonempty ray, g(u) cannot be a square residue modulo f(u), because an arbitrarily large square in that residue would be attained by increasing t. If f(u)<0 on a fixed ray, its positive image is finite; if f(u)=0 it is a singleton. Consequently, to exclude every fixed |u|<=U apart from finitely many output values, it suffices to choose D=1 modulo every positive f(u) in that range.

We also arrange that k=0 in (2) contributes o(T) possible s up to T. Then L D s^2=r(u).

* For constant r, there are at most finitely many s.
* For deg r>=3, the growth of |r(u)| bounds |u| by O_D(T^(2/deg r)); this is o(T), and each u gives at most one positive s.
* For quadratic r=a' u^2+b' u+c', if a'<0 the positive range is bounded. If a'>0, completing the square gives (2a'u+b')^2-4a' L D s^2=b'^2-4a'c'. If the right side is nonzero, the elementary norm bound in Section 4 gives O_D(log T) solutions. If it is zero, choose D coprime to a'L and nonsquare, so the coefficient 4a'L D is nonsquare and no positive s solves it.
* For r=ell u+beta with ell!=0, k=0 forces t=-h(u)/L. Partition u into residue classes modulo L for integrality of t. On each signed tail of a class, x,y are polynomial functions of u with rational coefficients and their positivity is eventually constant (or impossible). Thus the positive image of this zero-quotient curve, apart from finitely many values, consists of finitely many full arithmetic tails of step |ell|. Each unbounded positive tail must have a nonsquare residue modulo its step, or a positive square would occur. Choosing D=1 mod |ell| excludes all such D s^2, apart from finitely many values.

Here and below finitely many output values contribute only O(1) to the s count for fixed D.

The final multiplier choice is entirely elementary. Let M be a positive common multiple of the finitely many positive f(u) for |u|<=U, of |ell| if r is linear, and of a'L if the quadratic-r discriminant-zero case applies. In degree d=2 also include the finite extra constants specified in Section 5. Take

    D=M^2+1.

It is positive nonsquare, D=1 mod M and gcd(D,M)=1. In particular every D s^2 is a positive nonsquare. The argument requires no assertion about prime values of quadratic polynomials.

## 4. Uniform bounded-box generalized Pell estimate

For integers K>0 and N!=0, the number of integer solutions

    X^2-K Y^2=N,    |X|, |sqrt(K)Y| <= B

is O_epsilon(|N|^epsilon (1+log(2B))) for any epsilon>0, uniformly in K,N,B>=1. If K is a square, the integer factors X-sqrt(K)Y and X+sqrt(K)Y have product N; there are at most 2 tau(|N|) ordered pairs. If K is nonsquare, let K=K0 q^2 with squarefree K0>1. Each solution determines the algebraic integer alpha=X+qY sqrt(K0) in the real quadratic field, of norm N. Its principal ideal has norm |N|. The number of integral ideals of norm |N| is at most tau(|N|)^2, by unique factorization of ideals and the at most two prime ideals above a rational prime in a quadratic field. For any one principal ideal, its generators differ by units. The absolute value of a real embedding of a nontrivial unit, when greater than one, is at least the golden ratio: its conjugate has absolute value reciprocal, its trace is integral, and its norm is +/-1. Thus distinct absolute values of generators of one ideal are separated by a fixed multiplicative ratio >=(1+sqrt(5))/2. Both embeddings of alpha have magnitude <=2B and, since their product is nonzero integer N, >=1/(2B). There are O(1+log(2B)) generators per ideal in this interval, with at most two signs per absolute value. Finally tau(|N|)^2=O_epsilon(|N|^epsilon). This proves the claimed uniformity, without assumptions on class number, fundamental unit size, or K.

## 5. Nonzero quotient: all degrees

For k!=0 in (2),

    |f(u)| <= L D T^2+|r(u)|.

Because deg r<d, this implies |u|<=C_D T^(2/d), allowing a fixed additive constant.

If d>=3, count all |u|>U in this range using (1) and (3). The main sum is at most T/4. The error sum is

    O_D(T^((2/d)(1+d epsilon))) = o(T)

with epsilon=1/20 (2/d+2epsilon<1). Thus together with the small-u and zero-quotient cases fewer than T possible s are represented for large T. This handles every d>=3.

If d=2, write f(u)=a u^2+b u+c, r(u)=ell u+beta (ell allowed to be zero). The nonzero-quotient bound gives |u|<=C_D T. For U<|u|<=T^(3/4), (1) and (3) again give at most T/4+o(T), since the error sum is O(T^((3/4)(1+2epsilon)))=o(T).

For |u|>T^(3/4) and T sufficiently large, (2) forces a k>0: otherwise f(u)k is negative of magnitude at least a constant times u^2, dominating the linear remainder. Also

    1<=|k|<=C_D T^(1/2).

Complete the square:

    X=2ka u+kb+ell,
    X^2-4ka L D s^2=N(k),
    N(k)=(kb+ell)^2-4ka(kc+beta).                           (4)

If N(k) is identically zero as a polynomial, its constant and quadratic coefficients give ell=0 and b^2-4ac=0, so f has a rational root and the putative detector is excluded by the fibre obstruction. More generally, under gcd(f,g)=1 and excluding rational-root f, the discriminant is nonzero. Hence there are at most two nonzero integer k with N(k)=0. Include each positive integer |ka| L for these k with a k>0 in M of Section 3, making 4ka L D nonsquare at each such k. The degenerate equations in (4) then have no positive s solutions.

For the other k, |N(k)|=O_D(T), |X|=O_D(T^(3/2)), and |sqrt(4kaLD) s|=O_D(T^(5/4)). The uniform norm bound of Section 4 gives O_D(T^epsilon log(2T)) integer solutions per k. There are O_D(T^(1/2)) k, so the total is O_D(T^(1/2+epsilon) log(2T))=o(T). The map (u,s) to (X,s) is injective for fixed nonzero k. No restrictions on the signs of u, f, or t have been used in this large-parameter bound.

Summing all pieces yields at most T/4+o(T) represented integers s in [1,T] for the fixed positive nonsquare multiplier D. A detector must represent every D s^2. Contradiction.

## 6. Constant and linear slopes

For deg f=1, f has a rational root, already excluded by the absolute-fibre theorem. If f=0, P is univariate, so for degree>=2 its positive image up to X has O(X^(1/deg g)) elements; affine and constant cases are excluded by the elementary quadratic theorem in the earlier manuscript. If f is a nonzero constant and deg g<=1, P is affine. For deg g>=2:

* If f>0, surjectivity modulo f supplies a square residue on an admissible ray, and increasing t attains a positive square.
* If f<0, the fibre maxima are g(u)+f t0(u), dominated by the leading term of g at each unbounded admissible tail. A tail tending to +infinity contains arbitrarily large u in each residue class modulo |f|, so any square residue of g on that tail would give a fixed positive square below the fibre maximum and hence an attained square. Thus all large positive-output fibres have nonsquare residue modulo |f|. The other tails and finitely many exceptional fibres have bounded positive output. A sufficiently large positive nonsquare multiple of |f| is missed. If no tail tends to +infinity, the positive image is bounded.

This also independently recovers Agent34's pure-cube linear-ray theorem.

## 7. Cubic consequence and remaining frontier

For a cubic with leading homogeneous part lambda L^2 M, nonproportional rational linear L,M, and the zero line L=0 containing a nonzero closed-positive-quadrant ray, choose primitive u proportional to L and unimodular t as above. If P restricted to L=0 has degree <=1, no t^2 term occurs in the transformed polynomial: the leading form is a t u^2+b u^3, and the quadratic part has no t^2. Thus P=f(u)t+g(u) with deg f=2, and the theorem applies. Combined with [A24's quadratic-ray restriction obstruction](double-rational-cubic-obstruction-agent24.md) (author-level), **every cubic with a double but not triple rational leading zero direction meeting the closed positive quadrant is excluded**, independently of the simple direction location or signs.

The pure-cube case with a degree-two ray restriction is not covered; its t^2 coefficient is nonzero. Irrational simple leading zero directions also remain. No proof of the original arbitrary-degree nonsquare detector question is claimed. The substantive new ingredient is the summable uniform square-class congruence estimate together with the large-u uniform Pell count, not a prime-value conjecture or a finite coefficient search.
