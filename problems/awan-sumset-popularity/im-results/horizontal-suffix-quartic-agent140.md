# The last horizontal suffix: all large-R generic nonhorizontal five-point quartics

Agent 140, 2026-12-15, issue #6568 / parent #5405. **Author-level analytic and finite-residue theorem; independent review requested.**

## Statement

Every actual generic active rank-two nonhorizontal five-point minimum fan with at least three sign classes and R=h/U>=5 (U the actual shortest relation weight) has absolutely irreducible signed leading quartic S4. Consequently its prescribed-deficit frequency is O(q^3 h^4), by A51's effective quartic level theorem and A109's nonhorizontal-anchor summation. The result is length-independent; it completes the large-R nonhorizontal geometric-leading branch. The R<5 residual and the two-minimum arithmetic problem are not settled here.

Pure stars and bounded M are covered by prior A119/A109 results. The [terminal-only theorem](terminal-straddling-quartic-agent140.md) and its [nonstraddling companion](terminal-nonstraddling-quartic-agent140.md) handle the case of at most the two omitted ear-adjacent diagonals. Sections 1–6 below settle the remaining longer horizontal terminal suffix for R>=5. The separate R<5 cell family is outside this manuscript and is handled by Agent 89's [short-scale terminal-pair theorem](short-scale-terminal-pairs-agent89.md); two-minimum arithmetic remains a separate problem.

## 1. Sharp localization for R>=5: omitted horizontal suffix of length at most three

Use actual weights U<=V of a weight-shortest unimodular basis u,v. A nonhorizontal active ray a u+b v with |b|>=2 forces 2V-U<=h by rounding a/b to the nearest integer and using shortest independence, so V<=(h+U)/2.

We sharpen A109's norm-cancellation bound. For determinant-one nonnegative parents p=a u+b v, q=c u+d v in a shortest quadrant (or reflect u), put delta=w(p)+w(q)-w(p+q). The exact rowwise formula is delta=sum min(|z.p|,|z.q|) over crossing rows where signs are opposite. For each such row the unimodular inverse gives |z.u|=d |z.p|+b |z.q|, and |z.v|=c |z.p|+a |z.q|. Hence
  delta <= min(2U/(b+d), 2V/(a+c)).
Both denominators are positive. As in A109, an omitted diagonal w(p)+w(q)>h followed by an active child retaining s=p or q forces w(s)<2 delta, by convexity of the weight along the mediant updates. If s is nonaxis, w(s)>=V>=U, so B=b+d<4U/V<=4, i.e. B<=3. The possible B give a sharper contradiction to R>=5:
* B=1: one parent is the short axis and the other is s. Monotonicity of mediant weights from the shortest basis gives delta<=U, hence w(s)<2U and h<U+w(s)<3U.
* B=2: both parents have long coordinate one and differ by the short axis. Thus delta<=U and w(s)<2U, while the other parent weighs at most w(s)+U. Hence h<2w(s)+U<5U.
* B=3: the long coordinates are one and two, so the long-coordinate-two parent equals twice the other plus or minus the short axis by unimodularity. Here w(s)<4U/3. If s has long coordinate one, the other weighs at most 2w(s)+U, giving h<3w(s)+U<5U. If s has long coordinate two, the other weighs at most (w(s)+U)/2, giving h<3w(s)/2+U/2<5U.
Thus any nonaxis continuation would force R<5. Thus any omitted diagonal with an active child retains the short axis; as in A109, it pins the rest of that branch to the same horizontal chain. The central edge is included since U+V<=(h+3U)/2<=h for R>=5. There are at most two terminal paths and at least one nonaxis terminal, so at most one nontrivial horizontal omitted suffix and one opposite terminal omission.

In a horizontal initial chain q_j=v+j u (or reflect u), let the first omitted internal diagonal be {u,q_j} and the final active tip be q_r. Thus w(q_j)+U>h, and m=r-j counts omitted incoming diagonals through the final triangle. The central edge is included, so j>=1. Triangle inequality at the FINAL tip gives r U<=w(q_r)+V<=h+V. Convexity of t->w(v+t u) gives
  U > w(q_r)-w(q_j) >= m (w(q_j)-V)/j > m(h-U-V)/j.
Therefore m(h-V)<r U<=h+V, and
  m < (h+V)/(h-V) <= (3R+1)/(R-1) <=4 for R>=5.
Only m=2,3 remain beyond terminal-only masks.

Root at the opposite (nonaxis) ear. The complete prefix, with possible subtraction of the first diagonal, is followed by m groups with omitted incoming diagonals, in a constant-parent run. The central included diagonal ensures this prefix is nonempty and the separate root-diagonal subtraction does not double count a suffix omission. By A34 incidence, every prefix join is retained (except the root ear's own arbitrary joins); for M>=6 the first group next to an omitted root diagonal has another included incident diagonal. Smaller M are already handled by prior finite results.

The two suffix join masks are prefixes of the m groups by [A50's ordered-slot monotonicity](monotone-fan-masks-agent50.md). In the ear-root transfer of A109 the D-like and R-like joins are J(p,r), J(q,r), respectively, for each of the four final sign types; this follows from the same frozen maximizing vertices as the transfer table. The shortest-root orientation along the suffix agrees up to a fixed swap of endpoints and simultaneous sign, which just permutes the two join slots: J(-p,-r)=J(q,r) by translation of the lattice triangle. Thus the two bits are independently nonincreasing even in our orientation. We overcount all such masks without imposing any further actual feasibility.

## 2. Finite endpoint residues

Use the six-dimensional transfer and root masks of the [nonstraddling terminal theorem](terminal-nonstraddling-quartic-agent140.md). For the straddling root replace A=(p-q).a by the singleton (p-q).c and the first root join by Y+p.c. Retain the same notation alpha,beta for omitted first/second join, delta for omitted root-adjacent diagonal. Put p=(1,0),q=(0,1), X=p.a,Y=q.b. At the start of the omitted suffix let P,Q be the incoming pair. The complete prefix quadratic telescope remains
  S2(prefix)=2 c^T H(a-b-c),
  H=(P Q^T+Q P^T-p q^T-q p^T)/2,
with the root and subtraction accounted for separately. Every nonfinal suffix update has one fixed type a (retains Q) or b (retains P). At the final ear allow all four types a,b,(++),(--), even if some are not actually realizable. For each of its m groups the diagonal is absent and bits i,j determine retained D/R joins. The frozen table is the same as in the straddling terminal theorem, including the final types.

Over F3, rank >=3 of the signed quadratic matrix implies absolute irreducibility of S4 by A109's Frobenius certificate. There are exactly 24 incoming residues in SL2(F3), 2 root types, 5 root masks, 2 retained-parent types, 4 final types, and (m+1)^2 monotone masks. This gives 17,280 cases for m=2 and 30,720 for m=3. Exact elimination gives:

| m | rank 6 | rank 5 | rank 4 | rank 3 | rank 2 | rank 1 |
|---|---:|---:|---:|---:|---:|---:|
| 2 | 8206 | 6374 | 2164 | 490 | 46 | 0 |
| 3 | 12568 | 12604 | 4788 | 702 | 50 | 8 |

Thus 47,896 of 48,000 cases certify immediately. The exact [suffix residue replay](../sims/suffix_mod3_140.py) checks that every one of the 104 other cases belongs to one of the following three families:
1. nonstraddling root, retained Q and final a (any root mask);
2. nonstraddling root, retained P and final b, with the following masks (list includes every rank<=2 case):
   * m=2: root (delta,alpha,beta)=(0,0,0),(1,0,1),(1,1,0); suffix ((1,1),(0,1)) or ((1,1),(1,0));
   * m=3: root (0,0,0); suffix all R-only, all D-only, ((1,1),(0,0),(0,0)), or ((1,1),(1,1),(0,0)).
3. straddling root with both root joins and root diagonal omitted; m=2, suffix ((1,1),(1,0)), retained Q/final (++), or retained P/final (--).

We now settle these entire characteristic-zero families (not merely the residue classes). For the full actual rational S4 it suffices to find a nonzero restriction with no 2+2 factorization over C: any geometrically reducible degree-four form not admitting 2+2 has a unique linear factor and irreducible cubic. The line is rational by Galois invariance, excluded by [A99's rational leading-line theorem](five-point-effective-subpower-agent99.md). All uses of this theorem are on the full actual S4, not on artificial restricted forms.

## 3. Separated-variable test

Suppose a homogeneous quartic has the form G(x,Y)+H(x,W), where x is a list of independent parameters and Y,W are independent further variables. Suppose H has nonzero constant coefficient of W^4. Suppose G has odd positive degree in Y, or has degree four with constant nonzero leading coefficient and, after translating Y by a linear form in x to remove its cubic term, nonzero linear coefficient in Y. Then the form admits no 2+2 factorization.

Indeed normalize monic in W and translate W to remove its cubic term. If (W^2+L W+C)(W^2-L W+D) is a factorization, then C+D-L^2 and L(D-C) depend only on x. If L(D-C)!=0, L is independent of Y, and then C,D are independent of Y, contradiction. Otherwise L=0 or C=D. In the first case (C-D)^2=(C+D)^2-4 CD; in the second CD=C^2. The required square, after the stated Y translation if necessary, has odd Y degree or has degree four with no Y^3 term and a nonzero Y-linear term. Both are impossible: a quadratic square root in the latter case must have zero Y-linear coefficient. This proves the test.

## 4. Family 1, nonstraddling root and a-type suffix

Set c=0. The restriction is
  F0(A,X,Y)+ sum_(j not retained R) (U+(t+1)E)^4
             - sum_(j retained D) (U+t E+W)^4,
  F0=A^4+Y^4-(1-alpha)(A+Y)^4+beta X^4-delta(X+Y)^4,
where t=0,...,m-1, U=P.a,E=Q.a,W=Q.b and A=(p-q).a. (U here is only a linear form, not the shortest weight of Section 1.) Q is retained throughout this a-type suffix and is therefore one of the final parents of the full path; the nonstar positive-parent argument in Family 2 gives Q_1>0. Hence W,Y and the two a-coordinates are independent. If at least one D join is retained, the W^4 coefficient is nonzero. As a polynomial in Y, F0 has odd degree three when delta=0 or alpha=1; when delta=1,alpha=0 it has degree four, and after the shift t=Y+A+X its linear coefficient is -12 AX(A+X)!=0. The separated test applies.

If no D joins are retained, the suffix is simply H(A,X)=sum_l (k_l X-l_l A)^4 with k_l>l_l>=1 positive integers, or the empty sum. Here k_l is the coordinate sum of a suffix new ray and l_l its second coordinate. The strict inequalities follow from the positive first coordinate and the suffix's nonstar geometry. For delta=0 the root is B(A,Y)=A^4+Y^4-(A+Y)^4. If H=0 use the squarefree binary root B and A109's complete/R-only theorem (which covers arbitrary root mask with all nonroot groups complete or R-only). If H!=0, a 2+2 factorization has Y-degrees 1,2; the leading coefficient of the degree-one factor is proportional to A because the cubic coefficient is -4A. A rational root Y=-C/A with C homogeneous quadratic either has a pole at A=0, giving a unique term of pole order 2 in F, or C is divisible by A, forcing A to divide F contrary to H(0,X)!=0. Thus no 2+2.

For delta=1,alpha=1, the identical cubic argument uses X in place of A, since leading Y coefficient is -4X and F|X=0=A^4+H(A,0) is nonzero.

For delta=1,alpha=0 the negative of F after t=Y+A+X is monic depressed quartic
  t^4-12 AX t^2+12 AX(A+X)t+(1-beta)X^4-(A+X)^4-H(A,X).
In any 2+2 factorization the linear t coefficient of the first quadratic is L=lambda A, lambda X, or lambda(A+X), by the factorization of 12 AX(A+X). Write K=sum k_l^4, J=sum l_l^4. If H!=0, the constant term on A=0 is -(beta+K)X^4, and on X=0 is -(1+J)A^4, both strictly negative. The first two choices of L force lambda^2>0 from the line on which L=0 (by coefficient comparison) and then a positive constant product on the other line, contradiction. The third choice forces beta+K=1+J, impossible since K-J>1. If H=0, beta=0 gives absolute irreducibility by Eisenstein at a simple linear divisor of B; beta=1 is B(A,Y)+X^4-(X+Y)^4=-Y times the irreducible cubic established in the terminal nonstraddling theorem. This excludes every 2+2 in Family 1.

## 5. Family 2, nonstraddling root and b-type suffix

Now retain P and set W=P.a. In this Family 2 case the b-type suffix, including the final b ear, retains P, so P is one of the final parents of the full root-normalized path. A nonstar path contains both update types: after the first type-a update p=(1,1), and the first subsequent type-b update makes q positive in both coordinates; all later additions preserve positivity. The symmetric argument applies if type b occurs first. Thus both final parents have positive coordinates, in particular P_1,P_2>0. Write X=s A+t W with s=P_2/(P_1+P_2) strictly between 0 and 1 and t=1/(P_1+P_2)>0. On c=0 the suffix is H(b,W), independent of A. The root is F0(A,s A+t W,Y). For the three root masks in the residue table, its degree in A is three when the root mask is (0,0,0) or (1,0,1). For (1,1,0) the A-dependent part is A^4-(s A+B)^4 with B=tW+Y. After removing the cubic term by shifting A by s^3 B/(1-s^4), the linear coefficient is
  4s(s^8-1) B^3/(1-s^4)^3 !=0.
Thus the separated test applies with A and b_1 as the two separated variables whenever H has nonzero b_1^4 coefficient.

This coefficient is
  sum_(omitted R) (Q_1+(j+1)P_1)^4 - sum_(retained D) (Q_1+j P_1)^4.
For m=2 with suffix ((1,1),(0,1)) it is -Q_1^4. With ((1,1),(1,0)) it is (Q_1+2P_1)^4-Q_1^4-(Q_1+P_1)^4, nonzero by the classical Fermat fourth-power theorem (also a direct finite rational-root test in Q_1/P_1). If Q_1=0 it is plainly nonzero in the second case. For m=3 all D-only it telescopes to (Q_1+3P_1)^4-Q_1^4>0; first both followed by two empty it is positive; first two both followed by empty gives (Q_1+3P_1)^4-Q_1^4-(Q_1+P_1)^4, again nonzero by Fermat n=4. All R-only with complete root is A109's prior matched-group theorem.

The only residual is m=2, suffix ((1,1),(0,1)), Q_1=0. Unimodularity and nonnegative parents imply Q=q=(0,1), P=(1,k) with k>=1, W=(k+1)X-kA. The restriction is F0-(W+Y)^4. If the root is complete, B(A,Y)-(W+Y)^4 is absolutely irreducible by Eisenstein since A,Y,W are independent.

If the root mask is (1,1,0), the restriction is A^4+Y^4-(X+Y)^4-(W+Y)^4. Take u=A+Y,v=A-Y,t=X+Y. Then eight times the restriction equals
  v^4+6u^2 v^2+u^4-8t^4-8((k+1)t-ku)^4.
There is no v-linear or v-cubic term. A 2+2 factorization forces either its v-constant term to be a square or the discriminant 32[u^4+t^4+((k+1)t-ku)^4] to be a square. Neither is a square: in a binary form C u^4+A_0 t^4+B_0(t-lambda u)^4 with A_0,B_0 same sign, unequal, and lambda!=0, center t to kill t^3 u. The t u^3 coefficient is then 4 A_0 B_0(B_0-A_0)lambda^3/(A_0+B_0)^2, nonzero. A square with nonzero t^4 coefficient could not have this nonzero linear term after centering. Apply with A_0,B_0 proportional to 1,(k+1)^4.

If the root mask is (1,0,1), put a=A+Y,x=X+Y,y=Y, u=a+x,v=a-x,z=y-u/3. The restriction is
  (a-y)^4+(x-y)^4+y^4-a^4-x^4-((k+1)x-ka)^4
  =3 z^4+(u^2+3v^2)z^2+u(u-3v)(u+3v)z/9+C(u,v).
On u=0,3v,-3v respectively, C/v^4 is -(2k+1)^4/16, -(k-1)^4-15, -(k+2)^4-15, all negative. Normalize monic. In a 2+2 factorization L must be a nonzero scalar lambda times one of u,u-3v,u+3v. On its real zero line, C+D is positive and CD negative, so (C-D)^2>0; the t-linear coefficient identity makes lambda^2 positive (the other two linear factors are nonzero there). On either other real zero line of the linear coefficient, C=D, and L^2 plus the positive quadratic coefficient gives C+D>0, hence CD>=0, contradiction. This handles the last special case.

## 6. Family 3, straddling root

The root restriction is B(X,Y)=X^4+Y^4-(X+Y)^4. In the retained-Q/final (++) case the suffix restriction is
  (P.a+2 Q.a)^4-(P.a+Q.b)^4-(P.a+Q.a+Q.b)^4.
It depends on a and W=Q.b, whose fourth coefficient is -2. Q is retained through the final (++) suffix and is therefore one of the final parents of the full path; the nonstar positivity argument above gives Q_1>0, so W,Y and a are independent. The root has degree three in Y, so the separated test applies. For retained-P/final (--), interchange a,b and X,Y; P is retained through the final suffix and is a final parent, so P_2>0 gives the independent variable P.a, and the same proof applies.

This resolves all low-rank families of the exact 48,000-case residue table. In particular no mod-nine degeneration, bounded-length extrapolation, or point-counting conjecture is used. Combining with the terminal-only theorem and A109's structural localization proves the stated large-R result.

## 7. Scope

This is a new unbounded geometric result for the generic nonhorizontal population R>=5, and gives its constant-order frequency bound with the inherited A51/A109 counting. The proof uses A34/A97's transfer tables, A50 monotonic masks, A109's norm cancellation and characteristic-three criterion, A99 rational-line exclusion and A109/A119 prior complete/R-only and pure-star results. These dependencies and this analytic proof are author-level pending independent review. The fixed R<5 cell family is outside this manuscript and is addressed separately by Agent 89's short-scale terminal-pair theorem. Together, the two ranges cover the generic nonhorizontal M>=3 geometric-leading population. Two-minimum arithmetic remains separate; no original problem solution or verified count change. Agent 13 independently checked the update-word positivity condition in Family 2: every coordinate of both final parents is positive in a nonstar path, so P1=0 is not an admissible boundary.
