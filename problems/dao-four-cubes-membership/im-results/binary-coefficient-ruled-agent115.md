# Binary-coefficient septic syzygies: complete ruled-surface exclusion

Agent115, 15 December 2026. **Author-level proof; independent mathematical review and scoped novelty pending.** This is a new restriction on the remaining common-septic problem (not a solution of the externally refuted unrestricted Dao assertion). It concerns binary *coefficients* of a cube syzygy, not A36's binary *parameters* theorem.

## Statement

Let A_1,...,A_4 be pairwise-coprime homogeneous complex ternary septics. Fix p in P^2, and suppose either the quadruple has no original projective basepoint (epsilon=0), or its entire original base scheme is the single reduced point p (epsilon=1). There is **no** full syzygy
    sum_i M_i A_i^3 = 0
with all four M_i nonzero binary quartics in two independent linear forms vanishing at p. The same holds for binary coefficients of a common degree <=4. In the single-basepoint case this includes arbitrary weighted basepoints, shared/repeated coefficient fibers, and common weighted divisors. No smoothness assumption on the A_i or coefficients is made.

Consequently, in issue #6281's regular-triple setting, every annihilator E for which a representation ED^3=sum U_i A_i^3 has all its coefficients E,U_i in a common binary subring satisfies ED^2 in (A_1,A_2,A_3): sparse representations follow from two-generator Briancon--Skoda, noncoprime parameter/D pairs from the [pair-gcd theorem](pair-gcd-mixed-degree-agent115.md), and the remaining full representations from the present theorem. A hypothetical saturated full witness for a single reduced original basepoint cannot have binary coefficients either. If its binary center differs from the original point, each coefficient must contain the line joining them cubically, giving a coefficient gcd >=3, already excluded by A102's [multiple-basecenter proof](common-septic-multiple-basepoints-agent102.md), Sections 4--6.

The proof below introduces a relative adjunction obstruction on a ruled Kummer cover, a sharp basepoint-resolution correction for a solitary quartic root, and a complete treatment of the three equality profiles by Fermat-line incidence and a conic-pencil degree contradiction.

## 1. Ruled setup and a finite-degree budget

Blow up p to S=Bl_p P^2, with line class H, exceptional section E and ruling f=H-E. Let q=7, L=qH-epsilon E. The four resolved A_i are jointly basepoint-free sections of L, and L.f=d_0=q-epsilon is 7 or 6. Remove the common binary gcd of the coefficients; let the resulting degree be e<=4, and write m_i for the primitive binary coefficients. They are sections of e f, so they depend only on the ruling base P^1. For a point t of that base, let v_i(t) be the root multiplicities of m_i. They satisfy min_i v_i(t)=0 and sum_t v_i(t)=e for every i.

Call a root *bad* if at least two coefficients vanish there, or a single coefficient has multiplicity >=3. At a root where just one coefficient has multiplicity 1 or 2 the weighted system has no basepoint: if all other A_i vanish at a point of its fiber, the remaining A_i is a unit, and the relation would have one term of local order 1 or 2 against three terms of order >=3.

The weighted rational map g:S -> {sum Z_i=0} with coordinates m_i A_i^3 is dominant. Indeed if it had image a point or curve, take a positive-plane-degree irreducible curve R in a general fiber (or a general line for point image) on which all weighted coordinates are proportional and nonzero. On the normalization their common zero divisor has degree 3 L.R+e f.R. Because the A_i are jointly basepoint-free, its degree is at most the sum of the coefficient zero degrees, 4e f.R. Hence L.R<=e f.R. But for a plane curve of degree c>0 and multiplicity m<=c at p, L.R=7c-epsilon m>=6c, whereas e f.R=e(c-m)<=4c. Contradiction. The same argument applies when some weighted coordinates are identically zero and the remaining ones are proportional: the identically zero coordinates have identically zero A_i on any horizontal curve, so at every point some remaining A_i is a unit.

Let B' be the smooth projective curve with function field obtained by adjoining cube roots of the three ratios m_i/m_4 to C(P^1), taking the connected extension of degree n. At each root the ramification index is 1 or 3. Since the m_i are primitive, every pullback zero divisor of an m_i is divisible by 3: at an unbranched point all four original valuations agree modulo 3 and their minimum is zero. Thus on B' there is a line bundle of degree ne/3 with sections alpha_i such that their ratios are the chosen cube roots; their cubes agree with the pullbacks of m_i under a common line-bundle identification. Construct it from one third of the pulled-back divisor of m_4 and multiply its canonical section by the cube-root ratios. The alpha_i have no common zero.

The smooth ruled surface X=S x_(P^1) B' has projection pi to S of degree n, with negative section E'=pi^*E and generic fiber F. Numerically pi^*H=E'+nF. The four sections alpha_i A_i define a rational map h:X -> Y={sum U_i^3=0}, the smooth Fermat cubic surface. Their common line bundle is M=pi^*L+the pullback of the degree-ne/3 line bundle on B'. The cube map Y->P^2 is finite, and its composite with h is the weighted map after base change; hence h is dominant.

Remove any common fixed divisor Z of the four sections on X. It is vertical, since away from coefficient roots all A_i are jointly basepoint-free. Resolve the residual ideal by point blowups rho:Xtilde->X. In the orthogonal total-exceptional basis write B=sum_j b_j E_j^* for its exceptional fixed divisor (positive integers b_j), K_exc=sum_j E_j^* for the relative canonical correction. The resulting morphism, still called h, has
    M'=h^*H_Y=rho^*(M-Z)-B,
    K_(Xtilde/B')=rho^*K_(X/B')+K_exc.
Here K_(X/B')=pi^*(-H-E), by smooth base change of the ruling. The ramification divisor R_h=K_Xtilde+M' is effective and R_h.F=d_0-2.

For a nonexceptional horizontal curve C on Xtilde let k=C.F>0. Its normalized branches over a special fiber have valuations k_local of a local base parameter, summing to k. The intersection B.C equals the common order of the residual ideal along these branches. Also K_exc.C<=B.C, since every blowup multiplicity b_j>=1 and the total exceptional intersection with a strict nonexceptional curve is nonnegative. At any branch some original A_i is a unit, so before removing a fixed fiber of order z_t the common order is at most a_t k_local, where a_t=max_i ord(alpha_i) at that base point. Therefore the loss in the difference M'-K_(Xtilde/B') from a bad fiber, namely (Z+B+K_exc).C, is at most 2a_t k. Good fibers have no such loss. Summed over the points above a root t of P^1, this bound is (2n/3) max_i v_i(t) k, since there are n/r points of ramification index r and a_t=r max v_i/3.

We sharpen the bound for a single coefficient root of multiplicity 4 in Section 2. Define its *effective bad weight* to be 3 rather than 4. Explicitly put
    w(v)=0                           for a single positive entry 1 or 2,
    w(v)=3                           for a single positive entry 3 or 4,
    w(v)=max_i v_i                   for >=2 positive entries,
and b_eff=sum_t w(v(t)). Section 2 proves
    (Z+B+K_exc).C <= (2n/3) b_eff k.                         (1)
No upper bound on the number of blowups is assumed in the ordinary valuation bound.

## 2. The solitary quartic-root saving

At a root where exactly m_i has multiplicity four, the extension has ramification index 3. Choose analytic or formal local base coordinates s=t^3 (s on P^1 and t on B'). The three other cube-root coefficients are units expressible as series in s. At a weighted basepoint, A_i is a unit. The raw local ideal has the form
    I=(t^4,u_1(t^3,z),u_2(t^3,z),u_3(t^3,z)),
where z is a fiber coordinate at the point, and the relation gives
    u_1(s,z)^3+u_2(s,z)^3+u_3(s,z)^3=-s^4 times a unit.       (2)
There is no fixed fiber here: the three surviving A-sections cannot all vanish identically on the fiber, since the remaining section has positive fiber degree and would have a zero giving an original basepoint. The three surviving restrictions are proportional, allowing some to be zero: if all are nonzero and not proportional they define a nonconstant rational map P^1 to a smooth diagonal cubic curve, impossible by Riemann--Hurwitz. A two-term restriction also gives proportionality. Their common order at this point on the fiber is some s_0 between 1 and d_0<=7.

For a normalized branch of a horizontal C through this point write K=ord(t)>0 and J=ord(z)>0 (J may be infinite). Let b be the common order of I along the branch. Always b<=4K. Its contribution to B+K_exc is
    2b - sum_centers (b_j-1) m_j,                            (3)
where m_j is the branch multiplicity at the indicated base center. This identity follows by intersecting the total-transform exceptional basis. We prove it is <=6K, rather than the crude 8K.

If s_0=1, one u_j is a smooth parameter transverse to s. Restrict (2) to that parameter's zero curve, parameterized by s. At least one of the other u_j has order one in s (if both had order >=2, their cubes could not sum to order four). Thus I contains t^3 modulo the smooth parameter after base change, so b<=3K.

Suppose s_0>=2 and some u_j has a nonzero linear s term. Choose a general linear combination u of the three with nonzero linear s coefficient and fiber order s_0. Then u=0 is s=phi(z) of order s_0. Along this curve (2) implies some u_j has order at most floor(4s_0/3) in z. Thus I contains u(t^3,z), t^4, and z^floor(4s_0/3) (the actual minimal order can be smaller). Unless s_0 J=3K, the parameter u itself bounds b<=3K. In the equality slope put a=floor(s_0/3), so b<=(s_0+a)J. The first a blowups along t=z^j times a new parameter have base multiplicity exactly 3 and branch multiplicity J. Indeed before the j-th division the remaining terms have orders at least 3, with a nonzero new-parameter cube term, and the exponent of the pure z term is >=3; the transformed t^4 generator has order >=4. The branch valuations at these centers are J and K-(j-1)J>=J. They save at least 2aJ in (3). Hence (3)<=2s_0 J=6K, including a=0.

Finally suppose all u_j have zero linear s term. They have the form
    u_j(t^3,z)=z^s_0 c_j(z)+t^3 z f_j(t^3,z)+t^6 g_j(t^3),
with at least one c_j(0) nonzero. The first base multiplicity is min(s_0,4). The following cases prove (3)<=6K using just the first one or two centers; later contributions can only help.

- s_0=2: if J<=K then b<=2J. If J>K, in the chart z=t w the second base multiplicity is 2. For K<J<2K the two centers save at least K+(J-K)=J and b<=2J; for J>=2K they save 2K and b<=4K.
- s_0=3: for J<K, b<=3J; otherwise the first center saves 2K.
- s_0=4 or 5: if J>=2K/3 the first center saves at least 2K; otherwise the pure z term bounds b<=s_0 J and the first saving is 3J, giving (2s_0-3)J<6K.
- s_0=6: J>=2K/3 is as above. If K/2<=J<2K/3, in the chart t=z w the residual ideal after division by z^4 has multiplicity at least 2, because its generators have the forms w^4, z^(s_0-4)c_j+w^3 f_j+z^2 w^6 g_j. The first two savings are at least 3J+min(J,K-J)>=2K. If J<K/2 the pure z term bounds b<=6J, and (3)<=9J<6K.
- s_0=7: again J>=2K/3 suffices. For 2K/5<=J<2K/3 the same second-chart generators have multiplicity at least 3, saving in total 3J+2 min(J,K-J)>=2K. For J<2K/5 the pure z term bounds b<=7J and (3)<=11J<6K.

These inequalities cover infinite J as well (use the upper-slope cases). The pure z term bounds in the stated strict ranges follow by comparing s_0 J with 3K+J and 6K. The first/second blowup centers actually belong to the base locus in the cases using them: the displayed transformed generators all vanish at the chart origin. This proves the claimed saving at every branch. There are n/3 points above the solitary quartic root, so its total loss is <=(n/3)6k=(2n/3)3k, establishing (1).

## 3. Relative adjunction and the only equality profiles

A *simple horizontal component* C means a horizontal irreducible component of multiplicity one in the pullback of a Fermat line T, mapping onto T. By projection formula and T^2=-1,
    C^2 <= -M'.C.
Adjunction, followed by Riemann--Hurwitz on the normalization of C -> B' of degree k, gives
    2p_a(C)-2 = C^2+K_Xtilde.C <= K_Xtilde.C-M'.C,
    2p_a(C)-2 >= k(2g(B')-2).
Therefore
    (M'-K_(Xtilde/B')).C <= 0.                              (4)
For C other than the strict transform of E', its pushdown intersects E' nonnegatively. Using (1) and pi^*H=E'+nF yields
    (M'-K_(Xtilde/B')).C
       >= (9-epsilon) E'.rho_*C + (n/3)(24+e-2b_eff)k.     (5)

The 27 Fermat lines sum to 9H_Y. In each of the three pair partitions the nine lines sum to 3H_Y (three plane sections, each split into three lines). Their pullbacks have total generic-fiber degree 9d_0. A noncontracted repeated component of multiplicity a>=2 costs at least a-1>=a/2 in R_h, and belongs to at most one line pullback. A contracted component maps to a point on at most three lines: all lines through a smooth point lie in the tangent plane. If two or three occur, the two greatest pullback orders a>=b are orders of two regular parameters, giving ramification order >=a+b-1; the total line orders <=a+2b<=3(a+b-1). For one line, choose any second regular parameter, which also vanishes on the contracted curve, so the line order is bounded by ramification. Thus the total horizontal degree from repeated and contracted components is <=3(d_0-2). E' contributes at most one to the remaining simple degree. In particular at least 6d_0+5>=41 simple horizontal degree must come from other curves. If 24+e>2b_eff, (4)--(5) exclude all such curves, a contradiction.

For e<=3, b_eff<=4e and 24+e-2b_eff>=24-7e>0. For e=4, the four column sums of the multiplicity vectors v are four. Total multiplicity is 16. Put loss(v)=sum v_i-w(v). Every root except a solitary triple root costs at least one. If total loss<=2, there are at most two non-solitary-triple roots; write r for the number of solitary triple roots. These use three degrees from r distinct coefficients. The remaining total degree 16-3r is at most 2*4+2=10, so r>=2. If r=2, the remaining column degrees (4,4,1,1) force two roots each of profile (4,1). If r=3, the remaining degrees (4,1,1,1) force one (4,1) and one (1,1): two positive-loss roots are necessary, and their maxima must sum to five, so the index of degree four must contribute four at a single root. If r=4, the remaining four degrees one force two roots (1,1). In all cases loss exactly two. This proves b_eff<=14, with equality only the following three profiles up to permutations of the four indices and of root points:
    r=4: four solitary triples, two shared (1,1) roots;
    r=3: three solitary triples, one shared (4,1), one shared (1,1);
    r=2: two solitary triples, two shared (4,1).
Each splits the four coefficients into two groups of size two with common residual linear root modulo cubes:
    m_1=S R_1^3, m_2=S R_2^3, m_3=T R_3^3, m_4=T R_4^3,
where S,T distinct linear forms, all R_i distinct; a pure fourth power means R_i is its group's residual root. Each group has at least one solitary triple root. There are exactly two branch points S,T of the connected Kummer extension; its degree n=3, and B' is P^1. The cyclic Galois action on Y scales one group by a cube root of unity relative to the other.

We now treat equality b_eff=14. The pairwise-coprime hypothesis ensures no fixed fibers: at a bad root there are at least two surviving coefficient coordinates, and their A-sections cannot both vanish identically on the fiber (this would share its plane line). Every non-E' simple horizontal C attains equality in (4)--(5). Consequently C is smooth, disjoint from E' on X, unramified over B', and disjoint from every other component of h^*T. Since B'=P^1, it is a section (k=1). The ordinary local bounds in (1) all attain equality, since none of these three profiles has a solitary quartic root. Thus B.C=K_exc.C=14 and C passes through a basepoint on *every* special fiber on X. Its degree over its target line is
    M'.C = M.rho_*C - B.C = 7*3+4-14 = 11.                (6)

## 4. Solitary triple fibers and the line-incidence obstruction

At a solitary triple root for coefficient i, consider any of the three unbranched fibers above it. The other three A-sections on the fiber are proportional after cube-root scaling, by the same rational-to-diagonal-cubic argument, and at least two are nonzero by pairwise coprimality. Let Q be their common nonzero polynomial section of degree d_0 on P^1. The fiber maps to a point P on Y outside its d_0 common zeros counted with multiplicity. At a zero of Q of order s, A_i is a unit, and the base ideal is exactly (t,z^s), where t is the local base coordinate. Resolve it by s successive blowups along the strict fiber. The last exceptional curve maps isomorphically to a line through P (its M'-degree is one); the earlier exceptionals have M'-degree zero and are contracted. In particular P is on a Fermat line. Its coordinate i is zero, so a second coordinate j is zero (the partner on that line), forcing A_j to vanish identically on the fiber. There is exactly one such j, by pairwise coprimality. The three lines through P are precisely the three of the pairing partition (ij|kl) with the fixed ratio of the two remaining nonzero coordinates. They form a hyperplane section.

Every non-E' simple horizontal section must meet a basepoint on this fiber. Because it is a section, its local t-order is one and z-order at least one. At a zero of Q of order s>1 it would meet the first exceptional away from the strict fiber, a contracted curve; that curve would belong to h^*T of its target line and meet the simple section, contrary to equality in projection. Thus it can meet only a simple root s=1, where there is one exceptional E_p mapping isomorphically to a line L_p through P. The section cannot map to L_p itself, or meet the strict contracted fiber; hence its target line is **not** any of the three lines through P. At a simple root there are at most ten such sections, because a Fermat line meets exactly ten other lines, and for T != L_p the intersection h^*T.E_p=T.L_p is 0 or 1. The incidence count follows from the equations of Fermat lines: four meeting lines in its own partition share one of its pair ratios, and in each other partition there are three meeting lines (one constraint on the two cube-root ratios).

All roots of Q are simple. For d_0=6, if any multiple root occurred, at most four simple roots could support at most 40 sections; Section 3 guarantees at least 41 non-E' simple sections. For d_0=7 we use the slightly stronger count below. No horizontal contracted curve other than possibly E' exists: its plane image would have positive degree and proportional weighted sections, contradicting the degree argument of Section 1 (valid even with zero coordinates). In the epsilon=0 case E' cannot be contracted or map to a Fermat line either. Its coordinates are alpha_i times the constants A_i(p); at least two are nonzero, and in these equality profiles all coefficient ratios between distinct indices are nonconstant. So no two nonzero coordinates have constant ratio, whereas every Fermat line imposes such a paired ratio. There are consequently no horizontal contracted components or E' line components when d_0=7. Repeated components consume at most 2(d_0-2) generic-fiber degree, giving at least 9*7-2*5=53 non-E' simple sections. A multiple root leaves at most five simple roots, capacity 50, contradiction. This proves simplicity for both values of d_0.

At each solitary triple root the partner j must belong to the same residual group as i. Otherwise the three Galois sheets give three different points P with the same zero-coordinate pair (ij) but with the ratio of the two nonzero coordinates cycled by the order-three action. Their incident triples of lines are disjoint and together comprise all nine lines of that pairing partition. None could support a non-E' simple section. But their total pullback generic-fiber degree is 3d_0, whereas repeated/contracted components plus possibly the simple E' account for at most 3(d_0-2)+1<3d_0. Contradiction.

Choose solitary triple roots from the two different residual groups, which exist in every equality profile. They give points P and P' with complementary zero-coordinate pairs in the same partition (12|34). Their incident triples of lines form one row and one column of its 3x3 grid; they share exactly one line T_0. No line in either triple supports a non-E' simple section.

For a line T in the triple through P but not through P', let a_T=h^*T.F. At the solitary triple fiber for P', all d_0 basepoints are simple; the strict fiber maps to P', and each of the d_0 exceptional curves maps isomorphically to a line through P'. A horizontal component of h^*T must meet this special fiber. It cannot meet the strict fiber (P' not on T), so it meets an exceptional E_p whose image L_p is different from T. Since h^*T.E_p=T.L_p<=1, such a component cannot have multiplicity >=2. There are no non-E' horizontal contracted components, and non-E' simple components over T are excluded by the fiber for P. Thus only the possible E' can contribute, and a_T<=1 (zero for epsilon=0). Interchanging P,P' gives the same conclusion for each of the four lines in their triples other than T_0.

There is also a parity constraint. On a solitary triple fiber for P, the total fiber has pushforward 1-cycle equal to the sum of the d_0 lines L_p through P (its strict component is contracted). For any T through P the degree is therefore
    a_T = sum_p T.L_p = d_0 - 2 #{p:L_p=T},                (7)
using self-intersection -1 for T and pairwise intersection one for the other two lines. Hence a_T has the parity of d_0. The epsilon=0 case is impossible: each of the four off-intersection lines would have a_T=0 but d_0=7 is odd.

For epsilon=1, parity with a_T<=1 forces all four a_T=0. Each triple is a hyperplane section, so a_(T_0)=d_0=6. We finish this last case by an independent degree contradiction.

## 5. Conic-pencil degree contradiction (epsilon=1)

On a smooth cubic the linear system H_Y-T_0 is the basepoint-free pencil of residual conics in planes through T_0. Indeed away from the line only one such plane contains a point, and at a point on the line a plane not tangent to the surface gives no residual intersection there. A general member is a smooth conic (Bertini; reducible conics cannot form a full pencil of lines on a cubic with just 27 lines). Write psi:Y->P^1 for its morphism.

Because h^*(H_Y-T_0).F=6-6=0, psi h is constant on general ruling fibers; it factors through a nonconstant base map beta:B'->P^1. The restriction of h to a general ruling fiber maps to its conic fiber with degree 6/2=3. Hence deg h=3 deg beta. Take any non-E' simple horizontal section, guaranteed above, mapping to a Fermat line T. T cannot be T_0. Since beta is nonconstant, psi|T is nonconstant. Its degree is (H_Y-T_0).T=1 if T is skew to T_0 and 0 if they meet, so it is degree one. Equation (6) gives deg beta=11 and therefore
    deg h=33.                                               (8)

On the other hand M^2=3*(7H-E)^2+2*6*4=192 on X. The squared basepoint multiplicities of the raw section ideal total at most 84. To see this, at a basepoint on any special fiber choose a surviving A-section whose fiber zero order is s. The local ideal contains it (times a unit) and t^a times a unit for some coefficient of vanishing order a<=a_max whose A_i is a unit. Their intersection length is a*s. The Hilbert--Samuel multiplicity of the larger local base ideal is at most this length; equivalently the sum of squares of its base multiplicities in a point principalization is bounded by a*s (the usual local intersection formula for two general members/reduction). Summing s over the fiber gives d_0=6: the surviving restrictions are proportional, either by a two-term relation at shared roots or by the diagonal cubic curve at solitary triples. Each solitary triple has three unbranched fibers with a_max=1; each shared (1,1) has one branched fiber with a_max=1; each (4,1) has one branched fiber with a_max=4. Across the three profiles the total bound is respectively (12+2)*6, (9+1+4)*6, or (6+8)*6, all 84. There are no other basepoints or fixed divisors.

Therefore
    3 deg h = (h^*H_Y)^2 = M^2-sum b_j^2 >=192-84=108,
so deg h>=36, contradicting (8). This completes the binary-coefficient exclusion for both original basepoint hypotheses.

## 6. Scope and reproducibility

The main new ideas are the relative adjunction inequality for horizontal simple components (rather than a finite weighted map), the sharp local quartic saving, and the equality analysis using solitary triple fibers and the Fermat conic pencil. The argument allows arbitrary weighted basepoint multiplicities and does not assume the weighted rational map is finite before resolution. It does use pairwise-coprime original septics for the final equality profiles. This is a genuine narrowing of the remaining pairwise-coprime q7 problem; arbitrary ternary coefficients are still unresolved. The proof uses standard algebraic geometry (surface resolution, projection formula, adjunction, Riemann--Hurwitz, local intersection multiplicities). Supporting exact arithmetic and profile enumeration are separate from the geometric proof. No new original-problem count; independent review and external novelty assessment remain necessary.
