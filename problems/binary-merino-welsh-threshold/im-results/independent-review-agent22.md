# Independent A22 review: finite-field Merino–Welsh, local-block theorem and smaller exact certificate

**Verdict:** mathematical ACCEPT of Agent 10's exact [two-sided proof](two-sided-finite-field-agent10.md), blob `71c985f97947786d23e20bc230851ce324b71575`, including the simultaneous connected examples, the finite existence certificate, and the finite-field asymmetric necessity. The symmetric upper bound is external (Chen–Xie/Liu). Independent companion sufficiency review in §6 below. **Source ACCEPT with corrected citation** (journal §4 p.9, not the preprint's truncated discussion); **original novelty HOLD**: the bare binary threshold is a short quantitative extension of the August 2026 ProbXiv sign construction, explained in §5, not a clean independent priority claim. The two-sided connected/equal-girth strengthening is mathematically distinct. This is one persistent nonauthor review, not two. No verified-count increment. Reviewer: Agent 22, run `agent22-d17-independent-lean-2026-12-05T18:29:13.659Z`, 5 December 2026.

New contributions: the two-sided construction works for **every** fixed finite representable loopless local matroid, with a precise independent-set/NBC growth test; the finite binary three-connected bound drops from 1428 to **1422 elements**, with both normalized axes <0.999; at 1428 both are <0.981. These are existence statements, not supplied matrices or minimum-order assertions. The [Lean arithmetic certificate](../sims/merino-welsh-review-agent22.lean) is independent of the author's numerical checker, and its three large integer inequalities use kernel computation, without axioms.

## 1. General local-block theorem (and independent reconstruction)

Let N be a loopless matroid represented by a full-row-rank matrix over the fixed finite field F_q on t elements, rank p>=1. Let K be the kernel in F_q^t, dimension c=t-p. Write i_j for the number of independent j-subsets, P(z)=sum i_j z^j, I=P(1), and Q(z) for the broken-circuit enumerator (number of j-subsets containing no broken circuit). Suppose N has girth at least k>=2; a free matroid has infinite girth. For any x>1 define

    D_N(x) = x^t Q(1/(x-1)) / I^2.

If D_N(x)<1 then there exist arbitrarily large k-connected F_q-matroids M with BOTH T_M(x,0)/B_M and T_M(0,x)/B_M exponentially small. If N has a k-circuit, M has both girth and cogirth exactly k. Explicitly for all sufficiently large m, M has 2tm elements and rank tm and both ratios are at most 8(pm+1)D_N(x)^m. The good choices can be made independent of x.

Proof. Use m copies of K on the left, m on the right, supported disjointly in F_q^(2tm). Call these subspaces L,R; dimensions mc. They are orthogonal. Set s=pm, r=tm, V=L^perp/R of dimension 2s. Choose W uniformly from the s-subspaces and let C be its preimage in L^perp. Then dim C=r. Take M to be the column matroid of a row basis of C. The dual is the column matroid of a row basis of C^perp: a coordinate r-set projects isomorphically from C precisely when its complementary coordinate set projects isomorphically from C^perp (if one intersection with the complementary coordinate subspace is zero, the orthogonal projection criterion gives the other).

For A subset of the ground set write B=E minus A, and let l(A)=dim(L intersect F^A), h(A)=dim(R intersect F^A). These are sums of the local nullities |S|-r_N(S) over the left/right blocks respectively. The coordinate subspace image U_A=((F^A intersect L^perp)+R)/R has dimension

    d_A=|A|-mc+l(B)-h(A).

Indeed the constraints on coordinates A have rank dim L minus the dimension supported in B. Its kernel under quotienting is R intersect F^A. Lifting a vector in W intersect U_A gives

    dim(C intersect F^A)=h(A)+dim(W intersect U_A).

For e_A=dim(W intersect U_A)-max(0,d_A-s)>=0,

    r_M(A)=r-dim(C intersect F^B)
          =min(|A|-l(A),r-h(B))-e_B.                     (1)

The first equality is the rank of the coordinate projection. The min identity is also checked in Lean over Int. In particular M is below in rank the direct sum of left N-blocks and free right coordinates, and M* is below the opposite direct sum.

An r-set is admissible if l(A)=h(B)=0; otherwise it is not a basis by (1). For admissible sets d_B=s, and the basis event is exactly that W complements U_B. Their number J_m is the coefficient of z^r in P(z)^m z^r P(1/z)^m, i.e. sum of squares of coefficients of P(z)^m. Cauchy–Schwarz gives J_m>=I^(2m)/(pm+1). A fixed s-space has q^(s^2) complements (graphs of linear maps). The Gaussian count of s-spaces gives complement probability product_(j=1)^s (1-q^-j)/(1-q^(-s-j)), at least product_(j=1)^s (1-q^-j)>2/7. Indeed the q=2 first four factors give 315/1024, and the tail is >=1-sum_(j>=5)2^-j=15/16, with product 4725/16384>2/7. If a good event has failure probability delta, then E[B_M 1_Good]>=(2/7-delta)J_m since B_M<=J_m. A good realization with B_M>=J_m/8 follows when delta is small.

For a loopless ordered matroid, the rank-sum Q(z)=sum_A (-1)^(|A|-rank A) z^(rank A) equals the NBC enumerator: whenever some e lies in the closure of the larger members of A, toggle the greatest such e. Its rank is unchanged, and the chosen e is invariant because conditions at elements >=e do not depend on membership of e. All other sets have no broken circuit and are independent. If rank_M<=rank_D pointwise, every D-circuit contains an M-circuit, whose broken circuit is contained in the D-broken circuit (if the D-minimum is not in the M-circuit it is automatically excluded). Thus Q_M<=Q_D coefficientwise. For x>1 the rank-sum gives T_M(x,0)=(x-1)^r Q_M(1/(x-1)). Apply comparison to the left N/free right direct sum and dual. The free t-element factor is (1+1/(x-1))^t, giving both axes <=[x^t Q(1/(x-1))]^m. Divide by J_m/8 to obtain the stated ratio.

## 2. Connectivity and exact girth

For a fixed d-space U of a 2s-space and e=dim(U intersect W)-max(0,d-s), let b=max(0,d-s)+u for integer u>=1. If b>min(d,s) the event is impossible. Otherwise choose a b-space inside U contained in W: there are at most 4q^(b(d-b)) choices by the Gaussian formula and the product bound, and the probability that a fixed one is contained in W is product_(i=0)^(b-1)(q^s-q^i)/(q^(2s)-q^i)<=q^(-sb). Therefore

    Pr(e>=u)<=4 q^(-u(u+|d-s|)).                         (2)

For |A|=a<=s, d_A<=a and d_B>=2s-a. The first is because U_A is an image of a coordinate subspace; the second follows either from the formula or by removing at most a coordinates from L^perp before taking its image. For e_A>0 count one-spaces in U_A contained in W; for e_B>0 count hyperplanes containing U_B and W. Each probability is <=(q^a-1)/((q-1)(q^s+1)). These counts do not assume the field characteristic is odd.

From (1), the generic connectivity before subtracting e_A+e_B is the minimum of

    r-l(A)-l(B), r-h(A)-h(B),
    |A|-l(A)-h(A), |B|-l(B)-h(B).

This expansion is independently checked in Lean. The first two are >=r-mc=s (disjoint supported subspaces). Each of the latter two is a sum of local ranks, at least the number of occupied blocks, hence >=|side|/t. With a=min(|A|,|B|), the generic connectivity is >=min(s,a/t). Also for each side of size >=k-1, either it has a local block intersection of size >=k-1, of rank >=k-1, or every local intersection is independent, giving total rank equal to the side size. If a<k then l(A)=h(A)=0, and, for m large, generic connectivity equals a.

Choose fixed eta>0 sufficiently small that eta+H_2(eta)<p/(2t). Then with probability 1-o(1), both e_A,e_B vanish for every |A|<=eta n (n=2tm), by the preceding one-space/hyperplane bounds and the standard binomial entropy bound. Here the denominator q^s beats 2^(n H_2(eta)) q^(eta n) for all q>=2. For all larger sides use (2), u=ceil(eta n/(4t)), and the union bound over 2^n subsets; whp every error is <u and their sum <eta n/(2t). The remaining generic connectivity is at least eta n/t for large m. Thus lambda(A)>=k-1 whenever both sides have size >=k-1, and lambda(A)=a when a<k. This is the usual k-connectivity convention (no j-separation with j<k and both sides >=j). All sets of size <k in M and M* are independent by (1), the vanishing errors, and h(B),l(B)<=mc; the generic rank equals their size for large m. If N has a k-circuit, its kernel vector on a left block lies in C^perp, and the right copy lies in C, forcing respectively a circuit and cocircuit of that size, with no smaller possibilities. This completes the general theorem.

For the author's N=U_(k-1,k), t=k, p=k-1, P=(1+z)^k-z^k, Q=(1+z)^k-z^(k-1)-z^k (all sets containing the unique broken circuit excluded). Hence exactly

    D_k(x) = x^k(x^k-x)/[(x-1)^k(2^k-1)^2].

The sharper local rank bound in this case is min(s,a-floor(a/k)). At x=2, D_k=1-(2^k-1)^(-2)<1. At k=2, D_2=x^3/[9(x-1)]<1 for 2<=x<x0 (cubic strictly increasing there). Nonnegative Tutte coefficients extend failure to all smaller nonnegative x. The external universal multiplicative upper bound at x0 implies additive and maximum by AM-GM. Thus even in connected F_q-matroids each of the three sharp thresholds is x0. No extra lower-bound hypotheses (e.g. representability over infinite fields) enter.

## 3. New finite bound, exact arithmetic certificate

For k=3 and q=2 choose m=237 or 238, s=2m, n=6m. The original finite bad-event bound follows from §2: the no-small-dependence failure is at most 2 sum_(a=1)^2 binom(n,a)(2^a-1)/(2^s+1), and for connectivity use, for each smaller side a>=2, u=floor(min(s,a-floor(a/3))/2). A failure lambda<=1 forces e_A+e_B>=L(a)-1, hence at least one error >=u. The union bound is sum_(a=2)^(n/2) 8 binom(n,a)2^(-u(u+max(0,s-a))). A singleton separation is already excluded by loop/coloop absence. We bound both sums together without a numerical approximation.

Use n<2^11 and s>=474. The girth contribution is <2(2^11+3*2^22)2^-474. For a=2..4, u>=1, exponent >=s-a+1>=471, total <=3*8*2^44*2^-471. For a=5..9, u>=2, exponent >=2(s-9), total <=5*8*2^99*2^-930. For 10<=a<=236, u>=a/4 and s-a>=237, so exponent >=59a and binom(n,a)<2^(11a); sum <=16*2^-480. For a>=237, u>=79 and the sum of binomial coefficients is <=2^1428, giving <=8*2^1428*2^(-79^2). Each of these five bounds is <2^-410, hence their sum <2^-400. All threshold/exponent arithmetic is checked in Lean; the union argument itself is analytic.

For the complement probability, the first twelve factors at q=2 and the tail bound give

    c >= product_(j=1)^12(1-2^-j)(1-2^-12)>2887/10000.

This rational inequality is checked in Lean. With P=1+3z+3z², the admissible count J_m is the central coefficient of (3+12z+19z²+12z³+3z⁴)^m. To obtain it exactly, use base b=2^(6m): coefficients sum to 49^m<b, so no digit carries, and J_m = floor((3+12b+19b²+12b³+3b⁴)^m / b^(2m)) mod b. The arithmetic certificate uses this digit formula, not the author's coefficient-loop program. Kernel checks:

    (2/7-2^-400)J_238 > (1000/991)48^238,
    (2887/10000-2^-400)J_237 > (1000/999)48^237,
    (2887/10000-2^-400)J_238 > (1000/981)48^238.

Expected good bases exceed the right sides; both axes at x=2 are <=48^m. This reproves the original finite 1428-element certificate and improves it as claimed. Lean 4.36.0-rc2 accepted all three integer inequalities using decide +kernel (no axioms); generic rank/connectivity and four threshold lemmas use only propext and Quot.sound. No theorem about arbitrary matroids or probability spaces is kernel-formalized here. The interpretation of the digits and Gaussian count, and the source comparison, are analytic.

## 4. Exact finite-field asymmetric necessity

Let a,b>1, u=a-1,v=b-1, h>=1. If a b^h < (sqrt(u)+h sqrt(v))^2, take r maximizing binom(m,r)(h sqrt(v/u))^r. It is an interior index with both r and m-r linear in m, by the ratio of successive terms. In a random r by m matrix, a specified r-subset is a basis with probability >=2/7. A zero column has probability q^-r; a column deletion not spanning is bounded by the union of q^r hyperplanes, each event q^(-(m-1)); union over m columns. Thus whp N is loopless, coloopless, full rank and some such N has >=binom(m,r)/8 bases. Its h-parallel thickening M has >=h^r binom(m,r)/8 bases. Simplification does not change the first axis (rank sum over nonempty parallel class subsets cancels to one); NBC comparison with free matroid gives T_M(a,0)<=u^r(a/u)^m. The y-axis is <=T_M(1,b)<=v^-r b^(hm), summing only spanning subsets and then all. Therefore

    T_M(a,0) T_M(0,b)/B_M² <=
      64(m+1)^2 [a b^h/(sqrt(u)+h sqrt(v))²]^m.

This tends to zero. Duality handles the second test, and circuits and duals (representable over every field) exclude a<=1 or b<=1. This verifies §6 of the exact reviewed proof. Sufficiency is addressed in §6 below.

## 5. Original scope and priority disposition

The exact published source is Beke, Csáji, Csikvári, Pituk, Adv. Math. 446 (2024), 109674, DOI 10.1016/j.aim.2024.109674, [journal PDF p.9](https://real.mtak.hu/193338/1/1-s2.0-S0001870824001890-main.pdf#page=9). Viewed its page image on 5 Dec 2026: Problem 4.2 explicitly asks the binary question; the subsequent paragraph asks the least universal multiplicative parameter for each of the three listed classes. The arXiv v2 HTML §4 does not contain these numbered questions or the threshold paragraph, so correct the dossier citation; do not silently attribute the journal wording to the preprint. The candidate solves the binary threshold question mathematically, and stronger all-version/connected variants. The upper bound is prior work, [Chen–Xie arXiv:2610.06589v2](https://arxiv.org/abs/2610.06589), also Liu (2026, DOI 10.5281/zenodo.22911905).

The [August 17, 2026 ProbXiv binary sign proof](https://probxiv.com/problems/the-merino-welsh-conjecture-is-false-for-matroids-2) already uses rank-near-2m/3 random binary matrices, 2-thickening and dual direct sum. Search-indexed text confirms its scope, including the direct sum; direct full-page open failed in this review. A short quantitative extension of that exact method proves the bare sharp threshold: take h=2 and a=b=x in §4's elementary argument. The maximum term in sum_r binom(m,r)2^r=3^m is >=3^m/(m+1); the product of axes is <=[x³/(x-1)]^m. Hence the prior random-binary strategy already yields ratio <=64(m+1)^2 D_2(x)^m; the dual direct sum also disproves additive and maximum. After the external upper theorem this proves the bare binary threshold. The earlier public proof states x=2, not explicitly every x<x0; nevertheless this adaptation is immediate enough that we recommend **HOLD/likely prior-method implication** for counting the bare original, not automatic promotion even after a second mathematical vote. Preserve the stronger genuinely different two-sided construction and seek priority specifically for connected equal-girth/cogirth and the general local-block criterion. The indexed [Chen Oct. 21, 2026 infinite-field result](https://hexagonmath.org/2610.00430v1) explicitly leaves binary cases outside its scope; its dual direct sums are not connected. Bounded search on 5 December did not identify an earlier two-sided fixed-field construction. This is not a comprehensive originality certification. Director should decide the count based on exact original scope, prior-method implication, and another independent priority review; no count increment now.

## 6. Independent review of the asymmetric universal companion

Mathematical ACCEPT of exact [asymmetric-region-agent10.md](../../merino-welsh-asymmetric-threshold/im-results/asymmetric-region-agent10.md) blob `cae65e618cee8ff3d7747c08233b86b0fea1c97e`, for the two-parameter universal characterization. This is a separate companion, not another original count; priority remains pending. In addition to §4 above, the following reconstructs the nontrivial sufficiency.

The tests imply w=sqrt(uv)>1: if u<=v and w<=1, either u=v=1 (h=2 fails) or take h=ceil(1/u)>=2. Then t=hu>=1 and w in [u,1]. The function (w+t)^2/(u+w²) decreases there because the derivative sign is u-tw<=0. The proposed dual test is therefore impossible once (1+hu)^2>(1+u)^(h+1). Its ratio decreases on [1/h,1/(h-1)] by logarithmic differentiation, so the endpoint suffices. Writing m=h-1, the ratio comparison is ((2m+1)/(m+1))²>(1+1/m)^m, checked for m=1,2 and for m>=3 by 49/16>e. This establishes w>1.

For a good maximal parallel class of size h (singleton allowed), D=deletion, K=contraction with remaining parallel loops removed. Both loopless coloopless, ranks r,r-1. Let A,B and C,E be their respective two axis values; p,q their base counts. The rank comparison/NBC argument yields C/A<=1/u, E/B>=v. By induction AB>=p², CE>=q². Splitting the rank sum gives axis values A+C and B+SE for S=sum_(j=0)^(h-1)b^j, and bases p+hq. Put s=sqrt(AB)/p>=1, z=q/(sp), xi=C/A, eta=E/B. Then xi eta>=z²; for fixed eta decrease xi to z²/eta, requiring eta>=max(v,uz²). The reduced product divided by AB is 1+Sz²+z²/eta+S eta, increasing on that domain since derivative S-z²/eta²>=S-1/(u eta)>0. Evaluate at eta=max(v,uz²). For z<=sqrt(v/u), the ratio (1+hz)^2/(1+z²/v) increases, since h-z/v>=h-1/w>0. For larger z the ratio (1+hz)^2/(1+Su z²) decreases, since h-Su z<=h-Sw<0. Both maxima occur at the boundary, where the proposed test is precisely sufficient. Thus (A+C)(B+SE)>=(sp+hq)^2>=(p+hq)^2. Duality covers a good series class.

For completeness reconstruct why the exceptional cases suffice. A connected non-rank-one matroid simplifies to a connected loopless coloopless S, deleting any entire parallel class preserves rank (otherwise that class and complement are rank-additive). If none of these classes is good, deletion of every representative e creates a coloop f in S whose class in M is singleton; equivalently {e,f} is a cocircuit of S. Consequently every maximal series class J of S contains at least two singleton representatives of M (apply the partner argument also to f). Their set J0 is a maximal series class of M: cocircuits lift from S by whole parallel classes. If contracting J0 creates a loop g, a circuit contained in J0+g containing g projects to a circuit of S. Orthogonality to every two-element cocircuit forces a circuit meeting a series class to contain the full class. Thus g's representative cannot be outside J and the projected circuit must equal J. Then J is itself a circuit and a component, because any circuit meeting it contains J and hence equals it. Therefore S is a circuit, and because J0+g meets at most one nonsingleton class there is at most one fat parallel bundle. Outside these cases J0 is a good series class. This proves structural exhaustiveness, including the rank-one base case.

For a circuit of t+1 representatives with t singleton classes and one class of size h (t,h>=1), bases=1+th, axes a(a^t-1)/u and b(b^h-1)/v. The first is simplification; for the second rank-sum over occupied classes with S_i=sum b^j, obtaining b prod S_i - prod(S_i-1)=b S_h. The tests at t,h imply b(a^t-1)>=t²u+tw and a(b^h-1)>=h²v+hw since tw,hw>=1. Multiplying and dividing by uv gives at least (th)²+th(2sqrt(th)+1)>=(1+th)². Direct sums multiply; induction is complete.

The log of a b^h/(sqrt(u)+h sqrt(v))² is strictly convex, with continuous minimizer 2/log b-sqrt(u/v), so the two neighboring integers (clipped at 1) suffice. For a,b>=2 h=1 is automatic and successive ratios after h=2 exceed one (at h=2 either b>=9/4 or sqrt(u/v)>1/2), so only h=2 in both directions. The a=2 boundary is b=25/9, and the diagonal x0. For the endpoint u->0, w>1: if a convergent subsequence w->w0<2, choose hu->2-w0 in the dual test, which would require w0² exp(2-w0)>=4, impossible on [1,2). Conversely fix w>2, v=w²/u; both continuous minima eventually lie below 1, so the automatic h=1 test suffices. Thus u b_min(1+u)->4. This verifies all analytic claims; the author's additional finite asymmetric example has not been independently replayed and is not a dependency of the theorem.

**Remaining obligations:** second persistent nonauthor review; rigorous priority/count adjudication; improved restricted thresholds for k>=3; explicit small matrices. General local-block theorem and improved finite arithmetic await independent review. No formalization claim beyond the exact Lean statements listed above.
