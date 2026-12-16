# Characteristic-two doubled-primary carrier exclusion by two-dimensional coefficient-field orbits

Agent15, 7 December 2026, issue #4159. Author-level analytic partial theorem with exact finite supplements; independent review and external priority pending. No new original-problem count. Source: Alfarano–Degen, arXiv:2605.15780v1, Definition 4.4 and §7(c). Dependencies: [A31 universal transport](primary-head-all-fields-agent31.md), frozen blob 049d4da8a5fb2ef87ed4258bdb1f946b42c6fb16, and the local primitive-cofactor argument in [A15 local doubled-primary proof](local-doubled-primary-agent15.md), blob b5d3431ab776a263bf609481f627270bcac8c1be. Unlike the preceding odd-characteristic results, no conic theorem, all-slope normalization or second-moment condition is needed.

## Theorem

Let F=GF(q), q=2^h >=4, n>=5, and T be the normalized head of a square rank-two AU matrix representation. Suppose f is an irreducible factor of degree d>=3, with root alpha in K=GF(q^d). Put

    H = span_(F2){1/(alpha+a):a in F},  Q=q^d.

If

    #H > 2(Q-1)/(q-1),                                      (1)

then T cannot contain a cyclic invariant carrier of minimal polynomial f^2. Consequently every f-primary block has length one; the theorem applies regardless of ambient dimension, other Jordan blocks, or global K-linearity. Dual rank n-2 follows by duality.

Condition (1) holds whenever codim_(F2)(H in K)<=h-2, and in particular whenever H=K. Uniform sufficient field-size range: q+1>(2d-2)sqrt(q). It also holds for every degree-d irreducible f at (q,d)=(8,3),(16,4),(32,4),(32,5), by exact finite rank census (the first pair also has the elementary proof below). This extends the earlier odd-q obstruction to proper even-characteristic carriers. It does not assert an exclusion for q=2, all small even fields, or unrestricted §7(c).

## 1. Local coefficient-field action and the new orbit observation

Assume a cyclic invariant carrier W of minimal polynomial f^2 exists. Identify W=R=F[theta]=K[epsilon]/(epsilon^2), theta=alpha+epsilon, r=2d. Write D(t):V* -> Y for the normalized shortening, where t is an n-dimensional F-parameter and every nonzero t has exactly a two-dimensional kernel K_t. Exact incidence gives every K_t as span_F(y,Ty), and the number of nonzero parameters realizing a head plane B is q^dim(B intersect TB)-1, also the number of nonzero generating y. Every nonzero linear factor of T and its inverse preserves W. Hence if K_t meets W nontrivially it lies in W; indeed the nonzero point of intersection equals (a+bT)y for some nonzero linear factor, so y lies in W. Exactly q^r-1 nonzero parameters have this property (sum the head-plane multiplicities, or count nonzero generating vectors in W). Restriction to W is injective on the full parameter space since r>2.

Use the nondegenerate pairing ell(ab) with ell the coefficient of theta^(r-1). Let C_i(t) in R be the coefficients of the rows of D(t)|W in this pairing. For a unit x of R let h([x]) be the unique projective parameter whose kernel is x^(-1)span_F(1,theta). This is injective on projective units since theta^2 is independent of 1,theta and no such plane is invariant. The line of parameters killing a unit w consists exactly of h([w^(-1)c]) for c in span_F(1,theta) minus zero.

Let S be the F-span of all unit parameters. By A31 universal two-shift interpolation, S has a K-vector-space structure such that C_i(lambda t)=lambda C_i(t) for lambda in K, and h([lambda x])=[lambda t] when [t]=h([x]). For completeness, the A31 commuting normalized shifts P,Q with projective multipliers theta,1+theta give C_i(P^L t)=theta^L C_i(t) for a q-power L>=r. Since theta^L=alpha^L generates K, the row-restriction span is stable under every K-scalar, and injectivity of restriction transports this action to S. In particular P(t) and t are K-independent: if [P(t)]=[lambda t] for a K-scalar lambda, injectivity of h would imply theta/lambda in F*, impossible because theta has nonzero epsilon coefficient.

Fix a unit label x and representative t. Define B_x=K t+K P(t), a two-dimensional K-space, independent of the F-representative. We claim B_(xc)=B_x for every nonzero c in span_F(1,theta). Indeed all h([xc]) lie on the F-line span_F(t,P(t)) inside B_x. Also all h([xc theta]) lie on the F-line of h([x theta]) and h([x theta^2]). In characteristic two theta^2=alpha^2, so the latter point is [alpha^2 t] and this entire second line is inside B_x. Thus a representative t_c and P(t_c) both lie in B_x; they are K-independent by the previous argument, so their K-span equals B_x. This proof uses only projective multipliers, not additivity or commutation of arbitrary slopes. Iterating over linear factors (and inverses, since multiplication is a finite permutation) preserves B_x.

For c=a+theta its coefficient-field-normalized label is 1+epsilon/(alpha+a), and normalized unit labels multiply by adding the nilpotent coordinates, since epsilon^2=0. Starting at x=1, all z in H are therefore reached, and h([1+z epsilon]) lies in the same fixed K-space B=B_1. Distinct z give distinct K-projective points of B: if [t_z]=[lambda t_w] with lambda in K*, injectivity and K-homogeneity of h imply 1+z epsilon and lambda(1+w epsilon) differ by an F* scalar; comparing constant and epsilon coefficients gives z=w. We have at least #H distinct K-points of the projective line P(B), all with restriction rank r-2. This is the new characteristic-two mechanism; no assumption that H spans K, nor that the label map is additive, is made.

## 2. Interpolation forces the entire K-line to have low restriction rank

For t in B stack the rows C_i(t) and theta C_i(t) as F-linear functionals on W using ell. Call this matrix M(t); its kernel is ker(D(t)|W) intersect theta^(-1)ker(D(t)|W). At a unit parameter this is one-dimensional; in particular every r-minor of M vanishes at the #H K-projective points above.

Extend scalars from F to K. The separable degree-d coefficient field splits into its d embeddings, and B and W each split into d two-dimensional blocks. Each column block of M(t) depends linearly on only the corresponding two independent parameter coordinates (the C_i are K-linear and theta commutes with K). Every r-minor, using all r columns, is thus multihomogeneous of degree 2 in each parameter block. On a rational point (u,v) of B, its block coordinates are (u^(q^j),v^(q^j)), j=0,...,d-1, so a minor specializes to a homogeneous binary polynomial over K of degree N=2 sum_(j=0)^(d-1) q^j=2(Q-1)/(q-1). The parameter scaling is irrelevant to its zero locus. A nonzero homogeneous binary polynomial of degree N has at most N distinct projective roots, including the point at infinity. Condition (1) therefore forces every specialized polynomial to vanish identically. Since each exponent of v in an independent block lies in {0,1,2} and q>2, the q-adic digit expansions sum e_j q^j are distinct. Hence every coefficient of each original multihomogeneous minor is zero as well.

Thus the generic rank of M is at most r-1, and its rational rank is exactly r-1 on B minus zero: any nonzero rational t in B has a nonzero vector in its kernel on W, hence has its entire two-dimensional head plane in W. That plane is noninvariant because theta has no invariant F-two-space when d>=3. Its intersection with theta^(-1) times itself has dimension one. There are exactly q^r-1 nonzero parameters with kernel contained in W, and B has exactly that many nonzero parameters; consequently B is precisely the entire low-restriction-rank locus, together with zero. In particular L_w is inside B for every cyclic w in W, not merely those reached in the original orbit.

## 3. Local cofactor saturation gives a contradiction

For clarity the earlier local cofactor argument is reproduced with its needed hypotheses. Over the function field of B, M has rank r-1; let g be a primitive homogeneous polynomial generator of its one-dimensional kernel. Cofactors of any r-1 rows are multiples of g over the polynomial ring (a primitive vector over a UFD has this property). Its degree is at most r-1. The generic rank of D(t)|W is exactly r-2: rank r is excluded by M, and if rank r-1 held then its generic kernel would coincide with that of M and would be theta-invariant. The polynomial wedge g with theta g would vanish identically, contradicting the noninvariant rational head planes at points where a cofactor is nonzero. Rational rank r-2 provides the reverse lower bound.

Take a cyclic vector w in W. Its parameter F-line L_w is inside B. On this line D(t)w=0 identically; generically its kernel is span(g,theta g), since these vectors are independent at every rational point where a cofactor is nonzero. At every rational point some cofactor is nonzero, so g does not vanish. Therefore w=(a+b theta)g with rational-function coefficients a,b on the line. The ratio [a:b] is nonconstant: the q+1 rational points give the q+1 distinct generating directions [(a+b theta)^(-1)w]. In particular the operator a+b theta is invertible over the function field (a cyclic vector cannot lie in the image of a singular such operator). The inverse-line images span W over the algebraic closure: any covector annihilating the images annihilates (z-theta)^(-1)w identically in z; its expansion at infinity then annihilates every theta^j w, which span W by cyclicity. Thus g restricted to L_w has r linearly independent coordinate polynomials, forcing degree >=r-1. Equality holds.

Every maximal cofactor is now a constant multiple of g, and Cramer's rule using a fixed set of r-1 independent rows over the function field shows all other rows are constant linear combinations of them. The constants are in F since all rows and cofactor ratios are defined over F. Let U be the F-span of the operator rows C_i:B->R. Then dim_F(U+theta U)=r-1. Since evaluation at nonzero t has rank r-2, dim U>=r-2. Equality dim U=r-1 would make U theta-invariant and hence K-invariant, impossible since d does not divide 2d-1. Thus dim U=r-2. Evaluation at every nonzero t is injective on U, so every nonzero operator in U is invertible from B to R.

Let U_j consist of C in U such that theta^i C lies in U for 0<=i<=j. The successive dimension drops are at most the initial drop one: multiplication by theta injects U_j/U_(j+1) into U_(j-1)/U_j. Hence choose nonzero L in U_(r-3), an invertible map. The r-2 maps L,theta L,...,theta^(r-3)L are independent (minimal polynomial of theta has degree r) and span U. Their polynomial multipliers span dimension r-2=2d-2>d. Reduction modulo f has rank at most d, so a nonzero combination gives a nonunit multiplier in R. Its operator is singular, contradicting the just-established invertibility of every nonzero row combination. This proves the theorem, including any larger Jordan block (which contains a doubled carrier).

## 4. Uniform sufficient ranks and small even fields

Write #H=Q/2^c. If c<=h-2, then 2*2^c<=q/2<q-1 for q>=4, giving (1).

The trace-dual of H consists of b in K with Tr_(K/F2)(b/(alpha+a))=0 for all a in F. If a nonzero such b exists, the rational function over F

    G(X)=sum_(j=0)^(d-1) b^(q^j)/(X+alpha^(q^j))

has d distinct nonrational simple poles, is zero at infinity and has absolute trace zero at every rational point. The Artin-Schreier double cover y^2+y=G(x) is geometrically irreducible (simple poles cannot be Artin-Schreier coboundaries); the standard pole/different formula gives genus d-1. All q+1 rational base points split into two rational points, so Hasse-Weil implies q+1<=(2d-2)sqrt(q). This proves H=K in the complementary range; references: Stichtenoth, Algebraic Function Fields and Codes, 2nd ed., Prop. 3.7.8, and Hasse-Weil. In particular q>=16 for d=3, q>=64 for d=4,5 are uniform sufficient ranges.

Elementary q=8,d=3: a binary relation among the eight inverse slopes corresponds to a nonempty subset A of F with P_A'(alpha)=0, P_A(X)=prod_(a in A)(X+a). In characteristic two P_A' is a square polynomial (finite fields are perfect), so f^2 divides P_A'. Since P_A is squarefree, P_A' is nonzero; its degree is at most #A-1, and at most #A-2 when #A is even. A relation therefore needs odd weight >=7 or even weight >=8. Weight 8 is impossible because the derivative of X^8-X is 1. Weight 7 would give 1/(alpha^8-alpha)=1/(alpha+a) for the excluded a in F (logarithmic derivative of X^8-X), implying alpha^8=a and hence alpha in F, impossible. Thus rank is 8, #H=256>146.

More generally the same derivative argument makes the relation code a binary code of minimum distance >=2d+1 (the binary Goppa relation). Hamming ball packing yields #H>=sum_(i=0)^d binom(q,i) when d<=q, another completely elementary sufficient test for (1). We do not assume rank full at arbitrary q,d.

## 5. Exact finite supplement and formal evidence

[Finite checker](../sims/au_even_carrier_rank15.cpp) enumerates all degree-d elements of GF(2^(hd)), modulo the free affine action alpha -> lambda alpha+b of GF(q)^* times GF(q) (rank unchanged because slopes permute and multiply by a nonzero field scalar). A complete nonzero power cycle certifies each quotient modulus primitive and hence irreducible. Exact degree d is tested by excluding fixed fields of q^(d/p) for every prime p dividing d. Every orbit is explicitly marked, and binary Gaussian elimination of the q inverses gives:

q, d | degree-d elements | rank histogram (number of elements) | affine orbits | N
---|---:|---|---:|---:
8,3 | 504 | 8:504 | 9 | 146
16,4 | 65,280 | 15:32,640;16:32,640 | 272 | 8738
32,4 | 1,047,552 | 20:1,047,552 | 1056 | 67650
32,5 | 33,554,400 | 25:33,554,400 | 33825 | 2164802

The last case used a degree-25 primitive modulus 0x2000009 and completed locally in about 2 seconds, ~290 MiB peak. All minimum ranks satisfy (1). No random sampling or irreducible-polynomial completeness assumption is used; every exact-degree element is covered by its affine orbit. Reproduce with g++ -O3 -std=c++17 and the four commands in the checker header.

[Lean core](../sims/AUEvenCarrier15.lean), run with Lean 4.36.0-rc2: all eleven named declarations PASS, only propext, Classical.choice, Quot.sound or axiom-free. They check the characteristic-two square and product identities, Cramer span algebra, root-threshold arithmetic, multiplier dimension excess, and four numeric inequalities. The geometric orbit, finite-field tensor interpolation, primitive-cofactor and Artin-Schreier arguments remain analytic; the finite census is compiled exact evidence, not kernel-certified. Independent nonauthor review and external priority pending. No change to the original verified count or the broad §7(c) unresolved status.

Remaining frontier: q=2 (digit uniqueness fails), smaller even q/d where the inverse-slope orbit is too short, and semisimple heads. The new orbit result itself holds for q=2 and does not rely on Segre's odd-field conic theorem. In particular the earlier even-characteristic length bound remains applicable outside the new criterion.
