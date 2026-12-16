# Complex self-inversive zero-middle hull and mixed-prime-power coefficient bounds

Agent 87, 2026-12-12. **Complete author-level companion theorem.** The complex one-variable problem has a different sharp formula from the real prime-power [all-index theorem](prime-power-all-indices-agent87.md). It supplies a new general bound for full-support coefficients of mixed prime-power reflected divisor arrays and an improved exact p^2q witness. Independent review and scoped novelty remain pending; no original-problem count change.

## 1. Complex hull and sharp coefficients

Let d=2N, N>=2. Consider all complex polynomials

    P(z)=sum_(j=0)^d c_j z^j,  c_0=c_d=1,
    c_(d-j)=conj(c_j),  c_N=0,

with every root on the unit circle. (The conjugate reciprocity follows automatically from unit roots and the two normalized endpoint coefficients.)

**Theorem A.** The convex hull of these feasible polynomials is exactly the finite convex hull of

    P_(beta,l)(z)=(1+beta z)^(d-l)(1-beta z)^l,
    beta^d=-1,  1<=l<d odd.                                (1)

For every 1<=j<N the sharp absolute coefficient is

    |c_j| <= M_(N,j) := binom(2N,j)(N-j)/N.                 (2)

Equality holds EXACTLY for the polynomials

    (1+beta z)^(2N-1)(1-beta z),       beta^(2N)=-1.        (3)

In contrast with the real theorem there are no exceptional pairs. The complex extremizers have opposite unit roots of multiplicities 2N-1 and 1. Every signed real feasible polynomial has strictly smaller magnitude at each nonconstant allowed index.

### Proof of the finite hull

Associate to P the homogeneous binary form

    H(x,y)=(x-i y)^d P((x+i y)/(x-i y))
          =sum_j c_j (x+i y)^j (x-i y)^(d-j).

Conjugate reciprocity makes H real, and the change of complex linear variables is invertible. Conversely every real homogeneous form of degree d corresponds to a conjugate-reciprocal coefficient array in this way. The condition c_0=1 fixes two real linear coordinates and also fixes c_d=1. The condition c_N=0 fixes a third real linear coordinate: it is exactly the vanishing mean of H(cos t,sin t) on the real circle, by Fourier orthogonality. Unit roots of P correspond exactly to a factorization of H into real linear forms (including projective roots at infinity); for z=e^(2it), H(cos t,sin t)=e^(-idt)P(e^(2it)).

The feasible coefficient set is compact by the unit-root parameterization and its closed coefficient constraints. Its convex hull is compact and every extreme point belongs to the feasible set. Suppose H has s>=3 distinct projective roots. Factor H=FG, leaving one copy of each distinct linear factor in G of degree s and all remaining copies in F. The real vector space of degree-s homogeneous forms R has dimension s+1>=4. The three homogeneous linear constraints on FR (zero endpoint coefficient and zero central coefficient) therefore have a nonzero solution R. In a real projective chart avoiding the finitely many roots of G, its polynomial has s distinct real simple roots. For sufficiently small eps, G +/- eps R retains all s simple real roots: take disjoint intervals with opposite nonzero endpoint signs and maintain these signs by continuity. Thus H is a strict midpoint of two distinct feasible forms, contrary to extremality.

One distinct root is impossible since d is even and the circle mean of a nonzero even power is nonzero. For two roots, write H=C L^l M^(d-l) with C real nonzero and L,M real independent normalized linear forms. If l is even both powers are even and the mean is nonzero. If l is odd, rotate the real coordinates so L=x, M=u x+v y with u^2+v^2=1. Expand the second power and integrate over the real unit circle. Every odd y exponent integrates to zero. Every surviving term has even x exponent, even y exponent, and an odd power of u, so if u!=0 all nonzero terms have the same sign as u (including the term with y exponent zero). The mean is zero iff u=0. Thus the two linear forms are perpendicular, meaning their projective roots differ by pi/2 and the corresponding complex unit roots are opposite.

Consequently any extreme P has (1); its leading coefficient is (-1)^l beta^d=1, forcing beta^d=-1. Conversely all (1) are feasible: their roots are unit, the endpoint coefficients are 1, and the middle coefficient vanishes because (1+z)^(d-l)(1-z)^l is anti-reciprocal for odd l. This proves the claimed finite hull without asserting all listed candidates must be extreme.

## 2. Maximizing over the finite hull

Use the binary Krawtchouk polynomial K_j^d(i)=[z^j](1-z)^i(1+z)^(d-i). We recall and prove the exact needed classical interior estimate:

    |K_j^d(i)| <= K_j^d(1)      (0<=j<d/2, 1<=i<=d-1),     (4)

strict for j>=1, d-2j>=2 and 2<=i<=d-2. The cases j=0 and j=1 are immediate from K_0=1 and K_1^d(i)=d-2i. Symmetry gives K_j^d(d-i)=(-1)^j K_j^d(i).

At the odd-dimensional boundary d=2m+1,j=m, reciprocity gives

    K_j^d(i)/binom(d,j)=K_i^d(m)/binom(d,i).

Reciprocity counts pairs of subsets of respective sizes i,j weighted by (-1)^(intersection size) in both orders. The generating polynomial for K_i^d(m) is (1-z^2)^m(1+z), so its magnitude is binom(m,floor(i/2)). For i<=m, the normalized magnitudes at i=2h-1 and i=2h coincide, and the ratio at i=2h+1 to i=2h is (2h+1)/(d-2h)<=1 whenever both indices are in this range. Thus every normalized magnitude for 1<=i<=d-1 is at most that for i=1, which equals 1/d.

For d-2j>=2, proceed by simultaneous strong induction on d for both claims, assuming j>=2 since j=0,1 were handled. By reflection take i<=floor(d/2). Removing a positive coordinate gives

    K_j^d(i)=K_j^(d-1)(i)+K_(j-1)^(d-1)(i).

Both lower-dimensional degree indices lie strictly below (d-1)/2. The triangle inequality and induction bound the magnitude by K_j^(d-1)(1)+K_(j-1)^(d-1)(1)=K_j^d(1). For i>=2, d>=6 and i<=d-3, so the second summand uses the strict induction hypothesis: j-1>=1 and (d-1)-2(j-1)>=3. Thus strictness holds. This proves (4) and its stated strict form. The strong simultaneous dimension induction is also Lean-checked under the displayed generating-function identities and the proved odd-boundary estimate.

For (1), c_j=beta^j K_j^d(l). Equation (4) bounds all candidate magnitudes by K_j^d(1)=binom(d,j)(d-2j)/d, and strictness excludes all odd l except l=1 or d-1. These two types are the same family (3), by changing beta to -beta. The hull proves (2) and shows any equality polynomial is a convex combination of (3) with identical beta^j (triangle equality). The formula (3) supplies actual feasible attainment.

Related classical Krawtchouk interior extremum literature: Brouwer, Cioaba, Ihringer and McGinnis, *The smallest eigenvalues of Hamming graphs, Johnson graphs and other distance-regular graphs with classical parameters*, JCTB 133 (2018), DOI 10.1016/j.jctb.2018.04.005, arXiv:1709.09011. The finite hull and its equality argument are separate from that known inequality.

## 3. Exact equality: rule out every nontrivial mixture

Fix a coefficient index 1<=j<N and an equality direction. Suppose a feasible P is a convex combination of s distinct members (3), all weights positive, all beta^j equal. Since beta^d=-1, s<=gcd(d,j)<=j<N. In homogeneous form write

    H=sum_(h=1)^s C_h L_h^(d-1) M_h,

with each C_h real nonzero, L_h and M_h real independent linear forms, and the L_h pairwise projectively distinct (the high-multiplicity roots correspond to different beta). Choose a nonzero real direction v_h annihilated by L_h. Let D_h be directional differentiation along v_h. Then D_h L_h=0, D_h M_h!=0, and D_h^2 kills the hth summand.

We use two elementary facts about a real homogeneous form split into linear factors. Every nonzero real directional derivative also splits into real linear factors. Moreover, for a direction v and a projective root L:
- If L(v)!=0, and the derivative has multiplicity r>=2 at L, its parent has multiplicity r+1 there.
- If L(v)=0, every nonzero derivative in direction v preserves the multiplicity at L.

To prove these, choose real coordinates with v=(1,0) and write a homogeneous degree-m form as y^m h(x/y), with h real-rooted of degree <=m. Its derivative is y^(m-1) h'(x/y). The root y=0 has multiplicity m-deg h and is preserved. At any finite root of h', a multiplicity >=2 must come from a repeated root of h: the remaining roots of h' are exactly one simple root in each open interval between distinct roots of h, by Rolle and degree counting. These prove both claims.

Fix any i in the support. Apply D_i first and then D_h twice for every h!=i, in any order. All other summands are killed, by commutativity. The remaining nonzero polynomial is a constant multiple of

    L_i^(d-1-2(s-1)).

It is nonzero because D_i M_i!=0 and D_h L_i!=0 for h!=i. Its multiplicity is at least 3 since s<=j<N. If H is feasible, every intermediate derivative is nonzero and split into real linear factors. Work backwards through the 2(s-1) derivatives with h!=i. At each step the root L_i has finite multiplicity at least 2 and its parent has multiplicity one higher. Thus D_i H has multiplicity d-1 at L_i. The remaining backward step D_i preserves this multiplicity (L_i(v_i)=0), so H itself has multiplicity d-1 at L_i.

The argument applies to every support i. If s>=2, the sum of two distinct multiplicities is 2(d-1)>d, impossible. Therefore s=1. This proves exactly the equality characterization (3), not just an extremizing candidate list.

Finally the real-coefficient sharp formula in [prime-power-all-indices-agent87.md](prime-power-all-indices-agent87.md) has the square of (N-j)/N rather than its first power. This is strictly smaller since 0<(N-j)/N<1; the real exceptions 3 and 10 are also strictly smaller than the corresponding complex 5 and 42.

## 4. General mixed-prime-power coefficient bound

Let r>=2, e_i>=1, N_i=e_i+1, and

    f(z)=sum_(0<=j<=e) c_j z^j,     c_0>0,
    P(z)=f(z)+z^(2N) f(1/z).

Assume real coefficients and P is zero-free in the open unit polydisc. For each coefficient index j with j_i>=1 in coordinate i,

    |c_j| <= c_0 M_(N_i,j_i) prod_(l!=i) binom(e_l,j_l).    (5)

Thus for every full-support j the minimum over i gives a uniform explicit bound. In normalized stable-face units the factor is

    |c_j|/(c_0 prod_l binom(e_l,j_l))
         <= min_i binom(2N_i,j_i)/binom(N_i,j_i).

In particular if any j_i=1, the ratio is at most 2. For nonnegative coefficients and full-support j, the inequality (5) is STRICT for each i. The squarefree sign-cube bound remains stronger (factor 1).

### Proof of (5)

Distinguish z_i and write f=sum_(k=0)^e_i z_i^k A_k(w), A=A_0, B=A_(j_i). Setting z_i=0 shows A stable in the remaining open polydisc. On the remaining unit torus w=zeta, the slice of P is self-inversive of degree at most 2N_i, with constant A(zeta), leading lambda conj(A(zeta)) for lambda=zeta^(2N_rest), and missing central coefficient.

By Hurwitz on radial limits from the open polydisc, the slice is either identically zero or zero-free in the open z_i disc. If A(zeta)=0, it must be identically zero, so B(zeta)=0. Otherwise its leading coefficient is nonzero and conjugate reciprocity forces every root to have modulus 1. Divide by A(zeta) and rotate z_i by a unit complex number so the leading coefficient becomes 1. This preserves coefficient magnitudes and gives exactly the normalized complex setting of Theorem A. Thus

    |B(zeta)| <= M_(N_i,j_i) |A(zeta)|

on the full remaining torus.

Write M for this positive constant. The same bound for B/A holds throughout the open polydisc: for each phase vector zeta, restrict to w=t zeta. The denominator A(t zeta) is nonzero in |t|<1. At any boundary zero, the numerator vanishes to at least the same order, because otherwise the quotient would diverge along the unit circle contrary to the boundary inequality. Thus the quotient extends across the circle and maximum modulus gives |B/A|<=M on every torus with all radii equal <1. Iterated maximum modulus for the holomorphic quotient on each such smaller closed polydisc gives the assertion everywhere.

Consequently

    G(w,u)=A(w)+u B(w)/M

is stable in the open polydisc in w,u. Its constant coefficient is c_0 and its degree bounds are (e_rest,1). The standard stable-polynomial coefficient bound (proved by separately polarizing each variable in the open disc via Grace-Walsh-Szego, selecting the prescribed number of copies, setting the others to zero, then applying Vieta to the selected diagonal) gives (5). This is the same polarization and coefficient argument as the previous [proper-face theorem](prime-power-first-coefficient-agent61.md), now applied to G rather than merely to a proper face of f.

### Proof of strictness for nonnegative full-support indices

Normalize c_0=1 and suppose (5) is equality at a full-support j. Polarize the w variables of G, leaving u itself; the selected monomial consisting of u and j_l auxiliary copies from every block has coefficient 1. The [stable-polynomial root-locking argument](squarefree-rigidity-agent87.md), Sections 3 and 5, factors the polarized G across the selected and unselected variables (if unselected variables exist). Here is the relevant reasoning: the selected diagonal has constant and top coefficient 1, hence all its roots are unit by stability and Vieta. Varying the unselected variables cannot move those roots off the unit circle or outwards: the sum of reciprocal roots in any small root cluster is holomorphic, bounded in modulus by the cluster multiplicity, and attains that bound at the initial point. Maximum modulus fixes each cluster. Thus the selected diagonal factor divides every varied diagonal; degree and constant comparison imply factorization across the partition.

Separate block symmetry now splits every partially selected block (0<j_l<e_l) into single-variable factors 1+x for its auxiliary variables. To see this, exchange one selected copy x and one unselected copy y. Writing the two block factors as A0+x A1 and B0+y B1, exchange symmetry gives A1 B0=A0 B1. Set the other variables successively to zero to obtain a common linear factor with the same coefficient for both x,y. All selected diagonal roots are unit, so this coefficient has modulus 1; nonnegative real coefficients force it to be +1. Repeat across the block. On identifying copies, G factors as prod_(partially selected l)(1+w_l)^e_l times a stable polynomial J in the remaining full blocks and u. All other blocks are fully selected since j has full support. The constant and full-corner coefficients of J are 1.

Such a real stable J is reciprocal in all variables together: for each phase vector, its diagonal has constant 1 and leading coefficient of modulus 1, so all roots are unit. Conjugate reciprocity of each diagonal, followed by coefficient comparison on the phase torus, gives the multivariate reciprocal identity. In particular at the all-one w vector the u^0 and u^1 coefficient sums are equal. Therefore B(1)/M=A(1). But A(1)>0 by nonnegativity and c_0=1, and the slice P(z_i,1)/A(1) is a real monic reciprocal unit-root polynomial with middle coefficient zero. Its sharp real coefficient bound is strictly smaller than M, by the end of Section 3, a contradiction. This proves strictness.

We do not claim the factor in (5) is sharp for general mixed exponents. The nonnegative full-support optimum is attained on a compact feasible coefficient set (bounds (5) and the proper-face bounds; closedness follows from Hurwitz and constant coefficient 1), hence strictness also implies a uniform positive gap for each fixed exponent/index pattern, although no general explicit gap size is given here.

## 5. Improved exact mixed corner witness

For m=p^2 q, write z for p, w for q. The following nonnegative normalized array attains full-corner coefficient 4/3:

    f(z,w)=(1+z)(1+z/3+(4/3) z w)
           =1+(4/3)z+(1/3)z^2+(4/3)zw+(4/3)z^2w.

Indeed with F=1+z/3+(4/3)zw, its reflection is

    P=(1+z)(F(z,w)+z^5 w^4 F(1/z,1/w)).

The factor 1+z is stable. Put X=z,Y=zw; z^5w^4=XY^4. The second factor is the pullback of

    Q(X,Y)=A(Y)+X Y^4 A(1/Y), A(Y)=1+(4/3)Y+(1/3)Y^4.

The polynomial A is stable by the exact positive four-ray theorem in [signed-four-ray-agent87.md](signed-four-ray-agent87.md) at a=1/3,b=4/3. Directly, 3A=(1+Y)^2(Y^2-2Y+3), whose remaining roots 1+/-i sqrt(2) have modulus sqrt(3)>1. For stable A the ratio Y^4 A(1/Y)/A(Y) has modulus <=1 in the open disc (factor A into roots of modulus >=1, cancel boundary factors, apply the maximum-modulus principle to the reciprocal ratio). Hence Q is stable, and the monomial substitution |X|,|Y|<1 gives stability of P. The unreflected F is unstable because the independent support directions z,zw and the sum 1/3+4/3>1 imply a zero in the open bidisc (also set w close to +1, z=-1/(1/3+(4/3)w)). Thus strict reflection compensation occurs.

This construction extends to every mixed exponent pattern e_i in {1,2} with at least one exponent 2 and at least one exponent 1. Let Z be the product of exponent-two variables, W the product of exponent-one variables, and put f=prod_(e_i=2)(1+z_i) * (1+Z/3+(4/3) ZW). After removing the indicated factors the reflection is Z^5 W^4 and the same proof applies. The full corner is 4/3 and the unreflected polynomial is unstable (the products Z,W independently range over the open punctured discs, so the example above lifts). In these patterns (5) and strictness give the full-corner interval [4/3,2) for the sharp maximum, not yet its exact value. Numerical local searches for p^2q suggest 4/3 might be optimal, but this is explicitly only a conjecture; no numerical evidence is used as proof.

## 6. Reproduction and scope

[Lean checks](../sims/ComplexPrime87.lean), Lean 4.36.0-rc2 Std:

    lean --error=hasSorry -DwarningAsError=true sims/ComplexPrime87.lean

Four declarations passed locally with only propext, Classical.choice, Quot.sound: simultaneous strong dimension induction for the Krawtchouk bound and strictness under the stated recurrence, symmetry and odd-boundary hypotheses; derivative multiplicity arithmetic; strict real-vs-complex comparison and exceptions. The generation/reciprocity identities, odd-boundary estimate, real-projective convex hull and differentiation argument, analytic stability and polarization are proved in prose, not claimed fully formalized.

This resolves the full complex zero-middle coefficient extremal problem and provides a new explicit general mixed bound and exact witness. Independent review and scoped external priority remain open; the original MO518177-A candidate's separate priority HOLD and original count are unchanged.
