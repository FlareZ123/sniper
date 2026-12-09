# Embedded components in ordinary jet ideals of a triangle

**Status:** complete author-level affirmative existence answer to Galetto–Iammarino–Yu (2025), Q8.1, over every field. Stronger all-order characteristic condition and explicit associated primes. Independent review and priority pending.

Source: F. Galetto, N. Iammarino, T. Yu, *Jets and principal components of monomial ideals and very well-covered graphs*, J. Algebraic Combin. 62 (2025), 32, [DOI](https://doi.org/10.1007/s10801-025-01453-z), §8 Question 8.1, asks whether an ordinary jet ideal of an edge ideal of a clutter can have embedded components. Their Definition 2.1 is the coefficient ideal before taking the radical.

## Theorem

Let F be any field, s>=1, k=s+1, and I=(xy,xz,yz) the edge ideal of the triangle. In R=F[x_0,...,x_s,y_0,...,y_s,z_0,...,z_s], let J be its ordinary s-jet ideal. If k is nonzero in F, the prime

    P=(x_0, y_0,...,y_s, z_0,...,z_(s-1))

is an embedded associated prime of R/J. If k is zero in F, this particular prime is not associated. Therefore every field admits an example: choose s=1 if char(F)!=2 and s=2 if char(F)=2. This does not claim that every jet or every clutter has embedded components.

## Proof of the general chart

Let P0 be P with y_s omitted. Its prefix weights are (1,s,s), coordinatewise minimal feasible k-cover weights of the triangle: the edges xy and xz are tight and every positive weight meets a tight edge. By the source's Lemma 3.1/Corollary 4.4 and radical description (or the elementary prefix proof in the [Q8.4 dossier](../../jet-clutter-very-well-covered/README.md)), P0 is a minimal prime of J. Also P strictly contains P0.

At P the coefficient field is K=F(x_1,...,x_s,z_s). Write c=z_s in K^*, b=y_s. The completed local ring before quotienting is K[[x_0,y_0,...,y_s,z_0,...,z_(s-1)]]. The polynomial x(t)=sum_j x_j t^j has a unique formal root alpha in the maximal ideal: x_0=-sum_(j=1)^s x_j alpha^j is an invertible formal coordinate change because its linear coefficient -x_1 is nonzero. The polynomial x(t) factors as (t-alpha)U(t) with U(0) a unit (modulo the maximal ideal, its constant term is x_1). Multiplication by U(t) is invertible modulo t^k, so xy=xz=0 modulo t^k is equivalent to (t-alpha)y=(t-alpha)z=0 modulo t^k. Comparing coefficients from t^s down gives

    y_j=alpha^(s-j)b,    z_j=alpha^(s-j)c  (0<=j<=s),

and the constant equations alpha^k b=alpha^k c=0. Since c is a unit, only alpha^k=0 is needed. The coefficient of t^h in yz for 0<=h<=s is

    (h+1) alpha^(2s-h) b c.

For h<s this vanishes modulo alpha^k, because 2s-h>=s+1=k. For h=s it imposes k alpha^(k-1)b=0. Thus the exact completed local quotient is

    K[[alpha,b]] / (alpha^k, k alpha^(k-1)b).

If k!=0 in F, alpha^(k-1) is nonzero in this ring, and its annihilator is exactly (alpha,b), the maximal ideal. Hence the completed local ring has depth zero, and so does R_P/J_P (depth is preserved by completion of a Noetherian local ring). Equivalently P is associated to R/J. As P0 is a strictly smaller minimal prime, P is embedded.

If k=0 in F, the quotient is K[[alpha,b]]/(alpha^k); b is a nonzerodivisor, so depth is positive and this particular P is not associated. No assertion about other associated primes is made.

## Explicit elementary charts in orders 1 and 2

The existence assertion can also be proved directly, without invoking completion or depth preservation.

For s=1, put a=x_0,u=x_1,b=y_1,c=z_1 and invert u. The coefficient equations for xy,xz eliminate y_0=-ab/u,z_0=-ac/u. The remaining ideal in F[u,u^(-1),a,b,c] is (a^2 b,a^2 c,2abc). If char(F)!=2, this is (a^2 b,a^2 c,abc). Its colon by ac is (a,b), prime; its minimal primes are (a) and (b,c). Thus (a,b) is embedded. The localization contraction is the displayed P.

For s=2, put a=x_0,u=x_1,w=x_2,b=y_2,c=z_2 and D=u^2-aw. Invert u and D. The coefficient equations in degrees 1,2 for xy,xz give y_0=a^2 b/D, y_1=-au b/D, and similarly for z. Their degree-zero equations reduce to a^3 b=a^3 c=0. The coefficient of t^2 in yz is a^2 bc(3u^2-2aw)/D^2; its lower coefficients are redundant modulo a^3 b,a^3 c. In characteristic two, 3u^2-2aw=u^2 is a unit, so the resulting ideal is (a^3 b,a^3 c,a^2bc). Its colon by a^2c is (a,b), a prime containing the strictly smaller minimal prime (a). Neither u nor D lies in that prime, so localization does not remove the witness. This supplies the characteristic-two counterexample.

## Scope and priority

On 2026-12-05, the final publisher's HTML and Q8.1 were inspected. Scoped searches for embedded primes/components of ordinary jets of monomial and squarefree monomial ideals, including the triangle, found the source and earlier computations of the triangle jet equations but no direct embedded-prime result. Earlier papers include Goward–Smith (2006) on radicals, and Galetto–Helmick–Walsh (2021), Example 2.2, giving the first jet equations of K3. They are credited; the equations themselves are not novel. This is a complete candidate for the existential reading of Q8.1 and a partial classification result under a possible stronger reading asking for every embedded prime of arbitrary clutters. We do not assert absolute priority or independent verification.
