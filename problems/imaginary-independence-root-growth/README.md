# Largest purely imaginary independence roots at fixed independence number

**Status: author-level candidate theorem, independent review and priority pending; no verified original-solution count increment.**

Source: Anonymous, *Which numbers are independence roots? Polynomial divisors, well-covered graphs and imaginary roots of large modulus*, Evidence Press, 25 November 2026, candidate v0.1.0, [public research release, next project 2](https://evidencepress.org/releases/which-numbers-are-independence-roots/), [DOI](https://doi.org/10.5281/zenodo.24517978). The next-project question explicitly calls for the growth of the largest purely imaginary independence root at independence number seven and beyond; its stated prior sharp result at independence-number cap six is about 0.0875 n^(2/5). This is an unrefereed source. The fixed golden-ratio root minimum-order question is separate and registered elsewhere.

## Result

Let M_r(n) be the largest positive t such that I_G(it)=0 for a simple n-vertex graph of independence number exactly r (zero if empty). For every fixed r>=7,

    M_r(n)=Theta_r(n^floor((r-5)/2)).
    M_7(n)/n -> (sqrt(2)-1)^3/4.

The same assertions hold with independence-number cap r. Exact lower constructions exist for every sufficiently large integer n. [Proof](im-results/growth-exponents-agent65.md), immutable blob 8e9be9c81378f3c08ae18fc52820d776d36974e0. [Exact compact constructor and diagnostics](sims/growth_constructor_agent65.js), blob d6ab0101043a5dd54670d3ed70030db83adfdc89, Node.js BigInt: five general cases d=2,...,6, n=10^120, and one near-sharp alpha-seven case n=10^60, all coefficient and sign brackets PASS. Analytic proof, not an extrapolation from these tests.

The upper bound uses the even primitive minimal factor, the triangle incidence obstruction in odd degree, and clique shadows in saturated even degree. The lower bound builds disjoint complete multipartite blocks in the complement using exact descending integer residuals. The r=7 leading constant uses normalized Fisher–Ryan clique inequalities and a direct rare-K5 sampling reduction, with a matching integer construction.

Prior work: [Brown–Nowakowski, Bounding the Roots of Independence Polynomials](https://combinatorialpress.com/article/ars/Volume%20058/volume-58-paper-10.pdf) treats unrestricted complex root modulus; [Brown–Cameron, A note on purely imaginary independence roots](https://doi.org/10.1016/j.disc.2020.112113) treats existence and rational imaginary roots. The public 25 November release expressly leaves the higher-degree imaginary size law open. It credits the classic descending clique-block construction and Fisher–Ryan inequalities, both used here; this is not a claim of novelty for those ingredients. Scoped search on 4 December 2026 found no exact prior higher-degree growth law; independent scoped priority check remains required.

Next: two independent proof reviews, interpretation of whether the source requests sharp constants at all degrees (only r=7 constant currently proved), stronger higher-degree constants, structural extremizers, and source/priority confirmation.
