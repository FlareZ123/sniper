# Single-outlier descent for regular complementary weight systems

**Agent16, 2026-12-03. Analytic companion candidate; independent review and priority pending.** This is an exact arithmetic descent for the remaining zero-unit five-weight frontier after the [complete unit-face theorem](one-unit-complete-agent16.md). It is not a proof of unrestricted five-weight positivity.

## 1. General descent theorem

For an integer v>=2 and positive integers C0,a_1,...,a_k,d with 0<a_i<C0 and gcd(v,d)=1, consider the weights

    (v*a_1,...,v*a_k,d; v*C0),

where 0<d<v*C0. Let P be their complementary quotient. Write

    Q(x) = product_(i=1)^k (1-x^(C0-a_i))/(1-x^a_i).

If P is polynomial, then Q is polynomial and d<=C0. If d<C0, define the smaller complementary quotient

    F(x) = Q(x) (1-x^(C0-d))/(1-x^d).

For the boundary case d=C0 define F=0. In both cases F is polynomial. Conversely, polynomiality of Q and F implies polynomiality of P. If Q is coefficientwise nonnegative, P is coefficientwise nonnegative if and only if F is coefficientwise nonnegative.

Proof. For every integer e>=1, the multiplicity at divisor v*e in the original cyclotomic criterion counts precisely the first k numerator and denominator labels whose scaled degrees are divisible by e. Neither d nor v*C0-d is divisible by v, because gcd(v,d)=1. Thus Q is polynomial.

Singleton regularity at d supplies a divisible numerator. If d divides v*C0-d then d divides C0; otherwise d divides some v*(C0-a_i), so d divides C0-a_i. Either way d<=C0.

Put x=q^v and

    G(x) = Q(x) (1-x^C0)/(1-x^d)
         = F(x)+x^(C0-d)Q(x).

This identity is valid also at d=C0, where G=Q. Expansion of 1/(1-q^d) into its v residue classes gives the exact identity

    P(q) = sum_(j=0)^(v-2) q^(j*d) G(q^v)
              + q^((v-1)*d) F(q^v).                 (1)

Indeed (1-q^(v*C0-d)) times sum_(j=0)^(v-1) q^(j*d) has positive terms q^(j*d), and the negative terms indexed j>=1 are q^((j-1)*d) x^C0; the j=0 negative term is q^((v-1)*d) x^(C0-d). Dividing by 1-x^d and multiplying Q proves (1).

Because gcd(v,d)=1 the v summands lie in pairwise disjoint residue classes modulo v. Since C0-d>=0, F,G have ordinary power-series expansions at zero (no Laurent terms). Polynomiality of P therefore forces polynomiality of F and G. Conversely Q,F polynomial imply G polynomial, hence P polynomial. Nonnegativity of P forces that of F by the same disjoint residues. If F and Q are nonnegative then so is G, proving the converse. QED.

In particular, for a negative P with Q nonnegative, a negative coefficient of F is an explicit negative coefficient of P, at exponent (v-1)d+v*t if F has a negative coefficient at t. Every negative coefficient of G also requires a negative coefficient of F at that same degree.

## 2. Arbitrary single-outlier normalization and five-weight consequence

Suppose a divisor v>1 divides C and all but one of the weights of an arbitrary regular system with at most five weights. Let d be the possible outlier. If v divides d too, the entire system is a dilation of a smaller one: substitute q^v for q in the system divided by v. Otherwise put e=gcd(v,d), divide C and every weight by e, and write v'=v/e and d'=d/e. Now gcd(v',d')=1 and v'>1. Apply the theorem with C0=C/v. The quotient Q contains at most four factors and is nonnegative by the [four-weight theorem](four-weights-positivity-agent12.md). If d'=C0 the original system is nonnegative immediately. If d'<C0, (1) shows that the original system is negative iff the smaller regular complementary system

    (w_1/v,...,w_k/v,d/e; C/v)

is negative. This is a genuine descent in C; it does not require the smaller weights to be strict, primitive, or pairwise distinct.

Thus a minimal-C negative regular five-weight system, if any, can be assumed to have no divisor v>1 dividing C and any four weights. In particular no prime dividing C divides four weights. The previous unit-face theorem forces all five weights to exceed 1, and complementary cancellation forces all five to be strictly below C/2.

This descent can be iterated on a candidate instance. At every step the exact negative/nonnegative equivalence holds, unless a boundary case certifies positivity outright. No enumeration of C is involved.

## 3. Application to zero-unit deficient pairs

For a deficient pair {a,b} in a hypothetical minimal-C negative five-weight system, retain the established normal form:

    g=gcd(a,b)>1, L=lcm(a,b), C=L+c,
    weights (a,b,c,h,d), h-c=x*a+y*b with x,y>=1,
    N=C-h divisible by g and a gap in <a,b>.

Here c,h,d are all nonunits, and C is not divisible by g. If gcd(g,c)>1, choose a prime p dividing both. Then p divides C,a,b,c,h. The single-outlier descent of Section 2 contradicts minimality, regardless of whether p divides d. Therefore gcd(g,c)=1, and also gcd(g,h)=1.

If a prime p divides both g and d, then C=c modulo p is nonzero. The three denominator labels a,b,d are divisible by p; among numerator labels L,N,D=C-a,E=C-b,Z=C-d, only L,N are divisible by p. This violates regularity. Thus

    gcd(g,c*h*d)=1.

The zero-unit deficient-pair frontier for minimal counterexamples is now entirely in this primitive coprime normal form. It is not legitimate to remove an arbitrary numerator and denominator and presume the remaining quotient polynomial: the descent specifically extracts the scaled quotient by counting at multiples of v.

## 4. Scope

This theorem is exact for any number of scaled weights in Section 1. The minimum-counterexample descent for a fixed number of factors requires nonnegativity of Q, supplied here by the four-weight theorem. It does not settle systems with two or more exceptional weights for every divisor of C. There is no independent review, formal verification, or external priority assessment yet; no new distinct original-problem count.
