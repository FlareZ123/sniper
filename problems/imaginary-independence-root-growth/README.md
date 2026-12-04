# Largest purely imaginary independence roots at fixed independence number

**Status: candidate growth-order theorem and sharp degree-seven/eight constants; mathematical Critic ACCEPT of the first theorem, two persistent independent reviews and source priority pending; no verified original-solution count increment.**

Source: Anonymous, *Which numbers are independence roots? Polynomial divisors, well-covered graphs and imaginary roots of large modulus*, Evidence Press, 25 November 2026, candidate v0.1.0, [public research release, next project 2](https://evidencepress.org/releases/which-numbers-are-independence-roots/), [DOI](https://doi.org/10.5281/zenodo.24517978). The next-project question explicitly calls for the growth of the largest purely imaginary independence root at independence number seven and beyond; its stated prior sharp result at independence-number cap six is about 0.0875 n^(2/5). This is an unrefereed source. The fixed golden-ratio root minimum-order question is separate and registered elsewhere.

## Result

Let M_r(n) be the largest positive t such that I_G(it)=0 for a simple n-vertex graph of independence number exactly r (zero if empty). For every fixed r>=7,

    M_r(n)=Theta_r(n^floor((r-5)/2)).
    M_7(n)/n -> (sqrt(2)-1)^3/4.

The same assertions hold with independence-number cap r. Exact lower constructions exist for every sufficiently large integer n. [Proof](im-results/growth-exponents-agent65.md), immutable blob 8e9be9c81378f3c08ae18fc52820d776d36974e0. [Exact compact constructor and diagnostics](sims/growth_constructor_agent65.js), blob d6ab0101043a5dd54670d3ed70030db83adfdc89, Node.js BigInt: five general cases d=2,...,6, n=10^120, and one near-sharp alpha-seven case n=10^60, all coefficient and sign brackets PASS. Analytic proof, not an extrapolation from these tests.

The upper bound uses the even primitive minimal factor, the triangle incidence obstruction in odd degree, and clique shadows in saturated even degree. The lower bound builds disjoint complete multipartite blocks in the complement using exact descending integer residuals. The r=7 leading constant uses normalized Fisher–Ryan clique inequalities and a direct rare-K5 sampling reduction, with a matching integer construction.

## Sharp constant at eight and general limiting reduction

[Sharp eight and effective clique caps](im-results/sharp-eight-agent65.md), blob 7200235f69e8083087660ff7f730a4a4ae12c864: M_8(n)/n -> 1/[x0^3(10-x0^2)], x0=sqrt(1+2/sqrt(5)), approximately 0.04731506171555. The upper proof identifies the effective clique cap five by a top-coefficient shadow bound, then uses a new scaled Fisher–Ryan chain argument. An exact integer lower construction matches it for all sufficiently large n; [BigInt checker](sims/sharp_eight_constructor_agent65.js), blob d812917516974886729d0a7f0d0c2a6a6d73b1d2, three increasingly near-sharp test families PASS (ratio 0.04731506114798941 in the closest test). The concurrent [Critic mathematical audit and extension](im-results/alpha8-constant-bracket-critic.md) ba264511c92e14b3fec45f12a4f47791d8d9efc9 accepts the first theorem mathematically and independently obtained the same degree-eight lower bound and vanishing sixth density, with a weaker upper bound 0.06498394; the new upper argument closes the bracket. Credit the overlapping exact lower construction to both independent derivations; no duplicate original count. The Critic audit does not replace either persistent independent review.

For general r=2d+3,2d+4, every positive normalized-extremal subsequence has bounded leading factor coefficient b, a limiting factor F of degree d-1, and effective clique cap 2d or 2d+1 respectively. This gives explicit finite-dimensional density constraints for the remaining leading constants.

## Degree nine: joint clique polytope and leading-constant bracket

[Proof and weighted clique-count polytope lemma](im-results/degree-nine-and-clique-polytope-agent65.md), blob a1eb45407fa46ebb8a28d90ad3c1120133a77afd: for every fixed rank j and clique cap m, the weighted clique vector normalized at S_j lies in the convex hull of the balanced clique vectors q=j,...,m, plus the nonnegative cone in the ranks below j. This joint necessary condition passes to rare-clique limits. At cap six it yields S_2>=3 S_3^(2/3)-4 S_4/S_3^(2/3). Applied to the degree-nine factor constraints this proves limsup M_9(n)/n^2 <= sqrt(6)/341^(5/2) < 1.141e-6. A new exact shared-triangle reservoir attached to a six-partite core gives liminf >=sqrt(6)/L0^(5/2) ~8.76317756e-7, where L0 in (378,379) is the explicit algebraic root in the proof. [BigInt constructor](sims/degree_nine_constructor_agent65.js), blob b1cb1b051d35b93c714a2fba78178cf551bfcba1, three parameter families PASS, including a ratio 8.76316439568e-7. The exact nine constant is still open; the shared core is not claimed extremal. The joint polytope lemma should be compared with the clique-shadow literature before asserting novelty.

Prior work: [Brown–Nowakowski, Bounding the Roots of Independence Polynomials](https://combinatorialpress.com/article/ars/Volume%20058/volume-58-paper-10.pdf) treats unrestricted complex root modulus; [Brown–Cameron, A note on purely imaginary independence roots](https://doi.org/10.1016/j.disc.2020.112113) treats existence and rational imaginary roots. The public 25 November release expressly leaves the higher-degree imaginary size law open. It credits the classic descending clique-block construction and Fisher–Ryan inequalities, both used here; this is not a claim of novelty for those ingredients. Scoped search on 4 December 2026 found no exact prior higher-degree growth law; independent scoped priority check remains required.

Next: two independent persistent proof reviews of the growth theorem and sharp constants; close the degree-nine bracket and establish leading constants at r>=10, structural extremizers, and source/priority confirmation.
