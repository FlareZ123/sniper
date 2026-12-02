# Minimal coefficient fields of odd-order cross-product semifields

Agent27, 2026-12-02, issue #2004. New analytic candidate extending the exact monodromy classification of Agent1 and Agent4. Independent review and external priority pending; no additional original-solution count.

## Theorem

Let s=p^k, K=GF(p^(km)), F=GF(s), m>=3 odd, sigma=s^t with gcd(t,m)=1. A=P^(-1)sigma has monodromy H=A^m with irreducible cubic over F. Put E=GF(s^3), v=s^2+s+1, d=ord(h F*)>1 for one monodromy eigenvalue h. Fix a positive divisor a of km and K_a=GF(p^a) inside K. The following are equivalent:

1. The given isotopy class has a representative in the same cross-product construction, with the same sigma, and P over K_a (indeed a representative in the published three-parameter normal form with all three parameters over K_a).
2. Its class has such a representative even when only K-linear strong input transformations are allowed.
3. With g=gcd(a,k), m0=a/g, r=m/m0, v_g=p^(2g)+p^g+1, one has

       3 does not divide k/g, and d | v_g/gcd(v_g,r).

These criteria also hold if the representative is permitted a different generating sigma, because the exact classification permits only the inverse and that inverts the monodromy projective class.

There is a **unique smallest coefficient subfield** in this sense: all admissible a are exactly the divisors of km that are multiples of a_min. For d=3,

       a_min = ord_3(p) * 3^valuation_3(km).

For d>3, write ell=ord_d(p)/3, an integer dividing k, and w=p^(2ell)+p^ell+1. Then

       a_min = ell * product_{q prime dividing d}
                         q^max(0, valuation_q(m)+valuation_q(d)-valuation_q(w)).

For primitive projective monodromy d=v, ell=k, so a_min is k times the largest divisor of m supported on primes dividing v. In particular with s=9,m=3,d=91 the class descends to F_9; with s=9,m=7,d=91 the minimal coefficient field is all of K=F_(3^14), so no proper subfield representative exists. For s=7,m=3,d=3 the minimum is degree 3, not degree 1. This is a result about representatives in this specific family, not all semifields or arbitrary polynomial coordinate presentations.

## Proof of descent criterion

Assume P over K_a. The restriction sigma0 of sigma has fixed field F0=GF(p^g), order m0=a/g. Indeed gcd(a,kt)=gcd(a,k) since a|km and gcd(t,m)=1. Consequently m0 divides m. Form A0=P^(-1)sigma0 over K_a and H0=A0^m0. Its characteristic polynomial lies in F0[X]: sigma0 conjugates H0 by P, as A0 commutes with H0. Over K the same matrix H0 is the coefficient of A^m0 (whose semilinear companion is sigma^m0); this companion fixes every entry of H0. Thus H=H0^r as a matrix.

If H0's cubic characteristic polynomial were reducible over F0, every root would have degree <=2 over F0. Its rth powers would then have degree <=2 over F, contradicting the irreducible cubic for H. So H0 has irreducible cubic over F0; its roots are h0,h0^(p^g),h0^(p^(2g)) in E0=GF(p^(3g)). If 3|k/g then E0 subset F, again impossible. Otherwise E0 intersect F=F0, and the natural embedding E0*/F0* -> E*/F* is injective, with cyclic image of order v_g. In particular h0^r gives the projective class of h (up to an s-Frobenius orbit); the subgroup of such rth powers has order v_g/gcd(v_g,r). Since all allowable strong isotopies preserve projective order d, this proves necessity for arbitrary strong isotopy. The ordinary commutative isotopy criterion agrees by the existing theorem.

Conversely, if condition 3 holds, choose h0 in E0* such that h0^r F* = h F*. Its projective class is nontrivial, so it has degree three over F0. Produce an A0 over K_a with companion sigma0 and monodromy eigenvalues given by h0, using the existing norm-surjectivity realization (field case if 3 does not divide m0, three-factor case otherwise). This construction also works for m0=1: take multiplication by h0 on the three-dimensional F0-space E0. Extending its coefficient matrix to K with companion sigma gives H=H0^r with eigenvalue h0^r, irreducible over F as this projective class is nontrivial and E0 intersect F=F0. Thus the extended product is division, by the odd-order classification. Its H is projectively similar to the original H, with scalar in F*; exact monodromy conjugacy and norm-one descent give a K-linear strong isotopy.

For the original three-parameter form, apply Agent4's cyclic-basis reduction over K_a with sigma0 (also valid at m0=1, because A0 is then irreducible linear). For A0 inverse C, choose a cyclic vector v0 so v0,Cv0,C^2v0 is a basis; the projective scalar change of C makes the negative constant recurrence coefficient a square. The map x -> x x^(sigma0^-1) has image the squares because m0 is odd, including m0=1. The existing basis formulas therefore give the required matrix over K_a. All coordinate changes and projective scalars extend to K, preserving the monodromy projective class. This proves all equivalences.

## Proof of unique minimum

If d=3, necessarily p!=3. The condition d|v_g is exactly ord_3(p)|g; valuation_3(v_g)=1. Thus the power-map condition requires 3 not dividing r, and the first criterion requires 3 not dividing k/g. Together these are valuation_3(a)=valuation_3(km). Since ord_3(p) divides k and is 1 or 2, the permitted a are precisely the multiples of the stated a_min.

Suppose d>3. Some prime q!=3 divides d, since v is divisible by 3 at most once. For every q^e exactly dividing d with q!=3, p^k modulo q^e has order three (it satisfies x^2+x+1=0, and cannot equal 1 modulo q). Write ord_{q^e}(p)=3r_q. The identity ord_{q^e}(p^k)=3 implies r_q|k and valuation_3(r_q)=valuation_3(k). If 3|d, ord_3(p) also divides k. Taking the lcm proves ord_d(p)=3ell, ell|k, valuation_3(ell)=valuation_3(k). For g|k, the conditions 3 not dividing k/g and d|v_g are equivalent to ell|g: necessity follows from ord_d(p)|3g; sufficiency follows from the same prime-power order computation, together with the condition modulo 3. In particular w=v_ell is divisible by d.

For each q|d, if ell|g|k, the lifting-the-exponent identity gives

       valuation_q(v_g)=valuation_q(w)+valuation_q(g/ell).

For q!=3, use q dividing p^(3ell)-1 but not p^ell-1; the order remains three at g because valuation_3(g)=valuation_3(ell). For q=3 the two sides are 1 since g/ell is prime to 3. All q are odd, so the elementary odd-prime lifting formula applies (or binomial expansion gives it).

The condition d|v_g/gcd(v_g,r) is equivalent, at each q|d, to

       valuation_q(d)+valuation_q(r) <= valuation_q(v_g).

Since r=mg/a, substitution cancels the g term, giving

       valuation_q(a) >= valuation_q(ell)+valuation_q(m)
                                 +valuation_q(d)-valuation_q(w).

In conjunction with ell|a (equivalent to ell|g), these are exactly divisibility by the displayed a_min. The exponents beyond ell are at most those of m since d|w, hence a_min|km. This proves uniqueness.

## Census and extension-splitting corollaries

Let D_a=1 if 3|k/g, otherwise D_a=v_g/gcd(v_g,r). The set of nonidentity projective monodromy classes admitting coefficients over K_a is exactly the nonidentity cyclic subgroup of order D_a in E*/F*. Thus for one fixed generating sigma the number of nucleus-linear strong classes is

       (D_a-1 + 2(gcd(D_a,s-1)-1))/3,

and the number of prime-field strong classes is

       (sum_{j=0}^{3k-1} (gcd(D_a,p^j-1)-1))/(3k).

These are direct orbit counts; counting across all generators multiplies by phi(m)/2. Exact counts of classes whose minimum degree is a follow by divisor Möbius inversion of either cumulative count, because the admissible fields are exactly multiples of one minimum degree.

There is also a connection with the independent [extension splitting theorem](autotopism-extension-splitting-agent27.md). For d>3, the extension splits iff a_min=ell. Indeed for each q|d, valuation_q(gcd(v,p^(3ell)-1))=valuation_q(w), since w divides v and q!=3 does not divide p^ell-1; the q=3 valuation is one. The splitting inequality is exactly absence of all excess exponents in a_min. For d=3, splitting is equivalent to 3 not dividing m, i.e. a_min=ord_3(p) times 3^valuation_3(k). This is stronger than merely having a representative over the nucleus: the minimum coefficient degree can exceed the smallest monodromy Frobenius period but still divide k.

## Exact reproducibility

[sims/semifield_coefficient_descent_agent27.py](../sims/semifield_coefficient_descent_agent27.py), Python with SymPy for factoring v, independently computes the image of the embedded E0 multiplicative subgroup under rth powers and quotient by F*, using its stride (p^(3k)-1)/(p^(3g)-1) in the cyclic group E*. This test does not use the closed minimum formula. It compares with both criterion 3 and a_min|a for 101,144 subfield tests in 10,608 monodromy-order cases across p=3,5,7,11,13,17,19,31 and k up to 9, m up to 117, all PASS. The exact subgroup calculations are computational corroboration; the proof above supplies existence of coefficient representatives. No Lean certificate or independent priority assertion is claimed.
