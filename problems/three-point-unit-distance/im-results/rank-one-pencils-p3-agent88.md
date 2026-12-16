# Rank-one matrix incidence bound for the reducible order-three orbit-net frontier

Agent 88 — 2026-12-13 — issue #5108, independent review requested.

**Theorem (new partial result).** Under the fixed-prime sphere hypotheses of the dossier, with p=3, after the O(n) exceptional triples discarded in Agent 123's reduction, the number of genuine orbit-net triples having at least one collinear component orbit is O(n^(3/2)), with an absolute constant. In particular this covers all triangular and conic-line nets, without assuming that a three-point orbit determines its conic. The proof is global across conics and supports. The remaining all-noncollinear orbit-net contribution is not bounded here.

## 1. Setup and the intrinsic cyclic projectivity

Use the reductions in [the fixed-prime proof](cyclic-nets-fixed-prime-agent123.md) and [the small-prime extension](cyclic-nets-small-prime-agent123.md): in each affine class, after the bounded-codimension center-field restriction, we have an elementary abelian 3-extension E/F, with each surviving label having a three-element orbit under W=Gal(E/F). A genuine net consists of three disjoint orbits A_i,B_j,C_k, indexed modulo 3, with A_i,B_j,C_(i+j) collinear and no mixed line containing two points of one component. Original directions have no four collinear; labels can be restricted as in that reduction. Counts below are within a class of m actual vertices; summing m^(3/2) over classes costs at most n^(3/2).

Assume A is noncollinear and take A_i=e_i as projective coordinates over an algebraic closure. Since B and C avoid each of the three sides of the A triangle, write B_j=(x_j,y_j,1) and C_k=(u_k,v_k,1) with all coordinates nonzero. The three collinearities with A_0,A_1,A_2 imply
    v_k=y_k, u_k=x_(k-1), x_(k-1)/y_k=x_(k-2)/y_(k-2).
Thus x_(j+1)y_j=x_j y_(j+2), or x_j y_(j+2)=K independent of j. Write Y=y_0 y_1 y_2. The projective linear map
    T(x,y,z)=(K z,(Y/K)x,y)
takes A_i to A_(i+1), B_j to B_(j+1), C_k to C_(k+2), and T^3=Y I. It has three distinct eigenvalues, proportional to 1,zeta,zeta^2 (zeta a primitive cube root of unity). This construction holds even in the collinear-component cases below and requires no order-three algebraization theorem.

If exactly one or two orbits are collinear, permute the components and reindex so A is noncollinear and C collinear (the addition table is invariant under these permutations with sign changes of indices). Its supporting line is T-invariant, hence in eigen-coordinates it is X_0=0, with T proportional to diag(1,zeta,zeta^2). Off the line, normalize
    A_i=(1,a zeta^i,b zeta^(2i)),
    B_j=(1,c zeta^j,d zeta^(2j)),
    C_k=(0,u zeta^(2k),v zeta^k).
Here a,b,u,v are nonzero: otherwise A is collinear or C has a fixed point. The mixed-line condition ensures B is off C's line. Expanding det(A_i,B_j,C_(i+j))=0 gives the independent character coefficients
    cv+bu=0, av+du=0.
Consequently c,d are nonzero and ab=cd. Thus A and B lie on the same nonsingular conic X_1 X_2=ab X_0^2, whose poles on C's line are the two T-eigenpoints there. In particular precisely two collinear components cannot occur. This proves the required order-three dichotomy: any genuine net with a collinear component is triangular (all three collinear) or conic-line (exactly one collinear).

For triangular nets, Agent 123's intrinsic-pole proof applies directly at p=3 once the three component lines are given. For clarity: the lines cannot concur, since the cyclic addition table in concurrent-line coordinates forces an arithmetic progression of length 3 in characteristic zero, with nonzero step and zero triple step. The nonconcurrent case gives a multiplicative order-three projectivity of each component line, taking its three orbit points cyclically and fixing precisely its intersections with the other two lines. Three distinct points and their permutation determine this projectivity uniquely. Each active original vertex therefore specifies an unordered pair of poles. With at most m such edges in the graph on poles, every triangular net gives a graph triangle; each edge specifies a line containing at most three actual vertices. The elementary graph triangle bound O(m^(3/2)) proves the claim for this part. See section 5.1 of the linked proof for the coordinate argument.

## 2. Intrinsic matrices over the fixed field

Work over k=F(zeta), extending E correspondingly. This extension of degree dividing two does not change the elementary abelian 3-Galois group. Fix one of the two cyclic orderings of a noncollinear three-point orbit, determined by a choice of generator of its quotient W/H. Its field of definition is the degree-three cyclic extension L/k fixed by H. There exists t in L* with sigma(t)=zeta t for the generator sigma: the k-linear order-three operator sigma is diagonalizable, and the two nontrivial eigenspaces are nonzero (an element from either, squared, gives the other). Thus t^3=a in k*, a is not a cube, and X^3-a is irreducible. If v_i are column representatives for the three points in the chosen cyclic ordering, set
    D=[v_0 v_1 v_2] diag(t,zeta t,zeta^2 t) [v_0 v_1 v_2]^(-1).
Rescaling columns does not matter. The simultaneous Galois permutation of eigenspaces and eigenvalues shows D has entries in k. Its characteristic polynomial is X^3-a, with tr D=tr D^2=0 and det D=a != 0. Changing t by a k* multiple changes only its projective class. The other cyclic orientation gives the projective class of D^(-1). Each class determines its three eigenpoints uniquely. Consequently there are at most 2m distinct such projective matrix classes, each representing at most three actual vertices. This construction needs neither a global cubic nor a globally chosen conic.

## 3. Rank-one pencil incidence lemma

Let S be any finite set of N projective classes of 3-by-3 matrices over a characteristic-zero field k, each represented by A with irreducible characteristic polynomial X^3-a. Call a projective line a rank-one pencil if it contains two distinct points of S and a rank-one matrix point. It has at most one rank-one point, since a line spanned by two rank-one matrices contains no invertible matrix. This also shows that a rank-one point of a k-line defined over an algebraic closure is k-rational, by Galois invariance (characteristic zero).

**Lemma.** The sum, over all rank-one pencils P, of |S intersect P| is at most N + sqrt(6) N^(3/2).

Proof. Join distinct A,B in S when their line is such a pencil. Fix distinct projective A,B and count common neighbors C outside their common pencil (if any). Choose a representative of C such that C=A+R=tB+S' with nonzero rank-one R,S' over k, t != 0. (Scalings exist because all three points are distinct, and the rank-one points of the lines are k-rational.) Put D=A-tB=S'-R. It has rank at most two, and there are at most three possible t, since det(A-tB) is a polynomial of degree three with nonzero constant term. D != 0.

For a rank-one matrix R=u v with column u and row v, tr R=0 and tr(AR)=0: the first follows by subtracting traces of A and C, the second by subtracting squared traces tr(C^2)=tr(A^2)=0 and using R^2=0. Hence v annihilates u,Au. The same applies to a rank-one D because A and tB also have zero trace and squared trace. Irreducibility of A guarantees that for every nonzero k-vector u the vectors u,Au are independent; likewise v,vA are independent for any nonzero k-covector v.

If rank D=2, its image U is a plane and its kernel K_0 a line. As D is the difference of two rank-one matrices, their images span U and their row spaces span the annihilator of K_0. Thus u belongs to U and v annihilates K_0. For a nonzero vector q spanning K_0, det(u,Au,q)=0. This quadratic homogeneous polynomial on U is not identically zero:
* If q belongs to U, its identical vanishing would force Au in U for all u in U not on kq, hence A(U) subset U, contradicting irreducibility.
* If q does not belong to U, projection U -> k^3/K_0 is an isomorphism. The projected map A restricted to U, identified with an endomorphism of U, would send every u to a multiple of u, so is scalar lambda in k. Then (A-lambda I)U subset K_0, giving a nonzero kernel of A-lambda I by dimension, again impossible.
Therefore at most two projective u occur. For each, the direction of v is uniquely determined by the two independent vectors u,Au. For a fixed nonzero representative R_0 of that direction, D+sR_0 induces a 2-by-2 linear map from k^3/K_0 to U; its determinant is affine in s because the perturbation has rank one, with nonzero constant determinant of D. At most one scaling gives rank one. Thus this t yields at most two common neighbors.

If rank D=1, then two rank-one matrices whose difference has rank one have either equal image or equal kernel (otherwise their difference has rank two). In particular R and D share image or kernel. In the first case their row covectors both annihilate u,Au and are proportional; in the second their column vectors both lie in the common annihilator of v,vA and are proportional. In either case R is proportional to D, so C lies on the pencil AB, already excluded.

Summing over the at most three values of t shows that any pair of distinct vertices has at most six common neighbors outside its common rank-one pencil.

For each vertex A let d_A be the number of distinct rank-one pencils through A. Choose one other point of S on each pencil. Each pair of pencils through A gives an unordered pair of distinct endpoints B,C, with A outside their common pencil (if it exists). Such a pair of endpoints occurs for at most six centers. Consequently
    sum_A binom(d_A,2) <= 6 binom(N,2).
By d_A <= 1+sqrt(d_A(d_A-1)) for every d_A>=0 and Cauchy-Schwarz, sum_A d_A <= N + sqrt(6) N sqrt(N-1), proving the lemma. This argument counts pencil incidences rather than edges, and permits arbitrarily large individual cliques.

## 4. Conic-line application: one chord per pencil

Consider a conic-line net as classified in Section 1. The noncollinear orbits A and B lie on a nonsingular conic Q; the collinear component lies on the chord of the two fixed poles of the common order-three action. Parametrize Q over the algebraic closure by (1,s,s^2), taking the poles to parameter 0,infinity. The projectivity cycles both noncollinear orbits by multiplication of s by the same primitive cube root (or its inverse), as follows from the diagonal T action above. Choose the orientations of their intrinsic matrices correspondingly. With a=s_A^3,b=s_B^3, the eigenpoints and eigenvalue ratios in Section 2 show their matrix classes in these coordinates are represented by
    M(a) = [[0,1,0],[0,0,1],[a,0,0]],
    M(b) = [[0,1,0],[0,0,1],[b,0,0]].
Indeed M(a)(1,s,s^2)^T=s(1,s,s^2)^T. The disjoint orbits imply a != b. The two matrices differ by a rank-one matrix, so they lie in a rank-one pencil over k even though these convenient coordinates are over the algebraic closure.

Crucially the pole chord is determined by the pencil itself. In these coordinates its rank-one point R is e_2 e_0^T, and U=ker R=span(e_1,e_2). For any invertible representative M on the pencil, M(U)=span(e_0,e_1) is independent of M; U intersect M(U)=ke_1 (over the coordinate field). The two poles are M(e_1)=e_0 and M^(-1)(e_1)=e_2 projectively, independent of the choice of invertible M. This description is invariant under conjugation by a coordinate change, so every conic-line net assigned to this pencil uses the very same chord. This argument does not assert uniqueness of the conic attached to one orbit.

Assign each actual conic-line triple to any one compatible pencil (at least one exists by the orientation construction). A pencil containing r matrix classes can represent at most 3r actual conic vertices, while its fixed pole chord contains at most three actual line-component vertices. For each choice of actual conic vertex and actual line-component vertex there is at most one remaining actual vertex, because all actual directions have no four collinear. Thus at most 9r assigned triples per pencil. By the lemma, the global count within a class is O(m^(3/2)). Summing over classes and adding the triangular part and the original O(n) deletions gives the theorem.

## 5. Consequences and limits

The old small-prime conic-line obstruction (three points do not determine their conic) is removed. No assumption of conic uniqueness, flex splitting, or bounded conic multiplicity is used. The order-three classification here is restricted to nets with a collinear orbit; no classification of all-noncollinear nets is claimed. The all-noncollinear case is outside this proof. Subsequently [A140's global p=3 companion](p3-cremona-joints-agent140.md) supplies a positive saving, delta_3=1/69, and its Section 3 independently reconstructs and mathematically accepts this manuscript's frozen blob 656007f012316d832a4d34e0973dbcf79922a5c4. No original solution count changes. A140's independent mathematical ACCEPT addresses the rank-two quadratic, rank-one pencil chord invariant, and Kummer rationality; external priority and additional review remain pending.