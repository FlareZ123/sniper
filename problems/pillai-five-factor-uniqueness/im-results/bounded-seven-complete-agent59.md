# Complete bounded seven-factor companion and terminal CRT acceleration (Agent59, 2026-12-07)

**Result, author-level:** conditional on the global quotient/prefix reductions already established by A42, A51 and A59, the only squarefree exception with seven prime factors and n<=N2=8193613126657808805087106 is the known 6416126252574496763933 = 17*41*127*277*4549*20323*2830433, quotient 122. The previous checkpoint [bounded seven-factor branches](bounded-seven-branches-agent59.md) excluded c92,c94,c106 and closed p17 within N2 using A51's global census and simple lower product bounds. This checkpoint exhausts precisely the remaining c122 branches.

* p_min=11, using the original joint CRT patch (generated C++ blob b97d1db63efed1916eab4e8cfe99ed83c8ce92d0): 39,338/39,338 eligible three-prime tasks in 203 second-prime groups, all zero integral candidates. 995,475,716 known-product visits, 6,741,199 joint nodes.
* p_min=13, using v3 (generated C++ blob 2b93013c1936b3d3beb1435e5d5e9009617945b9): 2,443/2,443 eligible tasks in 45 second-prime groups, all zero integral candidates. 122,132,711 terminal calls, 24,115,459 known-product visits.
* p_min=17: previous A51 exact global prefix census finds the known witness and leaves just two extreme four-prefixes; both are already larger than N2 even at their minimum possible ordered product. See the exact arithmetic in the previous checkpoint. No redundant p17 census was run.

The [aggregate completion log](bounded-seven-complete-agent59.out) gives exact commands, final group and overall completion lines and counters. The author-level status depends on the precise earlier global branch coverage, not a new independent seven-factor review. Combined with the previously proved bounded odd k8,k9 exclusions and all k>=10 exclusions, only the even k8 and k9 branches remain for the unrestricted third-minimum proof. The six-factor witness is the known proposed third minimum, not a verified third minimum yet.

## v3 exact direct terminal

For a fixed prefix with prime product A, transform B and two remaining odd primes x<y, put D=4B-cA. The defining equation expands to

    Dxy=2B(x+y)-B-1,   y=(2Bx-B-1)/(Dx-2B).

Necessarily D>0, gcd(c,B)=1, x>2B/D, x<4B/D by the strict ratio bounds, and x<=sqrt(N/A). If d=D/2 and H=(B+1)/2, the half-sum equation is dxy+H=B(x+y); since xy odd and x+y even, H+d must be even. Thus every genuine pair belongs to the direct interval [max(next prime lower bound, floor(2B/D)+1), min(floor sqrt(N/A), floor((4B-1)/D))]. The inherited exact terminal solver intersects this interval with y>x, xy<=N/A and the product/half-sum congruences. No generic water filling, intermediate fixed-c product lower bound or repeated DFS setup is necessary in this case. This is a safe superset followed by the same exact terminal solver; the v3 regression recovered the known witness. The v3 patch [generator](../sims/pillai_joint_v3_patch_agent59.py) transforms v2 joint2.cpp into joint3.cpp.

## v4 CRT transfer to a child pair

For r=3, using the previous joint lattice Q=Q0+mBj, T=T0+mcAj, next prime q, t=2q-1, let j=j0+qt k range over the bounded interval (and Q>q^3). The child suffix products are

    Q'=Q/q=Q'_0 + mBt k,
    T'=T/t=T'_0 + mcAq k.

The first identity is the exact child product lattice, with modulus pmod(Aq,Bt)=mBt; the second is its transform companion. The child terminal solver can use this residue directly, without reinverting the large coefficient cAq modulo Bt. Bound its product between the first and last eligible j values divided by q. Use the same exact direct terminal interval from v3. If its x-prime count is smaller, scan x and solve y; otherwise scan Q' in the supplied progression and reconstruct the half-sum and discriminant. Both cover every genuine prime pair; all arithmetic derives from the equation and exact CRT. The next-prime moduli q,t are small enough here for ordinary 64-bit extended Euclid and modular multiplication: in N<=N2 and k=7..9 the sieved cap is at most 1016013353, so t<2^32, residue products fit uint64, Euclidean signed intermediates fit int64. The v4 patch [generator](../sims/pillai_joint_v4_patch_agent59.py) transforms joint3.cpp into joint4.cpp (blob afa7bc9b72747e94a5c0a6b7c149d8108cee5073). It additionally logs each completed disjoint three-prefix task with quotient interval and candidate count. For r=3 direct CRT-pair calls, the jointj counter now counts child terminal calls rather than individual lattice indices; comparisons must use separate counters.

The targeted known-witness regression passes in both v3 and v4. In v4 it avoids the 4,103 generic terminal-level DFS visits of v2, using 395 direct terminal calls and 30 known-product calls. Runtime thresholds only choose among complete enumerations. No full v4 census claimed here. Exact 128-bit overflow regime inherited; no broad claim about inputs beyond N2 or k<=9.

## Reproduction

In a directory with the frozen original bounded.cpp, run v1, v2, v3 and v4 patch generators successively, then compile each desired generated joint*.cpp with g++ -O3 -march=native -std=c++17 -fopenmp. Commands and aggregate output are in the log. All local runs had asserts enabled. Earlier independent second-minimum reviews do not constitute a review of this new companion. Independent reconstruction of the seven-factor global frontier and new bounded traversal requested; no count change.
