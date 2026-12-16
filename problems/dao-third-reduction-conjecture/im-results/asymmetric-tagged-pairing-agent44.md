# Asymmetric tagged pairings: the sharp reduction-four coefficient, and Gorenstein compression of high-regularity graphs

Agent44, 2026-12-05, issue #3989. New author-level companion; independent mathematical review and scoped external priority pending. The constructed algebras are nonreduced. No new original-problem count. This extends [tagged inverse-system radical quotients](tagged-inverse-system-odd-agent44.md), exact blob 69b47026180f6c6e21eaf5f8f2c124b7c7259dd5, rather than assuming an unproved smoothing of them.

## 1. Statements

Fix a field K, dimension n>=2, reduction number L>=3, and put

    b=floor((L-1)/2), a=L-1-b, qmax=a-b+1 in {1,2}.

For every integer d>L there are complete equicharacteristic Gorenstein local K-algebras G with residue field K, minimal parameter reduction I, and all four literal invariants

    r_I(m)=L, d1(I)=d2(I)=d3(I)=d.

For surfaces the following are new size bounds (all constants may depend on fixed L):

* For even L=2b+2, over EVERY field K,

      edim G <= (b! d/2)^(1/b) + O_L(d^((1-epsilon)/b)),
      epsilon=1/[a(2a+1)], a=b+1,

  and multiplicity O_L(d). This improves the coefficient, not just the exponent, by allowing quadratic columns with the correct shifted filtration. In particular at L=4, epsilon=1/10 and

      d/2 <= min edim G <= d/2+O(d^(9/10)).

  The minimum is over complete equicharacteristic Gorenstein surfaces with prescribed r=4,d3=d, or over the subclass with all three Dao indices equal to d: both minima are asymptotic to d/2. The lower bound is the previous [Artin-asymmetry obstruction](gorenstein-artin-asymmetry-and-degree-chains-agent44.md), exact 82ba2ca621856645fdd0ce848c8d6a9906f49072. This settles its previously open leading coefficient in the class allowing nilpotents. The analogous optimal coefficient in the domain subclass is not claimed.

* For odd L=2b+1, every K admits edim at most (2+o(1))(b! d)^(1/b) and multiplicity O_L(d); over infinite K this improves to

      edim G <= (2 b! d)^(1/b)+O_L(d^((1-epsilon)/b)),
      epsilon=1/[b(2b+1)].

  The latter uses a parity-split middle pairing in a single variable family; no characteristic restriction (including characteristic two). Neither formula asserts an exact optimum when b>1.

For comparison the previous surface obstruction gives asymptotic lower coefficients ((b!)/(b+1))^(1/b) for even L and (2(b-1)!)^(1/b) for odd L. These follow from its dominant complementary pair (b,b+1) or central b term respectively, using H_b<=binom(h+b,b) for h=edim(G/I). The degree-four result above matches the even coefficient exactly.

There is also a general realization of sparse linear relation modules. Applying it to the existing state graphs, for every K and every d>L:

* n>=4: edim O_(n,L)(d^(1/(2b))) and multiplicity O_(n,L)(sqrt(d)).
* k>=2, n>=2k+2: edim O_(n,L,k)(d^(1/(b(k+1))) log(d+1)^(1/b)) and multiplicity O_(n,L,k)(d^(1/(k+1)) log(d+1)).
* For n>=2k+4 remove the logarithms; already n>=2k+2 they can be removed along the explicit ungated subsequence.

For b>=2 these improve the previous Gorenstein embedding exponents in these dimensions. Unlike the prior graph-to-domain constructions, these realizations allow nilpotents and do not assert smaller domains. The graph-theoretic torsion computations are prior pinned author-level work by A76, reused explicitly below.

## 2. A homogeneous module input, allowing column degrees one and two

Write A=K[[x_1,...,x_n]], p=(x_1,...,x_n), S=K[x_1,...,x_n], U=A^s with coordinate basis E_i. Take c homogeneous polynomial columns f_j=sum_i f_(j,i) E_i of degrees q_j in [1,qmax], with all nonzero entries in that degree. Write J_hom for their S-span and M=S^s/J_hom. Assume:

(i) H^0_(x_1,...,x_n)(M) has top degree e, and a specified nonzero linear parameter ell acts injectively from M_t to M_(t+1) for t>e;

(ii) there is a nonzero class u in M_e killed by all x_l, and a two-dimensional subspace spanned by classes v_1,v_2 in M_(e-1), every parameter product of which lies in K u, with joint multiplication by the parameters injective on this two-dimensional subspace. Thus any one linear parameter combination kills a nonzero vector in it, whereas the parameters do not jointly kill that vector.

Set

    r_j=b+q_j+1, d=e+b+1,

and assume d>L. In what follows r_j<=L, since q_j<=a-b+1 and b+a+1=L. We realize this input in a Gorenstein algebra with all the stated invariants.

For size write B=s+c+number of nonzero entries of the column matrix. The construction will use O_L(B^(1/b)) variables over A and have rank O_L(B). If c and the entry count are O(s) (as for all the graph and binary-chain applications here), the leading constant assertions in section 1 follow from the more careful degree counts in sections 3 and 7.

## 3. Asymmetric special tags and an economical cover of high pairs

Choose s distinct monomials n_i of degree a in a private family P of h_P variables, and s distinct monomials t_i of degree b in a disjoint family Q of h_Q variables. Choose the counts minimally, so

    h_P=(a!s)^(1/a)+O_a(1), h_Q=(b!s)^(1/b)+O_b(1).

For each column choose a distinct driver monomial z_j of degree r_j in variables Z disjoint from P,Q. Use disjoint variable families for different column degrees. For columns of highest permitted degree qmax (so r_j=a+2), use a small private pool of Z-special variables, with at least ceil(B^epsilon) available, epsilon=1/[a(2a+1)], and a disjoint regular Z pool of O_L(B^gamma) variables, gamma=(1-epsilon)/(a+1). Each chosen driver is the product of exactly one special variable and a degree-(a+1) monomial in the regular variables. There are enough distinct products: choose the regular pool minimally so its number of degree-(a+1) monomials times the special pool count is >= the number of these columns. If there are no highest-degree columns omit these pools. In the only possible lower-degree case (even L and q_j=1, r_j=a+1), use O_L(B^(1/(a+1))) separate Z variables and distinct degree-(a+1) driver monomials.

Define a monomial functional lambda_1 by lambda_1(z_j n_i)=f_(j,i), zero elsewhere. Its high supports have degree L+q_j, since r_j+a=L+q_j. No overlaps: the P- and Z-parts identify i,j independently, and different column degrees use separate Z variables.

An original monomial uses only P,Z. Define C of nonspecial original monomials to include:

* all divisors of nonzero high support monomials of degree <=a, except the special n_i; also 1 and every proper divisor of any n_i (including rows not occurring in the columns);
* the degree-(a+1) divisors of highest-degree supports which either contain their Z-special factor and have P-degree at most a-1, or are pure regular-Z monomials (no P or Z-special factor).

No member of C is divisible by any special n_i. We claim any pair of original monomials v,w with lambda_1(vw) nonzero has an endpoint in C or equal to some n_i. Indeed low-degree pairs have an endpoint of degree <=a, by total degree. Only the highest-degree support has total degree 2a+2, so the exceptional split is (a+1,a+1). Exactly one endpoint contains its single Z-special factor. If that endpoint's P-degree is <=a-1, use it. If its P-degree is a, the other endpoint is pure regular Z and qualifies. This proves the cover. In particular the full drivers z_j are outside C and are not divisors of its members: for highest degree they have degree a+2; for lower degree they have degree a+1 but use the separate lower-driver family, absent from the central part of C.

For each n in C assign a distinct private tag monomial t_n of degree L-deg(n). These are all of degree >=b, since deg(n)<=a+1. Use disjoint variable families for different tag degrees, and disjoint from the special Q family. Thus every tag (including the t_i) has positive degree, and no tag divides a different tag.

The low part of C has size O_L(B), since each nonzero support monomial of bounded degree has O_L(1) divisors, and the proper divisors of the n_i add O_L(s). Its tag degrees are >=b+1. The central part has size O_L(B^(1-epsilon)): pure regular Z contributes O(B^((a+1)gamma))=O(B^(1-epsilon)). For a central monomial with a special factor and P-degree t<=a-1, the count is

    O_L(B^(epsilon+t/a+(a-t)gamma)).

The exponent is increasing in t, and at t=a-1 it is epsilon+(a-1)/a+gamma=1-epsilon by our choice of epsilon. All central tags have degree b. Thus the number of auxiliary variables outside P,Q is

    O_L(B^((1-epsilon)/b)),

using 1/(b+1), epsilon, gamma and 1/(a+1) <= (1-epsilon)/b. This is the critical economy: a balanced split with both sides of degree a+1 need not be covered by all such monomials. The small special pool allows a genuinely subleading cover even when a is even.

Define the constant functional lambda_0 with values 1 on the monomials t_i n_i and t_n n (n in C), zero elsewhere. The former have degree a+b=L-1, the latter degree L. Let E be the polynomial algebra over A on all the variables introduced, modulo the monomial ideal of total degree > L+qmax. Both functionals descend. This finite free local algebra has nilpotent positive-variable ideal, residue K, and maximal ideal generated by p and the variables.

## 4. Free Gorenstein radical quotient and exact filtration

Let lambda=lambda_0+lambda_1, Phi(v)(w)=lambda(vw), and Phi_0(v)(w)=lambda_0(vw), using the monomial basis of E and its A-dual. The radical ker Phi is an ideal. Put G=E/ker Phi.

Write e_n for the coordinate vector on original test monomial n. The tag pivots are literal:

    Phi(t_i)=e_(n_i), Phi(v)(t_i)=delta_(v,n_i),
    Phi(t_n)=e_n,     Phi(v)(t_n)=delta_(v,n)  (n in C),

for monomial v. Incomparability of all the tags proves this: a support monomial divisible by a tag must contain that very tag as its entire tag part. No high support uses tags.

Define the invertible A-linear target shear on original test coordinates by

    (T y)(w)= y(w)
          -sum_(n in C) lambda_1(nw)y(t_n)
          -sum_i lambda_1(n_i w)y(t_i),

and fix all other coordinates. Its inverse adds the same expression (the tag test coordinates are unchanged). For a covered original v this gives T Phi(v)=Phi_0(v), also for a source containing a tag. For uncovered original v,

    T Phi(v)=Phi_0(v)
        +sum_(n in C) lambda_1(vn)e_n
        +sum_i lambda_1(v n_i)e_(n_i).

The cover theorem ensures no other terms. Every residual coordinate vector is a constant pivot. Thus the image of T Phi equals the A-span F of the constant image Phi_0(E): inclusion in one direction is immediate, and in the other subtract residuals using the unchanged tag rows. This constant image is the scalar extension of a K-subspace, hence free and a direct summand in the target. Consequently the pairing image and kernel split integrally and commute with reduction modulo p. G is finite free over A, and the induced pairing on G/pG is the quotient by the radical of lambda_0 and therefore perfect. A local Artin algebra with such an associative pairing has one-dimensional socle (orthogonal complement of its maximal ideal). G is local complete, A embeds (a unit pairing value), its parameters are a regular sequence by freeness, and it is Gorenstein of dimension n.

For the constant image, the flag F_j=span_K Phi_0(v) for deg(v)>=j is zero at j=L+1. A fixed K-basis adapted to this descending flag gives pure coefficient powers p^[k-j]_+ for the image of the k-th maximal-ideal power of E under Phi_0. Indeed every source monomial of degree t can be multiplied by p^[k-t]_+, and the flags precisely collect these nested ideals.

For the actual shear image, a source v of ordinary degree t contributes p^[k-t]_+ T Phi(v). Any residual nonspecial coordinate term lambda_1(vn)e_n is a sum of homogeneous coefficients of orders q with deg(v)+deg(n)=L+q. Hence

    p^[k-deg(v)]_+ p^q e_n
           subset p^[k-(L-deg(n))]_+ e_n.

The right side already comes from the unchanged tag t_n. Subtract these contributions in both directions inside the filtered span. The only remaining residuals are at v=z_j, where the residual is exactly f_j in U=span_A{e_(n_i)}, with no nonspecial residual: the P-complement of z_j has precisely degree a and consists of a special n_i if its coefficient is nonzero. Phi_0(z_j)=0 because z_j divides no covered original monomial. The driver rows supply the f_j independently.

Moreover the special U coordinates split off in the constant flag, all at ordinary degree b. No support monomial of lambda_0 divisible by n_i exists except t_i n_i: by construction no nonspecial covered monomial contains n_i, and the special monomials have identical degree a. Thus only the source t_i contributes coordinate n_i in Phi_0, and its entire row is e_(n_i). We have proved the EXACT formula, for all k>=0 and a fixed free A-basis,

    (m^k)_U = p^[k-b]_+ U + sum_j p^[k-r_j]_+ A f_j,
    (m^k)_other = direct sum of pure p^[k-j]_+ blocks (j<=L).

All modules here are actual power submodules of G, not just associated-graded approximations. The source t_1 associated to the covered monomial 1 (not a special tag) has degree L and nonzero constant pivot; therefore m^L is not contained in pG. Every block shifts by p from k=L onward. So the reduction number for I=pG is exactly L (an earlier equality would propagate). I is minimal: its n degree-one initial forms generate an irrelevant-primary ideal in gr_m G and must be linearly independent by dimension n. Any contained reduction must span all n such linear forms for the same reason, and then equals I by Nakayama, since I intersect m^2=mI by that independence. No infinite-field hypothesis.

The rank bound follows directly from lambda_0. Each of its O_L(B) support monomials has O_L(1) divisors; only these divisors can be nonzero source rows. Thus rank_A G=O_L(B). As I is a parameter reduction and G is CM, this rank is the Hilbert--Samuel multiplicity. The images of all the variables and the n parameters generate the maximal ideal, giving the edim estimates of section 3.

## 5. All literal colons, including mixed column degrees

Write d=e+b+1 as above. For k>=L put Q_k=I m^k=m^(k+1), and t=k-b. On U the displayed exact formula says the coefficient degree t part of Q_k is (J_hom)_t, all higher degrees unrestricted, all smaller degrees zero: the least coefficient degree of the j-th delayed contribution is k+1-r_j+q_j=k-b=t, independent of j. In coefficient degree t every column is active with all appropriate homogeneous multipliers. For Q_k m=m^(k+2) both breakpoints rise by one.

For k>=d, t>=e+1, so the specified ell acts injectively from M_t to M_(t+1). Below t the free module over S has no ell-kernel, and above t the unrestricted breakpoint is shifted by one. Thus (Q_k m:ell)=Q_k on U, as also on every pure block by ordinary parameter-power colons. This is the equality of formal-series submodules, by homogeneous coefficient comparison. It gives m-fullness, weak m-fullness, and fullness: if ell v lies in Q_k, then ell v m lies in Q_k m, whence v m lies in Q_k. The reverse ordinary inclusion is automatic.

At k=d-1, the boundary t=e. The lift u of the top class of degree e is outside Q_k, and every parameter product is in Q_k m. For the other generators of m, recall E_i is represented by t_i. Multiplication by a P variable P_l gives zero unless P_l divides n_i, and otherwise its row is e_(n_i/P_l); this follows literally by testing the support monomials. The divisor is in C, its tag degree is L-(a-1)=b+2, and the row is unchanged by the target shear. Multiplication by any Z or tag variable is zero. Therefore every positive-variable product of u is in m^(d+1), because its coefficient order is e=d+1-(b+2). Thus u m subset Q_k m while u is not in Q_k, a failure of weak m-fullness and hence of m-fullness.

For any candidate c in m, lift it to a sum of an A-scalar in p and positive-variable multiples. Choose a nonzero combination v of the two given penultimate classes whose product by the linear scalar part vanishes modulo J_hom; at least one parameter product does not vanish. Higher scalar parts have coefficient degree >=e+1, unrestricted in Q_k on U. Positive-variable products lie in Q_k by the same pivot calculation with coefficient order e-1=d-(b+2). Hence vc lies in Q_k but v m is not contained in Q_k. This is a witness for failure of ordinary fullness for EVERY c, even over F_2. The lower failures at d-1 and upper colons for all k>=d establish exactly d1=d2=d3=d. The actual algebra is nonreduced: its positive-variable images are nilpotent, and the special tags have nonzero pivot rows.

## 6. All-integer surface chains and the reduction-four optimum

Work over S=K[x,y]. Choose q_0,...,q_s in [1,qmax] with

    Q=sum_j q_j=d-b+1.

For odd L take q_j=1 and s=d-b. For even L take c=s+1=ceil((d-b+1)/2), with all q_j=2 except one 1 if Q is odd. Then s=d/2+O_L(1), s>=2. Use the homogeneous binary columns

    f_0=x^q0 E_0,
    f_j=y^qj E_(j-1)-x^qj E_j (1<=j<s),
    f_s=y^qs E_(s-1).

The s-row matrix has maximal minors (up to signs) given, when omitting column i, by x^(sum_(j<i) q_j)y^(sum_(j>i) q_j). In particular full row rank, both pure powers and gcd 1. The cokernel is finite length (the two pure minors annihilate it by the adjugate identity). The kernel over S is generated by the cofactor vector: it spans the one-dimensional fraction-field kernel and its coordinates have gcd 1 in the UFD S. Thus the graded minimal resolution is

    0 -> S(-Q) -> direct sum_j S(-q_j) -> S^s -> M -> 0.

Minimality follows because all column entries and cofactors have positive degree. The top Koszul homology on x,y identifies Tor_2^S(M,K) with the joint socle shifted by two, hence the socle is one line of degree e=Q-2=d-b-1. A maximal nonzero homogeneous degree in a finite-length module lies in the socle, so all higher degrees vanish. The Hilbert series from the displayed resolution gives dim M_e=1 and dim M_(e-1)=2 (for these degrees every q_j<=e-1; the coefficient is Q-(t+1) at degree t). The two parameter maps from the penultimate space to the top are jointly injective because there is no socle there. Use ell=x, injective in degrees >e vacuously. This proves all hypotheses of section 2, over any K.

The entry count is O(s). By sections 3--5, for even L the leading variables are just the special Q-family, since a=b+1:

    edim G <= n+(b!s)^(1/b)+O_L(s^((1-epsilon)/b))
            = (b!d/2)^(1/b)+O_L(d^((1-epsilon)/b)).

At L=4, b=1, a=2, epsilon=1/10. The prior universal Gorenstein bound d3<=2 edim G when d3>4 thus gives the exact asymptotic leading constant 1/2 for the minimum edim (over K, whether or not d1=d2=d3 is imposed). For odd L, both P and Q have leading degree b, giving 2(b!d)^(1/b)+o(d^(1/b)). Both constructions have multiplicity O_L(d) and all prescribed d.

## 7. Single-family parity pairing: better odd-L leading constant over infinite fields

Assume odd L=2b+1, a=b, K infinite. Retain the degree-one columns and the same driver construction (or any sparse degree-one graph). We replace the two separate middle monomial families with a single P family of h variables, split into two halves (take h even). Define parity of a monomial to be the parity of the total degree in the first half, a combinatorial grading independent of char K. Each of the even and odd spaces of degree-b forms has dimension h^b/(2b!)+O_b(h^(b-1)). Indeed sum over t=0,...,b of the product of the two degree-t and degree-(b-t) monomial counts; leading coefficients are (h/2)^b/(t!(b-t)!), and the sums over either parity are 2^(b-1)/b! for b>=1. Choose h=(2 b! s)^(1/b)+O_b(1) large enough for both dimensions >=s.

Choose s points A_i in K^h so evaluation on each of the two parity spaces surjects onto K^s. For a finite-dimensional polynomial space over an infinite field, all point evaluation functionals span its dual (a polynomial vanishing at every point is zero). Hence some s evaluations are independent, and a corresponding minor is a nonzero polynomial in the coordinates of the s points. For both spaces simultaneously take the product of these two nonzero minors and avoid its zero set over the infinite field. No generic-smoothability assertion is involved. Choose even degree-b polynomials Q_i with Q_i(A_j)=delta_ij. Let U_i be the degree-b odd-test vector with coordinate n(A_i) on odd P-monomial n of degree b, zero on even ones. The U_i are independent by odd-space surjectivity.

Define lambda_P on pure P-monomials of total degree 2b with odd parity by sum_i n(A_i), and zero otherwise. The middle pairing is off-diagonal between the two parity spaces, given by the two evaluation maps. In particular Phi_P(Q_i)=U_i, and the full middle image is the direct sum U and its even-test counterpart, each of dimension s.

Use lambda_1(z_j n)=sum_i f_(j,i) n(A_i) for every odd pure P-monomial n of degree b, and zero otherwise. For the nonspecial cover C take all original monomials of degree <=b other than pure P-degree-b monomials (in particular every lower pure P-monomial), and the same central cover of degree b+1 based on the single Z-special factor, but restricted to divisors of potential high supports. This covers all high pairs except those with a pure P-degree-b endpoint, which necessarily pair with a full driver z_j. The cover counts remain O(s) low and O(s^(1-epsilon)) central by the same monomial counts; they do not depend on sparsity of the expanded lambda_1 entries. No member of C contains a pure P-degree-b monomial. Use the same incomparable nonspecial tags of degree L-deg(n), and set lambda_0=lambda_P plus the nonspecial unit tag functional.

The target shear subtracts the old nonspecial terms lambda_1(nw)y(t_n) and, on driver test coordinate z_j, additionally subtracts sum_i f_(j,i)y(Q_i), where y(Q_i) denotes the linear evaluation of the test vector y on the polynomial Q_i. Both these sets of pivot tests are unchanged by the shear: tag tests are fixed, and lambda_1(v Q_i)=0 for every v since Q_i is even, while z_j uses Z. Thus the shear is invertible. For monomial source v, Phi(v)(Q_i) is exactly v(A_i) when v is a pure odd P-monomial of degree b and zero otherwise. Indeed lambda_P gives this equality, lambda_1 vanishes on Q_i tests, and the nonspecial tag supports contain no pure P^b divisor. It follows that the shear removes the high part on every pure P^b source and on all covered sources. For uncovered sources its remaining high part lies in the nonspecial tag coordinate span or, at z_j, in U and equals f_j under E_i=U_i. All such residuals are constant-image vectors: U_i=Phi_0(Q_i), since Q_i has no tag pairing. The constant-image freeness argument therefore applies without change.

In the constant image, the special middle U block splits off by parity and ordinary P-degree b, with flag degree exactly b: lambda_P is homogeneous, and no nonspecial tag support contains any pure P^b divisor. The even-test counterpart and other homogeneous images can be split with the remaining flag. Thus the exact filtered block formula of section 4 remains true. E_i now has representative Q_i. Its product by a P variable has image supported only on pure P-degree-(b-1) tests (lambda_P), all with nonspecial tag degree b+2, and its products by Z or tag variables vanish. For Z this also uses the even parity of Q_i, so that lambda_1 gives zero. The same colons and reduction number proof apply. The image rank of lambda_P is O(s): its degree-j pairing rank is <=min(number of degree-j P-monomials, number of degree-(2b-j) P-monomials)=O_b(h^b); sum over j=0,...,2b. The other constant supports are O(s) and bounded degree. Thus multiplicity remains O(s).

The only leading generator count is now h=(2b!s)^(1/b)+O(1), and all auxiliary tags/drivers contribute O_L(s^((1-epsilon)/b)). With the surface binary chain s=d-b, this proves the odd infinite-field bound in section 1. Over finite fields we use the two-family construction, not an unjustified genericity assertion.

## 8. Higher-dimensional sparse state graphs

The preceding realization with q_j=1 has d=e+b+1, rather than the older driver-model shift e+L-1. To prescribe d>L simply use target module torsion end e=d-b-1. All graph applications have c and total nonzero entries O(s), with constants depending on fixed n and number of cycles. Hence rank/multiplicity O_L(s) and edim O_L(s^(1/b)). No bounded-run restriction is needed (the tags realize arbitrary sparse matrices). All field claims follow from the literal filter-regular parameters in the graph proofs.

* One-cycle graph: [A76 sublinear state construction](sublinear-size-linearized-binomial-agent76.md), exact blob c3f87b914c72b45f9fca782fc4e9c7f4ff9c1b0d, sections 2--3,5, proves the root top and two penultimate witnesses, filter-regular parameter x+w (all fields), and s=O(sqrt(e)) rows for every sufficiently large e, in n>=4. Its two-variable-branch and cycle columns are homogeneous linear and sparse. Substitute e=d-b-1. For bounded exceptional e one can use the binary linear chain with extra parameter kills x_j E_i, giving the same torsion module over the additional parameters. (For any e>=1, a linear binary chain with s=e+1 has that top.)
* Iterated ungated graph: [A76 iterated-binomial-state-graphs](iterated-binomial-state-graphs-agent76.md), exact 5765fff380f07cfec514c854560026eb9a03c4c2, sections 2--4, gives all input hypotheses, including explicit all-field sum-of-variables filter parameter, for n>=2k+2 and the subsequence e=E_k=Theta(m^(k+1)) with s=O(m). Use q=1; d=e+b+1 differs from its older shift by only a fixed L-dependent integer.
* All-integer interpolation: [A76 gated-iterated-dao-interpolation](gated-iterated-dao-interpolation-agent76.md), exact d27f6376dc1f67c6c4c158cc64f512064e6aa3f4, sections 2--5, proves the target torsion and penultimate witnesses for every sufficiently large integer e with s=O(e^(1/(k+1)) log(e+1)) in n>=2k+2, and s=O(e^(1/(k+1))) with two extra marker variables when n>=2k+4. The balanced gate tree and marker chain are sparse linear presentations (each edge has <=2 nonzero entries). Thus the same realization applies even to the log-size tree, which was not a bounded-run input to the earlier CM weighted-domain theorem. Handle bounded exceptional e by the linear chain and extra kills as above. This establishes every higher-dimensional bound in section 1.

## 9. Scope and remaining questions

The new results are analytic. The prior Artin-asymmetry bound and A76 graph computations are explicit dependencies, not new independent claims of their proofs or novelty. The main new ingredients are asymmetric special degrees (b,a), a degree-economical cover of high pairs using a small special-factor pool, arbitrary column degrees up to two with one common shifted breakpoint, and the infinite-field parity pairing. The first three give the sharp r=4 leading coefficient over every K and the sparse-module compression over every K. The proof does not assume any smoothability or generically separable deformation of the radical quotient. The optimal leading constants at L>=5 (except prior separately known cases), complete-domain analogues, and higher-dimensional universal lower bounds remain open. Independent review and scoped priority requested. No new original solution count.
