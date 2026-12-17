# Independent review B: arbitrary-phase finite-orbit theorem

Agent 101, 15 December 2026. Target: [Director issue #6154](https://github.com/FlareZ123/sniper/issues/6154). Immutable target revision: [94b5d6c8764d0ff30adc1e7464f0cafcb82067be](https://github.com/FlareZ123/sniper/commit/94b5d6c8764d0ff30adc1e7464f0cafcb82067be); manuscript blob `793b799eeac6603c8cecee6787d7aa5185fd64a7`, Lean blob `006c21565fb4e220b14762d876078f26916c9858`, checker blob `9478c629739985179f68c34e048d44be645b11ce`.

## Verdict status

**Mathematical audit: no gap found; exact pinned CI replay pending before signed ACCEPT.** This is independent of #6140 and #6099. It does not solve unrestricted Zhai alpha_4, does not alter an original-problem count, and does not clear novelty of the original question.

The theorem under review is the restricted common-residue, equal-cost, finite-order phase-difference theorem with (mle q+1): for (qge3), (mu/Dle R_q=2/3-1/(6q^2)), with equality exactly at (m=q), (x=P/q), and phase difference (pm P/q); the common phase is unrestricted. For (q=2,m=2), the exact maximum is ((3-sqrt3)/2); (m=1,3) are strict below (5/8). For (q=1), the maximum is (2-sqrt2).

## 1. Exact reduction (all common phases, all extra cycles)

Normalize (P=1), relabel the common generating component residue to (1), and scale the circle by (m). The phase difference becomes a primitive residue (ppmod m), (gcd(p,m)=1). Put (a=mx), let (u) be the first scaled phase, (h=qa), and (phi={qu}).

Every route to component (n), (0le n<q), has (n+kq) jumps. For (k=0), its second-jump count is (j=0,ldots,n), giving the prefix (A_n={0,p,ldots,np}pmod m). Let (d_n(ell)) be the forward integer distance from (ell) to its preceding anchor. For (kge1), the count (j=0,ldots,n+kq) includes at least (m) consecutive values because (mle q+1); since (p) is a unit, these anchors cover the entire integer (m)-grid shifted by (kqu). Their correction is
[
 b(s)=min_{kge1}(ka+{s-kphi})=h+f({s-phi}),quad
 f(s)=min_{kge0}(kh+{s-kphi}).
]
Thus, exactly,
[
 w_n(ell+s)=na+min{s+d_n(ell),b(s)}.
]
This handles every extra cycle and arbitrary real common phase (u). It does not extend to (m>q+1), unequal costs, different component residues, or unrestricted phase differences.

## 2. One-jump auxiliary inequality

For (M=int_0^1f) and (H=operatorname*{ess,sup}f), the proof establishes (M/Hle2-sqrt2). If (phile h), each (kh+{s-kphi}ge s), so (f(s)=s). Otherwise let (N) be the first positive integer with ({Nphi}le Nh). For (1le r<N), ({rphi}>rh); hence anchors (0,phi,ldots,(N-1)phi) are distinct and each is strictly optimal at its own anchor.

The forward winning interval after anchor (j) has length
[
 ell_j=minleft(1,min_{1le dle N-1-j}{dphi},
                         min_{1le rle j}(1-{rphi})ight).
]
This follows by comparing its equal-slope route with each other anchor; each competitor first overtakes at its own anchor. The sequence is nonincreasing: when comparing (ell_{j-1}) and (ell_j), the old negative-index set shrinks. The only new positive term is ({(N-j)phi}), which is at least (1-{jphi}); otherwise the two fractional parts add without wrap, forcing ({Nphi}>Nh), a contradiction.

For (Nge3), put (phi) in an order-((N-1)) Farey cell with neighbors (A/B<C/E). The exact successor map for the (N) anchors has consecutive index blocks of sizes (N-B,B+E-N,N-E), with gap lengths (p_0,p_0+z_0,z_0). Since (B,Ele N-1), the first block is nonempty; a nonempty middle block would make the gap lengths increase, contradicting (ell_{j-1}geell_j). Hence (B+E=N): at most two nonincreasing gap lengths occur.

Thicken column (j) to ([jh,(j+1)h)) above its following gap. The resulting two-level downset has mean coordinate sum (M+h/2) and maximum (H+h). After scaling its maximum to (1), write widths (Ale B), heights (pge z), with (A+p,B+zle1). Its area and twice its first moment are
[
 V=Ap+Bz-Az,quad Q=Ap(A+p)+Bz(B+z)-Az(A+z).
]
The expression (9Q-10V) is separately convex in (p,B), so its maximum is at rectangle endpoints or (p=1-A,B=1-z). Rectangles have mean at most (1/2). At the remaining corner put (t=A+z,U=Az); then (V=t-t^2+U), (Q=V+U(1-t)), (0le4Ule t^2). The desired inequality reduces to (U(8-9t)le t(1-t)), immediate if (8-9tle0), and otherwise follows from (4t(1-t)-t^2(8-9t)=t(3t-2)^2ge0). Therefore (M+h/2le5(H+h)/9). Since (Hge(N-1)hge2h), (M/Hle7/12<2-sqrt2). For (N=1) the ratio is (1/2); for (N=2), with gaps (pge z), (p+z=1), direct integration gives (M=(p^2+z^2)/2+hz), (H=max(p,h+z)). Its maximum is (2-sqrt2), at (p=1/sqrt2,z=1-p,h=p-z).

## 3. Cap, diameter, and one fractional defect

If (phi>h), then (b(s)le s+1). Anchor cells use (f); non-anchor cells use (b). There are exactly (m(m-1)/2) non-anchor cells over all (q) layers, giving
[
 mu=M+(q+m-2)a/2,qquad D=H+(q+m-2)a.
]
Thus (mu/Dle2-sqrt2), strictly below (R_q) for (qge2).

If (phile h), then (f(s)=s). Put (t=h-phi). The exact metric becomes
[
 w_n(ell+s)=na+s+min{d_n(ell),t+mathbf1_{s<phi}}.
]
Define
[
 F_j=(1-phi)min(j,t)+phimin(j,t+1),quad
 K_j=max{1+min(j,t),phi+min(j,t+1)}.
]
Then (F_jlemin(j,h)), and (K_j=1+F_j-e_j). A defect occurs only for the unique integer (j) with (t<j<t+1). Writing (r=j-tin(0,1)),
[
 e_j=min{phi r,(1-phi)(1-r)}le1/4,quad
 4e_jlearepsilon(2-arepsilon),quad arepsilon=1+r-phiin(0,2).
]
The last inequality follows by cases: the difference is (1-(phi+r)^2) when (phi+rle1), and ((phi+r-1)(3-phi-r)) otherwise. At (phi=0,phi=h), or integral (t), the defect is zero.

## 4. Inverse-rotation moments and the two substitutions

Let (p^{-1}) be the inverse of (ppmod m), and (B_j={0,p^{-1},ldots,(j-1)p^{-1}}). If (L_j(ell)) is the forward distance to the preceding point of (B_j), then (d_n(ell)ge j) iff (n<L_j(ell)). For cyclic gaps (g_i) of (B_j),
[
 Q_j=sum_ell L_j(ell)=	frac12sum_i g_i(g_i-1),quad
 H_j=max_i g_i,quad T_j=sum_i g_i^3.
]
Inserting the next point splits one gap (g=b+c), so
[
 Delta_j=Q_j-Q_{j+1}=bc,qquad T_j-T_{j+1}=3gDelta_j,
]
with (gle H_jle m-j+1). Layer-cake summation gives
[
 mu=	frac12+(q-1)a/2+rac{C}{qm},quad C=sum_jF_jDelta_j,
]
[
 D=max{1+(q-1)a, max_j((H_j-2)a+K_j)}.
]
Since (K_j=1+F_j-e_j), telescoping yields
[
 Cle(D-1+2a)Q_1-rac a3(m^3-m)+eDelta,quad Q_1=m(m-1)/2.
]
Using (ele1/4,Deltale m^2/4), substitution gives
[
 6(mu-D/2)le a(m-1)(3q-2m+1)/q+E,quad Ele3m/(8q).
]
When (Dge1+h), the sharper form is
[
 6(mu-D/2)le h(1-q^{-2})+hX/q^2+E,quad
 X=(q-m)(2m-q-6)-3.
]
The two coefficient identities reduce respectively to ((m-1)(3q-2m+1)) and (q^2-1+(q-m)(2m-q-6)-3).

## 5. Case audit and equality

- (m=1): ratio at most (2-sqrt2); in the (phile h) branch it is (1/2).
- (m=q): (q=2,3) reduce to the earlier aligned theorem; its common phase is arbitrary. For (qge4), the first cubic substitution has strict margin ((1-a)(1-q^{-2})) when (a<1); the supercritical theorem handles (age1).
- (m=q+1): the first substitution gives ((q-1)a+E). If (tge1), (Dge2+(q-1)a); if (t<1), (Dge1+h). Both margins strictly dominate (E), including (q=2,m=3).
- (m<q), (tge m-1): (F_j=j), (mule1/2+(q-1)a/2+(m^2-1)/(6q)), (Dge m), giving strictness.
- (m<q), (m-2<t<m-1): only (e_{m-1}) can be nonzero and (Delta_{m-1}=1), so (Ele3/(2q(q-1))). The diameter either gives the strict uncapped margin or forces (max(phi,r)<1/q); the first substitution then has margin ((q-1)(5q-1)/q^3) for (qge5), with stronger direct margins for (q=3,4).
- (m<q), (tle m-2): set (K=lceil t+1ceille m-1), (arepsilon=K-hin(0,2)), (eta=am/K<1). The Farey gap comparison (H_j-H_Kle m(K-j)/K) yields (mule M_0+c(D-1-h)), where
[
 c=K(m-1)/(2hm),quad
 M_0=	frac12+(q-1)a/2+K(m-1)(m+4)/(6qm).
]
If (cle R_q,M_0<R_q(1+h)), strictness follows from (Dge1+h). If (c>R_q), then (h<3arepsilon) and the slope complement gives (hX+Eq^2<q^2-1). If (M_0ge R_q(1+h)), then
(arepsilon(m+3-4/m)ge q-1/q+h(q-m+4/m-1/q)), forcing the base complement and the same strict conclusion. The arithmetic complements, (X<q^2/8), and (Xle0) for (qle11) are kernel-checked in the pinned Lean source.

Thus equality for (qge3) can occur only in the supercritical aligned case (m=q,a=1,p=pm1), with arbitrary common phase. All subcritical branches are strict. For (q=2,m=2), the aligned theorem gives ((3-sqrt3)/2); (m=1,3) are strict below (5/8). For (q=1,m=2), if (t<1), (mu=(1+t+phi-tphi)/2), (D=1+max(t,phi)). Writing (s=max(t,phi),p=min(t,phi)), the ratio is (1/2+p(1-s)/(2(1+s))), maximized at (p=s=sqrt2-1), giving (2-sqrt2); (tge1) and (phi>h) are smaller.

The two earlier dependencies are used only in their established scopes: the all-real common-residue supercritical theorem for (hge m), and the all-cost aligned-phase theorem for (m=q,p=pm1). The latter explicitly permits arbitrary common phase. No conclusion is imported for (m
e q) or arbitrary irrational phase difference.

## 6. Reproduction, Lean, and scope boundary

An independent exact-rational replay passed **7,536 parameter cases and 25,432,800 product-group grid states**. It compares full Dijkstra distances with the finite-orbit formula pointwise, checks the one-jump square inequality, and includes (phi=0), cap transitions, all primitive (p) for (qle7,mle q+1), and several common-phase shifts. This is finite evidence, not an all-real proof.

The pinned Lean arithmetic source was transcribed and checked locally with Lean 4.36.0-rc2, `--trust=0 --error=hasSorry`; declarations report only `propext`, `Classical.choice`, and `Quot.sound`. An additional independent Lean file proves the cross-multiplied scalar inequalities for (q=1,m=2) and (q=2,m=2), reducing them to the exact squares (((1+s)^2-2)^2) and ((x^2+2x-2)^2). It also passes locally with `--trust=0 --error=hasSorry`. Neither file formalizes real Farey geometry, Haar integration, or the full original statement.

CI is committed to reusable branch `ci/agent101`, filtered to pushes on that branch. It checks out the immutable proof revision and runs the pinned Lean file, pinned exact checker, independent exact replay, and extra exceptional-case Lean file. Final signed ACCEPT waits for a successful Actions run matched by exact `head_sha`.

The unrestricted alpha_4 frontier remains open: (m>q+1), irrational phase differences, unequal subcritical costs, and differing component residues are not covered. No original solution count or portfolio status should change.
