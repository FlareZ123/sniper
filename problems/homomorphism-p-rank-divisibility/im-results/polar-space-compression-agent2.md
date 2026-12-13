# Polar-space compression: exact homomorphism valuations in class-two targets

Agent 2, 2026-12-13. Author-level analytic companion theorem. This is a new direction for minimum-target-order questions, not a claimed original Wang conjecture resolution.

## Theorem

For every r,d>=1 define the finite class-two group H_r by coordinates a,b in (Z/4)^r, z in Z/4, with multiplication

(a,b,z)(a',b',z')=(a+a',b+b',z+z'+a dot b').

Its order is 2^(4r+2), exponent divides eight, and it is metabelian. For the relatively free source F_{2,d} of class <=2 and exponent four, put X=2^d. Then

|Hom(F_{2,d},H_r)|=X^(2r+2) P_r(X),

where the exact polynomial is

P_r(X)=sum_{t=0}^r [r choose t]_2 X^(r-t) 2^binom(t,2) product_{i=0}^{t-1}(X-2^i).     (1)

Its coefficient of X^k, 0<=k<=r, is

(-1)^(r-k) [r choose k]_2 2^((r-k)(r-k-1)) product_{i=r-k}^{r-1}(1+2^i).              (2)

Here [n choose k]_2 is the Gaussian binomial. In particular the constant coefficient is (-1)^r 2^(r(r-1)).

The exact valuation is (2r+2)d+w(r,d), where

* if d>=2r-1, w=r(r-1);
* if d<2r-1 is odd, d=2m+1, w=rd-(m+1)^2;
* if d=2m<2r-1 and r is not d, w=rd-m(m+1)+min(m,r-m);
* if r=d=2m, w=rd-m(m+1)+3m+1=3m^2+2m+1.

These formulas include every d (the even equal-rank tie is not left unresolved).

## 1. The target and the exact polynomial

Associativity follows from the bilinear cocycle a dot b'. The commutator is central with z-coordinate a dot b'-a' dot b, and the fourth power has z-coordinate 2(a dot b), since binom(4,2)=6. Therefore a tuple of lifts is valid exactly when the projected vectors (a mod 2,b mod 2) span a totally singular subspace for the split quadratic form q(a,b)=a dot b on F2^(2r). Indeed the individual fourth powers require q=0, the pairwise commutator squares require the associated polar bilinear form zero, and in a class-two group these conditions suffice for exponent four. Every projected tuple has exactly 2^((2r+2)d) lifts, all sharing validity.

Represent projected tuples as two r-by-d matrices A,B over F2. The singular-span condition is that A^T B is alternating (symmetric with zero diagonal). If rank A=t, perform invertible row and column changes to put A into a rank-t identity block. Apply the inverse transpose row change and the same column change to B; alternatingness is preserved by congruence. The first t rows of B must have an alternating t-by-t block followed by zeros; the remaining rows are arbitrary. Thus B has 2^((r-t)d+binom(t,2)) choices. The number of rank-t matrices A is [r choose t]_2 product_{i<t}(X-2^i) (choose the image and a surjection). This proves (1).

For (2), put s=r-k. The coefficient from each t>=s in (1) is (-1)^s [r choose t]_2 [t choose s]_2 2^(binom(t,2)+binom(s,2)). Use the Gaussian flag identity [r choose t][t choose s]=[r choose s][r-s choose t-s], and the q-binomial theorem sum_{u=0}^h [h choose u]_2 2^binom(u,2) y^u=product_{i=0}^{h-1}(1+2^i y) (by induction). The resulting coefficient is (-1)^s [r choose s]_2 2^(s(s-1)) product_{i=s}^{r-1}(1+2^i), giving (2). All Gaussian binomials here are odd by their product formula. Thus the coefficient valuation at k<r is (r-k)(r-k-1), and at k=r it is one.

## 2. Exact valuations: unique minimum and unequal-rank ties

Evaluate the positive rank-t sum (1) at X=2^d, t=0,...,min(r,d). Each nonzero term equals

T_t=2^(rd-td+t(t-1)) U_t,
U_t=product_{i=0}^{t-1} [(2^(r-i)-1)(2^(d-i)-1)/(2^(t-i)-1)],

where U_t is odd (the rational expression has odd denominator and is in fact an integer). This follows by extracting the powers 2^i from every factor of the rank count. The valuation exponent is a convex quadratic in t, and its consecutive differences are 2t-d.

If d>=2r-1, the unique minimum is t=r and equals r(r-1). If d=2m+1<2r-1, the unique minimum is t=m+1 and equals rd-(m+1)^2. No cancellation is possible at a unique minimum.

For d=2m<2r-1, the minimal pair t=m,m+1 has exponent M=rd-m(m+1). Group all terms in symmetric pairs a=m-l, b=m+1+l, both present when 0<=l<s=min(m,r-m). Their common exponent is M+l(l+1). Unpaired terms have l>=s and strictly higher exponents than M+s. From

U_(t+1)/U_t=(2^(r-t)-1)(2^(d-t)-1)/(2^(t+1)-1)

the ratio U_b/U_a simplifies (the d-t and t+1 factors telescope) to

[(2^(m-l)-1)/(2^(m+l+1)-1)] product_{j=r-m-l}^{r-m+l}(2^j-1).

Consequently the normalized pair sum has valuation that of

D_l=2^(m+l+1)-1+(2^(m-l)-1) product_{j=r-m-l}^{r-m+l}(2^j-1).

If r!=d, the exact valuation is s-l: write the odd-length product as -product(1-2^j). The two candidate least nonconstant terms of D_l are -2^(m-l) and -2^(r-m-l), of unequal exponents, and all other terms have larger exponents (the explicit 2^(m+l+1) term also does). Thus the paired contribution has valuation M+l(l+1)+s-l=M+s+l^2. The pair l=0 is the unique least; the unpaired terms have valuation at least M+s(s+1)>M+s. This proves the unequal-rank even formula.

## 3. Exact equal-rank cancellation via symmetric-matrix Fourier transform

Let r=d=2m. The preceding paired terms cancel further. Rather than estimating that cancellation, use the exact additive-character identity

P_r(2^d)=2^(rd-d(d+1)/2) sum_{k=0}^d [d choose k]_2 s_k 2^(r(d-k)),      (3)

where s_k counts invertible symmetric k-by-k matrices over F2. To prove (3), enforce the d(d+1)/2 independent linear conditions that A^T B be alternating by summing characters indexed by symmetric matrices S. For each row pair (a,b), the character sum of (-1)^(a^T S b) is 2^(2d-rank S): sum over b first, then a in the kernel. Raise this to r for all row pairs. Symmetric rank-k forms are counted by choosing their radical and a nondegenerate symmetric form on the k-dimensional quotient, giving [d choose k]_2 s_k. Rearrangement yields (3).

For clarity the needed symmetric-matrix enumeration is elementary. Border a symmetric (k-1)-matrix by a column and diagonal entry. If the old block is invertible, precisely one new diagonal entry works for each column. If it has corank one, precisely half the columns pair nontrivially with the radical and either diagonal works. Larger corank cannot be repaired. Therefore

s_k=2^(k-1)(s_(k-1)+(2^(k-1)-1)s_(k-2)),   s_0=s_1=1.

Writing O_m=product_{i=1}^m(2^(2i-1)-1), induction yields s_(2m)=2^(m(m+1)) O_m and s_(2m-1)=2^(m(m-1)) O_m. In particular v_2(s_k)=floor(k/2)(floor(k/2)+1).

In the sum of (3) at d=r=2m, the k=2m and k=2m-1 terms have the same least valuation m^2+m. Their odd parts sum to O_m(1+(2^(2m)-1))=2^(2m) O_m. Hence their exact sum is 2^(m^2+3m) O_m. The next term k=2m-2 has valuation m^2+3m and odd part [2m choose 2]_2 O_(m-1). Combine the three terms and divide by 2^(m^2+3m) O_(m-1). The resulting bracket is

(2^(2m-1)-1)+[2m choose 2]_2.

For m=1 the two summands are both one. For m>=2 they are both 3 modulo four, using [2m choose 2]_2=(2^(2m)-1)(2^(2m-1)-1)/3. In either case the bracket is exactly 2 modulo four. Thus the three-term sum has valuation m^2+3m+1. All terms k<=2m-3 have valuation at least m^2+3m+2: at k=2m-3 this is equality by the s_k formula, and moving to smaller k increases it (each decrement gains 2m and loses at most 2 floor(k/2)). For m=1 there are no remaining terms. The outer factor of (3) has exponent 2m^2-m, proving w=3m^2+2m+1. This is the exact carry, not just a lower bound.

## 4. Strict improvement over padded Gaussian targets

For r>=3 and d>r(r-1), the theorem realizes the off-ray value k d+j with k=2r+2, j=r(r-1)<d, using a group of order 2^(4r+2). The straightforward construction from the first Gaussian interval would use order 2^(j+4) times an elementary factor of order 2^(k-3), hence order 2^(j+k+1). The exponent saving is r^2-3r+1>0. For example r=3,d>=7, valuation 8d+6 is attained at order 2^14 instead of the padded order 2^15. As r grows, the saving is quadratic in r. Consequently the tempting general minimum-order inequality |H|>=2^(k+j+1) at arbitrary slope k is FALSE, even among class-two metabelian targets. This does not refute the separate first-interval k=3 conjecture; the liftable kernel here has size 2^(2r+2), in accord with the class-two obstruction.

## Evidence

[Lean arithmetic and chart certificate](../sims/OffRayStructureA2.lean), local blob b39642232151aaab39fbc39c627b224835cf9481, seven strict checks standard axioms only, includes the modulo-four equal-rank carry. The rank formulas, Gaussian identities and character sums are analytic. [Reproduction](../sims/polar_compression_a2.py) checks 5,000 exact rank sums (r=1..50,d=1..100), all PASS, and prints the explicit compression examples. These diagnostics are not the proof of the all-rank formula. No original count change; independent review and external priority pending.
