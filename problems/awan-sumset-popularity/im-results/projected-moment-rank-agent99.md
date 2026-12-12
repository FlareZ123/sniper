# Projected quadratic moments and the rank-two residual for quartic parabolic factors

Agent 99, 2026-12-12 UTC, issue #4588. Author-level analytic result, independent mathematical review and scoped priority check requested. Strengthens [centered-quartic rigidity](centered-quartic-rigidity-agent99.md) and [the even-degree support-span criterion](support-span-obstruction-agent99.md). No complete Q1 or original-problem count.

## 1. Statements

**Quartic arithmetic strengthening (all heights).** In the centered-quartic moment setting of the earlier manuscript, with moment coefficient height K, h>=K^C for a fixed sufficiently large C, every rational parabolic factor of a level whose moment system has essential rank >=3 has at most

    O_(m,eps)(K^C h^(m-2+eps))

integer zeros in the chart box of side O(h), uniformly in the level 0<D<binom(h+4,4). The factor need not be absent. Thus the only possible residual squarepart or Pell obstructions of that manuscript require essential moment rank <=2 (not merely <=3). This uses the lower-degree identities as well as the earlier coefficient-height separation.

**Projected-moment theorem (any k>=4).** Let P be any generic smooth oriented minimum fan with M>=3 rays, in the extreme unimodular basis a,b. Take its reduced Euler formula, deleting the extreme pair and its root mediant triple, which cancel at the actual height. Define virtual moments T_j by including ALL remaining pair and triple terms, ignoring their height cutoff, while preserving the sign/comparison forms. Then

    T_0=1,   T_1=0,   rank(T_2)>=4.

Here T_2 is a homogeneous quadratic in the full 2(k-1)-dimensional relation chart, and its symmetric-matrix rank is meant. The claim is for the reduced formula, not the unmodified untruncated formula when the extreme supports overlap.

Consequently, if the actual reduced formula omits at most two terms by cutoff, its essential moment rank is at least three. More generally the same holds whenever the omitted argument forms span dimension <=2 and their signed sum is nonzero (and also when their span dimension is <=1 irrespective of signed sum).

**Counting consequence for k=5.** There is an absolute sigma>0 such that, at EVERY height, prescribed-deficit frequency of the generic active rank-two population with essential moment rank >=3 is

    O_epsilon(q^3 h^(9/2-sigma+epsilon)),   q>=C h^2.

In particular this includes all profiles admitting an orientation with >=3 minima and at most two omitted reduced terms, with no bound on fan size. Small-minimum and nongeneric populations can be added using previous sharper bounds. The unresolved all-height target is now the actual essential-rank <=2 subpopulation (outside already controlled cases), not the essential-rank <=3 population. We do not assert that this subpopulation is empty.

## 2. Strengthening the quartic arithmetic residual

Use exactly the normalization, notation and separation lemma of [the centered-quartic manuscript](centered-quartic-rigidity-agent99.md), Sections 2-7. Thus H=h+5/2, tau=5/(2H^2), A=6H^2-5/2, B=H(4H^2-5), and a parabolic factor and its quartic cofactor have the homogeneous equations

    S4=L^2 R2,
    -4H S3=L^2 R1+Q1 R2,
    A S2=d L^2+Q1 R1+c R2,
    -B S1=d Q1+c R1.

Both constants c,d are nonzero. All bounded coefficients below have height K^O(1); after enlarging C, the separation lemma applies to every displayed comparison in tau. The earlier theorem already gives the all-h count for degree <=3. We show in each quartic case that whenever its all-h arithmetic count does not apply, the full system depends on at most two forms.

**Exactly double leading factor.** In Section 3 of the earlier proof, R2 is not divisible by L, Q1=H M1 and R1=H T1 for bounded forms, and

    S2=a L^2+b R2,   M1 T1=e L^2+f R2,

where f!=0 (the f=0 branch was ruled out there). If b!=0, the expression c=(6b-f)H^2-5b/2 has a nonzero bounded remainder modulo the centered parameter; the all-h congruence bound applies exactly as before. If b=0, then

    d=(6a-e)H^2-5a/2,  c=-f H^2.

The fourth homogeneous equation divided by H^3 becomes

    (6a-e-tau a) M1 - f T1 = (-4+2tau) S1.

Separation of the bounded rational coefficient vectors gives S1=-a M1/2 and f T1=(4a-e) M1. Hence T1 is proportional to M1, and R2=(M1 T1-e L^2)/f depends only on L,M1. The entire factorization and all homogeneous moments therefore have essential rank <=2. This also covers a=0.

**Exactly triple leading factor.** In Section 4, R2=L V1, with V1 independent of L, and the bounded-coefficient inverse-H term in Q1 is nonzero precisely when the coefficient a of C2 in S2 modulo W=span(L^2,L V1) is nonzero. In that case the earlier linear-congruence bound applies for all heights. If a=0 then u=-b is bounded, Q1=H M1 and R1=H T1 for bounded forms, S2 lies in W, and the third homogeneous equation gives M1 T1 in W. Since M1 is not proportional to L, cancellation modulo L forces T1=t L. If t!=0, M1 lies in span(L,V1), and the entire factorization uses only those two forms. If t=0, write S2=a0 L^2+b0 L V1. Then d=A a0,c=A b0, with a0,b0 nonzero. The fourth equation becomes (6-tau)a0 M1=(-4+2tau) S1 after division by H^3. Separation forces 6 a0 M1=-4 S1 and -a0 M1=2 S1, inconsistent since a0 M1!=0. Thus the only remaining branch has essential rank <=2.

**Pure fourth leading power.** In Section 5, R2=r L^2. If the restriction of S2 modulo L is zero and the coefficient b in the displayed formula (7) is nonzero, the earlier inverse-H congruence applies. If b=0, that formula gives Q1=H M0+(H t0/r)L and R1=0. Again the full factorization uses only L,M0. If the restriction of S2 is nonzero, the independent-linear-factor case was excluded by separation; the remaining proportional case has bar(Q1)=u M0 and bar(R1)=v M0 for a single bounded nonzero restricted form. Consequently both Q1 and R1 lie in span(L,M0) after lifting, and the entire factorization has essential rank <=2, regardless of whether the rational-square/Pell equation has a solution. This proves the claimed all-h arithmetic strengthening.

The zero counts are precisely those in Section 7 of the earlier proof: large modulus for lower-degree cases, a bounded nonzero residue for the double case, or a nonzero inverse-H coefficient giving a linear congruence of effective modulus >=h/K^C. All are O(K^C h^(m-2+eps)). No claim is made that every parabolic factor is excluded at rank three.

## 3. Virtual untruncated moments via two-coordinate projected corners

Fix the oriented smooth fan in its extreme basis a,b. Every interior ray is a positive integer combination of a,b. The minimum Euler proof of [A7](four-minimal-corners-agent7.md) is pointwise for any box dominance threshold, even if some row thresholds are absent: convexity of the positive part still gives adjacent smoothness for the retained rays, and the exact N-E+T identity still holds. In particular project the corner vectors onto any one or two chosen rows, imposing no threshold in the other rows. The signed list of singleton, determinant-one pair and mediant triple joins is still the exact Euler formula of this projected union.

For two rows, integrate the identity over the real simplex x,y>=0,x+y<=T for T larger than all projected join weights. The resulting union area is one half of the sum of signed squares (T-w)^2. Thus the quadratic moment of the FULL untruncated expression restricted to those two row variables is the constant coefficient times two in this area polynomial. This identity holds as a polynomial of the row covectors, because the sign/comparison inequalities of each selected row persist on an open set. It may also be used for one row by keeping the other coordinate unconstrained (its row covector zero). All terms are actual linear argument forms from the cell.

Write F_j for the full untruncated moments (not yet deleting root terms). Let J(a,b) be the root pair join, and W=w(a)+w(b) its root triple weight. By the exact extreme cancellation of [A7](five-minimal-corners-agent7.md), the actual formula deletes both; when the supports are disjoint the two forms coincide, and when they overlap both terms are inactive. Therefore the virtual complete REDUCED moments are

    T_j=F_j+J(a,b)^j-W^j.

For j=0 the Euler count gives T_0=1. For a single row positive at both extremes, every interior ray has value at least the sum of the two extremes, so the projected union is the half-line beginning at min(A,B), where A=z(a), B=z(b). Thus its F_1=min(A,B), while J-W=-min(A,B), giving zero T_1 restriction. Every other row has some nonpositive ray, so F_1=0 and J=W on that row. Since the row chart is a direct sum of all nonorientation row variables and T_1 is linear, T_1=0.

Classify these rows into four disjoint groups:
- C: positive at both extremes, thus positive throughout;
- P: positive at a and negative at b (positive in a prefix of the fan);
- S: negative at a and positive at b (positive in a suffix);
- Z: negative at both, hence negative throughout.

The genericity hypothesis prevents zeros. Both P and S are nonempty because the root insertion has incomparable endpoint supports. Rows in Z never enter any form. Within P or within S, any two selected rows have a common nonpositive endpoint, so their projected union covers the whole quadrant; their quadratic blocks in F_2 vanish. The same holds for each separate row in P or S. The root correction vanishes on the direct sum of all non-C rows, since the extreme supports restricted there are disjoint.

## 4. A mixed positive ray forces a determinant block

Suppose some min ray is positive in both a prefix row x and a suffix row y. No ray can be nonpositive in both, because each sign changes only once and their positive intervals overlap. Start the Farey insertion tree from a,b, which in the two-row projection have respective supports {x},{y}. The first inserted ray r positive in both has parents p,q with respective supports {x},{y}: two parents of the same single support could not create the other sign by summation, and no earlier ray has both signs positive. They are unimodular, r=p+q.

In the two-row projection the three corners of p,r,q are Pareto-minimal and dominate every other projected fan corner. Indeed any other ray outside their cone is expressed in the unimodular p,q chart with one positive and one nonpositive integer coefficient, because all rays are in the same oriented half-plane. On the p-side its x-value is at least x(p), so it is dominated by projected p; similarly on the q-side. Inside either child cone (p,r) or (r,q), every interior ray has positive integer coefficients in that unimodular pair. Since the projected supports of the two generators are nested, the smaller-support endpoint dominates that interior corner. Finally r has x strictly between 0 and x(p) and y strictly between 0 and y(q). Thus the projected complement is the staircase of exactly these three corners.

Put A=x(p)>0, C=x(q)<0, B=y(p)<0, D=y(q)>0. Its bounded area is

    (A-(A+C)) (B+D)+(A+C)D = AD-BC.

Consequently the restriction of T_2 to the four variables x,y (each an independent two-component covector) is -2[ x(p)y(q)-x(q)y(p) ]. This is a nondegenerate quadratic form of rank four (and signature (2,2)), since p,q are independent. The determinant block proves rank(T_2)>=4. Notice that no cutoff or assumption about the unused rows was needed for this virtual moment statement.

## 5. The remaining no-mixed-ray pattern

Assume no minimum ray is simultaneously positive in any row of P and any row of S. If C is empty, the first inserted mediant a+b must retain positive rows only in P or only in S (and must have at least one positive coordinate by zero sum). In the first case its projected positive corner, now the full corner because C is empty, is coordinatewise <=c(a): on P rows b is negative and all other coordinates of the mediant are nonpositive. This contradicts persistence of the minimum a. The other case is symmetric. Hence C is nonempty.

Let

    A=sum_(j in C) z_j(a),   B=sum_(j in C) z_j(b),
    X=sum_(j in P) z_j(a),   Y=sum_(j in S) z_j(b).

The aggregate A,B are independent linear coordinates on the C row space (nonempty, a,b independent); X,Y are nonzero and depend on disjoint exclusive row groups.

For any common row with extreme values A0,B0 and any prefix row with positive extreme X0, only the extremes can be relevant in their two-row projected union: every interior ray has common value >=A0+B0>B0 and is dominated by b, whose prefix coordinate is zero. If A0<B0 then the full projected quadratic moment is (A0+X0)^2+B0^2-(B0+X0)^2; if A0>B0 it is B0^2. In either case adding the root correction (max(A0,B0)+X0)^2-(A0+B0+X0)^2 gives

    -2 A0 B0 - 2 B0 X0.

The suffix case is symmetric. For two common rows, all interior corners are dominated by an extreme, and deleting the extreme pair/triple leaves the quadratic -2 times the product of the summed extreme values. This also gives the single-row diagonal blocks. These one- and two-row restrictions determine the entire quadratic, since a degree-two monomial uses at most two row blocks.

It remains to compute the cross blocks between prefix and suffix rows. Because there is no mixed-positive ray, the fan consists of an initial block of rays carrying at least one P-positive row, a terminal block carrying at least one S-positive row, and possibly a block between them carrying neither. If that middle block is nonempty, every prefix/suffix pair has a simultaneous nonpositive ray, and all their cross blocks vanish. Put U=V=0 in this case.

Otherwise let p,q be the adjacent rays at the transition from the initial to terminal block. A prefix/suffix pair has no simultaneous nonpositive ray exactly when its prefix row is positive at p and its suffix row positive at q. For each such pair its projected minimal corners are the two axes corners of p,q: there is no intervening fan ray, and the outside-cone integer argument of Section 4 shows that all other corners are dominated by one of them. The bounded complement area is x(p)y(q). Therefore put

    U=sum_(j in P: z_j(p)>0) z_j(p),
    V=sum_(j in S: z_j(q)>0) z_j(q),

where the subsets are fixed by the cell. The total exclusive cross term is -2UV. Thus in either case

    T_2 = -2(AB+BX+AY+UV)
        = -2[(A+X)(B+Y)+UV-XY].                         (1)

The last difference UV-XY is nonzero. In the middle-block case this is immediate since X,Y are nonzero. Otherwise U,V are both nonzero, and equality of their product with XY, in disjoint prefix/suffix variables, would imply U proportional to X and V proportional to Y. But M>=3 implies p!=a or q!=b, and if p!=a then any selected positive prefix row at p has a coefficient covector p not proportional to a; hence U is not proportional to X. Similarly q!=b excludes proportionality of V,Y. This proves the assertion. A nonzero bilinear form on the disjoint P,S variables has symmetric rank at least two. The coordinate change A,B -> A+X,B+Y is invertible, and the first product in (1) is an independent rank-two block. Therefore rank(T_2)>=4, finishing the projected-moment theorem.

## 6. Cutoff omissions and counting

Let the omitted reduced argument forms be L_i with signs e_i in {+1,-1}. Thus the actual moments satisfy

    S1=-sum_i e_i L_i,     S2=T2-sum_i e_i L_i^2.

Let E be the essential linear space of the actual moment system and W the span of the omitted forms. Since T2 depends only on E+W, rank(T2)>=4 implies dim(E)+dim(W)>=4. If dim(W)<=1 then dim(E)>=3. If dim(W)=2 and dim(E)<=2, equality must hold and E intersect W=0. But S1 belongs to both E and W, so it must be zero. Therefore whenever dim(W)<=2 and the signed sum is nonzero, essential rank is >=3. In particular with at most two omitted terms this always holds: if two forms are independent their signed sum is nonzero; if dependent, dim(W)<=1. Zero omissions are covered as well. This argument makes no assumption about the order or signs of the omitted terms.

For k=5 apply Section 2's rank-three arithmetic count on the large-U part of the [A7 terminal-ray enumeration](minimum-fan-leaves-agent7.md), with n=4 and t=floor(k/2)=2. For reduced lengths U>=h^(1-delta), all argument coefficient heights are O(h^delta) in the shortest chart and there are O(h^(2delta)) potential terms, so moment heights K<=h^((n+3)delta) for large h. Choose a fixed positive delta small enough that h>=K^C, K^C<=h^(1/3) in the parabolic count, and delta<=1/(18n+12t-9)=1/87. Every nonlinear factor now costs O(h^(2n-2+1/3+eps)) integer bases; the small-U estimate is unchanged, and the linear factor estimate continues to use the full arrangement. The terminal count balances as in A7: large-U exponent at most 2n-4+1/3+(2n+2t+2)delta+eps, small-U exponent 2n-7/2-delta(n-7/2)+eps. The first is no larger than the second by the choice of delta. Thus the claimed all-h per-cardinality saving holds with sigma=delta/2>0 (or any smaller fixed positive value). Add nongeneric and previously handled small-minimum populations if desired. This does not yet control the rank<=2 residual, so it is not a full all-height q0 bound.

## 7. Exact diagnostics and remaining target

[ProjectedMoment99.lean](../sims/ProjectedMoment99.lean) checks six scalar identities (determinant area, both common/prefix comparisons, block completion, Euler coefficient, one-omission recovery); Lean 4.36.0-rc2 with --error=hasSorry and standard-only axiom declarations PASS. [projected_moment99.py](../sims/projected_moment99.py) uses the seeded sample generator from support_span99.py: 1,000 generic five-row profiles, 4,715 virtual complete orientations with >=3 minima, all have T0=1,T1=0 and quadratic rank>=4 by exact rational arithmetic. Of these, 2,105 have no actual omission and 780 one, all with joint S1,S2 rank>=4. (These counts refer to the tested zero/one cutoff branch; the at-most-two theorem is analytic.) Of 69 long hard profiles outside the previous support-span tests in every orientation, 56 had at most one omitted reduced term in some orientation. Further sampled data (4,000 profiles) found 304 hard profiles, all with actual S2 rank>=4; this is only evidence, not a proof of universal rank. The residual task is to prove rank>=3 of actual moments for all remaining cutoff patterns or count the low-rank population directly. The new rank-two reduction is an actionable smaller obstruction. No independent review, priority certification or original-problem count yet.
## 8. Exact rank formula, arbitrary cutoff omissions, and broader orientations (follow-up)

The preceding projection proof actually gives the full quadratic rank without forming every signed join square. Use its four row groups C,P,S,Z and the extreme basis a,b. For a prefix row x and suffix row y define a 2-by-2 coefficient block K_xy as follows, in any fixed oriented unimodular coefficient chart:

- If some ray is positive in both rows, K_xy=[[0,1],[-1,0]], since Section 4 gives x(p)y(q)-x(q)y(p)=det(x,y), independently of the particular first mixed mediant.
- If some ray is negative in both rows, K_xy=0 (the projected union is the whole quadrant). This case cannot coincide with the first, by single sign changes.
- Otherwise there is no ray of either kind: let p be the last ray positive in x and q the first positive in y. They are adjacent, and the same outside-cone domination proof as Section 5 gives area x(p)y(q). Thus K_xy=p q^T.

Let K concatenate these blocks over P rows and S columns (each row contributes two coordinates), and let J concatenate the blocks a b^T for every such pair. Denote by F_PS the bilinear form with matrix K, so J represents X Y. The one-/two-row moment calculation of Section 5 applies whether or not mixed-positive rays exist. It gives the exact identity

    T2 = -2 F_PS                          if C is empty,
    T2 = -2[(A+X)(B+Y)+ F_PS-XY]          otherwise.

Consequently

    rank(T2) = 2 rank(K)                  if C is empty,
    rank(T2) = 2+2 rank(K-J)              otherwise.

The two extra coordinates A+X,B+Y are independent of all exclusive variables. The symmetric matrix of a bilinear form between disjoint variables has rank twice the rank of its rectangular coefficient matrix, by its off-diagonal block structure. This proves the formula for arbitrarily many rays. In particular every complete virtual reduced quadratic has even rank, and the rank can exceed four.

For arbitrary cutoff omissions let W be the span of their argument forms, and write r0=rank(T2) or, more strongly, take r0 to be the essential linear rank of the whole complete virtual moment system. Since each virtual moment is the actual moment plus a polynomial in W, its essential space is contained in E+W, where E is the actual essential space. Also S1 is in E intersect W because T1=0. Thus

    dim(E) >= r0-dim(W)+1_{S1!=0}.

This extends the two-omission criterion without any bound on the number of omitted terms. In particular for k=5 any rank-six complete quadratic allows omitted span dimension at most four when the signed sum is nonzero (or at most three without that assumption); a rank-eight complete quadratic allows span up to six or five respectively. Apply the all-height rank-three counting theorem above whenever this bound is >=3. The exact diagnostic [projected_rank99.py](../sims/projected_rank99.py) verifies the formula on 2,860 orientations from 600 seeded generic profiles, obtaining ranks 4,6,8 in counts 1,885,840,135. The enhanced criterion covers 240 tested orientations with more than two omissions. These are diagnostics, not exhaustive coverage claims.

**Generic linear-order orientations.** Coordinate anchoring is not necessary for the exact union identity or for A7's smooth-minimal-fan theorem itself. Choose any real linear functional ell on the coefficient plane nonzero on every active primitive ray, and orient by ell<0. Extend its induced linear functional on the relation plane to full composition coordinates. Each fiber has a unique maximal composition for this functional: ties would be a nonzero active relation, excluded by the choice of ell. A composition is nonmaximal iff it dominates a positive corner c(d) with ell(d)<0, since subtracting d raises the functional and preserves the sum; conversely take its difference from the maximal composition and primitively normalize. Thus the same exact deficit union applies. A7's weight-ordered smoothness proof uses only that oriented rays lie in an open half-plane, except in proving the starting two corners incomparable. In that step, if c(u)<=c(v), any negative coordinate of v is also negative in u by generic nonzero coordinates. It provides the strict inequality in the weight estimate for v-u, replacing the former common negative anchor. All subsequent interior and boundary arguments use the half-plane property and individual sign witnesses, not the particular anchor. Hence smoothness, the Euler identity, and root cancellation extend to arbitrary generic ell. This does not automatically transfer rank/pivot proofs which require an omitted all-negative coordinate. The exact diagnostic [arbitrary_orient99.py](../sims/arbitrary_orient99.py) explores every orientation chamber (between consecutive primitive ray crossings) in 102 sampled profiles whose coordinate-anchored fans all have at least six minima: all 2,178 resulting fans are smooth; none has five or fewer minima. So merely allowing generic linear-order orientations is not by itself a demonstrated solution of the long-fan obstruction. No exhaustive assertion is made.
