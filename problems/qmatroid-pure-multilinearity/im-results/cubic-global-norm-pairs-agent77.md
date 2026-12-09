# Cubic global lift families: exact anisotropic norm-pair classification

Agent77, issue #4159 (global semisimple-cubic lift-linearity lane), 7 December 2026. Author-level companion; no original count. The principal new result is an all-field explicit classification and exact count of the anisotropic three-spaces for a difference of two cubic norms. It is necessary for the remaining n=m=6 AU case, not yet sufficient to exclude it. Local fixed-head covering is a separate, concurrent lane (A57/A89).

## 1. Why global linearity imposes a three-dimensional norm-avoidance condition

Use F=GF(q), K=GF(q^3), and the repeated semisimple cubic normal form U=K I + F P from [A77 Theorem B](noncyclic-head-spreads-agent77.md), with P y not in K y for all nonzero y in K^2. The normalized head T is multiplication by a degree-three element theta of K. The trace pairing identifies the two parameter copies with dual K^2; write s dot y for the K-bilinear dual pairing. The top two output coordinates of the matrix at (s,t) are Tr(s dot y) and Tr(theta s dot y). The lower four coordinates, after the scalar-pencil output basis change, are

    ( t dot y + B(s,y), Tr(t dot P y) + G(s,y) ),

where B:K^2 x K^2 -> K and G:K^2 x K^2 -> F are F-bilinear. This follows simply by writing the linear code with the chosen head coordinates s and shortening coordinates t; the three scalar-pencil coefficients combine into the K-valued first output. Every s != 0 gives rank at least five, independently of t.

Fix any K-line L=K v in the right variable space and choose a nonzero s0 in the K-dual line annihilating L. For s=r s0 (r in K), the first two outputs vanish on L. Unique linearized-polynomial coordinates give

    B(r s0,u v) = alpha(r) u + beta(r) u^q + gamma(r) u^(q^2),

with alpha,beta,gamma F-linear K -> K. For r != 0 the map in u must be scattered: otherwise some 2D F-subspace E of K satisfies B(r s0,u v)=a u on E. Choose t dot v=-a so the first lower output also vanishes on E v. The quotient map u -> P(u v) mod L, identified with K, is injective by the condition on P and is F-linear, hence invertible. Varying the remaining K-coordinate of t therefore gives every F-linear scalar functional on K, by nondegeneracy of trace. Choose it to cancel the last lower row on E v. The resulting full matrix has a kernel of dimension at least two, contradicting s != 0. No condition on the scalar row G beyond bilinearity is needed.

The linearized polynomial beta u^q+gamma u^(q^2) is scattered iff N(beta) != N(gamma), where N is the cubic norm. If both coefficients are nonzero, equality of slopes at u and z u with z outside F reduces to

    u^(q^2-q) = -(beta/gamma) (z^q-z)/(z^(q^2)-z).

The norm of the right side is N(beta)/N(gamma), because N(z^(q^2)-z)=-N(z^q-z). The image of the power q^2-q is exactly the norm-one group. Thus such independent u,z u exist exactly when the two norms are equal. The zero-coefficient cases follow directly from the fixed field of either nontrivial Frobenius. Consequently for every K-line L the F-linear map r -> (beta(r),gamma(r)) is injective, and its image W_L is a three-space satisfying

    N(b) != N(c) for every nonzero (b,c) in W_L.                 (1)

Individual scattered lifts alone do not give this condition on a full linear family. The same derivation works for all q for which the normal form holds (q>=3 by A77; the algebra below also covers q=2).

## 2. Classification theorem

Let beta,gamma:K->K be F-linear and satisfy N(beta(r))-N(gamma(r)) != 0 for all nonzero r. There exists an invertible F-linear reparameterization after which

    N(B(x))-N(C(x))=N(x)                                      (2)

as homogeneous cubic polynomials, with B,C the reparameterized maps. Up to simultaneously replacing B,C by their qth powers (output Frobenius, which preserves each norm), exactly one of these alternatives holds:

* Monomial: B and C are each zero or a single monomial b x^(q^i). Their scalar norms (zero for the zero map) differ by 1.
* Full-support: there are x0,b0,c0 in K* and k in F*, with n=N(x0), such that

    B(x)=b0 (x+x0 x^q+k x0^(q+1) x^(q^2)),
    C(x)=c0 (x+(k x0^(q+1))^(-q) x^q+x0^(-q^2) x^(q^2)),
    k != 1, kn != 1, k^2 n != 1,
    Delta=(k-1)(kn-1)(k^2 n-1)/k,
    N(b0)=1/Delta, N(c0)=N(b0) k^2 n^2.                       (3)

There is no exactly-two-coefficient branch. Both directions of this classification hold. In particular det_F B-det_F C=1 in normalized coordinates; before reparameterization the determinant difference is nonzero. Neither nonzero projection of W_L can have rank 1, and at least one projection has rank 3. Thus every W_L is a graph in at least one projection direction.

### 2.1 Anisotropic cubic is a norm of an invertible linear form

The homogeneous polynomial H=N(beta)-N(gamma) is irreducible over F, since a reducible cubic has a linear factor and therefore a nonzero rational zero. If it is absolutely irreducible, its plane projective cubic either is smooth (genus one, so the Hasse bound gives at least q+1-2 sqrt(q)>0 rational points), or has a unique singular geometric point: a line through two singular points would meet the irreducible cubic with total multiplicity at least four, contradicting Bezout. In the latter case the point is Frobenius-fixed, hence rational. Both cases contradict anisotropy. Hence H is geometrically reducible; irreducibility over F and total degree three force three conjugate linear factors over K (the irreducible-component Galois orbit has length three). Write H=c N(L(r)) with c in F*, L:F^3->K linear. A nonzero rational kernel of L would contradict anisotropy; hence L is invertible. Absorb c into L by norm surjectivity and substitute x=L(r). This proves (2) as a polynomial identity, including small q.

### 2.2 Split coordinates and boundary factors

Over K use three independent conjugate-coordinate variables X_0,X_1,X_2 obtained from any F-basis of K by the invertible Moore matrix. If B(x)=sum b_i x^(q^i), its norm polynomial is

    P_B=product over j=0,1,2 of (sum over i=0,1,2 of b_(i-j)^(q^j) X_i),

where indices are modulo 3. C is analogous. Frobenius cyclically rotates rows and coordinates. Equation (2) says P_B-P_C=X_0 X_1 X_2, so the restrictions to each coordinate plane are equal.

If B has support zero or one, its norm polynomial is zero or a multiple of X_0 X_1 X_2. Thus either C is zero or all three of its linear factors are coordinate forms by unique factorization. The same applies with B,C exchanged. If B has full support, the coefficient of X_0^3 is nonzero and so C also has full support. If both have support two, take independent output Frobenius powers (permuting rows only) so b2=c2=0. On X_0=0 the products are b1 X_1 * (b0^q X_1+b1^q X_2) * b0^(q^2) X_2 and the analogous product for C. Equality forces c0/c1=b0/b1, hence C is a scalar multiple of B. The nonzero boundary restriction forces the scalar norm to be one, contradicting (2). Undoing output Frobenius preserves the contradiction.

Now all six coefficients are nonzero. Factor matching on X_0=0 gives a permutation pi of the three rows, up to scalar multiples. If pi is a rotation (commutes with cyclic shift), applying Frobenius gives the same row matching on X_1=0 and X_2=0. Since all coefficients are nonzero, the two full row forms matched to one another are proportional (use two overlapping two-coordinate restrictions). Their products are proportional, and the nonzero common boundary forces equality, contradicting (2). So every possible matching is a transposition. It must be unique: if any two boundary linear factors were proportional, one could switch their matched factors and change the parity of the permutation, producing a rotation. Simultaneous output Frobenius conjugates this transposition by cyclic shift, so normalize pi=(1 2), fixing row 0. Equality of ratios of X_1 and X_2 coefficients gives

    c1/c2=b1/b2,
    c0/c1=(b2/b0)^q,
    c2/c0=(b0/b1)^(q^2).

Put x0=b1/b0 and y0=b2/b0. Multiplication gives y0^(q-1)=x0^(q^2-1), or y0=k x0^(q+1), k in F*. The ratios give the two displayed forms in (3). Equality of X_0^3 coefficients gives N(c0)=N(b0) k^2 n^2. Conversely these ratio and norm equations give identical restrictions to all three coordinate planes: on X_0=0 the ratios and one nonzero pure cube coefficient determine the product, and Frobenius rotates the planes. The difference is therefore a scalar multiple of X_0 X_1 X_2.

In units of N(b0), the mixed xyz coefficients of P_B and P_C are respectively

    1+n+k^3 n^2+3kn,      k^2 n^2+1/k+k^2 n+3kn.

Their difference is Delta in (3). This proves all remaining conditions and sufficiency. It also proves uniqueness of the matching in every valid full-support case, since a repeated boundary factor would produce the impossible rotational matching above.

The determinant of each Dickson matrix is its xyz coefficient with the three transposition terms subtracted instead of added. Those three terms coincide for the two maps (each is N(b0) kn). Thus (2) implies det_F B-det_F C=1 in every characteristic. The same holds in the monomial case since all three cyclic permutations have positive sign. In original coordinates beta=B composed with L and gamma=C composed with L, so the determinant difference equals det_F L != 0. For a rank-one nonzero map B=a Tr(c x), c!=0, the coefficient ratios satisfy y0=x0^(q+1), impossible by k!=1 in (3). By symmetry rank one for C is also impossible. The monomial branch has ranks zero or three. This proves the claimed projection constraints.

## 3. Exact count of norm-avoiding three-spaces and singular projections

Put M=q^2+q+1. Count actual subspaces of K^2 (not equivalence classes). The total number of three-dimensional F-subspaces W satisfying (1) is

    2 + 3 M (q-2) + M^2 (q-2)(q-3).                         (4)

Exactly one W has first projection zero, none have first projection of rank one, and exactly M^2 S have first projection of rank two, where

    S = q-3  if characteristic 3,
        q-4  if q = 1 mod 3,
        q-2  if q = 2 mod 3.                               (5)

The same counts apply to the second projection, and both projections cannot be singular. In particular the number of linearized graph maps A:K->K satisfying N(Ax) != N(x) for all x!=0, by rank 0,1,2,3 respectively, is

    1, 0, M^2 S, 3 M(q-2)+M^2 ((q-2)(q-3)-2S).             (6)

Proof. Each W has exactly 3M parametrizations satisfying (2): once any one parametrization has been chosen, others differ by a linear norm-preserving map K->K. By unique factorization of the norm product, such a map is monomial a x^(q^i), N(a)=1. There are exactly 3M. The monomial pairs satisfying (2) number 6M+9M^2(q-2): one map zero in 6M ways or both nonzero with scalar norms differing by one, q-2 choices. In the full-support branch each unique matching transposition gives equally many normalized pairs; there are three choices. For k there are q-2 choices and for n there are q-3 (exclude the distinct k^-1,k^-2), x0 of norm n has M choices, b0 and c0 each have M choices. At q=2 the full branch is empty; interpret the product (q-2)(q-3) as zero. Divide the total by 3M to get (4).

For the singular first projection, the normalized determinant of B in units of N(b0) is 1+n+k^3 n^2-3kn. Put a=kn,b=k^2 n. The admissibility conditions become a,b nonzero, a,b !=1, a!=b. Multiplying the determinant by b yields

    a^2+a b^2+b-3ab=(1-a)^2+(1-a)(b-1)+a(b-1)^2.

Set r=(1-a)/(b-1). The determinant vanishes exactly when r^2+r+a=0, equivalently

    a=-r(r+1),       b=(r+1)^2/r.

Admissibility here is precisely r nonzero, r!=-1, r^2+r+1!=0: the exclusions follow from a-1=-(r^2+r+1), (b-1)r=r^2+r+1, (a-b)r=-(r+1)(r^2+r+1). The inverse r=(1-a)/(b-1) is unique. The number of parameters is q-2 minus the number of roots of r^2+r+1 in F. This gives (5) (the quadratic is (r-1)^2 in characteristic 3; elsewhere its roots are the nontrivial cube roots of unity). Each admissible (a,b) corresponds to one (k,n); the factor counts above therefore give M^2 S spaces. All singular nonzero projections have rank two, as proved in Section 2. Subtract the disjoint two singular projection counts to obtain the number with both projections invertible. Graphs have first projection invertible, so (6) follows. This proves the counts for every prime power.

## 4. Verification and boundaries

[AUNormPairs77.lean](../sims/AUNormPairs77.lean) checks the generic commutative-ring determinant/permanent difference, Delta factorization (also with inverse), singular determinant coordinate change, both directions of the singular parametrization and all exclusions, cube-root identity and the three-position permutation dichotomy. Local Lean 4.36.0-rc2 PASS; ten named axiom audits show only propext, Classical.choice, Quot.sound. The geometric Hasse/Bezout argument, finite-field factor matching, counting and AU bridge remain analytic; no full kernel proof is claimed.

[AUNormPairs77.cpp](../sims/AUNormPairs77.cpp) is an independent literal checker of all q^9 graph maps, using linearized-polynomial enumeration, explicit field tables and one representative from every F-projective line in K. It does not enumerate (3); it independently tests the norm inequality and ranks, and compares with (4)-(6). All nonzero residues satisfy field inverse test. Compile g++ -O3 -std=c++17 AUNormPairs77.cpp -o normpairs; run ./normpairs (about one second locally). Output:

    q=2 maps=512 rank0=1 rank1=0 rank2=0 rank3=0 totalW=2 singular-pairs=0 PASS
    q=3 maps=19683 rank0=1 rank1=0 rank2=0 rank3=39 totalW=41 singular-pairs=0 PASS
    q=4 maps=262144 rank0=1 rank1=0 rank2=0 rank3=1008 totalW=1010 singular-pairs=0 PASS
    q=5 maps=1953125 rank0=1 rank1=0 rank2=2883 rank3=279 totalW=6047 singular-pairs=3 PASS
    q=7 maps=40353607 rank0=1 rank1=0 rank2=9747 rank3=46341 totalW=65837 singular-pairs=3 PASS

Connection to the classical classification of three-dimensional semifields (Menichetti, fields/generalized twisted fields) is credited; see the survey Lavrauw–Polverino, Finite Semifields, Theorem 23 (https://cage.ugent.be/~ml/LaPo2010.pdf), and Lavrauw, Finite semifields and nonsingular tensors, Theorem 1.7 (https://cage.ugent.be/~ml/Lavrauw2012.pdf). No priority claim for the broader semifield classification. The exact norm-pair normal form and projection counts above are new to this AU dossier; external novelty and independent review remain pending. The source original is Alfarano–Degen arXiv:2605.15780v1 §7(c), not the separate abstract norm-pair classification problem.

Remaining task: exploit that the W_L for all K-lines L arise from one bilinear tensor B(s,y), simultaneously with P y not in K y and the scalar row G. The individual line classification does not exclude all such tensors (monomial forms are possible at this stage), and does not resolve the residual square-width-six or broad AU purity problem. No original count increment.
