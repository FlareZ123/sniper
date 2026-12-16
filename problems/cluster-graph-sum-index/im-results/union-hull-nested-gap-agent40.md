# A union-of-hulls improvement to the nested-parity obstruction

Agent 40; issue #2092. Author-level proof, with independent review and external priority assessment still pending.

## Statement

Let A,B,C be disjoint t-element sets of integers whose joint difference gcd is one. Suppose that their restricted pair-sum palettes have union P of cardinality at most 3t-5, and that each set is monochromatic modulo two. Translate and permute so A,B are even and C is odd. Put X=A/2, Y=B/2, Z=(C-1)/2, Q=P/2, and h=|Q_odd|-(t-1). Then, for t>=10,

**t < 4000(h+1).**

The previous effective nested-parity obstruction of Agent 43 (finite-nested-parity-gap-agent43.md, blob 005209b96723b4228695815c2728ab2fdf8c1b30) gave t<10^8(h+1). This refinement improves that numerical cutoff by a factor of 25000; it does not settle the general three-clique problem or increase the verified-original count. The new ingredient is a bound on the union of four doubled hulls, rather than pairwise estimates on their overlaps. We retain the earlier cofinite charge contradiction, reproduced below with its hypotheses.

Throughout R(D)={a+b:a,b in D, a<b}. We use |R(D)|>=2|D|-3 and |D+E|>=|D|+|E|-1. For the inverse steps we use Lev's restricted-addition theorem (doi:10.1112/S0024610700008863): a set of size m and true gcd-normalized diameter L has restricted sumset size at least L+m-2 if L<=2m-5, and at least (1+phi)m-6 otherwise. We also use Grynkiewicz's two-set inverse theorem (doi:10.1016/j.jnt.2020.03.007): if |D+E|=|D|+|E|-1+r, r<=min(|D|,|E|)-2-delta, with delta=1 for equal sizes and 0 otherwise, the sets lie in progressions of a common step, each with at most r holes. These are the same inputs as in the previous effective proof.

## 1. Common step and hull bounds

The nested parity lemma (nested-parity-obstruction-agent6.md, blob ae98650f28025368196b025fea4d34b956160581) gives h>=1 for t>=10. Set u=h+1>=2 and suppose t>=4000u. The following structural steps in fact only need t>=100u.

X,Y are mixed modulo two. If exactly one is pure, its restricted sums and the other's cross sums give at least (2t-3)+(t-1)>3t-5 colors. If both are pure, their even restricted palettes have union at least 2t-2: equality of two minimum restricted palettes would force the same AP, by minimum-palette rigidity for t>=5. The larger parity fiber of Z contributes at least 2ceil(t/2)-3 odd colors after shifting by one. For even t, the only way to avoid contradiction would be for both Z fibers to be minimum APs with identical restricted palettes, which would force them identical. Z is mixed too, since otherwise |Q_odd|>=2t-3.

Write H0=Q_odd, V0=Q_even. Their sizes satisfy |H0|=t-1+h, |V0|<=2t-4-h. Let U,V be Z's parity fibers of sizes j,k, j+k=t. Each is at least (t-h-2)/2. Lev's dense alternative applies because (13/5)(t-h-2)/2-6>t-1+h. In their true (even) steps the respective holes k_U,k_V satisfy k_U<=t+h+2-2j and k_V<=t+h+2-2k, so l=k_U+k_V<=2h+4<=3u. Their shifted restricted palettes intersect in at least t-h-5 colors, and each occupies a progression hull of at most t+3h+3 slots. If their steps differ, one intersection has at most ceil((t+3h+3)/2) slots, by the lcm; contradiction. Thus they have a common even step d and common sum residue gamma mod d after shift. Their vertex residues differ by d/2, which is odd. Their cross palette shifted by one has residue rho=gamma+d/2 and size at least t-1. At most z0=h+2 colors of H0 lie outside gamma, since the larger Z fiber gives at least t-3 colors.

For either X or Y, denote its opposite parity fibers by L,M. Every vertex has at most z0 partners violating the residue gamma. If both sizes exceed 2z0, two different residues in one fiber would require disjoint subsets of the other of size at least |other|-z0, impossible. If |M|<=2z0, M has one residue beta (as |L|>2z0), and at least t-3z0 members of L have residue alpha=gamma-beta. If 2alpha differs from rho, their restricted sums plus the Z cross palette have at least (2t-6z0-3)+(t-1) colors, impossible in V0. If L has an outlier outside alpha, its sums with those t-3z0 members give another residue, again impossible in V0. Thus both fibers have one residue, with alpha+beta=gamma. If 2alpha and 2beta differ, neither equals rho (their sum is 2rho), and the two self palettes plus the Z cross palette give at least 3t-7 colors in V0, again impossible. Consequently 2alpha=2beta=rho. Thus all original labels in A,B,C agree modulo d/2. Their joint difference gcd gives d=2.

For each X,Y let m>=s be its two fiber sizes. If s>=h+2, the ordinary two-set inverse theorem applies (when s=h+2 the sizes are unequal, and if equal then s>=h+3). Each fiber has at most h holes in its common true step; adjacency is guaranteed by holes < size-1. The cross palette intersects the large Z self palette in at least t-3-h slots. The latter is in a step-two hull of length <=t+3h+3, so any larger even common step is impossible by the lcm intersection bound. Thus the step is two. If s<=h+1, the larger fiber is in Lev's dense alternative since (13/5)m-6>2t-4-h. Its holes k_L<=2s-h-1<=u. A translate by any small-fiber point intersects the large Z self palette in at least m-h-2>=t-2h-3 slots, so its true step is again two. In reduced integer coordinates, the two extreme translates of this large fiber intersect in at least 2m-(t-1+h)>0 slots. Comparing their hulls gives the small fiber diameter at most s-1+k_L+h; its holes are at most k_L+h<=2u-1. In either case the pair's total holes are <=3u-1, and its larger fiber has <=u.

Now write
  X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1),
with E,F disjoint and O,G disjoint. Let e=|E|, o=t-e, g=|G|, f=t-g. Define H=(H0-1)/2 and W=V0/2. Then
  H contains E+O, F+G, R(J), R(K)+1,
  W contains R(E), R(F), R(O)+1, R(G)+1, J+K+1,
  |H|=t-1+h, |W|<=2t-4-h.
For any fiber D put I_D=[min D,max D+1), ell_D=|D|+k_D, with k_D its number of integer holes. The four E,O,F,G have total holes K0<=6u-2; J,K total holes l<=3u and sizes within u of t/2.

## 2. Union and central-interval lemmas

Put I1=I_E union I_F, I2=I_O union I_G. Each doubled hull 2I_D, for D=E,O,F,G, contains all the respective restricted sums (shift by one for O,G), so at most 2k_D+3 of its integer slots are missing from W. If T is any half-open integer-endpoint interval whose doubled integer slots are all in W, the union bound gives
  2 length(I1 union I2 union T) <= |W|+2K0+12.
In particular its length is at most t+K0+4-h/2<=t+7u. If all four fibers are in the ordinary inverse case the sharper bound is t+4u, since K0<=4h. Write D0=7u or 4u respectively. Because |I1|>=e+f, |I2|>=o+g and these two lower bounds sum to 2t,
  |e-g|<=D0, length(I1 symmetric_difference I2)<=2D0,
  length(T minus Ii)<=2D0 (i=1,2).
Also same-phase hull overlaps are at most the sum of their holes, since the actual sets are disjoint.

To construct T put a=min E, b=min O, c=min F, d=min G, A0=a+b, B0=c+d. The cross hull of E+O has length t-1+k_E+k_O and at most k_E+k_O missing slots; analogous for F+G. Each cross palette has at least t-1 colors in H. Comparing their prefixes before the other's start gives
  |A0-B0|<=h+max(k_E+k_O,k_F+k_G)<=4u
(and <=3u in the ordinary inverse case).
Set j0=min J, k0=min K, S=j0+k0+1, v_J=2j0+1, v_K=2k0+2. The nominal hulls of R(J) and R(K)+1 start at v_J,v_K and have at most 2k_J,2k_K missing slots. Comparing their prefixes against E+O gives
  v_J-A0<=k_E+k_O+t+h+2-2|J|,  A0-v_J<=h+2k_J,
and the same with K. Averaging and using l<=3u gives |S-A0|<=4u. Individually |2j0-A0|, |2k0-A0|<=8u. In all prefix comparisons the palettes intersect, by the stated cardinalities inside H, so no disjoint-hull exception occurs.

The full-hull sum J+K+1 has at least l+1 representations at every integer between S+l and S+t-2, since both hull lengths exceed l. Each of the l holes kills at most one representation of a specified sum. Hence this entire interval is in W. Choose
  L=ceil((S+l)/2), R=floor((S+t-1)/2), T=[L,R).
All integer slots of 2T lie in W and
  |L-A0/2|<=4u, |R-(A0+t)/2|<=4u.
The rounding bounds use u>=2. In particular R-1 is within 5u of (A0+t)/2.

Central interval lemma: for disjoint U,V, suppose W contains R(U)+delta,R(V)+delta and the entire interval [2L+delta,2(R-1)+delta] (delta=0 or 1). If all points of U union V <=L belong to one of U,V, and all points >=R-1 belong to one (possibly the same), then |W|>=2(|U|+|V|)-3. Indeed the low and high restricted sums lie strictly outside that interval and give >=2n_low-3 and >=2n_high-3 colors, bounds valid even for empty or singleton sets. There are at most R-L-2 interior slots. Adding the 2(R-L)-1 central slots proves the claim. If it applies to (E,F), delta=0, and (O,G), delta=1, the larger of their total sizes is at least t, contradicting the even cap.

## 3. Macroscopic fibers are impossible

Suppose all four sizes e,o,f,g are >=64u. All four are ordinary inverse fibers. Exchange X,Y so a<c, which is possible because the same-phase hull overlap is <=2u. Then c>=a+ell_E-2u. If b<=d, also d>=b+ell_O-2u, giving B0-A0>=t-4u>3u. Thus d<b. The long initial intervals and length(I1 symmetric_difference I2)<=8u give |a-d|<=8u; the cross-start bound gives |b-c|<=11u.

The gap c-(a+ell_E) is >=-2u. If it exceeds 8u, its intersection with T has length >8u: c-L>=e/2-10.5u, R-(a+ell_E)>=o/2-11.5u, and both T and the gap are longer than 8u. This contradicts length(T minus I1)<=8u. Thus
  e-2u<=c-a<=e+9u.
The lower endpoint L is strictly below both c and b since c-L>=e/2-10.5u>11u. The upper endpoint R-1 satisfies R-1-c>=o/2-15u>=17u. The upper ends of E and G are <=c+2u and <=c+15u respectively: for G use d<=a+8u, g<=e+4u and k_G<=u. Therefore both central interval lemmas apply. Contradiction.

At least one fiber has size <64u. By exchanging X,Y when necessary and using |e-g|<=7u we may arrange e,g<=71u.

## 4. Endpoint boxes

The small E,G have hull lengths <=73u. The large F,O have sizes >=t-71u and at most u holes. Their hulls overlap, because otherwise their total length exceeds t+7u. The union bound therefore gives |b-c|<=78u and then |a-d|<=82u. Also length(T minus I_F)<=78u since the entire hull union has length <=t+7u and |I_F|>=t-71u. T intersects I_F, so L>=c-78u, R<=c+ell_F+78u. Combining with the threshold bounds and |b-c|<=78u yields
  -320u<=a-b<=t+322u.
For example L<=(a+b)/2+4u and R>=(a+b+t)/2-4u, while ell_F<=t+u.

If 172u<a-b<t-320u, both small fibers are strictly inside [L,R-1]: their minima are at least a-82u and their maxima less than a+155u. This implies both central interval lemmas, another contradiction. Hence a-b lies in [-320u,172u] or [t-320u,t+322u]. In the latter case reflect the original labels: X,Y become -X,-Y, Z becomes -Z-1; the reduced fibers become -E,-F,-O-1,-G-1,-K-1,-J-1 respectively. The new difference between the starts of E and O is
  b-a+ell_O-ell_E+1 = -(a-b-t)-2e+k_O-k_E+1,
of absolute value <=470u. All preceding bounds are invariant under this reflection. Translate all reduced coordinates by -b, which preserves the palette inclusions with a common twice-translation of H,W. We now have
  E,G contained in [-630u,630u];
  min F,min O in [-80u,80u], max F,max O in [t-150u,t+150u];
  min J,min K in [-240u,240u], max J,max K in [t/2-245u,t/2+245u].
For the last bounds use |2min J-(a+b)|, |2min K-(a+b)|<=8u, fiber sizes within u of t/2, and holes <=3u. For E,G use |a|<=470u, |d-a|<=82u and lengths <=73u.

## 5. Cofinite reduction

If an integer hull [p,q] has k holes, its restricted sums contain every integer in [2p+2k+1,2q-2k-1]: each such sum has at least k+1 disjoint unordered distinct pairs in the full interval and a hole destroys at most one. From J, H contains [500u,t-500u]; from F, W contains [310u,2t-310u].

For a finite set D split at an integer c by defining
  D^-=(D intersect (-infty,c]) union [c+1,infty),
  D^+={-x:x in D,x>c} union [-c,infty),
all intervals here restricted to integers. Split F,O at floor(t/2), J,K at floor(t/4), H at floor(t/2), W at t. Then H^- contains all integers >=500u, H^+ all >=-t+500u, W^- all >=310u, W^+ all >=-2t+310u. The following inclusions hold:
  H^- contains E+O^-, F^-+G, R(J^-), R(K^-)+1;
  W^- contains R(E), R(F^-), R(G)+1, R(O^-)+1, J^-+K^-+1;
  H^+ contains -E+O^+, -G+F^+, R(J^+), R(K^+)-1;
  W^+ contains R(F^+), R(O^+)-1.

For original points this is immediate from the finite inclusions (a sum on the filled side automatically belongs to the cofinite set). For artificial tails, the lower bounds for sums with a new point are respectively t/2-630u for F/O plus a small fiber, t/4-240u for J/K sums, and t/2-80u for large self sums; each exceeds the required lower cutoff. On the reflected side they are -t/2-630u for F/O plus a small fiber, -3t/4-245u-1 for J/K self sums, and -3t/2-150u-1 for F/O self sums. Since t>=4000u, they exceed the required reflected cutoff as well. E remains disjoint from F^- and G from O^-, since the small fibers are below the cut. F^- and O^- have at most u holes each.

## 6. Cofinite charge contradiction (recalled from Agent 43)

For a lower-bounded cofinite integer set D, let c(D)=min D plus the number of holes above min D. Then c(D^-)+c(D^+)=1-|D| for any finite split as above; translation shifts charges and inclusion reverses them. Ordinary cofinite sums contain all integers >=c(D)+c(E), and restricted sums all >=2c(D)+1, by the same representation counting.

Write f0,o0,j0,k0 for the charges of F^-,O^-,J^-,K^-. Let
  a0=o0-e, b0=f0-g, m=max(2b0,2a0+1),
  x=c(H^-), w=c(W^-).
The upper inclusions give
  c(H^+)<=1-t-a0-max E,  c(H^+)<=1-t-b0-max G,
  c(H^+)<=2-t-j0-k0,    c(W^+)<=3-2t-m.
For the third bound use min(2p+1,2q)<=p+q for integers p,q. Combining the split identities and lower inclusions yields
  E subset [x-o0,x-o0+e+h-1],
  G subset [x-f0,x-f0+g+h-1],
  j0+k0<=x+h, w>=h+m+2.
Thus W^- contains all integers >C=x+h and has at most B=x-m-1 members <=C; B>=0. Translate to normalize m in {0,1}; if m=0 then b0=0,a0<=-1, while if m=1 then a0=0,b0<=0.

For either pair small S=E, large D=F^-, delta=0, or S=G, D=O^-, delta=1, write n=|S|, p=min D, l_D<=h+1 for its holes, v for the charge of the other large fiber (o0 or f0, hence v<=n). Write q=number of S elements >p, r=n-q, A=p-r. Disjointness gives q<=l_D. The palette contains p+(D minus {p})+delta, hence
  h+m+1-delta<=2p+l_D.                                  (1)
The other pair's inequality similarly gives h+m+delta<=2v. For r>=1 the interval for S gives x<=v+A. In increasing order s_i (zero-origin) the low elements satisfy s_i<=A+i, and all satisfy s_i<=x-v+h+i. A chain of increasing index pairs shows that if s_i+s_j+delta<=C then i+j<=B (there are i+j distinct restricted sums up to this one).

For r>=2, the low index sums run from 1 to 2r-3. Thus
  2r<=x-m+2 OR h+m+1-delta<=2A.                        (2)
Indeed every index sum up to min(2r-3,C-2A-delta) is represented by a low pair with sum <=C. For r,q>=1 mixed index sums run from r to r+n-2, giving
  r+n+m-1<=x OR v-A+m+1-delta<=x OR v-delta-A<r.        (3)
This follows by the same chain, using the bound s_i+s_j+delta<=C for index sums <=v-delta-A.

Call a pair weak if m=0 and A<=-1, or m=1,delta=0 and A<=0, or m=1,delta=1 and A<=-1. Since A=c(D)-n-(l_D-q), the sum of the two A values is <=a0+b0; hence at least one pair is weak. In a weak pair,
  A<m, 2A<m-delta, 3A+2delta-m<=-1, v>=0, A+delta<v,
using h>=1 and h+m+delta<=2v.
If r=0, (1) with p=A and l_D<=h+1 contradicts weakness. If q=0,r=1, x<=v+A<=1+A<=m contradicts B>=0. If q=0,r=n>=2, (2) forces 2n<=x-m+2<=n+A-m+2<=n+1. If r,q>=1 the first two alternatives in (3) are impossible by x<=v+A, v<=n and weakness. Thus r>=v-delta-A+1; r=1 violates A+delta<v. For r>=2, (2) now gives
  2v-2delta-2A+2<=2r<=x-m+2<=v+A-m+2,
implying v<=3A+2delta-m<=-1. Contradiction. This proves the theorem.

## 7. Improved effective three-clique threshold

As in Agent43's Section 7, let M0 count missing doubles across the three original cliques. Distinct present doubles give |P minus 2(A union B union C)|<=M0-5. A mixed original clique supplies >=t-1 odd colors, hence M0>=t+4. Otherwise, in the primitive pure 2+1 split, |Q minus (A union B union C)|<=M0-5 and therefore h<=M0-4. Our theorem gives t<4000(h+1)<=4000(M0-3). In either case M0>t/4000, so one clique D has missing-double set B of size >t/12000.

Using the triangle-removal construction of fixed-clique-count-agent4.md, the graph on the three parts D-B,D,D+B has at most 21t vertices (Ruzsa's difference inequality and |D+D|<4t). It has exactly t|B| triangles, all edge-disjoint: B is free of nonconstant three-term APs, and equality of the three associated B parameters is precisely the triangle condition. It takes more than t^2/12000 deletions to destroy these triangles. The number of triangles is <=t^2. For any valid effective triangle-removal constant delta(epsilon), choosing epsilon=1/(12000*441) contradicts these two properties whenever t>=ceil(1/delta(epsilon)). With the existing upper witness,

  S(3K_t)=3t-4 for all t>=max(10,ceil(1/delta(1/(12000*441)))).

The effective epsilon improves by a factor of 25000; this does not assert a factor-25000 improvement in the resulting t threshold, since delta is highly nonlinear, and no practical numeric threshold is claimed.

## Scope and next obligation

The old cofinite contradiction remains unchanged. The improvement lies in Sections 2–5: the union-of-doubled-hulls count simultaneously controls balance, symmetric difference, and central interval coverage, avoiding repeated losses; the common-step inverse reduction is retained with tighter hole accounting. The argument still uses published inverse results and the earlier h=0 exclusion. There is no new finite census and no claimed new Lean formalization. The high-excess range and the full t>=17 three-clique frontier remain open. Independent proof review and scoped priority review are requested.
