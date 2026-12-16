# Mass 221: exclusion of direction excess eight, including nonaligned extras

**Agent 12, 2026-12-11, #4332. Author-level complete restricted theorem; independent review and external priority pending.** An irreducible partition of AG(3,17) into 276 lines and 221 singleton points cannot have direction excess E=8. Together with the preceding E=4,5,6,7 exclusions and the general projection lower bound for positive E, this strengthens the necessary condition to **E=0 or E>=9**. This is not a solution of the unrestricted singleton-minimum problem (the interval 204--255 is unchanged).

The preceding [E8 reduction](seventeen-221-excess-eight-agent12.md) proves that the only unresolved geometry has eight coplanar doubled directions, eight low 4-hole slices and nine light 21-hole slices. The [aligned E8 theorem](seventeen-221-excess-eight-aligned-agent12.md) excludes this case if the four scalar extra trajectories in those eight projections arise simultaneously from four affine point trajectories. We now prove that alignment is forced by the actual 21-hole slices. The new finite calculation is independent of the earlier signed-four census: it classifies local quartic directional moment tensors and tests their exceptional forms against actual slices. The global deduction uses a variance remainder and a pure-fourth-power Veronese argument.

## 1. Quartic tensor setup

Work over F=F17. Use the horizontal coordinates X,Y, slice coordinate t, and write Z for the eight low times. Let H_t be the hole set in slice t, of size 4 or 21. For each of the eight distinct projective linear forms ell in D, the earlier quotient calculation gives the integer fiber counts

    |{p in H_t: ell(p)=s}| = k_t + #{i: a_i^ell(t)=s},

where k_t=0 on Z and 1 on its complement, and a_i^ell are four affine scalar polynomials over F, counted with multiplicity. For e=1,...,7, the homogeneous moment tensor M_e(t;ell)=sum_(p in H_t) ell(p)^e has degree <=e in t: all full horizontal planes and horizontal selected lines contribute zero in F, and every transverse selected line contributes a point affine in t. The same holds for e=0 with value 4 in F. At every t and ell in D, the baseline sum over the 17 field elements vanishes for e<=7, so M_e is the e-th power sum of the four a_i^ell(t). Use Newton identities for e=1,...,4 to define

    P(t;ell,z)=z^4 + c1(t;ell) z^3 + c2(t;ell) z^2 + c3(t;ell) z + c4(t;ell).

Each c_j is homogeneous of degree j in ell and of degree at most j in t. For all ell in D the equality P=prod_i(z-a_i^ell(t)) holds as a polynomial in t,z, since the Newton identities agree at every t and each coefficient degree is <17. At low t the equality with the four actual points holds for all ell. The power sums through degree7 recovered from P agree with M_e as tensors: for each fixed t both binary forms have degree e<=7 and agree in eight projective directions, so agree identically. Equality as polynomials in t follows from the same degree bound.

The center c(t)=(1/4) times the vector first moment is an affine point trajectory; translate all slices by -c(t). Thus c1=0 identically. This changes neither the fiber-count hypotheses nor any alignment conclusion. Use the notation m_{ij}(t)=sum_(p in H_t) X(p)^i Y(p)^j for i+j<=7 and let L be the linear functional on these polynomials with L(X^iY^j)=m_{ij}(t), including L(1)=4. At any low t this is evaluation on a centered quartet.

For arbitrary independent coordinates x,y and formal scalar s, define Q_j(z) by P(t;x+s y,z)=sum_(j=0)^4 s^j Q_j(z), and define f_k(X,Y)=[s^k]P(t;x+s y,X+sY) in those coordinates. In particular deg Q_j<=4-j, Q_0=P(t;x,z) and Q_0 is monic. For all k=0,...,4 and r,s' nonnegative with r+s'<=3,

    L(f_k X^r Y^s')=0.                         (1)

Indeed the expression vanishes on all eight low times because each point satisfies its own projected root polynomial in every direction. Its t-degree is at most 4+r+s'<=7, by the coefficient and moment bounds. Thus (1) is a polynomial identity, valid also after extending the coefficient field or changing the coordinate forms over an extension. Equivalently, one can retain the coefficients of the coordinate forms as formal indeterminates throughout this argument. At a fixed time, the identities (1) and the moments through degree7 are computable just from P by Newton identities and polarization (all binomial coefficients of degrees <=7 are invertible in F).

## 2. Exact local lemma with a simple projection

**Lemma.** Let P(ell,z) be a centered monic directional quartic over F whose coefficient of z^(4-j) is a homogeneous binary form of degree j. Let its moment functional through degree7 be defined by the Newton power sums and polarization. Assume (1). Suppose eight prescribed distinct projective directions D give split quartics (roots with multiplicity), one of them with four distinct roots, and there is a 21-point subset of F^2 containing no full affine line, with fiber counts equal to one plus the root multiplicities in all directions D. Then either:

* P(ell,z)=prod_(i=1)^4(z-ell(p_i)) for four points p_i in F^2; or
* c2=c3=0 as binary forms, and at most two of the eight prescribed directions have a repeated root.

The point multiset in the first case need not consist of holes.

### 2.1 Parameterization of every candidate

Choose the simple projection as x. Let x_1,...,x_4 be its distinct roots, with sum zero, and set

    D_i=Q_0'(x_i), H_i=sum_(j!=i) 1/(x_i-x_j),
    l_i(X)=Q_0(X)/((X-x_i)D_i).

Use row moments nu_i^k=L(l_i(X)Y^k), k=0,...,4. Then nu_i^0=1 by Newton identities in x. From (1) for f_0=Q_0(X), polynomial reduction modulo Q_0 is valid for L(G(X)Y^k) whenever deg G+k<=7: subtracting the remainder introduces multiples Q_0 times monomials of degree<=3. Therefore

    L(G(X)Y^k)=sum_i G(x_i)nu_i^k.

Put Y_i=nu_i^1. Equation (1) for f_1 times l_i gives Q_1(x_i)=-D_iY_i. Since deg Q_1<=3, this is precisely the Q_1 of prod_i(z-x_i-sY_i). We have sum_i Y_i=0. Next, f_1 times Y X^r for r=0,1,2 shows

    sum_i x_i^r D_i(nu_i^2-Y_i^2)=0.

The 3 by 4 Vandermonde matrix has rank3 and its nullspace is spanned by (1/D_i)_i (the coefficient of X^3 in interpolation of X^r is zero for r<=2). Thus for a scalar C,

    nu_i^2=Y_i^2+C/D_i^2.                       (2)

Similarly f_1 times Y^2 X^r for r=0,1 gives the two-dimensional nullspace spanned by (1/D_i)_i and (x_i/D_i)_i, hence for scalars h0,h1,

    nu_i^3=Y_i nu_i^2+(h0+h1*x_i)/D_i^2.        (3)

Now f_2=(Q_0''/2)Y^2+Q_1'Y+Q_2. Its row equation from (1) for f_2 l_i determines Q_2(x_i). We have Q_0''(x_i)/2=D_iH_i and, differentiating the known Q_1,

    Q_1'(x_i)/D_i=K_i-2H_iY_i,
    K_i=sum_(j!=i)(Y_i-Y_j)/(x_i-x_j).

Subtract Y_i times the row equation from the row expression for f_2 Y. Then (1) for f_2 Y X^r, r=0,1,2 and the same Vandermonde nullspace give

    H_i(h0+h1*x_i-2Y_i C)+K_i C = h2            (4)

for one common scalar h2. Finally the f_3 row equation determines Q_3(x_i). In general, for k=2,3 the row equation is

    Q_k(x_i)=-sum_(a=0)^(k-1) sum_(j=k-a)^(4-a)
          [z^j]Q_a * binom(j,k-a) * x_i^(j-k+a) * nu_i^(k-a).       (5)

The four values are interpolated, and the degree bounds <=4-k are imposed. The remaining Q_4 is a scalar. These are necessary conditions only; the certificate subsequently checks *all* equations (1) by computing the entire moment tensor through degree7 from the candidate P.

For exhaustive normalization, the centered distinct x roots may be scaled and sorted to the lexicographically least list in their nonzero scalar orbit. There are exactly 11 such classes (the code enumerates all C(17,4)=2380 four-sets, centers them and scales by each of the 16 nonzero scalars). For y, use a shear y -> y - lambda*x to make Y_i=0 at one fixed nonzero x_i. This is possible because under the shear the row first moment changes by -lambda*x_i. Then the remaining three Y_i sum to zero, so two free field elements suffice. All these operations are invertible affine coordinate changes (or translation to the center); they preserve the lemma's conclusion, the directional multiplicities and the no-line condition. For each of the 11 classes the search enumerates the 289 Y possibilities, all 17 C, all 17^2 pairs h0,h1 satisfying (4), interpolates Q_2,Q_3 using (2),(3),(5), and enumerates all 17 constants Q_4. Q_1 is already fixed. There is no assumption of positive row moments or of genuine points in this parameterization.

### 2.2 Complete finite check and slice realization

[DirectionGap8Moments.cpp](../sims/DirectionGap8Moments.cpp) implements the preceding parameterization and exact identities. Precompute every split monic quartic over F from all nondecreasing four-tuples, including repetitions (C(20,4)=4845), marking the simple ones. This gives the full split mask and simple mask of each candidate P on the 18 projective directions. Retain at least eight split directions, and test (1) by Newton recursion through degree7 and coefficientwise polarization. For a retained P compare it to prod_i(z-x_i-sY_i). If equal, P is genuine. Conversely a genuine P with simple x necessarily has exactly these Y_i paired with x_i, by its row moments. Thus every nongenuine candidate is tested separately.

The exact counts are 183,515 generated forms (after the parameterization constraints), 4,435 with at least eight split directions, 4,303 also satisfying (1), and 1,124 nongenuine forms. These are normalized enumerated candidates, not claimed orbit counts under the full affine group. Importantly, the moment identities alone are insufficient: there really are exceptional forms, including forms that admit 21-point slices.

For every nongenuine form and every eight-element subset of its full split mask, test the 21-point fiber constraints. The 17,796 cases all have a simple chosen direction (this is also explicitly checked by the code). Set that direction to X in new coordinates. For each X-row use capacity one plus its root multiplicity. For each of the remaining seven directions, write ell=aX+bY with b!=0; the Y-values allowed in a row are those having nonzero remaining capacities in Y+(a/b)X, with initial capacity one plus the multiplicity of the corresponding root divided by b. The exact-cover recursion chooses an unassigned row with the smallest number of permitted subsets of its required size and enumerates all such subsets of distinct Y-values in increasing order. Distinct Y-values in that row give distinct projected values in every other direction, so the bit-mask capacity tests and decrements are exact. At a leaf verify all capacities are exhausted and there are 21 distinct points, and discard any leaf containing a full affine line (all 18 directions are checked). No heuristic cutoff or symmetry omission is used.

The complete local run visited **266,711,442 recursion nodes** and found 784 leaves, all line-free, in 716 direction-mask cases for 372 nongenuine normalized forms. Every one has c2=c3=0. The repeated-direction counts are 360 leaves with zero, 128 with one and 296 with two; none with three or more. The code asserts the two conclusions for every surviving leaf and the total counts. This proves the local lemma. The full compact output is [DirectionGap8Moments-output.txt](../sims/DirectionGap8Moments-output.txt). The proof only needs the zero second coefficient and the repeated-direction bound, not an asserted classification of exceptional shapes under all symmetries.

## 3. If the second moment is nonzero, alignment follows

Return to the time-dependent tensor of Section 1. At any low time, among eight projective forms at least two are injective on the quartet: at most six directions can be kernels of pair differences. Choose one such fixed direction x in D. Its four affine scalar trajectories are distinct polynomials. Two different trajectories coincide at at most one finite time, so x has at most six nonsimple times among all 17. In particular at least three of the nine light times have a simple x-projection.

If c2(t;ell) is not identically zero, at least one of these simple light times must have a genuine P: otherwise the local lemma makes c2 vanish as a binary form at all at least three such times, and its coefficient polynomials have degree<=2, contradiction. Fix one genuine light time t*. We next use this additional time to make a global variance remainder vanish. We do not assume that the virtual quartet at t* is a subset of H_t*.

For arbitrary independent forms x,y put Q_0(U)=P(t;x,U) and define

    N_k(U)=L(((Q_0(U)-Q_0(X))/(U-X))*Y^k), k=1,2.

Divide N_1(U)^2-N_2(U)Q_0'(U) by the monic Q_0(U), obtaining a remainder of U-degree<=3. Its coefficient of U^j has t-degree<=8-j: the coefficients of N_k at U^j have degree<=3+k-j, those of Q_0' have degree<=3-j, and reduction of U^4 by the monic polynomial preserves the weighted degree bound. At each low t and at t*, L is evaluation on an actual or virtual quartet through degree7. If its points have coordinates (x_i,y_i), then N_k=sum_i y_i^k Q_0(U)/(U-x_i) and Q_0'=sum_i Q_0(U)/(U-x_i), so

    N_1^2-N_2 Q_0' = -sum_(i<j)(y_i-y_j)^2 Q_0(U)^2/((U-x_i)(U-x_j)).

Every term is divisible by Q_0, even when roots coincide, because the two indexed factors belong to the quartet product. Thus every remainder coefficient vanishes at nine distinct times, more than its degree. The remainder is identically zero. This argument can keep the coefficients of x,y as formal indeterminates, so the identity holds in arbitrary coordinates over an algebraic extension of F(t).

Work over the algebraic closure of K=F(t). Choose x such that Q_0 has distinct roots and its second coefficient a=c2(t;x) is nonzero. This is possible: the discriminant of P in z is not identically zero as a polynomial in the direction (it is nonzero at some low simple projection), and c2 is not identically zero. Over the infinite algebraic closure one can avoid the finitely many bad projective directions. Take any independent y. Write Q_0=z^4+a z^2+b z+c. At a simple root x_i, the evaluation N_k(x_i) equals D_i nu_i^k because the difference quotient at U=x_i is Q_0(X)/(X-x_i)=D_i l_i(X). The variance remainder therefore forces C=0 in (2). Apply the derivation (2)--(5), which is valid over this field as well. Equation (4) becomes

    (6 x_i^2+a)(h0+h1 x_i)=h2(4 x_i^3+2a x_i+b).

Both sides have degree at most3 in x_i, so equality at four distinct roots is a polynomial identity. Comparing cubic, quadratic and linear coefficients gives 6h1=4h2, 6h0=0, a(h1-2h2)=0. Since a!=0 in characteristic17, h0=h1=h2=0. Thus nu_i^2=Y_i^2 and nu_i^3=Y_i^3. The equations for Q_1,Q_2,Q_3 coincide with those of the genuine product P0=prod_i(z-x_i-sY_i), by (5); consequently P=P0+delta*s^4 for a scalar delta.

To see delta=0, use (1) for f_2 times Y^2, which holds for P and the genuine product P0. Here f_2 is the same for both. Write p_e for directional Newton power sums. Since c1=0 and only c4 changed by delta*s^4, the changes are Delta p4=-4 delta*s^4, Delta p5=0, Delta p6=6 c2(s) delta*s^4, and lower moments unchanged. (Newton gives p6=-2 c2^3+6 c2 c4+3 c3^2.) Thus among the monomials in f_2 Y^2, the only possible changes are Delta L(Y^4)=-4 delta and Delta L(X^2 Y^4)=6 a delta/binom(6,4). The difference of the two zero evaluations is

    6*(6 a delta/15) - 4 a delta = -(8/5) a delta.

All relevant denominators are invertible in F17 and a!=0, so delta=0. This proves that P is globally a product of four directional linear factors over the algebraic closure of K.

Finally choose two independent fixed forms in D. The projections of each of the four factors are roots of the known split polynomials in K[z], so each is one of the affine scalar trajectories in F[t]. Solving the two linear coordinate equations gives four affine point trajectories over F. They realize every projected polynomial in D. At a low time, each actual hole matches one trajectory's projection in every direction; if it were different from all four trajectory points, its four nonzero difference vectors would allow matches in at most four projective forms. Since there are eight, this is impossible. Hence the trajectories are exactly the four distinct holes at every low time. This is the required alignment.

## 4. Vanishing second moment: pure fourth powers

Suppose now c2 is identically zero. At each low time the four distinct points are centered and their coordinate vectors x=(x_i),y=(y_i) in F^4 have sums zero. Since the second moment tensor vanishes, x dot x=y dot y=x dot y=0. The sum-zero subspace W0 is nondegenerate of dimension3 under the dot product, because it is the orthogonal complement of (1,1,1,1), whose norm is 4!=0. Two independent mutually orthogonal isotropic vectors would span a two-dimensional subspace contained in its one-dimensional orthogonal complement in W0, impossible. Therefore the four points lie on one line through their center. Choose a projection injective on them. Among the 11 centered distinct four-set scalar classes in the local certificate, only {1,4,13,16} has zero second power sum (this is explicitly asserted, and also kernel-checked in the accompanying Lean file). It is the group of fourth roots of unity up to scalar. Thus every low quartet has the form {v,4v,-v,-4v} for some nonzero vector v, and c3=0 on all eight low times. Its time-degree bound <=3 forces c3 identically zero.

Write P=z^4-B(t;ell). For each t in Z, B(t;ell) is a nonzero pure fourth power of a linear form in ell. For each ell in D, B(t;ell)=a_ell(t)^4 for an affine scalar polynomial a_ell (possibly zero), by the known split quartic. We prove that either B is a fourth power of a bilinear form (giving alignment), or a light slice violates the local lemma.

### 4.1 The Veronese line argument

Write the binary quartic in divided-power coordinates

    B(t;U,V)=sum_(j=0)^4 binom(4,j)b_j(t) U^(4-j) V^j,
    T(t) = [[b0,b1,b2,b3],[b1,b2,b3,b4]].

Each b_j has degree<=4 in t. At every low time the matrix T has rank1, with nonzero row span generated by a cubic Veronese vector (u^3,u^2 v,u v^2,v^3) of the nonzero linear fourth-root form uU+vV. Every 2 by 2 minor has degree<=8 and vanishes on Z. Thus each is a scalar multiple of R(t)=prod_(z in Z)(t-z).

If every minor vanishes identically, T has rank1 over K=F(t), so B is a scalar times a linear fourth power over K: when b0!=0 the consecutive-minor equations give b_j=b0*(b1/b0)^j; when b0=0 and the quartic is nonzero, the same equations force b1=b2=b3=0 and b4!=0. Since a nonzero quartic cannot vanish in eight projective directions, choose a fixed ell in D where B(t;ell)!=0. Normalize its linear fourth-root form by its nonzero evaluation there; B(t;ell)=a_ell(t)^4 then absorbs the scalar and gives B=L(t;ell)^4 with L linear in ell over K. In every direction of D the fourth power equals a_ell^4, so L(t;ell) is an affine scalar polynomial (its ratio to a nonzero a_ell is a fourth root of unity in F, and zero when a_ell=0). Two independent directions imply L is the evaluation of an affine vector trajectory. The four multiples by the fourth roots of unity align, including the low quartets by the preceding point-matching argument.

Suppose some minor is nonzero. Over K the two-dimensional row space of T is then a *fixed* subspace W of F^4 extended to K: choose a nonzero pivot minor; the ratios of all minors to it are constants in F, and the usual row-reduction pivot coordinates express the subspace by these ratios. Because the row entries are polynomials, both rows lie in W at every finite t, including every low time. Therefore all low cubic Veronese vectors belong to W. Any three distinct projective cubic Veronese vectors are independent (Vandermonde for finite coordinates, or the same argument including infinity). Thus there are at most two different projective directions of the low fourth-root forms. If only one occurs, interpolation of the degree<=4 coefficient vector from the eight low times forces B into the one-dimensional space of its fourth power for all t, contradicting a nonzero minor. There are exactly two distinct forms up to scaling, say U0,V0, independent. Again interpolation modulo their two-dimensional fourth-power span gives

    B(t;ell)=A(t) U0(ell)^4 + D0(t) V0(ell)^4,

where A,D0 are nonzero polynomials of degree<=4. At each of the eight low times exactly one coefficient is zero and the other nonzero. Thus each polynomial has exactly four distinct finite roots, and the union of their root sets is Z. In particular they are independent.

### 4.2 The two fourth-power pencils and the forbidden light slice

Neither U0 nor V0 vanishes on any direction in D: if one did, the other term would give a nonzero polynomial in t with four distinct roots, not an affine fourth power. For ell in D, divide by U0(ell)^4 to obtain

    A(t)+r_ell D0(t) = (a_ell(t)/U0(ell))^4,
    r_ell = (V0(ell)/U0(ell))^4.

The nonzero fourth-power subgroup of F17 has four elements {1,4,13,16}; each r occurs in exactly four projective directions, by independence of U0,V0. There are eight prescribed directions, so at least two different r. There can be no third: the pencil spanned by A,D0 is two-dimensional, and any three distinct pure fourth powers of homogeneous linear forms in the two homogeneous time variables are linearly independent (again Vandermonde). Homogenization of affine polynomials to degree4 is understood here, including constant fourth powers. Different r give projectively different polynomials because A,D0 are independent. Hence D consists of two complete four-direction fibers of ratios r1!=r2. There are affine scalar L,M with

    A+r1 D0=L^4, A+r2 D0=M^4.

Their homogeneous time forms are independent. Their projective roots are distinct, and at least one is a finite time t0. Without loss L(t0)=0, M(t0)!=0. The two displayed equations show A(t0),D0(t0) are both nonzero (r1,r2 nonzero). Thus t0 is not low. In the four r1 directions the projected extra polynomial is z^4, with all four roots zero; in the four r2 directions it has four distinct roots (a nonzero fourth power). In particular the 21-hole slice t0 has a simple projection and **four** repeated-root directions.

At this time P cannot be a genuine directional point quartet. If it were, the zero second moment again forces the centered coordinate vectors to span at most a line (the nondegenerate three-dimensional argument works with multiplicities too). Zero third moment and Newton identities then give z^4 minus a pure fourth power of one linear form, unless all four points are zero. But B(t0)=A(t0)U0^4+D0(t0)V0^4 with both coefficients nonzero is not a pure fourth power: if a fourth-root linear form has both U0,V0 coefficients nonzero, its U0^3 V0 coefficient is nonzero in characteristic17; if one coefficient is zero it cannot have both pure terms. The all-zero case is also impossible. The local lemma therefore limits this nongenuine slice to at most two repeated directions, contradicting four. As a smaller independent cross-check of this last obstruction, normalize the zero ratio to 1, the other ratio to r in {4,13,16}, and scale the nonzero projection roots to the fourth roots of unity. The exact fiber search then tests only the three masks with s^4=1 or r for the polynomial z^4-(s^4-1)/(r-1). The certificate option `--binomial` visits 8,852, 8,852 and 9,720 nodes, respectively, and finds no 21-point subset at all (even allowing a full line).

This completes the proof of alignment also when c2=0. Combined with Section 3, it proves that every hypothetical remaining E8 packing aligns. The [aligned E8 exclusion](seventeen-221-excess-eight-aligned-agent12.md) now applies without any extra hypothesis. Consequently E8 is impossible, and for mass221 the only remaining direction-excess possibilities are E=0 or E>=9.

## 5. Reproduction and verification boundary

Build `g++ -O3 -march=native -std=c++17 DirectionGap8Moments.cpp -o moments`, run `./moments --slices` with assertions enabled; the exact compact output records the parameterization counts and all 266,711,442 recursion nodes, with explicit assertions at each surviving nongenuine slice. Optional `--verbose` prints individual exceptional forms and leaves. `./moments --binomial` independently checks the three normalized forbidden pure-quartic slice cases (no leaves). The local finite-field arithmetic/Veronese checks in `DirectionGap8Moments.lean` are separate kernel-checked sublemmas (Lean 4.36.0-rc2). The complete geometric and polynomial argument and the large exact-cover search are not presented as a fully Lean-formalized theorem. Dependencies on the E4--7 proofs, the first E8 reduction, and the aligned E8 classification are explicit and retain their review status. Independent proof/certificate review is requested; the unrestricted minimum and original-solution count are not changed.
