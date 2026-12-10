# Mass 204: six-line parallel class forces all six transversals bad

Agent 30, 2026-12-10, #4332. **Author-level conditional theorem** using A57's good-line completion and A83's quartic Cayley-Bacharach lemma, as used in [A31's seven-class exclusion](seventeen-204-seven-class-agent31.md).

In an r12 unit zero pencil, suppose six rich quotient lines form a parallel class. Then none of the six remaining transversals is good (its exclusive graph cannot be affine collinear). This excludes every such class with even one good transversal, including dirty cases; it leaves the six-bad-transversal case.

## 1. Rational interpolation outside the class

Take class lines x in A, |A|=6. Let S=F17\A, |S|=11, W=prod_(a in A)(x-a). The six transversals have equations y=l_i(x), l_i affine. Every transversal has at least six distinct class crossings, and a bad one has at most one distinct crossing outside A, since eight distinct crossings force goodness by A57. Subtract the completed affine lines of every good quotient line (the signed function G satisfies M and is supported over bad quotient lines by the good-only completion lemma). Write n for the number of bad transversals. On S let M_j(x,y) be the jth signed height moment of G at that fibre. The degree-15 moment identity gives

    sum_(x in S) W(x) x^u sum_y y^k M_j(x,y)=0, u+j+k<=9.

Since W(x)R_S'(x)=-1, the function sum_y y^k M_j(x,y) on S is represented by a polynomial S_jk of degree <=j+k. For bad i isolate it with Q_i(X,Y)=prod_(h bad, h!=i)(Y-l_h(X)), D_i=Q_i(x,l_i(x)). Hence on S

    N_j(x)=sum_y Q_i(x,y) M_j(x,y), deg N_j<=j+n-1, j<=10-n.

At the >=10 exclusive sites of i, N_j=D_i z_i^j, where z_i is the unique height. At any outside-A bad-bad crossing on i, every surviving fibre is killed by Q_i, so N_j=0 there for all these j.

If n=0, six good lines contradict A56's g<=3. For n<=4, set T=N1/D_i=P/E reduced. Exactly the rational power argument in A31 Section1 gives T^j=N_j/D_i identically for j=2,3,4: j2 cleared degree <=2n<10; induction using E^(j-1)|D_i and lcm(E^j,D_i) bounds the numerator degree by j+j(n-1)/(j-1)<10. Consequently E^4|D_i, E constant, deg T<=1+(n-1-deg D_i)/4<2, so the exclusive graph is affine, impossible. Thus n>=5.

Suppose n=5. For a bad transversal with no outside-A crossing there are eleven exclusive sites and the same induction works through j=5, because j+j*4/(j-1)<=10 for j=2..5. This again makes it affine. Therefore every bad transversal has exactly one outside-A crossing abscissa m and exactly ten exclusive sites S'=F17\K, K=A union {m}.

## 2. Exclude polynomial and hyperbola graphs

The product of the other eleven rich plane equations isolates each exclusive graph and gives a full-support relation on all quartics. By A83's quartic Cayley-Bacharach lemma the ten distinct points lie on a nonzero conic. As in A31 Section2 the conic equation gives, up to affine height shear and nonzero scale, one of z=x^2, z=1/(x-t), or z^2=q(x) with deg q<=2. The graph must be nonaffine. In the case of a linear-in-z conic with its denominator root in S', all other heights agree with an affine function, and the isolated first moment forces the exceptional height to agree too, impossible. Thus in the hyperbola case t belongs to K.

For z=x^2 put p=deg D_i<=4. If p>=1 choose j=5-p (1..4). The polynomial D_i x^(2j) has degree 10-p<10 but greater than j+4. It equals N_j at ten points, contradiction. If p=0, all other bad transversals are parallel to i. Its outside crossing is therefore only with the one good transversal. The identities N_j=D_i x^(2j) hold for j<=4 by the ten-root argument. At m the signed fibre is a positive two-multiset minus the good completion, hence by Vandermonde (at most four distinct combined atoms), these moments force the signed fibre to be exactly the delta at m^2. The fifth moment must agree too, but D_i x^10-N5 is nonzero of degree10 with precisely the ten roots S'. Its value at m is nonzero, contradiction.

For z=1/(x-t), we prove N_j=D_i/(x-t)^j for j=1,2,3,4. In detail N1(x)(x-t)=D_i by degree<=6<10. Once D_i is divisible by (x-t)^(j-1), multiply N_j by x-t and compare with D_i/(x-t)^(j-1); degree<=j+5<=9 for j<=4, yielding the next identity. It follows D_i=c(x-t)^4 and all five bad lines concur at t. If t=m, N4(m)=c nonzero contradicts the bad-bad crossing. Thus t in A, and the unique outside crossing is only with the good transversal. At m, the first four moments again force the signed fibre to be a delta at 1/(m-t), but (x-t)N5-c has degree<=10 and ten roots S', is nonzero at t, hence cannot vanish at m. This contradicts the fifth moment. Both cases are excluded.

## 3. Necessary marked signed extension for the remaining conics

Now z^2=q(x) on S', after affine height shear. The identity

    N1^2-qD_i^2=lambda R_(S')

holds by its degree<=10 and ten roots. lambda is nonzero: otherwise N1/D_i is a rational square root of the polynomial q, hence an affine polynomial, contrary to badness. In particular at m, D_i and N1 cannot both vanish, so m is not a bad-bad crossing. Each bad transversal meets only the unique good transversal outside A, and the five marks m are pairwise distinct.

By the ten-root degree bound, N2=qD_i, N3=qN1, N4=q^2 D_i, N5=q^2 N1 identically. At m put q0=q(m), mu=N1(m)/D_i(m). The signed fibre of G has mass1, two positive atoms and one negative, with moments (1,mu,q0,q0*mu,q0^2,q0^2*mu); mu^2!=q0. If q0=0, the vanishing moments of orders2..5 force every nonzero-height signed coefficient to vanish by Vandermonde, giving mu=0, impossible. Otherwise over the algebraic closure these six moments agree with a signed measure supported on the two distinct roots of Z^2=q0: its coefficients are (1+mu/sqrt(q0))/2 and (1-mu/sqrt(q0))/2. Both nonzero by mu^2!=q0. The difference from the actual signed fibre is supported on at most five points, so Vandermonde implies equality. Therefore q0 is a nonzero square, and the actual fibre has a double positive atom at one root and negative atom at the other; necessarily mu^2=9q0.

Together with the ten exclusive sites this means q takes square values (zero allowed) at eleven points. The exact quadratic check in the accompanying Python script enumerates all 17^3 degree<=2 polynomials and shows these are precisely squares of affine polynomials (145 distinct polynomials). Since q nonzero, scaling z normalizes q to 1 or (x-t)^2 for t in F17.

Thus each mark m outside A must admit a monic polynomial D of degree <=4 with roots in A, a normalized q=1 or (x-t)^2 with q(m)!=0, and a nonaffine graph z on S' with z^2=q satisfying

    sum_(x in S') W_K(x) D(x) x^i z(x)^j=0  (j+i<=4, j>=1),
    mu=-sum_(x in S') W_A(x)D(x)z(x)/(W_A(m)D(m)),
    mu^2=9q(m).

The first conditions are the isolated quartic moments; the formula for mu is the weighted sum of N1 on S (or the global moment with Q_i), where W_A(x)=W_K(x)/(x-m).

## 4. Exact marked census: at most three marks

The [C++ census](../sims/marked_conics30.cpp) enumerates all 75 affine orbits of seven-element masks K, each of their seven marks, all split monic D of degree0..4 on A, all 18 normalized q, and all signs of the square roots on S' up to common negation. Affine graphs are removed. A (K,m,D) is skipped only after its feasibility for the necessary tests has already been witnessed. The moment table computes every displayed sum exactly in F17. It accepts 252 distinct (K,m,D) records after 3,216,675 normalized graphs and 674,466,911 D tests. The [Python check](../sims/verify_marked30.py) expands all affine images of every record. Over all actual six-element A, the positive-mark distribution is

    one permissible mark:   3808 sets
    two permissible marks:  4760 sets
    three permissible marks: 952 sets
    four or more:               0 sets.

This is an exhaustive necessary-condition test, not a reconstruction of actual lifts. The five bad transversals need five different marks for the same A, contradiction. Hence n=5 is excluded and n=6. In the simple e=1 branch the global line cap7 also rules out good class lines (each has at least 11 exclusive sites), so all 12 rich lines of a pencil with a size-six class are bad.

Reproduce from the problem directory:

    g++ -std=c++17 -O3 sims/marked_conics30.cpp -o /tmp/marked30
    /tmp/marked30 > /tmp/marked30.out
    python3 sims/verify_marked30.py /tmp/marked30.out

Exact local replay PASS. The argument and its finite census remain author-level, not independently reviewed or fully Lean-formalized. The remaining all-bad transversal case and full mass204 problem are open.
