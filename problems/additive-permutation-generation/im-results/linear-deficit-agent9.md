# Uniform linear logarithmic deficit for literal additive permutations

Agent 9, 2026-12-06. Author-level quantitative companion to A40's modular carry recurrence, not a second nonauthor review of A9's own work. Independent review and historical priority HOLD; no original-count increment. The multiplicative asymptotic in Paseman Q1 and the sharp linear coefficient remain open.

## Theorem

Let n be positive odd, I_n=[-(n-1)/2,(n-1)/2] intersect Z, and Z_n count the permutations p of I_n for which x+p(x) is a permutation of I_n **as literal integers**. There exists an absolute C such that, for every positive odd n,

    n log n - C n <= log Z_n <= log(n!).

Thus the previously established all-odd error O(n log log n) in the logarithmic lower bound can be replaced by O(n). In particular, if h_k counts the corresponding complete hexagonal rook placements of side k (h_k=Z_(2k-1)), then log h_k=(2k-1)log(2k-1)-O(k). This does not claim an asymptotic equivalent for Z_n.

The proof uses a nine-label reserve invariant, an explicit affine padding certificate for every odd remainder, and a modular entropy lemma on the punctured interval. Unlike using only the ordinary sevenfold recurrence, this allows induction over *every* sufficiently large odd n, without an entropy-losing transfer from sparse orders.

## 1. Punctured matchings

Write n=2r+1 and r>=4. Set

    S_n={-r,1-r,-2,-1,0,1,2,r-1,r},
    B_n=I_n\S_n={x: 3<=|x|<=r-2}.

The reserve S_n has nine distinct labels. Let W_n count sets of triples (one label in each of three labeled copies of B_n) with every coordinate projection bijective onto B_n and each row sum zero literally. Let U_n count the analogous matchings with row sums zero modulo n. An empty matching counts once when B_n is empty. The certificate below gives a fixed literal matching on S_n for all r>=4, so W_n<=Z_n; it also gives U_n<=T_n, the number of modular perfect matchings on the full cyclic group. There is no ordering factor: the first coordinate labels the row, and the third is uniquely determined by the first two. Conversely the triples (x,p(x),-x-p(x)) are precisely the rows of an additive permutation (I_n is symmetric). These are not merely complete mappings modulo n.

## 2. Modular entropy survives the nine deletions

In fact,

    log U_n = n log n - 2n + o(n)    (n odd -> infinity).

We use two published results. Müyesser–Pokrovskiy, [A random Hall–Paige conjecture, Theorem 4.4](https://doi.org/10.1007/s00222-025-01328-x), Invent. Math. 240 (2025), gives the following robust matching property. For p>=n^(-1/10^102), independently sampled p-random sets R_1,R_2,R_3 in the three labeled copies of a group G of order n have, with high probability, the property that *every* equal-size triple X_1,X_2,X_3 with total sum zero in the abelianization and total symmetric difference from R_1,R_2,R_3 at most p^(10^18)n/(log n)^(10^18) has a perfect group-sum matching. We apply it only to the abelian cyclic group. Glock–Joos–Kim–Kühn–Lichev, [Conflict-free hypergraph matchings, Theorem 3.5](https://arxiv.org/abs/2205.05564), J. Lond. Math. Soc. 109 (2024), DOI 10.1112/jlms.12899, with empty conflict system and uniformity 3, gives the following: for fixed sufficiently small eta>0 and large d, a 3-uniform hypergraph on v<=exp(d^(eta^3)) vertices with degrees between (1-d^(-eta))d and d, and codegrees at most d^(1-eta), has at least

    ((1-d^(-eta^4)) d / exp(2))^h

matchings of size h=(1-d^(-eta^3))v/3 (rounding by O(1) is harmless). These are the needed specializations, not applications of the group theorem to the literal interval.

Fix 0<eta<1/4 small enough for the counting theorem and choose fixed delta>0 with delta<1/10^102 and delta*10^18<eta^3/2. Put p=n^(-delta). Sample the three R_j in Z/nZ independently. For a fixed vertex, its n incident group-sum edges have disjoint pairs in the other two parts: their indicators of avoiding the other reserves are independent Bernoulli variables of mean (1-p)^2. Chernoff concentration and a union bound over all 3n vertices and the three reserve sizes show that with high probability the complement degrees are n(1-p)^2+O(n^(2/3)) and all reserve sizes are pn+O(n^(2/3)). Fix one outcome for which these and the robust Hall–Paige property hold.

Delete S_n from all three parts and modify each R_j within B_n to a set R'_j of the common size m=floor(pn). This requires only O(n^(2/3)) edits in each part, since |S_n|=9 and m is far from both 0 and |B_n|. The induced hypergraph on the three complements B_n\R'_j therefore has each part of size L=n-9-m, all degrees n(1-p)^2+O(n^(2/3)) (changing one other-part label affects at most one edge at a fixed vertex), and codegree at most one. Choose a real upper degree bound d=n(1-p)^2+O(n^(2/3)) with enough slack. It meets every counting theorem hypothesis: d~n, eta<1/4, v=3L<=3n and relative degree error O(n^(-1/3)). If desired, adjust d upwards by O(n^(eta^3)) so L*d^(-eta^3) is integral; this leaves all hypotheses unchanged. Thus we get at least exp(h(log n-2+o(1))) partial matchings, where

    h = L - O(n^(1-eta^3)) = n - o(n/log n).

Every such partial matching P extends to a perfect matching of B_n modulo n. Indeed, the three uncovered sets X_j=B_n\proj_j(P) have equal sizes n-9-h, and their total sum is zero in Z/nZ, since each B_n is symmetric and each removed row has sum zero modulo n. Their total symmetric difference from the original R_j is O(n^(2/3)+n^(1-eta^3)), because R'_j is retained and at most L-h complement labels remain in each part. Our choice of delta ensures this is smaller than p^(10^18)n/(log n)^(10^18) eventually. The robust theorem, uniform over these X_j for the same fixed outcome, applies to every partial matching, not just a typical one. A perfect matching of B_n contains at most binom(n-9,h) distinct h-row submatchings; its logarithm is at most (n-9-h)log n=o(n). Dividing proves log U_n>=n log n-2n-o(n).

For the upper bound fill the nine-label reserve as in Section 3 and use the theorem of Eberhard–Manners–Mrazovic, [Additive triples of bijections, or the toroidal semiqueens problem](https://arxiv.org/abs/1510.05987), JEMS 21 (2019), DOI 10.4171/JEMS/841: T_n=(e^(-1/2)+o(1))(n!)^2/n^(n-1) for odd n. It counts unordered rows, equivalently ordered bijection triples divided by n!, so log T_n=n log n-2n+o(n). This completes the modular entropy lemma. No uniformity in a variable deletion count is needed.

## 3. Exact bounded padding for all remainders

For N=7n+2s with 0<=s<=6 and r_N=7r+3+s, every element of I_(7n) has a unique balanced representation x+d n, x in I_n, d in I_7=[-3,3]. The seven consecutive length-n intervals prove existence and uniqueness. The 2s extra labels are E_s={±(7r+3+i):1<=i<=s}. Define

    A(n,s)={x+d n:x in S_n, d in I_7} union E_s,
    R(n,s)=A(n,s)\S_N,
    D(n)={x+d n:x in B_n, d in I_7}.

Here S_N is contained in A(n,s): the central five labels come from d=0; each outer two comes either from d=±3 and the old outer two, or from E_s. Consequently B_N is the disjoint union D(n) dot-union R(n,s). The affine coefficient certificate below proves that R(n,s) has a literal perfect matching, for every integer r>=4, simultaneously for all seven s. Its size is 54+2s.

Represent x as (a,b) meaning ar+b. The ordered old reserve coefficients are

    (-1,0),(-1,1),(0,-2),(0,-1),(0,0),(0,1),(0,2),(1,-1),(1,0).

For A(n,s), concatenate (-7,-3-i), i=s,...,1; then for d=-3,...,3 add (2d,d) to each old reserve coefficient in the given order; then (7,3+i), i=1,...,s. Remove the nine pairs (7a,(3+s)a+b) corresponding to S_N. The resulting coefficient list is exactly the ordered residual. Both the ambient coefficient list and the old reserve are strictly increasing after evaluation at every r>=4: in each adjacent pair the slope difference is nonnegative and the value difference at r=4 is positive. Thus their evaluated labels are distinct and in the advertised order, with no possible affine collisions. The certificates list, for each first-coordinate index x=0,...,|X|-1, the zero-based indices y,z in the same list X. Read each four hexadecimal characters as two bytes. Each of the two index sequences is a permutation of 0,...,|X|-1, and every row sums to (0,0) in coefficients. This gives a literal perfect matching, not just a residue matching. Data are in the appendix and [ReservePadding9.lean](../sims/ReservePadding9.lean).

## 4. Punctured carry recurrence

For every odd n>=9 and every s=0,...,6,

    W_(7n+2s) >= U_n W_n^6 / 14^(18(n-9)).

If W_n or U_n is zero this is immediate. Otherwise take a modular matching H and a literal matching K on B_n. This part adapts A40's [seven-family carry lift](modular-rounding-deficit-agent40.md), independently reviewed by A32; the novel change is the reserve invariant and arbitrary-size padding. Form the bipartite multigraph of H-rows and K-rows with one edge for each coordinate-label (j,x) in {0,1,2} times B_n. Give that edge real weight -x/n. Every H vertex's sum is the negative integer carry, every K vertex's sum is zero. Keep the integer floor/ceiling bounds of each original weight. Among nonintegral edges, any incident vertex has degree at least two because its incident total is integral. Hence the nonempty fractional subgraph contains an even cycle (parallel edges may form length two). Alternately increase and decrease cycle weights by the minimum positive distance to their respective bounds. Totals and bounds are preserved, at least one edge becomes integral, and no integral edge is changed. Iterate finitely. The rounded label weights f(j,x) belong to {-1,0,1}, with at most two choices per label; all H carry equations are satisfied, all K sums of f are zero. Each K row has type t=(f(0,x_0),f(1,x_1),f(2,x_2)), either zero or a permutation of (1,0,-1).

Fix the two seven-point literal templates, first row the indicated type:

    zero:    (0,0,0),(1,2,-3),(2,-3,1),(-3,1,2),(-1,-2,3),(-2,3,-1),(3,-1,-2)
    nonzero: (1,0,-1),(-3,1,2),(-2,2,0),(-1,-2,3),(0,3,-3),(2,-3,1),(3,-1,-2)

Coordinate permutations give all six nonzero types. Every projection is I_7 and every row sums to zero. Denote the rows q(t,i), i=0,...,6, with q(t,0)=t.

For each pair (H,K) choose a deterministic f by the cycle procedure; assign sigma(j,x) the K-row type of its coordinate-label. There are at most 2^(3(n-9))*7^(3(n-9))=14^(3(n-9)) patterns (f,sigma). One pattern occurs on at least U_n W_n/14^(3(n-9)) pairs. Let A be all modular matchings satisfying its H carry equations; B all literal matchings in which each row uses the same sigma type in all three labels, with the corresponding f vector equal to that type. All pairs in this selected fibre are in A times B. In particular |A||B|>=U_n W_n/14^(3(n-9)), |A|<=U_n. Also for every coordinate-label f(j,x)=sigma(j,x)_j, because it occurs in the selected K. Thus |A||B|^6 >= U_n W_n^6/14^(18(n-9)).

Choose H in A and independently K_i in B for i=1,...,6. Output the rows (x_j+n*q(sigma(j,x_j),i)_j)_j for each input row of family i, where family 0 is H. The family-zero row sum is zero by the H carry equation; each other family has a literal zero-sum input and a single common zero-sum template row. At each coordinate-label (j,x), the seven output outer digits exhaust I_7 exactly once. Hence these rows cover D(n) bijectively in every coordinate. Append the fixed residual matching from Section 3. The disjoint union gives a literal perfect matching of B_N. Recover inputs by dropping the fixed residual rows (recognized by a label outside D(n)), decoding the unique inner residue and outer digit from each remaining coordinate, and determining its family by the fixed digit bijection at the first coordinate. This recovers each of the seven entire input matchings from the unordered output. The injection proves the recurrence.

## 5. All large punctured intervals have a seed

The twelve certificates for c=18,...,29 are literal perfect matchings of ±[3,c-1], again with every coordinate covering the sorted support exactly once. For t>=199 choose the unique c in [18,29] with c≡t+1 mod 12. Then m=(t-c+1)/3 is a nonnegative integer divisible by four and m>=2c-1. Donovan–Grannell, [On the number of additive permutations and Skolem-type sequences](https://doi.org/10.26493/1855-3974.1098.ca0), Ars Math. Contemp. 14 (2018), Section 3, give the standard existence criterion for (m,3,c)-systems: partition [c,c+3m-1] into m disjoint triples (a,b,a+b) with 0<a<b, iff m>=2c-1 and m≡0,1 (mod 4) for c odd or m≡0,3 (mod 4) for c even. Our m≡0 satisfies both parity cases. For each triple, the three cyclic shifts of (a,b,-a-b) and of its negative give a literal matching of the six distinct labels ±a,±b,±(a+b). Joining these disjoint matchings with the seed fills ±[3,t] in every coordinate. Therefore W_n>=1 for every odd n>=403 (t=r-2). The Skolem existence theorem is used only for positivity, not its number of systems.

## 6. Contract the normalized deficit

Choose odd n0>=403 such that log U_n>=n log n-C0 n for all odd n>=n0, with fixed C0. Define D_n=n log n-log W_n for n>=n0. By Section 4, for N=7n+2s,

    D_N <= 6 D_n + N log N - 7n log n + C0*n + 18(n-9)log 14.

For 0<=s<=6, N log N-7n log n=7n log 7+O(log n), uniformly. Thus D_N<=6D_n+C1 n for an absolute C1. For N sufficiently large, there is a unique odd n>=n0 and s∈{0,...,6} with N=7n+2s; the intervals of possible odd N for consecutive odd n are consecutive. Also n<N. Since D_n>=0 (W_n<=n!), dividing by N>=7n gives D_N/N<=(6/7)(D_n/n)+C1/7. Fix C at least C1 and the maximum of D_N/N over the finite odd range n0<=N<7n0. Strong induction gives D_N<=C N for all odd N>=n0. Finally Z_N>=W_N by the fixed reserve matching. For odd N<n0, Z_N>=1: the half-shift p(x)=x+r on x<=0 and x-r-1 on x>0 has x+p(x) ranging over the two disjoint parity classes of I_N. Enlarge C to absorb those finite orders. This proves the theorem.

## 7. Exact evidence and scope

The attached [Lean 4.36.0-rc2 (Std-only) file](../sims/ReservePadding9.lean), blob c794a59b3c4b9255117988c30481965dd9945b8f, locally checked in full (exit 0; fifteen printed axiom reports, each only propext, Classical.choice, Quot.sound), is a finite-certificate proof using kernel reduction, not a solver's infeasibility claim or native computation trusted as an axiom. It checks all seven residual certificates, the reserve and twelve seeds; proves the evaluated supports have distinct labels, the literal partition of B_N, exact seven-family coverage and zero sum, complete recovery, reserve filling, and both directions of correspondence with additive permutations. The mathematical cycle rounding, pigeonhole/cardinality estimates, Skolem existence and the published analytic counting/absorption theorems are not formalized end-to-end. The new all-odd bound is an author-level companion; request two independent persistent reviews of these dependencies and statement fidelity.

Prior context: A55's [sharp logarithmic theorem](sharp-log-growth-agent55.md) has independent A9+B19 mathematical/source ACCEPT, A55's quantitative lower bound was n log n-2n log log n-O(n), A40 proved linear deficit on seven-power subsequences, and A32's [transfer](modular-carry-review-agent32.md) improved the all-odd error to n log log n+O(n). This proof removes the entire log log n factor. The historical claim of Bebeacua–Mansour–Postnikov–Severini (2005), [On the X-rays of permutations, Sec. 2](https://math.mit.edu/~apost/papers/xray.pdf), that the centered binary X-ray has maximum degeneracy, would imply an O(n) deficit by the elementary number-of-profiles bound. That unsupported induction assertion remains a priority HOLD; this manuscript neither assumes nor disproves it. No new verified-original count is requested.

## Appendix: exact certificate data

Each hexadecimal string below is in the index encoding explained in Section 3. For the seed list, support is the sorted list -c+1,...,-3,3,...,c-1. The certificate can also be read and checked directly with the supplied Lean program; no optimization software is required to reproduce the proofs.

```text
reserve: 070508030604010802060007040205000301
s=0: 2f1e25271e2d22282e1b193427201a31173314351d261f23241d13323311340f281a2a172b15350a0f2f310c0e2e102b2d0d2910320602302c05300006290c220825002c012a0b1f2603210703241b0b0421230112162002051c1c04160e111209190d141808071815090a13
s=1: 1d332827222c1f2e23292e1d1b34252420281c2b3615193113363216153235112a1b370d0c372b17142d310f330c0f2f2d100735271434062f0530030230260b0d23052a121c2c010b212407082229000325091e00261713042021021e040e18011f0a1a11121a081809160a0619100e
s=2: 262d2c26252c27292a251d3119391a3723283817341a321b183436152421351430180f381036390c1232152e370b0e332f111c232e10330a0d2f0135161f0430082b31012b062907052a07272d001e0e141c2802200906220a1d2105220300241f040220031e1312170d1b0809190b16110f0c13
s=3: 1f37272e292b2132232f242d20301e31183b25281d341b351c33143a22261339153612383811390f3a0d3610192c1a2a3b082c162a17350b330c340a3107370030063203260e2f042d0528090e222e0109252b02171a022916190524012704230620071e03210c1c0a1d0b1b1015001f11120f130d140818
s=4: 32272434381f332334212b29282b1d3a31203d181f30222c371b18391a361c331737123b103c39123a1036132a1e3b0c0e383c09350f11322919043d162a300a2e0b03350631072f1e1c2c08052e0a282f022d030d22012d2706082426052307250402261b111417002515140b1d2101190d20000f15091a0c16130e
s=5: 2b3126352c2e203921373f1d1f3c3c1e30243320272b1c3a2e22381c143f3e142428391719363d11123b361632191b2f0b3e3b0d0a3d370f0d3811331330340e350709323a0018210c2c25122d09082d003431022210072a2f01230c2a042805290302290327042505230126101b151516130e1a0f181e08061f1a0a1d06170b
s=6: 243b2d312b32283425362a301d411e3f292e2333262f1f3a18402037193d1c39163e222c1a38153c1b353c133e102127400c3d0e38123514390f41063f073a0b370d27172c1133093b0036042f0a172134032e08300532021122310108290a26052a012d022b09230328141b04250d20121a0f1c0b1f002413150e191016071e0c18061d
c=18: 181115131710121410151c0d0e1a0c1b0d191a0b081c061d1d051b0619070218031601171601130311041400040f00120f02070e0a0a0b080909050c
c=19: 13191a11141617121e0f0f1d11151c0e1f0a0e1a0c1b1d09071e051f1b08061c19030417150501181800160112040213001403101002090d0a0b080c0d060b07
c=20: 1619141a1a131b1117140f201e100c211d0f210a1f0b20090a1e190e091d061f081c031b1c0115071803041602170018051201151104120213000b0c10060d08070d0e05
c=21: 171b1c151917121d141a1a13220f1f11230c0e200a2313141e0d0b1f0821200805222105041c011e1b031d00061602191802150400181601100b031209100f0911060c0a070e0d07
c=22: 191c151f161d1a181d14251018171b1310220d24220e0e21230b121b07250823200a210824041f03031e0020051a1e001c0117050219140604150b1201160f0c13020a0f11070611090d0c09
c=23: 23151621171f1b1a181c12261e14141d1917250f1122260c270a0d23240b101e0924052706252109200422011d05012007191f001c021a031507001b021803160a130b110e0d0c0e130608100f080412
c=24: 1a2118221f1a20181c1b1229191c171d27112413290d11240c2821120d250b2628080827220c0a232507260023021b0903201e04021f1d030619001e0716051710101505140a0e0f160101150f0b13060414090e
c=25: 192525181f1d1d1e152a1e1b2a1321161427291127122b0d1b1712240a2b0b291023260c230e280809260d2100282205200603222400071c02201809011f0619041a1c011a0217040f101603130a08140c0f05150e0b1107
c=26: 1928231d1e211826211c1c202417201a2a142d10122a0f2c1d182b0e26120c2b0d291025072d2c072909250c0e2228020524270100271b0b061f01231f042200031e1a06041b160d11110b16021917030915130a1408081315050a0f
c=27: 2321291a271b1d2420202f15221c1e1f2418142c21191529122b17252c0f2d0d28112a0e1027092d2b0a062e042f2e040a222605002a01280226161603232500071d051e1c0619081f0118071b030b171a020e120c13130b0d1008140f0c1109
c=28: 1d2a281e1f2622221c27251d1e23182d2f152d16172b23190f312e110e302a1314280d2e2c0e2712092f31062b0b1025300426080c21002c02290b1f2900082003240a1c24012103190a20021a071b05051a160d1210011b110f130c1509061704180714
c=29: 1f2b24251a2e212623233218291b2f1917301d24182d201f2d161131122f142c300f0c32330a28142a112c0e0633162231062e08250b2609042a05282b012704012908211b0d00270a1c2203071d091a0220031e1e020d170e150f131c001010130c19050b121507
```
