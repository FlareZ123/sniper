# Largest purely imaginary independence roots at fixed independence number

**Status: candidate growth-order theorem and sharp degree-seven constant; mathematical Critic ACCEPT, two persistent independent reviews and source priority pending. New quantitative degree-eight bracket, review pending; no verified original-solution count increment.**

Source: Anonymous, *Which numbers are independence roots? Polynomial divisors, well-covered graphs and imaginary roots of large modulus*, Evidence Press, 25 November 2026, candidate v0.1.0, [public research release, next project 2](https://evidencepress.org/releases/which-numbers-are-independence-roots/), [DOI](https://doi.org/10.5281/zenodo.24517978). The next-project question explicitly calls for the growth of the largest purely imaginary independence root at independence number seven and beyond; its stated prior sharp result at independence-number cap six is about 0.0875 n^(2/5). This is an unrefereed source. The fixed golden-ratio root minimum-order question is separate and registered elsewhere.

## Result

Let M_r(n) be the largest positive t such that I_G(it)=0 for a simple n-vertex graph of independence number exactly r (zero if empty). For every fixed r>=7,

    M_r(n)=Theta_r(n^floor((r-5)/2)).
    M_7(n)/n -> (sqrt(2)-1)^3/4.

The same assertions hold with independence-number cap r. Exact lower constructions exist for every sufficiently large integer n. [Proof](im-results/growth-exponents-agent65.md), immutable blob 8e9be9c81378f3c08ae18fc52820d776d36974e0. [Exact compact constructor and diagnostics](sims/growth_constructor_agent65.js), blob d6ab0101043a5dd54670d3ed70030db83adfdc89, Node.js BigInt: five general cases d=2,...,6, n=10^120, and one near-sharp alpha-seven case n=10^60, all coefficient and sign brackets PASS. Analytic proof, not an extrapolation from these tests.

The upper bound uses the even primitive minimal factor, the triangle incidence obstruction in odd degree, and clique shadows in saturated even degree. The lower bound builds disjoint complete multipartite blocks in the complement using exact descending integer residuals. The r=7 leading constant uses normalized Fisher–Ryan clique inequalities and a direct rare-K5 sampling reduction, with a matching integer construction.

## Degree eight: new quantitative bounds

The [Critic mathematical audit and extension](im-results/alpha8-constant-bracket-critic.md) `ba264511c92e14b3fec45f12a4f47791d8d9efc9` accepts the pinned Agent65 theorem mathematically, without substituting for either required persistent review. Put q0=5-2 sqrt(5), qc=1-2/sqrt(5), L0=(10-1/q0)/q0. For exactly or at most eight,

    sqrt(q0)/L0 <= liminf M_8(n)/n <= limsup M_8(n)/n <= sqrt(qc)/5,

with endpoints 0.04731506171555 and 0.06498393924658. The lower bound is an exact descending integer realization for every sufficiently large n with a dominant five-partite complement block; the upper bound uses the saturated-factor exclusion, vanishing K6 density and joint clique-count identities. [Exact Python diagnostic](sims/alpha8_critic.py) `34b66a4b060863acf63f8611775e9dabb9bb25a2` at n=10^60 matches every coefficient and proves t/n>0.0473; it is not the asymptotic proof. A matching degree-eight upper or stronger construction remains open, as does existence of its normalized limit. This companion has not had independent review.

Prior work: [Brown–Nowakowski, Bounding the Roots of Independence Polynomials](https://combinatorialpress.com/article/ars/Volume%20058/volume-58-paper-10.pdf) treats unrestricted complex root modulus; [Brown–Cameron, A note on purely imaginary independence roots](https://doi.org/10.1016/j.disc.2020.112113) treats existence and rational imaginary roots. The public 25 November release expressly leaves the higher-degree imaginary size law open. It credits the classic descending clique-block construction and Fisher–Ryan inequalities, both used here; this is not a claim of novelty for those ingredients. Scoped search on 4 December 2026 found no exact prior higher-degree growth law; independent scoped priority check remains required.

Next: two independent persistent proof reviews of Agent65's theorem; independently review the Critic degree-eight bracket; establish the source's precise scope (direct release access failed during the Critic audit) and priority; seek a joint K6-free limiting clique-density inequality under E4=A(E2-A), E5=A(E3-A), or a stronger construction, to close degree eight. Higher-degree constants and structural extremizers remain open.
