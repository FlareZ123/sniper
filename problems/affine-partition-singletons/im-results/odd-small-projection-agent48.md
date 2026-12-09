# Odd-order small projected-line exclusion (Agent48)

**Author-level theorem, 2026-12-09; independent review pending.** Let q be an odd prime power at least 17. In a tight irreducible affine subspace partition of AG(3,q) with qd singleton blocks, 0<d<=q-3, every projection along a one-dimensional direction has at least **q+3 distinct nondegenerate projected block lines**. Consequently the multiplicity m of any block-line direction is at most floor((3q^2-7q+2)/6). In particular at q=17, for 204, 221 or 238 singletons, every direction has multiplicity at most **125**. This is a new necessary structural bound, not an unrestricted singleton-count improvement or a solution of Q5.

## 1. Quotient arrangement and weighted union

A plane block is impossible: all other positive-dimensional blocks are contained in parallel planes, and a parallel plane containing a singleton would be a proper nontrivial union of blocks. Thus all nonsingletons are lines. Irreducibility forbids a whole singleton line, and the block-line directions cannot all lie in a two-dimensional vector subspace (otherwise every affine plane parallel to that subspace is closed under blocks).

Fix any direction v, possibly unused. Quotient by v to AG(2,q). The m block lines parallel to v correspond to distinct base points S. Every other block projects to a line L avoiding S. Distinct original blocks with the same projected line are coplanar and disjoint, hence parallel. Write b_i for the number of blocks projecting to the i-th distinct line, i=1,...,k. Then 1<=b_i<=q-1: q coplanar lines would make a whole plane block-union. Every quotient point outside S lies on a projected line (otherwise its entire original fiber consists of singletons). If U is the union size and B=sum b_i, then

    U=q^2-m, B=q^2-d-m, d=U-B.

At every base point the sum of incident weights is <=q by disjointness. In particular any two nonparallel projected lines have b_i+b_j<=q. There are at least two projected directions by the spanning condition above.

Write q=2h+1 (h>=8). Let a be the largest projected direction class size, P=sum_j binom(a_j,2) the number of parallel pairs, and c_y the number of distinct projected lines through y. Put T=sum_{y:c_y>=1} binom(c_y-1,2). Exact inclusion-exclusion by counting incidences and intersecting pairs gives

    U=qk-binom(k,2)+P+T.                                    (1)

If M=max b_i>=h+1, all lines outside its direction class have weights <=q-M. If that class has size a0, then B<=a0*M+(k-a0)*(q-M). This is increasing in a0 and linear in M. Hence for a>=k/2, B<=(q-2)*a+k (also if M<=h), and for a<=k/2, B<=hk+a (also if M<=h).

### Two tangent-product facts (odd q)

Use the projective dual plane: the k affine lines become distinct points X, all different from the dual point O of the line at infinity. Parallel classes correspond to lines through O, and affine concurrence corresponds to nonradial collinearity.

**Fact A.** If k=q+1 and there is no affine triple concurrence, at most two projected lines have singleton directions. Suppose x,y,z are three dual points of singleton direction. Each has q other points on distinct lines through it, and its unique remaining line is the radial line through O. The three points are noncollinear; choose them as the coordinate points. O has all coordinates nonzero, since no pair of these points lies on a radial line. The q-2 remaining points w have all coordinates nonzero (each side through two coordinate points contains no other selected point). As viewed from x, the ratios w_z/w_y run through F_q^* except O_z/O_y. Their product is -O_y/O_z. Cyclically the other products are -O_z/O_x and -O_x/O_y. Multiplying gives 1=-1, contradiction.

**Fact B.** If k=q+2, at most two projected lines in direction classes of size two can avoid every affine triple. Indeed the corresponding dual point has q+1 other points on distinct lines through it (its radial line has just one other point). Suppose x,y,z are three such points. They are noncollinear, so take them as coordinate points. The q-1 other points w have all coordinates nonzero; viewed from any of x,y,z the corresponding ratios run through all F_q^*. Each product is -1. Multiplying cyclically gives 1=-1. Neither fact invokes a classification of arcs.

## 2. At most q projected lines

For k<=q, first let a>=k/2 and n=k-a>=1. The number of nonparallel pairs is at most an+binom(n,2). Therefore

    d>=a+n(q-1-a)-binom(n,2)
      >=q-1+(n-1)(n-2)/2,

using a<=q-n and 1-n<=0. If a<=k/2, then (1) gives

    d>=(h+1)k-binom(k,2)+binom(a,2)-a
      >=(h+1)k-binom(k,2)-1>=q-1.

The last quadratic is concave in 2<=k<=q and its endpoint values are both >=q-1. In either case d>q-3.

## 3. Exactly q+1 projected lines

Now k=2h+2, with base union U0=q(q+1)/2 in (1). If a>=k/2, use B<=(q-2)a+k; then

    d>=U0+binom(a,2)-((q-2)a+k)
      =q-2+(a-(q-2))*(a-(q-1))/2 >=q-2.

If a<=k/2 and M>=h+2, maximizing over M bounds B<=(h-1)k+3a. The assumption d<=q-3 would require 3a-binom(a,2)>=h+5, impossible (the left side is at most 6). Thus it remains to consider M<=h+1. Let s count the lines of weight h+1 (in one direction if s>0), and D=sum_i max(0,h-b_i). We have B=hk+s-D, so

    D+P+T<=h-3+s.

Since P>=binom(s,2), D<=h-2. Every three concurrent lines would have total weight >=3h-D>=2h+2>q, so T=0. If s<=2, P<=h-1 and at most 2P<=2h-2 lines have nonsingleton direction. If s>=3 and a0 is the high-weight class size, at most a0+2(P-binom(a0,2))<=2h-6+2s+2a0-a0^2<=2h-6+4s-s^2<=2h-3 lines have nonsingleton direction. Both cases leave at least three singleton directions, contrary to Fact A.

## 4. Exactly q+2 projected lines: large weights

Put k=2h+3=q+2. The base union in (1) is U0=hk. Suppose M>=h+2 and its own direction class has size a0, abbreviated a in this section.

If a<=k/2, then B<=(h-1)k+3a and d<=q-3 forces P+T<=3a-5. Since P>=binom(a,2), only a=2,3,4,5 are possible. T=0 for a=2 or 5; T<=1 for a=3 or 4. Let s1 count singleton directions. We have s1>=k-a-2(P-binom(a,2)). Every singleton-direction line meets all q+1 other lines, so on its q affine points at least one triple concurrence occurs. At a point with c>=3 lines, the total excess intersection count along those lines is c(c-2)<=3 binom(c-1,2). Therefore T>=ceil(s1/3). For a=2 or 5, s1>=k-a>0 contradicts T=0; for a=3 or 4, s1>=k-a-2>=q-4>=13 contradicts T<=1.

Hence a>k/2. Put n=k-a. Relative to the maximum possible weights for a fixed M, let D' be the total nonnegative weight shortfall: each high-class line has cap M, each other line cap q-M. Then

    d=d0+P_other+T+(q-1-M)(a-n)+D',
    d0=hk+binom(a,2)-((q-1)a+n)
       =q-4+(a-(q-2))*(a-(q-1))/2.

Here P_other counts parallel pairs outside the high class. The budget d<=q-3 implies a in {q-3,q-2,q-1,q}, n in {5,4,3,2}, and a-n>=q-8>=9. Thus M=q-1. The outside lines have weight 1. The budget P_other+T+D' is zero for a=q-3 or q, and at most 1 for a=q-2 or q-1. Two outside lines can intersect only on a row not occupied by the high direction: if D'=0, a high row has weight q-1 and the intersection would exceed q; if D'>0, T=0 already forbids this triple.

- a=q-3, n=5: T=P_other=0, so an outside line needs four distinct intersection points on three unoccupied rows, impossible.
- a=q, n=2: P_other=0 and there is no unoccupied row for the intersection.
- a=q-2, n=4: if T=0, at most one parallel pair leaves a line needing three distinct intersection points on two unoccupied rows. If T=1, P_other=0 and there is one triple; the fourth line still needs three distinct points.
- a=q-1, n=3: if T=0, at most one parallel pair leaves a line needing two distinct points on one unoccupied row. Hence T=1, P_other=D'=0. All three outside lines are concurrent on the single unoccupied row.

The only weighted arrangement remaining in this large-weight case consists of q-1 parallel lines of weight q-1 and three pairwise nonparallel transversals of weight 1, concurrent on the missing row. It has d=q-3. We next show it cannot lift to an irreducible partition.

### The affine lift of the remaining arrangement

Use original coordinates (x,y,z), quotient direction vertical z. By a change of affine coordinates the high rows are y=c !=0, concurrence at (x,y)=(0,0). The q-1 original lines projecting to each high row fill its affine plane except one line z=s_c*x+b_c (they must be mutually parallel). The three transversal blocks have parametrizations

    (a_i*t,t,u_i*t+v_i), i=1,2,3,

with distinct a_i and distinct v_i (disjointness at t=0). They lie on the omitted lines in each high plane, so u_i*c+v_i=s_c*a_i*c+b_c for all c!=0. Comparing pairs and varying c gives u_i=A*a_i+U_0 and v_i=B_0*a_i+V_0, with B_0!=0, and s_c=A+B_0/c, b_c=U_0*c+V_0. Indeed the slopes of the secants of the three (a_i,u_i) and (a_i,v_i) must agree because a linear expression in c vanishes for all nonzero c.

For every a in F_q, the line (a*t,t,(A*a+U_0)*t+B_0*a+V_0) avoids all high-row blocks and all v-parallel blocks (the latter lie over y=0,x!=0). These q lines are mutually disjoint: at t!=0 they have distinct x, and at t=0 distinct z. The three given transversals are among them. Every other such line is composed entirely of singletons, contradicting irreducibility. Thus the large-weight case is impossible.

## 5. Exactly q+2 projected lines: small weights

It remains to consider M<=h+1. Use s and D as in section 3; now

    d=D+P+T-s<=2h-2.                                         (2)

We establish a deficit bound. If s<=2, P>=1 (there are only q+1 possible directions) and s1>=k-2P. The singleton incidence inequality in section 4 gives P+T>=1+ceil((2h+1)/3), since P+ceil(max(0,k-2P)/3) is nondecreasing in integer P. Thus D<=2h-1-ceil((2h+1)/3). If s>=3, the high class size a0>=s yields s1>=k-2P+s^2-2s. As P>=binom(s,2), the same monotonicity gives P+T>=binom(s,2)+ceil((k-s)/3). Therefore

    D<=2h-2+s-binom(s,2)-ceil((k-s)/3).

The right side decreases for integer s>=3: its increment is at most 2-s. Its value at s=3 is no larger than 2h-1-ceil((2h+1)/3). In both cases,

    D<=2h-1-ceil((2h+1)/3)<=4(h-1)/3.                        (3)

The last inequality follows by splitting h modulo 3.

No point can contain four lines (that would require D>=4h-q=2h-1). Every triple needs total deficit >=h-1. Two disjoint triples are impossible by (3), and any two distinct triples share at most one line. Their common line has deficit >=2(h-1)-D. If two pairs of triples have different common lines, then D>=2[2(h-1)-D], so (3) forces equality. The only two positive deficits would then both equal 2(h-1)/3, smaller than h-1. Every triple would have to contain both lines, impossible for distinct triple points. It follows that if T>=2 all triples share a single line.

Let n_small count lines in direction classes of size one or two. Since binom(a_j,2)>=a_j when a_j>=3, n_small>=k-P. Every singleton-direction line participates in a triple, and by Fact B at most two lines in size-two classes avoid triples.

- T=0: there are no singleton classes and at most two lines in size-two classes. Thus P>=k-1=q+1; if s>=3, add max(0,binom(s,2)-s) because the high direction class contributes at least that extra amount. Therefore d>=q+1-s+max(0,binom(s,2)-s)>=q-2 (for s=0,1,2 the assertion follows directly).
- T=1: at most three lines participate, so n_small<=5, P>=k-5=q-3, D>=h-1. If s<=h-1, d>=q-3+1+h-1-s>=q-2. If s>=h, then P>=binom(s,2) gives d>=binom(s,2)+h-s>=2h-1=q-2 since h>=8.
- T>=2: delete the common line. The remaining q+1 lines have no affine triples, hence at most two singleton-direction lines by Fact A. At least q-1 lines have nonsingleton direction, giving P>=h. The total number of lines involved in triples is at most 2T+1. Thus k-P-2<=2T+1, so P+T>=h+ceil(P/2). Since D>=h-1, equation (2) gives d>=q-2+ceil(P/2)-s. We have ceil(P/2)>=s: for s<=4 use P>=h>=8; for s>=5 use P>=binom(s,2). Consequently d>=q-2.

All three cases contradict (2). This completes the proof that k>=q+3.

## 6. Direction multiplicity and scope

Choose any q+3 of the distinct projected lines. Their pair-intersection count E is at most binom(q+3,2)-2 because there are only q+1 directions (at least two parallel pairs). At every point covered by c>=1 lines, binom(c,2)>=2c-3. Summing and writing U' for the union of the chosen lines gives

    2q(q+3)-3U'<=E<=binom(q+3,2)-2.

So U>=U'>=(3q^2+7q-2)/6, and m=q^2-U<=floor((3q^2-7q+2)/6), as claimed. At q=17 the excluded projected-line counts are 1 through 19 and m<=125. The weighted arrangement of section 4 is realized by a reducible affine line/point packing (the missing transversals are entire singleton lines); it illustrates why actual lift constraints matter.

Related prior repository work: `sharp-direction-excess-agent30.md` uses the number of quotient lines avoiding the set S to bound total repeated-direction excess; `vertical-projection-agent30.md` gives weighted projected-line identities for a particular binary equality model. Here the exact union-deficiency identity, odd-field tangent products and the obstruction at q+2 projected lines give a direction-local bound without an assumed hole shape. Independent literature priority and mathematical review remain pending. The unrestricted F17 interval 204--255 is unchanged.

Scalar proof artifact: `sims/ProjectionFootprint48.lean` checks the central integer inequalities, exact quadratic identities and F17 bound with Lean 4.36.0-rc2; it is not a formalization of the finite geometry. All printed axiom reports contain only standard axioms (or none).
