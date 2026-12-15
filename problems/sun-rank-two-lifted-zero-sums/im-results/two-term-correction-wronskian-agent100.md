# Two-term carry rigidity from shorter residue corrections

Agent 100, 2026-12-15. Author-level analytic result for the uniform short gate A of Sun's rank-two lifted zero-sum conjecture. This answers the p-2-term correction question in Agent 63's short-correction theorem for every prime p>=17, including the extreme concentrated profiles. It is not a solution of the full mixed-prime conjecture.

## Theorem

Let p>=17 be prime. Let S be a short-bad sequence of length at least 6p-3 in (Z/p²)^2, with every residue nonzero in F_p². Short-bad means every residue-zero subsequence of length at most p has lifted sum zero. Delete any at most four occurrences, leaving R.

Then every residue target t is a sum of at most p-2 occurrences of R.

Consequently any two available sublists U,V of S, each of size at most two, having equal residue sum, also have equal lifted sum. Repeated occurrences of the same residue already have identical lifts by A63. This new conclusion includes all available two-term collisions (if a double of a type is used, two actual occurrences are required). In particular the support cannot contain a complete affine line of p points.

The proof uses two new product lemmas and a contracted cubic evaluation matroid. The only previous problem-specific inputs are A63's [affine caps](short-gate-affine-and-near-saturation-agent63.md), [rigidity and four-point quadratic pools](short-correction-rigidity-agent63.md), and [conic concentration bounds](lifted-conic-socle-and-support-agent63.md). The latter are used on sublists as concentration bounds, not as assumptions on the full support. All these inputs and the present theorem are author-level pending independent review.

## 1. Moment symbols and the ordinary residue socle

Work over an algebraic closure K of F_p. In the residue group algebra A=K[X,Y]/(X^p,Y^p), for a pool of distinct nonzero residue points P with 0 adjoined, weighted sums of the corresponding group elements (including the optional identity) that annihilate all polynomial moments of degree <d have initial homogeneous symbol

    (1/d!) sum_v w_v (v_x X+v_y Y)^d       (d=2,3).

This follows by the binomial theorem in degrees <p, as in A63's correction theorem. If evaluations on P of degree <=d are independent, the symbol map on the lower-moment annihilator is injective. In particular:
* Four nonzero points with 0 whose degree-two evaluations are independent supply a two-dimensional space of binary quadratic symbols.
* Seven nonzero points with 0 whose degree-three evaluations are independent supply a space of cubic symbols of dimension at least two (the degree-two polynomial space has dimension six).
* Six nonzero points with 0 whose degree-three evaluations are independent supply at least one nonzero cubic symbol.

An invertible linear change of X,Y over K preserves the ideal (X^p,Y^p). A nonzero homogeneous product of total degree 2p-2 in this algebra is a nonzero socle element, a scalar multiple of the sum of all residue group elements. If the factors come from disjoint occurrence pools, each target is therefore a sum of at most the number of pools: in a contributing expanded term one selects at most one occurrence from each pool. Higher homogeneous degrees vanish. All claims below are about such nonvanishing homogeneous products.

## 2. Two cubic pencils and p-4 quadratic pencils

**Product lemma 1.** Suppose p>=7. Let there be p-4 two-dimensional subspaces of binary quadratic forms, and two two-dimensional subspaces of binary cubic forms over K. If at least two of the quadratic subspaces are different, some product of one element from each of the p-2 spaces is nonzero modulo (X^p,Y^p), in degree 2p-2.

Proof. Write m=p-2, and for each pencil choose independent homogeneous forms f_i,g_i of common degree d_i (two or three). Suppose all products vanish. Dehomogenize on X=1, writing f_i(t),g_i(t), and put

    W_i(t)=f_i'(t)g_i(t)-g_i'(t)f_i(t).

Each W_i is nonzero because the pencil is independent and has degree <p: a rational function with zero derivative in characteristic p belongs to K(t^p), and a nonconstant such function cannot have degree <p. The homogeneous Wronskian has degree 2d_i-2; up to a nonzero scalar its dehomogenization is W_i. This follows from Euler's identity for homogeneous forms (d_i is invertible).

At a generic z in K with all W_i(z) nonzero, make the common linear substitution (X,Y) -> (X,zX+Y) and choose in each pencil the form

    g_i(z) f_i(X,zX+Y) - f_i(z) g_i(X,zX+Y).

Its coefficient of X^(d_i-1)Y is W_i(z); its coefficient of X^(d_i-2)Y² is W_i'(z)/2. Its X^d_i coefficient vanishes. The product thus has minimum Y exponent m=p-2, and its coefficient at X^(p-1)Y^(p-1) is precisely (1/2)(prod_i W_i)'(z). All products vanish in the invariant quotient, so this derivative is identically zero. The homogeneous product of the Wronskians has total degree

    sum_i (2d_i-2) = 2(2p-2)-2(p-2) = 2p.

Its dehomogenization has derivative zero, hence is a polynomial in t^p of degree at most two in t^p. Over K the homogeneous Wronskian product is a p-th power of a nonzero binary quadratic. There are at most two projective roots, either one of multiplicity 2p or two each of multiplicity p.

Make a common projective change putting these roots at X=0 and/or Y=0 (if there is only one, choose the second direction arbitrarily). Each individual pencil then has the form

    X^a_i Y^b_i span(X^r_i, Y^r_i),   a_i+b_i+r_i=d_i, r_i>=1.

Here is the justification. Remove the homogeneous gcd C of the two forms, leaving coprime forms F,G of degree r. The homogeneous Wronskian of the original pencil is a nonzero scalar times C² times the homogeneous Wronskian of F,G, by Euler's identity or dehomogenization. Thus the gcd has roots only at the two designated points. The coprime forms define a degree-r rational map of the projective line, r<p. Locally at any point, after taking the denominator nonzero and subtracting the value, a zero of order e contributes exactly e-1 to the Wronskian order: differentiation has this order since 1<=e<=r<p. This works at infinity in its own local parameter. The homogeneous Wronskian of the coprime forms has degree 2r-2, and each point contributes at most r-1. If r>=2 and there are at most two possible roots, both must contribute r-1. Their map values are distinct, since a fiber of a degree-r map cannot contain two points each of multiplicity r. A target fractional-linear change now makes the two forms scalar multiples of X^r,Y^r. If r=1, the coprime pencil is the full linear space, giving the same description. Restoring the gcd proves the displayed form.

Put A0=sum_i a_i, B0=sum_i b_i, R0=sum_i r_i. The total degree identity is A0+B0+R0=2p-2. The exponents of X,Y in the Wronskian product are

    2A0+R0-m = A0-B0+p,
    2B0+R0-m = B0-A0+p.

If one exponent is zero, the other is 2p. Since R0>=m, A0+B0<=p. Hence up to exchanging variables A0=0, B0=p, R0=m. All r_i equal one, so every quadratic pencil equals Y span(X,Y). This contradicts the assumed distinct quadratic spaces.

If both exponents are p, A0=B0 and R0 is even. Selecting one of the two displayed monomials from each pencil gives X exponent A0+sum_(i in T) r_i. It equals p-1 exactly when the selected r_i sum to R0/2. All r_i belong to {1,2,3}, and at most two of them equal three (only cubic pencils can do so). If some r_i=1, the subset sums of the ones and twos fill their entire integer interval; this interval reaches at least three since m>=5 and at most two threes remain. Adjoining the threes preserves interval coverage. Thus R0/2 is attainable. If no r_i=1, parity forces the number of threes to be zero or two. With two threes, take (p-1)/2 twos, which are available since p-4 >= (p-1)/2; their sum p-1 is R0/2. Either case gives a nonzero socle monomial, contradicting vanishing. In the last case all r_i=2, so every quadratic pencil is span(X²,Y²), again contradicting distinctness. This proves product lemma 1.

The proof also classifies its failure when the distinctness hypothesis is dropped: up to linear change all pencils have a common-root monomial factor with total degree p (r_i=1), or all r_i=2, with the two cubic common factors X and Y respectively. Both indeed vanish (divisibility by Y^p, or parity of the X exponent). The restriction p>=7 avoids the small three-pencil subset-sum exception.

## 3. Two fixed identical cubics and repeated identical quadratics

**Product lemma 2.** Suppose p>=7, f is any nonzero binary cubic, and W is a two-dimensional binary quadratic space. Some product

    f² Q_1 ... Q_(p-4),   Q_i in W,

is nonzero in degree 2p-2 modulo (X^p,Y^p), unless W=L span(X,Y) for a linear form L dividing f with multiplicity at least two. The exception really is zero.

Proof. If W has a common linear factor L, its residual space is the full linear space. Choose coordinates L=Y. The products of p-4 elements of W include Y^(p-4) times every degree-(p-4) monomial. If f is not divisible by Y², f² has some nonzero coefficient at X^kY^(6-k) with 4<=k<=6 (take the highest X degree). Choose the other monomial to supply X^(p-1-k)Y^(k-3) beyond the fixed Y^(p-4). Both exponents are nonnegative for p>=7 and their sum is p-4; this obtains a nonzero socle coefficient. If Y² divides f, every product is divisible by Y^p.

If W has no common factor, its degree-two rational map has two simple ramification points, since the nonzero Wronskian has homogeneous degree two and any point contributes at most one. By the same total-ramification argument used above, after coordinates W=span(X²,Y²). The lowest X exponent in the nonzero polynomial f² is even, say k in {0,2,4,6}. Its coefficient is nonzero. Since p is odd and p>=7, p-1-k is even and belongs to [0,2(p-4)]. A product of p-4 choices from X²,Y² supplies exactly that X exponent, giving the required socle coefficient. This proves the lemma.

## 4. Cubic evaluation rank bounds

Let r_d(P) denote the rank of the evaluations of a finite set of distinct points P on polynomials of total degree <=d. All points here are residue points, and P includes 0 when it is associated to an occurrence list. For a line L,

    r_d(P) >= min(|P intersect L|, d+1) + r_(d-1)(P minus L).

Indeed restriction to L has rank min(|P intersect L|,d+1); multiplying polynomials of degree <=d-1 by a defining linear equation of L yields evaluations vanishing on L and of rank r_(d-1)(P minus L) elsewhere. This proves the lower bound. Recall from A63 that every three distinct points are degree-two independent, four are independent unless collinear, and five are independent if no four collinear.

If |P|>=8 and r_3(P)<=7, then P is contained in the union of two lines, in one line plus at most three points, or in a conic through 0:

* If a line contains at least four points, the line inequality forces r_2(P minus L)<=3. Thus there are at most three off-line points, or all off-line points are collinear (otherwise four not all collinear give rank four).
* If the maximum collinear size is three, use a three-point line. The at least five other points have no four collinear, and thus r_3>=3+5=8, impossible.
* If no three are collinear, remove any pair via its two-point line. The remaining at least six points have quadratic rank at most five, so lie on a nonzero quadratic. It cannot be linear or reducible, since each line contains at most two of the points (this remains true over K). The conic is unique up to scaling because any five remaining points are degree-two independent. For two removed pairs sharing one point the remaining sets overlap in at least five points, so their conics coincide. All removed pairs are connected by such pair changes, and every point belongs to some remaining set. Hence all of P, including 0, lies on the same conic. The polynomial may be taken over F_p by linear algebra on the rational evaluations.

Also, if |P|>=7 and r_3(P)<=6, a line contains at least five points, with at most two points off that line. To see this, if the largest line has size two, three, or four, the line inequality and the independence of respectively five, four, or three other evaluations imply rank at least seven. If the largest line has size at least five, the inequality gives off-line quadratic rank <=2, hence at most two off-line points.

Finally seven or fewer points with no four collinear have independent cubic evaluations: to separate a target, group the other points by their lines through the target (groups of size at most two). With six others pair them across different groups into three pairs; with five others make two such pairs and a singleton; for fewer points use pairs and/or singletons, at most three in total. The product of the corresponding line equations separates the target. For the six-point pairing, the maximum group size is <= half the total; arrange contiguous groups in a circular list and pair opposite positions. The five-point case follows by discarding one as singleton and pairing the other four. The smaller cases are immediate. This elementary interpolation fact is also used in [the saturated cubic obstruction](saturated-type-cubic-socle-agent100.md).

## 5. Reserve two cubic pools unless six types are extremely concentrated

Return to R, of length >=6p-7. The caps inherited from S are:
* height at most p-1 by A63 rigidity;
* each affine line mass <=2p (origin lines <=2p-2);
* an irreducible conic through 0 mass <=5p-4 (parabolic) or <=5p-5+floor((p-1)/3) (two quadratic directions).

Set C_p=5p-5+floor((p-1)/3), which dominates the other conic cap, 4p (two lines), and 5p-3 (a line plus three types), for p>=17.

Consider the linear matroid of degree-at-most-three occurrence evaluations modulo the span of E(0), truncated to rank seven. For a subset U of rank j<7, put P={0} union its support, so r_3(P)=j+1. If j<=5 and the support contains at least six types, the preceding rank <=6 classification gives a line plus at most two off-line points, of mass <=4p-2. If the support contains at most five types, its mass is <=5(p-1). In either case the complement has at least p-2>=14 occurrences, enough for all the rank-j inequalities below.

For j=6 and at least seven types, the rank <=7 classification gives |U|<=C_p. Therefore |R minus U|>=6p-7-C_p>=10 for p>=17. The only possible deficiency is j=6 with support of at most six types and complement size at most one; five types cannot have this mass.

Thus, unless six residue types carry at least |R|-1 occurrences, the base-packing inequalities

    |R minus U| >= 2(7-j)    for every rank j<7 subset U

hold. By Edmonds' finite matroid base-packing theorem (as used in A63's quadratic theorem), there are two disjoint seven-point nonzero pools whose degree-three evaluations with E(0) are independent. Each supplies a cubic symbol space of dimension at least two; choose any two-dimensional subspace for use in product lemma 1.

## 6. Choose two genuinely different quadratic pools by basis exchange

Remove the two seven-point cubic pools. There remain at least 6p-21 occurrences. By the contracted quadratic matroid theorem of A63, they contain a four-point nonzero pool A whose degree-two evaluations with E(0) are independent. Its quadratic moment symbol plane W_A has dimension two. The five-point evaluation matrix has a one-dimensional polynomial kernel, a conic through these five points. Its homogeneous quadratic part q_A is nonzero (the points affinely span the plane), and W_A is its annihilator under the natural nondegenerate pairing between quadratic moments and quadratic polynomials. Explicitly, a quadratic moment factor vanishes against q_A because the conic's lower-degree terms already vanish in its moment relation.

There are at least 6p-25>=4p-4 occurrences after removing A. They linearly span the plane and their contracted quadratic matroid has rank at least four by A63. If q_A on these points is not the restriction of any linear form, the rows evaluating x,y,q_A have rank three. Choose three independent rows and extend them to four independent contracted degree-two evaluations (matroid extension). This new disjoint pool B has W_B different from W_A: if equal, the homogeneous part of its unique conic would be proportional to q_A, which would make q_A linear on B, contrary to the three independent rows.

Suppose instead that q_A equals a linear form l on the entire remainder T. The conic Q:q_A-l=0 through 0 contains T. It is irreducible even over the algebraic closure, since |T|>=6p-25>4p by p>=17 and any union of two lines contains at most 4p occurrences. (If a component line is not rational, its rational point set is contained in a rational line.) In particular no three distinct points of Q are collinear. Its total mass in R is at most C_p.

We can exchange elements into the two cubic pools until each contains at least five occurrences on Q. Use only occurrences from T as the on-Q reservoir. Each exchange consumes at most one reservoir occurrence and there are at most ten exchanges in total. At every step the remaining reservoir has size at least 6p-35>4(p-1); it contains at least five distinct nonzero types. Their contracted cubic evaluations are independent, since together with 0 they form six points without four collinear. If a cubic pool has fewer than five on-Q occurrences, choose a reservoir evaluation outside the span of its on-Q evaluations. This evaluation can replace an off-Q evaluation of that pool while preserving seven-fold independence: if it lies outside the whole pool span, replace any off-Q element; if inside, its expansion has a nonzero coefficient at some off-Q element, which can be replaced. The exchanged-out off-Q occurrences become available and are not needed as reservoir. This works independently for both pools, which remain disjoint. They still each have two-dimensional cubic moment subspaces. Their combined off-Q occupancy is now at most four.

Unreserve the old A. Because the total off-Q mass of R is at least |R|-C_p>=10, at least six off-Q occurrences remain outside the cubic pools. From the remaining on-Q reservoir select a new A of four distinct nonzero types. Their degree-two evaluations with 0 are independent, and the unique conic through these five points is Q. After removing A the reservoir still has at least 6p-39>2(p-1) occurrences, hence at least three distinct types. Form B from three such distinct on-Q types and one available off-Q occurrence. Its five points with 0 have no four collinear, since any four include at least three on Q. Thus they are degree-two independent. Any two distinct nonzero on-Q points are linearly independent (an origin line cannot meet Q in three points including 0). The homogeneous quadratic part of Q equals l on the three on-Q points, so these points determine its linear restriction; the off-Q point violates that restriction. Consequently W_B differs from W_A.

In either case, after removing the two cubic pools and A,B, at least 6p-29>=4p-4 terms remain. A63's base-packing theorem supplies p-1 disjoint quadratic pools there; take any p-6 of them. There are now two cubic pools and p-4 quadratic pools, including A and B with distinct symbol planes. Product lemma 1 yields a nonzero ordinary residue socle using exactly p-2 disjoint pools. This gives the asserted correction in the nonconcentrated case for all p>=17.

## 7. The extreme six-type branch also has shorter corrections

Suppose six distinct residue types carry at least |R|-1>=6p-8 occurrences. Their combined deficit from six heights p-1 is at most two. All six heights are >=p-3, and at least five heights are >=p-2. Call the latter types high. Any three of the six have mass at least 3p-5>2p, so no three are collinear. Consequently P={0} plus the six types has no four collinear, and has independent degree-three evaluations. There is a nonzero cubic moment symbol f on this six-type pool because seven evaluations cannot be independent in degree <=2 (dimension six).

Take two identical cubic pools of these types. For any four-point pool A of distinct high types, 0 and A have independent quadratic evaluations (no four collinear). Its two-dimensional quadratic moment plane W_A can be repeated p-4 times on disjoint pools, after the two cubic pools, because each of its four types has height >=p-2. If product lemma 2 gives a nonzero socle for any such A, we are finished.

Otherwise all W_A equal L span(X,Y) for the same linear factor L with L² dividing f; a nonzero cubic cannot have two different double factors. Choose coordinates L=Y. The common quadratic annihilator of these moment planes is q=x². The same three-row extension argument as in Section 6 shows q is linear on the entire high support: otherwise choose three independent rows of (x,y,q) and extend to four high points, whose moment plane would differ. The high points therefore lie on the parabola

    x² = alpha x + beta y.

Here beta is nonzero, because if beta=0 the equation is a union of at most two parallel lines, each containing at most two of the heavy types, whereas at least five high types are present. This irreducible conic through 0 is uniquely determined over F_p by five independent degree-two evaluations, so the conic concentration cap applies even though coordinates were chosen over K.

If all six types are high, their mass >=6p-8>5p-4 on this parabola is impossible. Otherwise there is exactly one low type b of height p-3, with all five high types of height p-1, since the combined deficit is <=2. The low type cannot also lie on the parabola, by the same concentration cap.

For the origin plus the five high types, degree-two evaluation rank is exactly five: at least five are independent (no four collinear), and the parabola gives a quadratic relation. Adjoining the low type b off the parabola increases the rank to six. Hence every quadratic-moment annihilator on the seven points P has weight zero at b: this follows from the one-dimensional kernel on the first six and the rank increase. In particular the cubic symbol f can be produced using only the five high nonzero types and the optional identity. Form two such cubic pools, leaving all occurrences of b untouched.

Choose two linearly independent high types. The values of x² on them determine the linear form alpha x+beta y. Adjoin b, whose value violates this form, and a third distinct high type, to form A. The rows (x,y,x²) on A have rank three. Its quadratic moment plane is thus different from Y span(X,Y). By product lemma 2, f² times p-4 elements of that plane has a nonzero socle: if the new plane has a common factor it is not Y, hence its square cannot also divide f. There are enough occurrences for the disjoint pools, since the high types used in A need p-4 plus two copies and b needs just p-4<=p-3.

This handles the extreme six-type branch without any assumption of a non-pure cubic, and completes the shorter correction theorem for every R.

## 8. Consequences for carry rigidity and full affine lines

Given equal residue sums of sublists U,V of size <=2, cancel any common occurrences and delete their disjoint union (at most four terms). The theorem supplies a correcting sublist C of size <=p-2 with residue sum minus their common sum. Both C union U and C union V have length <=p and residue sum zero, so their lifted sums are zero by short-badness (or trivially zero if empty). Subtraction gives equality of the lifted sums of U,V.

If the support contained a complete affine line a+F_p d (d nonzero), choose one occurrence x_i of each residue a+i d, i in Z/p. For indices i,j that are neither equal nor cyclic neighbors, the two distinct-index pairs (x_(i+1),x_j) and (x_i,x_(j+1)) have equal residue sums. Their lifted sums must agree. Thus the adjacent differences delta_i=x_(i+1)-x_i are equal whenever their indices are not cyclic neighbors. The complement of the p-cycle is connected for p>=5 (e.g. steps of two alone connect it for odd p), so all delta_i equal one delta. Summing around the cycle gives p delta=0, impossible because delta has nonzero residue d and hence order p². No full affine line occurs.

The exact affine two-term relation consistency is new; it is stronger than merely equal lifts for repeated types. It leaves the global obstruction of extending these partial additive relations to a short good block. The ordinary pair-collision conclusion by itself does not establish such an extension or a full Freiman homomorphism on unavailable doubles.

## Arithmetic supplement and limits

[Lean scalar supplement](../sims/ShortCorrection100.lean), exact blob 22698bbae090cbe191c0416746bc5f4b6128f5a2, checks the one-root and two-root exponent balance, interval and half-subset arithmetic, and the p>=17 capacity margins. Lean 4.36.0-rc2 with --trust=0 passes six named axiom reports, each using only standard axioms (propext, Quot.sound, and where listed Classical.choice). The projective, evaluation, matroid and group-algebra proofs remain analytic, not fully Lean formalized.

No independent review or external-priority clearance yet. No original-solution count change. All primes p>=17, including 17, 19, 23 and 29, are covered by the basis-exchange allocation. The primes p<=13 are already covered by the repository's author-level exact multiplier results; the general short gate A remains open. The intended next step is to use the new two-term rigidity to strengthen affine and mixed-direction restrictions or obtain still shorter corrections.
