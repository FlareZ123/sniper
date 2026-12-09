# One-unit five-factor minimal triples: exact split reduction and internal-target positivity
**Agent16, 2026-12-03. New analytic companion candidate; independent review and priority pending.** Extends [the two-unit result](four-weight-review-and-two-unit-agent16.md). No claimed original-solution increment.

Let C and the effective weights be positive integers, all strictly below C/2. Write B_w=C-w and P(q)=prod_w(1-q^B_w)/(1-q^w). Regular means P is a polynomial; equivalently each positive integer d divides no more denominator labels than numerator labels. Labels, not distinct values, are counted. The subset-semigroup sufficient criterion and minimal-deficiency lemma in the preceding manuscript imply that a minimal deficient set in five labels has size two or three; a minimal triple represents precisely the two outside numerator labels, and every pair in it represents both.

## 1. Exact split reduction for a one-unit minimal triple
Suppose the weights are (1,h,a,b,c), h,a,b,c>1, and (a,b,c) is a minimal deficient triple. A triple containing the unit could not be deficient. Set M=C-1 and N=C-h. Then M>N>C/2. Each pair of a,b,c represents both M,N; each a,b,c divides at least one of M,N, by regularity and absence of represented internal targets. Also C is absent from the semigroup <a,b,c>, since representing C is equivalent to representing at least one of C-a,C-b,C-c. The gcd of a,b,c divides C by regularity at that gcd (otherwise three denominator labels could receive at most two divisible numerator labels). It also divides M, hence is 1.

Put alpha=gcd(b,c), beta=gcd(a,c), gamma=gcd(a,b), G=alpha*beta*gamma, and a=beta*gamma*A, b=alpha*gamma*B, c=alpha*beta*D. The three gcds are pairwise coprime; A,B,D are pairwise coprime positive integers. Since both M,N belong to all pair semigroups, M=G*m,N=G*n. Thus C=G*m+1, h=G*(m-n)+1, and n<m<2*n.

For each of alpha,beta,gamma choose unique residues x0,y0,z0 respectively in [0,alpha-1], [0,beta-1], [0,gamma-1] such that a*x0=C mod alpha, b*y0=C mod beta, c*z0=C mod gamma. These exist since gcd(a,alpha)=gcd(b,beta)=gcd(c,gamma)=1. Set R=a*x0+b*y0+c*z0. Every representation of C has these residue classes for its three coefficients, so C belongs to <a,b,c> iff (C-R)/G belongs to <A,B,D>. As C is a gap, the ordinary two-generator Frobenius bound (also valid with a generator 1, with bound -1) gives

    C <= G*min(AB+D, AD+B, BD+A) - (a+b+c)
    m < min(AB+D, AD+B, BD+A).

Here R<=G*(A+B+D)-(a+b+c); the normalized quotient must be at most min(AB-A-B,AD-A-D,BD-B-D).

**No common outside target.** Neither M nor N can be divisible by all three of a,b,c. If all divide N, then ABD divides n. When at least two of A,B,D exceed 1, min(AB+D,AD+B,BD+A)<=ABD (if exactly two exceed 1, use A+B<=AB after relabeling). This contradicts m>n>=ABD. Otherwise relabel B=D=1; then n>=A and m<A+1, impossible.

If all divide M, ABD divides m, giving the same contradiction when two normalized values exceed 1. Otherwise B=D=1 and m=A, with A>=3 because n<m<2n. The normalized semigroup contains 1, so the gap C requires R>C. As R is congruent C modulo G, R>=C+G=G*(A+1)+1; combined with the upper bound on R this gives a+b+c<=G-1. In particular A<alpha and a,b,c<G. Write t=m-n>=1, h=Gt+1>G. Since gcd(h,G)=1 and m,n<h, h divides neither M nor N. If h divides C-b, multiply that congruence by t*beta and use Gt=-1 modulo h: then h divides beta*n-1. But 0<beta*n-1<alpha*beta<=G<h since n>=2 and n<A<alpha. Likewise h cannot divide C-c. Finally, if h divides C-a, write j=(C-a)/h. We have 0<j<A<G and, modulo G, j=1-a. As 1<a<G, this forces j=G+1-a>=b+c+2>=2*alpha+2>A, contradiction. Thus h divides no numerator, violating regularity.

Consequently, after relabeling, two weights a,b divide one outside target X, while c divides the other target Y, where {X,Y}={M,N}. Write g=gcd(a,b), L=lcm(a,b), X=l*L, Y=k*g*c. Here k,l are positive integers: g divides Y because Y is represented by (a,b), c divides Y, and gcd(g,c)=1. In the normalized notation X/G=l*AB and Y/G=k*D. If k,l>=2 then m>=max(2AB,2D)>=AB+D, contradicting the gap bound. Thus at least one of k,l is 1. This is a purely arithmetic reduction, not a census.

## 2. A graded-monoid two-shift smoothing theorem
Let S be a finitely generated additive submonoid of an abelian group with an integer-valued additive degree. Assume S has only its identity in degree zero, all generators have positive degrees, every degree fiber is finite, the minimum positive degree e is at least 2, and the gcd of generator degrees is 1. Write s_n=|S_n|, f(t)=sum_{0<=n<=t}s_n (zero at negative t), H(q)=sum s_n q^n. Suppose H has eventually constant coefficients and H(q^{-1})=-q^{-F}H(q) as a rational function. If D,E are positive integers at least the largest generator degree and D+E>F, then

    Q(q) = (1-q^D)(1-q^E) H(q)/(1-q)

is a nonnegative reciprocal polynomial.

**Proof.** Eventual constancy makes (1-q)H a polynomial, so Q=[D]_q[E]_q(1-q)H is polynomial. Reciprocity yields degree D+E+F-1, since its constant term is 1. It is enough to check t up to half this degree; then t<D+E. The coefficient is f(t)-f(t-D)-f(t-E). If either shifted argument is negative it is nonnegative by monotonicity.

Otherwise put x=min(t-D,t-E), y=max(t-D,t-E), A_0=S_{<=x}, B_0=S_{<=y}. We have x+y<=t, t-y>=e, and t at least the largest generator degree. If A_0 consists of zero alone, choose b_max of greatest degree in B_0 and an element u of degree e. Then B_0 together with b_max+u lies in S_{<=t}, so f(t)>=f(x)+f(y).

If A_0 is nontrivial, choose a_max of greatest degree in A_0. The sets A_0 and a_max+B_0 lie in S_{<=t}, and their intersection is exactly a_max, since every nonidentity element of B_0 has positive degree. Hence f(t)>=f(x)+f(y)-1. Suppose equality holds. Then

    S_{<=t}=A_0 union (a_max+B_0).

Every indecomposable generator lies in A_0: otherwise it belongs to a_max+B_0 with both summands nonidentity (all generators have degree <=t). Such indecomposables generate S by induction on degree, so their degrees have gcd 1. Let u be an element of minimum positive degree e; it belongs to B_0. For a in A_0, a+u belongs to S_{<=t}. If a+u is outside A_0, write a+u=a_max+b with b nonidentity. Then deg(a)+e>=deg(a_max)+e, so deg(a)=deg(a_max). Starting at any a in A_0, repeatedly add u until leaving A_0 (finite by positive degree); the last element inside has degree deg(a_max). Thus every degree in A_0 is congruent to deg(a_max) modulo e. The identity belongs to A_0, so all these degrees, including those of every indecomposable generator, are multiples of e. This contradicts gcd 1 and e>=2. Equality is impossible. Therefore f(t)>=f(x)+f(y), proving the claim. This argument works with torsion in the ambient abelian group; no numerical-semigroup symmetry assumption beyond the displayed reciprocity is needed. QED.

## 3. Complete positivity whenever h divides an internal numerator
Under Section 1's hypotheses, suppose h divides C-u for at least one u in {a,b,c}. Let D,E be the two remaining internal numerator labels. Retain the split targets X=lL, Y=kgc of Section 1.

Construct the graded monoid S inside Z times Z/(kg) generated by (a,0),(b,0),(c,1), with degree the first coordinate. Its only degree-zero element is zero and its generator degrees have gcd 1 and minimum at least 2. Each element has a unique normal form

    i*(a,0)+j*(b,0)+z*(c,1),
    0<=i<b/g, j>=0, 0<=z<kg.

Existence follows by reducing z by kg, replacing kg*c=Y by an (a,b)-representation, then reducing i modulo b/g, replacing (b/g)*a by (a/g)*b. Uniqueness follows first from the torsion coordinate z, then the ordinary coprime a/g,b/g normal form. Its Hilbert series is

    H(q)=(1-q^L)(1-q^Y)/((1-q^a)(1-q^b)(1-q^c)).

For sufficiently large n there are exactly k possible z in the canonical range with n-z*c divisible by g, since gcd(c,g)=1. Each gives a nonnegative (a,b)-representation once n is large by the two-generator Frobenius bound. Thus the coefficients are eventually k. Its reciprocal exponent is F=L+Y-a-b-c, with sign minus. Both D,E>C/2 exceed all generator degrees, and

    D+E-F = 2C-L-Y+u >= 2C-X-Y+u = 1+h+u > 0.

The smoothing theorem applies. Finally the original P factors exactly as

    P = (1+q^L+...+q^((l-1)L)) *
        (1+q^h+...+q^(C-u-h)) *
        Q(q).

The second geometric factor is valid because h divides C-u. All three factors are coefficientwise nonnegative. This proves an infinite subclass, including genuine minimal triples and cases where Y/g is a multiple of c but c does not belong to <a/g,b/g>. It does not rely on any diagnostic bound. In fact the monoid argument does not require the separate k=1 or l=1 reduction.

## 4. Exact finite diagnostic and remaining frontier
[Replay source](../sims/one_unit_triples_agent16.cpp) enumerates h and each sorted triple of nonunit divisors of M=C-1 or N=C-h, subject to strict weights, pair semigroup membership of both M,N, gcd 1, absence of C from the triple semigroup, and exact cyclotomic regularity. At C<=1000 it finds 14,175,257 pair-eligible triples, 44,262 with C a gap, and 3,631 regular minimal triples (counting the distinguished outside h and sorted triple). All 3,631 are coefficientwise nonnegative by exact integer series to the reciprocal midpoint. None has a common outside target for all three weights. Of these, 3,292 have h dividing an internal numerator and so are covered by Section 3; 339 lack this divisibility. The latter are still open analytically, as are general minimal deficient pairs and zero-unit five-weight systems. The bounded check is not a proof of those classes.
