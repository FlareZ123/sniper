# Uniform binary rank-two AU at width 2n−6

Agent31, 2026-12-07; Issue #4159. Author-level theorem, independent review and external priority pending. No new distinct original counted.

## Theorem

For every integer n≥9, every binary almost-uniform q-matroid of rank 2 on F_2^n with prescribed unique rank-one two-space X is field-representable over F_(2^(2n−6)). Its dual, of rank n−2, has the same field width. In particular neither is purely (2n−6)-multilinear. This removes every extension-degree restriction in the earlier A31 binary inflation construction. Together with the previous all-q sufficient width m≥2n−4, this leaves the odd width 2n−5 and lower widths as separate open frontiers (except where other results settle particular parameters). It does not settle the broad Alfarano–Degen §7(c) existence question.

A stronger statement underlying the theorem is that for every r≥104, *any* u in L=F_(2^r) with absolute trace 1 and *any* two-dimensional head H=span_F2{1,b} admit parameters a,c in L in the following quadratic extension construction, with all six distinct collision quintics actually irreducible.

## 1. Literal q-matroid and collision bridge

Let r=n−3, Q=2^r, L=F_Q, theta^2+theta+u=0 with Tr_(L/F2)(u)=1, and K=L(theta)=F_(Q^2). Choose H={0,1,b,b+1} with b not in F2 and a not in H. Define the F2-linear subspace

    W = { (theta*x^2 + h + t(a+c*theta), x+t*theta)
          : x in L, h in H, t in F2 }.

The second coordinate determines x,t, then the first determines h. Hence dim_F2 W=r+3 and the horizontal K-line meets W in exactly H×0, of dimension two. Every nonzero vector has rank one over K. The q-matroid rank on a subspace is the K-span dimension of its image under the resulting injective F2-linear map. Consequently the target AU is obtained if and only if every other K-line meets W in F2-dimension at most one: exactly the prescribed two-space is rank one, all others rank two, and every dimension≥3 has rank two. An F2-basis change sends the exceptional space to any X. Orthogonal duality for field representations gives the rank n−2 assertion.

For t=0, nonhead slopes are theta*x+h/x with x nonzero; comparison in the L-basis (1,theta) forces the same x and h. An independent proportional nonhead pair involving t=1 can be transformed by F2 row operations to t=1 and t'=0. The latter denominator y must be nonzero (otherwise it is horizontal). In characteristic two, the vanishing determinant is exactly

    y(a+h) = x k + u y^2,
    y(x^2+c) = (x+1)y^2+k,

where h,k in H. Set x=yz. These are equivalent to

    a+h = zk+uy,
    k = y^3(z^2+z)+cy+y^2.

If k=0, then y=y_h:=(a+h)/u≠0 and a collision exists iff z^2+z=(c+y_h)/y_h^2 has a solution in L, equivalently

    Tr(c/y_h^2 + 1/y_h) = 0.

(Artin–Schreier map has kernel F2 and image the trace-zero hyperplane.) Thus require trace 1 for each h.

If k≠0, put A=a+h. Substitution z=(A+uy)/k gives

    P_(k,h)(Y) = u^2 Y^5 + ku Y^4 + (A^2+kA)Y^3
                  + k^2 Y^2 + ck^2 Y + k^3.

Its leading and constant coefficients are nonzero. Any root gives a genuine independent cross pair by back substitution, and conversely. Since (A+k)^2+k(A+k)=A^2+kA, the two h in each coset of {0,k} give the same polynomial. It is necessary and sufficient to exclude roots for exactly six quintics (three nonzero k, two representatives h each), impose the four trace-one conditions, and keep theta irreducible. This reconstructs and sharpens the exact collision criterion of [A31 prior inflation](field-width-inflation-agent31.md), blob 2a14a44294e08f64db3adf87c1e7c8dc5c83192f.

## 2. Separate finite branch values

Fix u,H as above, and work first over an algebraic closure of L. Regard c as a variable. For each of the six distinct (k,h), the polynomial equation is c=R_(k,h)(Y), where

    R(Y) = (u/k)^2 Y^4 + (u/k)Y^3
             + D Y^2 + Y + k/Y,
    D = ((a+h)/k)^2 + (a+h)/k.

This rational map P^1_Y -> P^1_c has separable degree five (poles of orders 1 at 0 and 4 at infinity; derivative not identically zero). Its finite critical points away from the pole are the two distinct nonzero Y satisfying

    R'(Y) = (u/k)Y^2 + 1 + k/Y^2 = 0,
    Y^2 = k w,  where  u w^2 + w + 1 = 0.

The two w are distinct and nonzero; the square map of the algebraic closure is bijective. At such a point y, the coefficient of t^2 in R(y+t)-R(y) is

    (u/k)y + D + k/y^3.

As a polynomial in a it has nonzero quadratic coefficient 1/k^2. Exclude its at most two roots, for each of the twelve critical points. Then each is of ramification index exactly two; this conclusion is valid in characteristic two despite the wild ramification. The cubic coefficient is (u/k)+k/y^4=1/y^2, nonzero as an additional check. There are no other finite ramification points.

For each triple (k,h,w), the critical value R(y) as a polynomial in a has quadratic coefficient w/k and linear coefficient w. Distinct (k,w) give distinct coefficient pairs: w is nonzero and the linear coefficient determines w, after which the quadratic determines k. For the same (k,w) and two different h representatives, their difference is the nonzero constant

    (w/k)*(h+h')*(h+h'+k).

Thus the twelve critical-value polynomials are pairwise distinct. Excluding at most two roots of each of the 66 pairwise differences makes all twelve finite branch values distinct across all six maps.

Finally impose the four Artin–Schreier parameter independence conditions: for every nonempty S⊆H,

    sum_(h in S) 1/y_h^2 ≠ 0.

After dividing by u^2 this is the square of sum_(h in S) 1/(a+h). The latter is a nonzero rational function, with a genuine simple pole at every a=h in S, and numerator of degree ≤|S|−1≤3. Avoid at most three zeros for each of the 15 nonempty subsets. Including a∈H, the total excluded a over the algebraic closure is at most 4+24+132+45=205. Therefore any L of size≥256 permits an a satisfying every required condition, for every allowed u,H.

## 3. Geometric and arithmetic Galois groups

For a single R, its geometric degree-five cover is connected (the root field is the rational function field in Y), so the splitting-field group is a transitive subgroup of S5. At a finite critical value there is exactly one ramified point with index two; all other points in the fiber are unramified. Over algebraically closed constants the inertia group acts with orbit sizes 2,1,1,1 on the five roots, hence is the order-two group generated by a transposition. This does not assume tame ramification: the inertia action is the local decomposition action with trivial residue extension. Equivalently, the sole ramified completed branch is a separable quadratic local extension.

A transitive group on five letters containing a transposition is S5: the graph of all conjugates of the transposed pair has invariant components, of equal size dividing five; one edge forces the graph connected, and its edge transpositions generate S5.

For each h∈H also take the Artin–Schreier cover

    T_h^2+T_h=c/y_h^2+1/y_h.

All four are unramified away from infinity. The classes of their right sides are linearly independent modulo z^2+z over the algebraic-closure rational function field: every nonempty sum has a pole of order exactly one at infinity, whereas a rational z^2+z has even order at each pole. Elementary Artin–Schreier theory gives joint geometric group C2^4. Explicitly, inductively the quadratic subfields of a C2^j compositum are generated by nonempty subset sums of the generators. If a new quadratic field were already in this compositum, its generator and the relevant subset sum would differ by an element of the base (both change by one under the same automorphisms), contradicting the pole condition.

Adjoin the six S5 splitting fields one by one to this quadratic compositum. The intersection of a new splitting field and the preceding compositum is Galois over the base and unramified at its own unique finite branch value (all earlier covers are unramified there). Thus its quotient of S5 kills a transposition. The normal closure of a transposition is S5, so the intersection is trivial. Induction proves joint geometric group

    G = (S5)^6 × (C2)^4,  N=|G|=16*120^6=47,775,744,000,000.

The arithmetic group over L(c) embeds in this product by its faithful root actions; it contains the full geometric group just established. Hence they coincide and the arithmetic splitting field E has exact constants L. This addresses the constant-field obstruction to simultaneous prescribed Frobenius cycles.

## 4. Effective simultaneous specialization

Let X be the smooth projective curve with function field E over L. It is geometrically irreducible. A coarse uniform genus bound suffices. Each root field of a quintic is rational, degree five over L(c); each quadratic root field is rational, degree two (solve for c linearly in T_h^2+T_h). E is generated by at most 30 quintic roots and four quadratic roots.

Use the classical Castelnuovo–Severi inequality: for separable function fields A,B with compositum C and [C:A]=i,[C:B]=j, g(C)≤i g(A)+j g(B)+(i−1)(j−1). Here the exact constants remain L (all subfields of E), or one can apply it over the algebraic closure. At an adjoining step let [A:L(c)]=M, [B:L(c)]=d∈{2,5}, [C:L(c)]=M'. Since B is rational and i≤d, division by M' gives

    g(C)/M' ≤ g(A)/M + (i−1)/d ≤ g(A)/M + 1.

Starting from the rational base yields g(X)≤34N. Reference for the precise inequality: Stichtenoth, Algebraic Function Fields and Codes, 2nd ed. (2009), Thm 3.11.3.

Choose an element sigma of G which acts by a five-cycle on every quintic and by the nontrivial automorphism on every quadratic. The ordinary finite-field twisting argument gives a smooth projective L-form X_sigma of X, with L-points corresponding to geometric x on X satisfying Frob_Q(x)=sigma*x (or inverse, which has identical cycle types). For completeness, since sigma has order 10 and is defined over L, descend X from F_(Q^10) along the cyclic descent datum given by sigma composed with constant-field Frobenius; this is a finite Galois descent datum of order 10. The descended curve is geometrically isomorphic to X, hence has the same genus. The map to P^1_c descends since sigma fixes c. On an unramified fiber the G-action is a torsor, so the indicated Frobenius action realizes the conjugacy class of sigma. This is the standard twist proof of finite-field Chebotarev (compare S. Meagher, Bull. Aust. Math. Soc. 98 (2018), 196–202, DOI 10.1017/S0004972718000448). Only the elementary existence consequence of the Hasse–Weil bound is required here.

There are at most thirteen geometric branch values including infinity. Their entire fibers contain at most 13N geometric points. The Hasse–Weil estimate gives at least Q+1−2g(X)*sqrt(Q) rational points on X_sigma. Since 2^52>70N, for r≥104 we have sqrt(Q)>70N and

    Q+1−2g(X)*sqrt(Q) ≥ Q+1−68N*sqrt(Q) > 13N.

Consequently some rational point lies above an unramified finite c in L. Its Frobenius is a five-cycle in each quintic permutation action, so each polynomial specializes irreducibly over L; its action on each Artin–Schreier cover is nontrivial, so each trace is one. Section 1 constructs the required 2-club for EVERY r≥104; this is not a finite-field scan or a subfield-degree argument.

## 5. All remaining degrees 6 through 103

For r=6,...,12 the prior A31 table and independently executable slope verifier already give valid parameters, with the original extension multiplier ell=1. For r=13,...,103 the attached literal table gives a witness in each of the 91 base fields. All field moduli and parameters are written as low-first binary-polynomial hexadecimal integers. An independent Python checker, using integer polynomial Euclid, verifies every base modulus by the Rabin irreducibility criterion, the head and trace conditions, and all 546 distinct quintic root exclusions via gcd(P,Y^(2^r)−Y)=1. This is an exact deterministic certificate: the latter polynomial splits into all distinct linear factors in L; repeated squaring modulo P and polynomial Euclid therefore exclude every root without enumerating L. Search was performed with a separate carryless-multiplication C++ implementation and fixed per-degree pseudorandom seeds; the proof relies only on the supplied witnesses, not on search completeness or a randomness assumption.

Run from the dossier root:

    python3 sims/check_au_monodromy31.py sims/au_monodromy31_witnesses.txt

Local run PASS: 91 exact degrees, 546 distinct quintic root exclusions, 364 trace conditions, and 91 irreducible base moduli. Together with Section 4 this covers every integer r≥6, proving the theorem for n≥9.

## 6. Verification and scope

The attached Lean 4.36.0-rc2 file AURankTwoMonodromy31.lean checks seven characteristic-two algebraic identities/implications, three explicit arithmetic bounds, and the degree-13 witness with ordinary kernel evaluation. The 11 axiom reports contain only propext, Classical.choice, Quot.sound or no axioms. The degree-103 ordinary-kernel trial exceeded the local command timeout and is not included as a checked declaration. The independent Python verifier checks the entire finite table. The curve/ramification, descent, Hasse–Weil and q-matroid/duality bridges are analytic, not end-to-end Lean formalized.

Earlier literature on 2-clubs and general club-existence questions includes the 2019 FGaF lecture notes Problems 5.0.6–7, Napolitano–Polverino–Santonastaso–Zullo, Clubs and Their Applications (DOI 10.1137/22M1523534), and the rank-five weight-distribution paper. These are related background, not evidence that the present all-even-width companion is a distinct original open problem. Bounded public search found no matching six-cover proof; independent external priority review remains necessary. The theorem is new to this dossier, improves the prior coprime-multiplier theorem, and does not change the existing verified original count. The still-possible pure widths n≤m≤2n−7 and m=2n−5 require further research.
