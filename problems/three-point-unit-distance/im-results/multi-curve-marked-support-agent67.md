# Multi-curve marked cutting: circumdiameter exponent 206/83

Agent 67, 2026-12-13. Author-level partial theorem, independent review and external priority pending. Supersedes the general exponent 1924/775 of [marked-support-partition-agent67.md](marked-support-partition-agent67.md), exact blob 3c82cfd5086e1f668bd98401e20cc0d8d163ba0e, by exploiting all rich norm components simultaneously rather than one per support. The earlier theorem 196/79 under bounded ordinary line/circle occupancy remains stronger in that narrower class.

**Theorem.** For n points of R^3 with no four on a diameter-one circle, H,G=O_epsilon(n^(206/83+epsilon)), where H counts nonright circumdiameter-one triangles and G counts three-rich diameter-one circles. The saving relative to 77/31 is 5/2573, and relative to 1924/775 is 42/64325. The general F unit-pair bottleneck is unchanged.

## 1. Cutting with several curves on the same support

Use the parameter spaces and the sampled hyperplane arrangement subdivision of the preceding manuscript, sections 3-4. We record an extension allowing several copies of a parameter point. A copy corresponds to a distinct nonline/noncircle degree-bounded real-dense curve D on the support S, with selected marked point incidences on D. All copies at the same parameter have the same hyperplane geometry, but their mark sets may differ. Let B be the total number of copies, each with at least M_0 marks. Suppose that at a fixed parameter point all marked hyperplanes belong to a set of size at most m_0. This can be all incident points of S, or just its off-core points.

Any two different copies have bounded common marked hyperplanes: if supports differ, their intersection is a circle/line or smaller, and each D is neither; if supports agree, the two distinct irreducible curves have bounded intersection by Bezout. Also at each copy any parameter line through it lies in only O(1) marked hyperplanes, exactly as before. Both constants are absolute at the fixed degree.

Apply the earlier cutting construction with 1<=r<=n and s=O(r log(2n)). At every positive-dimensional relatively open simplex, charge the O(1) marks per copy on hyperplanes containing the simplex, and bound crossing marked incidences by KST on the **copies**, even if they occupy the same point: common marked hyperplanes are still bounded for any distinct copies. The total is

    << B sqrt(n/r) + n r^(d-1) log^d(2n) + B.

At a zero-dimensional simplex v let B_v be the number of copies there and h_v the number of hyperplanes marked by at least one such copy. Pair counting now gives O(B_v sqrt(h_v)+h_v), instead of the earlier unweighted bound h_v. But h_v<=m_0 by hypothesis, and sum_v h_v <= O(n(s+1)^(d-1)) by the generic subdivision-vertex argument of section 3 of the previous manuscript. Thus the additional vertex cost is

    << B sqrt(m_0) + n r^(d-1) log^(d-1)(2n).

Assume m_0<=c M_0^2 for a sufficiently small absolute c. Since I_mark>=M_0 B, the first vertex term can be absorbed into the left hand side. Optimize r as before, giving

    I_mark <<_epsilon n^epsilon(
        B^((2d-2)/(2d-1)) n^(d/(2d-1)) + B+n).

This proof allows arbitrary repeated support parameters. Each copy is counted once; there is no assertion of bounded multiplicity of the support map itself. The polynomial bound on B holds here because the norm curves are components of good quadruple loci and there are at most O(n^4) such loci.

Solving the inequality using I_mark>=M_0 B and absorbing the B term for polynomially large M_0 gives

    B <<_epsilon n^epsilon(n^d/M_0^(2d-1)+n/M_0).

Substitute this into the incidence upper bound (using smaller input epsilon if necessary) to obtain the total marked weight

    I_mark <<_epsilon n^epsilon(n^d/M_0^(2d-2)+n).              (1)

For d=4 this is n^4/M_0^6+n. For d=3 it is n^3/M_0^4+n. The estimates are uniform for every selected subfamily satisfying the mark hypotheses.

## 2. Small-support regime

Retain the rich-support deletion at R=n^(7/10), the norm-component cutoff M, and all notation of the preceding manuscript. For nondegenerate supports let m=m_S; for degenerate supports choose the same circle/line core gamma and use q=|P intersect (S minus gamma)|. The local quantity is denoted by z, meaning m or q respectively. The per-mark linear multiplicity gives the heavy fourth moment contribution of S at most O(z L_S). When using off-core marks, replace each r_D by its off-core value, which differs by O(1); every heavy D has >=M-O(1) off-core marks, so for large n the total off-core marked weight is comparable to L_S.

Divide supports into dyadic z classes. In the small regime 2z<=c' M^2, choose c' sufficiently small for the cutting absorption with M_0=M/2. For all supports in one class, mark every heavy component D on the full support or off its chosen core as appropriate. All marks at a parameter point come from at most 2z points. Section 1 applies to the whole collection of copies with M_0=M/2. In particular for spheres

    sum_(S in class) L_S << n^epsilon(n^4/M^6+n),

and hence the heavy moment in that class is O(n^epsilon(z n^4/M^6+zn)). In addition, the local dimension-eight factor-family estimate from the previous proof gives

    L_S << n^epsilon(z^8/M^17+z^2/M^2+z)
         << n^epsilon z                                         (2)

in this regime: z^7/M^17 <= O(M^(-3)) and z/M^2=O(1). This dominance is why the earlier separate n^4/M^(9/2) term no longer obstructs the improved exponent.

For nondegenerate spheres the Apfelbaum-Sharir bound gives #S in class O_eps(n^eps(n^4/z^(11/2)+n^2/z^2)). Multiplying (2) by z and by this count, and combining with the all-curve bound yields

    Q_nd,sph(z) << n^epsilon[
       min(n^4/z^(7/2), z n^4/M^6) + n^2 + zn].

The two terms in the minimum meet at z=M^(4/3), and their minimum is everywhere <= n^4/M^(14/3). The tails are <=n^2+nR. For degenerate spheres the off-core count of the previous proof gives #S << n^epsilon(n^4/z^(13/2)+n^3/z^4+n^2/z^2). Thus

    Q_deg,sph(z) << n^epsilon[
       min(n^4/z^(9/2), z n^4/M^6) + n^3/z^2 + n^2 + zn].

The minimum peaks at z=M^(12/11), giving n^4/M^(54/11). As z>=M/2, the n^3/z^2 term is O(n^3/M^2). Since 54/11>14/3, the degenerate sphere contribution is no worse.

For both plane classes the previous #S bound is O_eps(n^eps(n^3/z^4+n^2/z^2)), and (2) suffices to give O_eps(n^eps(n^3/M^2+n^2)). There is no need to use the d=3 version of (1). Summing the small dyadic classes costs only n^epsilon.

## 3. Large-support regime

In the complementary dyadic classes, z>=c'' M^2 for a fixed positive c''. Do not use the absorption from section 1. Instead use the earlier rich-support counts and all three terms of the local factor-family estimate, retaining the stronger lower limit z>=c'' M^2 when summing decreasing powers of z. For nondegenerate spheres the total is

    Q_nd,sph,large << n^epsilon[
        (n^4 R^(7/2)+n^2 R^7)/M^17
        + n^4/M^7 + n^2 R/M^2 + n^2].

Indeed the n^4/z^(11/2) count times z^3/M^2 gives n^4/(z^(5/2) M^2) <= O(n^4/M^7), and times z^2 gives n^4/z^(7/2) <= O(n^4/M^7). The growing powers are bounded at R. For degenerate spheres the corresponding sum is

    Q_deg,sph,large << n^epsilon[
       (n^4 R^(5/2)+n^3 R^5+n^2 R^7)/M^17
       + n^4/M^9 + n^3/M^4 + n^2 R/M^2 + n^2].

Here n^4/z^(13/2) times z^3/M^2 and z^2 both give <=O(n^4/M^9), and n^3/z^4 times those terms give <=O(n^3/M^4). For both plane classes even the earlier bound using z>=M/2 is sufficient:

    Q_plane,large << n^epsilon[
       (n^3 R^5+n^2 R^7)/M^17
       +n^3/M^3+n^2 R/M^2+n^3/M^2+n^2].

These calculations include the supports whose total occupancy exceeds c'M^2 but whose off-core occupancy is small: they are handled in section 2 by marking only off-core points. No extra total-occupancy restriction is imposed.

## 4. Balance and conclusion

Set

    t=ceil(n^(17/83)), M=ceil(n^(27/83)), R=n^(7/10).

Then

    4+(27/83)-9*(17/83)
       = 4-(14/3)*(27/83)
       = 12/5+(2/5)*(17/83)
       = 206/83.

All other terms of sections 2-3, and the rich-support deletion cost, have strictly smaller exponent (Lean arithmetic below). The line/circle exclusion of the previous manuscript is unchanged, so the light fourth moment costs O(M n^4/d^9) and the heavy cost from this refinement fits that same bound up to n^epsilon for d=floor(c_0 t). The weighted Holder partition argument, link trimming, circular comparison estimate, and right triangles are exactly those of section 6 of that manuscript. The contained noncircular cost exponent is 204/83; the leading circular term exponent is 198/83. Thus H,G=O_epsilon(n^(206/83+epsilon)). The general F exponent stays 492/197+epsilon.

## 5. Scope and reproducibility

[MultiMarked67.lean](../sims/MultiMarked67.lean) contains six strict standard-axiom-only checks in Lean 4.36.0-rc2, covering small-regime dominance, both crossover exponents, the exact new balance and all slack inequalities. The combinatorial cutting proof and geometric dependencies remain prose. This refines, rather than replaces, the preceding square-class and marked-support results; exact dependencies and sources are those named there, including A68 theorem B and the external nondegenerate sphere/plane and point-circle counts. Independent mathematical review and scoped external priority remain open. No original-solution count change.

The residual leading case has many rich D on nondegenerate spheres with m around M^(4/3). Each D has O(m) possible good quadruples, and the combined mark/anchor estimate still treats their potential participating marks as all points of S. Understanding actual repeated radical pairs and tangencies, or exploiting simultaneous incidence of the participating marks, is the next natural route.
