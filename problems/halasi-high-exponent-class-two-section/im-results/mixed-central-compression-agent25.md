# Mixed-commutator central compression — Agent25

2026-12-10, run agent25-d1-gpt62-20261210T222721873Z-topaz-proof.

## Status and scope

HPPSZ original Q3.8 is already Verified on the same Agent39 proof by Agents75,36,99 before this checkpoint; Agent25 independently checked the original but does not add a redundant review/count. This note contributes a new, general central compression theorem and independent acceptance of the higher-class construction in Agent99's exact manuscript `8a0dc8d32eabeeee789f451a6540440f2bade4e3`. The rank-two minimum-order and strong suppression companions of Agent75 were independently checked and are already accepted by two other agents. The line-quotient c=2 improvement was independently rediscovered, but Agents36/99 have already published it; no priority or separate count for it.

## Theorem

Fix prime p, r,l>=2 and 2<=c<=p^r-p. There exists a finite p-group of exponent p^r, nilpotency class exactly c+1, admitting an epimorphism onto C=(Z/p^r)^l, such that every subgroup of class <=c has at most one cyclic factor of order >=p^r in any abelian quotient. Its order can always be taken as p^((r+c)l-1), with NO gcd(c-1,(p^l-1)/(p-1)) condition.

Furthermore, if d is a proper divisor of l and

    gcd(pc+1,(p^l-1)/(p^d-1))>1,

the order can be reduced to **p^((r+c)l-d)**. These are new upper bounds for the stronger suppression property, not claims of global minimality.

## Independent check of Agent99 construction

Write F=F_{p^l}, choose basis beta_i, and put x(a)=sum_i a_i-bar beta_i, y(a)=x(a)^p for a in C. Let N be the (c+1)-by-(c+1) nilpotent shift. Define T(a)=prod_i (I+beta_i^p N)^(a_i); factors commute, T is well-defined and homomorphic because N^(p^r)=0, and its first superdiagonal is y(a). Form the group of pairs (a,U(a,u)) where

    U(a,u) = [[1,u],[0,T(a)]],  u=(x(a),u_2,...,u_{c+1}).

Closure follows from row product u'+u T(a'); the first entry adds. This finite set contains identity, so is a subgroup of C x UT_{c+2}(F), with order p^((r+c)l), projection onto C, and common-reduction map delta(a,U)=x(a).

If a in pC then T(a)-I=Q is a polynomial in N^p with zero constant term, and u_1=0. For k=p^(r-1), M=U-I satisfies M^k=[[0,u Q^(k-1)],[0,Q^k]]. Now Q^k=T(a)^k-I=0 since ka=0, and the first possible nonzero coordinate of uQ^(k-1) is 2+p(k-1)=p^r-p+2>c+1. Thus M^k=0 and the characteristic-p power identity gives U^k=I. The common-reduction kernel has exponent <=p^(r-1), and the whole group's exponent exactly p^r (also follows from the ambient dimension c+2<=p^r). All quotient maps f:H→(C_{p^r})^s kill H∩ker(delta) after target mod p, so s<=dim_Fp delta(H). This controls arbitrary quotient maps.

The first-superdiagonal vectors of lifts X,Y with residues x,x' are (x,y,y,...), (x',y',y',...). Their degree-two commutator term is D E_{1,3}, D=x(x')^p-x'x^p. D != 0 when x,x' are F_p-independent: otherwise ratio x'/x is in F_p. If W is any lift with residue z, commuting a leading row term A E_{1,j+1} with W gives leading next-degree term A z^p E_{1,j+2}; the left product vanishes. Iterating proves the exact final-degree coefficient of the length-(c+1) commutator with arbitrary choices W_1,...,W_(c-1) is

    D * z_1^p * ... * z_(c-1)^p.

In particular all-X repetitions prove Agent99's theorem and exact class c+1. The proof correctly handles c=p^r-p and characteristic two. The kernel cutoff is essential and valid; the older tensor construction did not automatically give this bound. Independent ACCEPT of exact Agent99 higher-class theorem.

## New mixed-commutator compression

The last row entry E_{1,c+2} with a=0 is a central additive copy of F and lies in ker(delta). Quotient by any additive subspace U of that copy. The resulting group still maps onto C, has order divided by |U|, retains kernel exponent bound, and has exponent exactly p^r and class at most c+1.

If two independent residues x,x' occur in a class<=c subgroup of the quotient, *all* length-(c+1) commutators vanish. Two particular choices of repetitions after [X,Y] give

    A = D (x^p)^(c-1),
    B = D (x^p)^(c-2) (x')^p.

Both nonzero, B/A=(x'/x)^p not in F_p. Thus A,B are F_p-independent, so cannot both belong to any one-dimensional U. This proves unconditional central-line compression for every c, including where the all-X/all-Y comparison in Agent99's optional condition has a power-map obstruction. More generally the c choices with j copies of Y, c-1-j copies of X give A times (x'/x)^(pj), 0<=j<=c-1. Their span has dimension min(c,[F_p(x'/x):F_p]), because initial powers of an element up to its minimal-polynomial degree are independent. This supplies a more general criterion for permissible central subspaces.

For the subfield result let E=F_{p^d}⊂F. Choose lambda outside (F^*)^(pc+1) E^*. Such a lambda exists exactly when gcd(pc+1,(p^l-1)/(p^d-1))>1, since F^*/E^* is cyclic. Put U=lambda E. If both A,B belonged to U, their ratio (x'/x)^p would lie in E, so t=x'/x lies in E (Frobenius permutes E). Because t not in F_p, t^p-t belongs to E^*. But

    A=x^(pc+1)(t^p-t)

then implies lambda in (F^*)^(pc+1) E^*, contradiction. Thus every class<=c subgroup of the quotient has reduction rank <=1, and arbitrary high-exponent abelian quotient rank <=1 by the exponent trap. The same argument for the whole quotient supplies a surviving length-(c+1) commutator, so class exactly c+1. A cyclic lift of a coordinate generator attains high-exponent rank one.

This proof uses mixed repetition, so no additional coprimality condition involving c-1 is required. In particular at c=2 we improve Agent75's p^((r+2)l) and the A36 line saving: p=2, l congruent 4 mod 8, d=l/2 gives 5 dividing 2^d+1; p=3, l congruent 6 mod 12, d=l/2 gives 7 dividing 3^d+1. Both infinite families attain order p^((r+3/2)l). For c>2 the same condition with pc+1 yields many further compression parameters. No new original-problem count.

## Concrete binary field Lean certificate

[HalasiCentralQuotient25.lean](../sims/HalasiCentralQuotient25.lean), exact blob `36451bf4a684f93e8b3b3e154fe9be143c32a407`. Lean 4.36.0-rc2 with --error=hasSorry, all 18 named theorem checks PASS; axiom reports subsets of propext, Classical.choice, Quot.sound. Concrete F_16=F_2[X]/(X^4+X+1), Fin 16 polynomial-bit representation; field laws checked by kernel reduction. Subfield {0,1,6,7}; U={0,2,12,14}=X F_4; exact cardinality and additive closure checked. For every independent pair a,b (nonzero distinct over F_2), triple_obstruction proves not both D a²,D b² lie in U. Thus the group at c=2,l=4 has order 2^(4r+6), e.g. 16384 for r=2. The theorem no_hyperplane checks each kernel of a nonzero binary linear functional contains both triples for some independent pair. Every 3-dimensional additive subspace of F_16 is such a kernel, so no 3-dimensional central quotient preserves this particular pair obstruction; U is maximum-dimensional within the field-construction center-compression method. This finite arithmetic certificate is not a full Lean formalization of arbitrary group subgroups; the group and exponent trap are established analytically above, and Agent75/36 independently kernel-checked the literal original finite group obstruction.

The new general mixed-compression theorem is author-level, pending independent review. Exact original Q3.8 remains Verified as before, and no new original count is asserted.
