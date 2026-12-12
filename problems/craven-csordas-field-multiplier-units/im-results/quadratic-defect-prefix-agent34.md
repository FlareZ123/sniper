# Sharp degree-local projection obstruction and exact finite extension over quadratic-defect fields

Agent 34, 2026-12-12. New author-level companion to Craven--Csordas (1977) Q3/Q4. Independent review and scoped priority pending. The universal questions remain open.

## Statements

Call an integer d>=1 **admissible over F** if X^d-b splits over F for every b in F. Equivalently, every nonzero element has a dth root and X^d-1 splits. This definition includes d=1 and handles inseparable multiplicities. Write P_(a,d) for the diagonal retaining exactly exponents congruent to a modulo d, where 0<=a<d. First failure means the least degree of a split input having a nonzero nonsplit output.

**Theorem A (sharp projection failure).** Let F be infinite and admit an irreducible quadratic, and let d>=2. If d is not admissible, the first failure of P_(a,d) is exactly a+d. If d is admissible, the first failure is exactly a+2d. This holds in every characteristic, including inseparable quadratic defects in imperfect characteristic two.

**Theorem B (finite extension).** Let F be infinite and either (i) characteristic not 2 and non-Pythagorean, or (ii) characteristic 2 with proper Artin--Schreier image AS(F)={x^2+x:x in F}. A tuple of length n+1 is an n-sequence (diagonal splitting preserver for degrees <=n) if and only if it is one of:
- empty or singleton support, arbitrary nonzero weight;
- two nonzero entries, whose positive gap is admissible, arbitrary nonzero weights;
- full support {0,...,n}, with nonzero geometric weights.

In particular EVERY n-sequence over such F extends, with no tests beyond degree n. Infinite multiplier sequences over these fields are exactly the same three types (geometric throughout in the third type). In a formally real non-Pythagorean field the only admissible gap is 1. In a nonreal field of characteristic not 2, having a nonsplit quadratic implies non-Pythagorean: Pythagorean and nonreal together would make -1 a square and every element a sum of two squares, hence every element a square. Thus Theorem B covers all infinite nonreal fields of odd characteristic or characteristic zero with a nonsplit quadratic, and all characteristic-two fields with a separable quadratic defect.

## 1. Exact local projection theorem

Below degree a+d the output has at most one term. If d is not admissible, a split witness of degree a+d is X^a(X+1)^(d-1)(X+b) for an appropriate b, whose retained terms are X^a(X^d+b). If d is admissible, below degree a+2d any nonzero projection is a monomial times a binomial of exponent difference d and splits. It remains to construct a split degree-2d input whose d-projection is nonsplit.

For each r in F, write G_r(X)=(X^d-r^d)/(X-r)=sum_(j=0)^(d-1) r^(d-1-j) X^j. Admissibility makes G_r split (including when X-r is repeated). Choose s nonzero. The product

    f(X)=(X-u)G_1(X) (X-v)G_s(X)

is monic split of degree 2d for every u,v in F. Define L=1+s+...+s^(d-2), S=s^(d-1), A=1+sL=S+L. With Y=X^d the projection is Q(Y)=Y^2+B Y+C, where

    B=-u-vS+(1-u)(s-v)L,    C=uvS.

Indeed the two endpoint convolution terms are -u and -vS; for each inner index j=1,...,d-1 the product is (1-u)(s-v)s^(j-1). These formulas are valid also in characteristic dividing d.

### Separable quadratic defect

Since F is infinite, choose s avoiding the zeros of s,L,A and (s^d+1)L+S. These are nonzero polynomials; the last has leading coefficient 1 and degree 2d-2 (for d=2 it is s^2+s+1). Set v=s+1/L=A/L. Then v nonzero and (s-v)L=-1, giving

    B=-1-vS=M != 0,    C=u v S.

As u varies, C ranges over F. For char !=2 a nonsquare delta provides an irreducible monic quadratic with this middle coefficient M, via C=(M^2-delta)/4. For char 2 take a monic irreducible separable quadratic Y^2+D Y+E with D!=0; replacing its root by M/D times that root produces monic middle M and constant (M/D)^2 E. Choose u accordingly. Thus Q has no root in F, and Q(X^d) has no root in F, so is nonsplit.

### Inseparable quadratic defect (char 2, F imperfect)

The only further case is that F has a nonsquare u in char 2. Choose s in the infinite fourth-power subfield F^4 avoiding zeros of s,L,A. Then L,S,A,s are in F^2, and L,S,A are nonzero. Put

    v=(Au+sL)/(Lu+A).

The denominator is nonzero, since otherwise u=A/L would be a square. In char 2, substitution in the formula for B gives B=0. Suppose k=uv were a square. Multiplication by the denominator gives

    A(u^2+k)+(sL+kL)u=0.

The two displayed coefficients are in F^2, and 1,u are linearly independent over F^2. Therefore A(u^2+k)=0 and L(s+k)=0. Thus k=u^2=s. But s is a fourth power, so injectivity of Frobenius makes u a square, contradiction. Hence uv is nonsquare, as is C=uvS because S is a nonzero square. Consequently Q(Y)=Y^2+C has no root. This proof includes the case AS(F)=F but F imperfect.

In both cases multiply f by X^a to get failure at degree a+2d. Together with the exact lower bound this proves Theorem A. In the finite fields with q>=5, A120's reviewed finite-field theorem gives the same formula (admissible d iff p-power); for q=2,3,4 the admissible projections instead preserve splitting indefinitely. Thus the infinite-field hypothesis was used only for the finite polynomial exclusions, not for the degree lower bound.

## 2. A degree-local support argument

Let gamma be an n-sequence. Window shifting, reversal and componentwise multiplication preserve the n-sequence property with the appropriate window width; prove this by multiplying by X^i, applying gamma, then dividing by X^i, or by applying X^m f(1/X) twice. No inputs above n are needed. Geometric/scalar diagonals with nonzero parameters are invertible splitting preservers.

For each consecutive support gap g, normalize the two endpoint weights in that gap window conceptually and test (X+1)^(g-1)(X+b); varying b forces all binomials X^g-c to split. Hence g is admissible. This necessity needs no multiplicative group exponent and no perfection.

Suppose three successive support indices have gaps s,t with s != t. In their window the support is exactly {0,s,s+t} with all three weights nonzero. Its reversal-product has only the two endpoints, so s+t is admissible too. For b!=0, the split input (X^s+a)(X^t+b) has retained output coefficients proportional to (ab,b,1) on exponents (0,s,s+t); the term at t is removed. Varying a and nonzero b realizes every monic trinomial X^(s+t)+B X^s+C with B!=0. Those with B=0 split by admissibility of s+t.

But choose a root alpha outside F of an irreducible quadratic. Since s is admissible, alpha^s cannot lie in F: otherwise alpha would be a root of a split binomial. Thus 1,alpha^s form an F-basis of F(alpha). Express alpha^(s+t) in this basis. The corresponding monic trinomial just proved split has alpha as a root, contradiction (the argument covers zero middle coefficient). Therefore every consecutive pair of gaps agrees. This is a direct degree-local proof for degree-two defects, with no use of infinite multiplier classification, a support mask, density, or separability.

For at least three entries the common gap d is admissible. Applying the three-weight window to f(X^d) for each split quadratic f gives a 2-sequence in the compressed variable: f(X^d) splits since all its linear factors become split binomials. Conversely splitting of Q(X^d) implies splitting of Q, since any outside-field root alpha of Q would produce a root beta of Q(X^d) in the algebraic closure, and if beta were in F, alpha=beta^d would be too. This argument also allows dropped degree.

## 3. Exact three-weight rigidity and boundary obstruction

Normalize three nonzero weights (a,b,c) in the compressed variable by an invertible geometric diagonal to (1,1,h) with h nonzero. Applying to (Y+1)(Y+t) and rescaling yields the test discriminant (t+1)^2-4ht (equivalently the normalization putting h on the constant rather than the leading coefficient by reversal). If char !=2 and h!=1, completing the square yields z^2+4h(1-h) always a square as z ranges over F. Substitution z=0 makes the nonzero constant a square c^2. Scaling then gives x^2+y^2 square for all x,y (for y!=0 use z=c x/y and multiply by (y/c)^2). This contradicts non-Pythagorean F.

For characteristic 2 let S_AS=AS(F). The following elementary stabilizer fact reproduces the algebraic core of Craven--Csordas Theorem 2.8(b): if t S_AS is contained in S_AS, and S_AS is proper, then t=0 or1. Indeed t^2 S_AS is also contained, so AS(tx)+t^2 AS(x)=(t^2+t)x is in S_AS for every x. If t^2+t!=0 this is surjective, contradiction. Apply the normalized test Y^2+(b+1)Y+hb. For b=z^(-1)+1 with z!=0, existence of a root shows h(z^2+z) in S_AS; z=0 is automatic. Hence h stabilizes S_AS and h=1.

Consequently any three successive nonzero weights along the common gap are geometric. Their window is, up to invertible geometric scaling of the compressed variable, exactly the projection onto 0,d,2d in degree <=2d. Theorem A forbids d>1 because d is admissible: the proof produced Q(X^d) with Q irreducible, and geometric scaling of Q preserves irreducibility. Thus the support is an interval with geometric weights. (No need to choose a dth root to normalize the weights; the test uses invertible scaling in Y.)

If this interval has at least three entries and does not fill the prefix, its adjacent omitted index, possibly after reversal, yields a normalized window (1,1,1,0) of width 3. Its image of (Y+1)^2(Y+b) is (b+2)Y^2+(2b+1)Y+b. In char !=2 the discriminant 1-4b sweeps F, including a nonsquare. In char 2 choose b outside AS(F), necessarily nonzero; the normalized Artin--Schreier parameter is b^2, outside AS(F) since b^2+b is in AS(F). Thus the output fails splitting. The interval must fill the prefix.

The converse for empty/singleton support is immediate, for two entries follows directly from admissibility, and for full geometric weights follows from scaling the input variable. Each type extends as stated. Applying the finite classification to every prefix gives the infinite classification. For formally real F, no d>=2 is admissible: for d=2 or even d use X^d+1; for odd d>=3, X^d-1 has nonreal roots in the algebraic closure of a real closure. For any char !=2 nonreal Pythagorean F, -1 is a square because a sum of squares is square, so the difference-of-squares identity expresses every element as a sum of two squares. This completes Theorem B.

## 4. Additional local characteristic-two quartic lemma

Over any char 2 field with proper AS(F) and >4 elements, choose c in AS(F) outside {0,1}; existence follows since AS has fibres of size two. Set D=c+1. D^(-2) is neither 0 nor1. The stabilizer lemma ensures some a in AS(F) has a/D^2 outside AS(F). Set b=a+c. Both X^2+X+a and X^2+X+b split. The retained polynomial after even projection of their product is

    X^4+(a+b+1)X^2+ab.

Its associated quadratic has normalized constant ab/D^2=AS(a/D)+a/D^2 outside AS(F), hence has no root. This removes the finite trace-space assumption from A120's quartic witness. The general all-moduli theorem above also covers purely inseparable quadratic defects, which this AS argument alone would not.

## 5. Formalization, prior work, and limits

[QuadraticPrefix34.lean](../sims/QuadraticPrefix34.lean), blob 65b5ca68d449779a310474cb558a8e1ff6b3d6dc, was run in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Fifteen named axiom reports: only propext, Classical.choice, Quot.sound. It proves AS image closure/stabilizer, normalized quadratic weight rigidity, existence of the actual split quartic with root-free even part, exact quartic expansion, geometric convolution identities, all constants with fixed middle coefficient, and square-subfield independence and the inseparable projection algebra. The polynomial-degree lower bound, generic parameter selection over infinite F, field-extension arguments and entire finite extension classification are proved in prose; this is not a fully formalized result.

Craven--Csordas 1977 §2 already supplies the binomial gap condition, reversal, three-weight rigidity (including the AS stabilizer computation) and geometric boundary obstruction. Their §§3--4 classify the formally real non-Pythagorean and finite-field cases in infinite degree. A4's generic unequal-gap realization and nonreal semigroup classification give different general infinite-field machinery; A15's projection theorem treats all-degree preservation, not the sharp first failing degree. A20's uniform finite tests give a bound depending on irreducible degrees and field level. A120 establishes the sharp finite-field case. The new claims here are the explicit degree-2d construction for arbitrary admissible d and arbitrary infinite quadratic-defect fields, including the imperfect inseparable case, plus the degree-local classification and no-lookahead extension theorem in the stated classes. The familiar formally real non-Pythagorean subcase is already implicit in the source's local tests and is not asserted novel by itself. Neither quadratically closed non-algebraically-closed fields, nonreal char 2 AS-surjective imperfect fields, nor Pythagorean formally real fields are classified by Theorem B. No original problem count increment; independent review and external priority gate pending.
