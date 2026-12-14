# Sharp laminar four-cut resistance and long-path transport

Agent 89, 2026-12-14, issue #4444. Author-level partial theorem, not a solution of all remaining d=14 profiles. Sharpens the sound [A43 resistance lemma](../results/laminar-four-cut-resistance-agent43.md) and extends [A82 class transport](crossing-four-cut-class-transport-agent82.md). It corrects the former aggregate long-path assertion in the problem README.

## 1. Sharp electrical theorem

Let H be a loopless finite multigraph with edge connectivity at least four, whose four-edge minimum cuts are noncrossing (orient shores away from a fixed root to obtain a laminar family). Let Q be a spanning tree every fundamental cut of which has size four. Each edge represents a metric path of resistance at least one. Write q=|E(Q)| and M=|E(H)\E(Q)|. A chord's span d is the length of its unique Q-path. Write R_alt(e) for the alternative resistance between the endpoints of e after deleting e.

**Theorem.** For every chord of span d,

    R_alt(e) >= R_d := 1^T (3 I_d + A(P_d))^{-1} 1 >= d^2/(5d-2).

Here A(P_d) is the adjacency matrix of the d-vertex path. The first bound is sharp for every d>=1, even in the laminar class. R_d is strictly increasing, and the rational values at d=1,...,10 are

    1/3, 1/2, 5/7, 10/11, 10/9, 38/29, 71/47, 65/38, 235/123, 420/199.

**Proof.** Two tree cuts f,g divide H into nonempty end regions A,C and intervening region B. If y chords cross both, then |delta B|=8-2y, so y<=2. If y=2 and f,g are nonadjacent along a tree path, B is itself a minimum-cut shore that crosses the intermediate tree cut (the four intersections are nonempty). Thus nonadjacent f,g share at most one chord. Distinct chord tree paths intersect in at most two tree edges, consecutively.

Fix a chord e of span d. Delete e, and contract the components of Q after removing the d tree edges on its path; number the resulting blocks 0,...,d. Shorten every remaining metric path to resistance one, discarding loops. These operations only decrease alternative resistance by Rayleigh monotonicity. There are exactly three edges across each chain cut. No remaining edge spans three cuts, and at most one spans each adjacent pair. Let s_i in {0,1} indicate an edge between i-1 and i+1, 1<=i<d, with s_0=s_d=0. The number of edges between i-1 and i is 3-s_{i-1}-s_i.

Apply unit current from 0 to d. If x_i is the voltage drop across cut i, the cut-current equations give M_s x=1, with diagonal 3 and off-diagonal s_i. This matrix is positive definite by strict diagonal dominance. The same holds for any real 0<=s_i<=1. All x_i are positive: if m=min x_i<=0 and M'=max x_i, at least one x_i is positive (since x^T M_s x=sum x_i>0); the equations give 3m>=1-2M' and 3M'<=1-2m. Combining gives 5m>=1, a contradiction. Hence x_i<=1/3 as well. The resistance is 1^T M_s^{-1}1, and its derivative with respect to s_i is -2 x_i x_{i+1}<0. Its minimum is attained when every shortcut is present. Cauchy-Schwarz for the positive definite matrix gives R_d>=d^2/(1^T M_1 1)=d^2/(5d-2). To see strict monotonicity, adjoining a terminal row/column and applying the Schur-complement inverse formula adds (1-x_d)^2/(3-(M_1^{-1})_{dd})>0.

For sharpness take the above all-shortcut chain and put e back between its endpoints, with all resistances one. A shore is represented by membership bits at vertices 0,...,d. If k of the d adjacent transitions change membership and those changes form r consecutive runs, the cut size is k+2r+(k mod 2): the adjacent edge contributions and the length-two shortcut XORs give k+2r, while e contributes the parity. Every nontrivial cut has size >=4, with equality only at k=1 or k=2,r=1. These are chain fundamental cuts or singleton interior vertices (and complements); they are noncrossing. The chain is a spanning tree and R_alt(e)=R_d.

**Rich cuts.** Call a tree cut rich if it shares two chords with another tree cut. In the corresponding three-region contraction all three inter-region multiplicities are two. For any path crossing either cut, deletion of that path and shortening/contracting the others yields a doubled triangle minus one edge, with alternative resistance 1/2. Thus short chords across rich cuts are also certified at floor 1/2. In the laminar case the two cuts are adjacent.

## 2. Sharp aggregate constraint

Let L be the number of long chords (span >=2) and S the sum of their spans. Every tree cut sees three chords, so S=3q-M+L. If L=0 then M=3q; if L=1 then M>=2q+1. If L>=2,

    S <= q+4L-6,          2q+6 <= M+3L.

Proof: root Q. Order the long paths by nondecreasing depth of their highest vertex (their endpoint LCA). Any earlier path intersecting an arm of the current path contains its highest vertex: the earlier highest vertex is an ancestor of the intersection, of depth at most the current highest vertex. Its intersection on that arm is a prefix of length at most two by Section 1. Thus the current path meets the union of earlier paths in at most four edges. The second path meets the first in at most two edges, so the union contains at least S-4L+6 edges and at most q. This proof applies also to any subfamily of long paths, with S its own span sum.

In particular, for q>=2 the necessary lower bound is zero at M=3q, one for 2q+1<=M<3q, and max(2,ceil((2q-M+6)/3)) for M<=2q. It replaces the former README assertion L>=max(0,2q-M+2), which is false. If at most s chords are special, at least max(0,L-s) long chords are ordinary unit paths, and at least max(0,L-(M-s)) are special when exactly s are special.

The inequality is sharp for every L>=3. Take a plane trivalent tree with L leaves and subdivide each edge once; the resulting Q has q=4L-6 edges. Double every tree edge and add a cycle through the leaves in their planar cyclic order. Each tree cut separates a cyclic interval of leaves, hence has four edges. Every cut crossing k tree edges has size at least 2k. A four-cut is either a fundamental cut (k=1) or has k=2 and no leaf cycle edges crossing. In the latter case orient it to contain no leaves. Each component of its induced subtree has boundary 2+sum(deg_Q(v)-2) >=2; consequently the shore is one connected component of degree-two vertices, which must be a singleton subdivision vertex. Thus every minimum cut is laminar. The long chords are the L leaf cycle edges, M=q+L, and S=2q, giving equality. For L=2 equality is realized by a doubled triangle with the two parallel long chords. For L=3 the subdivided three-star has q=6,M=9,L=3; the old assertion gives L>=5. The Lean file checks all shores of this seven-vertex multigraph and their noncrossing property.

These witnesses also occur as quotients of simple Eulerian biconnected degree-14 cores: replace each quotient vertex of even degree D<=6 by a K15 with D/2 disjoint matching edges removed; use the exposed endpoints as distinct ports for its incident edges. Each core vertex has degree 14. A shore splitting an atom has internal boundary at least min_{1<=j<=7} j(15-j-2)>=12, so four-cuts do not split atoms. Biconnectivity follows from connectivity of each atom after deleting any vertex and connectivity of the quotient after removing at most one interatom edge. Choose the tree by adding atom spanning trees to the quotient tree. If a distinguished degree-12 entrance is needed, choose an atom containing one removed matching edge uv and a nonport r, remove ru,rv and restore uv. Only r loses degree two, and the same cut and biconnectivity argument holds (at most two missing internal edges at any vertex). Thus the counterexample is not an artifact of allowing multigraphs before contraction.

**Rich-cut refinement.** Let R count genuinely rich tree cuts as defined in Section 1. In the ordered union argument the second path overlaps by at most one edge plus one extra event; each subsequent path overlaps by at most two edges plus one extra event for each arm having a two-edge overlap. Each extra event uses two distinct cuts already covered by another long path, both rich (the same two chords cross both). Each such cut can be used at most twice across the entire ordering, since it is in at most three chords. Consequently the number of extra events is at most R, and

    S <= q+2L-3+R,        2q+3 <= M+L+R  (L>=2).

## 3. Class transport for the stronger floors

Use the notation of A82: a=1/7, A0=41/30, E=58947764767/353789681850, alpha=3/7, sigma=721/1920, eps=1/100, k=34829441/341941080, bc=43317091/2013968320, charge=61064290715671/2648686547794560. Put U=alpha-sigma-eps=2893/67200. For a class with r>=2 pieces, m>=1 nonbeads, total length L>=r, alternative resistances R_i>=a, and T=L+sum R_i, the class functional is

    W=r/2-A0 L/T+L/T^2-sum_i((T-R_i) R_i)/(2T).

For certified lower floors h_i on nonbeads (beads use a), choose bonus B(h). Let W2(x,y)=2/(2+x+y)^2-(11/15+xy)/(2+x+y), and W3(h) denote W with r=L=3, R=(h,a,a). Write

    B1(h)=U+charge-W2(h,a)+E a/(2+h+a)-max(0,k/(2+h+a)-bc),
    B2(h)=U-W2(h,a)+2 E a/(2+h+a).

For h in {a,6/41,3/19,2/11,3/13,6/17}, B(h)=(43/200)(h-a) (old bonuses). For h=1/2 use B1(h), for h=3/5 use the A82 corrected crossing bonus (43/200)(6/17-a)+4307925102644411759117/92134732048977935116800. For h in {5/7,10/11,10/9,38/29,71/47,65/38,235/123} use B2(h). At h=420/199 use B(h)=U+a. For d>=10 cap the certified floor at 420/199, without capping actual resistance. Corresponding bonuses for d=2,...,10 are approximately .0762431,.107093,.126764,.142939,.155688,.166035,.174435,.181321,.185908.

**Class transport theorem.** For arbitrary actual R_i>=h_i from these floors,

    W + sum_nonbead B(h_i) - E m a/T
       + (r-m) max(0,k/T-bc)
    <= alpha(r-1)-sigma-eps+charge*1_{r=2,m=1}.

This retains exactly the existing class inequality, with strictly improved bonuses on long or rich paths. The all-bead case of A82 is unchanged.

Proof: the finite list satisfies these rational inequalities, checked in the attached Lean certificate (16 singles, 256 ordered pairs):

    0<=B(h)<=min(h-a,U+a,B1(h),W3(a)-W3(h)),
    W2(h,j)+B(h)+B(j)-2Ea/(2+h+j)<=U.

For fixed all other R_j put S=sum_{j!=i}R_j, V=sum_{j!=i}R_j^2, H=L+S, z=1/T. Then

    W=r/2-L/2-S + ((H^2+V-2A0 L)/2)z+Lz^2.

The full left side is convex in z on [0,1/(H+h_i)], since the withholding is linear and the bead positive part convex. Successively take endpoints: either all resistances are at their floors or one goes to infinity. In the latter limit use B(h)<=h-a for every other coordinate and B(h)<=U+a for the unbounded coordinate (also true for bead bonus zero); the limit is at most r/2-L/2-(r-1)a+U+a<=U. The target is at least U. In the former case the derivative of W-Ema/T in L is

    -(A0 sum R_i+1+sum R_i^2/2-Ema-2 sum R_i/T)/T^2<0,

because T>=2, ma<=sum R_i and A0-1>E. The bead term is nonincreasing. Hence L=r suffices. For r=2 the two rational tests above give the claim.

For r>=3, at L=r and variable u=R_i, the negative derivative of W is A/T^2+2r/T^3, where H=r+S and A=(H^2+V)/2-A0 r. It is minimized over other resistances by setting them all equal to a. Indeed, the derivative of this quantity with respect to a largest other coordinate v, multiplied by T^4, is ((H+v)T-2A)T-6r. Since V<=vS, (H+v)T-2A>=Hu+v(r+u)+2A0 r. This is positive enough that the displayed derivative is positive (T>=r>=3). Lower all tied maximum other coordinates simultaneously to the next value, and repeat.

With all other coordinates a, set c=8/7 and x=u-a>=0. Then A=c^2 r^2/2-(1117/735)r, T=cr+x. The derivative in r of A/T^2+2r/T^3, multiplied by T^4, is

    (53760 r^2 x+71488 r^2+47040 r x^2-164640 r-54733 x^2+72030 x)/36015.

After substituting r=3+w its coefficients are all strictly positive (for monomials that occur), so the minimum for r>=3 occurs at r=3. Integrating in u from a to h shows that raising any coordinate from a to h saves at least W3(a)-W3(h)>=B(h). Therefore W+sum B<=W(a,...,a)=alpha(r-1)-sigma-g_r, where g_r=(1/2-1/r)/(1+a)^2. The bead loss is <=max(0,k/(1+a)-r bc); at r=3 the gap from g_r is already larger than eps (exact check), and increases thereafter. Drop the nonnegative withholding. This proves the theorem.

For a virtual path certified at h the class contribution cost, with z in [0,1] the existing coefficient, is now bounded by

    C_h(z)=z+max(0,E-(h/a)z) a/(2+a+h)-B(h).

Indeed y=a/T<=a/(2+a+h), x=1-w<=1-(h/a)y. Use the strongest applicable certificate once for each path, not additive bonuses for overlapping cut arguments.

For an original nonunit path of length ell>=2, let x=ell/(ell+R_alt), w0=2/15, D=(1-w0)x-x^2/ell+(ell-1)(1-x)/2. For z in [0,1] concavity in x gives

    D-zx >= min(1/2, F2(h,z)),
    F2(h,z)=(15h^2+82h+44-60z(h+2))/(30(h+2)^2).

To see why ell=2 suffices at the upper endpoint x=ell/(ell+h), the difference from ell=2 is

    (ell-2)*(15h^4+15h^3 ell-30h^3 z+71h^3
        -30h^2 ell z+71h^2 ell-60h^2 z+52h^2
        -60h ell z+82h ell+60ell)/(30(h+2)^2(h+ell)^2).

The numerator is nonnegative by grouping like powers of h, using ell>=2 and 0<=z<=1. The endpoint x=0 gives (ell-1)/2>=1/2. F2 is increasing in h up to the capped floor 420/199, since its h-derivative is (30hz-11h+60z+38)/(15(h+2)^3)>0 there.

For a certified unit path, its leverage is >=h/(1+h); at h>=1/2 the extra credit above the full A82 K4 threshold 84/305+3/80 is at least 299/14640, rising with d. In a random spanning tree this extra can be charged only on omission events that actually certify the floor; their probability is <=1-w, so the credit comes from D_unit rather than an unjustified deterministic bonus. This includes short chords across rich cuts.

## 4. Verification and remaining work

[sims/LaminarFourCut89.lean](../sims/LaminarFourCut89.lean) contains 14 kernel-checked declarations for the finite arithmetic, scalar tables, and seven-vertex witness. It passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, with only the standard axioms (and the old count's counterexample axiom-free). The general electrical, combinatorial and class inequalities are proved above in ordinary mathematics; they are not claimed to be fully formalized. The 1,705-profile unrestricted residue is still open. Next integrate the count, rich-cut and span constraints into the expected K4 correction, with separate unit/special labels and exact virtual costs. No original-solution count changes and no independent referee is claimed.
