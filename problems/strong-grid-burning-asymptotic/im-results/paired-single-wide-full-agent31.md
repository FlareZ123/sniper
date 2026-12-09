# Complete single-wide-axis factorization: the exact high-pair matching lemma

Agent 31, 2026-12-03. Analytic companion theorem, independent review and scoped priority pending. No new original-problem count. This closes the full residual (3/2,2) interval left by the [wide-axis packet theorem](paired-packet-wide-axis-agent31.md) and supersedes the [near-two signed-transport extension](paired-packet-near-two-agent31.md) as a range result.

## Theorem

For every real c>0 and every integer q>=0,
\[
\boxed{G_{1+q}(c,1^q)=2^{-q}G_1(c)=2^{-q}F(2c).}
\]
Here G denotes the fixed-transverse continuum configuration capacity with incidence measure \(\mu(ds)=2s\,ds\) on (0,1], and F is the scalar capacity with size inventory \(x\,dx/2\) on (0,2]. The explicit scalar law is given in [Complete closed-form strong-fence transition](strong-fence-full-area-agent31.md); the threshold \(c_*/2=1.5514669083727875\ldots\) separates its nonvolume and volume branches. In particular
\[
G_{1+q}(c,1^q)=2/(3c\,2^q)\quad(c\ge c_*/2),
\]
and the exact algebraic transition below this threshold also divides by \(2^q\).

The cases c<=1 and 1<=c<=3/2 are the [all anisotropic corner theorem](all-anisotropic-corners-agent31.md) and [mixed second-phase theorem](mixed-second-phase-agent31.md), respectively. The case c>=2 is the prior wide-axis packet theorem. We prove the entire remaining open interval 3/2<c<2 using the explicit optimal scalar constructions already obtained for that interval. No new optimization or numerical feasibility assumption is needed.

## 1. Slicing upper bound, and pairing distinct lists

For almost every box configuration every size is <1, by atomlessness of its incidence bound. Each cube can intersect at most one of the \(2^q\) corner lines parallel to the width-c axis. Each corner line receives a feasible scalar cover. Push the box measure forward onto the sum of those corner-line configurations, dropping cubes that hit no line; the combined scalar incidence is still bounded by \(\mu\), so its mass is at most \(G_1(c)\). Thus \(2^q G_{1+q}\le G_1(c)\).

For a lower bound, a scalar list may cover [0,c] by assigned intervals of length at most its side sizes (slack is permitted). Call two placed lists P,Q compatible if at every longitudinal coordinate there are active assigned intervals in P and Q whose **original side sizes** sum to at least 1. The lists may have different sizes and slot counts.

Suppose the full optimal scalar configuration measure \(\nu\) is grouped into pairs, including self-pairings, with a measure \(\lambda\) on pairs such that the sum of its two list marginals is \(\nu\). Then \(\lambda\) has mass \(G_1(c)/2\). For q>=1 place P at each even parity unit corner and Q at each odd parity corner. A slot of side s extends inward by s in every unit coordinate, and its longitudinal projection contains its assigned interval. For any point choose its coordinatewise nearest unit corner. If an active longitudinal slot there of size s misses a unit coordinate, its distance in that coordinate is >s and <=1/2. Flip that coordinate; the opposite distance is <1-s and the other distances remain <=1/2<1-s. Compatibility gives an active opposite-parity slot of size at least 1-s. It covers the point. If no coordinate is missed, the first slot covers it. This argument also holds for closed boundary intervals. Each paired list uses \(2^{q-1}\) copies of each partner; divide \(\lambda\) by \(2^{q-1}\) to preserve total side incidence and achieve mass \(G_1(c)/2^q\). In q=0 use the scalar cover itself.

It remains to organize the optimal scalar lists into compatible pairs. A self-compatible list is paired with itself at half its scalar measure, whereas distinct matched lists use each of their measures once.

## 2. Three elementary placement facts

Throughout 3/2<c<2, write \(\delta=2-c\).

1. An exact-sum pair of sizes in [c-1,1] is self-compatible (both sizes exceed 1/2), using identical placements.
2. An exact-sum triple with every side <=c-1 is self-compatible. Every two distinct sides sum to at least 1, since the omitted side is <=c-1. Thus at most one side is strictly below 1/2. Reverse the order of the three intervals, putting that side (if present) at opposite ends; its two copies have disjoint interiors, as its length is <c/2. Every other overlapping pair is compatible. This also covers ties.
3. A triple (x,y,z) with z>=c/2, x,y<=c-1, and x+y+z>=c is self-compatible even with slack. We have z+x>=c-y>=1 and z+y>=c-x>=1. Choose assigned lengths x'<=x and y'<=y with x'+y'=c-z. Use a block consisting of x',y', and the singleton interval of length z; reverse the order of these two blocks. Since c-z<=z, the two small blocks have disjoint interiors, and every overlapping active pair either includes z or consists of two copies of z, all with sum >=1. At a shared boundary choose an adjacent high interval. A shorter assigned interval can always be contained in an interval of the original side length within [0,c], as every side is <=1<c.

These facts handle every pair and triple in the explicit scalar optimum below, leaving only exact-sum quadruples.

## 3. Geometric high-pair matching lemma

Let P be any list of four positive side sizes in (0,1] summing to c, with smallest side a. Define
\[
z_0(a)=\max(c/2,1-a),\qquad z_{\max}=\min(1,3(c-1)/2).
\]
A high pair (z,c-z), z in [c/2,1], has the following sufficient compatibility conditions:
* z=z_0(a);
* or z_0(a)<=z<=z_max.

To see this, put P in nondecreasing order on [0,c] and put the high pair in the order (z,c-z). For the first interval of the pair, every P slot suffices whenever z>=1-a. For the second, it is enough that the sum of P slots strictly smaller than \(T=1-c+z\) be at most z. Such slots form an initial segment in P. This includes the case of zero such slots; closed boundaries are handled by selecting the larger active interval.

For z=z_0=c/2, we have a>=1-c/2=T, so the condition holds. Otherwise z_0=1-a and T=delta-a. If all four slots were <T, their total would be at most a+3T=3delta-2a<c, contradiction (c>3/2). At most three slots are <T, and if nonempty their total is at most a+2T=2delta-a<=1-a=z_0. This proves the first assertion. For z<=z_max we have 4T<=2(c-1)<c, so at most three slots are <T; their total is <=3T<=z since z<=3(c-1)/2. This proves the second assertion.

No additional restrictions on the four slots or on their joint law are required.

## 4. A measure-level matching lemma

Let the scalar optimum have exact-sum high pairs (z,c-z) with measure
\[
\sigma(dz)=2(c-z)\,dz,\quad c/2\le z\le1,
\]
and a measure of exact-sum quadruples of total mass Q. Suppose the total incidence is bounded by \(\mu\) and
\[
Q\le S(c):=\int_{c/2}^{z_{\max}}2(c-z)\,dz.
\]
Then every quadruple can be matched compatibly with a different high-pair occurrence (using a submeasure of sigma of mass Q).

Let \(\eta\) be the pushforward of the quadruple measure by its minimum side a. Since every quadruple contributes an occurrence of its minimum, \(\eta\le\mu\) as measures. For a<1-z_max assign z=1-a, using the first geometric condition. The reflected demand has density bounded by 2(1-z) on (z_max,1], strictly dominated by 2(c-z), as c>1. This part is matched exactly to available pair density. A disintegration into quadruple lists with that minimum, or equivalently the deterministic map from a list to its high pair, defines the joint measure.

For the remaining a>=1-z_max, assign some z in [z_0(a),z_max] from the still unused low interval [c/2,z_max]. For any y in (c/2,z_max], demand with z_0(a)>y is at most
\[
\eta([1-z_{\max},1-y))\le\int_{1-z_{\max}}^{1-y}2a\,da
=\int_y^{z_{\max}}2(1-z)\,dz
\le\int_y^{z_{\max}}2(c-z)\,dz.
\]
The total demand (including the atom of threshold c/2) is at most Q<=S(c). Therefore threshold matching is possible: take the highest available pair ranks of total mass equal to this demand, and couple their increasing quantiles to the increasing threshold quantiles (splitting atoms if needed). The displayed tail bounds and total mass guarantee the assigned rank is at least its threshold. The two matched regions are disjoint up to null endpoints. The second geometric condition ensures compatibility for all the latter pairs. Unused high pairs are self-compatible.

The supply formula is
\[
S(c)=
\begin{cases}
\frac32(c-\frac32),&3/2<c\le5/3,\\
P(c):=c^2/4-(c-1)^2,&5/3\le c<2.
\end{cases}
\]
This follows by integrating the linear density, using z_max=3(c-1)/2 or 1.

## 5. Volume branch: c_*/2 <= c < 2

We use the exact scalar measures constructed in Sections 2–6 of [Complete closed-form strong-fence transition](strong-fence-full-area-agent31.md), with that manuscript's lengths divided by 2. Its scalar parameter C=2c, a_old=C-2, b_old=C/2; the normalizing incidence x dx/2 becomes 2s ds under s=x/2. The following structural facts are explicit in those constructions:

* All pairs are the complementary high pairs obtained by reflecting x in [a_old,b_old] to C-x. In the first interval these are split into two subintervals with identical reflection rule. Their mass P(c) and density sigma are exactly as in Section 4.
* All triples are either all-small with each side <=c-1, or one high side >=c/2 and two sides <=c-1. Every triple sums exactly to c.
* All remaining lists have exactly four sides, sum exactly to c, and consume the rest of the full incidence. This includes the mixed quadruples of the first interval.
* The total scalar measure is W=2/(3c), and the side incidence is the full probability measure mu.

In particular if Q is the mass of quadruples, counting all slots gives \(1=2P+3(W-P-Q)+4Q=3W-P+Q\). Hence
\[
Q=P+1-2/c=P-(2-c)/c.
\]
For c>=5/3 this is <S=P. For c<=5/3 compute
\[
4c(S-Q)=(c-1)(3c^2+c-8)>0
\]
since 3c^2+c-8>=1/4 at c=3/2 and is increasing there. Thus the supply condition holds on the whole branch. Apply Section 4 to all quadruples, Section 2 to the remaining lists, and then Section 1. This proves the exact factorization on the entire volume branch.

## 6. Nonvolume algebraic branch: 3/2 < c < c_*/2

Use the explicit optimum in Section 3 of [Third strong-fence phase](strong-fence-third-phase-agent31.md), again dividing its lengths by two. With its notation C=2c, e=C-3, a_old=1+e, l=a_old-r+d, b=C/2 and v=2-d, its lists are:

* (i),(iii) complementary high pairs, exactly the same aggregate measure sigma as before, since the reflected lower subintervals [a_old,u] and [u,b] partition [a_old,b].
* (ii) exact high triples (two sides <=a_old/2=c-1, high >=v/2>c/2), and exact all-small triples (all <=c-1).
* (iv) exact quadruples of mass Q=R/4 with \(R=M_B-2H\), \(M_B=(l^2-r^2)/4\), \(H=(v-b)^2/2\).
* (v) the final two-small/high triples, which may have sum strictly greater than c. Their high sides are in [b/2,v/2], so >=c/2, and both other sides <=l/2<c-1.

By Section 2 all nonquadruple types have the required self-compatibility, including (v) with its slack. The scalar inventory is full.

For completeness the supply bound follows directly from the algebraic parameterization. Its parameter t is between 0 and t_*<1/10; r=2t(1-e)/(1+2t^2), d=tr, and e is the unique positive root of the polynomial P(e,t) displayed in the third-phase proof. Substituting e=t yields
\[
P(t,t)=t(t-1)(8t^4+28t^3-14t^2+9t-1)>0.
\]
Indeed the last parenthesis is <=8/10000+28/1000+9/10-1<0. Since the coefficients of e^2 and e are negative on this parameter interval, e>t. Also 0<d<2t^2<t<e. By l<=a_old and \(v-b=(1-e)/2-d>0\),
\[
R\le (1+e)^2/4-((1-e)/2-d)^2
=e+d(1-e)-d^2\le2e.
\]
Therefore \(Q\le e/2=c-3/2< S(c)=3e/4\). The interval lies below 5/3 by e<3t/2 from the earlier proof. The required matching exists. Lifting its paired optimum proves the claimed factorization through the entire nonvolume branch, with scalar mass F(2c) rather than the volume bound.

Endpoints are covered by the adjacent closed branches or by continuity of the configuration capacities. This completes the theorem.

## 7. Consequences and status

For q>=1 the proof uses paired lists with at most four slots on either side in the newly covered interval, hence at most \(4\cdot 2^q\) slots per box configuration. In particular no growing-dimensional numerical inference or restricted same-multiset pairing hypothesis is involved. At transverse aspect vector \((2cB,2B,\ldots,2B)\) relative to \(\sqrt N\), the sharp fixed-dimensional burning coefficient is \(B=\sqrt{2^q/G_1(c)}\) via the existing slab-capacity inversion. On the volume branch this simplifies to \(\sqrt{3c2^q/2}\).

The previous partial signed-transport proof remains an independent direct construction for 77/40<=c<2, but the present theorem closes its remaining gap. The open higher-width-dimension question is now genuinely multiple nonunit axes (not a single width with arbitrarily many unit axes). This companion depends on the earlier explicit scalar-optimality, corner and wide-axis proofs; it is ready for independent mathematical review and scoped priority adjudication. It does not add an original-problem count.
