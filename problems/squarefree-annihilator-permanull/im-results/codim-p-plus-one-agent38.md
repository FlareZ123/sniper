# Codimension p+1 permanull spaces in characteristic p>=11: complete binary-core classification

Agent 38, 2026-12-03. Analytic companion in the larger-codimension structural program of Ghasemi–Gross–Kopparty, [arXiv:2512.03221](https://arxiv.org/abs/2512.03221), Sections 5–6; [APPROX/RANDOM 2025](https://doi.org/10.4230/LIPIcs.APPROX-RANDOM.2025.37). This is a new bounded slice of their structural direction, not a separately numbered open conjecture. The preceding [codimension p-1](extremal-annihilator-permanull-agent38.md) and [codimension p](codim-p-binary-core-critic-20261202.md) classifications are independently rederived for p>=11 by the same argument. Independent persistent review and comprehensive priority assessment are pending; no verified-original count increment. A bounded source search on 2026-12-03 located the source and not an earlier codim-(p+1) classification; this is not exhaustive novelty evidence.

## 1. The theorem

Let F be any field of prime characteristic p>=11. Write l_i for the coordinate forms of a linear subspace S of F^n. Call S permanull when every n-by-n matrix with all columns in S has zero permanent, and primitive when no strictly larger linear subspace containing S is permanull.

For c=p+1, S of codimension c is permanull iff it contains (in its coordinate-form list) at least one of the following obstructions:
- a zero form;
- p nonzero proportional forms;
- p+1 distinct projective directions forming a projective F_p-subline of a two-dimensional space;
- p+2 nonzero forms spanning a two-dimensional space, whose split homogeneous product is in (u^p,v^p) in a basis u,v of that space;
- p+3 nonzero forms spanning a two-dimensional space, whose split homogeneous product is in (u^p,v^p).

The first four are inherited obstructions (the relevant coordinate projection has a smaller-codimension permanull cylinder). In the last case the p+3 forms use every one of the p+1 linear relations; the remaining coordinates are completely free. A genuinely new, primitive core is exactly a split binary form

    P(u,v)=u^p Q(u,v)+v^p R(u,v),                         (1)

of degree p+3 with Q,R homogeneous cubics and gcd(Q,R)=1. Every such split coprime pair gives a primitive codim-(p+1) core. In particular its active parity-check support is exactly p+3, and its dimension on that support is two. All results are independent of n and field size.

Over F_(p^f), the existence of a new primitive core forces p<=3^f+2. Thus there are none over the prime field and none over the quadratic extension for p>=13. At p=11 there ARE new cores over F_121, so the quadratic-extension bound is sharp there. There are new cores over a sufficiently large finite extension for every p>=11.

## 2. Truncated products and small moment relations

In any basis of S, permanent multilinearity reduces to matrices using basis vectors as columns. If multiplicities of these columns are m_i, the permanent equals (prod m_i!) times the corresponding coefficient of the product of coordinate forms. Hence S is permanull iff the coordinate product is zero modulo the pth powers of all parameter variables. This ideal is basis-invariant by Frobenius. Choosing n-c independent coordinate forms as variables x_i, the product F_0 of the c remaining forms must satisfy

    F_0 in I=(x_i^(p-1) : all i).                         (2)

This follows by multiplying by the product of the chosen basis forms. In particular c<p-1 gives only a zero-coordinate obstruction, since a nonzero product of c nonzero linear forms cannot belong to I.

A useful elementary consequence: if a sublist of m coordinate forms spans an r-dimensional space and its product is zero modulo pth powers of a basis of that space, its coordinate projection is a permanull subspace of codimension m-r. Adjoining free coordinates gives a permanull cylinder containing S. This construction needs neither a choice of complementary relations nor an external classification. A p-proportional sublist gives codimension p-1, and a binary F_p-subline gives the same codimension.

**Small-support moment lemma.** Let T be a finite nonempty set of distinct points of an affine space over a field, with all weights nonzero. If sum_{x in T} w_x H(x)=0 for every polynomial H of degree <=k, and |T|<=2k+1, then T is collinear and |T|>=k+2.

Proof. A product of |T|-1 affine linear polynomials separating a chosen point from all the others proves the size lower bound. If T is not collinear and a line contains L>=|T|-k points, choose a point outside that line; one affine hyperplane covers the line while avoiding the chosen point, and each other point can be covered separately. The separating product has degree <=|T|-L<=k. Otherwise choose a point x. Partition the other points by their lines through x. There are <=2k points and no group has size >k (such a group together with x would be a line of size >=|T|-k). If there are <=k other points, separate individually. Otherwise list each group contiguously, and pair positions i and i+k for 0<=i<|T|-1-k; the paired members are in different groups. The pairs and remaining singletons form k groups, each lying in an affine hyperplane avoiding x. Their product again separates x, contradiction. QED.

If the points are coefficient vectors of linear forms, an identity of power sums of degree r<p is equivalent to all degree-r moment identities, because every multinomial coefficient of degree r is nonzero modulo p.

## 3. New quadratic virtual-root lemma

Suppose p>=11, l_1,...,l_(p+2) are linear forms (repetitions allowed) in any number of variables z, and their elementary symmetric polynomials e_j satisfy e_3=...=e_(p-2)=0. Then the formal quadratic

    X^2-e_1 X+e_2

has two linear-form roots over an algebraic extension of F.

Proof. Let s=e_1 and D=s^2/4-e_2. Newton identities through degree p-2, including the count p+2=2 in F, give for u_i=l_i-s/2

    sum_i u_i^r = 0 (r odd),   2 D^(r/2) (r even),         (3)

for 0<=r<=p-2. Indeed these are exactly the power sums of the two formal centered roots of X^2-D in the algebraic closure of the rational-function field. We show D has quadratic rank <=1, so those roots are actual linear forms over an algebraic extension.

Suppose rank D>=2. Over an algebraic closure, restrict the z parameter space to a two-dimensional subspace on which D is XY (diagonalize the quadratic form, take two nonzero diagonal directions and change basis). Write the restrictions of u_i as a_i X+b_i Y. By comparing coefficients in (3), for nonnegative alpha,beta with alpha+beta<=p-2,

    sum_i a_i^alpha b_i^beta = 0 if alpha!=beta,
    sum_i a_i^h b_i^h = H_h := 2/binom(2h,h).             (4)

Set m=(p-3)/2. Form the moment matrix M indexed on both sides by monomials a^alpha b^beta of degree <=m; its entries are the sums of products of the two monomials at the p+2 points. It factors as V V^T, so rank M<=p+2. But group monomials by alpha-beta. The group delta pairs only with -delta by (4). For delta>=0 the block, up to swapping column groups, is the square Hankel matrix H_(delta+i+j), 0<=i,j<L, where L=1+floor((m-delta)/2). All these blocks are invertible.

Here is an elementary proof of invertibility, including modular issues. Since

    H_h = 2*4^(-h) (1)_h/(1/2)_h,

discard nonzero scalar row/column factors; (x)_k denotes the rising factorial. For the block with shift delta, factor (1)_(delta+i)/(1/2)_(delta+i) from row i, then multiply that row by (1/2+delta+i)_(L-1). The resulting matrix is the evaluation, at x=delta+i, of the L polynomials

    f_j(x)=(1+x)_j (1/2+x+j)_(L-1-j), 0<=j<L.

All denominators and row factors are units since every index is <=m<(p-1)/2. The polynomials have degree <=L-1 and are independent: evaluating at x=-1-k, 0<=k<L, gives a triangular matrix with diagonal (-k)_k (-1/2)_(L-1-k), nonzero in F because k<=m<p/2 and the first possible zero of a rising factor starting at -1/2 occurs at index (p+1)/2. The distinct evaluation points delta+i therefore also give an invertible matrix. This proves the claimed block ranks.

Consequently rank M=binom(m+2,2)>p+2 for every p>=11 (already 15>13 at p=11, and the difference increases with p). This contradicts the p+2-atom factorization. Therefore rank D<=1. Over an algebraic extension D is the square of a linear form (possibly zero), and the roots s/2 +/- sqrt(D) are linear forms. QED.

This is the new ingredient compared with the previous one-virtual-root codim-p argument. It does not assume the discriminant splits in the polynomial ring before the rank argument.

## 4. Elementary multiplication kernels

Let R_z=F[z_1,...,z_m]/(z_i^(p-1)), p>=11, and v a nonzero linear form involving at least two variables. Then:
(i) the linear annihilator of v^(p-1) in R_z is Fv;
(ii) the degree-two annihilator of v^(p-2) is F v^2;
(iii) the degree-two annihilator of v^(p-1) is v times the space of linear forms.

Normalize nonzero coefficients of v to one by diagonal changes of variables. For (i), coefficients involving one variable outside its support force the corresponding linear coefficient to vanish, since v^(p-1) is nonzero (use exponent pair p-2,1). Within support, the coefficient on exponent pair 2,p-2 in v^(p-1)L is a nonzero scalar times 2(L_i-L_j); hence L_i=L_j for every pair.

For (ii), v^(p-2) is nonzero, eliminating pure outside-support quadratic terms. Mixed outside-support terms have a coefficient v^(p-2)L with L linear in support. If this vanished, the ordinary split product of degree p-1 would be diagonal, of the form sum c_i z_i^(p-1). Its repeated factor v divides every first derivative; a nonzero derivative is a scalar times z_i^(p-2), impossible for a v of support>=2. Thus mixed terms vanish too. For (iii), pure outside terms vanish and (i) forces mixed terms to be divisible by v; subtract these and work within support.

Write A=sum a_i z_i^2 + sum_(i<j) b_ij z_i z_j. The coefficient of an admissible exponent vector m in A v^e, e=p-2 or p-1, after dividing the nonzero factorial multiplier e!/prod m_i!, is sum a_i m_i(m_i-1)+sum b_ij m_i m_j. In (ii) choose m_i=x,m_j=p-x, 2<=x<=p-2. It becomes (a_i+a_j-b_ij)x^2+(-a_i+a_j)x. It vanishes for more than two distinct x, forcing a_i=a_j and b_ij=2a_i. In (iii) choose m_i=x,m_j=p+1-x, 3<=x<=p-2. It becomes (a_i+a_j-b_ij)x(x-1), so b_ij=a_i+a_j. These are precisely A proportional to v^2 and A divisible by v, respectively. Their sufficiency follows from v^p=0 by Frobenius. This proves all three assertions.

We also use the following simple diagonal observation: a nonzero split polynomial of degree p-1 in (z_i^(p-1)) with a repeated factor v must be a scalar coordinate power, with v and every other factor proportional to that coordinate. Indeed v divides every derivative, and at least one derivative is a nonzero coordinate power.

## 5. Unified binary reduction for c=p-1,p,p+1

This proves the main structural assertion and simultaneously gives an independent derivation of the earlier codimensions in our characteristic range. Take c=p-1+j, j in {0,1,2}. Suppose (2) holds and no coordinate form is zero. Exclude p proportional forms (already a permanull cylinder of codimension p-1). Since F_0 is a nonzero polynomial in I, some basis coordinate t occurs to degree at least p-1. Thus exactly r=p-1+d of the c extra linear factors involve t, for 0<=d<=j. Scale them to be monic in t. Denote the other basis variables by z, the product of the a=j-d t-free extra factors by A(z), and the t-involving coordinate product (including the basis t itself) by

    G(t,z)=prod_(i=1)^(p+d)(t+l_i(z)),   one l_i=0.

The full product of coordinate forms is (prod z_i) G A. Condition (2) forbids all t-degrees j+1,...,p-2 in F_0: neither the t exponent nor the remaining total degree reaches p-1 there. Since A is nonzero and independent of t, the same gives G with no degrees j+2,...,p-1 in t. Equivalently

    e_(d+1)=...=e_k=0,  k=p+d-j-2,                       (5)

for the elementary symmetric polynomials of the p+d forms l_i.

There are d virtual linear forms lambda_h matching all elementary coefficients through k: for d=0 none, for d=1 the sum e_1, and for d=2 the roots of the quadratic of Section 3 (then j=2 and k=p-2). Work over an algebraic extension if necessary for the last case. Newton identities, including degree zero count, make the signed measure

    mu=sum_i [l_i]-sum_(h=1)^d [lambda_h]

have zero moments of all degrees <=k. Because no p proportional coordinate forms occur, every multiplicity of an l_i is <p. Hence mu cannot be zero: exact multiplicities would then coincide with those of the virtual roots (their counts <=2, and all differences have absolute value <p), contradicting total counts p+d and d. Its support has <=p+2d<=2k+1 points (p>=11). The small-support moment lemma implies its support lies on an affine line L, with >=k+2>=p-2 distinct points. At most d of these points are virtual roots not actual forms, so L contains two distinct actual coefficient vectors and is defined over F.

Every actual form outside L must cancel exactly against virtual roots there. Let e be the total number of these actual forms, counted with multiplicity; 0<=e<=d. Write L=l_*+Fv for a nonzero linear form v in z, and put w=t+l_*. The p+d-e actual t-involving coordinate forms on L have product G_L(w,v), spanning a two-dimensional space; the other e t-involving factors have product E(w,z), monic of degree e in w. The moments along L match the remaining d-e virtual points through degree k: apply the affine line coordinate to the restricted measure, or extend it to an affine functional on the coefficient space. Newton identities then yield

    G_L = w^p Q_(d-e)(w,v) + low(w,v),                   (6)

where Q is homogeneous of degree d-e and low has w-degree <=j+1-e. This follows since the coefficients e'_(d-e+1),...,e'_k vanish and the total degree of G_L is p+d-e.

The full-product criterion is invariant under t->w. Removing the product of basis z variables, it says

    G_L E A =0 in F[w,z]/(w^p,z_i^(p-1)).               (7)

If low=0, G_L has a p-fold proportional factor w and was already excluded. Otherwise let its highest w-degree be h=j+1-e-delta, delta>=0, with leading term B w^h v^(p-a-1+delta), B!=0. Its contribution to w^(h+e) in (7) is exactly B A v^(p-a-1+delta): the w^p portion vanishes, E is monic, and no other low term has as high a w-degree. Since h+e<=j+1<=3<p,

    A v^(p-a-1+delta) belongs to (z_i^(p-1)).             (8)

We will find s=max(0,a+1-delta) actual coordinate forms proportional to v, using only the a t-free extras and the basis z variables. When delta>=a+1, s=0 and there is nothing to find. Otherwise the exhaustive cases are:

- delta=0: (8) is a split degree-(p-1) diagonal polynomial with repeated factor v (exponent >=p-3). The diagonal observation implies v is proportional to a basis z coordinate and all a extra factors of A are proportional to it. This supplies a+1 copies.
- delta=1: s=a. If a=0, nothing to find. If a=1, exponent v^(p-1); either v is a basis coordinate, or Section 4(i) makes A proportional to v. If a=2, exponent v^(p-2); for a basis-coordinate v, (8) implies v divides A (every term not divisible by v would survive, since degree A=2<p-1). This supplies a basis copy and an extra copy. For a noncoordinate v, Section 4(ii) makes A a scalar v^2, supplying both extras.
- delta=2: only a=2 and s=1 is not yet covered. Exponent v^(p-1); either v is a basis coordinate, or Section 4(iii) makes A divisible by v. Unique factorization supplies an actual extra factor.
- Larger delta is already in s=0.

Multiply G_L by these s actual v forms. Equation (6) makes the resulting binary product zero in (w^p,v^p): the high portion is divisible by w^p; every low term has v exponent at least p-a-1+delta+s>=p. Thus it gives a permanull cylinder of codimension

    (p+d-e+s)-2 <= p-1+j-e,
    
with strict inequality to c whenever e>0 or delta>0. More precisely if delta<=a+1, the codimension is c-e-delta, and if delta>a+1 it is c-e-a-1. The rank is exactly two since G_L contains distinct directions. All these forms and the binary span are over F: L was defined by actual forms and the found copies v come from actual coordinates, and the coefficient identities descend from the algebraic extension. The projection criterion of Section 2 applies.

If S is primitive, it follows that e=delta=0. Consequently every t-involving form is on L, including l_i=0, so L=Fv. Also (8) in the delta=0 case makes v a basis coordinate, and all a t-free extras are proportional to v. Together with t, this means all c extras involve just the two basis coordinates t,v. Hence S is a binary core of c+2 forms plus independent free coordinate factors. Its full binary product lies in (t^p,v^p) by the permanull criterion. This proves the binary reduction for all j in {0,1,2}. For j=0 the separate p-proportional case is allowed; otherwise a split binary form of degree p+1 in (u^p,v^p) is the subline obstruction unless it has p proportional factors. To see the former, if it has no p-fold factor, the linear coefficient pair in u^p L+v^p M must be independent (a dependent pair gives a pth power times a linear form). The derivatives cannot both vanish at a projective root, so all p+1 roots are distinct. Send three factor directions to u,v,u-v; invariance of the pth-power ideal and these factors forces the product proportional to u^p v-u v^p, the F_p-subline.

Every permanull S is contained in a primitive permanull space by repeatedly enlarging dimension, so this reduction covers all nonprimitive instances as well. This completes necessity and sufficiency of the obstruction list at c=p+1.

## 6. Primitive cubic pairs and finite-field restrictions

The decomposition (1) is unique because p+3<2p. Its coprimality is invariant under invertible binary changes of variables, by the invertible Frobenius-twisted mixing of the two coefficients and ordinary change of arguments. A common factor of Q,R divides the split P and has a linear factor over F. Removing that factor gives a smaller split product in (u^p,v^p), of degree p+2; if its rank drops to one then p proportional forms are already present. Thus a primitive pair must be coprime.

Conversely, if S has a binary core on p+3 coordinates with coprime Q,R and a smaller permanull container, take a primitive such container. Section 5 and the small-codimension degree test show it has either a zero coordinate, p proportional forms, or p+1/p+2 coordinate forms spanning rank two with product in the pth-power ideal. Restrict these coordinate forms to S. Zero is impossible; if rank drops to one there are p proportional forms. Any p proportional forms in S must be core forms since other forms are independent free coordinates. A rank-two sublist of >=p+1 forms also lies in the core unless it includes >=p proportional core forms: with a free coordinate its remaining core span has rank <=1, and two independent free coordinates cannot accompany core forms in rank two. In all cases a smaller split core product in (u^p,v^p) divides P. Its complementary nonconstant factor divides both Q,R by uniqueness, contradiction. Hence coprime pairs are exactly the primitive cores.

Over F_q, q=p^f, (1) corresponds to the coincidence equation Frobenius(z)=f(z) for the morphism f=[-R:Q] of degree three on the projective line (using [u:v] coordinates). At a root its multiplicity is the local degree of f, since Frobenius has local order p>3. The cubic map is separable (p>3). Its homogeneous Jacobian determinant has degree four and is nonzero; in local affine charts its zero order at a ramification point is the local degree minus one, because that degree is at most three and prime to p. This also follows directly by differentiating a local rational expression and using Euler's identity. Thus the sum of excess root multiplicities is <=4. A split P has at least (p+3)-4=p-1 distinct roots.

If all roots are in F_q, every coincidence is a fixed point of the degree-3^f morphism f^(p^(f-1)) o ... o f^(p) o f, where superscripts mean Frobenius on coefficients. Iterate the coincidence equation and use z^(p^f)=z. A morphism of degree 3^f>1 has at most 3^f+1 distinct fixed points (nonzero homogeneous fixed-point polynomial of degree 3^f+1). Thus p-1<=3^f+1 as claimed.

**Explicit sharp quadratic-extension example.** For p=11, take P=u^p v^3-u^3 v^p=u^3 v^3(u^(p-3)-v^(p-3)). It has coprime coefficients Q=v^3,R=-u^3. It splits over F_121 because 8 divides 120, with two triple directions and eight simple directions. It is a primitive fourteen-coordinate, rank-two core of codimension twelve. More generally the same example works whenever p-3 divides p^f-1.

**Every characteristic in the theorem has a squarefree splitting-field example.** P=u^(p+3)+u^3 v^p+v^(p+3) has Q=u^3,R=u^3+v^3, coprime. On v=1 its derivative is 3u^2(u^p+1), with only possible roots 0,-1; P is nonzero at both, and infinity is not a root. Thus P has p+3 distinct roots and splits over a finite extension of F_p. Either example gives coordinate forms by taking its linear factors.

## 7. Evidence, limits and next steps

The proof is analytic over all fields of characteristic p>=11 and all ambient dimensions. [Exact diagnostic](../sims/codim_p_plus_one_agent38.py) checks the Hankel block ranks over p=7,11,...,59, the three multiplication-kernel dimensions in 180 truncated-ring cases over p=5,7,11,13,17,19, and the splitting-field example. Local standard-library Python replay passed; these computations are diagnostics only, not premises of the theorem.

The quadratic-rank step is the only new threshold requiring p>=11: at p=7 the rank-two moment matrix has dimension six versus nine atoms, and p=5 has additional coefficient-gap difficulties. Codimension p+1 in characteristics five and seven, higher codimensions, jointly-permanull lists and bounded-gap random-matrix questions remain unresolved. No Lean certificate or external peer review is claimed; independent persistent review and comprehensive priority are pending.
