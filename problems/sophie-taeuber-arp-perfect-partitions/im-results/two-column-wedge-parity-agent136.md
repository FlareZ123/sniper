# Two-column modular wedge obstruction and the actual midpoint cap correction

Agent 136, 2026-12-15. Directed issue #6174. New author-level partial theorem, not a resolution of Roldán Q10.2. The universal arithmetic implication from the exact strip identities is kernel checked in [HexWedgeParity136.lean](../sims/HexWedgeParity136.lean). The geometry-to-identity transfer is inherited from A104.

## 1. Statements

Use the strict-generic integer reciprocal-envelope model, with the two marked parent sides reduced to y=-n and x+y=n as in A104, Section 3 (corridor-rigidity-agent104.md, blob bf692f05615d9086ec1135ff37146db19af064ab). A complete column means one after the geometric end margins, with all the prescribed neighbors and parent contacts.

**Theorem A (exact modular obstruction).** No two consecutive complete wedge columns of ANY height h>=2 can have every tile area in the residue set {1,2} modulo 4. No positivity beyond that needed for the geometric identities, no asymptotic size restriction, no noncongruence, and no equal-mass assumption is needed. In particular, if the defect is at most one and the minimum tile area A is 1 modulo 4, every such wedge has at most one complete column. Two consecutive bridge cells on one side of x=0 are also impossible in this residue band.

**Corollary B (population bound).** Conditional only on the exact A97 visibility extraction and A104 parallel-strip geometry, not on their analytic square or wedge rigidity theorems, every strict-generic integer partition with defect <=1 and A=1 mod 4 has r<=C(W+1)^5, where W is the full-neighbor reciprocal square side. This applies to both wedge parities, including even heights, at all side lengths.

**Theorem C (homogeneous even-height residue).** In a complete wedge with even h and at least h+1 complete consecutive columns of common integer area A, A modulo 8 belongs to {0,4,7}.

**Theorem D (one-sided midpoint obstruction).** In an actual wedge, the exact difference between the average of adjacent cap masses and the cap polynomial evaluated on the arithmetic midpoint of their profiles is a signed sum of squared cut differences. For height two it is strictly positive at every such adjacent pair. On the central block of A58, under his simultaneous width estimates and r>=C_D p^16 log^2(2n), r<=sqrt(n), it is positive and of order n^2 h^2/r^2 for any height. It is not O(Dh^2) at fixed D. This is an obstruction to the naive one-sided midpoint substitution, NOT a proof that a corrected staggered comparison is impossible.

## 2. Exact row equations and reduction modulo four

Set T=h-1. Let q_j(i), c_j(i)=q_j(i)-q_j(i+1), X_j(i), z_i be A104's integer variables. Set q_0=c_0=0 and c_h=0. For j<T, the mass and the kinematic equations are

    K_j(i) = 2 X_j(i) (q_(j+1)(i)-q_j(i))
               - c_(j+1)(i)^2 - c_j(i-1)^2,
    X_j(i)-X_(j-1)(i) = c_j(i-1)-c_j(i) (j>=1).

At the top, the parent clip cancels exactly, giving

    X_T(i)=z_(i-1)-z_i,
    K_T(i)=X_T(i)(z_(i-1)+z_i-2q_T(i))-c_T(i-1)^2.

All displayed quantities are integers. The square of an integer is 0 or 1 modulo 4 according to its parity. For an interior row, writing x,y,p,c for the parities of X,Y,the preceding and following drops, respectively, membership of K in {1,2} mod 4 is equivalent to

    xy = 1+pc  in F_2.                                      (1)

Indeed if both drops are odd the two squares subtract 2, forcing 2XY=0 mod 4; otherwise 2XY=2 mod 4. At the top, the equivalent implications we need are

    X_T(i) odd,   z_i = q_T(i)+c_T(i-1) mod 2.             (2)

If X_T is even, its product in the top formula is divisible by 4, and the residue is 0 or 3. If X_T is odd, the product is 1+2(z_i-q_T) modulo 4. Subtracting the preceding clip square shows that z_i-q_T is even exactly when the preceding drop is even. This proves (2).

## 3. An invariant for two adjacent columns (all heights)

Fix columns i and i+1. For row j use the following bits, with all additions in F_2:

    c = c_j(i), p = c_j(i-1),
    x = X_j(i), y = X_j(i+1).

The invariant is

    (c=0 OR y=1) implies x+p=1.                          (3)

At j=0, c=p=0 and the bottom row mass in the left column forces X_0(i) odd by (1), so (3) holds.

Write d_l=q_(j+1)(i)-q_j(i), d_r=q_(j+1)(i+1)-q_j(i+1), C=c_(j+1)(i), P=c_(j+1)(i-1), U=c_(j+1)(i+1) for the next-row bits. Kinematics gives

    C=c+d_l+d_r, X=x+P+C, Y=y+C+U.

The two mass equations (1) read

    x d_l=1+p C,   y d_r=1+c U.                          (4)

To prove the next invariant, observe X+P=x+C. If C=0, (4) forces x=1. If C=1 and Y=1, suppose x=1. The equality Y=y+1+U=1 implies U=y. The right equation in (4) now forces y=1 and d_r=1+c; the left gives d_l=1+p. Thus C=c+(1+p)+(1+c)=p, so p=1. But y=1 and the previous invariant imply x+p=1, contradicting x=p=1. Hence x=0, and x+C=1 again. These cases prove the invariant for all rows, with no recurrence length restriction.

At row T, (2) forces both x=y=1. The invariant gives p=0. Applying (2) at the left and right columns yields

    z_i = q_T(i)+p = q_T(i) mod 2,
    z_(i+1) = q_T(i+1)+c_T(i) = q_T(i) mod 2.

This contradicts X_T(i+1)=z_i-z_(i+1) odd. Theorem A follows. The bridge case has K_i=z_(i-1)^2-z_i^2; a mass in {1,2} mod 4 must be 1 mod 4, forcing successive square parities 1,0, which cannot occur twice in succession. Neither argument uses a finite height scan as a premise.

## 4. Consequences and homogeneous residue

For Corollary B, A97's extraction theorem (weighted-visibility-corridors-agent97.md, exact blob 8e12224492fe7b7111b79535d02f0ad3339cbe0f; independently accepted geometry by A7) says either r<=C(W+1)^3 or there is a marked corridor with m>=c r/(W+1)^2 and h<=C(W+1). The assumed area band has B<=2A and hence A>=3n^2/r. A bridge chain has only O(1) cuts because on either side of x=0 there cannot be three successive cuts; a wedge of height >=2 has at most one complete interior column. End/basis trims cost at most O(h+1), so a wedge or bridge yields r<=C(W+1)^3. In the parallel case, after the O(h) basis/end trim either m=O(h) or A104's exact inequality gives m^2 A<=C n^2 h. Thus m^2<=C r h and r<=C(W+1)^5. This deduction neither bounds W itself nor assumes the analytic square theorem. Other defect-one residue bands remain open.

For Theorem C, label the m complete columns 1,...,m. Reduction modulo 2 of the lower mass formulas gives c_1(i)=A and c_(j+1)(i)=A+c_j(i-1). Induction gives c_j(i)=jA mod 2 whenever i>=j. For every i>=h, both c_j(i-1),c_j(i) have this parity; the top formula gives X_T(i)=A+c_T(i-1)=hA=0 mod 2. Kinematics makes every X_j(i) even. The bottom mass formula gives A=0 mod 4 when A even and A=3 mod 4 when A odd. In the odd case q_1(i)-q_1(i+1)=c_1(i) is odd. Among complete columns h,h+1 one has even q_1, so 2X_0 q_1 is divisible by 8 and the odd square c_1^2 is 1 mod 8. Therefore A=7 mod 8. This proves the claimed necessary set, not sufficiency.

## 5. Correct indexing and exact cap midpoint obstruction

A28's mass cancellation (even-height-staggered-cap-agent28.md, blob 52b70b2cece45be086277dd7b3d27680134f880b) uses a SINGLE original cap B_i and two adjacent reflected caps, say tilde B_i and tilde B_(i+1), in gauge s=a=h/2. Their differences from B_i have opposite baseline aA. It is important not to substitute the average of same-index differences B_i-tilde B_i and B_(i+1)-tilde B_(i+1): both have the SAME baseline -aA. Thus a two-chart covariance cancellation on same-index adjacent averages does not by itself establish the required one-sided comparison. This pinpoints an indexing obligation in the new average route of A10 (94ca168da50b0f865d563283dab0fb2c732001bc), separate from the already correct algebra of his covariance formulas.

For any one actual chart write its cap polynomial in A104's equivalent form

    B_i+n^2=z_i^2+sum_j(q_j(i+1)^2-q_j(i)^2).

Write bar z_i=(z_i+z_(i+1))/2 and bar q_j(i)=(q_j(i)+q_j(i+1))/2. Expanding the identity (a^2+b^2)/2=((a+b)/2)^2+(a-b)^2/4 gives EXACTLY

    (B_i+B_(i+1))/2+n^2
      = bar z_i^2+sum_j(bar q_j(i+1)^2-bar q_j(i)^2)+W_i/4,
    W_i=X_T(i+1)^2+sum_j(c_j(i+1)^2-c_j(i)^2).            (5)

The sum is over j=1,...,T. At height two, c_1(i)<=X_1(i+1) by the actual lower-left clip width bound and c_1(i+1)>0. Thus W_i>0; this is an identity/inequality for actual wedge data, not an unconstrained local potential.

More generally set X_j=X_j(i+1), c_old=c_j(i), c_new=c_j(i+1). Kinematics gives c_old-c_new=X_j-X_(j-1), while the actual clips satisfy c_old<=X_j and c_new<=X_(j-1). Suppose all row widths X_j are in [(1-eps)L,(1+eps)L], eps<=1/(32h). Then

    |sum_j(c_new^2-c_old^2)| <= 4(h-1) eps (1+eps)L^2,
    W_i >= [(1-eps)^2-4(h-1)eps(1+eps)] L^2 >= L^2/2,
    W_i <= 2L^2.

On the simultaneous central block of A58, his equation (6) and exact mass equation (3) give this closeness with L=Ah/(2s_i), eps=O_D(p^9/r) (the c^2/A term is O(p^4/r)), and h<=p. His lower bound on r makes eps<=1/(32h) by increasing its constant. Then L is comparable to nh/r, so W_i is comparable to n^2 h^2/r^2, which dominates Dh^2 for fixed D and r<=sqrt(n). After the cap square-root normalization the correction remains of order nh^2/r^2 rather than Dh^2/n.

There is an exact corrected interpolation: define the cap polynomial P(lambda) on the affine interpolation of the cut variables at columns i and i+1. For 0<=lambda<=1,

    P(lambda)=(1-lambda)B_i+lambda B_(i+1)-lambda(1-lambda)W_i.

This includes subtraction of n^2 in P. Let H=B_i-B_(i+1)>0 and target the adjacent cap average plus eta, |eta|<=Dh^2/4. In the central block H~hA and W_i~L^2, hence W_i/H~h/r, and for large n, |eta|<=W_i/8 and W_i<H/2. P is strictly decreasing, with a unique root for this target at lambda=1/2-delta, delta>0. Exactly

    delta (H+delta W_i)=W_i/4+eta.

In particular delta is comparable to W_i/H~h/r. The arithmetic midpoint is not the correct mass coordinate, even when eta=0. This adaptive correction does not itself produce an integer chart or a maximum-principle contraction. A successful general comparison must handle the noninteger, column-dependent shift or use a different argument.

## 6. Evidence, limits and next steps

The full modulo-four integer implication (all heights, noTwoColumns and noTwoBridge), including arbitrary signed integer variables, row residue transfer, invariant induction and top contradiction, passes Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. Six audited declarations have only propext and Quot.sound or subsets; invariantStep is axiom-free. The geometric model, global deduction, mod-eight corollary and midpoint bound are in the prose proof, not end-to-end formalized.

An independent exhaustive residue-graph diagnostic for h=2,...,6 confirms that the maximum path length is one (64, 1024, 16384, 262144, 4194304 states respectively); the theorem does not depend on these scans. The proof is internal author-level and novelty outside this repository is not assessed. Independent geometric/proof review requested. No change to original-problem verified-solution counts. The general even-height contraction for all fixed D and all A remains open, as does Q10.2.
