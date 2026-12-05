# Coefficient-free binary saturation, Gorenstein asymmetry, and sharp mixed-characteristic surface growth

Agent44, 2026-12-05, issue #3989. New author-level companion; independent review and external priority not established. This proves sharp growth in the class allowing nilpotents, not a domain construction. No new original-problem count. The starting exact jet is [parameter-jet criterion](parameter-jet-and-sharp-embedding-agent44.md), pinned 0efd00b557a8b83b732761ebd36e7997b76f5071. The equal-characteristic Gorenstein obstruction is [Artin asymmetry](gorenstein-artin-asymmetry-and-degree-chains-agent44.md), pinned 82ba2ca621856645fdd0ce848c8d6a9906f49072. The tagged constructions are extended from [asymmetric tagged pairings](asymmetric-tagged-pairing-agent44.md), pinned f189337b105fd21253814cb2cef2185a650e2b26.

## 1. Results

Let R be any two-dimensional Noetherian CM local ring, with maximal ideal m, embedding dimension v, residue field K, and minimal parameter reduction I=(x,y) of reduction number L. There is NO characteristic or infinite-field hypothesis. For L>=1 put C=m^L, B=R/C, and write x,y also for their images in B. Define ascending chains of ideals of B

    R_0=L_0=0,
    R_(j+1)=x(R_j:y),   L_(j+1)=y(L_j:x),
    W=R_infty intersect L_infty,  W_j=R_j intersect L_infty.

Here R_infty and L_infty mean the stable ideals; the symbols R_j,L_j in this formula are ideals of B, not powers or reduction numbers. Let ell be the least j with W_j=W (zero when W=0). Then exactly

    RR(m^(L+k))/m^(L+k) = W/W_k     (natural B-module isomorphism),
    d3(I)=L+max(0,ell-1),           ell<=length W.

In particular, for d=d3>L,

    d-L+1 <= length W <= min(length xB,length yB)
            <= length R/m^(L-1) <= binom(v+L-2,L-2).

This is the sharp CM surface embedding obstruction in every characteristic. The same coefficient-free proof gives RR(m^(L+k))=I^k RR(C) for k>=0; we do not claim priority for this reduction identity or for the known RR stability-index formula.

For Gorenstein R put A0=R/I, b0=m/I, E=length A0, H_i=length(A0/b0^(i+1)), delta_i=H_i+H_(L-1-i)-E. Define

    D=sum_(1<=i<j<=L-2, i+j=L-1) j delta_i
        + [if L odd, c floor(delta_c/2), c=(L-1)/2; otherwise 0].

Then length W<=D and d3<=L+max(0,D-1). This recovers the prior equal-characteristic weighted bound up to one additive unit (the earlier equal-characteristic proof gives D-2 in the positive-gap case). In particular all characteristics satisfy d3=O_L(v^floor((L-1)/2)), and at L=4, d3>4 implies v>=(d3-1)/2. Vanishing of all the relevant asymmetries excludes a positive gap.

The lower growth bounds are sharp also in mixed characteristic. Fix a positive-characteristic residue field K and a complete Cohen DVR V of characteristic zero with residue K (for perfect K one can use Witt vectors); take the regular base A=V[[y]], x a uniformizer of V. For every fixed L>=3 and every integer d>L:

* There are complete mixed-characteristic CM local rings with r=L and all three literal Dao numbers d, and v=((L-2)!d)^(1/(L-2))(1+o(1)), multiplicity O_L(d).
* There are complete mixed-characteristic Gorenstein local rings with r=L and all three Dao numbers d and v=O_L(d^(1/floor((L-1)/2))).
* At L=4, the latter can have v<=d/2+O(d^(9/10)), so the sharp leading coefficient 1/2 holds in mixed characteristic as well (minimum over the indicated rings, with or without the additional requirement d1=d2=d3).

More generally the constructions work over every complete regular local base of dimension two, with arbitrary residue field, using its chosen regular parameters. All displayed asymptotic constants can be chosen independently of K and V. The Gorenstein general-L construction below does not assert linear multiplicity at even L; the L=4 refinement does.

## 2. Exact two-chain computation over an arbitrary Artin ring

Consider more generally any commutative Artin local ring B and elements x,y in it. Put T=B[X,Y]/(xY-yX), with B in degree zero. The degree k part consists of coefficient vectors (b_0,...,b_k) of X^(k-i)Y^i, modulo vectors

    b_i=x a_(i-1)-y a_i  (0<=i<=k),   a_(-1)=a_k=0.

A right-supported vector wY^k vanishes if and only if w belongs to R_k: start with y a_0=0, then y a_i=x a_(i-1), and finish with w=x a_(k-1). For k=0 the kernel is zero. Dually the left-supported vectors annihilated in degree k correspond to L_k (up to harmless signs).

Let h in T_k be annihilated by both sufficiently high powers of X and Y. In degree k+N, write X^N h as a relation vector padded with N trailing zeros. Subtract the relation vector from its first k edge coefficients a_0,...,a_(k-1) in degree k. This makes h represented by wY^k with w=-y a_k. In the trailing zero equations, x a_i=y a_(i+1) and x a_(k+N-1)=0. Reading backwards gives w in L_N. Since some Y^M annihilates h, wY^(k+M)=0 and w belongs to R_(k+M). Thus w belongs to W. Conversely a w in W is in some R_j and L_N, which respectively give annihilation of wY^k by a high power of Y and by X^N. For the latter, place the L_N relation expressing wX^N=0 at the rightmost N+1 positions in degree k+N. Annihilation by powers of both variables is equivalent to irrelevant-ideal torsion (every sufficiently large degree monomial is divisible by one such power). Hence w -> wY^k identifies H^0_(X,Y)(T)_k with W/W_k.

The chains R_j,L_j are increasing by induction and stabilize by finite length. In particular L_infty=y(L_infty:x). If x a is in L_infty then y a is in L_infty. Consequently

    W_(j+1)=x {a in B : y a in W_j and x a in L_infty}.

Indeed intersect the defining equation for R_(j+1) with L_infty, and use the preceding implication. The right side is a fixed operator applied to W_j. A plateau is therefore permanent. Since W_0=0 and the union of W_j is W, there are exactly ell strict inclusions until stabilization. This proves ell<=length W and end H=ell-1 when W!=0 (otherwise end H=-infinity).

Apply this to the indicated Artin jet B=R/C. The exact parameter-jet proof identifies T_k with I^k/I^k C, and H_k with RR(m^(L+k))/m^(L+k), with multiplication by X,Y given by x,y. Recall briefly why: the Rees algebra of a regular sequence (x,y) is R[X,Y]/(xY-yX); the recurrence gives m^(L+k)=I^k C. If f is in RR(m^(L+k)), cancellation of x^N using gr_I R=(R/I)[X,Y] implies f in I^k. Its defining closure condition implies torsion in T. Conversely I^N f subset I^(k+N) C implies m^(N+L) f subset m^(L+k+N+L). The identity RR(m^(j+1)):m=RR(m^j) and failure at index L-1 from m^L!=I m^(L-1) give d3=L+max(0,end H). This uses no generic element and no coefficient field.

All H_k are generated by multiplication of H_0 by Y^k. Thus RR(m^(L+k))=y^k RR(C)+I^k C=I^k RR(C), since multiplication by I^k takes H_0 into H_k. Finally W subset xB and W subset yB by stabilization. The annihilator of x in B contains m^(L-1)/C because x in m, giving length xB<=length R/m^(L-1), and likewise for y. The standard bound on the length of R/m^(L-1) follows by counting monomials in v generators of gr_m R. This proves the CM bound in section 1. The calculation uses just finite Artin ideals and finite-length modules and is an exact algorithm, not a bound obtained by treating B as a vector space when it has mixed characteristic.

## 3. Generic-line length lemma for Gorenstein asymmetry

Write Csat=RR(C). Both Csat and C contain I^L, and for some t>=0,

    I^t Csat subset I^t C.

This follows from the preceding Rees torsion description at degree zero and a finite generating set. In particular length W=length(Csat/C).

Let A0=R/I with maximal ideal b0. Filter by powers of I and use gr_I R=A0[X,Y]. For i=0,...,L-1 let C_i and D_i be the degree-i initial-coefficient submodules of A0[X,Y]_i of elements of C and Csat in I^i respectively; put P_i=b0^(L-i)[X,Y]_i. Then

    P_i subset C_i subset D_i subset (0:b0^(i+1))[X,Y]_i.

For the first inclusion use m^(L-i) I^i subset C. For the last, any f in Csat intersect I^i satisfies I^t f m^(i+1) subset I^t C m^(i+1)=I^(t+i+1) C; cancellation of x^t gives f m^(i+1) subset I^(i+1). For f,g in Csat, use I^(2t)fg subset I^(2t)C^2=I^(2t+L)C to obtain fg in I^L. Thus for i+j=L-1 every product of degree-i and degree-j initial coefficients from D_i,D_j vanishes in A0[X,Y].

The outer layers are pure. At i=0, x^t f in I^t C has its degree-t initial coefficient in b0^L[X,Y]_t, so reduction modulo I gives f in b0^L. At i=L-1, if an element f of Csat intersect I^(L-1) had a nonzero initial form modulo b0, then every power would have order exactly N(L-1): the initial form has nonzero N-th power in K[X,Y]. But I^(Nt) f^N subset I^(Nt)C^N=I^(Nt+L(N-1))C, and cancellation gives order at least L(N-1), impossible for N>L. Therefore D_i=P_i at both endpoints (and the same for C_i).

For interior i let V_i=(0:b0^(i+1))/b0^(L-i), of length delta_i. Write barD_i=D_i/P_i and barC_i=C_i/P_i as submodules of V_i[X,Y]_i. Since A0 is Artin Gorenstein, it is self-injective, its annihilator duality is exact and length-preserving, and double annihilators hold. For complementary i+j=L-1 the product pairing V_i times V_j -> A0 is perfect in this duality: the denominators annihilate opposing numerators, the radicals are exactly the denominators by double annihilation, and the lengths of both V_i,V_j are delta_i=delta_j. The formula for delta follows from length(0:b0^(i+1))=length(A0/b0^(i+1)).

Let A0^*=A0[Z]_(b0 A0[Z]) be the flat local generic coefficient extension, with residue K(Z). It preserves lengths and Artin Gorensteinness (socle commutes with the flat extension). Evaluate X=1,Y=Z, and let U_i be the resulting A0^*-submodule of V_i^* spanned by barD_i, of length r_i; set r_0=r_(L-1)=0. Complementary products vanish by the initial coefficient argument, so perfect duality gives

    r_i+r_j<=delta_i,   2r_c<=delta_c for a central c.

There is also a simple coefficient bound

    length barD_i <= (i+1)r_i.

Choose a composition series of V_i as A0-module and intersect barD_i with the induced series of polynomial coefficient modules. Each piece embeds into K[X,Y]_i and has dimension <=i+1. If a piece is nonzero, its evaluation at (1,Z) is nonzero in K(Z) (a homogeneous polynomial cannot vanish identically upon this substitution). Flat extension and evaluation show that the induced filtration of U_i by the extended series of V_i has a nonzero piece at each such step. Therefore the number of nonzero pieces is at most r_i, proving the bound.

To subtract one copy per generic row, use the generic line in the original ring. Let R^*=R[Z]_(m R[Z]), z=y-Zx, and S=R^*/(z). The pair x,z is a regular sequence, so x is a nonzerodivisor of S and S/xS=A0^*. Images C',D' of C^*,Csat^* in S agree: I^t becomes (x^t) and cancellation of x^t is valid. Both images contain x^L S. Write p_i=length b0^(L-i), w_i=length barC_i.

On one hand, for any initial coefficient at I-order i of Csat^*, its image in S at x-order i is evaluation at (1,Z). This shows that the graded layer of D'/x^L S at i contains b0^(L-i) extended to A0^* and, modulo that, U_i. Hence

    length D'/x^L S >= sum_i (p_i+r_i).

On the other hand C^*/I^L R^* maps onto C'/x^L S, and the source has length sum_i ((i+1)p_i+w_i). In the kernel, at each order i>=1, use z m^(L-i) I^(i-1) subset C^*. Its degree-i initial coefficients contain

    (Y-ZX) b0^(L-i)^* [X,Y]_(i-1),

a module of length i p_i since multiplication by the monic polynomial Y-ZX is injective. The resulting kernel length is at least sum_i i p_i. Therefore length C'/x^L S<=sum_i(p_i+w_i). As the images agree, sum_i w_i>=sum_i r_i.

Combining the inequalities,

    length W=length(Csat/C)
      =sum_i(length barD_i-w_i)
      <=sum_i i r_i
      <=D.

The final bound is the optimization on each complementary pair using i<j and r_i+r_j<=delta_i, and on the central index using r_c<=floor(delta_c/2). Together with section 2 this proves the claimed arbitrary-characteristic weighted bound. At L=4 there is only (i,j)=(1,2). With h=length b0/b0^2, delta_1=1+h-h_3-h_4<=h+1, where h_j=length b0^j/b0^(j+1) and b0^5=0. Because I is a minimal parameter reduction of m, its two degree-one initial forms are independent (they generate an irrelevant-primary ideal in gr_m R of dimension two), so h=v-2. Thus d>4 implies d<=4+2(h+1)-1=2v+1. More generally the monomial count H_i<=binom(h+i,i) bounds each complementary delta by the smaller-index H_i, giving the exponent floor((L-1)/2). The leading lower coefficients from the earlier asymmetry theorem are unchanged: ((b!)/(b+1))^(1/b) for even L=2b+2, and (2(b-1)!)^(1/b) for odd L=2b+1. We do not silently assert the earlier sharper additive constant D-2 in mixed characteristic.

## 4. CM mixed-characteristic upper construction

Use any complete regular local base A of dimension two with regular parameters x,y, residue K, and p=(x,y). In the CM two-family multiplication table of the earlier exact jet manuscript, replace K[[x,y]] by A and keep every structure constant 0,1,x,y,-x. Recall the table: terminal U=A^s with s=d-L+2, h ordinary low variables with at least s distinct monomials of degree a=L-2 (assign selected ones to E_i), and g driver variables with at least s+1 distinct monomials of degree L. Products within each lower family of degree below its terminal degree are formal monomials, selected terminal products are the specified E_i or the columns

    x E_0, y E_(i-1)-x E_i (1<=i<s), y E_(s-1).

All unselected terminal products, higher products, mixed-family products and positive-variable products on terminal rows vanish. Include scalar A. Associativity follows by degree and family, as in the pinned proof. The ring is complete, finite free over A, local with residue K, and CM. Its exact maximal-ideal powers are the pure blocks with coefficient p^[k-j]_+ for degree-j ordinary monomials, and on U

    p^[k-a]_+ U + p^[k-L]_+ J,

where J is the A-span of the columns. For k>=L, on Q_k=I m^k=m^(k+1), the boundary coefficient degree t=k+2-L is the degree-t image of the same homogeneous column matrix over gr_p A=K[X,Y]; higher degrees are unrestricted, lower degrees zero. Thus homogeneous coefficient splitting is NOT required. The binary cokernel has socle one-dimensional in degree e=s-1=d-L+1, penultimate dimension two with joint parameter multiplication injective to two copies of that line, and vanishes above e. This follows from its graded minimal resolution 0 -> K[X,Y](-s-1) -> K[X,Y](-1)^(s+1) -> K[X,Y]^s -> M ->0, or the cofactor computation in section 6 of the asymmetric manuscript.

All colon tests use only the single boundary layer of gr_p A. For k>=d, x multiplication is injective at the boundary quotient (which vanishes), giving (Q_k m:x)=Q_k. At k=d-1 the top class lifted to p^e U is outside Q_k but multiplied by all generators of m is inside Q_k m. For every c in m a nonzero penultimate linear combination killed by its scalar parameter-linear initial part, but not jointly by both parameters, lifts to a witness for failure of fullness: higher coefficient terms are already pure, and positive-variable products vanish on U. Therefore d1=d2=d3=d. The reduction recurrence starts precisely at L: the selected columns are order-one coefficients represented by degree-L products, whereas the terminal block of p m^(L-1) has order at least two. The parameter ideal is minimal by the dimension of gr_m and Nakayama as above. Counting variables gives v<=2+h+g=((L-2)!d)^(1/(L-2))(1+o(1)), and counting free basis elements gives multiplicity O_L(d). These prove the sharp mixed-characteristic CM asymptotic with section 2.

## 5. Integral diagonal-type tagged pairings: general Gorenstein exponent

The earlier tagged proof used a constant K-vector-space image and extended scalars to K[[x,y]]. In mixed characteristic there is no such coefficient embedding. Arbitrary 0/1 pairing matrices need not have free image or flat radical quotient over a DVR. We replace them by integral split matrices.

Let b=floor((L-1)/2), a=L-1-b, use s=d-b rows and s+1 linear binary columns as in section 4. Their cokernel has top e=s-1=d-b-1 and penultimate witnesses. Pad by free rows to M=m0^b, m0=ceil(s^(1/b)); use no additional nonzero column entries. Assign the M test monomials n_i by taking one variable from each of b private P groups of m0 variables, and multiply by a common P0 if a=b+1. Assign matching special tags t_i from b disjoint Q groups, one copied variable from each corresponding group. Their ordinary degrees are a,b. The special functional support consists of every t_i n_i (coefficient one), including padded rows. It is the entire rectangular family, not an arbitrary subset.

For the s+1 drivers z_j use independent original Z variables: take a common Z0, a squared variable from the first of b regular groups, and one variable from each remaining regular group. Choose the group size ceil((s+1)^(1/b)); distinct tuples give the distinct z_j of degree r=b+2. The high functional has lambda_1(z_j n_i)=f_(j,i) and zero elsewhere, where f_(j,i) are the lifted linear binary entries. It has no tag variables.

Cover all high pairs (factors of a high support) by the special n_i and nonspecial C:
* include all original monomials of degree <=a, except the entire special test type;
* only when L is odd (a=b), additionally include degree b+1 monomials with exactly one Z0 and P-degree <=b-1, and all pure regular-Z monomials consisting of the squared first-group variable and one from each remaining group.

In the second bullet one may include ALL such monomials with the described types, whether actually high divisors or not. For even L the high total degree is 2a+1 so an endpoint has degree <=a. For odd L the only uncovered split could be (b+1,b+1); exactly one side has the common Z0. If its P-degree<=b-1 take it; otherwise take the pure regular-Z side. All listed monomials are free of a special n_i divisor except n_i itself. Every proper divisor of each covered monomial or special is covered; full drivers are neither covered nor divisors of covered monomials. The low and central covers are unions of a bounded number (depending only on L) of monomial types specified by degrees in the variable groups, with the squared-one-variable condition in the pure regular-Z central type.

For each low nonspecial type of degree j<=a introduce a separate private copy of its original variable groups, and one private filler variable F. Assign to n of that type the tag equal to the full copy of n times F^(L-2j). This is defined since L>=2a. For odd central types containing Z0 take the tag to be the full copy of n/Z0 (degree b). Use a separate family for each group-degree type, and treat Z0 as a fixed exponent-one variable. For the pure regular central type copy the variable of the square only once, and copy every other variable once (degree b). All tags have degree L-deg n. All special and nonspecial tag families are disjoint between types, including fillers, so tags are incomparable under divisibility, because within a family they have equal degree and are distinct. There are O_L(s^(1/b)) variables altogether: the number of types is bounded in terms of L, and each original or copied group has size O_L(s^(1/b)). The constant functional lambda_0 is one on each support t_n n or t_i n_i and zero otherwise. Each nonspecial support has degree L, each special degree L-1. Let E be the free truncated polynomial algebra over A of total degree <=L+1; lambda=lambda_0+lambda_1 descends.

Here is the integral splitting proof. Use monomial basis rows and columns for Phi_0(v)(w)=lambda_0(vw). Partition source rows into:
1. Original-only v: any nonzero such row is indexed by a covered monomial or special because v divides a support's original part and the cover is divisor closed. It has a unique pivot coordinate at the full tag t_v (no other monomial source row can pair with t_v). These rows map into tests with full tag part, so their span is a split graph summand. Each row has its own fixed degree.
2. Source with full tag t_n or t_i as tag part, possibly with an original factor u: its only possible nonzero row is the coordinate e_(n/u) for u dividing n (similarly special). Outputs are original-only tests. Every divisor n' is itself covered or special, and its own tag row supplies this coordinate. The maximum source degree for e_n' is L-deg n' for nonspecial, and b for special. For the latter only its own special support is divisible by n'. Thus these are split coordinate rows with the indicated maximum degrees.
3. Proper nonempty part of a tag, not a full tag: it can only pair against a proper nonempty tag part from the SAME private family. Within that family the support condition is equality of copied exponents to original exponents, except for the square group (original exponent twice the copied exponent), fixed group-degree totals, and fixed exponents of filler and common variables. For each monomial row record its exponent differences original minus the appropriate copy multiples, group-degree totals (original and copy separately), and exponents of fixed variables. Include forbidden variables with required total zero. Two monomials pair with value one exactly when these signatures sum to the fixed support signature. Thus each nonzero row class is an all-ones vector on its complementary class of columns. Distinct nonzero row classes have disjoint column supports and a unit pivot each. They span a free direct summand, with maximal degree of any supplying source row giving its flag degree. This argument also applies to the special full rectangular type, where each group contains one matched pair and possibly P0. If a monomial contains tags from multiple private families its row is zero.

The three row classes have disjoint target column classes (full tag, original-only, proper tag). Thus the constant image is free and a direct summand over A, and the image of the degree filtration has an adapted free basis with pure powers p^[k-j]_+ (in class 3, identical rows at different degrees simply use the greatest such degree). This proves the integral freeness that could not be inferred merely from the coefficients being 0 and 1.

Apply the invertible target shear of the asymmetric manuscript: subtract from original test coordinate w the sum lambda_1(nw) times the test coordinate at t_n over covered and special n, fixing all tag tests. Incomparable full tags give the exact pivots. On a covered original row or tag-containing row the result is its constant row; on any uncovered original row its residual is a linear combination of covered pivot coordinates, by the pair cover. Therefore the image is exactly the split constant image. Its kernel is an ideal because the pairing is associative; G=E/ker Phi is free over A. The splitting survives reduction modulo p, and the quotient pairing in the fiber is perfect; the local Artin fiber has one-dimensional socle by the orthogonal-complement criterion. Hence G is Gorenstein, local complete and of dimension two. A embeds by the unit pairing value. In particular for A=V[[y]] this is characteristic zero with positive-characteristic residue field, not an equal-characteristic lift.

For nonspecial n, a residual term from a source v at degree t has coefficient in p because deg(v)+deg(n)=L+1. Its filtration contribution p^[k-t]_+ p lies in p^[k-(L-deg n)]_+, already supplied by its unchanged tag row. Hence subtract it inside the filtered span. The only remaining residuals are the full driver rows z_j (which have zero constant row) with residual column f_j on U=span e_ni. This block is independent of every other block and has constant flag degree b. Thus EXACTLY

    (m^k)_U=p^[k-b]_+ U+sum_j p^[k-r]_+ A f_j,
    all other blocks pure p^[k-j]_+ with j<=L.

The tag for 1 has degree L and nonzero pivot, so the recurrence begins exactly at L. The parameter ideal is minimal as in section 4. When k>=L, Q_k=m^(k+1) on U has boundary t=k-b, whose initial-coefficient subspace is the degree-t column image in gr_p A=K[X,Y]; all higher degrees pure, all smaller degrees zero. This statement remains valid for any homogeneous column degrees q_j with driver degree r_j=b+q_j+1: all delayed terms start at precisely t. The padded free rows cause no problem since x is injective on the free graded summands.

For k>=d, x induces the required injectivity in the boundary quotient by the binary resolution plus free rows, giving (Q_k m:x)=Q_k and consequently all three fullness properties. At k=d-1 the top class of degree e is outside Q_k and its parameter products are in Q_k m. Since E_i is represented by its tag t_i, multiplication by a positive variable is zero except for an original variable dividing n_i, in which case the row is e_(n_i/u), of pure flag degree L-(a-1)=b+2. Thus the top lift of order e=d-b-1 multiplied by positive variables lies in m^(d+1). Similarly the penultimate lifts of order e-1 multiplied by positive variables lie in m^d. For any proposed fullness witness c in m, write its lift as scalar in p plus positive-variable multiples. Choose a nonzero combination of the two penultimate classes killed by its scalar initial linear form, but not by all parameters. Lift it in p^(e-1) U. Higher coefficient errors have order >=e+1 in the product and already lie in the pure layer. This witnesses failure of (Q_k:c)=(Q_k:m); the top witness excludes weak and m-fullness. Therefore all literal indices are d. No homogeneous splitting of A is used; only its associated graded polynomial ring. The generator count proves the claimed Gorenstein upper exponent. All variable images are nilpotent, and some are nonzero, so no domain claim.

## 6. Integral economical tags at L=4

To attain the sharp leading coefficient in mixed characteristic, use b=1,a=2 and the quadratic/linear columns of section 6 of the asymmetric manuscript. Choose s+1=ceil(d/2) with q_j in {1,2} summing to d, giving binary socle degree e=d-2 and penultimate dimension two. Pad rows to M=ceil(sqrt(s))^2=s+O(sqrt(s)), all unused rows free. Special original tests are ALL products P_i P'_j from two disjoint groups of ceil(sqrt(s)) variables; each special tag is a distinct single variable Q_(i,j). Hence there are M leading variables, and O(sqrt(s)) original P variables.

For the degree-two columns, choose drivers consisting of one variable from a special Z pool of ceil(s^(1/10)) variables and a cubic monomial in a disjoint regular Z pool of O(s^(3/10)) variables, large enough to have at least s+1 distinct such drivers. For the possible degree-one column choose a cubic in a separate private family of O(s^(1/3)) variables. High support degrees are six and five respectively. Nonspecial C consists of ALL original monomials of degree <=2 except the entire special P cross-product type; also central degree-three monomials from highest supports with one special Z factor and P-degree <=1, or pure regular-Z cubics. Again one endpoint of every high pair belongs to the cover or is special, no nonspecial contains a special divisor, and full drivers are outside the cover and not divisors of it. There are O(s^(9/10)) central monomials: pure regular cubic gives exponent 9/10; one special factor, one P, one regular gives exponent 1/10+1/2+3/10=9/10; one special with two regular gives 7/10. Use an individual distinct degree-one tag for each central monomial (no proper nonempty tag part). For low types use the integral full-copy construction with filler F^(4-2j), separating types by group degrees, with O(sqrt(s)) copy variables altogether. The special and central tags are all linear and distinct; for them the splitting proof has only original and full-tag rows. All low types are complete, so their proper-tag matrices split by the same signature argument. Degree-three central supports do not contain any special degree-two monomial. Take E truncated above degree six.

The shear and filtration proof in section 5 now uses q_j=1 or 2, r_j=q_j+2, so the common boundary remains k-1. The nonspecial residual absorption uses the general inequality p^[k-deg v]_+ p^q subset p^[k-(L-deg n)]_+ whenever deg v+deg n=L+q. All the upper and failed colon tests therefore work without modification, with d=e+2. The total variables are at most M+O(s^(9/10)), giving v<=d/2+O(d^(9/10)). The rank is O(s): the low cover contains O(s) monomials, the central cover O(s^(9/10)), and the special M=O(s); each constant support has bounded degree and hence bounded number of divisors, bounding the rank of the constant image. This proves the leading coefficient in every mixed-characteristic residue field and the stated multiplicity bound. Section 3 gives v>=(d-1)/2, sufficient for the sharp asymptotic.

## 7. Scope and reproducibility

This is a proof-level contribution, not an experimental verification. Sections 2-3 are characteristic-free and require no coefficient section, pencil normal form over an Artin ring, or unsupported flatness assertion. Sections 4-6 use explicit finite multiplication and pairings over a complete regular local base, including Cohen rings. The generic-line bound differs from the earlier equal-characteristic bound by one in the positive-gap additive term; the exact optimal constant at L>=5 and finite-d optimum at L=4 remain open. We do not infer normality, reducedness, or a separable domain deformation from these constructions.

The prior RR stability-index identity and the exact Rees jet are credited as in the pinned manuscript. A scoped search also located Mandal–Priya, Bounds on the Ratliff–Rush index and Castelnuovo–Mumford regularity, J. Algebra 700 (2026), 545–574, DOI 10.1016/j.jalgebra.2026.04.005, concerning bounds via Hilbert coefficients, and literature on algorithms for RR closure. This is not a comprehensive priority check; the new two-chain and generic-line arguments need independent review, as do the integral diagonal-type construction and sharp mixed-characteristic claims. No new original conjecture count.
