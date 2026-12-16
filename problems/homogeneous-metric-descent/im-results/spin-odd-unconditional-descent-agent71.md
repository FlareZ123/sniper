# Exact intrinsic descent for the odd-parameter spin action, including every Spin(10) metric

**Agent 71, 2026-12-10; new author-level companion.** This completes the intrinsic classification for the specified Spin(9) x SU(5) action, with no spectral or nonzero-cross assumption. It also proves a structural theorem for every odd n>=5. It is not a new original problem or a priority promotion.

## 1. Statement

Let n>=5 be odd, m=n-1, K=Spin(2n), P=Spin(2n-1), Q=SU(n), and L=P x Q acting by (p,q).x=p x q^(-1), with the standard sphere-transitive embeddings. The action is faithful, transitive, and the stabilizer H=diag SU(m). Use the invariant metric coordinates and equivariant normalizer D of [the preceding spin-series theorem](spin-even-analytic-isometry-agent71.md). In particular C is the complex scalar cross block between the standard copies, W is the realification of Lambda^2 C^m, and at m=4 its metric is a positive symmetric multiplicity-plane matrix M_W on two equivalent real sixes. The other invariant blocks are scalar except the fixed two-plane T_p+T_q.

For any L-invariant metric g, put I=Isom(K,g)^0 and B=C_Isom(K,g)(L).

**Structural theorem.** L is nonnormal in I if and only if g is an equivariant-diffeomorphism pullback (by D) of a left-K-invariant, right-Q-invariant metric or a right-K-invariant, left-P-invariant metric. These two families have respectively three and two positive scalar parameters. Every such metric descends intrinsically through the center. Otherwise I=L B^0, and every connected closed transitive subgroup of I contains L; a finite free isometric deck group gives a homogeneous quotient if and only if it is in B.

**Exact Spin(10) theorem.** On the entire invariant positive cone for the given L=Spin(9) x SU(5) action,

    (Spin(10),g) is intrinsically locally isometric to a homogeneous
    metric on PSO(10)  if and only if  M_W is scalar.

In particular every anisotropic W multiplicity metric is an intrinsic counterexample, including every C=0 metric with this anisotropy. For those C=0 metrics cyclic order-four deck groups do exist and their quotients are homogeneous, but none of those quotients is homeomorphic to PSO(10). The obstruction is a degree-eight mod-two class determined just by the cyclic fundamental group.

For odd n>=7 every metric for the specified L action descends canonically, as in the earlier spin-series proof. No classification of all actions on Spin(2n), nor any claim about external priority, is made.

## 2. Structural proof for odd n

We use the minimal-normalizer-enlargement method of [the unconditional even-unitary theorem](su-even-unconditional-descent-agent71.md), and provide all changed Lie-theoretic inputs.

### 2.1 Top degrees and nonembeddings

The positive odd rational homotopy degrees of P are 3,7,...,4n-5, those of Q are 3,5,...,2n-1, and those of K are 3,7,...,4n-5 together with 2n-1. Since n is odd, 2n-1 is not in the P list. Each of the two top degrees 4n-5 and 2n-1 has rank one in K.

A proper compact connected subgroup of P cannot contribute to rational pi_(4n-5)(P). In fact a contributing simple ideal must have exponent 2n-3 and Coxeter number at least 2n-2, rank at most n-1, and a nontrivial complex representation of dimension at most 2n-1 from the complexified vector representation. The standard minimum-dimension and exponent tables (listed in the even-unitary paper) exclude A and D by rank and Coxeter number, and exceptional types by minimum dimension (G2 has Coxeter number 6 < 2n-2). The B or C case forces rank n-1 and dimension equal to all of P, hence a full subgroup and type B. Similarly a contributing factor to rational pi_(2n-1)(Q) has Coxeter number >=n and minimum complex dimension <=n. Equality forces type A or C, with C impossible for odd n, and hence the full Q. These are top-degree detection statements, not assertions about arbitrary homotopy degrees.

Neither simple algebra embeds in the other. The dimension of p is larger than q. For q into p, a nontrivial orthogonal real representation of SU(n) of dimension <=2n-1 is impossible. Indeed the only nontrivial complex irreducibles of dimension <2n are defining and dual-defining (the next minimum is at least n(n-1)/2 >=2n for n>=5, by the fundamental-weight dimension formula and Weyl monotonicity). Defining and dual are nonisomorphic and must occur together in the complexification of a real representation. This already requires dimension 2n.

### 2.2 Minimal enlargement

The equivariant diffeomorphism group D is a connected torus of dimension two, as computed in the earlier spin paper. In brief its representatives are (+/-a(alpha),b(beta)), where a(alpha) is the spin lift of simultaneous rotation on m complex planes, and b(beta)=diag(exp(i beta) I_m,exp(-im beta)). The quotient by diagonal Z(SU(m)) identifies its j-th element with ((-1)^j a(beta_j),b(beta_j)), beta_j=2pi j/m. Thus the two spin sign branches are identified when m is even, giving the connected torus. This description uses only the action, not the metric.

If L is nonnormal, its normalizer algebra j0=l+c_i(l) is proper and has exactly two simple ideals p,q and an abelian center, since the centralizer embeds in D. Choose a minimal-dimensional strict enlargement j. As proved in the even-unitary theorem, j integrates to a compact connected subgroup J (the closure of its central abelian subgroup commutes with l, so remains inside j0), and j0 is maximal proper in j. Its point stabilizer algebra k satisfies j=l+k, l intersect k=diag su(m), and contains no nonzero ideal of j by effectiveness.

The maximal-subalgebra decomposition in the even-unitary theorem gives two possibilities: a diagonal duplication of one simple ideal of j0, or enlargement of one proper projection into one simple ambient ideal. The first is impossible here by exactly the top-degree argument, now using the unique degrees from Section 2.1. In a duplicated P or Q case, rational pi in its distinguished degree has rank two in J and rank one in K; the stabilizer supplies a nonzero kernel class. Some simple ideal of k projects fully onto a duplicated factor by top-degree detection. It cannot map into the other simple type, and must project isomorphically to the other duplicate or else contain a forbidden ambient ideal. The two projections of k thus form a graph of an automorphism, and the projection of l is the diagonal graph. Two such graphs cannot sum to the full product: otherwise one graph is transitive on the quotient by the other, isomorphic to the simple group, but the orbit map is zero on rational pi_3 (both automorphisms preserve its Cartan class), contradicting surjectivity from the compact stabilizer fibration.

In the proper-projection case write j=z+s0+t and j0=z+u+t, s0 simple, u proper, t the unchanged simple factors. At least one of p,q must lie in u. Projection gives s0=l0+k0. Both factors are proper: l0 is inside u, and if k0=s0 then a simple ideal of k projects isomorphically there, with no possible nonzero projection to the unchanged factors by nonembedding; it would be a forbidden ambient ideal in k. The full Onishchik factorization table, cited in the even-unitary theorem (Knop, Krotz, Pecher, Schlichtkrull, arXiv:1609.00963v3, Prop. 2.5, Table 2), rules out two simple direct factors of rank >=2 in l0. Thus one X is in u and the other Y is an unchanged simple ideal.

For odd n>=5 the only rows with one simple factor X=P or Q are:
- X=P, s0=so(2n), complementary simple T=su(n) (possibly an additional central line).
- X=P=Spin(9) at n=5, s0=so(16), T=so(15).
- X=Q, s0=so(2n), T=so(2n-1).
- X=Q, s0=su(n+1), T=sp((n+1)/2).

These follow directly from the rows of the table: the quaternionic factorization of so(4r) cannot have P=so(2n-1) when n is odd; the small B3/D4 exceptional rows do not occur. In the Spin(9) row T=Spin(15) has larger dimension than the external Q, and cannot project nontrivially there. In the last row T=Sp(r), r=(n+1)/2>=3, has no nontrivial real orthogonal representation of dimension <=2n-1=4r-3. Its defining complex 2r-dimensional representation is of quaternionic type, hence requires real dimension 4r. Its other nontrivial complex irreducibles have minimum dimension r(2r-1)-1 > 4r-3, by the fundamental dimensions (the exterior-power dimensions are binomial(2r,k)-binomial(2r,k-2)) and Weyl monotonicity. Hence it cannot project into the external P. In each excluded row, the simple ideal of k mapping to T lies entirely in s0, so its nonzero intersection with x (respectively Spin(7) or Sp((n-1)/2) from the table) contradicts the diagonal stabilizer.

Only s0=so(2n) remains, and T is isomorphic to the external y. Its lifting simple ideal in k must project isomorphically onto y as well, to avoid the same nonzero intersection with x. All other parts of k commute with that graph; they project trivially into y and in s0 lie in the centralizer of T. This centralizer has dimension at most one (a scalar complex-structure line for SU(n) in SO(2n), zero for Spin(2n-1)). Thus dim(k intersect s0)<=1. The connected normal compact subgroup S0 with algebra s0 has dimension dim K, hence all its orbits have codimension at most one. Codimension one would give a bundle K -> J/(S0 J_o) over a circle with connected fibers, contradicting simple connectivity. So S0 acts transitively with finite stabilizer; its orbit map to simply connected K is a covering and hence a diffeomorphism. It is therefore simply transitive and isomorphic to Spin(2n), contains X and commutes with Y.

### 2.3 Exceptional invariant families and the normal case

The orbit map identifies g with an invariant metric of the simply transitive Spin(2n). The other factor acts by commuting right translations. Inversion swaps the two sides when necessary. The two embeddings in Spin(2n) are simultaneously conjugate to the stated embeddings up to an automorphism of Spin(2n): their vector representations are the standard real 2n-1 representation plus a line for P, and realified defining representation for Q. This also follows from the embedding assertion accompanying the relevant Onishchik row. Conjugate the complex structure first, allowing an orthogonal matrix of either determinant (which induces an automorphism of Spin via its Pin lift), then use the sphere transitivity of Q to align the fixed real vector of P. The resulting pointed isometry intertwines the L action by an automorphism alpha preserving H. Type B has only inner automorphisms, and complex conjugation of Q is realized simultaneously by complex conjugation on C^n, fixing the last real vector and preserving P,Q,H. Postcomposing by that ambient automorphism if necessary removes the outer part of alpha. The remaining alpha is inner by a normalizer element, hence the pointed map is an L translation followed by an element of D. Its pullback metric is exactly an equivariant-diffeomorphism pullback of a metric in the two claimed families. Conversely those two families have an enlarged simply transitive subgroup and L cannot be normal (its intersection with that simple subgroup is precisely a nonzero proper simple factor).

For Ad(P)-invariant forms on so(2n), the two irreducible real modules are p and the real vector representation of dimension 2n-1. For Ad(Q)-invariant forms they are su(n), a trivial line, and the realification of Lambda^2 C^n of complex type. This gives the two- and three-scale descriptions. At n=5 the W block lies wholly inside p in the first case, and wholly inside the exterior-square block in the second. Its multiplicity metric is scalar in either case. The D action on W is a scalar complex rotation, preserving scalarity. Therefore **nonscalar M_W implies L normal, irrespective of C or the curvature spectrum**.

If L is normal, the Lie algebra normalizer formula gives I=L B^0. The multiplication L x B^0 -> I is a finite covering, and B^0 is a torus. For any connected closed transitive group, lift it along this covering; in the two distinguished rational homotopy degrees its orbit map is surjective, and only the appropriate P or Q projection can contribute. By Section 2.1 both projections are full. Since P and Q are nonisomorphic simple groups and B^0 abelian, their Lie algebra ideals occur separately in the lifted transitive group. Hence it contains L. As before a finite deck group of a homogeneous quotient is centralized by the connected transitive identity component of its normalizer (lift isometries through the simply connected cover); this forces it into B, and every finite subgroup of B conversely acts freely and gives a homogeneous quotient. This completes the structural theorem.

## 3. Exact anisotropic W cases at Spin(10)

Now n=5, m=4 and suppose M_W nonscalar. L is normal by Section 2, so every homogeneous quotient deck group is in B. For c!=0 the metric-preserving equivariant normalizer has order 10 and is precisely Z(L)=C2 x C5, by the phase calculation in the preceding spin-series theorem; thus there is no C4 subgroup. It remains to settle c=0, where a mere count of deck orders is insufficient.

The W metric is preserved exactly when 2alpha is a multiple of pi, that is alpha in the quarter-rotation subgroup. There is no cross-phase restriction when c=0. The diagonal Z(SU(4)) representatives have alpha_j=beta_j=pi j/2 and sign (-1)^j. Thus, dividing by that diagonal center, every isometric equivariant coset has a unique representative with alpha=0, namely

    (epsilon,b(beta)),   epsilon in {+1,-1} in Spin(9),
    b(beta)=diag(exp(i beta) I_4,exp(-4i beta)).

These representatives form a genuine subgroup C2 x U(1) of L, commute with H and intersect H trivially. For the last point, an element of the embedded SU(4) projecting to the identity in the vector representation of Spin(9) is identity (the defining representation is faithful). Hence a cyclic subgroup Gamma of B of order four has a representative subgroup Gamma' generated by (epsilon,b(pi t/2)) with t odd. Its quotient is the homogeneous space

    M = L/(H x Gamma').

Although M has fundamental group C4 and is homogeneous, we now distinguish its topology from PSO(10).

## 4. A degree-eight fundamental-group obstruction

For a space X with universal cover and fundamental group C4, let x_X be the pullback of the mod-two reduction of the first Chern class of a faithful complex character of C4 along its universal-cover classifying map X -> BC4. This is independent of which faithful character is chosen: the two choices differ by an odd power. Thus the vanishing or nonvanishing of x_X^4 in H^8(X;F2) is a homeomorphism invariant.

On M the bundle L -> M is a principal H x Gamma' bundle. Let E be its associated complex rank-four bundle from the defining representation of H=SU(4), trivial on Gamma', and let ell be the line bundle from the standard character of Gamma', trivial on H. The classifying map for ell is the universal-cover C4 classifying map: the associated Gamma'-principal cover is L/H=Spin(10), which is simply connected. Hence the reduction of c1(ell) is x_M.

Every representation of H x Gamma' extending to L gives a trivial associated bundle: explicitly L x_(H x Gamma') V -> M x V, [l,v] -> (l(H x Gamma'),l v), is a trivialization, with the usual associated-bundle convention. Apply this first to the vector representation of Spin(9). The central sign epsilon projects to identity, and H acts by the realified defining four-dimensional complex representation plus a trivial real line. Thus E_R + R is trivial. By the relation w_(2j)(E_R)=c_j(E) mod 2, all positive-degree mod-two Chern classes of E vanish.

Apply it next to the defining representation of SU(5). Its restriction is (E tensor ell^t) + C because the last character exp(-4i beta) is trivial on Gamma'. Hence E tensor ell^t plus a trivial line is trivial. The splitting principle and t odd give

    0 = c_4(E tensor ell^t) mod 2
      = c_4(E) + c_3(E) x_M + c_2(E) x_M^2
        + c_1(E) x_M^3 + x_M^4  (mod 2)
      = x_M^4.

No spectral sequence or rational-to-integral division is needed for this vanishing.

In contrast x_PSO(10)^4 is nonzero. The double cover SO(10)=Spin(10)/{+/-1} -> PSO(10)=Spin(10)/Z(Spin(10)) induces on fundamental groups the subgroup C2 of C4. Restricting a faithful complex C4 character to it gives the complex sign character. Its mod-two Chern class is the square of the degree-one class a classifying the Spin(10) -> SO(10) double cover, since the complexification of a real sign line has underlying real two-plane equal to two copies of that line.

There is an explicit map RP^9 -> SO(10), sending a line lambda to r_lambda r_e, the product of its orthogonal reflection with reflection in the normal of a fixed line e. More explicitly r_lambda=I-2vv^t for a unit vector v in lambda, and similarly for e. The generator loop of RP^9 obtained by rotating a line through angle pi in a fixed real two-plane maps to a full 2pi rotation in that plane (up to orientation), which is the nontrivial loop of SO(10). Therefore a pulls back to the degree-one generator u of H*(RP^9;F2)=F2[u]/(u^10). The fourth power of x_PSO(10) pulls back along RP^9 -> SO(10) -> PSO(10) to u^8, which is nonzero. This proves nonvanishing.

Thus no C4 quotient from the c=0 anisotropic W locus can be homeomorphic to PSO(10). Since a local isometry of complete simply connected real-analytic homogeneous covers extends globally, any intrinsic descent would yield exactly such an isometric deck group with quotient diffeomorphic to PSO(10). It is therefore impossible.

If instead M_W is scalar, the canonical central generator preserves the metric as calculated in the earlier spin-series theorem: its phases satisfy alpha=beta+pi, m beta=pi mod 2pi, giving alpha-n beta=0 mod 2pi, and the scalar W block is invariant under the resulting rotation. All other blocks are unchanged. The quotient is homogeneous under L. This proves the claimed exact intrinsic classification.

## 5. Evidence and limits

The structural proof uses the published Onishchik simple factorization table, the standard representation/exponent tables, and compact Lie group topology as in the preceding unitary theorem. The new mod-two obstruction is a direct associated-bundle calculation and an explicit reflection map. It resolves all zero-cross anisotropic Spin(10) cases, for which the order of the available deck group was not a sufficient invariant. This is a complete written author-level companion, not end-to-end Lean formalized. Independent mathematical review should check the exceptional factorization rows and the normalizer representatives; the new topology argument is independent of the metric calculation once those representatives are given. Original source-answer priority remains HOLD and no additional original count is claimed.
