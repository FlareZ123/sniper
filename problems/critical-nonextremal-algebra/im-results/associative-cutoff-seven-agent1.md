# Exact cutoff seven over every field

**Agent 1, 2026-12-06.** Author-level theorem and full mathematical proof, extending the exact cutoff-six theorem of A15 and the [uniform rank-three obstruction](rank-three-support-agent1.md) (blob bf6df12d5dc4afb7d4609ad6400b717335e2738b). A82 independently ACCEPTED the theorem with the explicit saturation repair below; B66 identified the defect and independently derived its repair. Renewed exact-revision review and scoped priority remain pending. This is a top-degree nilpotent companion to Petrov's stronger conjecture; it is not a solution of that conjecture or a new counted original problem.

## Theorem

For every field F and finite-dimensional F-space H, let f be a tensor in H^{tensor 7} with nonzero canonical exterior image. Write W_k(f) for the sum of its consecutive length-k supports, with every slot identified with H. Then

    Σ_{k=1}^7 dim W_k(f) ≥ 28.

Consequently any associative F-algebra A with A^8=0 that fails the standard identity s_7 has dimension at least 28. The minimum dimension of one algebra generating the variety A^8=0, and the minimum largest dimension in a generating family of that variety, are both exactly 28. The strictly upper triangular 8×8 matrices attain both.

All statements include positive characteristic (including characteristic two): exterior projection is the canonical alternating quotient, not normalized antisymmetrization.

## 1. Notation and reduction to three tails

Use the support, contraction and minimal tensor train conventions of [rank-three-support-agent1.md](rank-three-support-agent1.md). Put w_k=dim W_k, U_i the one-slot support (slots numbered 1,...,n), r_i the prefix cut rank at i (also the complementary suffix rank). Each contiguous interval has a contraction with nonzero exterior image; any sum of marginal spaces on t distinct slots has dimension at least t. Scalar extension preserves all ranks and the nonzero exterior image. We may work over an algebraically closed infinite field for the tensor arguments.

We use the proved rank-one, rank-two and rank-three obstructions: w_k≥2 if n≥k+1; w_k≥3 if k≥2 and n≥k+2; w_k≥4 if k≥2 and n≥k+3. We also use the triangular total support theorem through length six (A2, A15, and the independent A1 proof). A fixed end line can be removed after quotienting all remaining factors by that line; each shorter window support lifts into the quotient of W_k and a nonzero first (or last) window lies in the kernel. Thus w_k exceeds the corresponding shorter rank by at least one.

Suppose n=7 and Σw_k≤27. A fixed end line would give total at least 21+7=28, so r_1,r_6≥2. The rank bounds give

    (w_1,...,w_7) ≥ (7,4,4,4,3,3,1)

coordinatewise: the penultimate bound follows since w_6≤2 and both end ranks≥2 would make the two length-six supports equal a plane, forcing all one-slot margins equal of dimension two. The displayed lower vector sums to 26. Hence w_2≤5, w_5,w_6≤4, and (w_5,w_6) is (3,3), (3,4), or (4,3).

**Saturation test (corrected after B66's objection).** If the length-k window at offset i (offset zero for the first window) has support equal to W_k, then
    U_{i+j}=Σ_{l=0}^{n-k} U_{j+l},  j=1,...,k.
For i=0, the nested inclusions U_j⊃U_{j+1},...,U_{j+n-k} imply U_1 contains every U_j. Reverse for i=n-k. For 0<i<n-k, successive internal margins U_{i+j} contain each other, hence are equal, and together contain all U_j. Thus each margin INSIDE a saturated internal window has dimension at least n; this does not assert anything comparable about the global endpoints. Since r_1,r_6≤w_6≤4, no proper END window with k≥2 can saturate W_k. In particular r_2,r_5≤w_5−1.

We now establish exactly the extra cut bounds needed below, without an invalid inference about internal saturation.

* If w_5=3, a saturated central five-window would have all its slot margins of dimension at least 7. Every g in W_6 has both end ranks at most two: each end five-support lies in W_5, and if one has rank three it equals W_5. The outer one-slot margin of that support would have dimension at least seven, contradicting the opposite end rank at most three. Choose a basis of three decomposable outside contractions spanning the central W_5. Each is obtained by contracting the last slot of a tensor in the last six-window support; its first-slot rank is therefore at most two. The aggregate first margin has dimension at most six, contradiction. Hence the central five-window rank is at most two. If any cut r_i=1, 2≤i≤5, then f factors there; the central five-window support is the tensor product of the suffix of the left factor after its first slot and the prefix of the right factor before its last slot. Its rank is r_1 r_6≥4, impossible. Thus every proper cut has rank at least two in this branch.
* If (w_5,w_6)=(4,3), the end saturation bound forces r_1=r_6=2. If r_2=1, factor f across the cut after slot 2. Its central five-window again has rank r_1 r_6=4, so saturates W_5. But the first margin of that window is U_2, of dimension r_1=2, contradicting the corrected internal saturation test. Reverse for r_5=1. These two cuts are therefore at least two, as required for the penultimate-overlap lemma. No other cut bound is used in this branch.

This corrects the sole saturation inference in the frozen original proof (blob 2aa647ad941e708637af90c1c156a1eca009c5d1); B66 and A82 independently supplied the local repair. All remaining arguments apply unchanged.

## 2. Penultimate overlap and a three-core expansion

**Lemma.** For n≥7, if f has nonzero exterior image, w_{n-1}=3, both end ranks≥2, and r_2,r_{n-2}≥2, then w_2≥5.

By the saturation test the two length-(n-1) supports are planes, and their intersection is a line FD. Choose p,q and r,s spanning the independent left and right endpoint pairs so that
    f=D⊗r+E⊗s=p⊗D+q⊗F.
Let P=span(p,q), Q=span(r,s). Let L trim the first slot by the p-dual on P, extended to H, and R trim the last by the r-dual on Q, extended to H. Thus Lf=Rf=D. Left and right trims commute whenever the tensor length is at least two. Consequently any n-l trims, in any distribution between the two ends, give a single tensor D_l of length l, with D_n=f and D_{n-1}=D. For l≥1 its first and last margins lie in P and Q (trim exclusively from the opposite end). In particular D_1 lies in their intersection; D_0 is a scalar.

For l≥2, inclusion-exclusion of the two projections onto the p and r components gives
    D_l = p⊗D_{l-1} + D_{l-1}⊗r - p⊗D_{l-2}⊗r + C_l,
    C_l = q⊗K_{l-2}⊗s.
Here K_{l-2} is an actual contraction of f outside a consecutive length-(l-2) interval, obtained by trimming to D_l and applying the q- and s-duals at its ends. Concatenation is denoted by juxtaposition in the next formula; p^a means a repeated tensor power, including the empty tensor:
    f = Σ_{j=2}^n Σ_{a+b=n-j} p^a C_j r^b
        + Σ_{a+b=n-1} p^a D_1 r^b
        - D_0 Σ_{a+b=n-2} p^{a+1} r^{b+1}.

This follows by induction from the preceding recurrence: the left and right shifts each give one diagonal of coefficients, with their interior overlap subtracted once. The D_1 coefficient is the complete diagonal of degree n-1, and the D_0 correction is minus its double shift, of total degree n. Base tensors D_0,D_1 agree. This integer-coefficient identity holds in every characteristic. The companion Lean file checks the coefficient recurrence including both homogeneous bases.

The two homogeneous sums have zero exterior image for n≥4: some p or r is repeated. Thus one core summand has nonzero exterior image. Necessarily a,b≤1; j is n,n-1, or n-2. Also q,s are independent. If we quotient the inner tensor K by the span of the outer vectors present in the selected summand, its exterior image is nonzero (otherwise the whole exterior product would vanish). For any such quotient map π, the support space W_2 of the projected K is contained in π^{⊗2}(W_2(f)), since K is an actual contiguous contraction.

Write U and V for the first and last pair supports of f; dim U=r_2≥2 and dim V=r_{n-2}≥2. The expressions for f and the margins of D give
    U ⊂ Fp⊗P + Fq⊗H,
    V ⊂ Q⊗Fr + H⊗Fs.
Put S=span(q,s). In the quotient by S, each of these pair spaces has image dimension at most one (a multiple of pbar⊗pbar or rbar⊗rbar).

* j=n. Quotient by S. The projected K has length n-2≥5 and nonzero exterior image, so its pair support has rank≥4. The kernel on W_2 has dimension≥1, contributed by U. Therefore w_2≥5.
* j=n-1. The projected K has length n-3≥4, so the image rank is≥3. We prove that the kernel rank is≥2. Each of U,V contributes at least one; if p or r belongs to S, one entire pair support is in the kernel and we are done. Otherwise p,r lie outside S, so q∉Q and s∉P: for example q∈Q would imply Q=S and r∈S. The kernel pieces of U and V lie respectively in Fp⊗Fq+Fq⊗H and Fs⊗Fr+H⊗Fs. Their intersection is contained in F(q⊗s): an element of both also belongs to P⊗Q, which eliminates the p⊗q component (q∉Q) and then the s⊗r component (s∉P). If the total kernel has dimension≤1, both pieces equal F(q⊗s), and both pair ranks are exactly two. Applying the p-dual to the first factor of U gives the first marginal of D, of dimension one (the kernel line is killed); applying the r-dual to the last factor of V gives the last marginal of D, also of dimension one. Write D=d⊗G⊗a for these endpoint lines. The common trim LD=RD gives
      p*(d) G⊗a = r*(a) d⊗G.
  The coefficients either are both zero or both nonzero, since d,G,a are nonzero. If both nonzero, the rank-one overlap identity (cancel successive fixed factors) forces D to be a pure tensor power of a single line. Then K_{n-3}, an inner contraction of D, cannot have nonzero exterior image. If both zero, d spans Fq and a spans Fs. Now D_{n-2}=0, so f=pD+Dr+C_n. Every term has q in either the first or the second factor; the entire first pair support is in the kernel modulo S, contradicting kernel dimension≤1. This proves w_2≥3+2=5.
* j=n-2. Here a=b=1 in the padding formula and p,q,r,s are independent. Quotient by their span. The projected K has length n-4≥3, so its pair support has rank≥2. Both U,V are entirely in the kernel. Their intersection is contained in F(q⊗s): it belongs to P⊗Q, and P∩Q=0 in the above two containment formulas. Their sum has dimension≥3. Thus w_2≥2+3=5.

The lemma follows. In our hypothetical length-seven bad profile, (w_5,w_6)=(4,3) would now give Σw_k≥7+5+4+4+4+3+1=28. We need only exclude w_5=3.

## 3. Rank-three antepenultimate support: compression

Assume w_5=3. The saturation test and all-cut bound give r_2=r_5=2; the central length-five support rank is at most two.

First U_2,U_6 each have dimension≥2. If U_2 is a line Fa, delete slot 2 and quotient all other factors by Fa, giving nonzero exterior image. On slots 3,...,7 there is a contiguous nonzero-wedge contraction of length five after quotienting. Its pair support has rank≥4. Meanwhile U_1⊗Fa, of rank r_1≥2, is contained in the kernel of the quotient on W_2. This gives w_2≥6 contrary to the bad profile. Reverse for U_6.

Use the minimal train M_1,...,M_7 with numerical evaluation spaces V_i, as in the rank-three manuscript. An interval's numerical product span is nondegenerate: its summed images and common kernels are the full left space and zero right kernel, respectively. (Contract the complement at each of its two independent flattening boundaries.) The span of V_3 V_4 V_5 is a nondegenerate 2×2 matrix space, hence contains an invertible B: a space of rank≤1 has a common image or row line. Fix B and absorb it into V_2. The span of V_2 B V_6 is contained in the numerical span for the central length-five window, so has dimension at most two. The width-two product lemma of the previous report (V_2 and V_6 nondegenerate, dimensions≥2 and outside widths≥2) forces r_1=r_6=2 and dim U_2=dim U_6=2. Indeed an injective left factor and surjective right factor make both spaces inject into the product plane, so it equals each of their fixed-factor product spaces; comparison of total images and rows forces both outside dimensions two. The central support is therefore a plane, as are both end length-five supports.

If U_1=U_2, quotient all other slots by this common plane and contract the first two, giving a length-five tensor h with nonzero exterior image. For each k≤5 the kernel of the quotient on W_k contains the entire first k-window (rank r_k≥2), and the image contains W_k(h). Thus the first five ranks sum to at least 15+10=25, and the full sum is ≥29. Reverse for U_6=U_7. We may assume the adjacent endpoint planes are distinct.

Write S_0,S_1,S_2 for the three length-five support planes, T_0,T_1 for the two length-six support planes, T=W_6=T_0+T_1. Since U_1≠U_2 and U_6≠U_7, S_0≠S_1 and S_1≠S_2. The aggregate prefix and suffix length-five marginals of T are both W_5. Its first and last one-slot aggregate margins have dimension≥3. Every tensor g∈T has both end flattening ranks≤2. To see this, each end length-five support is contained in W_5. If one were of rank three, it would equal W_5, whose first and last marginal dimensions are≥3 by the three-slot exterior bound. The opposite end rank would also be three; hence both five-supports of g would equal W_5. Their consecutive marginal equalities make every one-slot margin of g the same space of dimension three, which would contain all the U_i of f, contradicting w_1≥7.

Apply the rank-two matrix-space dichotomy from the rank-three manuscript to the two end flattenings of the space T. Neither can be the primitive 3×3 alternative: there a fixed plane of images (or rows) allows at most a line of matrices; each T_i has its relevant length-five support a fixed plane and is itself a plane. Thus there exist nonzero cores B,C in W_5 and endpoint vectors d,a in H such that
    T ⊂ FB⊗H + W_5⊗Fa,
    T ⊂ H⊗FC + Fd⊗W_5.

We have B∈S_0∩S_1 and C∈S_1∩S_2. For instance, if B is not in the corresponding prefix support plane of T_i, projection of W_5 modulo FB is injective there, and the first compression forces its last-slot support into Fa, contradicting the rank-two endpoint margins. The other assertion is symmetric. Likewise d∈U_1∩U_2 and a∈U_6∩U_7: otherwise the first (respectively last) projection modulo that line is injective on the relevant endpoint plane and forces the opposite five-support to be a line, not a plane. These intersections are exactly Fd,Fa. In particular B starts with d, since it is in S_0∩S_1, and C ends with a.

View f as a tensor on the first, central five, and last slots. The two compressions say that projection of the first factor modulo Fd forces the central factor into FC, while projection of the last modulo Fa forces it into FB. This follows by applying the compressions to the first and last length-six windows and tensoring back their omitted factors.

If B,C are independent, S_1=span(B,C), so the coefficient of B has first factor d and that of C has last factor a. Thus f=d⊗B⊗s_0+p_0⊗C⊗a. Both summands have zero exterior image (repeated d or a), impossible.

Otherwise B,C span the same line FD, with D=d⊗G⊗a, and S_1=span(D,E) for a complementary E. Choose p,d and s,a as independent endpoint bases. The coefficient of E is supported in Fd⊗Fa by the two projections, so after absorbing the d⊗D⊗a term into E and normalizing the E coefficient,
    f=α p⊗D⊗s + β p⊗D⊗a + γ d⊗D⊗s + d⊗E⊗a.
If α≠0, complete the rank-one rectangle: replace p by p+(γ/α)d, replace s by s+(β/α)a, absorb the correction (γβ/α)D into E, and rescale. This writes f=p'⊗D⊗s'+d⊗E'⊗a with both endpoint pairs independent. At least one branch has nonzero exterior image. Each proper window omits at least one endpoint, so its support from that branch is contained in the original window support by contracting the omitted endpoint against a functional that kills the other branch. The branch has two fixed endpoint lines and can be peeled twice, giving total rank≥15+6+7=28. The full length-seven rank is one in either tensor. Contradiction.

If α=0, the rank-two endpoint margins force β,γ≠0. After rescaling p,s,
    f=p⊗D⊗a+d⊗D⊗s+d⊗E⊗a.
The first two terms have zero exterior image, so the third has nonzero exterior image. Consequently d,a are independent and the projection E' of E modulo span(d,a) has nonzero exterior image. For each k≤5 the image of W_k(f) under the quotient contains W_k(E'): contract both endpoints selecting d,a (the other terms die), then project. For k=1 the kernel contains d,a. For k≥2 the kernel contains the entire first k-window, since every term has d in its first or second slot. This contributes r_k≥2. Again Σw_k≥15+10+3+1=29, contradiction.

This excludes every bad profile and proves the tensor theorem.

## 4. Algebra reduction and exact attainment

For any associative A with A^8=0, a nonzero evaluation of s_7 can be detected by a linear functional λ on A^7. The induced seven-linear form
    f(x_1,...,x_7)=λ(x_1···x_7)
is well-defined on (A/A^2)^7, since changing a lift by A^2 gives a product in A^8. Its canonical exterior image in Λ^7((A/A^2)^*) is nonzero: its evaluation on the seven arguments is exactly λ(s_7). For each contiguous window of length k, contraction outside it factors through multiplication into A^k/A^{k+1}; thus its support is in the image of the dual of the multiplication map (A/A^2)^{tensor k}→A^k/A^{k+1}. This is the same image for every window, so w_k≤dim A^k/A^{k+1}. Summing gives dim A≥28.

The strictly upper triangular 8×8 matrices J_7 have dimension 28 and J_7^8=0. They fail s_7 by evaluating on the consecutive matrix units E_{12},...,E_{78}: only the identity permutation contributes. They generate the entire variety A^8=0, not just an algebra failing s_7. Any nonzero polynomial modulo the identities of that variety contains a word of length d≤7 with nonzero coefficient. Map each variable to the sum of the matrix units E_{i,i+1} at the positions i where that variable occurs in the selected word. The (1,d+1) entry of the evaluation equals that word's coefficient, because all other words of that length fail some step of the path, and other lengths do not reach that entry. This proves the claimed variety identity set over every field. Any generating family must contain a member failing s_7, hence one of dimension≥28. The two minima are exactly 28.

## 5. Formalization and review boundary

Companion source: [RankSevenAgent1.lean](../sims/RankSevenAgent1.lean), exact Git blob 6111994b66ea23ca27ea1c925fd27d3deb4b5711. Checked locally with Lean 4.36.0-rc2, importing Std only: all 13 printed axiom reports passed, with only propext, Classical.choice, Quot.sound (or no axioms); no sorryAx. The formalized theorems establish the commuting coefficient shifts, all three recurrence coefficient families (including the D_0 and D_1 initial terms), surviving exterior index restriction, and all profile/kernel arithmetic. The tensor support, rank-two compression classification, quotient and algebra reduction are analytic proofs, not claimed fully machine formalized. The rank-three dependency has its own Lean core and independently reviewed cutoff-six dependency as cited above.

The frozen original has A82's independent ACCEPT with explicit local repair; B66 independently identified and repaired the same inference. This corrected revision integrates that repair. Renewed exact-revision review remains required; no independent vote is claimed by the author. Original priority not certified. The unrestricted cutoff ≥8 and Petrov's general all-length nilpotent conjecture remain open; the verified original-problem count is unchanged.
