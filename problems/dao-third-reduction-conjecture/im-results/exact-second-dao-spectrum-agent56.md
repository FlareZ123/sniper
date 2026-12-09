# Exact second Dao-number spectrum at fixed positive third gap

Agent56, 5 December 2026. **Author-level companion theorem**; independent mathematical reviews and external priority remain pending. The original maximal-ideal third-reduction conjecture was already internally verified; no additional original count is claimed.

## Statement

For every field K, dimension n>=3, L>=3 and d>L, the attainable values of the second Dao number among complete equicharacteristic Cohen–Macaulay local domains with residue field K, minimal parameter reduction I, r_I(m)=L and d1(I)=d3(I)=d are **exactly**

    {0, 2, 3, ..., d}.

All values have realizations finite free over A=K[[x_1,...,x_n]], with fraction field finite separable over Frac(A). In the Gorenstein subclass the construction realizes every t in [L,d]. It does not settle the Gorenstein values below L. Over finite fields we use the literal existence definitions of full and m-full ideals and the literal universal definition of weakly m-full ideals, not a general-element convention.

Notation: Q is full if Q:b=Q:m for some b in m, m-full if Qm:b=Q for some b in m, weakly m-full if Qm:m=Q. The three Dao numbers are the eventual thresholds for Q=I m^k, respectively m-full, full, weakly m-full.

## 1. Universal exclusion of the value one

Let (R,m) be any Noetherian local ring of dimension n with a parameter reduction I=(x_1,...,x_n) of m. The degree-one initial forms of the x_i form a homogeneous system of parameters in gr_m R: the reduction equality gives finite length of the quotient by their ideal. Since dim gr_m R=n, the n initial forms are linearly independent over R/m (otherwise fewer than n elements would generate an ideal of height n). Thus

    I intersect m^2 = I m.

Indeed if sum x_i a_i belongs to m^2, reduction modulo m^2 gives a linear relation on the residue coefficients a_i, which consequently all lie in m.

Suppose I m is full, witnessed by b in m. If b is not in I, any f in I:b belongs to m, since otherwise b is in I. Hence fb belongs to I intersect m^2=I m. Fullness of I m implies f m is contained in I m, so f belongs to I:m. Thus I:b=I:m. If b belongs to I, then every f in m has fb in I m, and fullness implies m^2 is contained in I m, hence equals I m. Now the maximal ideal of R/I is square-zero. If m=I then I is full trivially; otherwise any b' in m outside I has annihilator m/I in R/I, equal to the annihilator of its maximal ideal. In both cases I is full. Consequently I m full implies I full, and d2(I) cannot be 1.

For every Q, m-fullness implies fullness: if Qm:b=Q and f b belongs to Q, then f m b is contained in Qm and f m is contained in Q. Thus Q:b=Q:m. In particular d2<=d1 when d1 is finite. Under the theorem's hypotheses no d2 outside the displayed spectrum is possible.

## 2. Delayed-arm base model and common realization lemmas

Use the marked three-corner construction in [marked-three-corner-separation-agent56.md](marked-three-corner-separation-agent56.md), exact blob 221a543444f9762f42867c616d44647c469b6c98. Put e=d-L+1>=2 and M=2e+n. Its linear terminal map F_0:P->D has M independent degree-one columns, with P a free coefficient algebra of rank M over A, D free of rank M-1 after adding dummy rows. Its graded quotient D/J, J=im F_0, has finite-length torsion K(-e) and the kernel of multiplication by x=sum X_i is exactly that joint socle. Work in the parameter basis x,y=X_2,X_3,...,X_n and write p for its maximal ideal. The A-free commutative delayed model

    B=A*1 + sum_{a=1}^{L-1} P U^a + D

has products of arms below L using P multiplication, at L using F_0, above L zero. D kills all positive components. Its maximal ideal powers (k>=1) are

    m_B^k=p^k[1] + sum_{a=1}^{L-1} p^max(k-a,0) P U^a
          + (p^(k-1)D+p^max(k-L,0)J).

The preceding proof establishes r=L, d1=d3=d, d2=0, with witness x+U for fullness at k<L and x for k>=L. For later use, if k>=2 and k<L, the Qbase:(x+U) colon, Qbase=p m_B^k, has scalar coefficients in p^k and arm coefficients in p^(k-a) whenever a<k. At k>=L the Qbase:x colon has scalar order >=k, arm order >=k-a, and terminal order >=k-L+1. These lower bounds follow directly from the triangular scalar and arm equations in the preceding proof.

The arbitrary linear-map separable realization lemma from [separated-dao-numbers-sparse-torsion-agent56.md](separated-dao-numbers-sparse-torsion-agent56.md), exact blob 864b8acf1581bd3e1333959e4d9557757711d94e, Section 4, is used below also for maps other than the marked one. We record a stronger congruence property of its existing construction. For any exponent q, the deformation can be chosen with multiplication coefficients differing from B by multiples of x^q in A, not merely by p^q. In fact F' differs from F_0 by x^q times the identity on the first M-1 columns; the coefficient algebra is P=A[alpha]/(alpha^M+y alpha-x). The other corrections all contain H=y x^q D_0, where D_0 outside (y) clears the finitely many denominators in the integral y-DVR bases. In the field equation T^L+HT-H/B_ker=0, reduction of arm products beyond exponent L introduces H/B_ker or H. At exponent L, the scalar/arm error coefficients are multiples of H and the terminal coefficients are F'. Products involving H times the terminal rows have an extra H after expressing them in the R basis. All these coefficients therefore differ by multiples of x^q. The residue field and finite free basis are unchanged. This establishes the stronger congruence for arbitrarily large q with the same separable field construction.

Recall also the finite-jet transfer principle: two A-free local algebras with identified bases and tables equal modulo p^N have equal maximal-ideal submodules, and powers through N coincide exactly as submodules since they contain p^N. If N>d+2, equality/strictness for reduction at L transfer, and all later powers coincide by recurrence. All finite colon assertions at k<d, including universal failure for every b in m, depend only on tables modulo p^N because target ideals contain p^N. For k>=d, the explicit m-full witness x is a parameter and its multiplication and target submodules agree exactly. Thus all three eventual thresholds transfer. The parameter ideal is minimal since its fiber cone is K[X_1,...,X_n]. These facts apply over every field.

## 3. Low intermediate t: segmented duals (2<=t<L)

Let W=B^vee=Hom_A(B,A), with dual coordinates indexed by levels 0,1,...,L (level 0 scalar, levels 1 through L-1 each P^vee, level L D^vee). A positive arm of exponent a acts on the full dual from level c+a to level c (or from D^vee to level L-a, with a linear coefficient through F_0); D acts from D^vee to level 0. In particular all positive components strictly lower the index. The submodules of W formed by initial intervals of levels are B-stable.

Partition levels 0 through L-1 into consecutive intervals of length at most t, taking the first interval to be [0,t-1], and thereafter blocks of length t and a last shorter block if necessary. Put level L in a separate singleton interval. Let W_t be the associated graded module for this interval filtration, with the direct sum of the same A-free coordinate modules. Equivalently take the full dual action and kill every cross-interval map. This is genuinely a B-module, since it is an associated graded of a B-module filtration. D acts as zero, because its only positive dual map crosses intervals. On each interval [a,b], let c denote a level in the interval. Then for every q>=0,

    (m_B^q W_t)_c=p^max(q-(b-c),0) W_c.                 (1)

Here (m_B^q W_t)_c denotes the coordinate block and the full module is the direct sum of these blocks. For the inclusion, every positive factor decreases the level by at least one, so at most b-c factors act positively from that interval to c; the remaining factors have coefficients in p. For attainment, take repeated action by the unit-coefficient arm U from c+h to c, h=min(q,b-c). The maps are identities between P^vee levels, and the final map from P^vee to level 0, if present, evaluates at 1 in P and is onto A. Multiplying by the remaining parameters supplies the full indicated power of p. For the D^vee singleton the assertion holds because only scalar action survives.

Form E=B idealization W_t, that is, B plus the square-zero ideal W_t with multiplication (b,w)(b',w')=(bb',bw'+b'w). It is A-free local complete CM with residue K. Its maximal ideal powers are m_E^k=m_B^k direct sum m_B^(k-1)W_t for k>=1, by the idealization product. Formula (1) shows m_B^k W_t=p m_B^(k-1)W_t for k>=t, so E has reduction number exactly L, by the strictness in B.

The third threshold d and first threshold d are unchanged. For k>=d, m-fullness with x follows on the B part as before and on each dual part from (1), since exponents are then positive and increase by one. At k=d-1 the marked top witness h in D of order e fails weak m-fullness in B and kills W_t. Therefore it fails weak m-fullness in E, proving d1=d3=d.

### Fullness at every k>=t

Let Q=p m_E^k, with base part Qbase=p m_B^k and dual part Qdual=p m_B^(k-1)W_t. At each level c in [a,b], Qdual has exponent k-(b-c)>=1, by k>=t and interval length <=t. Use test element (x+U,0) for t<=k<L and (x,0) for k>=L. It is enough to show that for every f in the colon, f m_E is contained in Q.

First consider a pure W_t element w. If the test is x, its colon is immediately m_B^(k-1)W_t from (1). For x+U, work downwards inside each interval from the top level b. At c=b its equation x w_b in p^k W_b implies w_b in p^(k-1)W_b. Inductively the U contribution from c+1 already has order >=k-1-(b-c-1)=k-(b-c), which is the target at c; so x w_c in that target forces w_c to have order >=k-1-(b-c). The D^vee singleton has only x action. This gives exactly the same colon m_B^(k-1)W_t; the reverse inclusion holds since (x+U) belongs to m_B and m_B^k W_t=p m_B^(k-1)W_t. Its product by all m_B is contained in Qdual.

Next consider a pure B element f in the base colon by the chosen test. Fullness in B gives f m_B contained in Qbase. For f W_t contained in Qdual, its scalar order is >=k. An arm of exponent j can act within an interval only for j<=t-1<k; the base colon bounds give order >=k-j, which is at least k-(b-c) for a target c with source c+j<=b. The terminal part D kills W_t. Thus all of f W_t lies in Qdual. Because the testing element has zero W_t component, its entire colon splits into the two just treated. This proves Q:(test)=Q:m_E.

### Universal failure at k<t

For k=0 the dual part of p m_E^0=pE is pW_t; for 1<=k<t it follows from (1) that the scalar and level-one dual coordinates of Qdual both have target exponent one (their interval has top level t-1). Fix any proposed testing element (b,w) in m_E. Choose a nonzero constant covector phi at level one annihilating the constant coefficient of the first arm of b; this exists since M>1. The scalar action of b on phi lies in pW_1, and its only possible positive action is to level 0, where it also lies in pW_0 by this choice. Thus (0,phi) belongs to Q:(b,w). Choose a different first-arm coefficient with nonzero pairing against phi; its product has a nonzero residue at level 0 and is outside Q. This proves (0,phi) does not belong to Q:m_E. The universal non-fullness includes k=t-1; together with the upper argument it gives d2(E)=t.

### Realizing the segmented model by a complete domain

The square-zero idealization need not be a domain, so use a new weighted-dual lattice in the separable deformation from Section 2. Let N>d+2, let the interval index h(c) increase from 0 to v (including the separate D^vee interval), and choose deformation exponent q>=N(v+1). The resulting base domain R has multiplication matrix coefficients congruent to B modulo x^q. In Hom_F(Frac(R),F), F=Frac(A), take the A-lattice Lambda generated by x^(N h(c)) times every dual basis vector at level c of R. The original B-action coefficient from input c to output a vanishes for a>c; otherwise it is multiplied by x^(N(h(c)-h(a))) in the new lattice basis. This exponent is nonnegative, and if the intervals differ it is >=N. The correction terms in the actual R-action originally contain x^q; after changing weights their minimum exponent is q-Nv>=N. Therefore Lambda is stable under every R-basis element and hence under R, with table congruent modulo p^N to the segmented B-action on W_t.

The F-dual of the finite field extension Frac(R)/F is a one-dimensional vector space over Frac(R) under the transposed multiplication action (identify using any nonzero F-linear functional and the nondegenerate field pairing it defines). A common nonzero A-denominator embeds Lambda as an ideal C of R; multiplying all vectors by this scalar leaves the module action matrices unchanged. At the DVR of the base extension used in Section 2, T is a uniformizer, and eta^2+T eta+T is Eisenstein and separable in every characteristic. In this quadratic field extension set xi=x^N eta and

    R_t=R+C xi.

The relation xi^2=-x^N T xi-x^(2N)T, with T in R, proves closure (C is an ideal); C^2 is contained in C. The A-basis consisting of the R-basis and the chosen C-basis times xi is independent by the quadratic degree. In that basis the dual-dual product coefficients lie in p^N, and the base/module tables agree modulo p^N with E. Therefore the finite-jet transfer proves r=L and (d1,d2,d3)=(d,t,d), in a complete CM domain finite separable over F, over arbitrary K. Its rank is 2LM. For reference its embedding dimension is n+(ceil(L/t)+3)M-2: the base contributes n+2M-1, and W_t/m_B W_t is the sum of the top level of each interval, with ceil(L/t) copies of P^vee and one D^vee. No Gorenstein assertion is made for this segmented construction.

The endpoint t=0 is the original marked base realization. For t=L use its full canonical dual idealization and quadratic deformation, as in the marked proof; that gives even a Gorenstein domain.

## 4. High intermediate t: a direct sum of two different torsion modules (L<t<=d)

Keep the marked terminal module of socle degree e=d-L+1. Let s=t-L+2>=3. In addition take the compressed binary-chain module of [compressed-dimension-and-r3-torsion-agent56.md](compressed-dimension-and-r3-torsion-agent56.md), exact blob 6a959fbc39d625fce898eee2713f09cdb3022bd1, Section 1. Over K[X_1,X_2] use s rows e_0,...,e_(s-1) with columns

    X_1 e_0, X_2 e_(i-1)-X_1 e_i (1<=i<s), X_2 e_(s-1).

The quotient U has basis X_2^a e_i with a+i<=s-1, and X_1 acts by increasing a by one and lowering i by one (zero if i=0); X_2 increases a by one until the boundary. This follows by reduction with the displayed relations and the explicit commuting operators, as in the cited proof. Set U_0=K[X_1,X_2]e_1 with basis X_2^a e_1 (0<=a<=s-2) and X_2^a e_0 (1<=a<=s-1). For j>=3 add the column X_j e_1, so the resulting S-module is

    T_chain=(U tensor_K Z)/(U_0 tensor_K (X_3,...,X_n)Z),
    Z=K[X_3,...,X_n].

Its finite-length torsion is exactly U_0: U_0 is finite length killed by all X_j for j>=3 and the quotient by it is (U/U_0) tensor Z, on which X_3 is injective. The same quotient has x=sum X_i injective, since it is a polynomial module in X_3 and x is monic of degree one in X_3. Thus the x-kernel on T_chain lies in U_0, vanishes in degrees >=s, and at degree s-1 equals the joint socle there. The chain has s+n-1 independent linear relation columns. Use the block sum of marked and chain terminal maps, with total M'=2e+n+s+n-1 independent columns and enough dummy free rows to make rank M'-1. The coefficient algebra P now has rank M'; the delayed-ring power formula in Section 2 still holds verbatim.

The marked top witness gives failure of weak m-fullness at k=d-1. Since s-1<=e, the x-kernel of the combined terminal quotient vanishes in degree >=e+1; the upper m-fullness proof is unchanged. Hence d1=d3=d and r=L.

At k>=t, Qbase=p m_B^k=m_B^(k+1). In its terminal block the degrees relevant for Qbase:x versus Qbase:p are q>=k-L+1>=s-1. In these degrees the chain x-kernel equals the joint parameter socle (at s-1 the entire top is killed by all parameters, above it there is no x-kernel). The marked module has this equality in every degree. Below the terminal lower threshold minus one parameter multiplication is injective on the free coefficient module; above the full-block threshold all classes are permitted. Thus Qbase:x=Qbase:p on D, and the scalar and arm orders k,k-a imply all positive products meet the targets. So Qbase is full for every k>=t.

At k=t-1>=L, the terminal Qbase has lower threshold s-1, with J in that degree (since L>=3). In U_0 use h_0=X_2^(s-2)e_0 and h_1=X_2^(s-2)e_1, independent classes of degree s-2. Their nonzero images in degree s-1 satisfy

    X_2 h_0=X_1 h_1=h=X_2^(s-1)e_0,
    X_1 h_0=X_2 h_1=0,

with all X_j, j>=3, acting by zero. Every b in m_B has scalar linear part with a nonzero combination f of h_0,h_1 in its kernel. The scalar higher-degree terms kill f modulo J (their images have degree >=s), and all positive-arm products are zero on D. Hence b f belongs to Qbase, but some parameter product does not, since the two degree-one maps have zero joint kernel on this span. This proves universal failure of fullness at k=t-1 and d2=t in B.

For a Gorenstein realization take the full dual idealization B plus W. Its dual filtration is the full-dual formula of the earlier separated proof:

    m_B^q W=p^max(q-L+1,0)[1*]
            +sum_{a=1}^{L-1} p^max(q-L+1+a,0)(P U^a)^*
            +p^q D^*.

The reduction number, marked witness and upper m-fullness give the same r=L and d1=d3=d. For k>=t the base x-colon orders >=k, >=k-a, >=k-L+1 on scalar, arms, terminal respectively show that its product with W is contained in m_B^k W, exactly as in the full-dual argument of the marked proof. On W itself the x-colon is m_B^(k-1)W, so fullness holds. For k=t-1 the above f of terminal order s-2 acts on W only into p^(s-2)[1*]. This lies in m_B^k W since k-L+1=s-2. Therefore for every element (b,w) of the maximal ideal of the idealization the same choice of f gives (f,0) in Q:(b,w) but not Q:m. Thus d2=t also in the idealization.

Apply the arbitrary linear-map field realization lemma to the combined map, and its full canonical dual extension. These give complete separable CM and Gorenstein domains with ranks LM' and 2LM', respectively (and embedding dimensions n+2M'-1 and n+4M'-2). Their exact colon thresholds transfer as in Section 2. This covers all remaining t through d, including d itself.

## 5. Conclusion and scope

The exclusion and the four constructions (marked base, segmented dual, full canonical dual, marked plus binary chain) establish the entire CM spectrum and the stated Gorenstein subinterval. Every negative colon assertion uses an explicit witness for each proposed testing element. No random field choice, asymptotic approximation, computation, or characteristic assumption is required; the field-extension congruences are exact finite-jet arguments. No claim is made about optimal multiplicities, normal domains, n=2 when L>3, or the attainability of t<L in Gorenstein rings. In particular the segmented construction is not assumed Gorenstein merely because its underlying lattice has the same rank as the canonical module. Independent reviews of this new companion are requested, including the weighted-lattice deformation in Section 3 and the universal exclusion in Section 1.
