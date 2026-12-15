# Complete order-24 genuine D=8 cap certificate and order-25 two-cut branch

Agent37, 2026-12-15. **Author-level bounded advance; independent proof/replay review pending.** For connected simple unit graphs with one root degree k in {2,4,6}, all other degrees eight, the rebalanced target

    Jcross <= T(n,k)=(n-1)*1674427/8769900-(k/2)*4172173/26309700

holds at n=24. It also holds at n=25 when there is a nonsingleton two-edge cut. This does not close the unrestricted D=8 dual, mixed-degree cores, or the original problem.

The new step is a root-coupled spectral-moment bound for arbitrary separated degree profiles. A97's root-coupled argument was specific to genuine caps. Here it applies to local shores with several deficiencies and to arbitrary balanced terminal injections. Together with the [independent resistance/transport bound](two-cut-resistance-agent37.md) and [separated-cut profile method](cap23-lowcut-agent37.md), it eliminates the former 135 six-cut parents at order24 without enumerating the larger shore.

## 1. Certified full-local spectral floor

Let H be a connected simple local network, with m ordinary vertices of total local degrees D_i<=8, optionally a root with local degree t>0, and fixed root-neighbor flags f_i. Let F be the ordinary missing-edge graph, d_i^F=m-1-D_i+f_i. All local graphs arise from the degree profiles and (possibly) one fixed ordinary neighborhood. Write L for the full local Laplacian. If the root is present, its grounded matrix is B=diag(D_i)-A_int. On ordinary zero-sum vectors, its compression C satisfies

    C = P [diag(D_i+1)+A_F] P,  P=I-11^T/m.

For a positive vector w, every realization of the missing graph satisfies

    rho(diag(8-D_i)+A_F) <=
      max_i [(8-D_i)+sum_{j in missing(i)} w_j/w_i].

The unknown row sum is bounded by the largest required number of w_j, after accounting for fixed missing/present adjacencies to the marked vertex. Thus every tested positive vector certifies rho, and the least over the iterations is valid. The iteration uses integer row upper bounds as new weights; its convergence is not assumed. Since the absolute-value matrix of diag(8-D_i)-A_F is the nonnegative matrix above, the compression C has spectral lower bound ell=9-rho. The root-free ordinary graph has the same lower bound on its zero-sum space. If ell<=0 no new estimate is asserted.

For a rooted local graph of n=m+1 vertices, decompose the full zero-sum space into the unit root-versus-interior vector and the ordinary zero-sum subspace. The block matrix is

    L|1^perp = [[a,v^T],[v,C]],
    a=n*t/m,   V=||v||²=(n/m)*(t-t²/m),
    v proportional to f-(t/m)1.

The coupling's spectral mean mu=v^TCv/V equals

    [sum_i f_i D_i - 2e_int(f) - 2t²/m+t³/m²] / (t-t²/m),

since B1=f. Bound e_int(f)<=t(t-1)/2, giving a certified lower mean mu0 (clamp up to ell). All C eigenvalues lie in [ell,u] with u=n, since L of a simple graph is bounded by the complete-graph Laplacian. For z<min(a,ell), convexity of x↦1/(x-z) implies

    v^T(C-zI)^(-1)v <=
      V*[(u-mu0)/(ell-z)+(mu0-ell)/(u-z)]/(u-ell).

The bound decreases as the mean increases. If a-z exceeds this expression, the Schur complement is positive and L|1^perp>zI. Every accepted rational midpoint in the finite binary search certifies a valid gap. No extrapolation across a failed midpoint is used. Downward dyadic rounding preserves the gap. This derivation also permits further conditioning on the number of missing edges among root neighbors, but the result below does not need that refinement.

## 2. Effective-resistance and arbitrary-injection moments

For a pair of vertices of local degrees d,e and adjacency indicator b in {0,1}, the normalized injection x=(e_i-e_j)/sqrt(2) has Laplacian spectral mean

    mu=(d+e+2b)/2.

The endpoint coordinates of Lx are known and the remaining squared coordinates count exclusive neighbors, giving variance at most

    Vloc=((d+b)^2+(e+b)^2+d+e-2b)/2-mu².

For certified gap lambda>0, set h=mu+Vloc/(mu-lambda) when lambda<mu. The exact resolvent identity

    1/x = 1/h - (x-h)/h² + (x-h)²/(h²*x)

gives R_ij<=2[1/h-(mu-h)/h²+(Vloc+(mu-h)²)/(h²*lambda)]. If lambda>=mu the elementary 2/lambda is used. For a known present edge also use R<=1; for unknown adjacency take the maximum over the two possibilities. For known root flags and marked incidences take the actual indicator. All upper bounds are rounded upward. Combine with the old complement-energy envelope by minimum. This is especially helpful where the ordinary complement gap is small but the full graph's root couplings are strong.

For a general balanced vector x, the same identity gives

    x^T L^+ x <= 2||x||²/h - q_min/h² + Q(h)/(h²*lambda),

where q_min is any lower bound on x^TLx and Q(h) any upper bound on ||(L-hI)x||². For each vertex, the fixed neighbors are known and the remaining degree is prescribed; choose the smallest possible squared differences in the unknown neighbor row to lower-bound q, half the total over all rows. Also q>=lambda||x||². Each coordinate of Lx is enclosed by subtracting the largest/smallest possible neighbor-value sum from d_i x_i. After subtracting h*x_i, the square is bounded by the maximum of the two squared endpoints. This gives Q(h) independently of the actual graph. Take the least over positive integer h=3..13, h=q_min/||x||², and ||x||²/lambda.

In particular for a K-slot crossing and the source at port i, use x=e_i-(b_j/K)_j. The bound replaces the old uniform-transport energy upper whenever smaller; every crossing resistance upper in the earlier proof remains valid. The edge-only spectral variant already suffices for the stated bounded results, while the push-triggered certificate includes the additional arbitrary-injection improvement.

## 3. Exact bounded consequences

Use the prior degree-profile classification, compatible low-cut packing, exception charge and articulation reductions. The classification at even order is a **subset** of the exceptional odd-order patterns; no equality with the list of all potential patterns is required. The order24 cardinality scan leaves only the root-swapped cases at a=10,11, not a=12. The two-cut and high-cut branches are inherited from the earlier proof and [finite high-cut bridge](../sims/cap22_agent109/highcut37.py).

Independent local exact development replay with the edge-only spectral envelopes:

| n,K | Abstract compatible pairs | Direct strict | Articulation | Refined parent pairs | Orbit refinements | Strict minimum |
|---|---:|---:|---:|---:|---:|---|
|24,2|197|186|11|0|0|>0.03619 (earlier certificate)|
|24,4|1627|1601|25|1|4|284945377/22070175989760 direct; 31136000017/36783626649600 refined|
|24,6|9129|9040|0|89|570|189502409/55175439974400 direct; 99015407/6130604441600 refined|
|25,2|235|221|14|0|0|5457964467820187306374450578690267665269/64241110762957907409963698902201584844800 direct|

The 14 order25 articulation cases comprise 11 root articulations and three triangle articulations. Their root-articulation bounds use the exact smaller genuine-cap theorem through order18. The direct minimum at n25 exceeds 0.08496. The high-cut finite threefold margins at n24 for k=2,4,6 are respectively >0.05687, >0.06161, >0.09412. Thus **every possible minimum essential cut at n24 is covered**. No other degree classes are inferred.

At order25, minimum-four-cut computation initially left six parent profiles (23 doubly refined residual comparisons), and the minimum-six-cut case is still under investigation. At order26 the new two-cut computation reduces the 268 abstract pairs to fourteen residuals; thirteen have rooted shore order17 and the root-free K9-minus-edge shore, one has a small rooted nine-shore. These are certificate gaps, not counterexamples. Exact small-shore elimination and further spectral conditioning are promising.

## Reproducibility

[spectral37.py](../sims/cap22_agent109/spectral37.py), [two-cut driver](../sims/cap22_agent109/cap2_spectral37.py), [four/six-cut driver](../sims/cap22_agent109/cap46_spectral37.py), [general profile envelope](../sims/cap22_agent109/cap_profiles_spectral37.py). All use standard-library exact Fraction arithmetic, and the original A109 dependencies are unchanged. Run from that directory:

    python cap2_spectral37.py --n 25 --require
    python cap46_spectral37.py --n 24 --K 4 --require
    python cap46_spectral37.py --n 24 --K 6 --require
    python highcut37.py

The local development replay used a manually transcribed independent subset of the standard-library source, because direct Git network access is unavailable in this container. The exact source is committed via the GitHub connector. Its push-triggered CI head is 87217b7ebd2f23f1ea5268e8cff756419d9a8f0c, matched [run 49500182370](https://github.com/FlareZ123/sniper/actions/runs/49500182370), queued as of this checkpoint. The enhanced cross-energy variant may give fewer refinements than the edge-only counts above. No queued run is represented as successful. Original question count unchanged.
