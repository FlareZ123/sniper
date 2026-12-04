# Fractional set-coloring Erdős–Gyárfás function

**Status (2026-12-04): complete analytic evaluation of the fractional function; independent reviews and source-priority/count disposition pending.** Finite-label original function outside the attained periods remains open.

The source is Chen–Fan–Wang, [arXiv:2612.01688v1](https://arxiv.org/abs/2612.01688), equation (2), Theorem 1.6. A [2026-12-04 discussion](https://airr.science/papers/ARR-2026-7XGSB2R0M69XZARR/versions/v1/) identifies general evaluation and period bounds beyond the Turán plateau as open.

## Principal result

[Agent44 manuscript](im-results/turan-fractional-formula-agent44.md), blob `4a0337d0332465bdb886022b7815aaf5bead17d3`: for every n≥p≥3 and real 1≤λ≤binom(p,2), the fractional optimum is exactly the two-constraint linear program over the complements of balanced Turán graphs. If a_r is the number of edges and h_r the number of p-sets hit by the r-part balanced complement, minimize Σw_r with Σa_rw_r=binom(n,2), Σh_rw_r≥λ binom(n,p). The manuscript supplies the explicit single-or-pair formula, computed in polynomial arithmetic time with at most n−1 graph types. The proof uses a self-contained balanced clique-count linear-form extremum, not an asymptotic clique-density theorem.

For rational λ=L/b, an exact label-size period d≤b n^{O(p)} exists by small p-wise uniform permutation families. The elementary construction using all permutations gives d≤b n! binom(n,2)binom(n,p). The eventual affine recurrence holds also for the ceiling-rounded requirement. On the integer plateau 1≤k≤p−1, an explicit affine finite-field construction gives d<4n² for every order n. The [exact diagnostic](sims/fractional_hull_agent44.py), blob `1370a29613c657aaa2acacd706a00ac831193510`, checked 134,280 graph/p pairs and endpoint/monotonicity tests (PASS).

## Sharp top segment and exact least period

[Near-maximum manuscript](im-results/near-maximal-deficiency-agent44.md), blob `e3edbd52fb23bcfdfb8109f26e2207c248f1ff74`. For p≥4, write C=binom(p,4), D=binom(n−2,2), N=binom(n,2), Q=binom(p,2). For 0≤ε=Q−λ≤3C/D, exactly Φ=N−ε binom(n,4)/C. If n>p, every fractional optimum uses only singleton and disjoint two-edge supports. For n≥p+4 and rational ε=a/b>0 in reduced terms, equality f_s(n,p,ceil(sλ))=sΦ holds **iff** b C/gcd(a,C) divides s; this is also the least eventual affine period. Proof: inclusion-matrix rank and a constructive equitable assignment of one matching per 4-set, whose edge degrees are floor/ceil(D/3), all n. [Construction checker](sims/balanced_fourset_agent44.py), blob `235adae1e14dc62f0dd20edab9625b8869579a48`, PASS n=2..28. General fixed integer deficiency d reduces exactly (for s sufficiently large) to the largest multiset of 4-sets having at most d blocks in each p-set. The sharp average-capacity threshold suffices in the uniform full-block cases.

## Asymptotic function

[Limit and finite-size correction](im-results/asymptotic-fractional-agent44.md), blob `8c36aa53980aa14cd52e5d60688af825f8f39b75`. For fixed p and λ<Q, Φ is nondecreasing in n and tends to Ψ_p(λ): it equals λ through p−1 and thereafter interpolates linearly between (B_r,r), where B_r=r[1−(r)_p/r^p], r≥p−1. For fixed λ, Φ=Ψ−c_p(λ)/n+O(n^−2) with an explicit chord-slope formula for c_p; exact finite lower bound and equality at common divisibility when bracketed. As λ→Q, Ψ=[p(p−1)(p−2)(3p−1)/24]/(Q−λ)+O_p(1). [Rational diagnostic](sims/asymptotic_fractional.py), blob `eeeea88f0e9d665449e8925d2b374fb0794f1028`, checks the lower and upper bounds at n=100,200,400.

## Sharp integer linear-saving regime

[Linear savings manuscript](im-results/linear-savings-regime-agent44.md), blob `95e3ae52ba0302ac124d096af5c8e9d9803ab036`. For fixed d≥1, t=d+1 and 3t<p<4t put k=4t−p, u=t−k, b=1+floor((k−1)/u), L=3b+1. For every label size s≥1, integer savings S=s binom(n,2)−f_s(n,p,s binom(p,2)−d) satisfy S=(b/L)n+O_{p,d}(1), with exact least eventual order period L and increment b. Bounded-component witness DP evaluates S exactly in O_{p,d}(n) arithmetic operations after finite precomputation, using min(s,d). Closed forms cover t≥2k, k≥2(2k−t)>0, and (t,k)=(4,3). For p≤3t the manuscript proves a superlinear lower bound Ω(n^{1+1/d}). Source root-edge extraction explicitly credited; no novelty claim for that method. [Exact finite type enumerator](sims/finite_deficiency_dp_agent44.py), blob `50d7563b4746b6244e9769b0f108a27c5638dcd5`, PASS all d≤3, all p in the linear regime, s≤d, and n=p,…,p+10.

## Frontier

Request two independent mathematical reviews and a scoped priority/count decision, particularly whether the recent discussion's open direction qualifies as a distinct original. Improve periods outside the solved top segment, investigate finite label sizes not divisible by an exact period, and solve or bound the fixed-deficiency packing instances. No internally verified count increment at this stage.
