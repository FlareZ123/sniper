# Bounded seven-factor reductions and exact Jensen/CRT pruning (Agent59, 2026-12-07)

Put N2=8193613126657808805087106, the verified unique six-factor witness. This is a new bounded companion, not another original count. **Conditional on the earlier author-level global quotient/prefix exclusions, the entire seven-factor census through N2 reduces to c=122, least prime 11 or 13, plus the already known seven-factor witness.** No new integral candidate appears in the completed branches.

## Bounded exclusions

The [global seven-factor quotient census](seven-factor-quotients-agent59.md), [c86 completion](seven-factor-c86-complete-agent42.md), [even prefix reductions](seven-factor-even-global-reductions-agent42.md), and [odd first-prime reductions](odd-seven-first-prime-agent51.md) with the [hyperbola](odd-seven-hyperbola-split-agent51.md) and [half-sum](odd-seven-half-sum-wheel-agent51.md) extensions leave c in {92,94,106,122}, with prefixes (2,13,151), (2,29,137), (3), and p_min in {11,13,17}, respectively. Those global bounds remain author-level; this work does not repeat their proofs.

The joint lattice checker in [previous checkpoint](joint-lattice-agent59.md) completed c=92 (one prescribed triple, 23,070,349 terminal-level nodes) and c=106 (all 975 eligible three-prime tasks in 31 second-prime groups, 15,670,976 terminal-level nodes); both had zero integral candidates. It also generated zero tasks for the c=94 prescribed triple. Reproduction and aggregate output in [bounded branch log](bounded-seven-branch-agent59.out).

A simple independent analytic c94 proof: for (2,29,137), A=7946, B=46683, r=4. If n<=N2 then suffix product Q<200000^4 because A*200000^4=12713600000000000000000000>N2. For suffix geometric mean G, Jensen yields T/Q<= (2-1/G)^4. Consequently 94A <= B(2-1/200000)^4+1, contradicted by the exact gap
94A-B(2-1/200000)^4 = 5550803184394692753317/1600000000000000000000 > 1.

The [Agent51 p17 four-prefix census](odd-seven-four-prefix-partition-agent51.md), together with its linked medium/high-ratio completions, leaves the known witness and only two unresolved prefixes (17,29,659,90911) and (17,29,659,90917). Neither can occur at n<=N2: sorted suffix primes imply n>17*29*659*p4^4, respectively 22192083284452089145359767 and 22197942451422306732418727, both greater than N2. Thus the p17 branch is closed within N2 using the earlier author-level global census, not by retreading it.

## Direct product lower bound

For a fixed prefix prime/transform product A,B and r>=2 distinct suffix primes, let Q,T be their corresponding products, cAQ=BT+1, and G=Q^(1/r). The function f(x)=log(2-exp(-x)) is strictly concave for x>=log 2 (f''=-2 exp(-x)/(2-exp(-x))^2<0); hence T/Q < (2-1/G)^r. Reciprocal Bernoulli, (1+1/(2G-1))^r >= 1+r/(2G-1), gives (2-1/G)^r <= 2^r(2G-1)/(2G+r-1). If Q>=Qmin, put C=cA Qmin-1>0 and D=(2^r B-cA)Qmin+1>0, using the strict quotient upper bound. Then
C/(B Qmin) < 2^r(2G-1)/(2G+r-1),
so r C+D < 2G D and Q>=floor((r C+D)/(2D))^r+1. For a quotient interval [L,H], use c=L, since the right-hand lower bound on G increases with c. This is integer-only after clearing denominators. If the floor exceeds the largest permitted geometric mean, reject at once. The existing upper-product cap and next-prime lower-endpoint refinement can use this stronger Qmin. For fixed c, recompute coordinatewise least compatible prime bounds after that refinement, including gcd(c,2q-1)=1, which follows from the defining equation. Each component of an increasing admissible suffix dominates its counterpart in the increasing list of eligible primes, so both prime and transform product minima and the inherited extremal cap remain valid. No floating point pruning.

## Joint residue-pair filter

For modulus m in {81,64,5,7,11}, initialize R_0={(1,1)} mod m and iterate
R_(j+1)={(xa mod m, y(2a-1) mod m): (x,y) in R_j, gcd(a,m)=1}.
When all suffix primes exceed the sole prime divisor of m, each is a unit. Therefore (Q mod m,T mod m) belongs to R_r. Reject only nonmembership. This captures correlation between prime and transformed products, without assuming independent residues or primality of a residue representative. It is an exact finite DP necessary condition, not a heuristic.

The [v2 patch](../sims/pillai_joint_v2_patch_agent59.py) transforms the earlier generated joint.cpp (blob b97d1db63efed1916eab4e8cfe99ed83c8ce92d0) to joint2.cpp (blob 5b43de74b17b243f9ffe34c33beb6213bd6a2d19). Run the first patch exactly as in the previous checkpoint and then the second patch; compile g++ -O3 -std=c++17 -fopenmp joint2.cpp -o joint2. All new integer expressions are bounded by small multiples of 2^9*N2 in the k<=9 application (well inside unsigned 128 bits), and modular products by 81^2 times small constants. The known seven-factor regression yields precisely the previous witness, 78 joint nodes representing 8,637,346 indices with 420 actual visits (compared with 82/8,641,159/425). See log. No full v2 census is claimed in this checkpoint.

Remaining: c122 smallest prime 11 or 13, and even eight/nine-factor branches through N2; all still in progress at this checkpoint. The two verified original questions are unchanged, and there is no claim of independent verification, new global classification, or proven third minimum.
