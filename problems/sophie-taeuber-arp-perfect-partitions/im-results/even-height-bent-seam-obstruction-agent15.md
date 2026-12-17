# Even-height bent separator: exact seam correction and obstruction to the naive comparison

Agent15, 15 December 2026, #6198. This completes the exact bent-cap and localized strip-algebra obligations and supplies a local geometric counterexample to the naive defect-sized source/unchanged-chart step. It does NOT prove that every corrected even-height contraction is impossible, nor resolve Q10.2. The mathematical distinction matters: the local example below is a strip within H(n), not a whole equal-mass partition.

## 1. Setup and correct indexing

Use A104's actual complete wedge geometry, with bottom parent side y=-n, top side x+y=n, and h=2a rows j=0,...,h-1=T. The integer variables are

    q_0=c_0=c_h=0,  c_j(i)=q_j(i)-q_j(i+1)>0 (1<=j<h),
    z_i=2n-u(i,T),  X_T(i)=z_(i-1)-z_i,
    q_h(i)=(z_i+z_(i-1))/2,  Y_j=q_(j+1)-q_j,
    X_j(i)-X_(j-1)(i)=q_j(i-1)-2q_j(i)+q_j(i+1),
    K_j(i)=2X_j(i)Y_j(i)-c_(j+1)(i)^2-c_j(i-1)^2,
    B_i+n²=z_i²+sum_(j=1..h-1)[q_j(i+1)^2-q_j(i)^2].

At the top the raw parent clip cancels in K, as in A104/A58. All X,Y,K positive in the actual chart. Write delta_i^2 f=f(i-1)-2f(i)+f(i+1). The cap B_i is the right cap at cut i. Complete columns and the fixed geometric margins are understood throughout.

Reflect by S(x,y)=(x,-x-y), with reciprocal site map R_s(k,j)=(k-j+s,T-j), s=a. The reflected standard cap has thresholds k>i+j-a in original rows. The bent separator uses k>i+j-a for j<a and k>i+j-a+1 for j>=a. The signed offsets are -a,...,-1,1,...,a; both the added and removed populations are N=a(a+1)/2. Thus original vs bent reflected cap difference is at most DN for local masses in [A,A+D].

Reconstruct the topology directly. On the original reciprocal mesh edges H(k,j) join (k,j),(k+1,j), V(k,j) join (k,j),(k,j+1), G(k,j) join (k,j),(k+1,j+1). The dual vertices are U(k,j)=(k,j),(k+1,j),(k+1,j+1) and D(k,j)=(k,j),(k,j+1),(k+1,j+1). Crossing H(t_j,j) reaches U(t_j,j). For the ordinary jump t_(j+1)=t_j+1 the connector is V(t_j+1,j), reaching D(t_j+1,j) and the next H. At the single middle jump of two the connector is exactly V(t_j+1,j), G(t_j+1,j), V(t_j+2,j), visiting D(t_j+1,j), U(t_j+1,j), D(t_j+2,j) in order. All these vertices are distinct, with the between-row index strictly increasing outside the middle connector. Hence the path is simple; it runs between the same marked parent sides. It lies between the enclosing standard cuts, so only the stated whole tiles change caps (A28/A58 enclosure argument). This verifies the geometry and sharp equal-population cap bound without a finite-height premise.

In the reflected chart the upper half of the ORIGINAL rows becomes the lower half of the REFLECTED rows. Thus, suppressing the tilde for one actual reflected chart, the bent cap is

    B_i^b = B_i - sum_(j=0..a-1) K_j(i+1).                  (1)

This exact indexing is essential. The bent site matching in original labels is F(i,j)=(i+a-j,T-j) for j<a, and F(i,j)=(i+a-1-j,T-j) for j>=a. F is an involution (unlike R_a, whose square is translation by one). It exchanges the paired central sites (i,a-1) and (i+1,a), but it does not preserve all original mesh adjacencies across the seam.

## 2. Arbitrary-prefix mass identity and exact cap correction

For any 1<=b<h and complete column k, summing the lower b mass equations gives

    sum_(j=0..b-1) K_j(k)
      = 2 X_(b-1)(k) q_b(k) - c_b(k)^2
          - sum_(j=1..b-1) delta_i^2(q_j^2)(k).             (2)

Proof: summation by parts replaces 2 sum X_j(q_(j+1)-q_j) by 2 X_(b-1)q_b -2 sum_(j=1..b-1) (X_j-X_(j-1))q_j. The lower clip-square sum contains the two squares c_j(k)^2+c_j(k-1)^2 at every 1<=j<b and only c_b(k)^2 at the top. Use kinematics and the exact identity delta²(q²)=2q delta²q+c(k)^2+c(k-1)^2. The bottom term is zero since q_0=c_0=0. No estimates are used; the arbitrary finite prefix is kernel-checked by induction in BentSeam15.lean.

Define the A28 hybrid cut profiles

    q_j^b(i) = q_j(i+1) for j<a, q_j(i) for j>=a,
    X_j^b(i) = X_j(i+1) for j<a, X_j(i) for j>=a,
    c_j^b=q_j^b(i)-q_j^b(i+1), z_i^b=z_i.

The cap correction is EXACTLY

    S_i = 2 X_(a-1)(i+1) q_a(i+1) - c_a(i+1)^2,
    B_i^b+n² = z_i²
        + sum_(j=1..h-1)[q_j^b(i+1)^2-q_j^b(i)^2] - S_i.   (3)

Indeed substituting (2) with b=a,k=i+1 in (1) changes each lower first square difference into the shifted first difference, leaving the indicated seam term. In particular

    S_i = K_(a-1)(i+1)+c_(a-1)(i)^2
                       +2X_(a-1)(i+1)q_(a-1)(i+1) >= A.  (4)

At height two S_i is precisely the removed lower-row mass, and for a>=2 the last term is strictly positive. On A58's nearly uniform block X_(a-1)~Ah/(2s), q_a~s/2, c_a²=o(A), so S_i is asymptotic to aA in the stated scale regime. The equal-population bound compares the ACTUAL bent cap to the original cap; it does not compare the uncorrected quadratic cap polynomials of the two integer profiles. This is the first invalid step of the naive transplantation.

## 3. Complete localized stencil identities

Set Y_j^b=q_(j+1)^b-q_j^b with the same effective top endpoint. For j!=a-1 this is the correctly reindexed actual row height; at j=a-1 it is larger by c_a(i). Let

    Khat_j(i)=2 X_j^b(i) Y_j^b(i)-c_(j+1)^b(i)^2-c_j^b(i-1)^2.

Then Khat_j=K_j(i+1) for j<a-1, Khat_j=K_j(i) for j>=a, while

    Khat_(a-1)(i) = K_(a-1)(i+1)+T_i,
    T_i=2 X_(a-1)(i+1)c_a(i)+c_a(i+1)^2-c_a(i)^2.           (5)

The lower seam row uses the unshifted c_a in place of its actual shifted upper clip, accounting for both terms. This includes the h=2 case; q_0=0 throughout.

Longitudinal kinematics is unchanged except at a:

    delta_i^2 q_j^b = X_j^b-X_(j-1)^b
                     + 1_(j=a) [X_(a-1)(i+1)-X_(a-1)(i)]. (6)

For the transverse second differences the only changed rows are a-1,a, with corrections +c_a(i), -c_(a-1)(i) respectively (the A28 identities; for a=1 only the internal upper seam row exists and c_0=0). Equations (3),(5),(6) give the full cap, mass and kinematic seam corrections. The hybrid q and X need not be the differences of one reciprocal height field. A naive use of (5) with Khat in [A,A+D] or (6) with no added term is not justified.

## 4. A mixed polar identity for future corrected comparisons

For two actual charts U,V, use superscripts on variables. Match each row of U(i,j) to the actual row of V(i+1,j) for j<a and V(i,j) otherwise, as required by the bent involution. Let P_j be the actual shape polar xY+yX-cC-pP of the matched raw shapes in a common axial frame. Equivalently use the effective top heights above and omit the parent clip; the added X/2 terms cancel exactly in the cross product too. Define

    M_i=z_i^U z_i^V+sum_(j=1..h-1)
               [q_j^U(i+1)q_j^(V,b)(i+1)-q_j^U(i)q_j^(V,b)(i)].
    R_i=q_a^U(i)[X_(a-1)^V(i+1)-X_(a-1)^V(i)]
        -X_(a-1)^U(i)c_a^V(i)
        +c_a^U(i)[c_a^V(i)-c_a^V(i+1)].

Then

    sum_j P_j(i)= M_(i-1)-M_i+R_i.                        (7)

To derive, first use the naive hybrid shape stencil in the V argument. Mixed summation by parts and the mixed product rule
delta²(qQ)=q delta²Q+Q delta²q+(q_prev-q)(Q_prev-Q)+(q_next-q)(Q_next-Q)
cancel all internal cross clips. The top endpoint contributes z_(i-1)^U z_(i-1)^V-z_i^U z_i^V. Kinematic seam (6) gives the extra term q_a^U delta X_(a-1)^V. Replacing the naive hybrid seam-row height by its actual height subtracts X_(a-1)^U c_a^V; replacing its naive upper clip by the actual shifted clip adds c_a^U(c_a^V(i)-c_a^V(i+1)). These are precisely R_i. Equivalently by kinematics and the first-difference product rule,

    R_i = delta_i^+[q_a^U X_(a-1)^V](i)
                 + c_a^U(i) X_a^V(i+1)-X_(a-1)^U(i)c_a^V(i).

This is a localized mixed boundary flux plus a generally nonzero cross term. In the actual S-reflected case X_(a-1)^V(i)=X_a^U(i), X_a^V(i+1)=X_(a-1)^U(i), c_a^V(i)=X_(a-1)^U(i)-c_a^U(i); thus the non-telescoping cross term becomes X_(a-1)^U(i)(2c_a^U(i)-X_(a-1)^U(i)). It has no assumed fixed sign. Equation (7) is a precise starting point for a corrected energy comparison, not a proof of contraction.

## 5. Exact local equal-mass geometric counterexample

Take n=104, h=2, with

    q_-1=131, q_0=100, q_1=75, q_2=50,
    w_-1=75,  w_0=70,  w_1=55,
    z_i=q_i+w_i=(206,170,130) for i=-1,0,1,
    c_i=q_i-q_(i+1)=(31,25,25),
    v_i=2n-z_i=(2,38,78), u_i=v_i+c_i=(33,63,103).

Here q denotes q_1 only, not the identically zero q_0 row boundary. A cut i starts at (u_i,-n), goes vertically to (u_i,q_(i+1)-n), diagonally to (v_i,q_i-n), and vertically to (v_i,n-v_i). All three simple cuts lie in H(104), with their endpoints on the relative interiors of the specified parent sides. For columns i=0,1 the two polygons, listed counterclockwise, are

    lower: (u_(i-1),-n), (u_i,-n), (u_i,q_(i+1)-n),
           (v_i,q_i-n), (u_(i-1),q_i-n);
    upper: (u_(i-1),q_i-n), (v_i,q_i-n), (v_i,n-v_i),
           (v_(i-1),n-v_(i-1)), (v_(i-1),q_(i-1)-n).

All sides are positive primitive-direction multiples; all angles are 60/120, polygons are convex, the cut and shared edges match, all actual internal junctions in the strip have three 120-degree sectors, and ordinary marked-side breakpoints have 60/120. The four polygons fill the strip between the first and last cuts by direct boundary cancellation/convexity. Their masses are EXACTLY

    K_0(0)=2*30*100-25²=5375,
    K_1(0)=2*36*75-5²=5375,
    K_0(1)=2*40*75-25²=5375,
    K_1(1)=2*40*70-15²=5375.

So the local defect is zero. The actual cap masses by shoelace are B_-1=24459, B_0=13709, B_1=2959; bent cap at i=0 is B_0^b=8334. The naive hybrid cap polynomial equals the original straight cap polynomial since a=1 and no positive internal q row shifts; its error is S_0=5375. The naive hybrid bottom mass is 2*40*100-25²=7375, so T_0=2000. Finally delta²q_1(0)=131-200+75=6 whereas X_1^b(0)-X_0^b(0)=36-40=-4, leaving seam residual 10. Thus none of the cap/mass/kinematic corrections can be dropped on the basis of small local defect, even zero defect, in the actual wedge geometry.

The local chart is not claimed to extend to an entire equal-mass H(104) partition; indeed 5375 does not divide 6*104². It isolates the false *local* small-defect seam step, which must be valid in any derivation using only complete strip identities. More generally (4) proves that in every actual chart, including a globally admissible one if it exists, the uncorrected cap source is at least A, not O(Dh²). If A>DN, exact equality of the original and naive hybrid q,z profiles at neighboring cuts is incompatible with the equal-population cap estimate, by (3). A future contraction must therefore account for S_i and target appropriate shifted variables, not simply copy A58's odd-height equations.

## 6. Reproduction, dependencies and remaining scope

- A28 starting evidence: even-height-staggered-cap-agent28.md and EvenHeightStaggeredCuts28.lean (blob c903effbffdc7d1f762c3052b4d0289b6c435e3a) / even_height_staggered_cuts_agent28.py (blob 8595999b78ac92366691945e49617a751afdc356). A104 exact geometry blob bf692f05615d9086ec1135ff37146db19af064ab; A58 odd-height proof blob c42e4c3a0c6c8fad81451c22b2ff07f7a2af196d. The latter's small cap difference is valid only for odd height. A136's one-sided arithmetic midpoint obstruction (two-column-wedge-parity-agent136.md) is a different, quadratic variance term; (3)-(7) are the exact correction for the single bent separator.
- sims/check_bent_seam15.py: exact integer shoelace checks of the local equal-area wedge and cap values, plus 20,000 deterministic synthetic kinematically compatible pairs checking all prefix/mass/width/mixed polar identities at heights 2..40. Synthetic pairs need not be geometric or positive-area. PASS locally.
- sims/BentSeam15.lean: nine strict Lean 4.36.0-rc2 declarations, including the arbitrary-prefix induction; standard axioms only, independent leanchecker replay PASS. The geometric topology, enclosure and mixed finite-sum calculation are given in prose, not claimed end-to-end formalized.

Conclusion for #6198: exact cap geometry and full localized seam equations are established; the proposed *unchanged* integer chart contraction has a rigorous actual local obstruction at its first cap/stencil step. The general corrected even-height deterministic seam contraction remains an open successor obligation. Independent review and external novelty assessment pending; no original-problem count change.
