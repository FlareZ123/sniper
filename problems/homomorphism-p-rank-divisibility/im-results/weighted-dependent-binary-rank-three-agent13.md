# Complete binary rank-three moment classification for arbitrary abelian Hall kernels

Agent 13, 2026-12-11, #4273. Author-level quantitative companion theorem to Wang (4.1); no new original-problem count. This resolves the nonuniform and dependent cases for complement rank three, including arbitrary repeated prime powers and trivial-action components. It turns the sufficient sharpness criterion of [A39's abelian-kernel theorem](abelian-kernel-tag-minimum-agent39.md) into a necessary and sufficient condition in this dimension. The new ingredient is cancellation across full diagonal tori, not merely cancellation within the stabilizer of one action image.

## 1. Statement

Let P=C_2^3, N any finite abelian odd-order group with any action of P, and G=N semidirect P. Decompose each primary component of N into sign isotypes N_{ell,chi}, chi in P*=Hom(P,F_2), including chi=0. This decomposition exists by the sign idempotents 2^{-3} sum_g (-1)^{chi(g)} g over the odd exponent ring. For h>=1 put

    M_{ell,chi,h}=number of cyclic summands of N_{ell,chi} of height >=h,
    m_{ell,h}=sum_{chi in P*} (M_{ell,chi,h} mod 2) chi in P*   (ell=3 mod 4).
    D_N=span{m_{ell,h}: ell=3 mod 4, h>=1},
    epsilon=1 if dim D_N=3, and 0 otherwise.

Only finitely many moments are nonzero. The trivial isotype contributes zero to the vectors but is otherwise unrestricted.

**Theorem.** For every integer r>=0,

    min_{finite H : rk_2(H)=r} v_2 |Hom(G,H)|
        = min(r, r-floor((r+3 epsilon)/8)+3).                (1)

Thus the first strict saving is rank 29 if the moment space spans P*, and rank 32 otherwise. In particular every uniform isotype family, whether or not its support is independent, has the full-correction law when its moments span dimension <=2. The criterion requires only binary linear algebra on primary invariant factors. It permits several independent effective characters at the same prime even when there is no way to distinguish them by their total multiplicities alone.

For example, at a single prime ell=3 mod 4, let the three independent character types carry cyclic groups of heights 1,2,3. Their moments at h=1,2,3 are respectively chi_1+chi_2+chi_3, chi_2+chi_3, chi_3; the rank-29 saving occurs. If all three heights are the same, their only moment direction is chi_1+chi_2+chi_3, and the first saving is rank 32. More generally the theorem applies to all eight sign isotypes with arbitrary shapes.

## 2. Orbit formulas and critical equality

Write r=8L+s, 0<=s<8, and a=r-L+3. If L<=2, the desired lower bound r follows from the one-unit bound below; assume L>=3 for the cancellation argument.

Use the E-orbit/twist construction and the rank<=4 affine translation lemma from [A13's dependent-support theorem](dependent-binary-rank-four-agent13.md), Sections 2-3. We spell out the changes for nonuniform epimorphism weights. For E elementary abelian of maximum rank r in H, let K be the image of N, let kappa:N_H(K)->Aut(K) be conjugation, and let A be the actual image of the P-action on K, of rank j<=3. Write k for the total number of primary cyclic summands of K (equivalently the elementary 2-rank of Aut(K)). For an action label alpha:P->A let e(alpha) be the number of alpha-equivariant epimorphisms N->K, zero unless alpha is onto; put

    E_A=sum_{alpha:P onto A} e(alpha).

The centralizer C_Aut(K)(A) has elementary rank exactly k: its sign isotypes have total k primary cyclic factors; each primary automorphism group reduces modulo ell with ell-group kernel, and commuting involutions are simultaneously diagonalizable over F_ell. The sign changes on individual cyclic factors attain rank k. Postcomposition acts freely on each positive epimorphism fiber. Moreover the normalizer quotient N_Aut(K)(A)/C_Aut(K)(A) acts freely on onto labels and preserves e(alpha). Consequently

    v_2 E_A >= v_2 |C_Aut(K)(A)| + v_2 |N_Aut(K)(A)/C_Aut(K)(A)|.     (2)

Ignore zero sums throughout, with their valuation interpreted as infinity.

For the pair (K,A) use E'=E intersect the normalizer of the pair, phi:P->kappa^{-1}(A), and T the largest phi(P)-invariant subgroup of E'. Set U=ker(kappa|T), C=kappa(T), W=C intersect A, T0=kappa^{-1}(W) intersect T, D=C intersect C_Aut(K)(A). Write u=dim U,w=dim W,h=dim C/D,z=dim D-w; thus dim T=u+w+h+z. Since AD is elementary abelian, j+z<=k. The quotient T0/U=W is a trivial P-module. The label translate is gamma+S0, where S0 is the image of Z^1(P,T0) in Hom(P,W). Its onto-label count has valuation v when positive.

Conjugation by E' and twists by Z^1(P,T0) preserve T and its actual P-action and have stabilizer of order 2^dim T. Each translate of gamma+S0 has equal weighted sum, each label occurring with the cocycle fiber size 2^dim Z^1(P,U) before dividing the joint stabilizer. Including the E-conjugacy factor gives the combined contribution

    2^{r-dim T+dim Z^1(P,U)} sum_{alpha in gamma+S0} e(alpha).

The image B=C/D acts freely on onto labels in the translate: it fixes W, and the compensating coboundaries give (beta-I)gamma in S0, with (beta-I)A contained in W. These h-dimensional translations vanish on ker(P->A/W). Together with the free centralizer action on epimorphisms, the weighted sum is divisible by 2^{j+z+h}. If U is nonfaithful, dim Z^1(P,U)>=u by the regular-module embedding lemma, so the contribution is divisible by 2^r.

If U is faithful, precomposition by GL_3(2) acts freely on the combined orbits, because the actual action on U determines the precomposition. Each onto label is sent uniformly over all onto labels to A, with stabilizer valuation 3-binom(j,2). Thus a full GL orbit has valuation

    r-w-h-z-delta + 3-binom(j,2)+v+v_2 E_A,
    delta=u-dim Z^1(P,U), q=u-8 delta>=0.                    (3)

This formula works for variable e(alpha), since summing over precomposition gives the entire weight E_A for each onto label, not a constant weight assumption. By the affine translation lemma,

    w+h+delta-v <= floor((u+w+h)/8)+1 <= L+1.              (4)

Also (2) gives v_2 E_A>=k+h. For j=0 use w=h=v=0 and delta<=L; for j=1,2 combine (3)-(4) with k>=j+z to obtain the full correction a. For j=3 the same calculation gives valuation >=a-1, and equality is possible only if

    h=0,  k=3+z,  v_2 E_A=k,  w+delta-v=L+1.              (5)

Call such a contribution critical. In particular the centralizer of A has Sylow 2-subgroups elementary abelian of rank k, and its normalizer quotient has odd order. The counting formula and all these bounds remain valid if the stabilizer E' is made smaller by requiring stabilization of an additional conjugation label, such as a specified torus containing A: the outside factor is then the E-orbit size of the enlarged tuple, and the same cancellation of dim E' holds.

## 3. Small radical lemma, including the sharper two-generator bound

We need the residue consequences of (5), with an explicit sharper bound for d=j=3. This section is self-contained given the elementary regular-module embedding and annihilator construction in the earlier affine lemma.

Let r budget the core by u+w+z+h_g<=8L+s, where h_g>=0 is any extra dimension known to lie in the larger core (h_g=0 in Section 2; it will be the torus permutation rank in Section 5). Write s'=s-z-h_g. Under (5),

    q+w <= 8(w-v-1)+s',   s'<=7.                           (6)

There are no invariant lifts of nonzero elements of W in T0. Indeed if their image has dimension b>0, split off invariant lifts as a trivial summand, with residual quotient dimension w-b. For each onto label to A/W0, the full-rank lifts have valuation b(3-b)+binom(b,2), by choosing freely the rows of W0 on a complement of the kernel and surjecting on that kernel. If w-b>0 this valuation is >=b+1; the basic residual affine inequality then gives floor((q+w)/8)+v>=w. If w=b it is >=w, with the same conclusion. Both contradict (6). In particular w>0, and v<=w-1<=2.

Let R=F_2[P]=F_2[x_1,x_2,x_3]/(x_i^2), m its maximal ideal, omega=x_1 x_2 x_3. Embed U into F=R^{dim U^P} with its full socle, and put Q=F/U. The no-invariant-lifts extension T0 embeds in F extending U. Then W is a subspace of Q^P. Embed Q into R^{dim Q^P} with full socle, choose coordinates with W first, and project the Frobenius annihilator Q^perp to these coordinates. The annihilator module X so obtained has top V=W*, dimension w, and radical length D_X satisfying

    D_X >= 7w-q >= 8(v+1)-s'.                             (7)

Its first radical layer E_1=mX/m^2X is dual to S0 via the derivative beta(x,y)=xy for x in the variable space X_1=F_2^3 and top y in V. These assertions follow by representing cocycles as coboundaries of potentials in F: their classes in Q have derivatives in W, hence lie in the second socle layer, and pairing the socle-preceding coefficients against Q^perp imposes precisely the linear relations of X.

The element omega kills Q: otherwise a cyclic submodule with nonzero omega multiple would be free (every nonzero ideal of R contains omega), and would lift to a free submodule of F disjoint from U, impossible because U contains the full socle of F. It follows that omega kills X, a quotient of the dual of Q. Thus any one top generator contributes at most six radical dimensions. Associated grading preserves the first layer and radical length.

Let K0=ker(P->A/W) under gamma, of dimension w because d=j=3. For Y<=V of dimension l, Mobius inversion for surjectivity on K0 gives a term with coefficient (-1)^l 2^binom(l,2) and solution space either empty or of size 2^h0, where h0=dim{s in S0:Y annihilates s(K0)}. Some nonempty term has h0+binom(l,2)<=v. The quotient X/RY has first-layer dimension <=h0 (its dual is the subspace of S0 annihilating Y on all of P), hence radical length <=2^h0-1 by the standard-monomial bound. Therefore

    D_X <= 6l+2^h0-1.                                    (8)

Because D_X>8v, v=2 is impossible: l<=2, and the largest RHS in (8) under h0+binom(l,2)<=2 is 13. For v=0, (8) forces l=1,h0=0; for v=1 it forces l=2,h0=0 (l<=1 would give D_X<=7). In each case beta(K0,Y)=E_1, and the submodule generated by Y contains the entire radical by Nakayama. Write e=dim E_1; then e<=lw. We now show

    v=0 implies D_X<=3;    v=1 implies D_X<=9.            (9)

We give the small exterior-algebra argument to avoid relying on a higher-dimensional determinant-factor classification. For a matrix F on the three-dimensional space X_1 write r_F(x)=x wedge F x in Lambda^2 X_1. Let I denote identity. If

    sum_{a,b,c in F_2} det(a I+b F+c G)=1 in F_2,           (10)

then the coefficient of abc in this homogeneous cubic is one. By determinant multilinearity it equals the coefficient of x_1 x_2 x_3 in det(x,Fx,Gx). In particular x,Fx,Gx span X_1 at the generic point over the rational function field. We need two consequences:
* the span of all r_F(x) and r_G(x) is Lambda^2 X_1;
* the span of all pairs (r_F(x),r_G(x)) in Lambda^2 X_1 direct sum Lambda^2 X_1 has dimension >=3.

Here x ranges over F_2^3. To prove them, if the span of r_F(x) is proper, identify a nonzero annihilating functional with a vector k using the volume form. Thus det(k,x,Fx)=0 for all x. In coordinates k=e_3, expansion of the two-coordinate determinant, with x_i^2=x_i on the binary cube, shows the off-diagonal entries in the first two rows vanish and their diagonal entries agree. Hence F=a I+k f for a linear functional f. If the combined individual span were proper, the same k works for both F and G, forcing det(x,Fx,Gx)=0, contradiction. For the paired span of dimension <=2, each projected span is proper, giving F=aI+k f,G=bI+l g. Then det(x,Fx,Gx)=f(x)g(x)det(x,k,l). By the nonzero mixed coefficient, the three linear forms f,g,det(-,k,l) are independent. In particular the projection to the first component has dimension two: the vectors x with f(x)=1 span X_1, and their wedges with k span k wedge X_1. So the projection from the paired span of dimension <=2 is injective. But among the two solutions x of f(x)=0,g(x)=1 at least one is not in span(l), giving first component zero and second nonzero, a contradiction. This proves both consequences. The finite matrix-pair diagnostic corroborates them over all 512^2 pairs.

For v=0, e<=3. If e<=2, the radical generated by one top has length <=2^e-1<=3. Otherwise w=e=3,K0=P, and use the generating top y to identify E_1 with X_1. The derivatives of the other two tops are F,G. Modulo two the onto-label count equals the sum over z in V of the parity of the number of xi in E_1^* with f_xi(z)=0: this counts the kernel size of each affine row map, odd precisely when injective. For each z this parity is det(beta(-,z)), independently of the affine shift, since the solution set is a point if invertible and empty or even otherwise. Thus (10) holds. The degree-two relations x^2 z=0 include r_F(x),r_G(x) on the generating cyclic module. By the first consequence of (10) all degree two vanishes, and D_X=e=3.

For v=1, e<=6. If e<=5 the standard monomial bound with omega killed is at most 6+3=9: a top with all three surviving variables contributes at most six positive monomials, and one with two contributes at most three. Otherwise e=6,w=3,K0=P, and the two generating tops y1,y2 give E_1=X_1 direct sum X_1. Write the third derivative as (F,G). Modulo four the Mobius formula leaves only the planes whose derivative matrix on X_1 tensor Y' is invertible: each contributes 2, the line terms have fibers divisible by 2^3, and higher terms have coefficient divisible by 8. Hence the number of these planes is odd. A plane with nonzero normal (a,b,c) has invertible derivative exactly when aF+bG+cI is invertible: the kernel of the full derivative on X_1^3 consists of (F x,G x,x), and restricting to the plane imposes aF x+bG x+c x=0. Thus (10) again holds. The degree-two relation pairs (r_F(x),r_G(x)) span dimension >=3 in the six-dimensional degree-two space of the two free generators. All degree three is killed by omega. Hence D_X<=6+6-3=9, proving (9).

In particular (7) and (9) imply s'>=5 for v=0 and s'>=7 for v=1. This proves the universal lower half of (1) with epsilon=1, since every critical contribution requires s>=5. It also shows that whenever z>=1, a critical contribution must have v=0 and z+h_g<=2.

## 4. Normalized epimorphism parity on a full torus

Let D0 be an elementary abelian subgroup of Aut(K) of rank k. Its sign eigenspaces have total k primary cyclic factors. Faithfulness forces at least k nonzero sign characters spanning D0*, so there are exactly k cyclic primary factors with independent characters and no trivial factors. Choose these cyclic coordinate factors; D0 is precisely their independent sign-change group. Its normalizer permutes coordinates of identical prime and height, since it must carry the sign eigenspaces isomorphically to one another.

For any action alpha:P->D0, denote the row label on coordinate t by f_t in P*. List the coordinates in nonincreasing height within each prime ell; write M_t(f)=M_{ell,f,h_t}. The equivariant epimorphism count e(alpha) has, up to an odd lift multiplicity, the product of factors

    ell_t^{M_t(f_t)} - ell_t^{number of earlier rows at ell_t with label f_t}.

Indeed reduction modulo ell permits precisely the source columns of height >=h_t in each row; row supports are nested, and surjectivity is full row rank by Nakayama. Earlier rows of the same isotype span a space of the indicated dimension. The reduction map has odd-order fibers. If surjectivity is impossible the product is zero (the first row with insufficient columns has a zero factor). Thus e(alpha) is divisible by 2^k. If any target prime is 1 mod 4 the normalized count is even. Otherwise, over F_2 its parity is exactly

    p(f_1,...,f_k) =
      product_t ( M_t(f_t) mod 2 + sum_{i<t:ell_i=ell_t} 1_{f_i=f_t} ).        (11)

This formula includes zero row labels and arbitrary repeated target characters; no assumption on independence is imposed here.

Suppose dim D_N<3. For any subspace F<=D0 of codimension three,

    sum_{alpha:P->D0 : pi_F alpha invertible} e(alpha)/2^k = 0 mod 2,           (12)

where pi_F is the quotient map. To prove this, choose a matrix C for pi_F and multiply (11) by det(C alpha), the indicator of the restriction. Expand determinant by Cauchy-Binet into selected triples of rows. In the product expansion, each row either chooses its own table M_t mod 2 or chooses an equality with an earlier same-prime row. These choices give a rooted forest: all rows in a component share one label and the root carries the moment table. A determinant vanishes if two selected rows belong to one component. Otherwise, summing over the three selected component labels by multilinearity replaces them by the three root moments m_{ell,h}; the unselected components only give scalar sums. Each determinant is zero because the moments span dimension <3. This proves (12).

When k=3 and D0=A, (12) proves v_2 E_A>=k+1; hence no critical contribution with k=3 exists in the deficient-moment case.

We also need the following strengthened version for k=4. Suppose a single transposition beta of equal-prime equal-height coordinates acts on D0 and F is its one-dimensional difference image. Then

    sum_{alpha:P->D0 : pi_F alpha invertible} e(alpha)/2^k = 0 mod 4.           (13)

The transposition pairs the action labels freely, with exactly equal integer weights. Its two row labels x,y must be distinct; write the other two labels u,v. Quotient invertibility is det(x+y,u,v)=1. It is enough to sum (11) over unordered pairs {x,y}, and u,v ordered, with this determinant indicator. Choose the swapped rows adjacent in the height ordering; their tables are equal, say m. Among labels satisfying the determinant condition, u,v are independent, and at most one of x,y can equal one of u,v. Thus the product expansion has the baseline term (all own tables), and at most one nonzero equality correction (if the equal labels occur at the same prime). The baseline sum is the determinant of three moments, with the first replaced by the unordered-pair moment

    sum_{x<y} m(x)m(y)(x+y) = (sum_x m(x)+1) sum_x m(x)x.

It vanishes. For a correction x or y equals u, the unordered pair is uniquely determined by u and the other label y'. The common label receives the earlier row's table (the later row chooses the equality), the other swapped row receives m, and v its own table. The determinant becomes det(y',u,v); summing without restrictions gives the determinant of three ordinary moments. The same holds for equality with v. Determinants automatically discard forbidden coincidences. Each correction is zero. This proves (13), including arbitrary heights of the unswapped rows and all allowed primes.

## 5. Augmenting by full tori and locating the free directions

Assume dim D_N<3. We must cancel all critical contributions modulo 2^a. By Sections 3-4 their parameters satisfy j=3,k=3+z with z=1 or 2. For each pair (K,A) with j=3 and k=4 or 5, augment each homomorphism by a choice of rank-k elementary torus D0 containing A in Aut(K). The original total of these pairs is congruent to the augmented total modulo 2^a: every noncritical orbit is already divisible by 2^a, whereas a critical pair has centralizer Sylow 2-subgroups elementary of rank k by (2),(5). All its Sylow 2-subgroups contain the central subgroup A, and the number of them is odd. Thus the augmentation multiplies each critical original contribution by an odd integer. The number of choices is constant for a pair and its conjugates, which is all this congruence uses.

Now group augmented maps by (K,D0) under E-conjugation. Take E' stabilizing this pair, phi:P->kappa^{-1}(D0), T the invariant core in E', U its kernel under kappa, W=kappa(T) intersect D0, T0 the preimage of W in T, and B the image of kappa(T) acting on D0 by conjugation. Since D0 has maximal elementary rank, any involution commuting with it belongs to D0; hence dim T=u+dim W+h_g where h_g=dim B. The quotient T0/U=W is trivial. Conjugation and twisting give the same orbit factor, using the full affine translate gamma+S0 in Hom(P,D0). Keep only labels of rank three, all other weights zero.

For a three-plane A<=D0 let N_A be the number of labels in gamma+S0 with image exactly A. If this is nonzero, their affine direction space is S0 intersect Hom(P,W intersect A), precisely the cocycle image from the preimage of W intersect A in T0. On faithful U the free GL_3(2)-orbit contribution is

    2^{r-dim W-h_g-delta} sum_{A:dim A=3} N_A E_A.         (14)

The group B preserves the affine translate (compensating coboundaries) and fixes W pointwise. It acts on the planes A, preserving N_A and E_A. If B_A is a plane stabilizer, its orbit contributes the factor 2^{h_g-dim B_A} in the sum.

To justify applying the critical analysis to this grouping, the core for the enlarged tuple (K,A,D0) is T_A=T intersect kappa^{-1}(N_Aut(K)(A)); it is invariant under phi for labels with image A. Its rank is u+dim W+dim B_A, and its kernel is still U. For the B-orbit of A in (14) the resulting valuation is exactly (3) for T_A, with W_A=W intersect A and with the centralizer surplus and normalizer dimensions of T_A. This is obtained simply by subtracting dim T_A instead of dim T and using the size of the B-orbit. For nonfaithful U the same grouping before GL precomposition is divisible by 2^r, by the nonfaithful argument of Section 2 applied to T_A. Hence only a faithful global orbit having a critical B-orbit needs attention.

Fix such a critical plane A. By (5), T_A centralizes A under kappa, and D0 is Sylow 2 in C_Aut(K)(A). An elementary 2-subgroup of the latter normalizing D0 lies in D0 (its normalizer modulo D0 has odd order). Therefore kappa(T_A)=W, B_A=1. Also A+W=D0 from k=3+z in (5), so dim W=w_A+z, w_A=dim(W intersect A). Since the larger core T has rank u+w_A+z+h_g<=r, apply Section 3 with s'=s-z-h_g. The critical plane has v_2 N_A=0, D_{X_A}<=3, and z+h_g<=2. In particular h_g is 0 or 1.

We claim the full translate gamma+S0 has z independent **free label directions**: there is F<=W, dim F=z, disjoint from A, such that Hom(P,F) is contained in S0.

Let W0 be the image of invariant lifts in T0, of dimension b. It is disjoint from A, since invariant lifts in the critical subextension are forbidden. Split off their lifts, taking a complement W1 containing W intersect A, so b<=z. For the remaining no-invariant-lifts extension construct the annihilator module X as in Section 3 using W1. Its quotient by the z-b complementary top generators is exactly the annihilator X_A (project the relations to the coordinates W intersect A); all modules are killed by omega. From (5) with v=0 and the larger-core rank bound,

    D_X >= 7(w_A+z-b)-q >= 8(1+z-b)-s+h_g+b.
    D_X <= D_{X_A}+6(z-b) <= 3+6(z-b).

Hence s>=5+h_g+2z-b. For z=2 or h_g=1 this forces b=z, and the invariant lift space already gives F. For z=1,h_g=0 either b=1 gives F, or necessarily b=0,s=7,D_X=9,D_{X_A}=3. We prove the free-direction claim in this last case.

Write y for the complementary top generator killed in X_A. The cyclic submodule Ry has radical length six, since the quotient loses exactly six dimensions of radical, so ann(y)=(omega). Its linear and quadratic products remain independent in the associated graded module: if a nonzero linear derivative x y belonged to m^2X, multiplication by a variable independent of x would give a nonzero quadratic product in m^3X=0. Thus its induced filtration is the ordinary one, and passing to associated grading commutes with the quotient by Ry. Work in that graded module; the first-layer dual S0 is unchanged.

By Section 3, the radical of X_A is generated by a single top z0. Its first layer has dimension e_A=2 or 3 (dimension <=1 gives radical <=1). Lift z0 to a top of X.

If e_A=2, choose variable x3 killed on z0 in X_A. In X, x3 z0 belongs to the free linear y block. The relation x3^2 z0=0 implies x3 z0 is a scalar times x3 y; subtract that multiple of y from z0. Now R z0 has radical length three, meeting the y radical trivially, and the two blocks give all nine radical dimensions. For any remaining top t, write its derivative in those two blocks. Its y component is a linear operator G_t on the variable space. The relations x^2 t=0 force x wedge G_t x=0 in the free quadratic y block, so G_t is scalar (every nonzero x is an eigenvector). Subtracting that multiple of y from t isolates the whole y derivative block.

If e_A=3, then w_A=3, K0=P, and z0 gives a full linear block complementary to the y block. The quadratic layer of X has dimension three, precisely the y block. Define a linear operator H_2 on Lambda^2 X_1 by p z0=H_2(p)y. Write the derivatives of the tops as (F_t x) z0+(G_t x)y. The relations x^2 t=0 give H_2(x wedge F_t x)=x wedge G_t x. In the quotient X_A the onto count is odd. The determinant argument in Section 3 says that for its three tops the generic vectors x,Fx,Gx span the variable space (here F,G refer to the two quotient derivatives). Thus H_2 maps x wedge X_1 into itself for generic x. The condition x wedge H_2(x wedge v)=0 is a polynomial identity, so holds for all x,v. In dimension three an operator preserving all these planes is scalar: each basis wedge e_i wedge e_j lies in the intersection of the planes for e_i,e_j, so is an eigenvector, and the planes for e_i+e_j force the three eigenvalues equal. Replace z0 by z0 plus that scalar times y. Its entire quadratic layer now vanishes. As in the preceding case x^2 t=0 forces each remaining y derivative operator to be scalar, removable by changing its top by a multiple of y.

In both cases we have isolated the free three-dimensional y derivative block from all other rows. Dualizing gives Hom(P,F) in S0, where F is the line dual to y in the adjusted top basis. It is not in W intersect A, since y vanishes on W intersect A and evaluates to one on F. This proves the claim without any assertion that the whole extension splits as P-modules.

## 6. Cancellation and attainment

For the F just constructed, project the full affine translate to D0/F. Its number N0 of onto labels is odd: for every complement A' of F, each onto quotient label has a unique lift into A', and it belongs to the full translate because Hom(P,F) is a free direction space. Thus N_{A'}=N0 for all complements, and one of them is the original critical plane A.

If a three-plane A' meets F in dimension b'>0, then on each fixed quotient label with image pi_F(A'), the number of full-rank lifts into A' is either zero or

    2^{b'(3-b')} |GL_{b'}(2)|,

which is divisible by four. Thus its N_{A'} has valuation >=2 and it cannot be critical. Its B-orbit contribution is already divisible by 2^a by Sections 2-3 and the calculation following (14).

If h_g=0, the remaining sum in (14) is N0 times the sum E_{A'} over complements. This is divisible by 2^{k+1} by (12). The outside factor in (14) has exponent r-(w_A+z)-delta; by (5), w_A+delta=L+1, k=3+z, so the resulting valuation is >=a.

If h_g=1, then z=1,k=4,b=1 in Section 5; F is an invariant lift line and is fixed by B. The projected affine translate is B-stable, since the original translate is and F is B-fixed. If the nontrivial beta acted nontrivially on D0/F, its action on the onto quotient labels would be free, contradicting their odd number N0. Hence (beta-I)D0 is contained in F. As a coordinate permutation of order two and nonzero difference rank at most one, beta is a single transposition of identical prime-height coordinates and its difference image is F. In particular it moves every complement of F. By (13) the sum E_{A'} over complements is divisible by 2^{k+2}, paying also for the extra h_g=1 outside (14). Again the valuation is >=a. This establishes cancellation in every augmented global orbit, proving the stronger lower bound when dim D_N<3. The congruence with the original count from Section 5 completes the universal lower bound.

For completeness we give explicit upper targets. Regular-module targets R^L semidirect P have rank 8L and valuation 7L+3 for L>3: invertible projections contribute |GL_3(2)| 2^{7L}, and noninvertible projections contribute multiples of 2^{8L} by the nonfaithful cocycle bound. The rank calculation is as before: a subgroup projecting to rank t meets R^L in a fixed space of dimension 8L/2^t, and 8L/2^t+t<=8L. Rank-one padding of valuation one uses C_m semidirect C_2 by inversion, m=3 mod 4 and coprime |N|, by CRT. Its count is 1+7m=2 mod 4. Direct products add ranks and valuations. These witnesses attain the full-correction formula at all ranks, using padding alone when L<=3.

When dim D_N=3, the cumulative moments

    m'_{ell,h}=sum_{chi} (sum_{t<=h} M_{ell,chi,t} mod 2) chi

span the same space as the ordinary moments, by finite differences. Choose three independent cumulative moments, at a list (ell_i,h_i), i=1,2,3. Let K=product_i C_{ell_i^{h_i}}, with separate cyclic coordinates even if primes repeat. Fix a dual basis chi_1,chi_2,chi_3 of P*. In R, let U_i be the kernel of the quotient onto F_2[x_i]/(x_i^2), T_i the preimage of its socle, and lambda_i:T_i->F_2 the socle coordinate. For L>=3 put M=R^{L-2} direct sum T_1 direct sum T_2 direct sum T_3, dimension r0=8L+5; extend each lambda_i by zero. Take H=K semidirect (M semidirect P), with action on the i-th cyclic coordinate by sign lambda_i(m)+chi_i(g). Its rank is r0: the complement M has that rank and a subgroup projecting to rank t>=1 in P has rank <=8(L+1)/2^t+t<=r0; K has odd order.

Every map to M semidirect P kills N. For invertible projection sigma:P->P, untwist by sigma. The three lambda label variations are precisely the individual lines span(chi_i), by the socle-preceding coboundary potentials in the regular module. Their joint fibers have size 2^{7(L-2)+18}=2^{r0-L-1}, since Z^1(P,U_i) has dimension 6. The eight untwisted label tuples have exactly one independent triple.

For a fixed label f on cyclic coordinate i, write S_i(f)=sum_{t<=h_i} M_{ell_i,f,t}. The number of equivariant maps N to this coordinate is ell_i^{S_i(f)}, and the number of P-cocycle lifts is ell_i^{h_i} if f!=0, one otherwise. After removing the odd constant ell_i^{S_i(0)}, the factor in Z localized at 2 is

    [1+B_i 1_{f!=0}] [1+sum_{chi!=0} Delta_i(chi)1_{f=chi}],
    B_i=ell_i^{h_i-S_i(0)}-1, Delta_i(chi)=ell_i^{S_i(chi)}-1.

All coefficients B_i,Delta_i are even. Expand by a subset R' of nonzero-label conditions and I' of matching conditions. On invertible sigma the stabilizer for j=|I'| independent prescribed rows has valuation 3-binom(j,2). For j=1,2 the sum with its coefficients has valuation >=4 after extracting the common cocycle fiber; for j=0,R' nonempty it is >=4, and the completely empty term includes all eight untwisted tuples, so valuation 6. For j=3, R' empty, only the one independent untwisted tuple contributes, and the coefficient has valuation exactly 3: its normalization by 8 is the sum of products Delta_i(chi)/2 over independent ordered triples, which modulo two is the determinant of the three chosen cumulative moments. Indeed ell_i=3 mod4 gives Delta_i(chi)/2 mod2=S_i(chi) mod2. Terms with j=3,R' nonempty have valuation >=4. Thus the faithful part has valuation r0-L+2. Noninvertible sigma terms are divisible by 2^{r0}: partition each expanded predicate by the exact labels on R' union I'; every nonempty cocycle fiber is a translate of Z^1 on the common kernel of at most |R' union I'| invariant functionals, and its nonfaithful action gives cocycle dimension at least that kernel dimension. The even coefficients pay the lost dimensions. Therefore they cannot cancel the faithful leading term, which is strictly below r0 for L>=3. Pad by the same rank-one factors to s=6,7. Together with the regular and padding targets at the other residues, this proves (1).

## 7. Evidence, scope, and next frontier

The proof is analytic. [Python diagnostic](../sims/weighted_rank_three_lemma13.py), blob 9080f76dbd7b37694f44c700626dbf275fa58c0b, checks all 262,144 pairs of 3x3 binary matrices: odd determinant parity occurs with individual relation rank 3 and paired ranks 3,4,5,6 in respectively 1536,14784,84672,29568 cases. It also checks 108 complete deficient-moment row-label sums, 120 complete unordered-swap sums, 500 exact epimorphism normalizations, and a nonzero full-rank control; all PASS. [Lean companion](../sims/WeightedDependentThree13.lean), blob 12430c926a51d187acca0e95434f32747382f0ce, has nine kernel-checked declarations (critical residue and surplus budgets, exceptional equalities, all 256 unordered pair-moment tables, and noncomplement lift budget). Lean 4.36.0-rc2 PASS with only propext, Quot.sound, Classical.choice; no sorry or native_decide. These checks corroborate the analytic group/module proof; they do not formalize it in its entirety. The new result is a complete exact-minimum classification for complement C_2^3, not a resolution of another original open problem. Independent mathematical review should particularly scrutinize the torus augmentation congruence, the critical-core comparison in (14), and the free-direction argument. External priority has not been established. Higher complement rank and the four exceptional rank-four uniform supports remain open.
