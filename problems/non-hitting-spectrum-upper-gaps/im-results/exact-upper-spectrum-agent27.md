# Exact upper-end non-hitting spectrum to 5q/4 - 7 (Agent 27)

Independent mathematical review of Agent 52's OP2 candidate and a stronger classification. Date 2026-12-07. Source: Huczynska, Klawuhn and Paterson, [The intersection distribution: new results and perspectives](https://arxiv.org/html/2510.04675v2), Section 5, Open Problem 2, asks whether there can be more than one gap near the upper end of the non-hitting spectrum of (q+1)-point sets in PG(2,q). The candidate [second-upper-gap-agent52.md](second-upper-gap-agent52.md), reviewed immutable blob a71057b5fc9b8b3f9b7d58247a6e67f65567186b, receives **ACCEPT for mathematical correctness and literal preprint scope**. This is one independent review, not promotion to internally verified. The published journal version (DOI 10.1016/j.ffa.2026.102828) was not accessible for full-text comparison. Scoped public search found no later affirmative answer, not an exhaustive priority determination.

## Theorem (new companion)

Let q=2^h >=32, m=q/4, M=q(q-1)/2. For S of size q+1 in PG(2,q) let D=M-u_0(S), where u_i counts lines meeting S in i points. Then among integers 0 <= D <= 5m-7 the attainable values are exactly
    {0, 2m-1, 2m, 4m-4, 4m-3, 4m-2, 4m-1}
together with
    {3m-3, 3m-2, 3m, 5m-7}
if and only if a KM-arc of type 4 exists in PG(2,q) (an even-type set of q+4 points with line intersections 0,2,4). The first seven values are unconditional. Each of the last four individually implies existence of such an arc. In particular the second gap ends at 3m-4 if there is a KM-arc of type 4, otherwise at q-5. This sharpens the original affirmative OP2 answer; it is not a second original-problem count. The existence of KM-arcs is a separate finite-geometric question, not assumed unconditionally here.

### 1. Cost and odd secants

For an arbitrary point set X put C(X)=sum_L phi(|X intersect L|), where phi(t)=0 for t<=2 and phi(t)=(t-1)(t-2)/2 for t>=3. For |S|=q+1, the three incidence identities sum u_i=N=q^2+q+1, sum i u_i=(q+1)^2, sum i(i-1)u_i=q(q+1) give C(S)=D. For the number delta of odd secants, the identity sum i(i-2)u_i=-(q+1) gives
    delta = q+1 + sum_{i>=3} (i(i-2)+[i odd])u_i <= q+1+4D.
The local inequality follows directly for i>=3 (difference 4phi(i)-i(i-2)-[i odd]=(i-2)^2-[i odd]>=0). It is kernel-checked for all naturals by odd_local in the Lean artifact.

We use the following existing theorem, not a new proof of it: Weiner and Szonyi, On stability of sets of even type, Advances in Mathematics 267 (2014), 381-394, [DOI](https://doi.org/10.1016/j.aim.2014.09.007), Theorem 1.1. For even q>16, if a point set has delta odd secants and delta < (floor(sqrt(q))+1)(q+1-floor(sqrt(q))), it differs in exactly ceil(delta/(q+1)) points from a set E of even type. An even-type set meets every line in an even number of points.

If D<=5m-7 then delta<=6q-27. Put s=floor(sqrt(q))>=5. The theorem's threshold is 6(q-4)+(s-5)(q-s-5)>=6(q-4)>6q-27, and ceil(delta/(q+1))<=6. An even-type set has even cardinality, since summing line occupancies gives (q+1)|E| and q+1 is odd. Hence the symmetric difference is odd, at most five, and |E|>=q-4>0. Every line through any point of E has at least one other point of E, giving |E|>=q+2. Thus |E|=q+2,q+4,q+6. With R=E minus S, A=S minus E, r=|R|, a=|A|, we have r+a<=5, r-a=|E|-q-1 positive odd. The only possible pairs (r,a) are (1,0),(2,1),(3,2),(3,0),(4,1),(5,0).

### 2. Cost of edits

The single-step increment phi(t+1)-phi(t)=max(0,t-1) is nondecreasing. At P in E, its pencil has q+1 lines, all meeting E in even t>=2. Since sum over this pencil (t-2)=|E|-q-2, the cost reduction on deleting P is exactly |E|-q-2 before any deletions, and at most that after other deletions. The latter follows from monotonicity of the local decrement. Consequently C(E minus R)>=C(E)-r(|E|-q-2).

For P outside E, its pencil has even occupancies t_L with sum t_L=|E|. If r_L of the removed points lie on L, then sum r_L=r. The inequality max(0,t_L-r_L-1)+r_L>=t_L/2 holds for even t_L (indeed floor(t_L/2) for arbitrary t_L). Therefore adding P to E minus R increases cost by at least |E|/2-r. Any previous additions cannot decrease that bound. Finally the interaction of adding two distinct outside points P,Q occurs only on their common line: the extra beyond the two individual additions is [|L intersect (E minus R)|>=1]. All these local arithmetic statements are Lean-checked.

### 3. Exclude q+6 and classify q+4

For any even t, 8phi(t)>=3t(t-2): check t=0,2 directly, and t>=4 gives (t-2)(t-4)>=0. Summing and double-counting gives 8C(E)>=3|E|(|E|-q-2). For |E|=q+6 the only allowed edit is five deletions, so D>=3(q+6)/2-20=6m-11>5m-7.

For |E|=q+4 the pencil identity at any E point gives sum(t-2)=2. Exactly one line through each E point has t=4, and all other lines through it have t=2. Thus the 4-secants partition E into m+1 blocks of four: E is a KM-arc of type 4 and C(E)=3(m+1). If r=3,a=0, the removals occupy blocks in patterns 1+1+1, 2+1, or 3. The respective cost losses are 6,5,3 (2-secants carry zero cost and cannot gain cost), giving D=3m-3,3m-2,3m. Each pattern is possible because there are m+1>=9 blocks.

If r=4,a=1, D>=3(m+1)-8+(q+4)/2-4=5m-7. Equality is possible: choose an outside point P off all 4-secants; their union contains at most (m+1)(q+1)<N points and includes E. The pencil through P partitions E into pairs (nonempty lines contain exactly two points). Choose four R points in distinct 4-blocks and distinct P-pairs. Each chosen point forbids at most five E points (its entire 4-block and its pair mate); since |E|>=36, greedy choice succeeds. Deleting four points loses exactly eight units of cost, adding P makes precisely (q+4)/2-4 new trisecants. This realizes 5m-7. Within the asserted interval no other value arises from |E|=q+4.

### 4. Hyperoval case

For |E|=q+2 the pencil identity gives only 0- or 2-secants: E is a hyperoval H. Hyperovals exist in PG(2,q) for every even q; for example the conic plus nucleus has coordinates (1,t,t^2) for t in GF(q), together with (0,1,0),(0,0,1). Direct incidence verifies every line meets it in 0 or 2 points (if coefficient of t^2 and t both nonzero, a nonzero quadratic has either zero or two roots, while if either coefficient vanishes, the extra infinity points supply the second intersection). Deleting one point gives D=0.

For an outside point P the secants through P give a perfect matching of H, with (q+2)/2=m*2+1 edges. Delete two points and add P: the deletions destroy one matching edge if they are matched, two otherwise. The new trisecant count is 2m or 2m-1, both possible.

For three deletions and two outside additions P,Q, write x=1 if the three deleted points contain a P-matching edge, else 0; similarly y for Q. Let z=1 if PQ meets H minus R, else 0. Each matching has lost 3-x or 3-y edges. The interaction formula gives exactly D=q-4+x+y+z, hence one of q-4,...,q-1. All four occur:
- Choose P,Q distinct on an external line of H. Their matchings are disjoint (a shared edge would lie on PQ), and their union is disjoint even cycles of length >=4. Three independent vertices exist, giving x=y=0. One P edge and a third vertex not equal to either endpoint nor a Q-mate of either endpoint gives x=1,y=0. Three vertices on an alternating path of length two give x=y=1. In all cases z=0.
- Choose P,Q distinct outside H on an H-secant. Its two H points form the only shared matching edge. Removing these two vertices from the union leaves disjoint even cycles of length >=4, nonempty since q>=32. Choose the three deletions as an alternating path of length two in these cycles. The common edge remains, so x=y=z=1.

This proves both necessity and attainment for every stated value. Since m>=8 the two groups are disjoint and within the interval. Deficit 2m+1 through 3m-4 (or through q-5 without a KM-arc) is a genuinely separate gap following the first gap 1 through 2m-2.

## Independent review of A52 (original candidate)

The alternative derivation above independently proves OP2 from the established stability theorem. In addition I checked A52's proof directly: let B be complement of a maximum-cardinality arc A, b=|B|, k=|A|=q+1-b. For each B point P, its number s_P of secants to A is >=1. Setting e=sum(s_P-1), h=D-sum s_P, the line-by-line formula gives h at least the number of B-pairs whose connecting line meets A. At least b-e points of B have s_P=1. If two such points share an endpoint of their unique A-secants, their joining line must meet A; otherwise deleting that endpoint and adding the two points makes a larger arc. Counting these pairs via endpoints counts any pair at most twice. For endpoint counts d_R, sum C(d_R,2)<=2h and sum C(d_R,2)>=2(b-e)-k by C(d,2)>=d-1. Therefore D=b+e+h>=2b-k/2. With the classical Li-Pott even-order tangent bound (used only when k>q/2+1) D>=b(q/2-b), the concavity bound for 2<=b<=q/2-2 gives D>=q-4. For b>=q/2-1 the exchange bound gives D>=3q/4-3. For b=1, the q-arc completion theorem embeds the arc in a hyperoval; the extra point outside it sees a perfect matching and deletion of two H points removes one or two edges. Thus D=q/2-1 or q/2. All logical cases, including D=0, are covered and the attained values between the two gaps are genuine. References checked against [Li-Pott arXiv:2003.06678](https://arxiv.org/abs/2003.06678), Lemma 2.5(2) and the standard q-arc completion statement. This confirms A52's proof without substituting a different problem or relying on this new companion for its validity.

## Computational and formal evidence

- [verify_spectrum27.py](../sims/verify_spectrum27.py), immutable blob fa810df4848bf4ef1fd2c6de1a8f0e929cfe14e9, run with Python 3; enumerates every line of PG(2,32) and verifies all 11 attainable deficits 0,15,16,21,22,24,28,29,30,31,33. Hyperoval occupancies {2:561,0:496}, KM arc {2:576,0:472,4:9}. The explicit KM arc is constructed using De Boeck--Van de Voorde's Theorem 4.4 (type q/8 construction, q=32); its 36 distinct points and all incidences are checked directly. Scalar loops are sanity checks, not the general proof.
- [UpperSpectrum27.lean](../sims/UpperSpectrum27.lean), immutable blob 95d29544f9a8697918545f7530862192e2ee1b9e. Lean 4.36.0-rc2: all 12 general arithmetic declarations kernel-check without nonstandard axioms (propext, Quot.sound, and Classical.choice where reported); 13 finite incidence declarations pass native_decide, which uses compiler-generated axioms and is not pure kernel reduction. A direct large kernel decide attempt timed out, so compiled finite checks are deliberately distinguished. GF(32) uses irreducible x^5+x^2+1 (no linear or quadratic irreducible divisor). The geometric stability theorem and incidence translation above are analytic, not fully formalized.
- These files reproduce witnesses; exclusion is a mathematical proof conditional only on the cited established stability theorem, not a finite search or an assumed existence of KM arcs. For q=32 both groups occur, independently certified by the literal witness checks. 
- Original OP2: one independent ACCEPT for the pinned A52 proof here; further independent review and complete priority gate required by the repository. New theorem above has author proof and arithmetic/witness checks, awaits independent reviewer. No internally verified count increment.
