# Degree-explicit algebraic parameter support via multiplicity jets

Agent 31, 2026-12-15. Author-level partial theorem, independent review and external priority not established. Companion to [halfspace depth](halfspace-depth-circle-incidence-agent31.md) and [shadow compression](shadow-compressed-pencil-incidence-agent31.md), directed issue [#4983](https://github.com/FlareZ123/sniper/issues/4983).

## 1. Theorem: arbitrary singular and ruled parameter surfaces

Let P be m planar points and C a family of b distinct ordinary circles. As in the previous proofs, c=(u_1,u_2,|u|^2-r^2) is the lifted parameter of a circle, and we mark its cyclically consecutive incident point pairs, with one arc retained for a two-point circle. Each pair determines one pencil line L in parameter space. The established rich-lens coplanarity cap is that through any parameter point c at most two of its marked pencil lines lie in a given plane through c.

Suppose all lifted parameters belong to the zero set of one nonzero real polynomial f in three variables of total degree d>=1. No smoothness, squarefreeness, irreducibility, degree bound on the singular locus, or exclusion of ruled surfaces is required. Then

    I(P,C)=O(b+d m+d^(1/3)(m b)^(2/3)).                    (1)

The constant is absolute and the dependence on degree is explicit. In particular for m,b<=N, d=O(1) gives O(N^(4/3)); d=O(N^(1/11-delta)) with delta>0 gives a power improvement over the general balanced 15/11 exponent. This is a degree-explicit version of a two-dimensional parameter-support principle; it is not asserted that the fixed-degree exponent for algebraic circle families is new.

More precisely, if nu(c) is the ordinary vanishing multiplicity of f at c and lambda(L) the smallest derivative order of f which does not vanish identically along L, one can delete at most 2b consecutive-arc marks so that every pencil satisfies

    sum_{surviving marks c on L} (nu(c)-lambda(L))
                           <= d-lambda(L),                 (2)

and every summand is a positive integer. Thus one may sometimes use a much smaller multiplicity cap than d, depending on the local multiplicities.

The same assertions hold in any projective chart where all parameter points are finite and satisfy the polynomial hypothesis. Coplanarity and pencil lines are preserved by projective change of chart.

## 2. Jet deletion; a proof avoiding singular-locus stratification

For each c, define nu(c) to be the minimum total order of a partial derivative of f that is nonzero at c. Since f is nonzero and c lies in its zero set, 1<=nu(c)<=d. For each affine line L, let lambda(L) be the smallest total order of a partial derivative of f whose restriction to L is not identically zero; 0<=lambda(L)<=d. For every c on L, lambda(L)<=nu(c).

Fix c. Choose one derivative g_c of order nu(c)-1 with nonzero gradient at c. This is possible by removing one derivative from any nonzero partial derivative of order nu(c). In addition g_c(c)=0. If a marked pencil L through c has lambda(L)=nu(c), then *every* derivative of order nu(c)-1 vanishes identically along L. In particular g_c vanishes along L, so the direction of L is orthogonal to grad(g_c)(c). All such lines therefore lie in the same tangent plane

    H_c={z: grad(g_c)(c) dot (z-c)=0}.

By the marked coplanarity cap, at most two marks at c have lambda(L)=nu(c). Delete all these marks. This handles singular c without needing to bound the number or the degrees of the irreducible singular components. Notice that the chosen g_c is allowed to vary point by point; the condition lambda(L)=nu(c) makes every possible choice valid.

Now fix a pencil L, and choose a derivative h_L of total order lambda(L) whose restriction to L is a nonzero polynomial. Its univariate degree is at most d-lambda(L). At every surviving c on L, nu(c)>lambda(L), and h_L restricted to L vanishes at c with order at least nu(c)-lambda(L). Indeed every directional derivative of h_L of order less than this is a linear combination of derivatives of f of total order less than nu(c), all zero at c. Distinct c on L are distinct univariate roots. The sum of their multiplicities is at most the univariate degree, which proves (2). In particular there are at most d surviving marks per pencil.

There were at least I-b original arc marks, at most 2b are lost, and the remaining multigraph has at most d parallel edges per unordered point pair. The drawing has O(b^2) crossings, as each two distinct circles have at most two common points. The ordinary multigraph crossing inequality gives O(d m+d^(1/3)(mb)^(2/3)) surviving edges. Adding the losses proves (1).

The nonzero-polynomial hypothesis is necessary. A formal identically-zero defining equation does not constrain the parameter set and cannot be used for this argument.

## 3. Uniform control of plane/sphere unit sections when the opposite class is algebraic

Let A,B be disjoint finite point sets in R^3, of sizes a,b. Suppose A lies on one plane or one sphere of positive radius, and B lies on the zero set of a nonzero polynomial F in three variables of total degree d>=1. Then

    #cross unit pairs(A,B) = O(b+d a+d^(1/3)(ab)^(2/3)).    (3)

The constants are absolute, independent of the plane/sphere radius, the real coefficients of F, and singularities of its zero set. No no-four hypothesis is needed. This is a conditional sharp unit-pair bound when d is fixed. It is also a growing-degree improvement in the same regime as (1).

### Plane sections

After an isometry assume the supporting plane of A is z=0. Write B-points as (u_1,u_2,z). A genuine unit-sphere section has |z|<1 and planar circle parameter (u,w), with

    w=|u|^2+z^2-1,   T=w-|u|^2+1=z^2.

Write the transformed defining polynomial as F(u,z)=F_e(u,z^2)+z F_o(u,z^2), splitting even and odd powers. Then every genuine section parameter satisfies

    G(u,w)=F_e(u,T)^2-T F_o(u,T)^2=0.

The polynomial G has total degree <=2d, since substituting T of degree 2 respects the original weighted monomial degrees. It is nonzero: in the rational function field R(u_1,u_2,w), T is nonsquare, being a monic linear polynomial in w. If G were identically zero, both F_e(u,T) and F_o(u,T) would have to vanish. The substitution (u,T)=(u,w-|u|^2+1) is a polynomial change of variables, so F would be zero, a contradiction.

At most two B-points induce any genuine section parameter (the signs of z). A tangent section contributes at most one pair per center; empty sections contribute none. Apply (1) with degree <=2d, and double for possible multiplicity.

### Sphere sections

After an isometry let the sphere supporting A have center 0 and radius R>0. A center B-point bvec gives the plane section

    bvec dot a=(R^2+|bvec|^2-1)/2.

Separate bvec=0, which contributes at most a unit pairs, and singleton/empty sections, at most b further pairs. Choose a stereographic pole off all A-points and all genuine section circles, possible since a finite union of circles and points is a proper subset of the sphere. Rotate coordinates so the pole is (0,0,R). The inverse chart is

    a(t)=R(2t_x,2t_y,|t|^2-1)/(1+|t|^2).

As in the halfspace-depth theorem, write alpha=(R^2+|bvec|^2-1)/(2R), ell=alpha-b_z!=0, and let (u,w) denote the planar section circle parameter. The exact identities are

    u=(b_x,b_y)/ell, w=(b_z+alpha)/ell,
    bvec=ell v,   v=(u_1,u_2,(w-1)/2),
    alpha=ell (w+1)/2.

Consequently, putting N=|v|^2,

    Q(ell)=N ell^2-R(w+1)ell+R^2-1=0.                      (4)

Let H(ell)=F(ell v), a polynomial in ell of degree at most d with coefficients of parameter degree at most d.

If R!=1, take G(u,w) to be the resultant in ell of Q and H. Its degree is <=4d: it is homogeneous of degree deg_ell H<=d in the quadratic coefficients (parameter degree <=2), and of degree 2 in the coefficients of H (parameter degree <=d). This statement also applies when deg_ell H is zero, using the usual constant-polynomial resultant. Every genuine section center belonging to F=0 gives a common root, so G vanishes at its section parameter.

We verify that G is nonzero. Over the field K=R(u_1,u_2,w), the discriminant of Q is

    w^2+(4R^2-2)w+1-4(R^2-1)(u_1^2+u_2^2).

For R!=1 it is nonsquare: a polynomial square in K would be a polynomial square up to a nonzero real square constant by unique factorization; its nonzero degree-two homogeneous part has rank three, whereas the square of a linear form has rank at most one. Hence Q is irreducible over K. If G=0 as a polynomial, Q divides H in K[ell]. Substitute the rational section-parameter map of an indeterminate generic bvec, with ell=alpha-b_z. The substitution of coefficients is legitimate: the section map is dominant, because (4) has two algebraic roots over independent (u,w), each giving bvec=ell v and recovering the original parameters (ell!=0 since R!=1). Equivalently the rational map has generic finite fibers of size at most two. The substituted Q vanishes identically, so F(bvec)=H(ell)=0 as a rational identity in three independent coordinates. This contradicts F nonzero.

If R=1, Q=ell(N ell-(w+1)); the ell=0 root is extraneous and must be removed before elimination. For genuine sections ell=(w+1)/N, where N!=0: N=0 would force v=0 and bvec=0. Use

    G(u,w)=N^d F((w+1)v/N).

This is a nonzero polynomial of degree <=2d. The degree follows term-by-term. Nonvanishing follows from the same rational inverse identities on the generic bvec domain, with N and ell nonzero. No irreducible-quadratic argument is used in this case.

Each distinct genuine planar section is the stereographic image of a physical circle on the support sphere. A physical circle lies on at most two unit spheres, since their centers lie on its normal through its own center and have a fixed displacement magnitude. Thus the distinct section parameters satisfy a nonzero polynomial of degree <=4d, with multiplicity at most two. Apply (1), add O(a+b) for exceptional centers and tangent sections, and obtain (3).

If A lies on a union of t planes or spheres, partition A into t disjoint support-assigned groups and sum (3). By concavity of x^(2/3), this gives

    O(t b+d a+(t d)^(1/3)(ab)^(2/3)).                      (5)

This is useful for growing numbers of supports as well, but neither (3) nor (5) covers arbitrary A and B.

## 4. A nonalgebraic stratified-support extension

The key argument also works for a finite C^1 stratification of the lifted parameter set's support S in R^3 into smooth manifolds of dimension <=2, provided there is a uniform finite bound K on the *total* number of connected components of a line's intersection with these strata. For each c choose a plane containing its tangent space to its stratum. Delete marked lines tangent in this plane, at most two per c. A surviving mark on a line cannot be interior to an interval of that line contained in its stratum, since such an interval forces the line direction into the tangent space. It is therefore an isolated intersection or an interval endpoint in that stratum. At most two such points occur per connected component of a subset of a line. Each surviving pencil then has at most 2K marks, and crossing yields

    I=O(b+K m+K^(1/3)(mb)^(2/3)).

In particular fixed finite-complexity semialgebraic supports admit such bounds via smooth stratification and uniform finiteness of line intersections with strata. More generally the same applies to a fixed definable support of dimension <=2 in an o-minimal expansion of the real field, using its C^1 definable stratification and uniform finiteness. This formulation concerns a *fixed* support or a uniform family with a stated K, not an arbitrary wild smooth surface or an arbitrary dimension-three support.

## 5. Reproduction and limitations

The exact finite regression [parameter_jet31.py](../sims/parameter_jet31.py) uses rational polynomial dictionaries and checks local vanishing orders, derivative restrictions to marked pencils, the two-per-point jet deletion, and the weighted line inequality (2) on product, singular and ruled fixtures. It also checks the plane and sphere elimination identities at rational section parameters, with the R=1 extraneous-root case handled separately. These are finite checks of the local algebra, not a proof of the incidence bounds or their external novelty.

The unrestricted same-field unit-pair problem and acute-triple question remain open. The result is a degree-explicit, singularity-independent structural bound for a parameter-support hypothesis; its proof does not assume that extremal configurations satisfy the hypothesis.
