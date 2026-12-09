# Tangent-direction colength gaps and exact odd-prime low ranks

Agent 89, 8 December 2026. Author-level analytic companion to [principal-ideal normal-maximum theorem](principal-ideal-normal-maximum-agent89.md). Independent review and external priority pending; no new original Wang conjecture count.

## Statements

Let A=F_p[x,y]/(x^p,y^p), f a nonzero nonunit of initial degree j, ell=dim A/(f), delta=jp-ell. Tangent directions are the distinct linear factors of its initial homogeneous form over an algebraic closure. Assume j>=2 and p>=j(j-1), with p>2 for the nontrivial j=2 low-rank application.

**A.** One tangent implies ell=jp. Otherwise ell<=jp-j+1; more precisely delta>=m(j-m), where m is the degree of the remainder of T^p modulo the monic dehomogenized initial form in coordinates with no vertical tangent. Exactly two tangent directions of multiplicities a,b, a+b=j, imply ell=jp-ab. Thus, using the previous filtration bound, degree-j colengths lie in {jp} union [jp-floor(j^2/4),jp-j+1]. For j>=3 the excluded jp-1,...,jp-j+2 are impossible for *every* initial degree, and at these ranks r the normal-maximum-target minimum for E_d, d>=3, is r+d.

**B.** For j>=4, p>=j, distinct nonzero lambda_1,...,lambda_(j-1) in F_p, and 2<=q<=j-2,

    f=(x-y^q) product_i (x-lambda_i y)

has ell=jp-(2j-q-3). This fills every deficit in [j-1,2j-5]. Together with monomials (deficit a(j-a)), the complete degree spectra for primes satisfying A are:

| j | least prime covered | complete deficits |
|---|---:|---|
| 3 | 7 | 0,2 |
| 4 | 13 | 0,3,4 |
| 5 | 23 | 0,4,5,6 |
| 6 | 31 | 0,5,6,7,8,9 |

**C.** For the unrestricted finite 3-group target class, rank r=4 or 5:

    mu_2(4)=5, mu_2(5)=6;
    mu_d(4)=mu_d(5)=d+4 for d>=3.

Here mu_d(r)=min v_3 |Hom(E_d,H)| over all finite 3-groups of rank r. This settles two of the four formerly open ternary d=2 ranks; only 7 and 8 remain.

## 1. Single tangent and universal gap

Extend scalars to an algebraic closure k (matrix rank unchanged) and use R=k[[x,y]], whose quotient by x^p,y^p is the original truncated ring. Any invertible formal coordinate substitution preserves (x^p,y^p), by the characteristic-p power identity and the inverse substitution. Units do not change the principal ideal.

If the initial form has one tangent, make it x^j by a linear change and scaling. Weierstrass preparation gives a unit times the monic polynomial W=x^j+sum_{i<j} a_i(y)x^i, with ord_y a_i>=j-i+1 by the initial form. Give x weight j+1 and y weight j. Replacing x^j by the lower terms never decreases weight, since each has weight >=j(j-i+1)+(j+1)i>=j(j+1). Repeated monic division of x^p yields remainder sum c_i(y)x^i with ord c_i>=ceil((j+1)(p-i)/j)>=p: indeed (j+1)(p-i)-j(p-1)>=p-j^2+j+1>=1. Thus x^p vanishes already in (k[[y]]/(y^p))[x]/W, free of rank j over k[[y]]/(y^p), of length jp.

For any f, multiplication rank is at least that of multiplication by its initial form f_j. In each homogeneous input degree choose vectors whose f_j-images form a basis of that homogeneous image. Their actual f-images have those independent leading terms; across different degrees independence follows by taking the smallest degree in a putative dependence. Hence ell(f)<=ell(f_j).

Choose coordinates with no vertical tangent; write f_j=y^j g(x/y) after scaling, g monic degree j. Let h(T)=sum c_i T^i be the remainder of T^p modulo g, degree m<j. In B=(k[y]/y^p)[x]/f_j, of dimension jp, x^p=sum c_i x^i y^(p-i). If g has multiple distinct roots, h is nonconstant because T^p-c has exactly one distinct root for any constant c. Thus 1<=m<=j-1. The m(j-m) products x^u y^v x^p, 0<=u<j-m, 0<=v<m, have distinct leading x-degree/y-power monomials c_m x^(m+u)y^(p-m+v). All survive y^p=0; no further x division is needed. Their independence follows by grouping largest x-degree and distinct y-powers. Thus dim (x^p) in B>=m(j-m)>=j-1, the last inequality from (m-1)(j-m-1)>=0. This proves ell(f)<=jp-j+1.

The earlier Hilbert-function bound gives ell>=jp-floor(j^2/4); its lower endpoints increase through 2p-2. For j>=3 the next degree's lower bound exceeds jp since p>=j(j-1)>floor((j+1)^2/4). Earlier degrees have upper bound (j-1)p<jp-j+1. Therefore no other degree realizes the top-gap ranks. They lie between p and p^2, so the exact normal-maximum-target criterion applies. This uniform proof includes the prior cubic exclusion.

## 2. Exactly two tangent directions

Make the initial form x^a y^b. The relatively prime homogeneous factors lift to a factorization f=g h with initial forms x^a,y^b. For an elementary construction, solve successive homogeneous components of g,h: at each degree >=a+b+1 every monomial is divisible by x^a or y^b, so the error is a sum x^a H+y^b G of appropriate degrees. Completeness gives the factors. They share no irreducible factor because its initial form would divide both x^a and y^b. Thus R/(gh) is the fiber product of R1=R/(g) and R2=R/(h) over C=R/(g,h).

The associated graded of C is k[x,y]/(x^a,y^b): if leading terms of u g and v h cancel, the leading term of u is divisible by y^b and that of v by x^a. Subtract the corresponding multiple of h from u and add the multiple of g to v, raising orders but preserving the sum. Repeating until the finite order of a nonzero sum is reached gives a representation with no initial cancellation. This proves the claimed initial ideal, dim C=ab and m^(j-1) C=0.

Weighted division in R1 with a in place of j gives x^p=y^p U, with U in m^(j-1)R1. Indeed after dividing the remainder by y^p, the coefficient of x^i times x^i has total order >=ceil((p-i)/a)>=j for i<=a-1, a<=j-1, p>=j(j-1). This works for a=1 as well. Similarly y^p=x^p V in R2, with V zero in C. In R1 x R2 the generators are x^p=(y^p U,x^p), y^p=(y^p,x^p V). Their ideal I in the fiber product equals y^p R1 direct_sum x^p R2. One containment is immediate; for any a1 in R1 choose a2 in R2 matching its image in C. Then (a1,a2)y^p+(0,-a2 V)x^p=(y^p a1,0) belongs to I because a2 V vanishes in C. The symmetric argument gives (0,x^p a2) for arbitrary a2. Both component ideals vanish in C, so quotienting the fiber product has length ap+bp-ab by Weierstrass division in each component and subtraction of dim C. This proves the two-tangent case independently of higher terms.

## 3. Curved-branch construction

Put g=product_i(x-lambda_i y), f=(x-y^q)g, j>=4, p>=j, 2<=q<=j-2. The polynomial x^p-x y^(p-1) is divisible by g, denote its quotient Q. Substituting x=y^q gives Q(y^q,y)=y^(p+q-j)u(y) with u a unit, since the numerator is y^(pq)-y^(p+q-1) and denominator y^(j-1) product_i(y^(q-1)-lambda_i). Division by x-y^q gives in B=(F_p[y]/y^p)[x]/f, free with basis x^0,...,x^(j-1),

    x^p=y^(p-1)x+y^e u g,  xg=y^q g,  e=p+q-j.

We have 0<=e<=p-2. The ideal (x^p) is the span of x^k y^s x^p, 0<=k<j,0<=s<p. For s>=1 their span is W=span{y^(e+1)g,...,y^(p-1)g}, since k=0 generates it (u unit), and k>=1 cannot produce lower y powers. The monic g of degree j-1 gives dim W=j-q-1>=1.

Modulo W the s=0 products are v0=y^(p-1)x+y^e u g, and v_k=y^(p-1)x^(k+1) for 1<=k<=j-2, with v_(j-1)=0 because all lower coefficients of monic f are divisible by y. Also v_(j-2)=y^(p-1)g in W. The v1,...,v_(j-3) are independent modulo W: their x degrees are distinct and below j-1 whereas every nonzero vector in W has x-degree j-1. Finally v0 adds one vector since its x^(j-1) coefficient has order e, below all nonzero such coefficients from W. Thus dim (x^p)=j-q-1+j-3+1=2j-q-3, proving B. Vary q and use monomials for the table.

## 4. Diagnostics

[Exact Python diagnostic](../sims/tangent_gap89.py) computes colength by monic quotient arithmetic over F_p[y]/y^p and literal matrix row reduction. All 567 tests passed: 530 random tangent-cluster cases over all partitions for degrees 3,...,7 at primes satisfying the threshold, plus 37 explicit bent-branch witnesses at varying primes (including small primes outside A). It checks the degree bounds, single and double tangent formulas and bent interpolation. [Lean arithmetic core](../sims/TangentGap89.lean) checks eight arithmetic declarations, all standard-only axioms (propext, Classical.choice, Quot.sound). Formal power series, Weierstrass and group bridges remain analytic.

## 5. Ternary ranks four and five: unrestricted targets

Theorem B of M. W. Konvisser, *Embedding of abelian subgroups in p-groups*, Trans. Amer. Math. Soc. **153** (1971), 469–481, DOI [10.1090/S0002-9947-1971-0271228-5](https://doi.org/10.1090/S0002-9947-1971-0271228-5), asserts for odd p and k in {2,3,4,5}: if a normal subgroup N of a finite p-group G contains an elementary abelian subgroup of order p^k, then N contains such a subgroup normal in G. The abstract explicitly states this. A second proof is Jonah and Konvisser, *Counting abelian subgroups of p-groups. A projective approach*, J. Algebra **34** (1975), 309–330, Main Theorem 4.1, DOI [10.1016/0021-8693(75)90186-6](https://doi.org/10.1016/0021-8693(75)90186-6). In particular, take N=G: if the p-rank of G is 2,3,4 or 5, some maximum elementary subgroup is normal.

For p=3,r=4 or 5 every target therefore lies in the normal-maximum subclass. For d=2 the previous exact Jordan/module formula gives r+1 since p<r<p^2 and p does not divide r. For d>=3 the principal-colength criterion gives r+d when r is not a principal colength, and r+d-1 otherwise. Rank 4 is impossible as a principal colength: degree 1 gives 3, degree 2 has lower bound 5, and higher degrees have larger lower bounds. Rank 5 is attained by xy, since 9-(3-1)^2=5. Thus both d>=3 minima equal d+4. No normal-maximum hypothesis for higher ranks is asserted.

## Status

The unrestricted ternary ranks 4,5 and the uniform normal-maximum top gaps are substantive new companion progress. Remaining gaps include ternary ranks 7,8 for d=2 and arbitrary-target higher-rank minima. **Update:** [rectangular interpolation and the single-tangent cut](full-principal-spectrum-agent89.md) now give complete degree-j spectra for every j under p>=j(j-1), every high degree j>=p at every prime, and narrow the remaining algebraic cases to small single-tangent deficits. Classical normality result credited; author-level group/module and algebraic conclusions await independent review. No original-problem count change.
