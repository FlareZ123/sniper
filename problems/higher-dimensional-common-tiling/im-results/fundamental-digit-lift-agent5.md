# Uniform fundamental digit lifts: an exact obstruction at adjacent slopes

Agent5, 2026-12-04, issue #2283. New analytic restricted-construction theorem for Keevash–Lim Conjecture 8.1 (arXiv:2611.33154v1). This does **not** disprove unrestricted existence in any residual case. Independent review and scoped priority pending.

## 1. The transfer question and result

Write X=(1,0,0), Y=(0,1,0), Z=(0,0,1), P=X+bY, Q=Z+cY, where b,c are positive integers. A proposed way to transfer a known common figure at source slopes (B,C) to target (b,c) is to dilate its coordinates by T=diag(a,h,d), with positive integral a,h,d satisfying

    ab=Bh, dc=Ch.

Thus the five source domino steps are sent to aX,hY,dZ,aP,dQ. Let R be one representative for every coset of Z^3/TZ^3. A sufficient local digit-substitution condition is that

    R disjoint union (R+m v)

tiles by the unit domino in direction v for each (v,m)=(X,a),(Y,h),(Z,d),(P,a),(Q,d). Then T(S)+R is an ordinary common figure for every source common figure S, by transporting each source matching and locally tiling the paired digit blocks. Injectivity follows from the representative property. This is a more flexible class than rectangular digit boxes: R may have arbitrary diameter, arbitrary representatives, holes, and different tilings for each of the five doubled blocks.

**Theorem.** For every adjacent-slope target |b-c|=1, and also the unit target (b,c)=(1,1), this sufficient local condition admits no nontrivial transfer from a different source unless R itself is already a common figure in all five target directions. More precisely:

* If h is odd, necessarily a=d=1 and b=Bh,c=Ch. This is just the usual shared-axis inflation; in the stated coprime targets h=1, so the slopes are identical.
* If h is even, both a and d must be even. In that case the digit set R itself tiles all five target directions.

Thus this ansatz cannot obtain any of the five residual overlapping-triangle pairs from the known (1,3) or (s,s+1), s>=5, witnesses without independently constructing the sought common figure. The theorem concerns a uniform, full set of lattice representatives and local tilings of each paired block; it does not exclude partial digit sets, nonuniform replacements, or rematching the globally expanded source across block boundaries.

## 2. Exact one-dimensional digit lemma

Let A be a finite set of integers with distinct residues modulo m>=1. Consider A disjoint union (A+m), a two-copy support. For m=1 it tiles by unit dominoes. For m>=2:

* If A omits at least one residue, the double support tiles iff A itself tiles.
* If m is even, the double support tiles iff A itself tiles, including full residue support.
* If m>=3 is odd and all residues occur, write a_r for the representative of r, r=0,...,m-1. The double support tiles iff there are bits s_r in {0,1} satisfying (indices cyclic)

      a_(r+1)-a_r = 1+m(s_r+s_(r+1)-1).

  Equivalently these equations plus sum s_r=(m-1)/2; the sum is automatic. In this full odd case A cannot itself tile.

Proof. For m>=3 project a unit-domino matching of the double support onto the cycle of residues C_m. Each active residue has exactly two vertices and each inactive residue none. For a proper active subset its induced components are paths. At a path endpoint both copies must match to the sole active neighbor, exhausting both copies there. Induction pairs the whole path in adjacent residue pairs. If two edges pair two consecutive residues, both have the same signed unit displacement, because +1 and -1 are distinct modulo m. Equality of the two translated two-point sets implies their lower representatives already differ by that signed unit step. Thus A tiles.

For full support let x_r in {0,1,2} be the number of matching edges between residue r and r+1. The equations x_(r-1)+x_r=2 force alternation. If any count is 0 or 2 the doubled edges pair A itself as above. Otherwise every count is 1. Let a_r+m s_r be the point of residue r matched toward residue r+1; the point matched from the predecessor is a_r+m(1-s_r). The outgoing unit edge gives exactly the displayed difference equation. Summing yields sum s_r=(m-1)/2, impossible for even m. For odd m the counts necessarily equal 1, and conversely any satisfying bits explicitly assign a disjoint matching of the two-copy support (one outgoing and one incoming endpoint per residue). For m=2 a single active residue cannot tile its two copies; with both residues, the least point of the double support can only match its neighbor in A itself, since the translated copy starts two units later. This proves the remaining even case. The forward implication when A already tiles is immediate by taking both copies. QED.

**Consequence for arbitrary full lattice digit sets.** Let L be a full-rank sublattice, R a complete system of representatives, v primitive with order m in Z^k/L, and suppose R disjoint union (R+mv) tiles v. On a physical v-line, the occupied integer coordinates are distinct modulo m. If m even, each such digit fiber tiles, so R itself tiles v. If m odd, each full quotient orbit of the translation by v has m representatives. Its representatives are partitioned among parallel physical v-lines. Every proper fiber has even cardinality by the lemma. Since m is odd, there must be a full fiber, which consumes that entire quotient orbit. Thus every quotient v-orbit lifts into a single physical v-line. This applies also to m=1.

## 3. Odd shared-axis multiplier forces pure shared-axis inflation

Assume h odd. Each orbit of Y in the quotient Z_a x Z_h x Z_d lifts to a single vertical line. For each fixed residue pair (x mod a,z mod d), there are exactly h points, on one such line.

If a is even, R tiles both X and P by Section 2; their quotient orders are a (ab=Bh). Fix a physical z plane containing points. Each occupied x column has exactly h points. The matching in either transverse direction moves x by +/-1. On a maximal consecutive block of occupied x coordinates, let f_i count matching edges from column i to its successor. At the ends the missing outside flow is zero; the equations f_(i-1)+f_i=h force alternate h,0. Hence both X and P pair the entire first column with the same second column. Their finite nonempty height sets would have to be equal (X) and also translates by b (P), a contradiction. This argument also covers h=1.

If a is odd, the X quotient orbits also lift to physical lines. For fixed z residue, the X lines (one per y residue) and Y lines (one per x residue) meet at all representative points. Consequently the actual z is constant throughout that residue, actual x depends only on the x residue, and actual y only on the y residue. The section is a Cartesian product of a distinct x coordinates and h distinct y coordinates. If a>1, P has odd order a, so every P quotient orbit must also lift to a full physical P-line of a points. But the mixed corner (maximum x, minimum y) of that Cartesian product has no other point on its positive-slope P-line. This is impossible. Thus a=1; interchanging X,P with Z,Q proves d=1. The scaling equations now give b=Bh,c=Ch. Conversely pure shared-axis scaling is indeed possible with a=d=1 and a consecutive h-point vertical digit interval. For coprime b,c this is the identity.

## 4. Even shared-axis multiplier, and the adjacent-slope obstruction

Assume h even. R itself tiles Y. Suppose a is odd. Every X and P quotient orbit is represented by a full physical line. Put g=gcd(b,h). A P orbit has a points and visits y residues in a fixed class modulo g, repeating each y residue a/(h/g) times, an integer since ab is a multiple of h. If that ratio exceeded one, two distinct representatives would lie on both one X-line and one P-line, impossible for nonparallel directions. Therefore

    a=h/g, B=b/g, g even.

For fixed z residue k and t modulo g, the quotient vertices with y congruent to t mod g form a single connected component of the graph generated by X and P: X changes x freely and P changes y by b. Each X/P orbit has constant actual z, hence this entire component lifts into one actual z plane. Denote the corresponding digit set by G_(t,k). It has exactly a^2 points, all with actual y congruent to t modulo g. This conclusion needs no assumption about the arrangement of points on the individual odd fibers.

Assume now |b-c|=1. Because g divides b and is even, c is odd. From dc=Ch with h even, d is even, so R itself tiles Z and Q. In the least occupied physical z plane, z=z0, let I be the nonempty set of t classes present (all have z residue k=z0 mod d); let G_t denote their projected (x,y) sets, of equal mass a^2.

All Z and Q matching edges from this plane are forced forward, since z0 is minimal. The Z images of G_t exhaust the entire component of residue (t,k+1) (same mass a^2). The Q images of G_t exhaust the component of residue (t+c,k+1). Whenever t and t+c both lie in I, equality of these two images gives

    G_(t+c)=G_t+(0,c).

If I consists of all classes, iterating this identity around the finite cyclic group gives a nonzero vertical translation fixing a finite nonempty set, impossible.

If I is proper, Y matching edges on the minimum z plane connect neighboring residue classes of the cycle C_g. For g=2 a proper nonempty set is a single class, so there is no Y matching at all. For g>=4 the induced graph on I is a disjoint union of paths. At a path endpoint its whole group must match to the unique neighboring group; their equal cardinalities exhaust the latter. Induction shows that the path is paired into entire adjacent class pairs. Choose any such pair t,t+1, in cyclic residue order. Every edge between those classes has displacement +Y from t to t+1 (the two signs differ modulo g), so G_(t+1)=G_t+(0,1). But c is congruent to +1 or -1 modulo g, since b is divisible by g and |b-c|=1. The forced Z/Q identity gives either G_(t+1)=G_t+(0,c) or G_t=G_(t+1)+(0,c). Both contradict finiteness when c>1. The only remaining adjacent possibility c=1,b=2 has g=2 and was already excluded. Thus a cannot be odd. Exchanging the two triangles excludes odd d as well.

For target (1,1), h even directly implies a=Bh and d=Ch are both even. Hence in every claimed target all multipliers are even, and Section 2 forces R itself to tile all five directions. QED.

## 5. Reproduction, scope and next direction

The exact integer checker [verify_digit_lift_agent5.py](../sims/verify_digit_lift_agent5.py) exhausts 87,380 one-dimensional digit-fiber examples for m=1,...,8, with each residue absent or represented in one of three consecutive period translates. All match the proved criterion; in particular no even multiplier yields a non-tileable digit fiber whose double tiles. The proof, not this finite diagnostic, establishes the unbounded theorem.

The initial proposed route was to expand a (1,3) seed into (4,5) using (a,h,d)=(5,20,12), reducing to a planar three-matching fundamental domain on Z_4 x Z_12. The theorem shows why every full uniform digit attempt must fail in this parameter regime, irrespective of how distant the chosen representatives are. This is not a new exclusion of any full lattice box for the original problem.

The local two-copy criterion remains valid for *partial* injective digit sets, but the full-orbit counting in Sections 3–4 does not. This makes partial coset support and nonuniform substitutions genuine next branches. In particular an odd multiplier may permit a mixture of even tileable fibers and complete odd fibers. A successful construction needs to exploit that mixture (or global cross-block rematching), rather than exhaust additional full fundamental domains. No residual pair is closed and no verified-original count changes.
