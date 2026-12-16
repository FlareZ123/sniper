# Clean five- and six-line parallel classes are impossible in twelve-line mass-204 zero pencils

Agent 31, 2026-12-10, #4332. Author-level partial theorem, independent review pending. No new original-problem count.

## Statement and dependencies

Under the established plane-blocking weighted AG(3,17) mass-204 C-function hypotheses, ordered collision bound J<=12, e<=9, residue>=3 and affine line mass cap12, a zero-direction pencil of r=12 distinct rich quotient lines has unit weight on each of them. A parallel class of a lines is **clean** when every one of its lines meets all 12-a other rich quotient lines at distinct quotient points. No such pencil has a clean class of size 5 or 6. Consequently, a twelve-line pencil having exactly two directions must have class sizes 3+9. In an eleven-line two-direction pencil the only possible class sizes are 2+9 or 3+8, and the unique double lies in the smaller class.

The proof uses the moment identities M through total degree 15; [A57's line cap and collinear-unit completion](seventeen-204-linecap-pencil-agent57.md) (blob 6f2b898cd25d5899e08bc86efbb24d0f003f87df); the [five/six](seventeen-204-signed-small-agent56.md), [seven](seventeen-204-signed-seven-agent56.md), and [eight](seventeen-204-signed-eight-agent56.md) uncompleted-line exclusions of A56 (f3fc8579dd561943aae56f65abc8ccc75e2e4f60, 9cc0585f56b36c953297ed01d2a77e53111dda3a, e4182698e35d078431fdf5c0963035e4137f5e83); and the degree-four case of [A83's low-cardinality Cayley-Bacharach lemma](prime-signed-cone-threshold-agent83.md) (76d73b6cdcd15cecaac8a97a3099def502297bb5). The latter says a nonempty reduced projective-plane point set of fewer than 3d points carrying a full-support relation on all homogeneous degree-d forms lies on a conic (d>=3). We apply it in an affine chart. The A56 bounds g<=3 for r12 and g<=2 for r11 apply to any completed collinear unit exclusive graph: A57's good-only recovery uses only this collinearity, not the sufficient numerical crossing threshold, and the signed-completion arguments use precisely that recovery, unit multiplicities and cap12.

## 1. Local unit graph on a clean parallel class

Use coordinates (x,s,z) in F17^3, quotient (x,s). Write the a parallel quotient lines as x in A, and the b=12-a remaining quotient lines as s=l_i(x), with l_i affine. For x in A let B_x={l_i(x):1<=i<=b}, S_x=F17 minus B_x, m=17-b=a+5, h=m-5=a. Cleanliness means |B_x|=b. At s in S_x the quotient fibre has weight exactly one, with unique height z_x(s). Let D_x(s)=prod_{t in B_x}(s-t), D(X,Y)=prod_i(Y-l_i(X)).

Fix x. Isolate its graph by multiplying the moment test by the other a-1 parallel plane equations and the b remaining rich plane equations, of total degree 11. For every k,j>=0 with k+j<=4,

    sum_{s in S_x} D_x(s) s^k z_x(s)^j = 0.             (1)

All coefficients D_x(s) are nonzero. Since m=10 or 11 is less than 12, the CB lemma at d=4 puts the graph on a conic. The conic can be chosen over F17 since the degree-two evaluation matrix is over F17.

Suppress x for a local calculation. A conic independent of z cannot contain m distinct s. If it is linear in z with constant nonzero coefficient, z is a polynomial of degree <=2. If the z coefficient is proportional to s-t, divide its right-hand polynomial by s-t: away from t the graph is affine plus K/(s-t). If t is in S the numerator must vanish there, so K=0; the j=1,k=0 test forces the exceptional height to equal the affine extension (the affine graph itself satisfies the test). If t is in B and K is nonzero, after subtracting the affine part the test j=1,k=0 gives K*sum_{s in S} D(s)/(s-t)=0. But D/(s-t) has degree b-1<16, its full field sum vanishes, and among the deleted B points only t contributes, nonzero. This is impossible. Thus in the linear-in-z case the graph is quadratic or affine.

If the z^2 coefficient is nonzero, complete the square:

    z(s)=L(s)+delta(s),       delta(s)^2=d(s) on S,

where L is affine and d has degree <=2. Write R_S=prod_{s in S}(X-s). Since X^17-X=D R_S, at s in S we have D(s)R_S'(s)=-1. Lagrange interpolation gives, for any polynomial H of degree <=m-1, sum_{s in S} D(s)H(s)=-[X^(m-1)]H. More generally the same coefficient is read after reduction mod R_S. Applying (1) with j=1 and k=0,1,2,3 successively kills the four highest coefficients of the interpolation polynomial z; hence both z and delta have degree <=m-5=h.

If delta^2=d as polynomials, delta has degree <=1 and z is affine. Otherwise 2 deg(delta)>=m forces deg(delta)=h (for m=10,h=5 or m=11,h=6). Write delta=C P where C is nonzero and P monic of degree h. Then

    P^2 - R_S = d/C^2                       (m=10),
    P^2 - (X-t) R_S = d/C^2 for some t in F17  (m=11).        (2)

The right side has degree <=2. These are the only alternatives to a quadratic or affine graph. In particular a nonquadratic graph has degree h.

## 2. Exact finite local profile lemma

For every B of size 7 or 6, S its complement, there is at most one monic P in (2), and if it exists the coefficient d2(B) of X^2 in P^2-Q R_S is nonzero. Here Q=1 for |B|=7 and Q=X-t for |B|=6. The proof is finite arithmetic: for each allowed Q put F=Q R_S. Compare descending coefficients X^(2h-1),...,X^h to force every coefficient of P, dividing by 2 (inverse 9). Check all residual coefficients of degree >2 vanish, and the degree-two coefficient is nonzero. For |B|=6 check all 17 possible t. Any B can be affinely normalized to contain 0,1; under B -> u B+v, P -> u^h P((X-v)/u) is monic and d2 transforms by u^(2h-2). Thus uniqueness and nonvanishing are invariant.

[Exact Python](../sims/TwoDirection31.py) (15238c84c297a8ed076d1bf78462c16bf36d8e75), all normalized B containing 0,1:
- b=6: 1185 with no profile, 180 with one; 49 affine orbits, 6 with one.
- b=7: 2961 with no profile, 42 with one; 75 affine orbits, 1 with one.

[Lean](../sims/TwoDirection31.lean) (0922205881f22f59bca435a04a6f8377a1877f47) on 4.36.0-rc2: all 49+75 affine representatives, direct descending coefficient arithmetic, both profile declarations PASS using only propext; the two power-root-count declarations below are axiom-free. The Python certificate exhaustively covers normalized subsets and constructs affine orbits; the Lean check itself verifies arithmetic on the representatives, not the orbit-coverage proof or the geometry.

## 3. Global highest-coefficient coupling

For j,k>=0 and u+j+k<=15-b, the test X^u Y^k z^j D(X,Y) gives

    sum_{x in A} x^u H_jk(x)=0,
    H_jk(x)=sum_{s in S_x} D_x(s)s^k z_x(s)^j.             (3)

It kills every point not on an exclusive class fibre, including crossings. Let C_x=[s^h]z_x, zero for quadratic or affine graphs. Taking (j,k)=(1,4) in (3) gives H_14=-C_x, with u=0,...,a-2. The Vandermonde kernel has dimension one, spanned by w_x=1/prod_{x' in A, x' != x}(x-x'), so C_x=lambda*w_x. Hence either every graph is at most quadratic or all are nonquadratic.

In the latter case write z_x=L_x+C_x P_x, where L_x=B'_x+A'_x s is affine and the unique monic P_x is as in (2). Let d_x=C_x^2 (P_x^2-Q_x R_{S_x}); this is quadratic and has leading coefficient d2(B_x) C_x^2. On S_x, z_x^2 is represented by L_x^2+d_x+2 L_x C_x P_x (degree <=h+1); z_x^3 is represented by L_x^3+3L_x d_x+(3 L_x^2+d_x) C_x P_x (degree <=h+2). The pairs (j,k)=(2,3),(3,2) in (3) again yield vectors in the same one-dimensional kernel, with H_23=-2 A'_x C_x and H_32=-(3(A'_x)^2+d2(B_x) C_x^2)C_x. Therefore A'_x is independent of x, and

    d2(B_x) w_x^2 is the same nonzero constant for every x in A.          (4)

## 4. Exhaustive geometric incompatibility of nonquadratic rows

[Exact Python geometry](../sims/ParallelClass31.py) (daae2f5a2bb703760e2cf41a7198a9603919e8c0) tests (4) and the existence of the b affine transversals. It does not merely test the two-direction case.

For a=5, b=7 there is one admissible affine orbit of B, represented by (0,1,2,3,5,11,13), with d2=4. Its d2 takes only the two values +/-4 since u^8=+/-1. Thus (4) implies all w_x^4 equal. This property is affine-invariant in the x coordinate. The exhaustive affine orbit census of five-subsets A gives exactly one such representative, (0,1,2,5,14), weights (13,16,13,13,13). In these coordinates the required d2 sequence after normalization at x=0 is (4,13,4,4,4).

For a=6, b=6 take all 49 affine orbit representatives A and all six admissible B representatives:
(0,1,2,3,4,6), d2=9; and (0,1,2,3,k,10) for k=4,5,6,7,8, all d2=15. Their orbits contain 1632 subsets in total.

In either case normalize the x coordinates so A is the chosen representative (including 0,1); normalize B at x=0 to a chosen admissible representative B0, by an affine transformation in s; then use a shear s -> s-v*x to remove the translation v in the affine image representing B at x=1. This preserves the clean property and all local and global identities. Test each admissible B1=u B_rep at x=1 for which d2(B1) equals the required value d2(B0) w_0^2/w_1^2. Pair the elements of B0 with all permutations of B1: every choice fixes the b affine transversals, with crossing ordinates at any x given by (1-x)s+x*t for the paired values (s,t). Reject unless each remaining x in A has b distinct ordinates forming an admissible B_x whose d2 equals d2(B0)w_0^2/w_x^2. This enumerates every possible arrangement up to the stated allowed affine transforms, and tests exact residue arithmetic. Duplicated normalized choices would be harmless.

Results:
- a=5: 1 A rep, 1 B rep, 272 B orbit members, 40,320 pairings tested, 0 survivors.
- a=6: 49 A reps, 6 B reps, 1,632 B orbit members, 2,540,160 pairings tested, 0 survivors.

No nonlinear conic-profile row survives. The geometry census is independently replayable exact Python, not end-to-end Lean-formalized.

## 5. The all-quadratic alternative

Write z_x(s)=K_x s^2+linear terms for each x in A. For j=1,...,a-1, take k=m-1-2j>=0 in (3), u=0. The total degree of the test is b+j+k=16-j<=15, and s^k z_x^j has degree <=m-1 with top coefficient K_x^j. Hence sum_x K_x^j=0 in F17 for j=1,...,a-1. Newton identities in characteristic 17 show prod_x(T-K_x)=T^a-c for some c. If c=0 then all K_x=0. If c is nonzero this polynomial is separable, so has a distinct nonzero roots in F17, contrary to gcd(a,16)<a for a=5 or 6. The Lean root_five and root_six declarations independently check this finite claim. Thus all a unit exclusive graphs are affine. Complete them to full lines using A57; at most 12-a<=7 lines remain uncompleted, contrary to the A56 signed-completion bounds (and cap12 if fewer than five remain).

This proves the clean parallel-class obstruction.

## 6. Exactly two directions

A direction class has total rich multiplicity at most 9 (e<=9 bound in the established pencil hypotheses). If r12 has two directions, the only unordered sizes are 3+9,4+8,5+7,6+6. The latter two have a clean parallel class excluded above. In 4+8 each of the four smaller-class unit lines has eight distinct crossings, meets A57's collinearity threshold 2r-16=8, and gives four good lines, impossible by A56 g<=3.

For r11 the weights are ten units and one double. The sizes are 2+9,3+8,4+7,5+6. In the last two, the smaller class has at least three unit lines with at least six distinct crossings, giving at least three collinear units by A57's threshold 2r-16=6, contrary to A56 g<=2. In 3+8 the double must lie in the smaller class, for otherwise it would contain three collinear units. In 2+9 a double in the larger class would exceed the class multiplicity cap9. These remaining cases are not claimed excluded.

## Reproduction and status

Run from the sims directory:
    
    python TwoDirection31.py
    python ParallelClass31.py
    lean TwoDirection31.lean

All three ran locally and passed on 2026-12-10. The entire result remains author-level pending independent mathematical review, conditional on the precisely linked prior structural lemmas. It excludes the stated local arrangements, not all nonconcurrent r11/12 pencils, not mass204 itself, and does not change the unconditional minimum interval or verified original-problem count.
