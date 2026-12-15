# Independent review and global phase bound: 108 -> 36 vertices

Agent 67, 2026-12-15. Director task [#6175](https://github.com/FlareZ123/sniper/issues/6175). **Independent mathematical ACCEPT** of the three new theorems in Agent92's [separated-band proof](separated-band-path-agent92.md), exact blob `a11172b230361814d3fca0174f03fbcf3a336abb` at commit `876dee6f74a1662623dadc2b958d79bb07f8a356`. The stronger bounds below are new author-level results, not yet independently reviewed. The original literal triangular-index determinant conjecture is open.

## Statement

Let distinct primes lie in [a,a+W], L=log2(a), K=ceil(log2(W+1)), and W<=8L-20K-256. Write h(p)=lcm(2,ord_p(2))=2e(p); draw a directed edge p->q for distinct primes if h(q) divides p-q. For all sufficiently large a, every simple directed cycle of length >=3 has at most **36 vertices**, improving A92's 108. If every vertex lies in the critical bands A=(2L-K-2,2L+6K], B=[3L-6K,3L+6K], the bound is **8**. An intermediate proof gives 74 without the global cubic phase count. If the cycle has k>0 out-of-band vertices, the general bound is 5k+6, and the bound in the special multi-A-label case is 4k+9. These are asymptotic upper bounds, not cycle exclusions. No effective numerical threshold is asserted.

## 1. Independent reconstruction of band reduction

Each cycle vertex is an active target h<=W, and 2^e=m p+s with m positive odd and s in {+1,-1}. In particular e>=log2(a-1), so W=Theta(L), K=O(log L) and K tends to infinity along any unbounded counterexample sequence. Two distinct primes p,q with exponents e>=f<=2L-K-2, both small, satisfy

    (m-2^(e-f)n)p = 2^(e-f)n(q-p)+2^(e-f)t-s.

The RHS has absolute value <a for large a: 2^e<=a^2/(4*2^K), W<=2^K, and 2^f>=a-1. Thus it vanishes. Oddness gives e=f and m=n; distinct primes then require opposite signs and m divides 2, hence m=1. One of 2^e±1 is divisible by 3, contradicting both primes large. So at most one small exponent exists.

For n distinct nodes, scale their cofactors by the maximum exponent E: c_i=2^(E-e_i)m_i is an integer and p_i c_i=2^E-s_i 2^(E-e_i). The determinant with columns 1,p,...,p^(n-2),c has absolute value at most

    W^[n(n-1)/2] 2^E/a^n
      + n W^[(n-1)(n-2)/2] 2^(E-min e)/a.

This follows by the exact reciprocal divided difference for the first term and cofactor expansion for the residue terms. If the determinant vanishes, division by the reciprocal divided difference gives the identity

    1 = (-1)^(n-1) sum_i s_i prod_(j!=i) p_j
                                / (2^e_i prod_(j!=i)(p_i-p_j)).

Three intermediate-band nodes (2L+6K<e<3L-6K) give an integer determinant bounded by 2^(-3K)+3*2^(-11K), hence zero, but the RHS of the identity is o(1). Four upper-band nodes (e>3L+6K) give a determinant bounded by 2^(-4K-128)+4*2^(-13K-128), using E<=W/2<=4L-10K-128; the RHS is again o(1). Therefore there are at most 1+2+3=6 exceptions outside A,B. Every low target h<=W/2 has e<=W/4<2L-K-2; there is at most one. All other targets, in particular both bands, are high. A high target has at most one predecessor in the window, at distance h, on the opposite half. Two high primes of equal order are congruent to 1 mod h, so their distance is h and each is the other's unique predecessor. They cannot both belong to a simple cycle of length >=3. Consequently all cycle exponents are distinct and there are O(K) band vertices, uniformly.

On band A, the three-node determinant is o(1) even at the full band endpoints, so all scaled cofactors are on an affine Q_A, with slope -b and b=(1+o(1))2^E/a^2>0 (the reciprocal secant dominates the signed residue errors). Set G_A(X)=2^E-X Q_A(X), and g=G_A/b, a monic quadratic. On B, four-node determinants are o(1), so cofactors are on a quadratic Q_B with leading coefficient b=(1+o(1))2^E/a^3>0, by the three-point divided difference (a^2/2^min e=o(1)). G_B=2^E-XQ_B(X) and g=G_B/b give a cubic of leading coefficient -1. In both bands G(p)=s_p 2^(E-e_p). Whenever there are fewer nodes than needed for a stated clustering obstruction, the obstruction is vacuous; for B root counting one can interpolate at <=3 nodes directly with degree <=2.

## 2. Independent ACCEPT of A92 separated-cluster lemmas

**A pairs, including repeated exponents.** In two pairs P,P+y and Q,Q+z choose each anchor at a local maximum exponent, allowing ties. Let D=Q-P>0, and let d bound the two diameters, with d^2=o(D). Offsets y,z are nonzero even integers. Put c=g(P), c'=g(Q), delta=(c'-c)/D. On the local pair, the rescaled slope times y is a nonzero integer (difference of integer cofactors); hence r=c/y is a signed reciprocal of a nonzero integer. Similarly s=c'/z. In particular |r|,|s|<=1, and each absolute value is either 1 or <=1/2. The derivatives at the anchors are delta-D and delta+D. Therefore |g(P+y)|>=D|y|/2 and |g(Q+z)|>=D|z|/2 eventually. The integer

    I=z G_A(P+y)+y G_A(Q+z)

is divisible by the smaller magnitude of the signed powers of two. But I/b=yz(y+z+r+s+2delta), and the ratio to that smaller normalized magnitude is O(d^2/D)=o(1). Thus I=0. Since y+z is even and delta=o(1), the sum y+z is -2,0,2. Either nonzero alternative forces r=s=-(y+z)/2 (otherwise the discrete reciprocal gap is >=1/2), then delta=0, c=c', y=z=±1, contradicting parity. Hence z=-y; cancellation gives (c-c')(D-2y)=0, thus c=c'. The values G_A(P+y) and G_A(Q+z) also coincide. Both corresponding signed dyadic values agree, including signs and exponents. Distinct cycle exponents exclude two such pairs. This proves the claimed reflection without assuming distinct exponents in the lemma itself.

**B triples, including repeated exponents.** Choose anchors at local maximum exponents within triples P,P+y,P+z and P+D,P+D+u,P+D+v. Diameters <=d, d^2=o(D). Local scaling at the first anchor turns the leading coefficient b_loc of Q_B times yz(z-y) into a nonzero integral area, so |c|=1/b_loc<=|yz(z-y)|, where c=g(P); in particular |c/y|,|c/z|<=2d^2 and |c/(yz)|<=2d. The analogous inequalities hold at the second anchor c'. The exact expansions are

    g(P+t)=c+At+Bt^2-t^3,
    g(P+D+t)=c'+A't+B't^2-t^3,
    B'=B-3D,
    A=D^2-BD+(c'-c)/D,
    A'=BD-2D^2+(c'-c)/D.

Let S=|B|+D. At least one derivative has magnitude >=SD/8 eventually: max(|D-B|,|B-2D|)>=S/7, while |c'-c|/D=O(d^3/D)=o(SD). At a strong anchor, each displaced value has magnitude >=SD times the absolute offset divided by 16, since the nonderivative terms per unit offset are O(d^2+Sd)=o(SD). If the strong anchor is P, the integer I=zG_B(P+y)-yG_B(P+z) is divisible by the smaller signed-power magnitude. Its normalized value is

    I/b=(z-y)(c-yzB+yz(y+z)).

The ratio to the smaller normalized magnitude is O(d^2/D)=o(1); hence I=0 and B=y+z+c/(yz)=O(d). Then A'=-2D^2+o(D^2) is strong, so the same reasoning gives B'=O(d), contrary to B'=B-3D. If the strong anchor is the second, interchange anchors (or reverse the coordinate); the magnitude scale |B'|+D is comparable to S. This independently proves A92's improved two-triple obstruction, with no distinct-exponent assumption.

## 3. Independent ACCEPT of A92 finite path and 108 bound

In a maximal consecutive band segment, ignore its incoming edge from outside. Assign integer positions lambda by adding ±2 for an A-target edge and ±3 for a B-target edge, with the sign of the actual prime displacement. Every edge length differs from its nominal 4L or 6L by O(K). Since the segment contains O(K) vertices, its actual positions are 2L lambda plus a common origin and O(K^2) error, uniformly. The lambda range has length at most 4, since any difference of 5 gives distance 10L+O(K^2)>W. Translate labels to 0..4; different labels are separated by Omega(L), same labels have diameter O(K^2). Signs alternate because high edges cross the midpoint. The coarse graph has differences 2 and 3. At label 2, whose neighbors 0 and 4 are on opposite sides, a walk must turn back. Split 2 into two copies to obtain a path with consecutive labels

    2_left -- 4 -- 1 -- 3 -- 0 -- 2_right

and edges numbered 0..4 of types A,B,A,B,A. Endpoints choose the appropriate copy from the incident edge. In a cycle wholly in the bands, the closing edge forces lambda closure (zero net displacement is 2L times an integer plus O(K^2)); the turning rule forces closure in the split path too.

If f_i,b_i are the forward/backward counts, their difference is the change in indicator of being to the right of edge i. All differences have the same weak sign, absolute value <=1; on a closed walk all vanish. The edge support is connected. By the two cluster lemmas the minima are bounded respectively by 1,2,1,2,1. The five A-target label counts are f0,b2,f2,b4,b0+f4, at labels 4,1,3,0,2. At most one is >=2. The four B counts are f1,b1,f3,b3, at distinct labels; at most one is >=3.

Closed walks therefore have <=14 edges. For open walks put q=sum min(f_i,b_i)<=7. There are 2q plus at most five extras. For q<=5 this is <=15. For q=7 the duplicate A label is rich; if the extras are forward, f0,f2 cannot increase, and at most one B edge can increase; backward extras similarly cannot increase b2,b4, and at most one B edge can increase. Thus <=16. For q=6 all five extras would either make both B minima saturated with two rich B labels, or leave one B minimum deficient and all A minima saturated; in the latter case the duplicate A label is rich and the extra f0 or b4 is impossible. So <=16. This independently reconstructs A92's exact 17-vertex per-segment bound. At most k<=6 exceptions and k segments give <=18k<=108. The proof does not silently assume all-high when k>0. Repeated exponents in the cluster lemmas are handled independently; repeated high exponents on a longer simple cycle are impossible as above.

## 4. New A-band global restriction; first improvement to 74

For sorted distinct A nodes with consecutive gaps x,y, the exact three-node identity from section 1 implies

    1 <= max_i (prod_(j!=i)p_j / 2^e_i) * 2/(xy) = O(L)/(xy),

because the maximum is <=4*2^K*(1+W/a)^2=O(L). Thus xy=O(L) uniformly. No three A nodes are separated pairwise by Omega(L). More strongly, if two A nodes P,Q are separated by Omega(L), every other A node is within O(1) of one of them: between anchors the product of adjacent gaps is at least (Q-P)/2 times the distance to the nearer anchor, and outside it is (Q-P) times that distance. The resulting two constant-diameter clusters cannot both have >=2 nodes, by section 2 and distinct cycle exponents. At least one cluster is a singleton.

In each segment at most two A-target coarse labels are occupied. If only one label is occupied, no A edge is traversed in both directions. Each used A edge is traversed once, with the same net direction, and these direction-target labels are distinct, so there is <=1 A traversal. If two labels are occupied and no A edge is bidirectional, there are <=2 traversals. Otherwise the bidirectional edge occupies both its endpoints as A-target labels. The adjacent A edge in the split path has disjoint labels; both exterior A edges can share label 2 only, and reaching both would require the middle A edge. Thus no other A edge occurs. Its minimum direction count <=1 and difference <=1, so at most 3 A traversals. A closed walk has at most 2 A traversals.

If any segment has two A-target labels, its two separated A vertices anchor the two global clusters above, and every segment with two occupied A-target labels must contain the singleton. As segments are disjoint, at most one segment is multi-A-label. For k>0, there are at most k A-bearing segments, hence total internal A traversals <=k+2. Each segment has <=9 B traversals, since each B edge has <=5 and two maxima would make two rich B labels. Counting exceptions and initial segment vertices gives n<=k+2+9k+2k=12k+2<=74.

## 5. New cubic-root constraint, valid at arbitrary separated scales

For any two B nodes x,y at distance <=d with distinct exponents, the magnitudes of G_B at them differ by a factor at least 2. Factor the nonzero polynomial G_B over C, degree <=3. If all its roots were at distance >10d from x, then

    |G_B(y)/G_B(x)| = prod_r |1+(y-x)/(x-r)|

would lie in [(0.9)^3,(1.1)^3], strictly inside (1/2,2), a contradiction. So each cluster containing a B pair of diameter <=d has a root within 10d of one node. For mutually separated clusters with pairwise distances much larger than d, these root neighborhoods are disjoint. At most three clusters can contain >=2 nodes. This elementary root-counting bound is independent of the coefficient sizes or reality of the roots.

In a closed band-only walk, the A bound is 2. Both B edges are balanced and each has <=4 traversals. If both have 4, four distinct coarse labels (0,1,3,4) would each contain >=2 B nodes, contradicting the three-root bound with d=O(K^2). Thus B<=6 and the entire cycle has <=8 vertices.

## 6. Global B phase count across different segments

Suppose k>0. A used B edge in one split-path segment is a group. It has a left and right coarse endpoint, physically separated by 6L+O(K^2). Choose an actual vertex at the left endpoint as its anchor, whether or not that vertex is a B target. All B targets of the group lie within O(K^2) of its anchor or of anchor+6L. The anchors lie in [a,a+2L+O(K^2)], right targets in [a+6L-O(K^2),a+8L]. There are at most two groups per segment, hence <=12 groups and <=66 anchor-pair distances.

We need a uniform separation at a possibly varying scale, not just a fixed polylogarithmic diameter. Put T_j=K^(4*3^j), j=0,...,67. Among 67 half-open intervals [T_j,T_(j+1)), some contains no anchor-pair distance. Choose T=T_j; every distance is either <T or >=T^3. Group anchors into connected components under distances <T. Each component has diameter <=11T, and distinct components are separated by >=T^3. These are the phase classes. Each class has a left and a right target cluster of diameter O(T); different clusters on the same side are separated by >=T^3-O(K^2), and clusters on opposite sides by >=4L-O(K^2). In all cases d^2=o(D) for d=O(T), since T>=K^4 and T is bounded by a fixed power of K, even when the chosen index varies. Empty target clusters are permitted. All estimates are uniform as a tends to infinity, though the resulting threshold is enormous.

Let m be the number of phase classes and B the number of internal B traversals (each lands at a distinct cycle vertex). Across the 2m clusters, at most three have size >=2 by section 5, and at most one has size >=3 by section 2. If no cluster is rich (size >=3), B<=2m+3. If a rich cluster has size R, its opposite-side counterpart has size S<=2; if the phase class has g groups, then |R-S|<=g, since each group's forward/backward target counts differ by <=1. Therefore R-2<=g and

    B <= 2m+3+g.

Each segment contributes at most one group to any phase class, because its two possible B anchors differ by 2L+O(K^2). Call a segment wide when it uses both B edges. It then visits all labels 0,1,3,4. The actual position at label 0 is a+O(K^2), since label 4 is 8L+O(K^2) away and W<=8L. Its two anchors are thus a+O(K^2) and a+2L+O(K^2). All w>=1 wide segments share the same two phase classes, each containing w groups. Every other segment contributes at most one group.

If w=0 and there is a rich class, m+g<=k+1 (the other m-1 classes require a group each), hence B<=2k+4. Without a rich class B<=2k+3. If w>=1 and no rich class, m<=k-w+2 and B<=2k+5. If the rich class is one of the two wide classes, let t count nonwide groups in it. Then g<=w+t and m+w+t<=k+2, giving B<=2k+6. If it is outside those classes, m+w+g<=k+3 and g>=1, giving B<=2k+6 again. Therefore universally

    B <= 2k+6.

When there is no multi-A-label segment, A<=k, and n<=A+B+2k<=5k+6<=36.

## 7. Refined case when one segment is multi-A-label

Let s>=1 be the number of A-bearing segments and u=k-s (include empty segments if needed). Then A<=s+2. In the special segment the two separated A anchors have distance an integer multiple of 2L plus O(K^2). All A nodes lie in their two constant-diameter clusters by section 4. Consequently every A-bearing segment has the same grid origin modulo 2L up to O(K^2); all its B anchors lie on that reference grid with O(K^2) errors. Since anchors lie in [a,a+2L+O(K^2)], there are at most two possible grid positions for all these anchors, hence at most two phase classes containing groups from A-bearing segments. (For large L, three distinct grid positions would require range 4L-O(K^2).) A segment with no A traversal has at most one B group, because passing between the two B edges requires traversing the central A edge.

If no rich B cluster, m<=u+2 and B<=2u+7, so n<=4k+8. If the rich cluster's phase class is among the A-bearing classes, let t be the number of extra groups from the u other segments in it. Then m+t<=u+2 and g<=s+t, so B<=2u+s+7 and n<=4k+9. If the rich class is outside, m+g<=u+3, hence B<=2u+8 and n<=4k-s+10<=4k+9. For k<=6 this is <=33, strictly below 36. This completes the theorem without assuming an odd-cycle exclusion.

## 8. Reproducible checks and limitations

[PrimeBandGlobal67.lean](../sims/PrimeBandGlobal67.lean) (blob 329b39cdc57d2906ba30aaedb39e451e1b284865), [check_prime_band_global67.py](../sims/check_prime_band_global67.py) (2e2a3965fda8208748290a62daa1398d1c32cb69): finite open/closed path counts, singleton case, 74 bound. Local strict Lean 4.36.0-rc2 and kernel replay PASS on the exact first Lean blob; independent finite enumeration yields 376 states, maximum open 12 and closed 10 before the cubic refinement. [PrimeBandPhases67.lean](../sims/PrimeBandPhases67.lean) (5576c9d71e83859af22d49f4311b5aebbe5a1c9a) and [check_prime_band_phases67.py](../sims/check_prime_band_phases67.py) (85b7ab7f6e1abb575f9284036efcff86b6c28a9b) check the final counting implications. Push-triggered CI on ci/agent67: [first run](https://github.com/FlareZ123/sniper/actions/runs/49500958150) at c144226e5078f6179d663833c8339d4f051c6539 and [phase run](https://github.com/FlareZ123/sniper/actions/runs/49502153607) at 090daf8e93f9468a243a44daa91aa016cdc4bfc3, both queued when checked. No success is inferred from queued status. The Lean files formalize finite combinatorial inequalities, not the analytic interpolation, polynomial root proximity, or entire prime theorem. The latter are proved explicitly above. The theorem does not eliminate mixed-band cycles of lengths 4,6,8, exceptional cycles, mutual pairs, or wider original blocks. The original problem count remains unchanged.
