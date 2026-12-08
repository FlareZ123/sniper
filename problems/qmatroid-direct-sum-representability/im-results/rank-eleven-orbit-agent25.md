# Reduced evaluation orbit and a separate-variable tangency criterion in degree eleven

Agent 25; 2026-12-08; issue #4126. Author-level analytic strengthening, independent review and external priority pending; no new counted original and no unrestricted degree-eleven exclusion.

## Statement

Let F=F_q, q>=64, K=F_(q^11). Suppose four two-dimensional F-pencils A,B,C,D are compatible (their block representation represents the direct sum of four rank-one uniform height-two q-matroids), and the full product span has rank eleven. Write L for the five-dimensional multiplication kernel in the abstract fourfold tensor product. The eleven conjugate pure evaluation points p_i lie on the scheme Z cut out by L in (P^1)^4. Then:

1. All eleven p_i are isolated reduced points of Z, with no hypothesis of finiteness of any global contraction locus. At each p_i the four first-derivative functionals on L have rank four; their joint kernel is a unique line T_i.
2. On any eligible ordered pair contraction AB|CD (the triples omitting A and B have injective multiplication), the maximal-minor scheme through the degree-eleven pair orbit is either isolated reduced or locally a single smooth reduced divisor. There is no embedded residual structure at that orbit.
3. At p_i choose local bases adapted to its four evaluation directions. On an eligible cut AB|CD the contraction rank-drop locus has a divisor through the actual AB pair if and only if the CD quadratic coefficient of T_i is zero. In particular with all four triples injective, the pattern of the six second-order coefficients of T_i exactly records which of the six ordered contractions have a divisor through the actual pair. These six contraction decisions are independent of i.
4. For q>=361, in every eligible cut, the common five-space extension obstruction and bilinear syzygy exclusion from the rank-ten branch hold without the rank-ten hypothesis. The common divisor of maximal minors has bidegree (g,h) with 0<=g,h<=3 and (g,h)!=(3,3). If dim A^2 CD=11 then g<=2; if dim B^2 CD=11 then h<=2. In particular when both squared triples have full rank, g,h<=2.

The new statement follows from the earlier projection theorem (blob 811e35d2d27152ef7e613b54a9a30e1fd0069336), deficient-triple theorem (79c69d70ab19a99d5c5182fbef68da6b26d73b91), and common-extension proof (see exact-rank-ten-orbit-agent25.md). We use their mathematical hypotheses, not a prior claim that the unrestricted rank-eleven branch is excluded.

## 1. Local reduction in the eligible contraction

Let X=P(A*) x P(B*) and Q=C tensor D. Pair multiplication is injective, so identify Q with the four-dimensional product space CD in K when appropriate. The contraction matrix is

    M: L tensor O_X -> Q tensor O_X(1,1).

By the [rank-eleven projection theorem](projected-rank-eleven-agent25.md), M has generic rank four, rank exactly three at every actual pair, and rank <=2 only on a finite set. The gcd G of all its maximal minors has bidegree (g,h), g,h<=3. At an actual pair an invertible 3x3 pivot identifies the maximal-minor ideal with two scalar residual entries. In particular, the incidence with a left annihilator is locally isomorphic, as a scheme, to the maximal-minor locus: the three pivot equations uniquely determine the three affine coordinates of the projective annihilator line. Purity of this line is precisely the one additional equation cutting out Z near the corresponding p_i.

First suppose no divisor of G passes through the actual pair. It is an isolated point of the maximal-minor locus. The left-annihilator incidence on X x P(Q*)=(P^1)^2 x P^3 is cut out by five sections of O(1,1,1), one per independent element of L. All isolated common zeros of five sections of a globally generated line bundle on a smooth fivefold have total scheme length bounded by its top self-intersection (see the intersection principle in the deficient-triple manuscript, or intersect successively retaining the isolated contributions). Here the bound is the coefficient of h_x h_y h_z^3 in (h_x+h_y+h_z)^5, namely 20. The eleven conjugate incidence points have equal positive lengths, so their lengths are all one. The local pure subscheme is nonempty and hence also reduced. This argument works even in the presence of positive-dimensional components elsewhere.

Next suppose a divisor passes through the actual pair. By the projection theorem an F-irreducible factor H through it is geometrically integral and smooth at all eleven pairs: if it were singular at one, its arithmetic genus <=4 could not accommodate eleven singularities. Write its bidegree as (s,t), both positive and <=3. It cannot be (1,1), by pair multiplication injectivity; nor can it be pure, since each single coordinate has degree eleven. There is only one such factor through the orbit: two distinct factors with positive bidegrees adding to at most (3,3) have intersection degree <11. Its multiplicity in G must be one, since a repeated mixed factor would have s,t<=1.

The residual maximal minors obtained by division by G have gcd one. Choose a nonzero F-defined residual minor r not divisible by H. The zero divisor of its nonzero restriction to the smooth normalization of H has degree

    (4-g)t+(4-h)s <= (4-s)t+(4-t)s <=10.

This is strictly smaller than eleven. Since r and H are F-defined, r cannot vanish at even one of the eleven actual pairs. Thus locally at each such pair the maximal-minor ideal is exactly (H), not a multiple of H and not H times an embedded ideal. This also proves assertion 2 in the divisorial case.

On H the left annihilator gives a morphism to P(Q*) near the orbit, extending to its normalization. Its degree d with respect to O(1) lies between six and eight, by the projection theorem, and the purity quadric is not identically zero on H. Its pullback has degree 2d<=16 and contains the eleven evaluation pairs. Galois invariance forces all eleven zeros to be simple. Since the normalization is an isomorphism at these smooth points and the maximal-minor ideal is just (H), the pure section Z is locally a reduced isolated point at p_i. This completes the proof for an eligible cut. There is at least one eligible cut, by the unique-deficient-triple theorem. Alternatively the earlier [deficient-triple proof](deficient-eleven-incidence-agent25.md) already gives the same reducedness conclusion in that case.

The local fourfold is smooth of dimension four. As the five linear tensor equations generate its maximal ideal at a reduced isolated point, their linear terms span its cotangent space. Their joint relation space in L over the algebraic closure has dimension one. Call it T_i. In adapted local tensor coordinates its coefficients of weights zero and one vanish, and all other coefficients are free a priori.

## 2. A separate-variable model of the contraction

For an eligible cut normalize A=<1,a>, B=<1,b>, and view Q=CD in K. Set U_A=Q+aQ, U_B=Q+bQ, each of dimension eight by the eligible triple hypotheses. V=K/Q has dimension seven. Define the morphism

    N: V tensor O_X -> (K/U_A) tensor O_X(1,0) + (K/U_B) tensor O_X(0,1)
    w mod Q |-> (alpha w mod U_A, beta w mod U_B),
    alpha=x1-a x0, beta=y1-b y0.

This is well defined since alpha Q is in U_A and beta Q in U_B. All fiber calculations below are over the algebraic closure, where K tensor Fbar is the direct product of eleven copies of Fbar. Its coordinate axes correspond to the eleven field embeddings.

The kernel of contraction by the pure pair (x,y) on A tensor B tensor Q is the sum of the subspaces with the first factor in ker x or the second factor in ker y. Choose their annihilator vectors k_A,k_B with evaluations alpha,beta. Every tensor in the kernel of M has a lift k_A tensor u+k_B tensor v, where u is in B tensor Q (identified with U_B), v in A tensor Q (identified with U_A), and alpha u+beta v=0 in K tensor Fbar. The ambiguity is (u,v)=(beta q,-alpha q), q in Q. It has dimension four: injection of each complementary triple identifies the abstract ambiguity with these evaluated pairs.

Away from all coordinate lines where alpha or beta has a zero in a field-embedding coordinate, solve u=beta w, v=-alpha w uniquely by coordinatewise division. The two conditions are exactly N(w)=0, modulo Q. Consequently dim ker M=dim ker N there. In particular N generically has rank six, and the two rank-drop loci agree away from the exceptional lines.

Each 3-dimensional row block of N has rank three at every geometric point. If alpha is a unit the first block is onto; if alpha vanishes at one embedding its image misses only that coordinate, and U_A contains 1 with a nonzero coordinate there. Likewise for beta. For the argument below the important fact is that both degeneracy loci have no component equal to one of the exceptional coordinate lines. Indeed such a line has eleven distinct F-conjugates (because a,b have prime degree eleven). For M the common divisor degree in each variable is at most three; for N its maximal minors have bidegree (3,3). Therefore neither common divisor can contain those eleven lines. It follows that all divisorial rank-drop components of M and N coincide set-theoretically.

## 3. Tangency and diagonal rank correction

At the actual pair with embedding index i, both alpha and beta vanish at coordinate i and are nonzero at every other coordinate. The lifted relation space W consisting of (u,v) as above has dimension 2+4=6, because dim ker M=5-3=2. Consider the map W -> Fbar^2, (u,v) |-> (u_i,v_i). It vanishes on the four-dimensional ambiguity. On ker M these two numbers, up to nonzero normalization factors, are exactly the first derivatives in A and B of the tensor equation at p_i; the derivatives in C and D vanish automatically because the whole AB contraction is zero. Since the full derivative map has kernel the line T_i, the rank r of this evaluation map on W is either one or two, and r=1 iff T_i is contained in ker M.

Let d=dim ker N at this diagonal pair. The preimage of this kernel in K tensor Fbar has dimension d+4. The map w |-> (beta w,-alpha w) from it onto the subspace of W with u_i=v_i=0 is surjective, by coordinatewise division outside i, and has one-dimensional kernel, the ith coordinate axis. Thus d+3=6-r, or d=3-r. In particular

    rank N=5 iff r=1 iff T_i is in ker M,
    rank N=6 iff r=2.

If rank N=5 and the point were isolated in its maximal-minor locus, the rank-five pivot again identifies the local locus with its left-annihilator incidence. The latter is defined by seven sections of O(1) on the seven-dimensional bundle of lines in

    ((K/U_A)* tensor O(-1,0)) + ((K/U_B)* tensor O(0,-1)).

Its O(1) is globally generated. Write h,k for the ruling classes. The target bundle of N has c_1=3h+3k, c_2=9hk; the top self-intersection of O(1) on the incidence bundle is int_X(c_1^2-c_2)=18-9=9. Thus at most nine isolated common zeros, with multiplicity, are possible, whereas the F-defined rank-drop scheme would contain the eleven conjugate isolated rank-five points. This is impossible. Hence rank N=5 at the actual pair implies a divisor through it; by Section 2 it is a divisor for M as well. Conversely a divisor of M through the pair is a divisor of N, so rank N<=5 there, necessarily equal to five.

With adapted tensor coordinates at p_i, all weight-zero and weight-one coefficients of T_i vanish. Contracting the A,B coordinates by their evaluation functionals leaves only the weight-two CD coefficient. Therefore T_i lies in ker M exactly when that coefficient vanishes. This proves assertion 3 without assuming that any particular pattern of six coefficients can be realized.

## 4. Generalized common extension and primitive kernel degree

The proof in Sections 1--3 of [the exact rank-ten orbit paper](exact-rank-ten-orbit-agent25.md) does not use the dimension of the full fourfold product space or the dimensions of R_A and R_B. It uses only injectivity of A tensor Q and B tensor Q, degree eleven, compatibility, and q>=361. In detail let R_A=U_A cap a^-1 U_A and R_B=U_B cap b^-1 U_B. A hypothetical w in their intersection outside Q extends Q to a five-space V'=Q+Fw, where both AV'=U_A and BV'=U_B. The proof constructs two monic quadratics for the A and B multiplier conditions on a hyperplane of V', with its restriction to Q pure. The actual field evaluation gives a common zero. A nonzero difference of linear coefficients yields a (4,4) resultant with a geometrically integral factor through the degree-eleven orbit; genus <=9 and Hasse--Weil give a rational point away from the difference. Equal linear coefficients reduce to a (2,2) factor and a degree-two cover of genus <=5, or to Chevalley--Warning. Every rational common zero is a four-dimensional carrier. All bounds and the nonvanishing of a nonzero bilinear coefficient at the actual pair use only the stated eligibility and compatibility. Hence R_A cap R_B=Q here too.

The polynomial syzygy description of Section 4 in that paper is likewise independent of the dimension of L. For s,t>=1, a bidegree-(s,t) syzygy of M is precisely a polynomial w of bidegree (s-1,t-1) over K with alpha w in U_A-valued polynomials and beta w in U_B-valued polynomials, modulo Q-valued polynomials. The proof lifts through the two annihilator subbundles using H^1(O(s-1,t-1))=0 and divides the coprime alpha,beta over K. In particular a (1,1) syzygy is exactly (R_A cap R_B)/Q, so none exists. If dim A^2 Q=11, then dim R_A=16-11=5, and R_A/Q is one-dimensional. When s=1, all coefficients of w are in R_A; modulo Q write w=w_A f(y) for a fixed representative w_A and a scalar polynomial f. If f is nonzero, the beta condition forces w_A and b w_A both in U_B, contrary to the intersection obstruction. Thus there are no (1,t) syzygies in this case. The symmetric statement holds when B^2 Q has rank eleven.

The five maximal minors of the 4x5 matrix M give its cofactor kernel; after division by G their primitive bidegree is (4-g,4-h). They give a nonzero polynomial syzygy. Since no (1,1) syzygy exists, (g,h)!=(3,3). The one-sided exclusions prove the other bounds of assertion 4.

## Status and next obligations

These are necessary conditions on a hypothetical degree-eleven full-rank system. They do not prove the nonexistence of such a system, including for large q. The new connection between the geometric contraction components and the second-order part of T_i suggests classifying the possible zero patterns of this quadratic coefficient array and the one-sided polynomial chains when a squared triple rank is ten. The companion [Lean scalar and arithmetic core](../sims/RankElevenOrbit25.lean) checks the finite degree and multiplicity bounds, dimension correction arithmetic, scalar division identities, and a chain identity for that next direction; all 12 declarations passed ordinary Lean 4.36.0-rc2 kernel checking, no sorry or new axioms (only standard propext, Classical.choice, Quot.sound where used). The geometric arguments and earlier theorems are not claimed end-to-end formalized. Independent mathematical review is requested.
