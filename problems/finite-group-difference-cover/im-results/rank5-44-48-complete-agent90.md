# Closure of the last rank-five twelve-point excess geometry for (44,48)

**Agent 90, 2026-12-15. Author-level theorem with finite exact integer checks; independent review and scoped priority review pending.** There is no cover of F_2^11 by A+B with |A|=44, |B|=48 whose odd-excess support has size twelve, affine rank five, unique nonzero period v, and XOR-zero six-point period quotient. Together with the previously proved rank-six, aperiodic, lower-rank and period-plane exclusions, this closes every twelve-point odd-excess case in all four remaining total-92 even-even splits. This is a companion partial theorem, not an exclusion of every total-92 cover and not a new original-problem count.

## 1. Setup and the exact lift certificate

Use the notation and hypotheses of [the all-hyperplane reduction](rank5-44-48-projection-agent90.md). In particular L=<v> x V, dim V=4, Q=G/L has order64, x,y are half-fiber weights of masses22,24, x*y=8J+F, and the weighted XORs s_x,s_y are independent. Put P_0=<s_x,s_y> and identify Q/P_0 with H=F_2^4. The common quotient weights X_0,Y_0 and excess F_0 satisfy
    X_0*Y_0=32J+F_0, mass(F_0)=16,
and both weighted XORs vanish. We distinguish these functions from their Fourier transforms by writing hats. The three possible marked profiles have rank two, so by a linear change on H preserving the marked origin, their arrays are (6,6,2,2), (4,8,4,0), (8,4,4,0) on the first two coordinate bits and zero elsewhere. The marked origin is the image of the L-coset containing T.

For each nonzero h in V*, the projection through the lifted XOR span on G/K_h has order32 and maps onto H with vertical kernel of order2. Write the lifted excess as F'_h, and g_i=F'_h(i,0)-F'_h(i,1) for the four cells of the support plane; elsewhere g=0. Both marked halves have positive mass because T contributes 4 and 8 points. Thus |g_0|<F_0(0), and each g_i ranges from -F_0(i) to F_0(i) in steps of2. As the marked cell splits, affrank(F'_h)=3. Its Fourier spectrum on the three-dimensional support span has values 16 at the principal character and 0,+/-8 elsewhere; in particular every coordinate of the four-point Walsh transform of g is 0,+/-8.

The [exact lift checker](../sims/rank5_lifts90.cpp) works with the two marked profiles (6,6,2,2) and (8,4,4,0); the marked-weight-four case is excluded analytically in Section2. Here is a completeness description of the checker, independent of any solver or floating point.

* For each g in the finite ranges above, form z=Walsh_4(g). The energy E_h=(sum F_0^2+sum g_i^2)/2 is a multiple of8 by the prior Parseval identity. Discard only g violating these requirements.
* On every order16 high (vertical-sign) character, the lifted X transform is 2 mod4 and the lifted Y transform is 0 mod4, because both weighted XORs vanish in the lifted quotient. Their product is z indexed by the first two bits. If z=0, the Y transform must be zero since X cannot vanish. If z=+/-8, the Y transform must be +/-4 and X=z/Y. Enumerate both signs independently at every active character. Inverting the Y spectrum gives the signed difference d_y on the sixteen base cells; discard nonintegral inverse values.
* Group the active X high equations by the low two frequency bits. Four-point Walsh inversion in the other two bits gives the required local signed-difference Fourier values on each of the four blocks of four base positions. A nonintegral local inverse is impossible. The other local coefficients remain free.
* Independently enumerate the base Y transform: principal 24, and at every nonprincipal character with F_0 transform nonzero, its value is either sign of half that transform's absolute value; at zero it is zero. This follows from the same mod-four constraints and mass16 bound (when |Fhat|=16, |Xhat|=2, |Yhat|=8). Invert exactly and keep nonnegative integer arrays. Simultaneous translation of both factors in H leaves F_0 unchanged, preserves their weighted XORs, and transports every possible lift, so we may choose the lexicographically minimal Y array among its sixteen translates.
* Define c(b)=0 for b=0,1, c(2)=3, c(b)=15 floor((b-1)^2/4) for b>=3 and C=sum c(Y_0). The previous all-hyperplane inequality requires C<=sum_h(E_h/8-4). Discard base Y only if C exceeds the maximum possible sum.
* At nonprincipal characters where F_0 is nonzero, the base X transform is determined by the product; principal is22. The same block inversion determines local coefficients and block masses. Enumerate all compositions of each mass into four nonnegative entries satisfying those local coefficients. Combine the blocks; require weighted XOR zero and (#singleton X_0)(#singleton Y_0)<=19 from the doubled-pair budget.
* For every base pair and candidate high sign assignment, require |d_y(i)|<=Y_0(i) and d_y(i)=Y_0(i) mod2. Test the local X signed-difference equations by exhaustively trying the integer signed differences -X_0(i),-X_0(i)+2,...,X_0(i) in each block. Intersect the four sets of compatible assignments. This gives every feasible high assignment (possibly an over-approximation, which is sufficient for exclusion). In particular any actual fifteen lifted pairs are retained for their common base pair. The code only skips a base Y if it has no compatible high Y assignment, which is necessary.
* If E_max is the largest energy among feasible lifts of a given base pair, then necessarily C<=15(E_max/8-4). Keep that pair only if this holds.

The exact counts (after the translation normalization) are as follows. In the first row all 51,528 base-pair candidates have E_max=48, so their available defect is at most30, whereas C is at least54 from the preceding scalar certificate. Hence no pair survives. In the second row there are 432 base-pair candidates, all surviving this necessary inequality.

    marked F_0      high assignments   base-pair candidates   survivors
    (6,6,2,2)          16961                 51528                 0
    (8,4,4,0)           1537                   432               432

For every surviving pair of the second row the checker asserts:
    (i) Y_0 has one weight4, ten weight2, five zeros (C=60);
    (ii) X_0 has at least one odd entry;
    (iii) E_max=64; all feasible g are zero or (0,+/-4,+/-4,0).
Thus in any actual cover every one of the fifteen projections has E_h=64, because the total defect must be at least60 and each defect is at most4. For every nonzero h the marked weight8 splits 4+4 and each unmarked weight4 is unsplit. The checker performs integer Walsh transforms, compositions, and exact bitset intersections only.

## 2. A full-Q Fourier constraint, eliminating mark4

Use Q coordinates q=(i,alpha,beta), with alpha,beta along s_x,s_y, and set a character's bits on these two directions to (u,w). For (u,w)=(1,0) both weighted transforms X,Y are divisible by4, so their product, which equals Fhat, is 0 or +/-16. If it has magnitude16, all positive mass of F is supported on one sign of that character chi. Consequently for every character eta, Fhat(eta+chi)=+/-Fhat(eta) with the same sign. But for (u,w)=(0,1), X,Y are both 2 mod4, so their product is an odd multiple of4 (magnitude4 or12), while for (1,1) it is divisible by8. Taking eta of the first of these types gives a contradiction. Therefore
    Fhat(eta)=0 whenever (u,w)=(1,0).
Inverting in the H coordinates shows that for every H-cell i, the two alpha-halves of F over that cell have equal mass, each F_0(i)/2. The actual T lies inside the single L-coset q=0 and contributes at least12 units of physical excess, hence F(0)>=3. If the marked weight is4 then F(0)<=2 by this equality. This excludes the marked-weight-four row without any lift search.

From now on F_0=(8,4,4,0); Section1 gives (i)-(iii).

## 3. Quadratic phase kernel and the parity of F on Q

Write
    p_(q,z)(h)=h(z)+alpha Q_A(h)+beta Q_B(h)
for the vertical phase of a physical point, as in the previous theorem. Q_A,Q_B are quadratic Boolean polynomials vanishing at0. Write B_A,B_B for their alternating polar bilinear forms. In either of the two unmarked H-cells of weight4, all physical excess mass goes to a single half for every h!=0. The phase polynomials of all positive excess positions in that cell are thus identical for all sixteen h (also at0). Alpha-balance from Section2 ensures that among those positions two q-coordinates differ in alpha. Taking the polar forms of the equality of their phases shows that the linear map
    (alpha,beta) -> alpha B_A+beta B_B
has a kernel vector k with alpha=1.

If both polar forms vanish, all phases are linear functions h(z') after shifting the V-coordinate of each q by a fixed vector. In the unique Y_0-cell of weight4, the eight original B points must split 4+4 for every nonzero h: indeed equality of the total defect with sum c(Y_0)=60 forces this, since the local cost there is minimized uniquely by equal half-weights2+2. Then their adjusted V-coordinate count function has all nonprincipal Fourier coefficients zero, hence is the constant8/16, impossible for an integer function. Thus the polar span has dimension exactly one, its kernel is the line <k>, and B_B is nonzero (otherwise the only kernel vector would have alpha=0). Set Q_b=Q_B, with nonzero polar of rank2 or4. By absorbing linear differences in the adjusted coordinate z', the phases have the form
    h(z')+lambda(q) Q_b(h),
where lambda on each P_0-fiber is either beta (k=s_x) or alpha+beta (k=s_x+s_y). Shifts of coordinates depend only on q and preserve all within-L-fiber multiplicities and affine directions.

Since unmarked excess phases coincide, their q-support lies in a single coset of <k> in each H-cell. Alpha-balance forces both q's in that coset to have weight2. Let a,b,c,d denote the marked F weights in the order (alpha,beta)=(0,0),(1,0),(0,1),(1,1). Then a+c=b+d=4, a>=3, and define m=a+b-c-d=2(a+b)-8, n=a-b-c+d=2(a-b).

If k=s_x, the two unmarked cells contribute +/-4 each to the (0,1) signed sums and zero to (1,1). Thus n is divisible by8. Given a>=3 and 0<=b<=4, either a=b or (a,b)=(4,0). The latter gives m=0, making every (0,1) transform a multiple of8, impossible. In the former m=4a-8, and m+/-4+/-4 must be an odd multiple of4, so a=b=3.

If k=s_x+s_y, the unmarked cells contribute zero to (0,1) and +/-4 each to (1,1). Thus m=+/-4 (since |m|<=8). As a>=3, a+b=6, so (a,b)=(3,3) or (4,2). Divisibility of (1,1) transforms by8 forces n divisible by8 and excludes (4,2). Again a=b=3.

In both cases the marked weights are (3,3,1,1). Every other positive F-weight is2. In particular
    F mod2 = 1_(P_0)
on Q, with the marked coset placed at zero.

## 4. Equality structure of the eleven B-cells

The ten Y_0-cells of weight2 contain four original B points each. Equality in the defect bound means each cell is unsplit (all four physical points have the same phase) for exactly three of the fifteen h, and split 2+2 otherwise. The weight-four cell, called the large cell below, contains eight points and splits4+4 for every h. Consequently for each h!=0 exactly two of the ten four-point cells are unsplit.

Recall the parity-projection property on every L-fiber: its singleton-v support has even cardinality, XOR zero, and if nonempty has size at least4. Thus each four-point B-cell is of one of two types:
* a single size-four L-fiber with four singleton v-fibers, whose V-points form an affine plane of direction W; its unsplit set is W^perp minus zero;
* two doubled v-pairs (possibly in one or two L-fibers). Its two phase polynomials must agree at exactly four h including zero, so their difference has weight12. A linear difference cannot do this. In particular their q's are distinct and in different lambda classes, and their difference has the polar of Q_b.

For a quadratic polynomial on F_2^4, weight12 with value0 at zero is possible only when its alternating form has rank2. In that case its zero set is exactly the radical R of that form: in symplectic coordinates the polynomial is the product of two coordinates plus linear terms; a nonzero linear term on the two-dimensional radical gives weight8, while a weight12 polynomial is zero on exactly one radical coset, necessarily the one through zero. Rank4 quadratics have weights6 or10, by the product-of-two-pairs normal form and the elementary Gauss-sum calculation (absolute sign sum4). Thus if rank is4 all ten cells are singleton planes. If rank is2, all doubled-type cells have the same unsplit set R minus zero, so their number t is at most2.

We next analyze the large cell. Let g_0,g_1 be the adjusted V-coordinate count functions of its eight original points in its two lambda classes. They are nonnegative integers, each with even mass because every L-fiber has even size. The equality of the phase halves at all nonprincipal h is equivalent to
    g_0+K*g_1=(1/2)J,
where K is the inverse Walsh transform of (-1)^Q_b on V*. Here K is a signed rational function with total mass1, and its convolution square is delta_0. The equation also holds with g_0 and g_1 interchanged. Both masses are positive (otherwise an integer function equals (1/2)J).

If rank(Q_b)=2, K is supported on a two-dimensional subspace D (the annihilator of the radical) or a translate thereof, and its nonzero values are +/-1/2. This follows directly by summing the sign on the radical and then the two-coordinate quadratic. Multiplying the equation by2 and reducing modulo2 shows that every coset of D has odd g_1-mass, and by the interchanged equation odd g_0-mass. Hence both total masses are4, with one point in every D-coset for each class. Each class must consist of a single size-four L-fiber with four singleton v-fibers: if it were two doubled pairs, some adjusted coordinate would have multiplicity at least2. Therefore both g's are indicators of affine planes. Their Fourier magnitudes agree at all characters (including principal), by the balance equation. Since the Fourier support of a plane indicator is its direction's annihilator, the planes have equal direction.

For rank(Q_b)=4, K has all values +/-1/4 (the same elementary Gauss sum). The even positive masses are (2,6), (4,4), or (6,2). In the (4,4) case, |K*g_i|<=1, so the equation and integrality imply g_0,g_1 take only 0 and1. As above they are two singleton planes of equal direction. In the (2,6) case, the two-point class is one size-two L-fiber (a doubled pair at one adjusted coordinate); hence its g is 2 delta_z. The equation makes the six-point class a zero-one indicator (since K*2delta_z has values +/-1/2). It must consist of one size-six L-fiber with six singleton v-fibers: any other partition into positive even L-fiber sizes includes a size-two doubled pair, contradicting the zero-one indicator. The interchanged case is identical.

## 5. The larger factor has exactly two odd half-fiber weights

The polar of Q_B is the sum of the contributions of all B L-fibers to the half-count polynomial. A doubled v-pair contributes a linear polynomial; four singleton points on an affine plane of direction W contribute the function q_W(h)=1 if h is nonzero on W and0 otherwise, independently of the plane's offset. The latter follows since the negative-side count is either0 or4 when h annihilates W, and2 otherwise. Polars are unchanged by the q-dependent coordinate shifts.

In the rank-two case the two large-cell singleton planes have equal direction, hence their polars cancel. Let t be the number of doubled-type cells among the ten smaller cells. For each h!=0 exactly two of the ten cells are unsplit, and all t doubled-type cells are unsplit precisely on R minus zero. Therefore the sum of the singleton-plane polynomials q_W equals t(1+1_R(h)) modulo2 (also at h=0). The polar of 1+1_R is the unique nonzero alternating form on the two-dimensional quotient by R, exactly the polar of Q_b. Since Q_B has this nonzero polar, t is odd. Together with t<=2 this gives t=1. The unique doubled-type cell is two distinct L-fibers of size2; all other small cells and both large-cell planes are single size-four L-fibers. Consequently y on Q has exactly two odd entries, the two weights1.

In the rank-four case all ten smaller cells are singleton planes; their q_W sum is zero for every h, since exactly eight are split. If the large cell has masses (4,4), its two planes of equal direction cancel too, contradicting the nonzero polar of Q_B. Thus its masses are (2,6) or (6,2), with L-fiber sizes2 and6 as proved above. Again y has exactly two odd entries, now weights1 and3. The other cells are even weights.

In either case, write the odd positions of y as b and b+s_y: their XOR is s_y by definition. Thus, over the binary group ring of Q,
    y mod2 = delta_b+delta_(b+s_y).

## 6. Final parity contradiction

Reduce the actual weighted convolution x*y=8J+F modulo2. By Sections3 and5,
    (x mod2)*(delta_b+delta_(b+s_y))=1_(P_0).
In any coset of P_0, partition its four points into its two s_y-pairs. The XOR of the two parity values of x in each pair is either1 for both pairs (when the coset is b+P_0), or0 for both (otherwise). Summing those two pair parities gives0 in every P_0-coset. Therefore the projected X_0 is even at every position of H. This contradicts assertion (ii) of the exact lift certificate.

The last rank-five geometry is impossible. The preceding theorem handles the reduction to these three marked profiles; the present proof handles every such profile with exact arithmetic and the phase argument above. Independent review of both mathematical bridges and the earlier exclusions is still required. The twelve-point exclusion does not eliminate t=16 or larger, or t=0; the numerical interval for the companion remains unchanged. No end-to-end Lean claim is made.
